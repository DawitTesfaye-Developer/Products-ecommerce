# 🎮 Digital Products E-commerce Store Database – Level 1 Complete! 🏆

## 🗺️ Project Quest
Welcome, hero! Your mission: design and implement a **full-featured relational database** for a digital products e-commerce store.  

Your rewards? Efficient data storage, normalized tables, and fully tracked orders & payments. 💎

---

## ⚔️ Hero Abilities (Features)
- 🧙‍♂️ **User Management** – Unique heroes (users) with secure credentials.
- 🛡️ **Product & Category Tracking** – Equip your store with categories and products.
- 📦 **Order Management** – Track every quest item purchased by your heroes.
- 🔗 **OrderItems** – Conquer the **many-to-many boss** linking orders and products.
- 💰 **Payments** – Defeat payment chaos with one-to-one order tracking.
- 🛡️ **Data Integrity Shields** – Primary keys, foreign keys, UNIQUE, NOT NULL, and CHECK constraints.

---

## 🏰 Database Castle (Schema)
### **Users Table**
- 🆔 UserID (PK)
- 🧑 FullName
- ✉️ Email (Unique)
- 🔒 Password
- ⏱️ CreatedAt

### **Categories Table**
- 🆔 CategoryID (PK)
- 🏷️ CategoryName (Unique)

### **Products Table**
- 🆔 ProductID (PK)
- 📦 ProductName
- 📝 Description
- 💵 Price
- 🏷️ CategoryID (FK → Categories.CategoryID)
- ⏱️ CreatedAt

### **Orders Table**
- 🆔 OrderID (PK)
- 🧑 UserID (FK → Users.UserID)
- ⏱️ OrderDate
- 💰 TotalAmount
- 🎯 Status (Pending, Completed, Cancelled)

### **OrderItems Table** (Many-to-Many Boss)
- 🆔 OrderItemID (PK)
- 🧩 OrderID (FK → Orders.OrderID)
- 📦 ProductID (FK → Products.ProductID)
- 🔢 Quantity (must be > 0)
- 💵 Price

### **Payments Table** (One-to-One Quest Reward)
- 🆔 PaymentID (PK)
- 🏷️ OrderID (FK → Orders.OrderID, Unique)
- ⏱️ PaymentDate
- 💳 PaymentMethod (Credit Card, PayPal, Bank Transfer)
- 💰 Amount
- 🎯 Status (Pending, Completed, Failed)

---

## 🕹️ How to Play (Installation)

1. ⚡ Clone your adventure repo:
```bash
git clone <repo-url>
cd DigitalProductsEcommerce


2. 🛠️ Open MySQL or XAMPP:

    mysql -u root -p

3. 🗡️ Run the SQL script to unlock all levels:

    SOURCE DigitalStore.sql;


