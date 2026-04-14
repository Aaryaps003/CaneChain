package FarmerModule;
public class Farmer {
    private int farmerId;
    private String name;
    private String aadhaarNo;
    private String phone;
    
    private String district;
    private String taluka;
    private String village;
    
    private String bankAccount;
    private String ifscCode;
    private boolean kisanYojanaEligible;
    
    private float landArea;
    private String sugarcaneVariety;
    private String waterSource;
    private String electricityPhase;
    
    private boolean hasTractor;
    private boolean hasLorry;
    private int noOfWorkers;

    public Farmer() {}

    public Farmer(String name, String aadhaarNo, String phone, String district, String taluka, 
                  String village, String bankAccount, String ifscCode, boolean kisanYojanaEligible, 
                  float landArea, String sugarcaneVariety, String waterSource, String electricityPhase, 
                  boolean hasTractor, boolean hasLorry, int noOfWorkers) {
        this.name = name;
        this.aadhaarNo = aadhaarNo;
        this.phone = phone;
        this.district = district;
        this.taluka = taluka;
        this.village = village;
        this.bankAccount = bankAccount;
        this.ifscCode = ifscCode;
        this.kisanYojanaEligible = kisanYojanaEligible;
        this.landArea = landArea;
        this.sugarcaneVariety = sugarcaneVariety;
        this.waterSource = waterSource;
        this.electricityPhase = electricityPhase;
        this.hasTractor = hasTractor;
        this.hasLorry = hasLorry;
        this.noOfWorkers = noOfWorkers;
    }

    public int getFarmerId() { return farmerId; }
    public void setFarmerId(int farmerId) { this.farmerId = farmerId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getAadhaarNo() { return aadhaarNo; }
    public void setAadhaarNo(String aadhaarNo) { this.aadhaarNo = aadhaarNo; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getDistrict() { return district; }
    public void setDistrict(String district) { this.district = district; }

    public String getTaluka() { return taluka; }
    public void setTaluka(String taluka) { this.taluka = taluka; }

    public String getVillage() { return village; }
    public void setVillage(String village) { this.village = village; }

    public String getBankAccount() { return bankAccount; }
    public void setBankAccount(String bankAccount) { this.bankAccount = bankAccount; }

    public String getIfscCode() { return ifscCode; }
    public void setIfscCode(String ifscCode) { this.ifscCode = ifscCode; }

    public boolean isKisanYojanaEligible() { return kisanYojanaEligible; }
    public void setKisanYojanaEligible(boolean kisanYojanaEligible) { this.kisanYojanaEligible = kisanYojanaEligible; }

    public float getLandArea() { return landArea; }
    public void setLandArea(float landArea) { this.landArea = landArea; }

    public String getSugarcaneVariety() { return sugarcaneVariety; }
    public void setSugarcaneVariety(String sugarcaneVariety) { this.sugarcaneVariety = sugarcaneVariety; }

    public String getWaterSource() { return waterSource; }
    public void setWaterSource(String waterSource) { this.waterSource = waterSource; }

    public String getElectricityPhase() { return electricityPhase; }
    public void setElectricityPhase(String electricityPhase) { this.electricityPhase = electricityPhase; }

    public boolean isHasTractor() { return hasTractor; }
    public void setHasTractor(boolean hasTractor) { this.hasTractor = hasTractor; }

    public boolean isHasLorry() { return hasLorry; }
    public void setHasLorry(boolean hasLorry) { this.hasLorry = hasLorry; }

    public int getNoOfWorkers() { return noOfWorkers; }
    public void setNoOfWorkers(int noOfWorkers) { this.noOfWorkers = noOfWorkers; }
}