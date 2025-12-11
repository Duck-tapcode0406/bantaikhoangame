package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import database.Database;
import data.dao.OrderDao;
import data.dao.UserDao;
import model.Order;
import model.User;

/**
 * Payment Return Servlet - Handle VNPay return
 * Xử lý cả thanh toán đơn hàng và nạp tiền
 * @author DatArena
 */
@WebServlet(name = "PaymentReturnServlet", urlPatterns = {"/payment-return"})
public class PaymentReturnServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String vnp_ResponseCode = request.getParameter("vnp_ResponseCode");
        String vnp_TransactionStatus = request.getParameter("vnp_TransactionStatus");
        String vnp_TxnRef = request.getParameter("vnp_TxnRef");
        String vnp_Amount = request.getParameter("vnp_Amount");
        
        HttpSession session = request.getSession();
        
        // Payment successful
        if ("00".equals(vnp_ResponseCode) && "00".equals(vnp_TransactionStatus)) {
            // Check if this is a recharge transaction
            if (vnp_TxnRef != null && vnp_TxnRef.startsWith("RECHARGE_")) {
                // Handle recharge
                User user = (User) session.getAttribute("user");
                if (user != null) {
                    UserDao userDao = Database.getUserDao();
                    
                    // Calculate amount (VNPay returns amount * 100)
                    BigDecimal amount = new BigDecimal(vnp_Amount).divide(new BigDecimal("100"));
                    
                    // Update user balance
                    boolean success = userDao.updateBalance(user.getId(), amount);
                    
                    if (success) {
                        // Reload user to get updated balance
                        User updatedUser = userDao.findUserById(user.getId());
                        if (updatedUser != null) {
                            session.setAttribute("user", updatedUser);
                            // Redirect to recharge page with success message
                            String successMessage = "Nạp tiền thành công! Số tiền đã nạp: " 
                                    + String.format("%,.0f", amount.doubleValue()) + " VNĐ";
                            response.sendRedirect("naptien?success=" + java.net.URLEncoder.encode(successMessage, "UTF-8"));
                            return;
                        }
                    }
                }
            } else {
                // Handle order payment
                OrderDao orderDao = Database.getOrderDao();
                Order order = orderDao.getOrderByCode(vnp_TxnRef);
                
                if (order != null && "pending".equals(order.getStatus())) {
                    orderDao.updateOrderStatus(order.getId(), "completed");
                    
                    // Clear cart
                    session.removeAttribute("cartItems");
                }
            }
        }
        
        request.getRequestDispatcher("/views/payment-return.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}





