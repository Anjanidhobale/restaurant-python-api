# Restaurant Orders API — Python (FastAPI)

REST API built with FastAPI, SQLAlchemy and MySQL.

## Tech Stack
- Python 3.14 + FastAPI
- SQLAlchemy ORM
- MySQL via PyMySQL
- Pydantic v2
- Uvicorn ASGI server

## Setup

### 1. Clone the repo
git clone https://github.com/Anjanidhobale/restaurant-python-api.git
cd restaurant-python-api

### 2. Create virtual environment
python -m venv venv --copies
venv\Scripts\activate.bat

### 3. Install dependencies
pip install -r requirements.txt

### 4. Configure environment
Create a .env file with:
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=
DB_NAME=restaurant_db

### 5. Import database
Run database/restaurant_db.sql in MySQL Workbench

### 6. Run the server
uvicorn app.main:app --reload

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /api/v1/orders | All orders with items and payments |
| GET | /api/v1/orders/{id} | Single order by ID |
| GET | /docs | Swagger UI |

## Data Findings
- 11 unique orders (Order IDs 10 to 20)
- Split payments on multiple orders
- One refunded payment on Order 15
- Price inconsistencies suggest dynamic pricing
- Row 40 missing from order_history
- Tips and discounts on select orders