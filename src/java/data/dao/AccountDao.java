package data.dao;

import model.Account;
import java.util.List;

/**
 * Account DAO Interface
 * @author DatArena
 */
public interface AccountDao {
    /**
     * Get account by ID
     */
    Account getAccountById(int id);
    
    /**
     * Get account by ID ignoring status (for order details - includes sold accounts)
     */
    Account getAccountByIdIgnoreStatus(int id);
    
    List<Account> getAllAccounts();
    
    List<Account> getVipAccounts();
    
    List<Account> getAccountsBySlug(String slug);

    List<Account> searchAccounts(String keyword);
    
    List<Account> getAccountsByFilter(String slug, String search, String rank, 
                                      String minPrice, String maxPrice, 
                                      String sort, int page, int pageSize);
    
    int getTotalCount(String slug, String search, String rank, 
                     String minPrice, String maxPrice);
    
    /**
     * Update account status (sold/available)
     */
    boolean updateAccountStatus(int id, boolean status);
    
    /**
     * Create new account (for admin)
     */
    boolean createAccount(Account account);
    
    /**
     * Update account (for admin)
     */
    boolean updateAccount(Account account);
    
    /**
     * Delete account (for admin) - soft delete by setting status = 0
     */
    boolean deleteAccount(int id);
    
    /**
     * Get all accounts including sold ones (for admin)
     */
    List<Account> getAllAccountsForAdmin();
}






