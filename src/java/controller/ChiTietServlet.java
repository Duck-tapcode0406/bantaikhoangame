package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import database.Database;
import data.dao.AccountDao;
import model.Account;

/**
 * Account Detail Servlet
 * @author DatArena
 */
@WebServlet(name = "ChiTietServlet", urlPatterns = {"/chitiet"})
public class ChiTietServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        // Set baseURL
        request.setAttribute("baseURL", request.getContextPath());
        
        String id = request.getParameter("id");
        
        if (id == null || id.isEmpty()) {
            response.sendRedirect("");
            return;
        }
        
        try {
            int accountId = Integer.parseInt(id);
            
            // Set title
            request.setAttribute("title", "Chi Tiết Tài Khoản - DatArena");
            
            // Load account
            AccountDao accountDao = Database.getAccountDao();
            Account account = accountDao.getAccountById(accountId);
            
            if (account == null) {
                request.setAttribute("account", null);
            } else {
                request.setAttribute("account", account);
            }
            
            // Forward to account-detail.jsp
            request.getRequestDispatcher("/views/account-detail.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect("");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
