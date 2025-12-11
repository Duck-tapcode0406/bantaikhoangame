package controller;

import controller.CartServlet.CartItem;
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
import data.dao.OrderDao;
import model.Order;
import model.User;

/**
 * Checkout Servlet
 * @author DatArena
 */
@WebServlet(name = "CheckoutServlet", urlPatterns = {"/thanhtoan"})
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("dangnhap");
            return;
        }
        
        @SuppressWarnings("unchecked")
        List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cartItems");
        if (cartItems == null || cartItems.isEmpty()) {
            response.sendRedirect("giohang");
            return;
        }
        
        // Calculate total
        double total = 0;
        for (CartItem item : cartItems) {
            total += item.getAccount().getPrice().doubleValue();
        }
        
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartTotal", total);
        request.setAttribute("user", user);
        request.setAttribute("title", "Thanh Toán - DatArena");
        
        request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("dangnhap");
            return;
        }
        
        @SuppressWarnings("unchecked")
        List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cartItems");
        if (cartItems == null || cartItems.isEmpty()) {
            request.setAttribute("error", "Giỏ hàng của bạn đang trống");
            request.setAttribute("title", "Thanh Toán - DatArena");
            request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
            return;
        }
        
        String paymentMethod = request.getParameter("paymentMethod");
        String buyerName = request.getParameter("buyerName");
        String buyerEmail = request.getParameter("buyerEmail");
        String buyerPhone = request.getParameter("buyerPhone");
        
        // Validate required fields
        if (paymentMethod == null || paymentMethod.isEmpty()) {
            request.setAttribute("error", "Vui lòng chọn phương thức thanh toán");
            request.setAttribute("cartItems", cartItems);
            request.setAttribute("cartTotal", calculateTotal(cartItems));
            request.setAttribute("user", user);
            request.setAttribute("title", "Thanh Toán - DatArena");
            request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
            return;
        }
        
        // Calculate total
        BigDecimal total = calculateTotal(cartItems);
        
        // Validate account availability
        CartItem firstItem = cartItems.get(0);
        if (!firstItem.getAccount().isStatus()) {
            request.setAttribute("error", "Tài khoản này đã được bán. Vui lòng xóa khỏi giỏ hàng.");
            request.setAttribute("cartItems", cartItems);
            request.setAttribute("cartTotal", total);
            request.setAttribute("user", user);
            request.setAttribute("title", "Thanh Toán - DatArena");
            request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
            return;
        }
        
        if ("VNPAY".equals(paymentMethod)) {
            // Create order first
            OrderDao orderDao = Database.getOrderDao();
            
            // Create order for first item (or you can create multiple orders)
            Order order = new Order();
            order.setUserId(user.getId());
            order.setAccountId(firstItem.getAccount().getId());
            order.setTotalPrice(total);
            order.setPaymentMethod("VNPAY");
            order.setBuyerEmail(buyerEmail);
            order.setBuyerPhone(buyerPhone);
            order.setStatus("pending");
            
            Order createdOrder = orderDao.createOrder(order);
            
            if (createdOrder != null) {
                // Clear cart
                cartItems.clear();
                session.setAttribute("cartItems", cartItems);
                
                // Redirect to VNPay payment
                String orderInfo = "Thanh toan don hang " + createdOrder.getOrderCode();
                String amount = String.valueOf(total.longValue());
                
                // Redirect to VNPay payment servlet
                String paymentUrl = request.getContextPath() + "/vnpay-payment?amount=" + amount + 
                    "&orderCode=" + createdOrder.getOrderCode() + 
                    "&orderInfo=" + java.net.URLEncoder.encode(orderInfo, "UTF-8");
                response.sendRedirect(paymentUrl);
                return;
            } else {
                request.setAttribute("error", "Không thể tạo đơn hàng. Vui lòng thử lại hoặc liên hệ hỗ trợ.");
                request.setAttribute("cartItems", cartItems);
                request.setAttribute("cartTotal", total);
                request.setAttribute("user", user);
                request.setAttribute("title", "Thanh Toán - DatArena");
                request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
            }
        } else if ("COD".equals(paymentMethod)) {
            // Cash on delivery - create order directly
            OrderDao orderDao = Database.getOrderDao();
            
            Order order = new Order();
            order.setUserId(user.getId());
            order.setAccountId(firstItem.getAccount().getId());
            order.setTotalPrice(total);
            order.setPaymentMethod("COD");
            order.setBuyerEmail(buyerEmail);
            order.setBuyerPhone(buyerPhone);
            order.setStatus("completed");
            
            Order createdOrder = orderDao.createOrder(order);
            
            if (createdOrder != null) {
                // Clear cart
                cartItems.clear();
                session.setAttribute("cartItems", cartItems);
                
                // Redirect to order detail
                response.sendRedirect("chitietdonhang?id=" + createdOrder.getId());
            } else {
                request.setAttribute("error", "Không thể tạo đơn hàng. Vui lòng thử lại hoặc liên hệ hỗ trợ.");
                request.setAttribute("cartItems", cartItems);
                request.setAttribute("cartTotal", total);
                request.setAttribute("user", user);
                request.setAttribute("title", "Thanh Toán - DatArena");
                request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "Phương thức thanh toán không hợp lệ");
            request.setAttribute("cartItems", cartItems);
            request.setAttribute("cartTotal", total);
            request.setAttribute("user", user);
            request.setAttribute("title", "Thanh Toán - DatArena");
            request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
        }
    }
    
    /**
     * Calculate total price from cart items
     */
    private BigDecimal calculateTotal(List<CartItem> cartItems) {
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : cartItems) {
            total = total.add(item.getAccount().getPrice());
        }
        return total;
    }
}

