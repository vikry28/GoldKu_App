from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import List, Optional
import numpy as np
import pandas as pd
from sklearn.linear_model import LinearRegression
import joblib
import os
import random
from datetime import datetime, timedelta
import google.generativeai as genai
from dotenv import load_dotenv

load_dotenv()

app = FastAPI(title="GoldKu AI Advanced Backend")

# Model path
MODEL_PATH = "gold_price_model.pkl"
SCALER_PATH = "scaler.pkl"

# Configure Gemini
GENAI_API_KEY = os.getenv("GEMINI_API_KEY")
if GENAI_API_KEY:
    genai.configure(api_key=GENAI_API_KEY)
    gemini_model = genai.GenerativeModel('gemini-1.5-flash')
else:
    gemini_model = None

class AnalysisRequest(BaseModel):
    current_price: float
    avg_buy_price: float
    total_grams: float
    history: Optional[List[float]] = None
    language: str = "id"

class TrainingData(BaseModel):
    prices: List[float]
    dates: List[str]

class PredictionResponse(BaseModel):
    recommendation: str
    confidence_score: float
    reasoning: str
    trend_analysis: str
    prediction_price: float

def train_model(prices: List[float]):
    """Trains a simple linear regression model for future price prediction"""
    if len(prices) < 5:
        return None
    
    X = np.array(range(len(prices))).reshape(-1, 1)
    y = np.array(prices)
    
    model = LinearRegression()
    model.fit(X, y)
    
    # Save model
    joblib.dump(model, MODEL_PATH)
    return model

def load_model():
    if os.path.exists(MODEL_PATH):
        return joblib.load(MODEL_PATH)
    return None

@app.post("/train")
async def train(data: TrainingData):
    """Endpoint to train the AI with historical data"""
    if len(data.prices) < 5:
        raise HTTPException(status_code=400, detail="Need at least 5 data points to train.")
    
    model = train_model(data.prices)
    if model:
        return {"status": "success", "message": f"Model trained with {len(data.prices)} data points."}
    else:
        raise HTTPException(status_code=500, detail="Training failed.")

@app.post("/analyze", response_model=PredictionResponse)
async def analyze(request: AnalysisRequest):
    current = request.current_price
    avg = request.avg_buy_price
    lang = request.language.lower()
    
    # ML Prediction
    model = load_model()
    if model:
        # Predict next step
        next_index = 30 # arbitrary index for "tomorrow" based on training
        if request.history:
            next_index = len(request.history)
        
        predicted_price = float(model.predict([[next_index]])[0])
    else:
        # Fallback to random walk if no model
        predicted_price = current * (1 + random.uniform(-0.02, 0.03))

    # Calculate indicators
    gain_loss = (current - avg) / avg if avg > 0 else 0
    price_diff = predicted_price - current
    trend = "Bullish" if price_diff > 0 else "Bearish"
    
    # Complex Reasoning with Gemini (if available)
    reasoning = ""
    recommendation = "Hold"
    confidence = 0.70

    if gemini_model:
        lang_str = "Indonesian" if lang == "id" else "English"
        prompt = f"""
        Analyze gold investment for a user.
        Current Gold Price: {current}
        Average Buy Price: {avg}
        Total Grams Owned: {request.total_grams}
        Predicted Price (from ML): {predicted_price}
        Profit/Loss: {gain_loss:.2%}
        
        Language Requirement: Provide the reasoning in {lang_str}.
        
        Provide:
        1. Recommendation (Buy, Sell, Hold, or Strong Buy)
        2. Short reasoning in {lang_str} (max 2 sentences)
        3. Confidence score (0.0 to 1.0)
        4. Trend Analysis (Bullish, Bearish, or Sideways)
        
        Format output as JSON:
        {{"recommendation": "...", "reasoning": "...", "confidence": 0.0, "trend": "..."}}
        """
        try:
            response = gemini_model.generate_content(prompt)
            import json
            # Extract JSON from response (handling potential markdown)
            text = response.text
            if "```json" in text:
                text = text.split("```json")[1].split("```")[0]
            elif "```" in text:
                text = text.split("```")[1].split("```")[0]
            
            ai_data = json.loads(text.strip())
            recommendation = ai_data.get("recommendation", recommendation)
            reasoning = ai_data.get("reasoning", "Analisis pasar berdasarkan pergerakan harga terkini." if lang == "id" else "Market analysis based on current price movements.")
            confidence = ai_data.get("confidence", confidence)
            trend = ai_data.get("trend", trend)
        except Exception as e:
            # Fallback reasoning logic
            print(f"Gemini error: {e}")
            if lang == "id":
                if gain_loss < -0.05:
                    recommendation = "Strong Buy"
                    reasoning = "Harga di bawah rata-rata beli Anda. Saat tepat untuk melakukan Dollar Cost Averaging."
                elif gain_loss > 0.15:
                    recommendation = "Sell"
                    reasoning = "Keuntungan cukup tinggi. Pertimbangkan untuk merealisasikan profit sebagian."
                else:
                    reasoning = "Tren pasar menunjukkan stabilitas. Tetap pantau pergerakan harga harian."
            else:
                if gain_loss < -0.05:
                    recommendation = "Strong Buy"
                    reasoning = "Price is below your average buy. Good time for Dollar Cost Averaging."
                elif gain_loss > 0.15:
                    recommendation = "Sell"
                    reasoning = "Profit is quite high. Consider taking some profit."
                else:
                    reasoning = "Market trend shows stability. Keep monitoring daily price movements."
    else:
        # Simple Logic Fallback
        if lang == "id":
            if gain_loss < -0.05:
                recommendation = "Strong Buy"
                reasoning = "Harga di bawah rata-rata beli Anda. Saat tepat untuk melakukan Dollar Cost Averaging."
            elif gain_loss > 0.15:
                recommendation = "Sell"
                reasoning = "Keuntungan cukup tinggi. Pertimbangkan untuk merealisasikan profit sebagian."
            else:
                reasoning = "Tren pasar menunjukkan stabilitas. Tetap pantau pergerakan harga harian."
        else:
            if gain_loss < -0.05:
                recommendation = "Strong Buy"
                reasoning = "Price is below your average buy. Good time for Dollar Cost Averaging."
            elif gain_loss > 0.15:
                recommendation = "Sell"
                reasoning = "Profit is quite high. Consider taking some profit."
            else:
                reasoning = "Market trend shows stability. Keep monitoring daily price movements."

    return {
        "recommendation": recommendation,
        "confidence_score": confidence,
        "reasoning": reasoning,
        "trend_analysis": trend,
        "prediction_price": predicted_price
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
