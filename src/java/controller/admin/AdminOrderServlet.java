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
import data.dao.OrderDao;
import model.Order;
import model.User;

/**
 * Admin Order Management Servlet
 * @author DatArena
 */
@WebServlet(name = "AdminOrderServlet", urlPatterns = {"/admin/orders"})
public class AdminOrderServlet extends HttpServlet {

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
        
        OrderDao orderDao = Database.getOrderDao();
        
        // List all orders or filter by userId
        String userIdStr = request.getParameter("userId");
        List<Order> orders;
        
        if (userIdStr != null && !userIdStr.isEmpty()) {
            try {
                int userId = Integer.parseInt(userIdStr);
                orders = orderDao.getOrdersByUserId(userId);
            } catch (NumberFormatException e) {
                orders = orderDao.getAllOrders();
            }
        } else {
            orders = orderDao.getAllOrders();
        }
        
        request.setAttribute("orders", orders);
        request.setAttribute("title", userIdStr != null ? "Đơn Hàng Người Dùng - Admin" : "Quản Lý Đơn Hàng - Admin");
        request.getRequestDispatcher("/views/admin/orders.jsp").forward(request, response);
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
        
        OrderDao orderDao = Database.getOrderDao();
        String action = request.getParameter("action");
        
        if ("updateStatus".equals(action)) {
            // Update order status
            String idStr = request.getParameter("id");
            String status = request.getParameter("status");
            if (idStr != null && status != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    if (orderDao.updateOrderStatus(id, status)) {
                        response.sendRedirect("orders?success=update");
                    } else {
                        response.sendRedirect("orders?error=update");
                    }
                    return;
                } catch (NumberFormatException e) {
                    response.sendRedirect("orders?error=invalid");
                    return;
                }
            }
        }
        
        response.sendRedirect("orders");
    }
}

