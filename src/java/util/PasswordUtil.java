package util;

import org.mindrot.jbcrypt.BCrypt;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Password Utility Class
 * Sử dụng BCrypt để hash và verify mật khẩu
 * 
 * @author DatArena
 */
public class PasswordUtil {
    
    private static final Logger LOGGER = Logger.getLogger(PasswordUtil.class.getName());
    
    // Số vòng lặp (rounds) cho BCrypt - giá trị từ 4-31, mặc định 10
    // Giá trị cao hơn = an toàn hơn nhưng chậm hơn
    private static final int BCRYPT_ROUNDS = 10;
    
    /**
     * Hash mật khẩu sử dụng BCrypt
     * 
     * @param plainPassword Mật khẩu gốc (plain text)
     * @return Mật khẩu đã được hash
     */
    public static String hashPassword(String plainPassword) {
        if (plainPassword == null || plainPassword.trim().isEmpty()) {
            throw new IllegalArgumentException("Password cannot be null or empty");
        }
        
        try {
            // BCrypt tự động tạo salt và hash password
            String hashedPassword = BCrypt.hashpw(plainPassword, BCrypt.gensalt(BCRYPT_ROUNDS));
            return hashedPassword;
        } catch (Exception ex) {
            LOGGER.log(Level.SEVERE, "Error hashing password", ex);
            throw new RuntimeException("Failed to hash password", ex);
        }
    }
    
    /**
     * Hash mật khẩu với số rounds tùy chỉnh
     * 
     * @param plainPassword Mật khẩu gốc
     * @param rounds Số rounds (4-31)
     * @return Mật khẩu đã được hash
     */
    public static String hashPassword(String plainPassword, int rounds) {
        if (plainPassword == null || plainPassword.trim().isEmpty()) {
            throw new IllegalArgumentException("Password cannot be null or empty");
        }
        
        if (rounds < 4 || rounds > 31) {
            throw new IllegalArgumentException("Rounds must be between 4 and 31");
        }
        
        try {
            String hashedPassword = BCrypt.hashpw(plainPassword, BCrypt.gensalt(rounds));
            return hashedPassword;
        } catch (Exception ex) {
            LOGGER.log(Level.SEVERE, "Error hashing password", ex);
            throw new RuntimeException("Failed to hash password", ex);
        }
    }
    
    /**
     * Verify mật khẩu với hash đã lưu
     * 
     * @param plainPassword Mật khẩu gốc cần kiểm tra
     * @param hashedPassword Hash đã lưu trong database
     * @return true nếu mật khẩu khớp, false nếu không khớp
     */
    public static boolean verifyPassword(String plainPassword, String hashedPassword) {
        if (plainPassword == null || plainPassword.trim().isEmpty()) {
            return false;
        }
        
        if (hashedPassword == null || hashedPassword.trim().isEmpty()) {
            return false;
        }
        
        try {
            // BCrypt tự động extract salt từ hashedPassword và so sánh
            return BCrypt.checkpw(plainPassword, hashedPassword);
        } catch (Exception ex) {
            LOGGER.log(Level.WARNING, "Error verifying password", ex);
            return false;
        }
    }
    
    /**
     * Kiểm tra xem một chuỗi có phải là BCrypt hash không
     * 
     * @param hash Chuỗi cần kiểm tra
     * @return true nếu là BCrypt hash hợp lệ
     */
    public static boolean isBCryptHash(String hash) {
        if (hash == null || hash.trim().isEmpty()) {
            return false;
        }
        
        // BCrypt hash bắt đầu với $2a$, $2b$, hoặc $2y$ và có độ dài 60 ký tự
        return hash.startsWith("$2a$") || hash.startsWith("$2b$") || hash.startsWith("$2y$");
    }
    
    /**
     * Migrate từ MD5 hash sang BCrypt (helper method)
     * Sử dụng khi cần migrate dữ liệu cũ
     * 
     * @param md5Hash MD5 hash cũ
     * @param plainPassword Mật khẩu gốc (nếu có)
     * @return BCrypt hash mới
     */
    public static String migrateFromMD5(String md5Hash, String plainPassword) {
        if (plainPassword == null || plainPassword.trim().isEmpty()) {
            throw new IllegalArgumentException("Plain password is required for migration");
        }
        
        // Hash lại với BCrypt
        return hashPassword(plainPassword);
    }
}








