# Lipu Electronics

An online electronics store web application built with Java Servlets, JSP, JDBC and Oracle Database.

## Features

**Customer**
- Register, log in and log out
- View and edit profile, change password
- Browse products, add to cart and update cart
- Checkout with stock check
- View order history and order details, cancel pending or confirmed orders

**Admin**
- Log in and log out
- Add, view, edit and delete products
- View and delete customers
- Update order status: PENDING, CONFIRMED, SHIPPED, DELIVERED, CANCELLED

## Tech Stack

- Java 21, Java Servlets, JSP, JDBC
- Oracle Database
- HTML, CSS, JavaScript
- Apache Tomcat 9
- Eclipse IDE

## Project Structure

```
src/main/java/com/bean      Data classes
src/main/java/com/dao       Database operations
src/main/java/com/servlet   Request handling
src/main/java/com/util      Database connection
src/main/webapp             JSP and HTML pages
```

## Setup

### 1. Clone

```bash
git clone https://github.com/priyaranjan11-prof/Lipu_Electronics.git
```

### 2. Create the database

```sql
CREATE TABLE ADMIN (
  USERNAME VARCHAR2(50) PRIMARY KEY,
  PASSWORD VARCHAR2(100) NOT NULL
);

CREATE TABLE CUSTOMER (
  CUSTOMER_ID VARCHAR2(20) PRIMARY KEY,
  USERNAME    VARCHAR2(50) UNIQUE NOT NULL,
  PASSWORD    VARCHAR2(100) NOT NULL,
  NAME        VARCHAR2(100),
  DOB         DATE,
  MOBILE      VARCHAR2(15),
  EMAIL       VARCHAR2(100),
  ADDRESS     VARCHAR2(300),
  AADHAAR     VARCHAR2(12),
  PAN         VARCHAR2(10)
);

CREATE TABLE PRODUCT (
  PCODE    VARCHAR2(20) PRIMARY KEY,
  PNAME    VARCHAR2(100),
  PCOMPANY VARCHAR2(100),
  PPRICE   NUMBER(10,2),
  PQTY     NUMBER
);

CREATE TABLE CART (
  CART_ID     NUMBER PRIMARY KEY,
  CUSTOMER_ID VARCHAR2(20) REFERENCES CUSTOMER,
  PCODE       VARCHAR2(20) REFERENCES PRODUCT,
  QUANTITY    NUMBER,
  TOTAL_PRICE NUMBER(12,2)
);

CREATE TABLE ORDERS (
  ORDER_ID     NUMBER PRIMARY KEY,
  CUSTOMER_ID  VARCHAR2(20) REFERENCES CUSTOMER,
  ORDER_DATE   DATE,
  TOTAL_AMOUNT NUMBER(12,2),
  ORDER_STATUS VARCHAR2(20)
);

CREATE TABLE ORDER_ITEMS (
  ORDER_ITEM_ID NUMBER PRIMARY KEY,
  ORDER_ID      NUMBER REFERENCES ORDERS,
  PCODE         VARCHAR2(20) REFERENCES PRODUCT,
  QUANTITY      NUMBER,
  UNIT_PRICE    NUMBER(10,2),
  TOTAL_PRICE   NUMBER(12,2)
);

CREATE SEQUENCE CART_SEQ;
CREATE SEQUENCE ORDER_SEQ;
CREATE SEQUENCE ORDER_ITEM_SEQ;

-- Sample admin for local testing only
INSERT INTO ADMIN VALUES ('admin', 'change_me');
COMMIT;
```

### 3. Set environment variables

The app reads the database login from `DB_USER` and `DB_PASSWORD`. Set them in the Tomcat launch configuration in Eclipse (Run Configurations → Environment).

The connection URL is `jdbc:oracle:thin:@localhost:1521/FREE`. Change it in `DBConnection.java` if your database differs.

### 4. Run

1. In Eclipse, choose File → Import → Existing Projects into Workspace.
2. Add the project to an Apache Tomcat 9 server.
3. Start the server and open `http://localhost:8080/Lipu_Electronics/`.

## Future Improvements

- Hash passwords
- Remove Aadhaar and PAN collection
- Add connection pooling

## Author

Priyaranjan Patra ([@priyaranjan11-prof](https://github.com/priyaranjan11-prof))
