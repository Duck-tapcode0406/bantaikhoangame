package controller.admin;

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
import data.dao.UserDao;
import model.User;

/**
 * Admin User Management Servlet
 * @author DatArena
 */
@WebServlet(name = "AdminUserServlet", urlPatterns = {"/admin/users"})
public class AdminUserServlet extends HttpServlet {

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
        
        UserDao userDao = Database.getUserDao();
        String action = request.getParameter("action");
        
        if ("new".equals(action)) {
            // New user form
            request.setAttribute("title", "Thêm Người Dùng Mới - Admin");
            request.getRequestDispatcher("/views/admin/user-form.jsp").forward(request, response);
            return;
        } else if ("edit".equals(action)) {
            // Edit user form
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    User editUser = userDao.findUserById(id);
                    request.setAttribute("editUser", editUser);
                    request.setAttribute("title", "Chỉnh Sửa Người Dùng - Admin");
                    request.getRequestDispatcher("/views/admin/user-form.jsp").forward(request, response);
                    return;
                } catch (NumberFormatException e) {
                    // Invalid ID
                }
            }
        }
        
        // List all users with search and filter
        List<User> allUsers = userDao.getAllUsers();
        List<User> filteredUsers = allUsers;
        
        String search = request.getParameter("search");
        String roleFilter = request.getParameter("role");
        
        if (search != null && !search.isEmpty()) {
            final String searchLower = search.toLowerCase();
            filteredUsers = allUsers.stream()
                .filter(u -> 
                    (u.getName() != null && u.getName().toLowerCase().contains(searchLower)) ||
                    (u.getEmail() != null && u.getEmail().toLowerCase().contains(searchLower)) ||
                    (u.getPhone() != null && u.getPhone().contains(search))
                )
                .collect(java.util.stream.Collectors.toList());
        }
        
        if (roleFilter != null && !roleFilter.isEmpty()) {
            filteredUsers = filteredUsers.stream()
                .filter(u -> roleFilter.equals(u.getRole()))
                .collect(java.util.stream.Collectors.toList());
        }
        
        request.setAttribute("users", filteredUsers);
        request.setAttribute("title", "Quản Lý Người Dùng - Admin");
        request.getRequestDispatcher("/views/admin/users.jsp").forward(request, response);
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
        
        UserDao userDao = Database.getUserDao();
        String action = request.getParameter("action");
        
        if ("create".equals(action)) {
            // Create new user
            try {
                User newUser = new User();
                newUser.setName(request.getParameter("name"));
                newUser.setEmail(request.getParameter("email"));
                newUser.setPhone(request.getParameter("phone"));
                newUser.setPassword(request.getParameter("password"));
                String role = request.getParameter("role");
                if (role != null && ("admin".equals(role) || "user".equals(role))) {
                    newUser.setRole(role);
                } else {
                    newUser.setRole("user");
                }
                
                // Check if email already exists
                if (userDao.emailExists(newUser.getEmail())) {
                    response.sendRedirect("users?action=new&error=email_exists");
                    return;
                }
                
                if (userDao.createUser(newUser)) {
                    response.sendRedirect("users?success=create");
                } else {
                    response.sendRedirect("users?action=new&error=create");
                }
                return;
            } catch (Exception e) {
                response.sendRedirect("users?action=new&error=invalid");
                return;
            }
        } else if ("delete".equals(action)) {
            // Delete user
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    // Don't allow deleting yourself
                    if (id == user.getId()) {
                        response.sendRedirect("users?error=selfdelete");
                        return;
                    }
                    if (userDao.deleteUser(id)) {
                        response.sendRedirect("users?success=delete");
                    } else {
                        response.sendRedirect("users?error=delete");
                    }
                    return;
                } catch (NumberFormatException e) {
                    response.sendRedirect("users?error=invalid");
                    return;
                }
            }
        } else if ("update".equals(action)) {
            // Update user
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    User editUser = userDao.findUserById(id);
                    if (editUser != null) {
                        editUser.setName(request.getParameter("name"));
                        editUser.setPhone(request.getParameter("phone"));
                        String role = request.getParameter("role");
                        if (role != null && ("admin".equals(role) || "user".equals(role))) {
                            // Don't allow changing your own role
                            if (id == user.getId() && !"admin".equals(editUser.getRole())) {
                                response.sendRedirect("users?error=selfrole");
                                return;
                            }
                            userDao.updateUserRole(id, role);
                        }
                        if (userDao.updateUser(editUser)) {
                            response.sendRedirect("users?success=update");
                        } else {
                            response.sendRedirect("users?error=update");
                        }
                        return;
                    }
                } catch (NumberFormatException e) {
                    response.sendRedirect("users?error=invalid");
                    return;
                }
            }
        } else if ("updateBalance".equals(action)) {
            // Update user balance
            String idStr = request.getParameter("id");
            String amountStr = request.getParameter("amount");
            if (idStr != null && amountStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    BigDecimal amount = new BigDecimal(amountStr);
                    if (userDao.updateBalance(id, amount)) {
                        response.sendRedirect("users?success=balance");
                    } else {
                        response.sendRedirect("users?error=balance");
                    }
                    return;
                } catch (Exception e) {
                    response.sendRedirect("users?error=invalid");
                    return;
                }
            }
        } else if ("ban".equals(action)) {
            // Ban/Unban user
            String idStr = request.getParameter("id");
            String bannedStr = request.getParameter("banned");
            if (idStr != null && bannedStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    boolean banned = "true".equals(bannedStr);
                    // Don't allow banning yourself
                    if (id == user.getId()) {
                        response.sendRedirect("users?error=selfban");
                        return;
                    }
                    if (userDao.banUser(id, banned)) {
                        response.sendRedirect("users?success=" + (banned ? "ban" : "unban"));
                    } else {
                        response.sendRedirect("users?error=ban");
                    }
                    return;
                } catch (NumberFormatException e) {
                    response.sendRedirect("users?error=invalid");
                    return;
                }
            }
        }
        
        response.sendRedirect("users");
    }
}

