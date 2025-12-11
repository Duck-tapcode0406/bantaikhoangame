package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import database.Database;
import data.dao.AccountDao;
import data.dao.UserDao;
import data.dao.OrderDao;
import model.User;
import model.Order;

/**
 * Admin Dashboard Servlet
 * Handles /admin, /admin/, and /admin/dashboard
 * @author DatArena
 */
@WebServlet(name = "AdminDashboardServlet", urlPatterns = {"/admin"})
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equalsIgnoreCase(user.getRole() != null ? user.getRole().trim() : "")) {
            response.sendRedirect(request.getContextPath() + "/dangnhap");
            return;
        }
        
        // Set baseURL
        request.setAttribute("baseURL", request.getContextPath());
        
        // Get statistics
        AccountDao accountDao = Database.getAccountDao();
        UserDao userDao = Database.getUserDao();
        OrderDao orderDao = Database.getOrderDao();
        
        // Total accounts (available)
        List<model.Account> allAccounts = accountDao.getAllAccounts();
        int totalAccounts = allAccounts != null ? allAccounts.size() : 0;
        
        // Total users
        List<User> allUsers = userDao.getAllUsers();
        int totalUsers = allUsers != null ? allUsers.size() : 0;
        
        // Total orders
        int totalOrders = orderDao.getTotalOrdersCount();
        
        // Recent orders
        List<Order> recentOrders = orderDao.getRecentOrders(10);
        
        // Calculate revenue (completed orders)
        BigDecimal totalRevenue = orderDao.calculateTotalRevenue();
        if (totalRevenue == null) {
            totalRevenue = BigDecimal.ZERO;
        }
        
        // Set attributes
        request.setAttribute("totalAccounts", totalAccounts);
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("recentOrders", recentOrders);
        request.setAttribute("title", "Admin Dashboard - DatArena");
        
        request.getRequestDispatcher("/views/admin/dashboard.jsp").forward(request, response);
    }
}
