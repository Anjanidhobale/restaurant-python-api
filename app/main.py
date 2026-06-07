from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routes import orders

app = FastAPI(
    title="Restaurant Orders API",
    description="API to manage restaurant orders, items and payments",
    version="1.0.0"
)

# Security: CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Restrict in production
    allow_methods=["GET"],
    allow_headers=["*"],
)

app.include_router(orders.router)

@app.get("/", tags=["Health"])
def root():
    return {"status": "ok", "message": "Restaurant API is running"}