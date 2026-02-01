# Shopping Center Management Data Warehouse

**ISEP - Pós-Graduação Big Data & Decision Making 2023**  
**Disciplina: Data Warehouses**

## 📋 Project Overview

This project implements a comprehensive Data Warehouse solution for a Shopping Center Management Company focused on rental operations. The system enables analytical queries and decision-making support for shopping center portfolio management, occupancy tracking, revenue analysis, and customer relationship management.

### Team Members
- **Ana Fernandes** – 1150656
- **Daniel Osório** – 1230374
- **Marina Teixeira** – 1230298
- **Pedro Gomes** – 1230304

---

## 🏗️ Architecture & Data Model

The data warehouse follows a **star schema** design with the following structure:

### Dimension Tables
- `dim_address` - Address information for shopping centers and customers
- `dim_shopping` - Shopping center master data
- `dim_shop` - Individual shop/unit details (store number, type, area)
- `dim_customer` - Customer/tenant information
- `dim_contract` - Rental contract details
- `dim_date` - Date dimension for time-based analysis

### Fact Table
- `fact_rents` - Rental transactions with metrics (rent due, utility costs, payments)

### Key Features
- **Star Schema Design**: Optimized for analytical queries
- **Time Series Support**: Date dimension spans from 2022 to 2102 (80+ years)
- **Multi-Shopping Support**: Handles multiple shopping center locations
- **Occupancy Tracking**: Monitors rented vs. available space
- **Financial Metrics**: Tracks rents, utilities, and payment status

---

## 📂 Project Structure & Deliverables

```
./Final_version/
├── presentation/              # Project presentation (PDF format)
├── SQL_scripts/              # Database scripts
│   ├── create_tables_dw.sql # DDL - Schema and table creation
│   ├── inserts_dw.sql       # Sample data inserts
│   └── queries_dw.sql       # Analytical queries
├── configs/                  # Configuration files
│   └── requirements.txt     # Python dependencies
├── faker_final.ipynb         # Data generation notebook
└── readme.md                 # This file
```

### Deliverables

#### 1. SQL Scripts (`./SQL_scripts/`)
- **create_tables_dw.sql** - Creates database, schema, and all dimension/fact tables
- **inserts_dw.sql** - Manual insert examples for testing
- **queries_dw.sql** - Sample analytical queries including:
  - Total revenue by shopping center per semester
  - Top 3 revenue-generating shopping centers
  - Occupancy rates by shopping center

#### 2. Data Generation (`faker_final.ipynb`)
Jupyter notebook that generates realistic test data using the Faker library:
- **33 Shopping Centers** - Real Portuguese shopping mall data from Wikipedia
- **Addresses** - Generated Portuguese addresses using Faker
- **Shops** - Distributed across floors with varying sizes (75-1200 sqm)
- **Contracts** - With configurable occupancy rates (default 85%)
- **Customers** - Portuguese names and contact information
- **Fact Records** - Monthly rental records with payment status

#### 3. Presentation (`./presentation/`)
Project documentation and presentation in PDF format

---

## 🚀 Installation & Setup

### Prerequisites
- **PostgreSQL** database server
- **Python 3.10.4** (or compatible version)
- **pip** package manager
- **Jupyter Notebook** or JupyterLab

### Installation Steps

#### 1. Database Setup
```bash
# Start PostgreSQL server
# On Linux/Mac:
sudo service postgresql start

# On Windows (if installed as service):
net start postgresql
```

#### 2. Create Database Structure
```bash
# Connect to PostgreSQL and run:
psql -U your_username -f SQL_scripts/create_tables_dw.sql
```

This will:
- Create database `shopping`
- Create schema `shopping_rents`
- Create all dimension and fact tables
- Populate `dim_date` with 80+ years of dates

#### 3. Python Environment Setup
```bash
# Create virtual environment
python -m venv venv

# Activate environment
# On Linux/Mac:
source venv/bin/activate
# On Windows:
venv\Scripts\activate

# Install dependencies
pip install -r configs/requirements.txt
```

#### 4. (Optional) Create Jupyter Kernel
```bash
python -m ipykernel install --user --name=shopping_dw --display-name "Shopping DW"
```

---

## 📊 Data Generation Process

### Configuration Parameters

Open `faker_final.ipynb` and configure these parameters at the top:

```python
# Database Connection
dbname = 'shopping'
user = 'your_username'      # Update this
password = 'your_password'  # Update this
host = '127.0.0.1'
port = '5432'
schema = 'shopping_rents'

# Data Generation Parameters
RANDOM_SEED = 42              # For reproducibility
OCCUPANCY = 0.85              # 85% occupancy rate
PERMANENT_PROP = 0.95         # 95% permanent stores
CONTRACT_DURATION = 5         # 5-year contracts
PRICE_RANGE_SQM = (100, 150) # €100-150 per sqm
PROP_PAYING = 0.95            # 95% payment rate
```

### Generation Logic

#### Shopping Centers
- Data extracted from Wikipedia (real Portuguese shopping malls)
- Addresses generated via Faker (Portuguese locale)
- Floor estimation: 3 floors (<100,000m²), 4 floors (≥100,000m²)

