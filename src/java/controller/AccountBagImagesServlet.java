package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import database.Database;
import data.dao.AccountDao;
import model.Account;

/**
 * Servlet để lấy danh sách ảnh của tài khoản (bag, skin, hero, gem)
 * @author DatArena
 */
@WebServlet(name = "AccountImagesServlet", urlPatterns = {"/api/account-images"})
public class AccountBagImagesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String idStr = request.getParameter("id");
        String type = request.getParameter("type"); // bag, skin, hero, gem
        
        Gson gson = new Gson();
        JsonObject jsonResponse = new JsonObject();
        
        if (idStr == null || idStr.isEmpty()) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Missing account ID");
            response.getWriter().write(gson.toJson(jsonResponse));
            return;
        }
        
        if (type == null || type.isEmpty()) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Missing image type");
            response.getWriter().write(gson.toJson(jsonResponse));
            return;
        }
        
        try {
            int accountId = Integer.parseInt(idStr);
            AccountDao accountDao = Database.getAccountDao();
            Account account = accountDao.getAccountById(accountId);
            
            if (account == null) {
                // Try to get from admin list (including sold)
                List<Account> allAccounts = accountDao.getAllAccountsForAdmin();
                account = allAccounts.stream()
                    .filter(a -> a.getId() == accountId)
                    .findFirst()
                    .orElse(null);
            }
            
            if (account == null) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Account not found");
                response.getWriter().write(gson.toJson(jsonResponse));
                return;
            }
            
            // Get images from account based on type
            List<String> images = getImages(account, type);
            
            jsonResponse.addProperty("success", true);
            jsonResponse.add("images", gson.toJsonTree(images).getAsJsonArray());
            response.getWriter().write(gson.toJson(jsonResponse));
            
        } catch (NumberFormatException e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Invalid account ID");
            response.getWriter().write(gson.toJson(jsonResponse));
        } catch (Exception e) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Error: " + e.getMessage());
            response.getWriter().write(gson.toJson(jsonResponse));
        }
    }
    
    private List<String> getImages(Account account, String type) {
        List<String> images = new ArrayList<>();
        String imagesJson = null;
        
        switch (type) {
            case "bag":
                imagesJson = account.getBagImages();
                break;
            case "skin":
                imagesJson = account.getSkinImages();
                break;
            case "hero":
                imagesJson = account.getHeroImages();
                break;
            case "gem":
                imagesJson = account.getGemImages();
                break;
        }
        
        if (imagesJson != null && !imagesJson.isEmpty()) {
            try {
                JsonArray jsonArray = JsonParser.parseString(imagesJson).getAsJsonArray();
                for (int i = 0; i < jsonArray.size(); i++) {
                    images.add(jsonArray.get(i).getAsString());
                }
            } catch (Exception e) {
                // Invalid JSON, return empty list
            }
        }
        
        return images;
    }
}

