# 🏗️ ThreatForge Architecture

## System Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    ThreatForge System                        │
│                                                              │
│  ┌──────────────────┐         ┌──────────────────┐         │
│  │   React Frontend │◄───────►│  FastAPI Backend │         │
│  │   (Port 3000)    │ WebSocket│   (Port 8000)   │         │
│  │                  │         │                  │         │
│  │  • Input Screen  │         │  • /ws/status    │         │
│  │  • Live Dashboard│         │  • Agent Sim     │         │
│  │  • Final Report  │         │  • Real-time     │         │
│  └──────────────────┘         └──────────────────┘         │
└─────────────────────────────────────────────────────────────┘
```

## Data Flow

```
User Input (Threat Description)
        │
        ▼
┌───────────────────┐
│  React Frontend   │
│  - Validates input│
│  - Opens WebSocket│
└────────┬──────────┘
         │ WebSocket Connection
         │ ws://localhost:8000/ws/status
         ▼
┌───────────────────┐
│  FastAPI Backend  │
│  - Accepts WS     │
│  - Starts pipeline│
└────────┬──────────┘
         │
         ▼
┌─────────────────────────────────────┐
│     4-Stage Agent Pipeline          │
│                                     │
│  1. TI Agent: Data Discovery        │
│     ├─ Search threat databases      │
│     ├─ Clean & normalize data       │
│     └─ Extract features             │
│                                     │
│  2. ML Engineer: Training           │
│     ├─ Select algorithm             │
│     ├─ Train model (10 epochs)      │
│     └─ Monitor progress             │
│                                     │
│  3. ML Engineer: Evaluation         │
│     ├─ Compute metrics              │
│     ├─ Validate performance         │
│     └─ Serialize model              │
│                                     │
│  4. MLOps: Deployment               │
│     ├─ Package model                │
│     ├─ Deploy to endpoint           │
│     └─ Configure monitoring         │
└──────────┬──────────────────────────┘
           │
           │ Real-time Updates
           ▼
    ┌──────────────┐
    │   Frontend   │
    │   Updates:   │
    │              │
    │  • Timeline  │
    │  • Logs      │
    │  • Metrics   │
    └──────────────┘
```

## WebSocket Message Types

### 1. STATUS Messages
```json
{
  "type": "STATUS",
  "stage": "TI Agent: Data Discovery & Prep",
  "status": "in_progress" | "complete",
  "message": "Processing...",
  "timestamp": "14:23:45"
}
```

### 2. LOG Messages
```json
{
  "type": "LOG",
  "message": "🔍 Searching public threat databases..."
}
```

### 3. COMPLETE Message
```json
{
  "type": "COMPLETE",
  "metrics": {
    "accuracy": "98.4%",
    "f1_score": "0.97",
    "model_size": "1.8 MB",
    "endpoint": "https://api.threatforge.io/v1/detect",
    "deployment_time": "3m 42s"
  }
}
```

## Component Breakdown

### Frontend (React + Tailwind)

```
src/
├── main.jsx          # React entry point
├── App.jsx           # Main component with 3 views
│   ├── Request View  # Input screen
│   ├── Status View   # Live dashboard
│   └── Report View   # Final metrics
└── index.css         # Tailwind imports
```

**Key Features:**
- State management with React hooks
- WebSocket connection handling
- Real-time UI updates
- Auto-scrolling logs
- Responsive design

### Backend (FastAPI + Python)

```
threatforge_server.py
├── FastAPI app setup
├── CORS middleware
├── WebSocket endpoint (/ws/status)
├── simulate_pipeline() function
│   ├── 4 stages with realistic logs
│   ├── Random delays (0.5-1.5s)
│   └── Progress tracking
└── Root endpoint (/)
```

**Key Features:**
- Async/await for non-blocking operations
- WebSocket for real-time communication
- Simulated agent behavior
- Realistic timing and logs

## Technology Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| Frontend Framework | React 18 | UI components & state |
| Styling | Tailwind CSS | Modern, responsive design |
| Build Tool | Vite | Fast dev server & builds |
| Backend Framework | FastAPI | High-performance API |
| Real-time Comm | WebSockets | Bidirectional updates |
| Async Runtime | asyncio | Non-blocking operations |

## File Structure

```
threatforge/
├── Frontend Files
│   ├── index.html              # HTML entry
│   ├── package.json            # Node dependencies
│   ├── vite.config.js          # Vite configuration
│   ├── tailwind.config.js      # Tailwind setup
│   ├── postcss.config.js       # PostCSS setup
│   └── src/
│       ├── main.jsx            # React entry
│       ├── App.jsx             # Main component
│       └── index.css           # Global styles
│
├── Backend Files
│   ├── threatforge_server.py   # FastAPI server
│   └── requirements.txt        # Python dependencies
│
├── Documentation
│   ├── README.md               # Main documentation
│   ├── SETUP.md                # Setup guide
│   ├── QUICKSTART.md           # Quick reference
│   ├── ARCHITECTURE.md         # This file
│   └── docs/PROJECT.md         # Original spec
│
├── Utilities
│   ├── start.sh                # Auto-start script
│   ├── test_backend.py         # Backend test
│   └── .gitignore              # Git ignore rules
│
└── Environment
    └── myvenv/                 # Python virtual env
```

## Performance Characteristics

- **Pipeline Duration**: ~3-4 minutes (simulated)
- **WebSocket Latency**: <50ms
- **Frontend Load Time**: <2 seconds
- **Backend Startup**: <1 second
- **Memory Usage**: ~200MB total
- **CPU Usage**: Minimal (simulation only)

## Security Considerations

- CORS enabled for development (restrict in production)
- WebSocket connections are unencrypted (use WSS in production)
- No authentication (add JWT/OAuth in production)
- Input validation on frontend only (add backend validation)

## Scalability Notes

**Current Implementation:**
- Single WebSocket connection per session
- In-memory state (no persistence)
- Synchronous pipeline execution

**Production Enhancements:**
- Add Redis for state management
- Use Celery for background tasks
- Implement connection pooling
- Add load balancing
- Use WSS with authentication
- Add database for audit logs

## Development Workflow

1. **Start Backend**: `python threatforge_server.py`
2. **Start Frontend**: `npm run dev`
3. **Make Changes**: Hot reload on both sides
4. **Test**: Use browser + backend test script
5. **Build**: `npm run build` for production

## Deployment Options

### Option 1: Docker (Recommended)
```dockerfile
# Backend: Python + FastAPI
# Frontend: Nginx serving static build
```

### Option 2: Cloud Platforms
- **Backend**: AWS Lambda, Google Cloud Run
- **Frontend**: Vercel, Netlify, AWS S3 + CloudFront

### Option 3: Traditional Server
- **Backend**: Gunicorn + Nginx
- **Frontend**: Nginx serving static files

---

**This architecture provides a solid foundation for a hackathon demo while being extensible for production use.**
