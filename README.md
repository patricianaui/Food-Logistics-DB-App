# B2B Food Logistics Vehicle Rental System

## Prerequisites
* **JDK 17+** & **Apache NetBeans**
* **Apache Tomcat 10.1+** (`jakarta.servlet` / Jakarta EE)
* **MySQL 8.0+** & **MySQL Workbench**

## Setup & Run Instructions
1. **Initialize the Database:** Open `master_schema.sql` in MySQL Workbench and run the entire script to create `ccinfom_rental_db` and populate sample records.
2. **Configure DB Credentials:** Open `src/java/util/DBConnection.java` and update `USER` and `PASSWORD` to match your local MySQL instance.
3. **Open & Build Project:** Open **Food Logistics DB App** in Apache NetBeans, right-click the project, and select **Clean and Build**.
4. **Deploy & Launch:** Right-click the project and select **Run** (using Apache Tomcat 10.1+). The main menu (`index.jsp`) will open automatically in your browser.
