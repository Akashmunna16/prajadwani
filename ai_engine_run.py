"""FastAPI main application for AI Engine - Runner script"""

import sys
sys.path.insert(0, '/Users/raju/prajadwani')

import uvicorn

if __name__ == "__main__":
    uvicorn.run(
        "ai_engine.main:app",
        host="0.0.0.0",
        port=8001,
        reload=False
    )
