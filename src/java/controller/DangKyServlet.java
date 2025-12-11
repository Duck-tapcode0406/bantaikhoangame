package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import database.Database;
import data.dao.UserDao;
import model.User;

/**
 * Register Servlet
 * @author DatArena
 */
@WebServlet(name = "DangKyServlet", urlPatterns = {"/dangky"})
public class DangKyServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        // Set baseURL
        request.setAttribute("baseURL", request.getContextPath());
        
        // Set title
        request.setAttribute("title", "Đăng Ký - DatArena");
        
        // Forward to register.jsp
        request.getRequestDispatcher("/views/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        // Set baseURL
        request.setAttribute("baseURL", request.getContextPath());
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        
        if (name == null || email == null || password == null || 
            name.isEmpty() || email.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin!");
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }
        
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu xác nhận không khớp!");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }
        
        if (password.length() < 6) {
            request.setAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự!");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }
        
        UserDao userDao = Database.getUserDao();
        
        // Check if email exists
        if (userDao.emailExists(email)) {
            request.setAttribute("error", "Email này đã được sử dụng!");
            request.setAttribute("name", name);
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }
        
        // Create new user
        User newUser = new User(name, email, null, password);
        boolean success = userDao.createUser(newUser);
        
        if (success) {
            request.setAttribute("success", "Đăng ký thành công! Vui lòng đăng nhập.");
            response.sendRedirect("dangnhap");
        } else {
            request.setAttribute("error", "Đăng ký thất bại! Vui lòng thử lại.");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
        }
    }
}
