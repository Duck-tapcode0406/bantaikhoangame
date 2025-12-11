package data.impl;

import data.dao.UserDao;
import database.DBConnection;
import model.User;
import util.PasswordUtil;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * User DAO Implementation
 * Sử dụng BCrypt để hash và verify mật khẩu
 * @author DatArena
 */
public class UserImpl implements UserDao {
    
    private static final Logger LOGGER = Logger.getLogger(UserImpl.class.getName());
    
    @Override
    public User findUser(String emailOrPhone, String password) {
        // Với BCrypt, không thể so sánh hash trong SQL
        // Cần lấy user trước, sau đó verify password
        User user = findUser(emailOrPhone);
        
        if (user == null) {
            return null;
        }
        
        // Verify password với BCrypt
        String storedHash = user.getPassword();
        
        // Hỗ trợ backward compatibility: nếu là MD5 hash (32 ký tự hex), chuyển sang BCrypt
        // Nếu là BCrypt hash, verify trực tiếp
        if (PasswordUtil.isBCryptHash(storedHash)) {
            // BCrypt hash - verify trực tiếp
            if (PasswordUtil.verifyPassword(password, storedHash)) {
                return user;
            }
        } else {
            // Có thể là MD5 hash cũ - cần migrate
            // Tạm thời không hỗ trợ MD5, chỉ chấp nhận BCrypt
            // Để migrate, cần có plain password, nhưng ở đây không có
            LOGGER.log(Level.WARNING, "User {0} has non-BCrypt password hash. Please update password.", emailOrPhone);
            return null;
        }
        
        return null;
    }
    
    @Override
    public User findUser(String emailOrPhone) {
        String sql;
        if (emailOrPhone.contains("@")) {
            sql = "SELECT * FROM users WHERE email = ?";
        } else {
            sql = "SELECT * FROM users WHERE phone = ?";
        }
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, emailOrPhone);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new User(rs);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    @Override
    public User findUserById(int id) {
        String sql = "SELECT * FROM users WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new User(rs);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    @Override
    public boolean createUser(User user) {
        String sql = "INSERT INTO users (name, email, phone, password, role) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, user.getName());
            stmt.setString(2, user.getEmail());
            stmt.setString(3, user.getPhone());
            // Sử dụng BCrypt để hash password
            String hashedPassword = PasswordUtil.hashPassword(user.getPassword());
            stmt.setString(4, hashedPassword);
            stmt.setString(5, user.getRole() != null ? user.getRole() : "user");
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        } catch (Exception ex) {
            LOGGER.log(Level.SEVERE, "Error hashing password with BCrypt", ex);
            return false;
        }
    }
    
    @Override
    public boolean emailExists(String email) {
        String sql = "SELECT COUNT(*) FROM users WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }
    
    @Override
    public boolean phoneExists(String phone) {
        String sql = "SELECT COUNT(*) FROM users WHERE phone = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, phone);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }
    
    @Override
    public boolean updateUser(User user) {
        String sql = "UPDATE users SET name = ?, email = ?, phone = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, user.getName());
            stmt.setString(2, user.getEmail());
            stmt.setString(3, user.getPhone());
            stmt.setInt(4, user.getId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }
    
    @Override
    public boolean updateBalance(int userId, BigDecimal amount) {
        if (amount == null) {
            return false;
        }
        
        // Sử dụng transaction để đảm bảo tính nhất quán
        String sql = "UPDATE users SET balance = balance + ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setBigDecimal(1, amount);
            stmt.setInt(2, userId);
            int rowsAffected = stmt.executeUpdate();
            
            if (rowsAffected > 0) {
                // Kiểm tra balance không âm (nếu là trừ tiền)
                if (amount.compareTo(BigDecimal.ZERO) < 0) {
                    String checkSql = "SELECT balance FROM users WHERE id = ?";
                    try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                        checkStmt.setInt(1, userId);
                        try (ResultSet rs = checkStmt.executeQuery()) {
                            if (rs.next()) {
                                BigDecimal currentBalance = rs.getBigDecimal("balance");
                                if (currentBalance.compareTo(BigDecimal.ZERO) < 0) {
                                    // Rollback: balance không được âm
                                    conn.rollback();
                                    LOGGER.log(Level.WARNING, "Balance cannot be negative for user {0}", userId);
                                    return false;
                                }
                            }
                        }
                    }
                }
                return true;
            }
            return false;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, "Error updating balance for user " + userId, ex);
            return false;
        }
    }
    
    @Override
    public BigDecimal getBalance(int userId) {
        String sql = "SELECT balance FROM users WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    BigDecimal balance = rs.getBigDecimal("balance");
                    return balance != null ? balance : BigDecimal.ZERO;
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, "Error getting balance for user " + userId, ex);
        }
        return BigDecimal.ZERO;
    }
    
    @Override
    public java.util.List<User> getAllUsers() {
        java.util.List<User> list = new java.util.ArrayList<>();
        String sql = "SELECT * FROM users ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                list.add(new User(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    @Override
    public boolean deleteUser(int id) {
        String sql = "DELETE FROM users WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }
    
    @Override
    public boolean updateUserRole(int id, String role) {
        String sql = "UPDATE users SET role = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, role);
            stmt.setInt(2, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }
    
    @Override
    public boolean banUser(int id, boolean banned) {
        String sql = "UPDATE users SET banned = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setBoolean(1, banned);
            stmt.setInt(2, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }
}





