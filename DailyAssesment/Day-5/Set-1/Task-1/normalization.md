# Retail Inventory – Database Normalisation

## Original Spreadsheet

The original spreadsheet contains:

SKU, Product Name, Category, Supplier Name, Supplier Phone, Warehouse, Quantity, Reorder Level.

## Problems in the Original Spreadsheet

### 1. Insertion Anomaly
A new supplier cannot be stored unless a product is added for that supplier.

### 2. Update Anomaly
If a supplier changes their phone number, it must be updated in multiple product rows. Missing one row causes inconsistent data.

### 3. Deletion Anomaly
Deleting the last product supplied by a supplier may accidentally delete all information about that supplier.

## First Normal Form (1NF)

- Each column contains only atomic values.
- Each row represents one product-stock record.
- SKU is used as the primary key.

## Second Normal Form (2NF)

- The table must already be in 1NF.
- Every non-key attribute must depend on the whole primary key.
- Product and supplier details are separated to avoid repeated information.

## Third Normal Form (3NF)

- The table must already be in 2NF.
- No non-key attribute should depend on another non-key attribute.
- Supplier details are stored separately from products.
- Warehouse stock is stored separately from product details.

## Final 3NF Tables

1. Suppliers
   - SupplierID (Primary Key)
   - SupplierName
   - SupplierPhone

2. Products
   - SKU (Primary Key)
   - ProductName
   - CategoryID (Foreign Key)
   - SupplierID (Foreign Key)
   - ReorderLevel

3. Categories
   - CategoryID (Primary Key)
   - CategoryName

4. Warehouses
   - WarehouseID (Primary Key)
   - WarehouseName

5. Inventory
   - InventoryID (Primary Key)
   - SKU (Foreign Key)
   - WarehouseID (Foreign Key)
   - Quantity

## Conclusion

The original spreadsheet is divided into five related tables to reduce data duplication, avoid insertion, update and deletion anomalies, and achieve Third Normal Form (3NF).