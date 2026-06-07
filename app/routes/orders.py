from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from sqlalchemy import text
from app.database import get_db
from app.schemas import OrderListResponse, OrderDetailSchema, OrderItemSchema, PaymentSchema
from typing import List

router = APIRouter(prefix="/api/v1", tags=["Orders"])

@router.get("/orders", response_model=OrderListResponse, summary="Get all orders with full details")
def get_all_orders(db: Session = Depends(get_db)):
    """
    Returns all orders with:
    - Full item details (name, category, size, price, qty)
    - All payment records per order
    - Calculated totals and balance
    """
    try:
        # Get all unique order IDs
        order_ids_result = db.execute(
            text("SELECT DISTINCT order_id, order_date FROM order_history ORDER BY order_id")
        ).fetchall()

        orders = []

        for row in order_ids_result:
            order_id = row.order_id
            order_date = row.order_date

            # Get order items with menu info
            items_result = db.execute(text("""
                SELECT oh.id, oh.item_id, mi.name AS item_name,
                       c.name AS category, oh.size, oh.price,
                       oh.qty, oh.total, oh.order_status
                FROM order_history oh
                LEFT JOIN menu_items mi ON oh.item_id = mi.id
                LEFT JOIN categories c ON mi.cat_id = c.id
                WHERE oh.order_id = :oid
            """), {"oid": order_id}).fetchall()

            items = [
                OrderItemSchema(
                    id=i.id,
                    item_id=i.item_id,
                    item_name=i.item_name,
                    category=i.category,
                    size=i.size,
                    price=i.price,
                    qty=i.qty,
                    total=i.total,
                    order_status=i.order_status
                ) for i in items_result
            ]

            # Get payments for this order
            payments_result = db.execute(text("""
                SELECT payment_id, payment_date, amount_due, tips,
                       discount, total_paid, payment_type, payment_status
                FROM payments
                WHERE order_id = :oid
            """), {"oid": order_id}).fetchall()

            payments = [
                PaymentSchema(
                    payment_id=p.payment_id,
                    payment_date=p.payment_date,
                    amount_due=p.amount_due,
                    tips=p.tips,
                    discount=p.discount,
                    total_paid=p.total_paid,
                    payment_type=p.payment_type,
                    payment_status=p.payment_status
                ) for p in payments_result
            ]

            order_total = round(sum(i.total for i in items), 4)
            total_paid = round(sum(p.total_paid for p in payments), 4)
            balance = round(order_total - total_paid, 4)

            orders.append(OrderDetailSchema(
                order_id=order_id,
                order_date=order_date,
                items=items,
                payments=payments,
                order_total=order_total,
                total_paid=total_paid,
                balance=balance
            ))

        return OrderListResponse(success=True, count=len(orders), orders=orders)

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/orders/{order_id}", response_model=OrderDetailSchema, summary="Get single order")
def get_order(order_id: int, db: Session = Depends(get_db)):
    row = db.execute(
        text("SELECT DISTINCT order_id, order_date FROM order_history WHERE order_id = :oid"),
        {"oid": order_id}
    ).fetchone()

    if not row:
        raise HTTPException(status_code=404, detail=f"Order {order_id} not found")

    items_result = db.execute(text("""
        SELECT oh.id, oh.item_id, mi.name AS item_name,
               c.name AS category, oh.size, oh.price,
               oh.qty, oh.total, oh.order_status
        FROM order_history oh
        LEFT JOIN menu_items mi ON oh.item_id = mi.id
        LEFT JOIN categories c ON mi.cat_id = c.id
        WHERE oh.order_id = :oid
    """), {"oid": order_id}).fetchall()

    items = [OrderItemSchema(
        id=i.id, item_id=i.item_id, item_name=i.item_name,
        category=i.category, size=i.size, price=i.price,
        qty=i.qty, total=i.total, order_status=i.order_status
    ) for i in items_result]

    payments_result = db.execute(text("""
        SELECT payment_id, payment_date, amount_due, tips,
               discount, total_paid, payment_type, payment_status
        FROM payments WHERE order_id = :oid
    """), {"oid": order_id}).fetchall()

    payments = [PaymentSchema(
        payment_id=p.payment_id, payment_date=p.payment_date,
        amount_due=p.amount_due, tips=p.tips, discount=p.discount,
        total_paid=p.total_paid, payment_type=p.payment_type,
        payment_status=p.payment_status
    ) for p in payments_result]

    order_total = round(sum(i.total for i in items), 4)
    total_paid = round(sum(p.total_paid for p in payments), 4)

    return OrderDetailSchema(
        order_id=order_id, order_date=row.order_date,
        items=items, payments=payments,
        order_total=order_total, total_paid=total_paid,
        balance=round(order_total - total_paid, 4)
    )