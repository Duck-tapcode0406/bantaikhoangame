package data.dao;

import model.Category;
import java.util.List;

/**
 * Category DAO Interface
 * @author DatArena
 */
public interface CategoryDao {
    /**
     * Get all active categories
     */
    List<Category> getAllCategories();
    
    /**
     * Get category by ID
     */
    Category getCategoryById(int id);
    
    /**
     * Get category by slug
     */
    Category getCategoryBySlug(String slug);
}












