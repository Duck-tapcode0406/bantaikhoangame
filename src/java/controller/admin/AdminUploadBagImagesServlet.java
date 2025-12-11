package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import database.Database;
import data.dao.AccountDao;
import model.Account;
import model.User;

/**
 * Servlet để upload ảnh túi đồ cho tài khoản
 * @author DatArena
 */
@WebServlet(name = "AdminUploadBagImagesServlet", urlPatterns = {"/admin/upload-bag-images"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 1024 * 1024 * 10, // 10MB
    maxRequestSize = 1024 * 1024 * 50 // 50MB
)
public class AdminUploadBagImagesServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "assets/images/bag/";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"admin".equals(user.getRole())) {
            response.setStatus(HttpServletResponse.SC_FORBIDDEN);
            response.getWriter().write("{\"success\": false, \"message\": \"Unauthorized\"}");
            return;
        }
        
        String accountIdStr = request.getParameter("accountId");
        
        if (accountIdStr == null || accountIdStr.isEmpty()) {
            response.getWriter().write("{\"success\": false, \"message\": \"Missing account ID\"}");
            return;
        }
        
        try {
            int accountId = Integer.parseInt(accountIdStr);
            AccountDao accountDao = Database.getAccountDao();
            Account account = accountDao.getAccountById(accountId);
            
            if (account == null) {
                List<Account> allAccounts = accountDao.getAllAccountsForAdmin();
                account = allAccounts.stream()
                    .filter(a -> a.getId() == accountId)
                    .findFirst()
                    .orElse(null);
            }
            
            if (account == null) {
                response.getWriter().write("{\"success\": false, \"message\": \"Account not found\"}");
                return;
            }
            
            // Get upload directory
            String appPath = request.getServletContext().getRealPath("");
            String uploadPath = appPath + File.separator + UPLOAD_DIR;
            
            // Create directory if it doesn't exist
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            
            List<String> uploadedFiles = new ArrayList<>();
            
            // Get existing bag images
            List<String> existingImages = new ArrayList<>();
            String existingBagImages = account.getBagImages();
            if (existingBagImages != null && !existingBagImages.isEmpty()) {
                try {
                    JsonArray jsonArray = JsonParser.parseString(existingBagImages).getAsJsonArray();
                    for (int i = 0; i < jsonArray.size(); i++) {
                        existingImages.add(jsonArray.get(i).getAsString());
                    }
                } catch (Exception e) {
                    // Invalid JSON, start fresh
                }
            }
            
            // Process uploaded files
            for (Part part : request.getParts()) {
                if (part.getName().equals("bagImages") && part.getSize() > 0) {
                    String fileName = getFileName(part);
                    if (fileName != null && !fileName.isEmpty()) {
                        // Generate unique filename
                        String extension = "";
                        int lastDot = fileName.lastIndexOf('.');
                        if (lastDot > 0) {
                            extension = fileName.substring(lastDot);
                        }
                        String uniqueFileName = "bag_" + accountId + "_" + UUID.randomUUID().toString() + extension;
                        
                        // Save file
                        Path filePath = Paths.get(uploadPath + File.separator + uniqueFileName);
                        Files.copy(part.getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);
                        
                        uploadedFiles.add(uniqueFileName);
                    }
                }
            }
            
            // Combine existing and new images
            existingImages.addAll(uploadedFiles);
            
            // Update account with new bag images JSON
            Gson gson = new Gson();
            JsonArray jsonArray = gson.toJsonTree(existingImages).getAsJsonArray();
            account.setBagImages(jsonArray.toString());
            
            if (accountDao.updateAccount(account)) {
                JsonObject responseJson = new JsonObject();
                responseJson.addProperty("success", true);
                responseJson.addProperty("message", "Uploaded " + uploadedFiles.size() + " images");
                responseJson.add("images", jsonArray);
                response.getWriter().write(gson.toJson(responseJson));
            } else {
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to update account\"}");
            }
            
        } catch (Exception e) {
            response.getWriter().write("{\"success\": false, \"message\": \"Error: " + e.getMessage() + "\"}");
            e.printStackTrace();
        }
    }
    
    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        String[] tokens = contentDisposition.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return null;
    }
}


