package model;

import java.math.BigDecimal;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

/**
 * Account Model
 * @author DatArena
 */
public class Account {
    private int id;
    private int categoryId;
    private String accountName;
    private String rank;
    private int level;
    private int numChampions;
    private int numSkins;
    private int numSkinsSS;
    private int numSkinsSSS;
    private int numSkinsLimited;
    private int numRunes;
    private long gold;
    private long vouchers;
    private boolean hasEmailBinding;
    private boolean hasPhoneBinding;
    private String server;
    private String description;
    private String image;
    private String bagImages; // JSON array of bag image file names
    private String skinImages; // JSON array of skin image file names
    private String heroImages; // JSON array of hero image file names
    private String gemImages; // JSON array of gem image file names
    private BigDecimal price;
    private BigDecimal originalPrice;
    private int discount;
    private boolean status;
    private String loginUsername;
    private String loginPassword;
    private Timestamp createdAt;
    
    // Additional fields for display
    private String previousRank;
    private int winRate;
    private int nameCards;
    private int preciousStones;
    private int totalMatches;
    private int reputation;
    private String badge;
    private long militaryMerit;
    private Timestamp phoneChangeDate;
    private boolean hasPhoneNumber;

    public Account() {
    }

    public Account(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        try {
            this.categoryId = rs.getInt("category_id");
        } catch (SQLException e) {
            this.categoryId = 1; // Default to category 1 if not found
        }
        this.accountName = rs.getString("account_name");
        this.rank = rs.getString("rank");
        this.level = rs.getInt("level");
        this.numChampions = rs.getInt("num_champions");
        this.numSkins = rs.getInt("num_skins");
        this.numSkinsSS = rs.getInt("num_skins_ss");
        this.numSkinsSSS = rs.getInt("num_skins_sss");
        this.numSkinsLimited = rs.getInt("num_skins_limited");
        this.numRunes = rs.getInt("num_runes");
        this.gold = rs.getLong("gold");
        this.vouchers = rs.getLong("vouchers");
        this.hasEmailBinding = rs.getBoolean("has_email_binding");
        this.hasPhoneBinding = rs.getBoolean("has_phone_binding");
        this.server = rs.getString("server");
        this.description = rs.getString("description");
        this.image = rs.getString("image");
        try {
            this.bagImages = rs.getString("bag_images");
        } catch (SQLException e) {
            this.bagImages = null;
        }
        try {
            this.skinImages = rs.getString("skin_images");
        } catch (SQLException e) {
            this.skinImages = null;
        }
        try {
            this.heroImages = rs.getString("hero_images");
        } catch (SQLException e) {
            this.heroImages = null;
        }
        try {
            this.gemImages = rs.getString("gem_images");
        } catch (SQLException e) {
            this.gemImages = null;
        }
        this.price = rs.getBigDecimal("price");
        this.status = rs.getBoolean("status");
        this.loginUsername = rs.getString("login_username");
        this.loginPassword = rs.getString("login_password");
        this.createdAt = rs.getTimestamp("created_at");
        
        // Try to get optional fields
        try {
            this.originalPrice = rs.getBigDecimal("original_price");
            this.discount = rs.getInt("discount");
            this.previousRank = rs.getString("previous_rank");
            this.winRate = rs.getInt("win_rate");
            this.nameCards = rs.getInt("name_cards");
            this.preciousStones = rs.getInt("precious_stones");
            this.totalMatches = rs.getInt("total_matches");
            this.reputation = rs.getInt("reputation");
            this.badge = rs.getString("badge");
            this.militaryMerit = rs.getLong("military_merit");
            this.phoneChangeDate = rs.getTimestamp("phone_change_date");
            this.hasPhoneNumber = rs.getBoolean("has_phone_number");
        } catch (SQLException e) {
            // Optional fields may not exist
        }
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public String getAccountName() {
        return accountName;
    }

    public void setAccountName(String accountName) {
        this.accountName = accountName;
    }

    public String getRank() {
        return rank;
    }

    public void setRank(String rank) {
        this.rank = rank;
    }

    public int getLevel() {
        return level;
    }

    public void setLevel(int level) {
        this.level = level;
    }

    public int getNumChampions() {
        return numChampions;
    }

    public void setNumChampions(int numChampions) {
        this.numChampions = numChampions;
    }

    public int getNumSkins() {
        return numSkins;
    }

    public void setNumSkins(int numSkins) {
        this.numSkins = numSkins;
    }

    public int getNumSkinsSS() {
        return numSkinsSS;
    }

    public void setNumSkinsSS(int numSkinsSS) {
        this.numSkinsSS = numSkinsSS;
    }

    public int getNumSkinsSSS() {
        return numSkinsSSS;
    }

    public void setNumSkinsSSS(int numSkinsSSS) {
        this.numSkinsSSS = numSkinsSSS;
    }

    public int getNumSkinsLimited() {
        return numSkinsLimited;
    }

    public void setNumSkinsLimited(int numSkinsLimited) {
        this.numSkinsLimited = numSkinsLimited;
    }

    public int getNumRunes() {
        return numRunes;
    }

    public void setNumRunes(int numRunes) {
        this.numRunes = numRunes;
    }

    public long getGold() {
        return gold;
    }

    public void setGold(long gold) {
        this.gold = gold;
    }

    public long getVouchers() {
        return vouchers;
    }

    public void setVouchers(long vouchers) {
        this.vouchers = vouchers;
    }

    public boolean isHasEmailBinding() {
        return hasEmailBinding;
    }

    public void setHasEmailBinding(boolean hasEmailBinding) {
        this.hasEmailBinding = hasEmailBinding;
    }

    public boolean isHasPhoneBinding() {
        return hasPhoneBinding;
    }

    public void setHasPhoneBinding(boolean hasPhoneBinding) {
        this.hasPhoneBinding = hasPhoneBinding;
    }

    public String getServer() {
        return server;
    }

    public void setServer(String server) {
        this.server = server;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public String getBagImages() {
        return bagImages;
    }

    public void setBagImages(String bagImages) {
        this.bagImages = bagImages;
    }

    public String getSkinImages() {
        return skinImages;
    }

    public void setSkinImages(String skinImages) {
        this.skinImages = skinImages;
    }

    public String getHeroImages() {
        return heroImages;
    }

    public void setHeroImages(String heroImages) {
        this.heroImages = heroImages;
    }

    public String getGemImages() {
        return gemImages;
    }

    public void setGemImages(String gemImages) {
        this.gemImages = gemImages;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public BigDecimal getOriginalPrice() {
        return originalPrice;
    }

    public void setOriginalPrice(BigDecimal originalPrice) {
        this.originalPrice = originalPrice;
    }

    public int getDiscount() {
        return discount;
    }

    public void setDiscount(int discount) {
        this.discount = discount;
    }

    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }

    public String getLoginUsername() {
        return loginUsername;
    }

    public void setLoginUsername(String loginUsername) {
        this.loginUsername = loginUsername;
    }

    public String getLoginPassword() {
        return loginPassword;
    }

    public void setLoginPassword(String loginPassword) {
        this.loginPassword = loginPassword;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public String getPreviousRank() {
        return previousRank;
    }

    public void setPreviousRank(String previousRank) {
        this.previousRank = previousRank;
    }

    public int getWinRate() {
        return winRate;
    }

    public void setWinRate(int winRate) {
        this.winRate = winRate;
    }

    public int getNameCards() {
        return nameCards;
    }

    public void setNameCards(int nameCards) {
        this.nameCards = nameCards;
    }

    public int getPreciousStones() {
        return preciousStones;
    }

    public void setPreciousStones(int preciousStones) {
        this.preciousStones = preciousStones;
    }

    public int getTotalMatches() {
        return totalMatches;
    }

    public void setTotalMatches(int totalMatches) {
        this.totalMatches = totalMatches;
    }

    public int getReputation() {
        return reputation;
    }

    public void setReputation(int reputation) {
        this.reputation = reputation;
    }

    public String getBadge() {
        return badge;
    }

    public void setBadge(String badge) {
        this.badge = badge;
    }

    public long getMilitaryMerit() {
        return militaryMerit;
    }

    public void setMilitaryMerit(long militaryMerit) {
        this.militaryMerit = militaryMerit;
    }

    public Timestamp getPhoneChangeDate() {
        return phoneChangeDate;
    }

    public void setPhoneChangeDate(Timestamp phoneChangeDate) {
        this.phoneChangeDate = phoneChangeDate;
    }

    public boolean isHasPhoneNumber() {
        return hasPhoneNumber;
    }

    public void setHasPhoneNumber(boolean hasPhoneNumber) {
        this.hasPhoneNumber = hasPhoneNumber;
    }
    
    // Helper method for runes display
    public int getRunes() {
        return numRunes;
    }
}




