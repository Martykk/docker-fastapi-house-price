from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.get("/predict")
def predict(area:float):
    price = area * 2 + 10 
    return {"predicted_price": price, "status": "success"}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)
    