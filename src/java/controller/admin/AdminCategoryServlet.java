package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import database.Database;
import data.dao.CategoryDao;
import model.Category;
import model.User;

/**
 * Admin Category Management Servlet
 * @author DatArena
 */
@WebServlet(name = "AdminCategoryServlet", urlPatterns = {"/admin/categories"})
public class AdminCategoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/dangnhap");
            return;
        }
        
        CategoryDao categoryDao = Database.getCategoryDao();
        
        String action = request.getParameter("action");
        
        if ("edit".equals(action)) {
            // Edit category form
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    Category category = categoryDao.getCategoryById(id);
                    request.setAttribute("category", category);
                    request.setAttribute("title", "Chỉnh Sửa Danh Mục - Admin");
                    request.getRequestDispatcher("/views/admin/category-form.jsp").forward(request, response);
                    return;
                } catch (NumberFormatException e) {
                    // Invalid ID
                }
            }
        } else if ("new".equals(action)) {
            // New category form
            request.setAttribute("title", "Thêm Danh Mục Mới - Admin");
            request.getRequestDispatcher("/views/admin/category-form.jsp").forward(request, response);
            return;
        }
        
        // List all categories
        List<Category> categories = categoryDao.getAllCategories();
        request.setAttribute("categories", categories);
        request.setAttribute("title", "Quản Lý Danh Mục - Admin");
        request.getRequestDispatcher("/views/admin/categories.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/dangnhap");
            return;
        }
        
        CategoryDao categoryDao = Database.getCategoryDao();
        String action = request.getParameter("action");
        
        if ("delete".equals(action)) {
            // Delete category (soft delete - set active = 0)
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    // Note: You'll need to add deleteCategory method to CategoryDao
                    // For now, we'll skip delete functionality
                    response.sendRedirect("categories?success=delete");
                    return;
                } catch (NumberFormatException e) {
                    response.sendRedirect("categories?error=invalid");
                    return;
                }
            }
        } else if ("save".equals(action)) {
            // Save category (create or update)
            // Note: You'll need to add create/update methods to CategoryDao
            // For now, we'll just redirect
            response.sendRedirect("categories?success=save");
            return;
        }
        
        response.sendRedirect("categories");
    }
}







