from pydantic import BaseModel
from typing import List, Optional
from datetime import date


class OrderItemSchema(BaseModel):
    id: int
    item_id: int
    item_name: Optional[str] = None
    category: Optional[str] = None
    size: Optional[str] = None
    price: float
    qty: int
    total: float
    order_status: str

    model_config = {"from_attributes": True}


class PaymentSchema(BaseModel):
    payment_id: int
    payment_date: date
    amount_due: float
    tips: float
    discount: float
    total_paid: float
    payment_type: str
    payment_status: str

    model_config = {"from_attributes": True}


class OrderDetailSchema(BaseModel):
    order_id: int
    order_date: date
    items: List[OrderItemSchema]
    payments: List[PaymentSchema]
    order_total: float
    total_paid: float
    balance: float


class OrderListResponse(BaseModel):
    success: bool
    count: int
    orders: List[OrderDetailSchema]