# FreshMart - Online Supermarket

A premium, modern online supermarket web application built using JavaServer Pages (JSP), Java Servlets, and MySQL.

## Features Included

*   **Premium Modern Design:** Implemented with Vanilla CSS using glassmorphism, dynamic gradients, and smooth hover animations.
*   **Product Catalog:** Browse products fetched dynamically from the database.
*   **Search Functionality:** Keyword search for products.
*   **Shopping Cart:** Session-based shopping cart with add, update, and remove features.
*   **User Authentication:** Secure registration and login using BCrypt for password hashing.
*   **Checkout Process:** Address and payment details form, creating order records in the database.
*   **Stock Management:** Deducts product stock when an order is placed.

## Tech Stack

*   **Frontend:** HTML5, CSS3, JSP, JSTL
*   **Backend:** Java Servlets, JDBC
*   **Database:** MySQL
*   **Build Tool:** Maven

## Setup Instructions

1.  **Database Configuration:**
    *   Install MySQL and create a database schema.
    *   Execute the `src/main/resources/schema.sql` script to create tables and dummy data.
    *   Update `src/main/java/com/supermarket/util/DBConnection.java` with your MySQL username and password.

2.  **Build and Run:**
    *   Ensure you have Java 17+, Maven, and a Servlet Container (like Apache Tomcat 9/10) installed.
    *   Run `mvn clean install` to generate the `.war` file.
    *   Deploy the `.war` file to your Tomcat server.
    *   Access the application in your browser (e.g., `http://localhost:8080/supermarket/home`).
