package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "MuaHangServlet", urlPatterns = {"/muahang"})
public class MuaHangServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("dangnhap");
            return;
        }
        
        String id = request.getParameter("id");
        
        if (id == null || id.isEmpty()) {
            response.sendRedirect("");
            return;
        }
        
        try {
            int accountId = Integer.parseInt(id);
            
            request.setAttribute("title", "Mua Hàng - DatArena");
            
            database.Database.getAccountDao();
            data.dao.AccountDao accountDao = database.Database.getAccountDao();
            model.Account account = accountDao.getAccountById(accountId);
            
            if (account == null) {
                response.sendRedirect("");
                return;
            }
            
            request.setAttribute("account", account);
            request.getRequestDispatcher("/views/purchase.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect("");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("dangnhap");
            return;
        }
        
        response.sendRedirect("lichsudonhang");
    }
}


