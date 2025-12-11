package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import database.Database;
import data.dao.AccountDao;
import data.dao.CategoryDao;
import model.Account;
import model.User;

/**
 * Admin Account Management Servlet
 * @author DatArena
 */
@MultipartConfig(
    maxFileSize = 10 * 1024 * 1024, // 10MB
    maxRequestSize = 50 * 1024 * 1024 // 50MB
)
@WebServlet(name = "AdminAccountServlet", urlPatterns = {"/admin/accounts"})
public class AdminAccountServlet extends HttpServlet {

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
        
        AccountDao accountDao = Database.getAccountDao();
        CategoryDao categoryDao = Database.getCategoryDao();
        
        String action = request.getParameter("action");
        
        if ("edit".equals(action)) {
            // Edit account form
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    Account account = accountDao.getAccountById(id);
                    if (account == null) {
                        // Try to get from admin list (including sold)
                        List<Account> allAccounts = accountDao.getAllAccountsForAdmin();
                        account = allAccounts.stream()
                            .filter(a -> a.getId() == id)
                            .findFirst()
                            .orElse(null);
                    }
                    request.setAttribute("account", account);
                    request.setAttribute("categories", categoryDao.getAllCategories());
                    request.setAttribute("title", "Chỉnh Sửa Tài Khoản - Admin");
                    request.getRequestDispatcher("/views/admin/account-form.jsp").forward(request, response);
                    return;
                } catch (NumberFormatException e) {
                    // Invalid ID
                }
            }
        } else if ("new".equals(action)) {
            // New account form
            request.setAttribute("categories", categoryDao.getAllCategories());
            request.setAttribute("title", "Thêm Tài Khoản Mới - Admin");
            request.getRequestDispatcher("/views/admin/account-form.jsp").forward(request, response);
            return;
        }
        
        // List all accounts
        List<Account> accounts = accountDao.getAllAccountsForAdmin();
        request.setAttribute("accounts", accounts);
        request.setAttribute("title", "Quản Lý Tài Khoản - Admin");
        request.getRequestDispatcher("/views/admin/accounts.jsp").forward(request, response);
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
        
        AccountDao accountDao = Database.getAccountDao();
        String action = request.getParameter("action");
        
        if ("delete".equals(action)) {
            // Delete account
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    if (accountDao.deleteAccount(id)) {
                        response.sendRedirect("accounts?success=delete");
                    } else {
                        response.sendRedirect("accounts?error=delete");
                    }
                    return;
                } catch (NumberFormatException e) {
                    response.sendRedirect("accounts?error=invalid");
                    return;
                }
            }
        } else if ("save".equals(action)) {
            // Save account (create or update)
            String idStr = request.getParameter("id");
            Account account;
            
            if (idStr != null && !idStr.isEmpty()) {
                // Update existing
                try {
                    int id = Integer.parseInt(idStr);
                    account = accountDao.getAccountById(id);
                    if (account == null) {
                        List<Account> allAccounts = accountDao.getAllAccountsForAdmin();
                        account = allAccounts.stream()
                            .filter(a -> a.getId() == id)
                            .findFirst()
                            .orElse(new Account());
                        account.setId(id);
                    }
                } catch (NumberFormatException e) {
                    account = new Account();
                }
            } else {
                // Create new
                account = new Account();
            }
            
            // Set account properties
            try {
                account.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
                account.setAccountName(request.getParameter("accountName"));
                account.setRank(request.getParameter("rank"));
                account.setLevel(Integer.parseInt(request.getParameter("level")));
                account.setNumChampions(Integer.parseInt(request.getParameter("numChampions")));
                account.setNumSkins(Integer.parseInt(request.getParameter("numSkins")));
                
                // Skin details
                String numSkinsSSStr = request.getParameter("numSkinsSS");
                if (numSkinsSSStr != null && !numSkinsSSStr.isEmpty()) {
                    account.setNumSkinsSS(Integer.parseInt(numSkinsSSStr));
                }
                String numSkinsSSSStr = request.getParameter("numSkinsSSS");
                if (numSkinsSSSStr != null && !numSkinsSSSStr.isEmpty()) {
                    account.setNumSkinsSSS(Integer.parseInt(numSkinsSSSStr));
                }
                String numSkinsLimitedStr = request.getParameter("numSkinsLimited");
                if (numSkinsLimitedStr != null && !numSkinsLimitedStr.isEmpty()) {
                    account.setNumSkinsLimited(Integer.parseInt(numSkinsLimitedStr));
                }
                
                String numRunesStr = request.getParameter("numRunes");
                if (numRunesStr != null && !numRunesStr.isEmpty()) {
                    account.setNumRunes(Integer.parseInt(numRunesStr));
                }
                
                account.setGold(Long.parseLong(request.getParameter("gold")));
                account.setVouchers(Long.parseLong(request.getParameter("vouchers")));
                account.setHasEmailBinding("on".equals(request.getParameter("hasEmailBinding")));
                account.setHasPhoneBinding("on".equals(request.getParameter("hasPhoneBinding")));
                account.setHasPhoneNumber("on".equals(request.getParameter("hasPhoneNumber")));
                account.setServer(request.getParameter("server"));
                account.setDescription(request.getParameter("description"));
                account.setImage(request.getParameter("image"));
                account.setPrice(new BigDecimal(request.getParameter("price")));
                
                String originalPriceStr = request.getParameter("originalPrice");
                if (originalPriceStr != null && !originalPriceStr.isEmpty()) {
                    account.setOriginalPrice(new BigDecimal(originalPriceStr));
                }
                String discountStr = request.getParameter("discount");
                if (discountStr != null && !discountStr.isEmpty()) {
                    account.setDiscount(Integer.parseInt(discountStr));
                }
                account.setStatus("on".equals(request.getParameter("status")));
                account.setLoginUsername(request.getParameter("loginUsername"));
                account.setLoginPassword(request.getParameter("loginPassword"));
                
                // Additional fields
                account.setPreviousRank(request.getParameter("previousRank"));
                String winRateStr = request.getParameter("winRate");
                if (winRateStr != null && !winRateStr.isEmpty()) {
                    account.setWinRate(Integer.parseInt(winRateStr));
                }
                String nameCardsStr = request.getParameter("nameCards");
                if (nameCardsStr != null && !nameCardsStr.isEmpty()) {
                    account.setNameCards(Integer.parseInt(nameCardsStr));
                }
                String preciousStonesStr = request.getParameter("preciousStones");
                if (preciousStonesStr != null && !preciousStonesStr.isEmpty()) {
                    account.setPreciousStones(Integer.parseInt(preciousStonesStr));
                }
                String totalMatchesStr = request.getParameter("totalMatches");
                if (totalMatchesStr != null && !totalMatchesStr.isEmpty()) {
                    account.setTotalMatches(Integer.parseInt(totalMatchesStr));
                }
                String reputationStr = request.getParameter("reputation");
                if (reputationStr != null && !reputationStr.isEmpty()) {
                    account.setReputation(Integer.parseInt(reputationStr));
                }
                account.setBadge(request.getParameter("badge"));
                String militaryMeritStr = request.getParameter("militaryMerit");
                if (militaryMeritStr != null && !militaryMeritStr.isEmpty()) {
                    account.setMilitaryMerit(Long.parseLong(militaryMeritStr));
                }
                
                boolean success;
                if (account.getId() > 0) {
                    success = accountDao.updateAccount(account);
                } else {
                    success = accountDao.createAccount(account);
                }
                
                if (success) {
                    response.sendRedirect("accounts?success=save");
                } else {
                    response.sendRedirect("accounts?error=save");
                }
                return;
            } catch (Exception e) {
                response.sendRedirect("accounts?error=invalid");
                return;
            }
        }
        
        response.sendRedirect("accounts");
    }
}

