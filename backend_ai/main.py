from fastapi import FastAPI
from pydantic import BaseModel
import random

app = FastAPI()

class AnalysisRequest(BaseModel):
    current_price: float
    avg_buy_price: float
    total_grams: float

@app.post("/analyze")
async def analyze_market(request: AnalysisRequest):
    current = request.current_price
    avg = request.avg_buy_price
    
    # Logic
    recommendation = "Hold"
    reasoning = "Pasar saat ini stabil dan menunjukkan sinyal netral."
    confidence = 0.65
    
    if avg > 0:
        gain_loss = (current - avg) / avg
        if gain_loss < -0.05:
            recommendation = "Strong Buy"
            reasoning = f"Harga turun {gain_loss:.1%}. Kesempatan emas untuk memperbanyak aset dengan harga murah (DCA)."
            confidence = 0.92
        elif gain_loss > 0.15:
             recommendation = "Sell"
             reasoning = f"Anda sudah untung {gain_loss:.1%}. Pertimbangkan untuk mencairkan sebagian keuntungan."
             confidence = 0.85
        elif gain_loss > 0:
             recommendation = "Hold"
             reasoning = f"Aset sedang tumbuh ({gain_loss:.1%}). Pertahankan posisi Anda untuk jangka panjang."
             confidence = 0.75
    else:
        recommendation = "Buy"
        reasoning = "Emas adalah pelindung nilai yang baik. Mulailah investasi pertama Anda hari ini."
        confidence = 0.90
    
    trend = "Bullish" if random.random() > 0.5 else "Neutral"
    prediction = current * (1 + (random.uniform(-0.01, 0.02)))
    
    return {
        "recommendation": recommendation,
        "confidence_score": confidence,
        "reasoning": reasoning,
        "trend_analysis": trend,
        "prediction_price": prediction
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
