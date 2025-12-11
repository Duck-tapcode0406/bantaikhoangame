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
import data.dao.UserDao;
import model.User;

/**
 * Recharge Servlet - Nạp tiền vào tài khoản
 * @author DatArena
 */
@WebServlet(name = "RechargeServlet", urlPatterns = {"/naptien"})
public class RechargeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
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
        
        // Reload user để lấy balance mới nhất
        UserDao userDao = Database.getUserDao();
        User currentUser = userDao.findUserById(user.getId());
        if (currentUser != null) {
            session.setAttribute("user", currentUser);
            request.setAttribute("user", currentUser);
        }
        
        // Check for success message from payment return
        String successParam = request.getParameter("success");
        if (successParam != null && !successParam.isEmpty()) {
            request.setAttribute("success", successParam);
        }
        
        // Set baseURL
        request.setAttribute("baseURL", request.getContextPath());
        
        // Set title
        request.setAttribute("title", "Nạp Tiền - DatArena");
        
        // Forward to recharge page
        request.getRequestDispatcher("/views/recharge.jsp").forward(request, response);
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
        
        String amountStr = request.getParameter("amount");
        String paymentMethod = request.getParameter("paymentMethod");
        
        if (amountStr == null || amountStr.isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập số tiền cần nạp!");
            request.setAttribute("baseURL", request.getContextPath());
            request.setAttribute("title", "Nạp Tiền - DatArena");
            request.getRequestDispatcher("/views/recharge.jsp").forward(request, response);
            return;
        }
        
        try {
            BigDecimal amount = new BigDecimal(amountStr);
            
            // Validate amount
            if (amount.compareTo(BigDecimal.ZERO) <= 0) {
                request.setAttribute("error", "Số tiền nạp phải lớn hơn 0!");
                request.setAttribute("baseURL", request.getContextPath());
                request.setAttribute("title", "Nạp Tiền - DatArena");
                request.getRequestDispatcher("/views/recharge.jsp").forward(request, response);
                return;
            }
            
            if (amount.compareTo(new BigDecimal("10000")) < 0) {
                request.setAttribute("error", "Số tiền nạp tối thiểu là 10,000 VNĐ!");
                request.setAttribute("baseURL", request.getContextPath());
                request.setAttribute("title", "Nạp Tiền - DatArena");
                request.getRequestDispatcher("/views/recharge.jsp").forward(request, response);
                return;
            }
            
            if (amount.compareTo(new BigDecimal("100000000")) > 0) {
                request.setAttribute("error", "Số tiền nạp tối đa là 100,000,000 VNĐ!");
                request.setAttribute("baseURL", request.getContextPath());
                request.setAttribute("title", "Nạp Tiền - DatArena");
                request.getRequestDispatcher("/views/recharge.jsp").forward(request, response);
                return;
            }
            
            // Generate order code for recharge
            String orderCode = "RECHARGE_" + System.currentTimeMillis() + "_" + user.getId();
            String orderInfo = "Nap tien vao tai khoan - " + amount + " VND";
            
            // Redirect to VNPay payment
            if ("VNPAY".equals(paymentMethod) || paymentMethod == null) {
                String redirectUrl = "vnpay-payment?amount=" + amount.intValue() 
                        + "&orderCode=" + orderCode 
                        + "&orderInfo=" + java.net.URLEncoder.encode(orderInfo, "UTF-8")
                        + "&type=recharge";
                response.sendRedirect(redirectUrl);
            } else {
                request.setAttribute("error", "Phương thức thanh toán không hợp lệ!");
                request.setAttribute("baseURL", request.getContextPath());
                request.setAttribute("title", "Nạp Tiền - DatArena");
                request.getRequestDispatcher("/views/recharge.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Số tiền không hợp lệ!");
            request.setAttribute("baseURL", request.getContextPath());
            request.setAttribute("title", "Nạp Tiền - DatArena");
            request.getRequestDispatcher("/views/recharge.jsp").forward(request, response);
        }
    }
}


