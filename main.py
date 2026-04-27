from fastapi import FastAPI
from database import engine, Base
from routers import todos   # import the router module

# Create database tables
Base.metadata.create_all(bind=engine)

app = FastAPI()

# Include the router
app.include_router(todos.router)

@app.get("/")
def root():
    return {"message": "Todo API is running"}