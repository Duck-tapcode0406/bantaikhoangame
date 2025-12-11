package data.dao;

import model.User;
import java.math.BigDecimal;

/**
 * User DAO Interface
 * @author DatArena
 */
public interface UserDao {
    /**
     * Find user by email/phone and password
     */
    User findUser(String emailOrPhone, String password);
    
    /**
     * Find user by email/phone
     */
    User findUser(String emailOrPhone);
    
    /**
     * Find user by ID
     */
    User findUserById(int id);
    
    /**
     * Create new user
     */
    boolean createUser(User user);
    
    /**
     * Check if email exists
     */
    boolean emailExists(String email);
    
    /**
     * Check if phone exists
     */
    boolean phoneExists(String phone);
    
    /**
     * Update user
     */
    boolean updateUser(User user);
    
    /**
     * Update user balance (add amount)
     * @param userId User ID
     * @param amount Amount to add (can be negative for deduction)
     * @return true if successful
     */
    boolean updateBalance(int userId, BigDecimal amount);
    
    /**
     * Get user balance
     * @param userId User ID
     * @return Current balance
     */
    BigDecimal getBalance(int userId);
    
    /**
     * Get all users (for admin)
     */
    java.util.List<User> getAllUsers();
    
    /**
     * Delete user (for admin)
     */
    boolean deleteUser(int id);
    
    /**
     * Update user role (for admin)
     */
    boolean updateUserRole(int id, String role);
    
    /**
     * Ban/Unban user (for admin)
     */
    boolean banUser(int id, boolean banned);
}





