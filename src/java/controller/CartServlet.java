package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import database.Database;
import data.dao.AccountDao;
import model.Account;

/**
 * Cart Servlet - Manage shopping cart
 * @author DatArena
 */
@WebServlet(name = "CartServlet", urlPatterns = {"/giohang"})
public class CartServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        
        @SuppressWarnings("unchecked")
        List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cartItems");
        if (cartItems == null) {
            cartItems = new ArrayList<>();
        }
        
        double total = 0;
        for (CartItem item : cartItems) {
            total += item.getAccount().getPrice().doubleValue();
        }
        
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartTotal", total);
        request.setAttribute("title", "Giỏ Hàng - DatArena");
        request.setAttribute("baseURL", request.getContextPath());
        
        request.getRequestDispatcher("/views/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        
        @SuppressWarnings("unchecked")
        List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cartItems");
        if (cartItems == null) {
            cartItems = new ArrayList<>();
        }
        
        PrintWriter out = response.getWriter();
        
        if ("add".equals(action)) {
            String accountIdStr = request.getParameter("id");
            if (accountIdStr != null) {
                try {
                    int accountId = Integer.parseInt(accountIdStr);
                    AccountDao accountDao = Database.getAccountDao();
                    Account account = accountDao.getAccountById(accountId);
                    
                    if (account != null) {
                        boolean exists = false;
                        for (CartItem item : cartItems) {
                            if (item.getAccount().getId() == accountId) {
                                exists = true;
                                break;
                            }
                        }
                        
                        if (!exists) {
                            cartItems.add(new CartItem(account));
                            session.setAttribute("cartItems", cartItems);
                            out.print("{\"success\":true,\"message\":\"Đã thêm vào giỏ hàng\"}");
                        } else {
                            out.print("{\"success\":false,\"message\":\"Sản phẩm đã có trong giỏ hàng\"}");
                        }
                    } else {
                        out.print("{\"success\":false,\"message\":\"Không tìm thấy sản phẩm\"}");
                    }
                } catch (NumberFormatException e) {
                    out.print("{\"success\":false,\"message\":\"ID không hợp lệ\"}");
                }
            }
        } else if ("remove".equals(action)) {
            String accountIdStr = request.getParameter("id");
            if (accountIdStr != null) {
                try {
                    int accountId = Integer.parseInt(accountIdStr);
                    cartItems.removeIf(item -> item.getAccount().getId() == accountId);
                    session.setAttribute("cartItems", cartItems);
                    out.print("{\"success\":true,\"message\":\"Đã xóa khỏi giỏ hàng\"}");
                } catch (NumberFormatException e) {
                    out.print("{\"success\":false,\"message\":\"ID không hợp lệ\"}");
                }
            }
        } else if ("clear".equals(action)) {
            cartItems.clear();
            session.setAttribute("cartItems", cartItems);
            out.print("{\"success\":true,\"message\":\"Đã xóa toàn bộ giỏ hàng\"}");
        } else {
            out.print("{\"success\":false,\"message\":\"Action không hợp lệ\"}");
        }
        
        out.flush();
    }
    
    /**
     * Cart Item inner class
     */
    public static class CartItem {
        private Account account;
        
        public CartItem(Account account) {
            this.account = account;
        }
        
        public Account getAccount() {
            return account;
        }
        
        public void setAccount(Account account) {
            this.account = account;
        }
    }
}
