package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import database.Database;
import data.dao.UserDao;
import data.dao.OrderDao;
import model.User;
import java.util.List;
import model.Order;

/**
 * Thông Tin Tài Khoản Servlet - Xem thông tin khách hàng
 * @author DatArena
 */
@WebServlet(name = "ThongTinTaiKhoanServlet", urlPatterns = {"/thongtintaikhoan"})
public class ThongTinTaiKhoanServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("dangnhap");
            return;
        }
        
        UserDao userDao = Database.getUserDao();
        User currentUser = userDao.findUserById(user.getId());
        if (currentUser != null) {
            session.setAttribute("user", currentUser);
            request.setAttribute("user", currentUser);
        } else {
            request.setAttribute("user", user);
        }
        
        OrderDao orderDao = Database.getOrderDao();
        List<Order> orders = orderDao.getOrdersByUserId(user.getId());
        request.setAttribute("orders", orders);
        request.setAttribute("title", "Thông Tin Tài Khoản - DatArena");
        request.getRequestDispatcher("/views/account-info.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("dangnhap");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("updateProfile".equals(action)) {
            String name = request.getParameter("name");
            String phone = request.getParameter("phone");
            
            UserDao userDao = Database.getUserDao();
            User currentUser = userDao.findUserById(user.getId());
            
            if (currentUser != null) {
                currentUser.setName(name);
                currentUser.setPhone(phone);
                
                if (userDao.updateUser(currentUser)) {
                    User updatedUser = userDao.findUserById(user.getId());
                    if (updatedUser != null) {
                        session.setAttribute("user", updatedUser);
                        request.setAttribute("user", updatedUser);
                        request.setAttribute("success", "Cập nhật thông tin thành công!");
                    }
                } else {
                    request.setAttribute("error", "Không thể cập nhật thông tin. Vui lòng thử lại.");
                }
            }
        } else if ("changePassword".equals(action)) {
            String currentPassword = request.getParameter("currentPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");
            
            if (newPassword == null || newPassword.length() < 6) {
                request.setAttribute("error", "Mật khẩu mới phải có ít nhất 6 ký tự!");
            } else if (!newPassword.equals(confirmPassword)) {
                request.setAttribute("error", "Mật khẩu xác nhận không khớp!");
            } else {
                request.setAttribute("error", "Chức năng đổi mật khẩu đang được phát triển.");
            }
        }
        
        OrderDao orderDao = Database.getOrderDao();
        List<Order> orders = orderDao.getOrdersByUserId(user.getId());
        request.setAttribute("orders", orders);
        
        UserDao userDao = Database.getUserDao();
        User currentUser = userDao.findUserById(user.getId());
        if (currentUser != null) {
            session.setAttribute("user", currentUser);
            request.setAttribute("user", currentUser);
        }
        
        request.setAttribute("title", "Thông Tin Tài Khoản - DatArena");
        request.getRequestDispatcher("/views/account-info.jsp").forward(request, response);
    }
}





