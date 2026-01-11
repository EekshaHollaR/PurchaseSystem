# Purchase Order Planning System

A simple Rails application to manage inventory and automatically generate daily purchase orders for a single product.

## 1. What This System Does

- **Tracks Stocks**: Monitors current inventory levels, safety stock, and vendor lead times.
- **Analyzes Sales**: Looks at the last 90 days of sales history to calculate daily average demand.
- **Plans Orders**: Automatically calculates how much to order to ensure we don't run out of stock during the vendor's lead time.
- **Generates POs**: Creates "Pending" purchase orders when stock levels dip below the calculated target.

## 2. Setup

Prerequisites: Ruby, Rails, SQLite3.

1.  **Install Dependencies**
    ```bash
    bundle install
    ```

2.  **Setup Database**
    ```bash
    bin/rails db:migrate
    ```

3.  **Seed Data**
    Populates the database with realistic test inventory and 90 days of sales history.
    ```bash
    bin/rails db:seed
    ```

## 3. How to Run the Planner

The core logic is in `PurchaseOrderPlanner`. You can run it manually via a Rake task:

```bash
bin/rails orders:plan
```

This will:
1.  Read the current state.
2.  Calculate if an order is needed.
3.  Create a `PurchaseOrder` record if necessary.
4.  Output the result to the console and logs.

## 4. How to View Orders

### Web Dashboard
We have a simple UI to visualize the system state.

1.  Start the server:
    ```bash
    bin/rails s
    ```
2.  Open **[http://localhost:3000](http://localhost:3000)** in your browser.

The Dashboard shows:
- Current Stock & Configuration
- Sales Summary (Total & Average)
- **Purchase Suggestions** (Recommended Order Qty)
- Pending & Past Orders
