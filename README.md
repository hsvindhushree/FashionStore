
# FashionStore

Simple Java Full Stack E-Commerce Web Application for fashion products.

## Project Overview
FashionStore is a Java Full Stack E-Commerce Web Application developed to provide users with an online
shopping experience for fashion products. The application allows users to browse products, manage
carts, place orders, apply coupons, track orders, and submit reviews.

The project also includes an Admin Module for managing products, customers, orders, refunds,
rewards, and offers efficiently.

## Features

### User Features
- User Registration & Login
- Browse Fashion Products
- View Product Details
- Add to Cart
- Update Cart Quantity
- Apply Coupons
- Place Orders
- Track Orders
- Submit Reviews & Ratings
- Reward Points System
- Secure Logout

### Admin Features
- Admin Login
- Add/Edit/Delete Products
- Manage Orders
- Manage Customers
- Manage Coupons & Offers
- Handle Refund Requests
- Monitor Dashboard Activities

## Technologies Used
| Technology | Purpose |
|---|---|
| Java | Backend Development |
| JSP | Dynamic Web Pages |
| Servlets | Request Handling |
| JDBC | Database Connectivity |
| MySQL | Database Management |
| HTML | Page Structure |
| CSS | Styling |
| JavaScript | Client-side Validation |
| Maven | Dependency Management |
| Apache Tomcat | Server Deployment |
| Jakarta EE | Enterprise Java APIs |

## Project Architecture
The project follows the MVC (Model View Controller) architecture.

- Model: Contains Java classes and database entities.
- View: Contains JSP pages for frontend UI.
- Controller: Contains Servlets to process user requests.

## Project Structure
```
FashionStore
│
├── src/main/java
│   ├── controller
│   ├── dao
│   ├── dao/impl
│   ├── model
│   ├── filter
│   └── util
│
├── src/main/webapp
│   ├── css
│   ├── js
│   ├── images
│   └── jsp pages
│
├── pom.xml
└── target
```

## Database Tables (examples)
- users
- admin
- products
- product_variants
- product_images
- categories
- cart
- cart_items
- orders
- order_items
- coupons
- rewards
- reviews
- refunds

## Application Flow
Frontend (JSP/HTML/CSS)
↓
Servlets (Controller Layer)
↓
DAO Layer
↓
MySQL Database

## Important Functionalities

### Cart Management
- Add products to cart
- Update quantity
- Remove products
- View total amount

### Coupon System
Users can apply discount coupons during checkout.

### Review System
Customers can provide ratings and reviews for products.

### Reward System
Reward points are maintained based on purchases.

### Order Tracking
Users can track order status after placing orders.

## Future Enhancements
- Razorpay Payment Gateway
- AI-based Product Recommendations
- Wishlist Functionality
- Email Notifications
- OTP Verification
- Mobile Responsive Design

## Learning Outcomes
Through this project, I gained practical knowledge in:
- Java Full Stack Development
- MVC Architecture
- JDBC Connectivity
- JSP & Servlets
- Database Management
- Session Handling
- Maven Build Tool
- Web Application Deployment

## Developed By
Manju

## Prerequisites
- Java 11+ (or project JDK)
- Maven
- Tomcat (or any servlet container)

## Build
From the workspace root run:

```bash
mvn clean package -DskipTests
```

Or use the VS Code task: "Build WAR".

## Deploy
Use the provided script to start/deploy to Tomcat:

```powershell
powershell.exe -ExecutionPolicy Bypass -File "start_server.ps1"
```

Or run the VS Code task: "Deploy to Tomcat" / "Deploy to Tomcat Debug".

## Run tests

```bash
mvn test
```

## Notes
- Webapp runnable output is under `target/FashionStore` after packaging.
- If the file explorer doesn't show this file immediately, refresh the explorer view.

