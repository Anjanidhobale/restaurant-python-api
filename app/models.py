from sqlalchemy import Column, Integer, String, Float, Date, ForeignKey
from app.database import Base

class Menu(Base):
    __tablename__ = "menus"
    id = Column(Integer, primary_key=True)
    name = Column(String(100))

class Category(Base):
    __tablename__ = "categories"
    id = Column(Integer, primary_key=True)
    name = Column(String(100))
    menu_id = Column(Integer, ForeignKey("menus.id"))

class MenuItem(Base):
    __tablename__ = "menu_items"
    id = Column(Integer, primary_key=True)
    name = Column(String(100))
    cat_id = Column(Integer, ForeignKey("categories.id"))
    menu_id = Column(Integer, ForeignKey("menus.id"))
    size = Column(String(50), nullable=True)
    price = Column(String(50))

class OrderHistory(Base):
    __tablename__ = "order_history"
    id = Column(Integer, primary_key=True, index=True)
    order_date = Column(Date)
    order_id = Column(Integer, index=True)
    item_id = Column(Integer, ForeignKey("menu_items.id"))
    size = Column(String(20), nullable=True)
    price = Column(Float)
    qty = Column(Integer)
    order_status = Column(String(50))
    total = Column(Float)

class Payment(Base):
    __tablename__ = "payments"
    id = Column(Integer, primary_key=True)
    payment_date = Column(Date)
    payment_id = Column(Integer, unique=True)
    order_id = Column(Integer, ForeignKey("order_history.order_id"))
    amount_due = Column(Float)
    tips = Column(Float, default=0)
    discount = Column(Float, default=0)
    total_paid = Column(Float)
    payment_type = Column(String(20))
    payment_status = Column(String(20))