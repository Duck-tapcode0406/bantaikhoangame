package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import database.Database;
import data.dao.AccountDao;
import data.dao.CategoryDao;
import java.util.List;

/**
 * Category Servlet - Filter and search accounts
 * @author DatArena
 */
@WebServlet(name = "DanhMucServlet", urlPatterns = {"/danhmuc"})
public class DanhMucServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        // Set baseURL
        request.setAttribute("baseURL", request.getContextPath());
        
        String slug = request.getParameter("slug");
        String search = request.getParameter("search");
        String rank = request.getParameter("rank");
        String minPrice = request.getParameter("min_price");
        String maxPrice = request.getParameter("max_price");
        String sort = request.getParameter("sort");
        String pageStr = request.getParameter("page");
        
        // Set title
        request.setAttribute("title", "Danh Mục - DatArena");
        
        int page = 1;
        int pageSize = 20;
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                page = Integer.parseInt(pageStr);
                if (page < 1) page = 1;
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        // Load accounts with filters
        AccountDao accountDao = Database.getAccountDao();
        List accounts = accountDao.getAccountsByFilter(slug, search, rank, minPrice, maxPrice, sort, page, pageSize);
        request.setAttribute("listAccount", accounts);
        
        // Load total count
        int totalCount = accountDao.getTotalCount(slug, search, rank, minPrice, maxPrice);
        request.setAttribute("totalCount", totalCount);
        
        // Calculate total pages
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("currentPage", page);
        
        // Load categories
        CategoryDao categoryDao = Database.getCategoryDao();
        request.setAttribute("listCategory", categoryDao.getAllCategories());
        
        // Forward to category.jsp
        request.getRequestDispatcher("/views/category.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
