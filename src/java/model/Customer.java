package model;

public class Customer {

    // Columns matching the customers table
    private long customer_id;
    private String business_name;
    private String company_type;
    private String representative_first_name;
    private String representative_last_name;
    private String representative_contact_no;
    private String registration_date;

    // Default constructor
    public Customer() {
    }

    // Constructor for creating a new customer record
    public Customer(String business_name, String company_type,
                   String representative_first_name,
                   String representative_last_name,
                   String representative_contact_no,
                   String registration_date) {

        this.business_name = business_name;
        this.company_type = company_type;
        this.representative_first_name = representative_first_name;
        this.representative_last_name = representative_last_name;
        this.representative_contact_no = representative_contact_no;
        this.registration_date = registration_date;
    }

    // Constructor for an existing customer record
    public Customer(long customer_id, String business_name,
                   String company_type,
                   String representative_first_name,
                   String representative_last_name,
                   String representative_contact_no,
                   String registration_date) {

        this.customer_id = customer_id;
        this.business_name = business_name;
        this.company_type = company_type;
        this.representative_first_name = representative_first_name;
        this.representative_last_name = representative_last_name;
        this.representative_contact_no = representative_contact_no;
        this.registration_date = registration_date;
    }

    public long get_customer_id() {
        return customer_id;
    }

    public void set_customer_id(long customer_id) {
        this.customer_id = customer_id;
    }

    public String get_business_name() {
        return business_name;
    }

    public void set_business_name(String business_name) {
        this.business_name = business_name;
    }

    public String get_company_type() {
        return company_type;
    }

    public void set_company_type(String company_type) {
        this.company_type = company_type;
    }

    public String get_representative_first_name() {
        return representative_first_name;
    }

    public void set_representative_first_name(String representative_first_name) {
        this.representative_first_name = representative_first_name;
    }

    public String get_representative_last_name() {
        return representative_last_name;
    }

    public void set_representative_last_name(String representative_last_name) {
        this.representative_last_name = representative_last_name;
    }

    public String get_representative_contact_no() {
        return representative_contact_no;
    }

    public void set_representative_contact_no(String representative_contact_no) {
        this.representative_contact_no = representative_contact_no;
    }

    public String get_registration_date() {
        return registration_date;
    }

    public void set_registration_date(String registration_date) {
        this.registration_date = registration_date;
    }
}
