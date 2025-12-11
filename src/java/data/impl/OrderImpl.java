package data.impl;

import data.dao.OrderDao;
import database.DBConnection;
import model.Order;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Order DAO Implementation
 * @author DatArena
 */
public class OrderImpl implements OrderDao {
    
    /**
     * Generate unique order code
     */
    private String generateOrderCode() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        String baseCode = "ORD" + sdf.format(new Date());
        int randomSuffix = (int)(Math.random() * 10000);
        String orderCode = baseCode + String.format("%04d", randomSuffix);
        
        // Check if code exists, retry if needed
        int maxRetries = 5;
        int retry = 0;
        while (retry < maxRetries && orderCodeExists(orderCode)) {
            randomSuffix = (int)(Math.random() * 10000);
            orderCode = baseCode + String.format("%04d", randomSuffix);
            retry++;
        }
        
        return orderCode;
    }
    
    /**
     * Check if order code already exists
     */
    private boolean orderCodeExists(String orderCode) {
        String sql = "SELECT COUNT(*) FROM orders WHERE order_code = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, orderCode);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.WARNING, "Error checking order code", ex);
        }
        return false;
    }
    
    @Override
    public Order createOrder(Order order) {
        String sql = "INSERT INTO orders (user_id, account_id, order_code, total_price, "
                   + "payment_method, buyer_email, buyer_phone, status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            String orderCode = order.getOrderCode();
            if (orderCode == null || orderCode.isEmpty()) {
                orderCode = generateOrderCode();
            }
            
            stmt.setInt(1, order.getUserId());
            stmt.setInt(2, order.getAccountId());
            stmt.setString(3, orderCode);
            stmt.setBigDecimal(4, order.getTotalPrice());
            stmt.setString(5, order.getPaymentMethod());
            stmt.setString(6, order.getBuyerEmail());
            stmt.setString(7, order.getBuyerPhone());
            stmt.setString(8, order.getStatus() != null ? order.getStatus() : "completed");
            
            if (stmt.executeUpdate() > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        order.setId(rs.getInt(1));
                        order.setOrderCode(orderCode);
                        
                        // Update account status to sold
                        String updateAccountSql = "UPDATE accounts SET status = 0 WHERE id = ?";
                        try (PreparedStatement updateStmt = conn.prepareStatement(updateAccountSql)) {
                            updateStmt.setInt(1, order.getAccountId());
                            updateStmt.executeUpdate();
                        }
                        
                        return order;
                    }
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, "Error creating order: " + ex.getMessage(), ex);
            ex.printStackTrace();
        } catch (Exception ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, "Unexpected error creating order: " + ex.getMessage(), ex);
            ex.printStackTrace();
        }
        return null;
    }
    
    @Override
    public Order getOrderById(int id) {
        String sql = "SELECT * FROM orders WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Order order = new Order(rs);
                    // Load related account
                    data.dao.AccountDao accountDao = database.Database.getAccountDao();
                    order.setAccount(accountDao.getAccountById(order.getAccountId()));
                    // Load related user
                    data.dao.UserDao userDao = database.Database.getUserDao();
                    order.setUser(userDao.findUserById(order.getUserId()));
                    return order;
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    @Override
    public Order getOrderByCode(String orderCode) {
        String sql = "SELECT * FROM orders WHERE order_code = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, orderCode);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new Order(rs);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    @Override
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order(rs);
                    // Load related account
                    data.dao.AccountDao accountDao = database.Database.getAccountDao();
                    order.setAccount(accountDao.getAccountById(order.getAccountId()));
                    list.add(order);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    @Override
    public boolean updateOrderStatus(int id, String status) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }
    
    @Override
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY order_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Order order = new Order(rs);
                // Load related account
                data.dao.AccountDao accountDao = database.Database.getAccountDao();
                order.setAccount(accountDao.getAccountById(order.getAccountId()));
                // Load related user
                data.dao.UserDao userDao = database.Database.getUserDao();
                order.setUser(userDao.findUserById(order.getUserId()));
                list.add(order);
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    @Override
    public int getTotalOrdersCount() {
        String sql = "SELECT COUNT(*) FROM orders";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return 0;
    }
    
    @Override
    public List<Order> getRecentOrders(int limit) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY order_date DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, limit);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order(rs);
                    // Load related account
                    data.dao.AccountDao accountDao = database.Database.getAccountDao();
                    order.setAccount(accountDao.getAccountById(order.getAccountId()));
                    // Load related user
                    data.dao.UserDao userDao = database.Database.getUserDao();
                    order.setUser(userDao.findUserById(order.getUserId()));
                    list.add(order);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    @Override
    public java.math.BigDecimal calculateTotalRevenue() {
        String sql = "SELECT SUM(total_price) FROM orders WHERE status = 'completed'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                java.math.BigDecimal revenue = rs.getBigDecimal(1);
                return revenue != null ? revenue : java.math.BigDecimal.ZERO;
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return java.math.BigDecimal.ZERO;
    }
}






