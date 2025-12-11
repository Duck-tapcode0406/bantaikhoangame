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
import model.User;

/**
 * Login Servlet
 * @author DatArena
 */
@WebServlet(name = "DangNhapServlet", urlPatterns = {"/dangnhap"})
public class DangNhapServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        request.setAttribute("baseURL", request.getContextPath());
        request.setAttribute("title", "Đăng Nhập - DatArena");
        request.getRequestDispatcher("/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        String emailOrPhone = request.getParameter("email");
        String password = request.getParameter("password");
        
        if (emailOrPhone == null || password == null || emailOrPhone.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin!");
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
            return;
        }
        
        UserDao userDao = Database.getUserDao();
        User user = userDao.findUser(emailOrPhone, password);
        
        if (user != null) {
            if (user.isBanned()) {
                request.setAttribute("error", "Tài khoản của bạn đã bị khóa. Vui lòng liên hệ quản trị viên!");
                request.getRequestDispatcher("/views/login.jsp").forward(request, response);
                return;
            }
            
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            
            String userRole = user.getRole();
            String returnUrl = request.getParameter("returnUrl");
            
            if (returnUrl != null && !returnUrl.isEmpty()) {
                response.sendRedirect(returnUrl);
                return;
            }
            
            if (userRole != null && "admin".equalsIgnoreCase(userRole.trim())) {
                response.sendRedirect(request.getContextPath() + "/admin");
            } else {
                response.sendRedirect(request.getContextPath() + "/trangchu");
            }
        } else {
            request.setAttribute("error", "Email/Phone hoặc mật khẩu không đúng!");
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
        }
    }
}
