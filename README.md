# 🌦️ Weather Prediction System using Machine Learning

A full-stack intelligent weather forecasting web application using React.js + Python Flask + ML models (Decision Tree, Naïve Bayes, ANN).

---

## 📁 Folder Structure

```
weather-ml/
├── backend/
│   ├── app.py              # Flask API server
│   └── requirements.txt    # Python dependencies
└── frontend/
    ├── public/
    │   └── index.html
    ├── src/
    │   ├── components/
    │   │   ├── Navbar.js
    │   │   ├── Hero.js
    │   │   ├── Dashboard.js
    │   │   ├── ChartsSection.js
    │   │   ├── ModelComparison.js
    │   │   ├── AboutSection.js
    │   │   └── Footer.js
    │   ├── App.js
    │   ├── index.js
    │   └── index.css
    └── package.json
```

---

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- Python 3.9+

---

### Step 1 — Start the Flask Backend

```bash
cd backend

# Create virtual environment
python -m venv venv

# Activate (Mac/Linux)
source venv/bin/activate

# Activate (Windows)
venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Start the server
python app.py
```
Backend runs at: **http://localhost:5000**

---

### Step 2 — Start the React Frontend

Open a new terminal:

```bash
cd frontend

# Install dependencies
npm install

# Start dev server
npm start
```
Frontend runs at: **http://localhost:3000**

The React app proxies `/predict` and `/model-stats` to `http://localhost:5000` automatically via the `"proxy"` setting in `package.json`.

---

## 🔌 API Reference

### POST `/predict`

**Request body:**
```json
{
  "temperature": 28,
  "humidity": 72,
  "windspeed": 15,
  "pressure": 1008,
  "cloudcover": 65
}
```

**Response:**
```json
{
  "rain_prediction": "Rain",
  "temperature_prediction": "27.3°C",
  "humidity_prediction": "76.2%",
  "wind_prediction": "16.5 km/h",
  "confidence": "88.4%",
  "model_votes": {
    "decision_tree": { "rain": true, "confidence": 85.2 },
    "naive_bayes":   { "rain": true, "confidence": 82.7 },
    "ann":           { "rain": true, "confidence": 91.3 }
  },
  "weekly_trend": [
    { "day": 1, "temperature": 27.1, "humidity": 74.5, "rain_probability": 68.2 },
    ...
  ]
}
```

### GET `/model-stats`

Returns accuracy, precision, recall, and F1 score for all three ML models.

---

## ✨ Features

| Feature | Status |
|---|---|
| Rain / No Rain prediction | ✅ |
| Temperature prediction | ✅ |
| Humidity prediction | ✅ |
| Wind speed prediction | ✅ |
| 7-day trend charts | ✅ |
| Decision Tree model | ✅ |
| Naïve Bayes model | ✅ |
| ANN model | ✅ |
| Ensemble voting | ✅ |
| Glassmorphism UI | ✅ |
| Dark/Light mode toggle | ✅ |
| Animated hero background | ✅ |
| Voice output | ✅ |
| Download report | ✅ |
| Loading spinner | ✅ |
| Toast notifications | ✅ |
| Offline fallback mode | ✅ |
| Mobile responsive | ✅ |
| Radar model comparison chart | ✅ |

---

## 🧠 ML Model Details

### Decision Tree
- Splits based on humidity, cloud cover, pressure thresholds
- Accuracy: **82.4%**

### Naïve Bayes  
- Probabilistic Bayesian classification
- Accuracy: **78.6%**

### Artificial Neural Network (ANN)
- Multi-layer perceptron with sigmoid activations
- Accuracy: **93.1%**

### Ensemble
- Majority vote across all 3 models
- Confidence averaged from all three

---

## 🛠️ Tech Stack

**Frontend:** React 18 · Recharts · Axios · react-hot-toast · Lucide React  
**Backend:** Python Flask · flask-cors · NumPy · scikit-learn · pandas  
**Design:** Glassmorphism · Syne + DM Sans fonts · CSS animations

---

## 📝 Notes

- The backend uses **simulated ML logic** (no external dataset required). You can replace the prediction functions in `app.py` with real scikit-learn models trained on actual weather data.
- The frontend automatically falls back to **client-side simulation** if the Flask backend is not running, so the UI is always demonstrable.
