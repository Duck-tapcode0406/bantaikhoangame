package data.dao;

import model.Order;
import java.util.List;

/**
 * Order DAO Interface
 * @author DatArena
 */
public interface OrderDao {
    /**
     * Create new order
     */
    Order createOrder(Order order);
    
    /**
     * Get order by ID
     */
    Order getOrderById(int id);
    
    /**
     * Get order by order code
     */
    Order getOrderByCode(String orderCode);
    
    /**
     * Get orders by user ID
     */
    List<Order> getOrdersByUserId(int userId);
    
    /**
     * Update order status
     */
    boolean updateOrderStatus(int id, String status);
    
    /**
     * Get all orders (for admin)
     */
    java.util.List<Order> getAllOrders();
    
    /**
     * Get total orders count
     */
    int getTotalOrdersCount();
    
    /**
     * Get recent orders
     */
    java.util.List<Order> getRecentOrders(int limit);
    
    /**
     * Calculate total revenue from completed orders
     */
    java.math.BigDecimal calculateTotalRevenue();
}