#### Shops
- Distributed across floors based on configurable parameter
- Five size categories with proportional distribution:
  - **Small** (75m²): 40%
  - **Medium** (150m²): 30%
  - **Large** (250m²): 20%
  - **Extra-Large** (600m²): 8%
  - **Megastore** (1200m²): 2%
- Type assignment: 95% permanent (P), 5% temporary (T)

#### Contracts
- Created based on occupancy rate (default 85%)
- Random start dates in 2022
- Configurable duration (default 5 years)
- Rent calculated: area × price_per_sqm
- Utility costs: 10% of rent value

#### Customers
- Names, contacts, and addresses generated via Faker
- Portuguese locale for realistic data
- VAT numbers generated

#### Fact Table
- Monthly records for each rented shop
- Payment status randomized (default 95% paying)
- Metrics: rent_due, utility_costs, total_due, rent_paid

### Running the Data Generation

1. Open `faker_final.ipynb` in Jupyter
2. Configure database connection and parameters
3. Run all cells sequentially
4. Data will be exported to PostgreSQL database

**Note**: The notebook automatically connects to the database and populates all tables.

---

## 🔍 Example Analytical Queries

### 1. Total Revenue by Shopping (H1 2023)
```sql
SELECT ds.shopping_name, SUM(fr.rent_due) as total_rent
FROM shopping_rents.fact_rents fr
LEFT JOIN shopping_rents.dim_shopping ds ON ds.shopping_id = fr.shopping_id
LEFT JOIN shopping_rents.dim_date dd ON dd.date_id = fr.date_id
WHERE dd.date_num BETWEEN '2023-01-01' AND '2023-06-30'
GROUP BY ds.shopping_name;
```

### 2. Top 3 Revenue-Generating Shopping Centers (2023)
```sql
SELECT shopping_name, total_rents
FROM (
    SELECT ds.shopping_name, ROUND(SUM(fr.total_due)::numeric, 2) as total_rents
    FROM shopping_rents.fact_rents fr
    LEFT JOIN shopping_rents.dim_shopping ds ON ds.shopping_id = fr.shopping_id
    LEFT JOIN shopping_rents.dim_date dd ON dd.date_id = fr.date_id
    WHERE dd.date_num BETWEEN '2023-01-01' AND '2023-12-31'
    GROUP BY ds.shopping_name
) as subquery
ORDER BY total_rents DESC
LIMIT 3;
```

### 3. Occupancy Rate by Shopping Center (January 2023)
```sql
SELECT 
    ds.shopping_name,
    sh.total_shopping_sqm,
    st.total_rented_sqm,
    CONCAT(ROUND(((st.total_rented_sqm/sh.total_shopping_sqm)*100)::numeric, 2), '%') as occupancy_percentage
FROM shopping_rents.dim_shopping ds 
LEFT JOIN (
    SELECT shopping_id, SUM(rented_sqm) as total_shopping_sqm 
    FROM shopping_rents.fact_rents 
    WHERE date_id = 366 
    GROUP BY shopping_id
) sh ON sh.shopping_id = ds.shopping_id
LEFT JOIN (
    SELECT shopping_id, SUM(rented_sqm) as total_rented_sqm 
    FROM shopping_rents.fact_rents 
    WHERE date_id = 366 AND contract_id IS NOT NULL
    GROUP BY shopping_id
) st ON st.shopping_id = ds.shopping_id;
```

---

## 🛠️ Technology Stack

- **Database**: PostgreSQL
- **Programming Language**: Python 3.10.4
- **Data Generation**: Faker 20.1.0
- **Data Processing**: pandas 2.0.2, numpy 1.26.2
- **Database Connectivity**: psycopg2-binary 2.9.6, SQLAlchemy 2.0.17
- **Development Environment**: Jupyter Notebook

---

## 📈 Data Volume & Scale

- **Shopping Centers**: 33 (based on real Portuguese malls)
- **Shops**: Variable per shopping center (realistic distribution)
- **Time Range**: 2022-01-01 to 2102-01-01 (80+ years)
- **Date Records**: 29,220 dates
- **Fact Records**: Generated based on shops × months × occupancy rate

---

## 🔧 Troubleshooting

### Database Connection Issues
- Verify PostgreSQL is running
- Check credentials in `faker_final.ipynb`
- Ensure database `shopping` exists
- Verify user has CREATE/INSERT permissions

### Import Errors
- Ensure virtual environment is activated
- Reinstall requirements: `pip install -r configs/requirements.txt`
- Verify Python version compatibility

### Data Generation Issues
- Check database schema exists before running notebook
- Verify `dim_date` table is populated
- Ensure sufficient disk space for data generation

---

## 📝 Additional Notes

- The data generation uses **seed = 42** for reproducibility
- All monetary values are in Euros (€)
- Portuguese locale is used for realistic data generation
- The schema supports multi-currency extension if needed
- Date dimension is pre-populated to support long-term analysis

---

## 📧 Contact & Support

For questions or issues related to this project, please contact the team members listed above.

**Academic Institution**: ISEP (Instituto Superior de Engenharia do Porto)  
**Program**: Pós-Graduação Big Data & Decision Making 2023  
**Course**: Data Warehouses
