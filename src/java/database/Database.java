package database;

import data.dao.AccountDao;
import data.dao.CategoryDao;
import data.dao.OrderDao;
import data.dao.UserDao;
import data.impl.AccountImpl;
import data.impl.CategoryImpl;
import data.impl.OrderImpl;
import data.impl.UserImpl;

/**
 * Database Factory - Provides DAO instances
 * @author DatArena
 */
public class Database {
    
    /**
     * Get AccountDao instance
     */
    public static AccountDao getAccountDao() {
        return new AccountImpl();
    }
    
    /**
     * Get UserDao instance
     */
    public static UserDao getUserDao() {
        return new UserImpl();
    }
    
    /**
     * Get CategoryDao instance
     */
    public static CategoryDao getCategoryDao() {
        return new CategoryImpl();
    }
    
    /**
     * Get OrderDao instance
     */
    public static OrderDao getOrderDao() {
        return new OrderImpl();
    }
}












