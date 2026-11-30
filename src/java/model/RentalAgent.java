package model;

public class RentalAgent {

    private int agent_id;
    private String full_name;
    private String phone;
    private double monthly_quota;
    private String status;

    // Default constructor
    public RentalAgent() {
    }

    // Parameterized constructor
    public RentalAgent(int agent_id, String full_name, String phone,
                       double monthly_quota, String status) {
        this.agent_id = agent_id;
        this.full_name = full_name;
        this.phone = phone;
        this.monthly_quota = monthly_quota;
        this.status = status;
    }

    // Getters
    public int getAgent_id() {
        return agent_id;
    }

    public String getFull_name() {
        return full_name;
    }

    public String getPhone() {
        return phone;
    }

    public double getMonthly_quota() {
        return monthly_quota;
    }

    public String getStatus() {
        return status;
    }

    // Setters
    public void setAgent_id(int agent_id) {
        this.agent_id = agent_id;
    }

    public void setFull_name(String full_name) {
        this.full_name = full_name;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public void setMonthly_quota(double monthly_quota) {
        this.monthly_quota = monthly_quota;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
