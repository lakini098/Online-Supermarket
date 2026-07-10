<div align="center">

# 🛒 FreshMart — Online Supermarket

**A modern, full-stack grocery shopping platform with a rich customer experience and a powerful admin panel.**

[![Java](https://img.shields.io/badge/Java-17-orange?style=for-the-badge&logo=java)](https://www.java.com)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.2.3-brightgreen?style=for-the-badge&logo=springboot)](https://spring.io/projects/spring-boot)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?style=for-the-badge&logo=mysql)](https://www.mysql.com)
[![Maven](https://img.shields.io/badge/Maven-Build-red?style=for-the-badge&logo=apachemaven)](https://maven.apache.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)](LICENSE)

</div>

---

## 📖 Table of Contents

- [About the Project](#-about-the-project)
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
- [Default Credentials](#-default-credentials)
- [Application Pages](#-application-pages)
- [Database Schema](#%EF%B8%8F-database-schema)
- [How Pricing Works](#-how-pricing--stock-works)
- [Building for Production](#-building-for-production)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🌟 About the Project

**FreshMart** is a complete online supermarket system built as a monolithic Spring Boot web application. It provides:

- A **premium dark-themed storefront** for customers to browse, search, and shop
- A **full admin control panel** for managing products, categories, and orders
- A **flexible pricing model** — sell apples by `100g`, milk by `1 unit`, or rice by `1kg`
- **Secure session-based authentication** with SHA-256 hashed passwords

This project demonstrates a complete MVC architecture using Spring Boot with server-side rendering via JSP.

---

## ✨ Features

### 🧑‍💼 Admin Panel
| Feature | Description |
|---|---|
| 📦 Product Management | Add, edit, delete products with price, stock, image, category |
| 🏷️ Flexible Pricing | Set price per custom unit — `100g`, `1kg`, `1 unit`, `250ml`, etc. |
| 📊 Stock Tracking | Track total stock separately (e.g. `100 kg` stock, price per `100g`) |
| 🗂️ Category Management | Create and delete product categories |
| 📋 Order Management | View all orders, update delivery status |
| 💰 Auto Payment | COD orders auto-marked **PAID** when status set to **DELIVERED** |
| 📈 Dashboard Stats | Live counts of total products, orders, and users |

### 🛍️ Customer Storefront
| Feature | Description |
|---|---|
| 🔍 Search & Filter | Search by keyword, filter by category |
| 🖼️ Product Details | Full-page view with image, description, stock info |
| 🛒 Shopping Cart | Add to cart, update quantities, remove items |
| 💳 Checkout | Shipping address form with COD & Card payment options |
| 📦 My Orders | Order history with live status and payment badges |
| ✅ Order Confirmation | Success page after placing order |

### 🔐 Authentication
| Feature | Description |
|---|---|
| 👤 Registration | New customer account creation |
| 🔑 Login | Role-based redirect — admins go to `/admin`, customers go to `/` |
| 🔒 Security | Passwords hashed with **SHA-256** |
| 🛡️ Route Protection | Protected pages redirect unauthenticated users to `/login` |

---

## 🛠️ Tech Stack

```
┌─────────────────────────────────────────┐
│              FreshMart Stack             │
├────────────────┬────────────────────────┤
│ Language       │ Java 17                 │
│ Framework      │ Spring Boot 3.2.3       │
│ Web Layer      │ Spring MVC              │
│ Templates      │ JSP + JSTL              │
│ ORM            │ Spring Data JPA         │
│ Database       │ MySQL 8+                │
│ Security       │ Session + SHA-256       │
│ Build          │ Maven Wrapper           │
│ Packaging      │ WAR (embedded Tomcat)   │
│ CSS            │ Vanilla CSS (dark mode) │
└────────────────┴────────────────────────┘
```

---

## 📁 Project Structure

```
online-supermarket/
├── 📄 pom.xml                                  # Maven dependencies
├── 📄 README.md
└── src/main/
    ├── java/com/supermarket/
    │   ├── 🚀 SupermarketApplication.java       # Entry point + DB seed data
    │   │
    │   ├── controller/
    │   │   ├── AdminController.java             # Admin CRUD: products, orders, categories
    │   │   ├── AuthController.java              # Login, register, logout
    │   │   ├── CartController.java              # Session-based cart management
    │   │   ├── CheckoutController.java          # Order placement + payment logic
    │   │   └── HomeController.java              # Product listing + detail page
    │   │
    │   ├── model/
    │   │   ├── Product.java                     # price_unit + stock_unit fields
    │   │   ├── Category.java
    │   │   ├── Order.java                       # status + payment_status
    │   │   ├── OrderItem.java                   # quantity as Double
    │   │   ├── User.java                        # role: ADMIN / CUSTOMER
    │   │   └── CartItem.java                    # Transient cart helper
    │   │
    │   └── repository/
    │       ├── ProductRepository.java
    │       ├── CategoryRepository.java
    │       ├── OrderRepository.java
    │       ├── OrderItemRepository.java
    │       └── UserRepository.java
    │
    ├── resources/
    │   └── application.properties               # DataSource + JSP config
    │
    └── webapp/
        ├── assets/
        │   └── css/style.css                    # Dark glassmorphism theme
        └── WEB-INF/views/
            ├── index.jsp                        # Product grid with search/filter
            ├── product.jsp                      # Product detail page
            ├── cart.jsp                         # Shopping cart
            ├── checkout.jsp                     # Checkout + payment form
            ├── my_orders.jsp                    # Order history
            ├── order_success.jsp                # Post-order confirmation
            ├── admin.jsp                        # Admin dashboard (products/orders/cats)
            ├── login.jsp
            ├── register.jsp
            └── partials/
                ├── header.jsp                   # Nav bar + cart count badge
                └── footer.jsp
```

---

## 🚀 Getting Started

### ✅ Prerequisites

Make sure you have the following installed:

- [Java 17+](https://adoptium.net/)
- [MySQL 8+](https://dev.mysql.com/downloads/)
- [Git](https://git-scm.com/)

---

### Step 1 — Clone the Repository

```bash
git clone https://github.com/your-username/online-supermarket.git
cd online-supermarket
```

---

### Step 2 — Create the MySQL Database

Open your MySQL client and run:

```sql
CREATE DATABASE online_spermarket;
```

> **Note:** The database name is `online_spermarket` — this exact spelling is used in the config.

---

### Step 3 — Configure Database Connection

Edit `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/online_spermarket?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
spring.datasource.username=YOUR_MYSQL_USERNAME
spring.datasource.password=YOUR_MYSQL_PASSWORD
```

---

### Step 4 — Run the Application

```bash
# Windows
.\mvnw spring-boot:run

# macOS / Linux
./mvnw spring-boot:run
```

🌐 Open your browser and go to: **[http://localhost:8080](http://localhost:8080)**

> 💡 On the **first run**, the application automatically:
> - Creates all database tables via Hibernate (`ddl-auto=update`)
> - Seeds sample categories (Produce, Dairy & Eggs)
> - Seeds sample products (Fresh Apples, Whole Milk)
> - Creates the default **admin** account

---

## 🔑 Default Credentials

| Role | Username | Password | Redirect After Login |
|---|---|---|---|
| 🔴 Admin | `admin` | `admin123` | `/admin` (Admin Dashboard) |
| 🟢 Customer | *(register at `/register`)* | *(your choice)* | `/` (Home Page) |

---

## 📸 Application Pages

| Page | URL | Access |
|---|---|---|
| 🏠 Home / Product Grid | `/` or `/index` | Public |
| 🖼️ Product Details | `/product?id={id}` | Public |
| 🛒 Shopping Cart | `/cart` | Public |
| 💳 Checkout | `/checkout` | Logged In |
| 📦 My Orders | `/my_orders` | Logged In |
| 👤 Login | `/login` | Guest Only |
| 📝 Register | `/register` | Guest Only |
| ⚙️ Admin Dashboard | `/admin` | Admin Only |

---

## 🗄️ Database Schema

### `users`
| Column | Type | Notes |
|---|---|---|
| id | INT | Primary Key, Auto Increment |
| username | VARCHAR(50) | Unique |
| email | VARCHAR(100) | Unique |
| password | VARCHAR(64) | SHA-256 hex hash |
| role | VARCHAR(20) | `CUSTOMER` or `ADMIN` |

### `categories`
| Column | Type | Notes |
|---|---|---|
| id | INT | Primary Key |
| name | VARCHAR(100) | Category name |
| description | TEXT | Optional description |

### `products`
| Column | Type | Notes |
|---|---|---|
| id | INT | Primary Key |
| name | VARCHAR(100) | Product name |
| description | TEXT | Full description |
| price | DECIMAL(10,2) | Price for one `price_unit` |
| price_unit | VARCHAR(30) | e.g. `100g`, `1 unit`, `1kg` |
| stock_quantity | DOUBLE | Total stock (in `stock_unit`) |
| stock_unit | VARCHAR(20) | e.g. `kg`, `units`, `litre` |
| image_url | VARCHAR(255) | Remote image URL |
| category_id | INT (FK) | → `categories.id` |
| created_at | DATETIME | Auto-set on creation |

### `orders`
| Column | Type | Notes |
|---|---|---|
| id | INT | Primary Key |
| user_id | INT (FK) | → `users.id` |
| total_amount | DECIMAL(10,2) | Grand total |
| status | VARCHAR(20) | `PENDING` / `PROCESSING` / `SHIPPED` / `DELIVERED` / `CANCELLED` |
| payment_status | VARCHAR(20) | `UNPAID` (COD) or `PAID` (Card / auto on delivery) |
| shipping_address | TEXT | Full address string |
| created_at | DATETIME | Order timestamp |

### `order_items`
| Column | Type | Notes |
|---|---|---|
| id | INT | Primary Key |
| order_id | INT (FK) | → `orders.id` |
| product_id | INT (FK) | → `products.id` |
| quantity | DOUBLE | Number of `price_unit`s ordered |
| price | DECIMAL(10,2) | Unit price locked at order time |

---

## 📝 How Pricing & Stock Works

FreshMart uses a **dual-unit system** — one unit for tracking your total stock, another for what customers actually buy:

| Product | Stock Qty | Stock Unit | Price | Price Per |
|---|---|---|---|---|
| 🍎 Apples | `100` | `kg` | Rs. 65.00 | `100g` |
| 🥛 Whole Milk | `200` | `units` | Rs. 420.00 | `1 unit` |
| 🫒 Olive Oil | `50` | `litre` | Rs. 180.00 | `250ml` |

**Customer flow example:**
> Customer wants **300g** of apples → selects quantity `3` (= 3 × 100g) → pays **Rs. 195**

**Admin sets it up as:**
- Stock: `100` **kg**
- Price: `Rs. 65` per **`100g`**

---

## 🏗️ Building for Production

```bash
.\mvnw clean package -DskipTests
```

Output WAR file:
```
target/online-supermarket-1.0.0.war
```

Deploy to any servlet container (Apache Tomcat, WildFly, etc.) or run directly:

```bash
java -jar target/online-supermarket-1.0.0.war
```

---

## 🤝 Contributing

Contributions are welcome! Here's how to get started:

1. **Fork** the repository
2. **Create** a feature branch
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. **Commit** your changes
   ```bash
   git commit -m "feat: add your feature description"
   ```
4. **Push** to your fork
   ```bash
   git push origin feature/your-feature-name
   ```
5. **Open a Pull Request** on GitHub

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

<div align="center">

Made with ❤️ using **Spring Boot** · **JPA** · **JSP** · **MySQL**

⭐ Star this repo if you found it useful!

</div>
