package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import database.Database;
import data.dao.OrderDao;
import model.Order;
import model.User;

/**
 * Order Detail Servlet
 * @author DatArena
 */
@WebServlet(name = "ChiTietDonHangServlet", urlPatterns = {"/chitietdonhang"})
public class ChiTietDonHangServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("dangnhap");
            return;
        }
        
        String id = request.getParameter("id");
        String code = request.getParameter("code");
        
        // Set title
        request.setAttribute("title", "Chi Tiết Đơn Hàng - DatArena");
        
        OrderDao orderDao = Database.getOrderDao();
        Order order = null;
        
        if (id != null && !id.isEmpty()) {
            try {
                int orderId = Integer.parseInt(id);
                order = orderDao.getOrderById(orderId);
                
                // Verify order belongs to user
                if (order != null && order.getUserId() != user.getId()) {
                    order = null;
                }
            } catch (NumberFormatException e) {
                // Invalid ID
            }
        } else if (code != null && !code.isEmpty()) {
            order = orderDao.getOrderByCode(code);
            
            // Verify order belongs to user
            if (order != null && order.getUserId() != user.getId()) {
                order = null;
            }
        }
        
        if (order == null) {
            response.sendRedirect("lichsudonhang");
            return;
        }
        
        request.setAttribute("order", order);
        
        // Forward to order-detail.jsp
        request.getRequestDispatcher("/views/order-detail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
