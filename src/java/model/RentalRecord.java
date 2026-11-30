package model;

public class RentalRecord {

    // Columns matching the rental_record table
    private long rentalId;
    private long customerId;
    private long vehicleId;
    private long agentId;
    private String leaseStartDate;
    private String leaseEndDate;
    private String rateType;
    private double agreedRate;
    private double totalContractValue;

    // Extra fields for displaying joined names and calculated duration in JSP tables
    private int leaseDuration;
    private String customerName;
    private String vehicleName;
    private String agentName;

    // Default constructor
    public RentalRecord() {
    }

    // Constructor for creating a new rental record (no rentalId yet)
    public RentalRecord(long customerId, long vehicleId, long agentId,
                        String leaseStartDate, String leaseEndDate,
                        String rateType, double agreedRate, double totalContractValue) {
        this.customerId = customerId;
        this.vehicleId = vehicleId;
        this.agentId = agentId;
        this.leaseStartDate = leaseStartDate;
        this.leaseEndDate = leaseEndDate;
        this.rateType = rateType;
        this.agreedRate = agreedRate;
        this.totalContractValue = totalContractValue;
    }

    // Constructor for updating an existing rental record
    public RentalRecord(long rentalId, long customerId, long vehicleId, long agentId,
                        String leaseStartDate, String leaseEndDate,
                        String rateType, double agreedRate, double totalContractValue) {
        this.rentalId = rentalId;
        this.customerId = customerId;
        this.vehicleId = vehicleId;
        this.agentId = agentId;
        this.leaseStartDate = leaseStartDate;
        this.leaseEndDate = leaseEndDate;
        this.rateType = rateType;
        this.agreedRate = agreedRate;
        this.totalContractValue = totalContractValue;
    }

    public long getRentalId() {
        return rentalId;
    }

    public void setRentalId(long rentalId) {
        this.rentalId = rentalId;
    }

    public long getCustomerId() {
        return customerId;
    }

    public void setCustomerId(long customerId) {
        this.customerId = customerId;
    }

    public long getVehicleId() {
        return vehicleId;
    }

    public void setVehicleId(long vehicleId) {
        this.vehicleId = vehicleId;
    }

    public long getAgentId() {
        return agentId;
    }

    public void setAgentId(long agentId) {
        this.agentId = agentId;
    }

    public String getLeaseStartDate() {
        return leaseStartDate;
    }

    public void setLeaseStartDate(String leaseStartDate) {
        this.leaseStartDate = leaseStartDate;
    }

    public String getLeaseEndDate() {
        return leaseEndDate;
    }

    public void setLeaseEndDate(String leaseEndDate) {
        this.leaseEndDate = leaseEndDate;
    }

    public String getRateType() {
        return rateType;
    }

    public void setRateType(String rateType) {
        this.rateType = rateType;
    }

    public double getAgreedRate() {
        return agreedRate;
    }

    public void setAgreedRate(double agreedRate) {
        this.agreedRate = agreedRate;
    }

    public double getTotalContractValue() {
        return totalContractValue;
    }

    public void setTotalContractValue(double totalContractValue) {
        this.totalContractValue = totalContractValue;
    }

    public int getLeaseDuration() {
        return leaseDuration;
    }

    public void setLeaseDuration(int leaseDuration) {
        this.leaseDuration = leaseDuration;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getVehicleName() {
        return vehicleName;
    }

    public void setVehicleName(String vehicleName) {
        this.vehicleName = vehicleName;
    }

    public String getAgentName() {
        return agentName;
    }

    public void setAgentName(String agentName) {
        this.agentName = agentName;
    }
}