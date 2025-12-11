package util;

import java.util.Scanner;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Generate Password Hash Utility
 * Class này dùng để generate BCrypt hash từ password
 * Có thể sử dụng để:
 * - Test BCrypt functionality
 * - Generate hash cho migration script
 * - Verify password hashing
 * 
 * @author DatArena
 */
public class GeneratePasswordHash {
    
    private static final Logger LOGGER = Logger.getLogger(GeneratePasswordHash.class.getName());
    
    /**
     * Main method để chạy từ command line
     * 
     * @param args 
     *   - Không có args: chạy interactive mode
     *   - 1 arg (password): generate hash cho password đó
     *   - 2 args (password, rounds): generate hash với rounds tùy chỉnh
     */
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        try {
            String password;
            int rounds = 10;
            
            if (args.length == 0) {
                // Interactive mode
                System.out.println("==========================================");
                System.out.println("  BCrypt Password Hash Generator");
                System.out.println("==========================================");
                System.out.print("Nhập mật khẩu cần hash: ");
                password = scanner.nextLine();
                
                System.out.print("Nhập số rounds (4-31, mặc định 10): ");
                String roundsInput = scanner.nextLine().trim();
                if (!roundsInput.isEmpty()) {
                    try {
                        rounds = Integer.parseInt(roundsInput);
                        if (rounds < 4 || rounds > 31) {
                            System.out.println("Rounds phải từ 4-31, sử dụng mặc định 10");
                            rounds = 10;
                        }
                    } catch (NumberFormatException e) {
                        System.out.println("Rounds không hợp lệ, sử dụng mặc định 10");
                        rounds = 10;
                    }
                }
            } else if (args.length == 1) {
                // Password từ command line
                password = args[0];
            } else if (args.length == 2) {
                // Password và rounds từ command line
                password = args[0];
                try {
                    rounds = Integer.parseInt(args[1]);
                    if (rounds < 4 || rounds > 31) {
                        System.out.println("Rounds phải từ 4-31, sử dụng mặc định 10");
                        rounds = 10;
                    }
                } catch (NumberFormatException e) {
                    System.out.println("Rounds không hợp lệ, sử dụng mặc định 10");
                    rounds = 10;
                }
            } else {
                System.out.println("Usage:");
                System.out.println("  java GeneratePasswordHash [password] [rounds]");
                System.out.println("  - Không có args: interactive mode");
                System.out.println("  - 1 arg: generate hash cho password");
                System.out.println("  - 2 args: generate hash với rounds tùy chỉnh");
                return;
            }
            
            if (password == null || password.trim().isEmpty()) {
                System.out.println("Lỗi: Mật khẩu không được để trống!");
                return;
            }
            
            // Generate hash
            System.out.println("\nĐang tạo hash...");
            long startTime = System.currentTimeMillis();
            String hash = PasswordUtil.hashPassword(password, rounds);
            long endTime = System.currentTimeMillis();
            
            // Display results
            System.out.println("\n==========================================");
            System.out.println("  KẾT QUẢ");
            System.out.println("==========================================");
            System.out.println("Password: " + password);
            System.out.println("Rounds: " + rounds);
            System.out.println("BCrypt Hash: " + hash);
            System.out.println("Thời gian: " + (endTime - startTime) + " ms");
            System.out.println("==========================================");
            
            // Verify hash
            System.out.println("\nĐang verify hash...");
            boolean isValid = PasswordUtil.verifyPassword(password, hash);
            System.out.println("Verify result: " + (isValid ? "✓ HỢP LỆ" : "✗ KHÔNG HỢP LỆ"));
            
            // Test với password sai
            System.out.println("\nTest với password sai...");
            boolean isWrongPassword = PasswordUtil.verifyPassword("wrongpassword", hash);
            System.out.println("Verify với password sai: " + (isWrongPassword ? "✗ LỖI" : "✓ ĐÚNG (từ chối)"));
            
            // Interactive mode: cho phép test thêm
            if (args.length == 0) {
                System.out.println("\n==========================================");
                System.out.print("Bạn có muốn test verify password khác? (y/n): ");
                String continueTest = scanner.nextLine().trim().toLowerCase();
                
                while ("y".equals(continueTest) || "yes".equals(continueTest)) {
                    System.out.print("Nhập password để verify: ");
                    String testPassword = scanner.nextLine();
                    boolean result = PasswordUtil.verifyPassword(testPassword, hash);
                    System.out.println("Kết quả: " + (result ? "✓ KHỚP" : "✗ KHÔNG KHỚP"));
                    
                    System.out.print("\nTest tiếp? (y/n): ");
                    continueTest = scanner.nextLine().trim().toLowerCase();
                }
            }
            
        } catch (Exception ex) {
            LOGGER.log(Level.SEVERE, "Error generating password hash", ex);
            System.err.println("Lỗi: " + ex.getMessage());
            ex.printStackTrace();
        } finally {
            if (scanner != null) {
                scanner.close();
            }
        }
    }
    
    /**
     * Generate hash và trả về string (dùng cho script)
     * 
     * @param password Mật khẩu cần hash
     * @return BCrypt hash
     */
    public static String generateHash(String password) {
        return PasswordUtil.hashPassword(password);
    }
    
    /**
     * Generate hash với rounds tùy chỉnh
     * 
     * @param password Mật khẩu cần hash
     * @param rounds Số rounds
     * @return BCrypt hash
     */
    public static String generateHash(String password, int rounds) {
        return PasswordUtil.hashPassword(password, rounds);
    }
}








