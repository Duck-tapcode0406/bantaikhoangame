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
import java.util.List;

/**
 * Order History Servlet
 * @author DatArena
 */
@WebServlet(name = "LichSuDonHangServlet", urlPatterns = {"/lichsudonhang"})
public class LichSuDonHangServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("dangnhap");
            return;
        }
        
        // Set title
        request.setAttribute("title", "Lịch Sử Đơn Hàng - DatArena");
        
        // Load orders
        OrderDao orderDao = Database.getOrderDao();
        List<Order> orders = orderDao.getOrdersByUserId(user.getId());
        request.setAttribute("orders", orders);
        
        // Forward to order-history.jsp
        request.getRequestDispatcher("/views/order-history.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
