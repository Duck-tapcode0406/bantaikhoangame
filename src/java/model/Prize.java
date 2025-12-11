package model;

/**
 * Prize Model for Lucky Wheel
 * @author DatArena
 */
public class Prize {
    private int id;
    private String name;
    private String type; // "account", "discount", "nothing"
    private String value; // Account price range or discount percentage
    private int probability; // Probability weight (higher = more likely)
    
    public Prize() {
    }
    
    public Prize(int id, String name, String type, String value, int probability) {
        this.id = id;
        this.name = name;
        this.type = type;
        this.value = value;
        this.probability = probability;
    }
    
    // Getters and Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getType() {
        return type;
    }
    
    public void setType(String type) {
        this.type = type;
    }
    
    public String getValue() {
        return value;
    }
    
    public void setValue(String value) {
        this.value = value;
    }
    
    public int getProbability() {
        return probability;
    }
    
    public void setProbability(int probability) {
        this.probability = probability;
    }
}







