/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

public class Vehicle {

    // columns matching the vehicles table
    private long vehicle_id;
    private String make;
    private String model;
    private String category;
    private double weight_limit;
    private double volume_limit;
    private double daily_rate;
    private double monthly_rate;
    private String status;

    // default constructor
    public Vehicle(){
    }

    // constructor for creating a new vehicle record (no vehicle_id yet)
    public Vehicle(String make, String model, String category,
                    double weight_limit, double volume_limit, double daily_rate,
                    double monthly_rate, String status){
        this.make = make;
        this.model = model;
        this.category = category;
        this.weight_limit = weight_limit;
        this.volume_limit = volume_limit;
        this.daily_rate = daily_rate;
        this.monthly_rate = monthly_rate;
        this.status = status;
    }

    // constructor for updating an existing vehicle record
    public Vehicle(long vehicle_id, String make, String model, String category,
                    double weight_limit, double volume_limit, double daily_rate,
                    double monthly_rate, String status){
        this.vehicle_id = vehicle_id;
        this.make = make;
        this.model = model;
        this.category = category;
        this.weight_limit = weight_limit;
        this.volume_limit = volume_limit;
        this.daily_rate = daily_rate;
        this.monthly_rate = monthly_rate;
        this.status = status;
    }

    public long get_vehicle_id() {
        return vehicle_id;
    }

    public void set_vehicle_id(long vehicle_id) {
        this.vehicle_id = vehicle_id;
    }

    public String get_make() {
        return make;
    }

    public void set_make(String make) {
        this.make = make;
    }

    public String get_model() {
        return model;
    }

    public void set_model(String model) {
        this.model = model;
    }

    public String get_category() {
        return category;
    }

    public void set_category(String category) {
        this.category = category;
    }

    public double get_weight_limit() {
        return weight_limit;
    }

    public void set_weight_limit(double weight_limit) {
        this.weight_limit = weight_limit;
    }

    public double get_volume_limit() {
        return volume_limit;
    }

    public void set_volume_limit(double volume_limit) {
        this.volume_limit = volume_limit;
    }

    public double get_daily_rate() {
        return daily_rate;
    }

    public void set_daily_rate(double daily_rate) {
        this.daily_rate = daily_rate;
    }

    public double get_monthly_rate() {
        return monthly_rate;
    }

    public void set_monthly_rate(double monthly_rate) {
        this.monthly_rate = monthly_rate;
    }

    public String get_status() {
        return status;
    }

    public void set_status(String status) {
        this.status = status;
    }
}
