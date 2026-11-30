package model;

public class CustomerRentalReport {

    private long customerId;
    private String businessName;
    private String companyType;
    private int totalRentals;
    private double totalRevenue;

    public CustomerRentalReport(long customerId, String businessName,
                               String companyType, int totalRentals,
                               double totalRevenue) {
        this.customerId = customerId;
        this.businessName = businessName;
        this.companyType = companyType;
        this.totalRentals = totalRentals;
        this.totalRevenue = totalRevenue;
    }

    public long getCustomerId() {
        return customerId;
    }

    public String getBusinessName() {
        return businessName;
    }

    public String getCompanyType() {
        return companyType;
    }

    public int getTotalRentals() {
        return totalRentals;
    }

    public double getTotalRevenue() {
        return totalRevenue;
    }
}
