# 🛡️ ThreatForge: Autonomous ML Defense Agent

## 🚀 1. Project Overview & Pitch

### 🎯 The Core Problem

Security Operations Centers (SOCs) face a deluge of alerts and a constant stream of new malware. The process of **identifying a new threat**, **finding relevant data**, **training a machine learning detection model**, and **deploying it** to a live system is manual, slow, and reactive, often taking days or weeks. This leaves a critical **"vulnerability window."**

### ✨ Our Solution: ThreatForge

**ThreatForge** is an autonomous, multi-agent system accessible via a simple mobile application. It allows a security analyst to instantly deploy a new defense mechanism by simply describing the threat in natural language.

The system automatically orchestrates the entire MLOps pipeline, shrinking the time-to-deployment of a new threat model from weeks to **minutes**.

### 🌟 Key Innovation

The project's innovation lies in the **complete automation of the agentic MLOps loop** using LLM-driven agents: from dynamic data acquisition to model deployment via a user-friendly, zero-code **Flutter C2 (Command & Control) Dashboard**.

---

## 💻 2. Technical Stack (The Toolbox)

| Component | Technology | Rationale for Hackathon |
| :--- | :--- | :--- |
| **Frontend (Mobile App)** | **Flutter** (Dart) | **Cross-platform (iOS/Android) for a single codebase** and **Hot Reload** for rapid UI iteration. Essential for a tight timeline. |
| **Backend/API (Server)** | **FastAPI** (Python) | High-performance, asynchronous Python framework. Perfect for handling multiple non-blocking requests (like real-time status updates and long-running ML training jobs). |
| **Agent Orchestration** | **Python** (CrewAI/LangChain) | Python's rich ML ecosystem is non-negotiable. Agent frameworks like CrewAI or LangChain simplify defining roles, tools, and the collaboration workflow between agents. |
| **Machine Learning** | **PyTorch / Scikit-learn** | PyTorch is industry-standard for advanced models (CNNs, RNNs). Scikit-learn for simpler, faster classifiers (e.g., Random Forest on network traffic features). |
| **Data Communication** | **WebSockets** | Essential for real-time progress updates (e.g., "Agent 2 is training model... Epoch 5/10") from the long-running back-end job to the Flutter app. |

---

## ⚙️ 3. Multi-Agent System Architecture & Workflow

The system is powered by four specialized AI agents working collaboratively.

### 🌐 The Workflow Diagram



### 🤖 The Agent Roles

| Agent Name | Role & Responsibility | Output / Artifact |
| :--- | :--- | :--- |
| **1. Orchestrator Agent** | Receives the user's natural language request (e.g., "Build a defense for the new banking Trojan"). Breaks it down into sub-tasks and delegates to the other three agents sequentially. | Structured **Task Plan** (JSON). |
| **2. Threat Intelligence (TI) Agent** | **Finds and Prepares Data.** Uses search tools (simulated API calls to Kaggle, public security feeds, or local data lakes) to locate labeled datasets related to the threat. Cleans, balances, and generates features from the raw data. | Cleaned, structured **CSV/Parquet dataset**. |
| **3. ML Engineer Agent** | **Trains & Evaluates Model.** Selects the optimal algorithm (e.g., classifier for malware, RNN for network anomaly). Trains the model, tunes hyperparameters, and computes performance metrics. | Serialized **Model file** (e.g., `.pkl`, `.pth`) and **Performance Report**. |
| **4. MLOps Deployment Agent** | **Packages & Deploys Model.** Converts the trained model into a portable format (e.g., ONNX, TensorFlow Lite). Simulates deployment to a target security service (e.g., a firewall, an email scanner, or an endpoint detection tool). | **Deployment Confirmation** & **Deployment API Endpoint**. |

---

## 📱 4. Flutter UI/UX for the Demo

The Flutter app acts as the **single pane of glass** for the security analyst.

### A. **The Request Screen** (Input)

* **Primary Feature:** A minimal, dark-themed input field with a prompt: "What threat do you need a defense for?"
* **Example Input:** `Build a fast detection model for the latest zero-day phishing attack targeting login pages.`

### B. **The Real-Time Status Dashboard** (Visualization)

This screen is the heart of the demo, visually representing the back-end complexity.

* **Progress Tracker:** A clear, vertical **Timeline Widget** showing the four main stages (Data Acquisition, Model Training, Evaluation, Deployment). Each step updates in real-time via WebSockets:
    * `[✅] 23:51: Data Acquisition Complete (15,000 samples found)`
    * `[🔄] 23:53: Model Training In Progress (Epoch 7/10)`
* **Live Log Feed:** A scrollable console-like window showing the verbose output of the agents for maximum visual impact (e.g., "Selecting Random Forest for high-speed inference," "F1-Score on test set: 0.94").

### C. **The Final Report Screen** (Output)

* **Key Metrics Card:** Large, bold display of the final model's metrics: **Accuracy**, **F1-Score**, and **Model Size**.
* **Deployment Status:** A prominent button that says **"Deployed Successfully!"** and a card showing the mock API endpoint where the new model is running for inference.

---

## 🏆 5. Hackathon Submission Focus

### **The Story (What the judges see):**

We demonstrated how **AI can fight AI**. By automating the MLOps pipeline, we have created a **Zero-Code Defense System** that provides security teams with an unprecedented speed advantage against rapidly evolving threats.

### **Key Deliverables to Highlight:**

1.  **Working Flutter C2 Mobile App:** A tangible, cross-platform product.
2.  **Autonomous Agent Logic:** The sophisticated back-end orchestration (the agents themselves).
3.  **Real-time Communication:** The use of **WebSockets** to connect the slow training job to the fast, responsive UI.