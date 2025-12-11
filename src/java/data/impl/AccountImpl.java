package data.impl;

import data.dao.AccountDao;
import database.DBConnection;
import model.Account;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Account DAO Implementation
 * @author DatArena
 */
public class AccountImpl implements AccountDao {
    
    @Override
    public Account getAccountById(int id) {
        String sql = "SELECT * FROM accounts WHERE id = ? AND status = 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new Account(rs);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    @Override
    public List<Account> getAllAccounts() {
        List<Account> list = new ArrayList<>();
        String sql = "SELECT * FROM accounts WHERE status = 1 ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                list.add(new Account(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    @Override
    public List<Account> getVipAccounts() {
        List<Account> list = new ArrayList<>();
        // VIP accounts: price >= 20,000,000 (20 triệu)
        String sql = "SELECT * FROM accounts WHERE status = 1 AND price >= 20000000 ORDER BY price DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                list.add(new Account(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    @Override
    public List<Account> getAccountsBySlug(String slug) {
        List<Account> list = new ArrayList<>();
        String sql = "SELECT a.* FROM accounts a "
                   + "INNER JOIN categories c ON a.category_id = c.id "
                   + "WHERE c.slug = ? AND a.status = 1 ORDER BY a.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, slug);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    list.add(new Account(rs));
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    @Override
    public List<Account> searchAccounts(String keyword) {
        List<Account> list = new ArrayList<>();
        String sql = "SELECT * FROM accounts WHERE status = 1 "
                   + "AND (account_name LIKE ? OR description LIKE ?) "
                   + "ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            String searchPattern = "%" + keyword + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    list.add(new Account(rs));
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    @Override
    public List<Account> getAccountsByFilter(String slug, String search, String rank,
                                            String minPrice, String maxPrice,
                                            String sort, int page, int pageSize) {
        List<Account> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT a.* FROM accounts a ");
        List<String> conditions = new ArrayList<>();
        List<Object> params = new ArrayList<>();
        
        // Add category filter if slug is provided
        if (slug != null && !slug.isEmpty()) {
            sql.append("INNER JOIN categories c ON a.category_id = c.id ");
            conditions.add("c.slug = ?");
            params.add(slug);
        }
        
        sql.append("WHERE a.status = 1");
        
        if (search != null && !search.isEmpty()) {
            conditions.add("(a.account_name LIKE ? OR a.description LIKE ?)");
            String searchPattern = "%" + search + "%";
            params.add(searchPattern);
            params.add(searchPattern);
        }
        
        if (rank != null && !rank.isEmpty()) {
            conditions.add("a.rank = ?");
            params.add(rank);
        }
        
        if (minPrice != null && !minPrice.isEmpty()) {
            try {
                conditions.add("a.price >= ?");
                params.add(Double.parseDouble(minPrice));
            } catch (NumberFormatException e) {
                // Ignore invalid price
            }
        }
        
        if (maxPrice != null && !maxPrice.isEmpty()) {
            try {
                conditions.add("a.price <= ?");
                params.add(Double.parseDouble(maxPrice));
            } catch (NumberFormatException e) {
                // Ignore invalid price
            }
        }
        
        if (!conditions.isEmpty()) {
            sql.append(" AND ").append(String.join(" AND ", conditions));
        }
        
        if (sort != null) {
            switch (sort) {
                case "price_asc":
                    sql.append(" ORDER BY a.price ASC");
                    break;
                case "price_desc":
                    sql.append(" ORDER BY a.price DESC");
                    break;
                default:
                    sql.append(" ORDER BY a.created_at DESC");
            }
        } else {
            sql.append(" ORDER BY a.created_at DESC");
        }
        
        int offset = (page - 1) * pageSize;
        sql.append(" LIMIT ? OFFSET ?");
        params.add(pageSize);
        params.add(offset);
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                stmt.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    list.add(new Account(rs));
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    @Override
    public int getTotalCount(String slug, String search, String rank,
                            String minPrice, String maxPrice) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM accounts a ");
        List<String> conditions = new ArrayList<>();
        List<Object> params = new ArrayList<>();
        
        // Add category filter if slug is provided
        if (slug != null && !slug.isEmpty()) {
            sql.append("INNER JOIN categories c ON a.category_id = c.id ");
            conditions.add("c.slug = ?");
            params.add(slug);
        }
        
        sql.append("WHERE a.status = 1");
        
        if (search != null && !search.isEmpty()) {
            conditions.add("(a.account_name LIKE ? OR a.description LIKE ?)");
            String searchPattern = "%" + search + "%";
            params.add(searchPattern);
            params.add(searchPattern);
        }
        
        if (rank != null && !rank.isEmpty()) {
            conditions.add("a.rank = ?");
            params.add(rank);
        }
        
        if (minPrice != null && !minPrice.isEmpty()) {
            try {
                conditions.add("a.price >= ?");
                params.add(Double.parseDouble(minPrice));
            } catch (NumberFormatException e) {
                // Ignore invalid price
            }
        }
        
        if (maxPrice != null && !maxPrice.isEmpty()) {
            try {
                conditions.add("a.price <= ?");
                params.add(Double.parseDouble(maxPrice));
            } catch (NumberFormatException e) {
                // Ignore invalid price
            }
        }
        
        if (!conditions.isEmpty()) {
            sql.append(" AND ").append(String.join(" AND ", conditions));
        }
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                stmt.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return 0;
    }
    
    @Override
    public boolean updateAccountStatus(int id, boolean status) {
        String sql = "UPDATE accounts SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setBoolean(1, status);
            stmt.setInt(2, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }
    
    @Override
    public boolean createAccount(Account account) {
        String sql = "INSERT INTO accounts (category_id, account_name, rank, level, num_champions, "
                   + "num_skins, num_skins_ss, num_skins_sss, num_skins_limited, num_runes, "
                   + "gold, vouchers, has_email_binding, has_phone_binding, has_phone_number, server, "
                   + "description, image, bag_images, skin_images, hero_images, gem_images, "
                   + "price, original_price, discount, status, login_username, login_password, "
                   + "previous_rank, win_rate, name_cards, precious_stones, total_matches, "
                   + "reputation, badge, military_merit) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            int paramIndex = 1;
            stmt.setInt(paramIndex++, account.getCategoryId());
            stmt.setString(paramIndex++, account.getAccountName());
            stmt.setString(paramIndex++, account.getRank());
            stmt.setInt(paramIndex++, account.getLevel());
            stmt.setInt(paramIndex++, account.getNumChampions());
            stmt.setInt(paramIndex++, account.getNumSkins());
            stmt.setInt(paramIndex++, account.getNumSkinsSS());
            stmt.setInt(paramIndex++, account.getNumSkinsSSS());
            stmt.setInt(paramIndex++, account.getNumSkinsLimited());
            stmt.setInt(paramIndex++, account.getNumRunes());
            stmt.setLong(paramIndex++, account.getGold());
            stmt.setLong(paramIndex++, account.getVouchers());
            stmt.setBoolean(paramIndex++, account.isHasEmailBinding());
            stmt.setBoolean(paramIndex++, account.isHasPhoneBinding());
            stmt.setBoolean(paramIndex++, account.isHasPhoneNumber());
            stmt.setString(paramIndex++, account.getServer());
            stmt.setString(paramIndex++, account.getDescription());
            stmt.setString(paramIndex++, account.getImage());
            stmt.setString(paramIndex++, account.getBagImages());
            stmt.setString(paramIndex++, account.getSkinImages());
            stmt.setString(paramIndex++, account.getHeroImages());
            stmt.setString(paramIndex++, account.getGemImages());
            stmt.setBigDecimal(paramIndex++, account.getPrice());
            stmt.setBigDecimal(paramIndex++, account.getOriginalPrice());
            stmt.setInt(paramIndex++, account.getDiscount());
            stmt.setBoolean(paramIndex++, account.isStatus());
            stmt.setString(paramIndex++, account.getLoginUsername());
            stmt.setString(paramIndex++, account.getLoginPassword());
            stmt.setString(paramIndex++, account.getPreviousRank());
            stmt.setInt(paramIndex++, account.getWinRate());
            stmt.setInt(paramIndex++, account.getNameCards());
            stmt.setInt(paramIndex++, account.getPreciousStones());
            stmt.setInt(paramIndex++, account.getTotalMatches());
            stmt.setInt(paramIndex++, account.getReputation());
            stmt.setString(paramIndex++, account.getBadge());
            stmt.setLong(paramIndex++, account.getMilitaryMerit());
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }
    
    @Override
    public boolean updateAccount(Account account) {
        String sql = "UPDATE accounts SET category_id = ?, account_name = ?, rank = ?, level = ?, "
                   + "num_champions = ?, num_skins = ?, num_skins_ss = ?, num_skins_sss = ?, "
                   + "num_skins_limited = ?, num_runes = ?, gold = ?, vouchers = ?, "
                   + "has_email_binding = ?, has_phone_binding = ?, has_phone_number = ?, "
                   + "server = ?, description = ?, image = ?, bag_images = ?, skin_images = ?, "
                   + "hero_images = ?, gem_images = ?, price = ?, original_price = ?, "
                   + "discount = ?, status = ?, login_username = ?, login_password = ?, "
                   + "previous_rank = ?, win_rate = ?, name_cards = ?, precious_stones = ?, "
                   + "total_matches = ?, reputation = ?, badge = ?, military_merit = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            int paramIndex = 1;
            stmt.setInt(paramIndex++, account.getCategoryId());
            stmt.setString(paramIndex++, account.getAccountName());
            stmt.setString(paramIndex++, account.getRank());
            stmt.setInt(paramIndex++, account.getLevel());
            stmt.setInt(paramIndex++, account.getNumChampions());
            stmt.setInt(paramIndex++, account.getNumSkins());
            stmt.setInt(paramIndex++, account.getNumSkinsSS());
            stmt.setInt(paramIndex++, account.getNumSkinsSSS());
            stmt.setInt(paramIndex++, account.getNumSkinsLimited());
            stmt.setInt(paramIndex++, account.getNumRunes());
            stmt.setLong(paramIndex++, account.getGold());
            stmt.setLong(paramIndex++, account.getVouchers());
            stmt.setBoolean(paramIndex++, account.isHasEmailBinding());
            stmt.setBoolean(paramIndex++, account.isHasPhoneBinding());
            stmt.setBoolean(paramIndex++, account.isHasPhoneNumber());
            stmt.setString(paramIndex++, account.getServer());
            stmt.setString(paramIndex++, account.getDescription());
            stmt.setString(paramIndex++, account.getImage());
            stmt.setString(paramIndex++, account.getBagImages());
            stmt.setString(paramIndex++, account.getSkinImages());
            stmt.setString(paramIndex++, account.getHeroImages());
            stmt.setString(paramIndex++, account.getGemImages());
            stmt.setBigDecimal(paramIndex++, account.getPrice());
            stmt.setBigDecimal(paramIndex++, account.getOriginalPrice());
            stmt.setInt(paramIndex++, account.getDiscount());
            stmt.setBoolean(paramIndex++, account.isStatus());
            stmt.setString(paramIndex++, account.getLoginUsername());
            stmt.setString(paramIndex++, account.getLoginPassword());
            stmt.setString(paramIndex++, account.getPreviousRank());
            stmt.setInt(paramIndex++, account.getWinRate());
            stmt.setInt(paramIndex++, account.getNameCards());
            stmt.setInt(paramIndex++, account.getPreciousStones());
            stmt.setInt(paramIndex++, account.getTotalMatches());
            stmt.setInt(paramIndex++, account.getReputation());
            stmt.setString(paramIndex++, account.getBadge());
            stmt.setLong(paramIndex++, account.getMilitaryMerit());
            stmt.setInt(paramIndex++, account.getId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }
    
    @Override
    public boolean deleteAccount(int id) {
        // Soft delete: set status = 0
        return updateAccountStatus(id, false);
    }
    
    @Override
    public List<Account> getAllAccountsForAdmin() {
        List<Account> list = new ArrayList<>();
        String sql = "SELECT * FROM accounts ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                list.add(new Account(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(AccountImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    @Override
    public Account getAccountByIdIgnoreStatus(int id) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}



