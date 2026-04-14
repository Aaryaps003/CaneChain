package WeightandRecipt;


import java.sql.Timestamp;

public class WeighbridgeReceipt {
    private String receiptNo;
    private int farmerId;
    private String vehicleNo;
    private double grossWeight;
    private double vehicleWeight;
    private double netWeight;
    private Timestamp weightDate;

    public WeighbridgeReceipt() {}

    public WeighbridgeReceipt(String receiptNo, int farmerId, String vehicleNo, 
                              double grossWeight, double vehicleWeight, double netWeight) {
        this.receiptNo = receiptNo;
        this.farmerId = farmerId;
        this.vehicleNo = vehicleNo;
        this.grossWeight = grossWeight;
        this.vehicleWeight = vehicleWeight;
        this.netWeight = netWeight;
    }

    public String getReceiptNo() { return receiptNo; }
    public int getFarmerId() { return farmerId; }
    public String getVehicleNo() { return vehicleNo; }
    public double getGrossWeight() { return grossWeight; }
    public double getVehicleWeight() { return vehicleWeight; }
    public double getNetWeight() { return netWeight; }
    public Timestamp getWeightDate() { return weightDate; }
    
    public void setWeightDate(Timestamp weightDate) { this.weightDate = weightDate; }
}