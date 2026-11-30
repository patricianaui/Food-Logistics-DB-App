
package model;

public class RentalAgentReport {

    private int agent_id;
    private String full_name;
    private int annual_transactions;
    private double annual_revenue;
    private double average_rental_duration;
    private int months_achieved;
    private double quota_achievement_percentage;

    public RentalAgentReport() {
    }

    public int getAgent_id() {
        return agent_id;
    }

    public void setAgent_id(int agent_id) {
        this.agent_id = agent_id;
    }

    public String getFull_name() {
        return full_name;
    }

    public void setFull_name(String full_name) {
        this.full_name = full_name;
    }

    public int getAnnual_transactions() {
        return annual_transactions;
    }

    public void setAnnual_transactions(int annual_transactions) {
        this.annual_transactions = annual_transactions;
    }

    public double getAnnual_revenue() {
        return annual_revenue;
    }

    public void setAnnual_revenue(double annual_revenue) {
        this.annual_revenue = annual_revenue;
    }

    public double getAverage_rental_duration() {
        return average_rental_duration;
    }

    public void setAverage_rental_duration(double average_rental_duration) {
        this.average_rental_duration = average_rental_duration;
    }

    public int getMonths_achieved() {
        return months_achieved;
    }

    public void setMonths_achieved(int months_achieved) {
        this.months_achieved = months_achieved;
    }

    public double getQuota_achievement_percentage() {
        return quota_achievement_percentage;
    }

    public void setQuota_achievement_percentage(double quota_achievement_percentage) {
        this.quota_achievement_percentage = quota_achievement_percentage;
    }
}
