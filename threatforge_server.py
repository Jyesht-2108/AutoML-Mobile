from fastapi import FastAPI, WebSocket, WebSocketDisconnect
from fastapi.middleware.cors import CORSMiddleware
import asyncio
import json
import random
from datetime import datetime

app = FastAPI(title="ThreatForge Backend")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

def get_timestamp():
    return datetime.now().strftime("%H:%M:%S")

async def simulate_pipeline(websocket: WebSocket, prompt: str):
    """Simulate the four-stage multi-agent MLOps pipeline"""
    
    stages = [
        {
            "stage": "TI Agent: Data Discovery & Prep",
            "logs": [
                "🔍 Initializing Threat Intelligence Agent...",
                f"📋 Analyzing threat request: '{prompt[:50]}...'",
                "🌐 Searching public threat databases (VirusTotal, MITRE ATT&CK)...",
                "📊 Found 15,247 relevant threat samples",
                "🧹 Cleaning and normalizing dataset...",
                "⚖️ Balancing classes: 7,500 malicious / 7,747 benign",
                "🔧 Extracting features: network patterns, file signatures, behavioral indicators",
                "✅ Data preparation complete: 15,247 samples ready for training"
            ]
        },
        {
            "stage": "ML Engineer: Model Training (PyTorch)",
            "logs": [
                "🤖 Initializing ML Engineer Agent...",
                "🧠 Analyzing threat characteristics for optimal model selection...",
                "⚡ Selected architecture: Random Forest Classifier (high-speed inference)",
                "🔥 Initializing PyTorch training pipeline...",
                "📈 Training started with 80/20 train-test split",
                "🔄 Epoch 1/10 - Loss: 0.4521 - Accuracy: 78.3%",
                "🔄 Epoch 2/10 - Loss: 0.2847 - Accuracy: 86.7%",
                "🔄 Epoch 3/10 - Loss: 0.1923 - Accuracy: 91.2%",
                "🔄 Epoch 4/10 - Loss: 0.1456 - Accuracy: 94.1%",
                "🔄 Epoch 5/10 - Loss: 0.1124 - Accuracy: 95.8%",
                "🔄 Epoch 6/10 - Loss: 0.0891 - Accuracy: 96.9%",
                "🔄 Epoch 7/10 - Loss: 0.0723 - Accuracy: 97.6%",
                "🔄 Epoch 8/10 - Loss: 0.0612 - Accuracy: 98.1%",
                "🔄 Epoch 9/10 - Loss: 0.0534 - Accuracy: 98.3%",
                "🔄 Epoch 10/10 - Loss: 0.0478 - Accuracy: 98.4%",
                "✅ Training complete - Final accuracy: 98.4%"
            ]
        },
        {
            "stage": "ML Engineer: Evaluation & Validation",
            "logs": [
                "📊 Running comprehensive model evaluation...",
                "🎯 Computing performance metrics on test set (3,049 samples)...",
                "✓ Accuracy: 98.4%",
                "✓ Precision: 0.982",
                "✓ Recall: 0.979",
                "✓ F1-Score: 0.97",
                "🔍 Analyzing confusion matrix...",
                "✓ True Positives: 1,468 | False Positives: 27",
                "✓ True Negatives: 1,532 | False Negatives: 22",
                "🚀 Model meets deployment criteria (>95% accuracy threshold)",
                "💾 Serializing model to disk: threat_model_v1.pth (2.3 MB)",
                "✅ Validation complete - Model ready for deployment"
            ]
        },
        {
            "stage": "MLOps: Deployment & Integration",
            "logs": [
                "🚀 Initializing MLOps Deployment Agent...",
                "📦 Packaging model for production environment...",
                "🔄 Converting PyTorch model to ONNX format for optimization...",
                "⚡ Model optimized: 2.3 MB → 1.8 MB (22% reduction)",
                "🐳 Building Docker container with inference runtime...",
                "☁️ Deploying to production endpoint: https://api.threatforge.io/v1/detect",
                "🔐 Configuring API authentication and rate limiting...",
                "📡 Registering model with monitoring service...",
                "✓ Health check passed: Model responding to test queries",
                "✓ Latency benchmark: 12ms average inference time",
                "✓ Throughput: 850 requests/second",
                "🎉 Deployment successful - Model is now live!",
                "✅ Defense system operational and ready to protect"
            ]
        }
    ]
    
    for stage_idx, stage_data in enumerate(stages):
        await websocket.send_text(json.dumps({
            "type": "STATUS",
            "stage": stage_data["stage"],
            "status": "in_progress",
            "message": "Processing...",
            "timestamp": get_timestamp()
        }))
        
        for log in stage_data["logs"]:
            await asyncio.sleep(random.uniform(0.5, 1.5))
            await websocket.send_text(json.dumps({
                "type": "LOG",
                "message": log
            }))
        
        await websocket.send_text(json.dumps({
            "type": "STATUS",
            "stage": stage_data["stage"],
            "status": "complete",
            "message": "✅ Complete",
            "timestamp": get_timestamp()
        }))
        
        await asyncio.sleep(0.5)
    
    await websocket.send_text(json.dumps({
        "type": "COMPLETE",
        "metrics": {
            "accuracy": "98.4%",
            "f1_score": "0.97",
            "model_size": "1.8 MB",
            "endpoint": "https://api.threatforge.io/v1/detect",
            "deployment_time": "3m 42s"
        }
    }))

@app.websocket("/ws/status")
async def websocket_endpoint(websocket: WebSocket):
    await websocket.accept()
    try:
        data = await websocket.receive_text()
        request = json.loads(data)
        prompt = request.get("prompt", "Unknown threat")
        
        await simulate_pipeline(websocket, prompt)
        
    except WebSocketDisconnect:
        print("Client disconnected")
    except Exception as e:
        print(f"Error: {e}")
        await websocket.close()

@app.get("/")
async def root():
    return {
        "service": "ThreatForge Backend",
        "status": "operational",
        "version": "1.0.0",
        "endpoints": {
            "websocket": "/ws/status"
        }
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
