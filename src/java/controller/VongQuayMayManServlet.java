package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import database.Database;
import data.dao.UserDao;
import model.User;
import model.Prize;

@WebServlet(name = "VongQuayMayManServlet", urlPatterns = {"/vongquaymayman"})
public class VongQuayMayManServlet extends HttpServlet {
    
    private static final BigDecimal SPIN_COST = new BigDecimal("7000");
    
    // Định nghĩa các phần thưởng
    private List<Prize> getPrizes() {
        List<Prize> prizes = new ArrayList<>();
        prizes.add(new Prize(1, "Acc 100k-200k (Đặc biệt)", "account", "100000-200000", 5));
        prizes.add(new Prize(2, "Acc <= 50k", "account", "0-50000", 10));
        prizes.add(new Prize(3, "Thẻ giảm giá 30%", "discount", "30", 15));
        prizes.add(new Prize(4, "Thẻ giảm giá 20%", "discount", "20", 20));
        prizes.add(new Prize(5, "Thẻ giảm giá 10%", "discount", "10", 25));
        prizes.add(new Prize(6, "Chúc bạn may mắn lần sau", "nothing", "0", 25));
        return prizes;
    }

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
        
        // Reload user để lấy balance mới nhất
        UserDao userDao = Database.getUserDao();
        User currentUser = userDao.findUserById(user.getId());
        if (currentUser != null) {
            session.setAttribute("user", currentUser);
            request.setAttribute("user", currentUser);
        }
        
        // Set title
        request.setAttribute("title", "Vòng Quay May Mắn - DatArena");
        
        // Load danh sách phần thưởng
        List<Prize> prizes = getPrizes();
        request.setAttribute("prizes", prizes);
        request.setAttribute("spinCost", SPIN_COST);
        
        // Forward to lucky-wheel.jsp
        request.getRequestDispatcher("/views/lucky-wheel.jsp").forward(request, response);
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
        
        UserDao userDao = Database.getUserDao();
        User currentUser = userDao.findUserById(user.getId());
        
        if (currentUser == null) {
            request.setAttribute("error", "Không tìm thấy thông tin người dùng!");
            doGet(request, response);
            return;
        }
        
        // Kiểm tra số dư
        if (currentUser.getBalance().compareTo(SPIN_COST) < 0) {
            request.setAttribute("error", "Số dư không đủ! Bạn cần ít nhất " + SPIN_COST + " VNĐ để quay.");
            request.setAttribute("user", currentUser);
            request.setAttribute("prizes", getPrizes());
            request.setAttribute("spinCost", SPIN_COST);
            request.setAttribute("title", "Vòng Quay May Mắn - DatArena");
            request.getRequestDispatcher("/views/lucky-wheel.jsp").forward(request, response);
            return;
        }
        
        // Trừ tiền
        boolean deducted = userDao.updateBalance(currentUser.getId(), SPIN_COST.negate());
        if (!deducted) {
            request.setAttribute("error", "Không thể trừ tiền! Vui lòng thử lại.");
            request.setAttribute("user", currentUser);
            request.setAttribute("prizes", getPrizes());
            request.setAttribute("spinCost", SPIN_COST);
            request.setAttribute("title", "Vòng Quay May Mắn - DatArena");
            request.getRequestDispatcher("/views/lucky-wheel.jsp").forward(request, response);
            return;
        }
        
        // Quay thưởng
        Prize selectedPrize = spinWheel();
        
        // Reload user để lấy balance mới
        User updatedUser = userDao.findUserById(currentUser.getId());
        if (updatedUser != null) {
            session.setAttribute("user", updatedUser);
            request.setAttribute("user", updatedUser);
        }
        
        // Set kết quả
        request.setAttribute("prize", selectedPrize);
        request.setAttribute("prizes", getPrizes());
        request.setAttribute("spinCost", SPIN_COST);
        request.setAttribute("title", "Vòng Quay May Mắn - DatArena");
        
        if ("nothing".equals(selectedPrize.getType())) {
            request.setAttribute("message", "Chúc bạn may mắn lần sau!");
        } else {
            request.setAttribute("success", "Chúc mừng! Bạn đã nhận được: " + selectedPrize.getName());
        }
        
        // Forward back to lucky-wheel.jsp
        request.getRequestDispatcher("/views/lucky-wheel.jsp").forward(request, response);
    }
    
    /**
     * Quay vòng quay và trả về phần thưởng
     */
    private Prize spinWheel() {
        List<Prize> prizes = getPrizes();
        Random random = new Random();
        
        // Tính tổng probability
        int totalProbability = 0;
        for (Prize prize : prizes) {
            totalProbability += prize.getProbability();
        }
        
        // Random theo probability
        int randomValue = random.nextInt(totalProbability);
        int currentSum = 0;
        
        for (Prize prize : prizes) {
            currentSum += prize.getProbability();
            if (randomValue < currentSum) {
                return prize;
            }
        }
        
        // Fallback: trả về phần thưởng cuối cùng
        return prizes.get(prizes.size() - 1);
    }
}







