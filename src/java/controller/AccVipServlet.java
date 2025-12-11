package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import database.Database;
import data.dao.AccountDao;

/**
 * ACC VIP Page Servlet - Hiển thị tất cả acc VIP
 * @author DatArena
 */
@WebServlet(name = "AccVipServlet", urlPatterns = {"/accvip"})
public class AccVipServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        // Set baseURL
        String contextPath = request.getContextPath();
        request.setAttribute("baseURL", contextPath);
        
        // Set title
        request.setAttribute("title", "ACC VIP Giá Trị Cao - DatArena");
        
        try {
            // Load VIP accounts (price >= 20 triệu)
            AccountDao accountDao = Database.getAccountDao();
            request.setAttribute("listVipAccount", accountDao.getVipAccounts());
        } catch (Exception ex) {
            ex.printStackTrace();
            request.setAttribute("listVipAccount", new java.util.ArrayList<>());
        }
        
        request.getRequestDispatcher("/views/acc-vip.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}







