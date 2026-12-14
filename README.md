# HandsMen Threads — Salesforce CRM, Inventory & Order Automation

An end-to-end Salesforce implementation designed to centralize customer management, product catalog tracking, order validation, warehouse inventory alerts, and automated loyalty tier updates for **HandsMen Threads**.

## 🎥 Project Demo Video
* **Watch the Full Walkthrough:** [https://drive.google.com/file/d/19tM7al3ZoPeI415GAjcy5Cy5wZC7yYjX/view?usp=sharing]

## 📄 Project Documentation
* **Full Technical & Functional Documentation:** [HandsMen_Threads_Documentation_Formatted.pdf](./HandsMen_Threads_Documentation_Formatted.pdf)

---

## 🏗️ System Architecture & Key Features

### 1. Custom Data Model
* **HandsMen Customer:** Tracks customer profiles, loyalty status, and total purchases (with a dynamic Full Name formula field).
* **HandsMen Order:** Tracks order status (`Pending`, `Confirmed`, `Rejected`), quantities, and total amounts via a Lookup to Customer.
* **HandsMen Product:** Manages product SKUs, pricing, and stock levels.
* **Inventory:** Linked to Product via a **Master-Detail relationship** with a formula field indicating `Available` vs. `Low Stock`.
* **Marketing Campaign:** Tracks promotional outreach linked to Customers.

### 2. Data Integrity (Validation Rules)
* Enforces valid `@gmail.com` domains on Customer email addresses.
* Prevents zero or negative values on Order `Total Amount` and Inventory `Stock Quantity`.

### 3. Security & Access Control
* Multi-tier **Role Hierarchy** (CEO down to Sales, Inventory, and Marketing teams).
* Custom profile (**Platform 1**) paired with modular **Permission Sets** (`Permission_Platform_1`) for granular object-level CRUD access.

### 4. Declarative Automation (Salesforce Flows)
* **Order Confirmation Flow (Record-Triggered):** Sends an HTML confirmation email when an order is confirmed.
* **Low Stock Alert Flow (Record-Triggered):** Dispatches an immediate email alert when inventory drops below 5 units.
* **Loyalty Tier Update Flow (Schedule-Triggered):** Evaluates customer `Total Purchases` daily to assign `Gold` (>1,000), `Silver` (500–1,000), or `Bronze` (<500) tiers.

### 5. Programmatic Automation (Apex)
* **`OrderTrigger` & `OrderTriggerHandler`:** Bulkified trigger enforcing order quantity rules (`Confirmed` > 500, `Pending` > 200, `Rejected` = 0).
* **`InventoryBatchJob`:** Scheduled nightly Batch Apex job (`Database.Batchable` + `Schedulable`) that automatically restocks products with fewer than 10 units by adding 50 units.
