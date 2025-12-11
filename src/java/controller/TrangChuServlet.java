//package controller;
//
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import java.io.IOException;
//import database.Database;
//import data.dao.AccountDao;
//import data.dao.CategoryDao;
//
///**
// * Home Page Servlet
// * @author DatArena
// */
//@WebServlet(name = "TrangChuServlet", urlPatterns = {"/trangchu"})
//public class TrangChuServlet extends HttpServlet {
//
//    @Override
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//        // Set encoding
//        request.setCharacterEncoding("UTF-8");
//        response.setContentType("text/html;charset=UTF-8");
//        
//        // Set baseURL for JSP
//        String contextPath = request.getContextPath();
//        request.setAttribute("baseURL", contextPath);
//        
//        // Set title
//        request.setAttribute("title", "Trang Chủ - DatArena");
//        
//        try {
//            // Load VIP accounts
//            AccountDao accountDao = Database.getAccountDao();
//            request.setAttribute("listVipAccount", accountDao.getVipAccounts() != null ? accountDao.getVipAccounts() : new java.util.ArrayList<>());
//            
//            // Load all accounts
//            request.setAttribute("listAccount", accountDao.getAllAccounts() != null ? accountDao.getAllAccounts() : new java.util.ArrayList<>());
//            
//            // Load categories
//            CategoryDao categoryDao = Database.getCategoryDao();
//            request.setAttribute("listCategory", categoryDao.getAllCategories() != null ? categoryDao.getAllCategories() : new java.util.ArrayList<>());
//        } catch (Exception ex) {
//            // Log error but don't break the page
//            ex.printStackTrace();
//            // Set empty lists if there's an error
//            request.setAttribute("listVipAccount", new java.util.ArrayList<>());
//            request.setAttribute("listAccount", new java.util.ArrayList<>());
//            request.setAttribute("listCategory", new java.util.ArrayList<>());
//        }
//        
//        request.getRequestDispatcher("/views/home.jsp").forward(request, response);
//    }
//
//    @Override
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//        doGet(request, response);
//    }
//}
