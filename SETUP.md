# Prajadwani - Development Setup Guide

Complete step-by-step instructions for setting up and running the Prajadwani complaint management platform.

## System Requirements

- **macOS/Linux/Windows** (tested on macOS 12+)
- **Python 3.11+** (or Python 3.13+)
- **Node.js 18+** (latest LTS recommended)
- **npm 9+** (comes with Node.js)
- **Git**
- **4GB+ RAM** (recommended)
- **10GB+ disk space** (for dependencies)

### Optional
- **Docker 20.10+** (for containerized deployment)
- **Docker Compose 2.0+** (for multi-service orchestration)
- **PostgreSQL 13+** (for production database)

## Step-by-Step Setup

### 1. Clone Repository and Setup

```bash
# Clone the repository
git clone <repository-url>
cd prajadwani

# Copy environment template
cp .env.example .env

# Verify directory structure
ls -la  # Should show: backend, frontend, ai-engine, deployment, docker-compose.yml, README.md
```

### 2. Backend Setup

The backend is a FastAPI REST API server.

```bash
# Navigate to backend
cd backend

# Create Python virtual environment
python3 -m venv venv

# Activate virtual environment
source venv/bin/activate
# On Windows: venv\Scripts\activate

# Upgrade pip (recommended)
pip install --upgrade pip

# Install dependencies
pip install -r requirements.txt

# Verify installation
python -c "import fastapi; print('FastAPI version:', fastapi.__version__)"

# Run the backend server
uvicorn app.main:app --reload --port 8000
```

**Backend is running when you see:**
```
Application startup complete
Uvicorn running on http://0.0.0.0:8000
```

**API Documentation:** Visit http://localhost:8000/docs

**Health Check:** `curl http://localhost:8000/health`

#### Backend Features:
- REST API endpoints for complaint management
- SQLite database (development) or PostgreSQL (production)
- JWT authentication
- Database ORM with SQLAlchemy
- Auto-generated OpenAPI documentation

### 3. Frontend Setup

The frontend is a Next.js web application.

```bash
# Go back to project root
cd ..
cd frontend

# Install Node.js dependencies
npm install

# Verify installation
npm list react next

# Run development server
npm run dev
```

**Frontend is running when you see:**
```
 ▲ Next.js 14.0.0
 - Local:        http://localhost:3000
 - Environments: .env.local
```

**Application:** Visit http://localhost:3000

#### Frontend Features:
- Next.js 14 with TypeScript
- Tailwind CSS styling
- Role-based UI components
- Real-time complaint tracking
- Analytics dashboards

### 4. AI Engine Setup

The AI engine is a Python FastAPI service for complaint analysis.

```bash
# Go back to project root
cd ..
cd ai-engine

# Create Python virtual environment
python3 -m venv venv

# Activate virtual environment
source venv/bin/activate
# On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Run the AI engine server
uvicorn ai_engine.main:app --reload --port 8001
```

**AI Engine is running when you see:**
```
Application startup complete
Uvicorn running on http://0.0.0.0:8001
```

#### AI Engine Features:
- Priority analysis for complaints
- Workflow recommendations
- Fraud detection
- Pattern learning
- Text processing utilities

## Running All Services

Open 4 terminal windows and run:

1. **Terminal 1 - Backend:**
   ```bash
   cd backend && source venv/bin/activate && uvicorn app.main:app --reload --port 8000
   ```

2. **Terminal 2 - Frontend:**
   ```bash
   cd frontend && npm run dev
   ```

3. **Terminal 3 - AI Engine:**
   ```bash
   cd ai-engine && source venv/bin/activate && uvicorn ai_engine.main:app --reload --port 8001
   ```

4. **Terminal 4 - Monitoring (Optional):**
   ```bash
   watch -n 2 'echo "=== Services Status ===" && curl -s http://localhost:8000/health && curl -s http://localhost:3000/health && curl -s http://localhost:8001/health'
   ```

## Access Points

Once all services are running:

| Service | URL | Purpose |
|---------|-----|---------|
| **Frontend** | http://localhost:3000 | Web application UI |
| **Backend API** | http://localhost:8000 | REST API server |
| **API Docs** | http://localhost:8000/docs | Interactive API documentation |
| **API ReDoc** | http://localhost:8000/redoc | Alternative API documentation |
| **AI Engine** | http://localhost:8001 | AI service API |

## Testing the Setup

### Quick Health Check

```bash
# Check all services
curl -s http://localhost:8000/health | json_pp
curl -s http://localhost:8001/health | json_pp

# Check API documentation
curl -s http://localhost:8000/openapi.json | json_pp | head -20
```

### Test Endpoints

```bash
# Create a complaint (Backend)
curl -X POST http://localhost:8000/api/complaints/ \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Test Complaint",
    "description": "This is a test complaint",
    "location": "Test Street",
    "category": "water"
  }'

# Analyze priority (AI Engine)
curl -X POST http://localhost:8001/analyze/priority \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Emergency",
    "description": "Urgent water supply issue",
    "location": "Main Street",
    "category": "water"
  }'
```

## Database Setup

### SQLite (Development - Default)

SQLite is configured by default and requires no additional setup. The database file `test.db` will be created automatically in the backend directory.

### PostgreSQL (Production)

For production, set up PostgreSQL:

```bash
# Install PostgreSQL (macOS with Homebrew)
brew install postgresql@15

# Start PostgreSQL service
brew services start postgresql@15

# Create database and user
createdb prajadwani
createuser prajadwani_user -P  # Enter password when prompted

# Update .env file
DATABASE_URL=postgresql://prajadwani_user:password@localhost:5432/prajadwani

# Run migrations
cd backend && alembic upgrade head
```

## Environment Variables

Edit `.env` file with your configuration:

```env
# Database
DATABASE_URL=sqlite:///./test.db

# JWT
JWT_SECRET_KEY=your-secret-key-change-in-production
JWT_ALGORITHM=HS256
JWT_EXPIRATION_HOURS=24

# Services
AI_ENGINE_URL=http://localhost:8001
FRONTEND_URL=http://localhost:3000
NEXT_PUBLIC_API_URL=http://localhost:8000

# External Services (optional)
OCR_API_KEY=your_api_key
STORAGE_BUCKET=prajadwani-storage

# Environment
ENVIRONMENT=development
DEBUG=True
```

## Troubleshooting

### Port Already in Use

If port 8000, 3000, or 8001 is already in use:

```bash
# macOS/Linux - Find process using port
lsof -i :8000
# Kill process
kill -9 <PID>

# Windows
netstat -ano | findstr :8000
taskkill /PID <PID> /F
```

### Python Virtual Environment Issues

```bash
# Deactivate current environment
deactivate

# Remove and recreate venv
rm -rf venv
python3 -m venv venv
source venv/bin/activate
```

### Frontend Build Errors

```bash
# Clear Next.js cache
rm -rf frontend/.next

# Reinstall dependencies
cd frontend
rm -rf node_modules package-lock.json
npm install
npm run dev
```

### Module Not Found Errors

```bash
# Backend
cd backend
source venv/bin/activate
pip install -r requirements.txt

# AI Engine
cd ../ai-engine
source venv/bin/activate
pip install -r requirements.txt

# Frontend
cd ../frontend
npm install
```

### Database Connection Errors

```bash
# Check database URL in .env
cat .env | grep DATABASE_URL

# For SQLite, verify file exists
ls -la backend/test.db

# For PostgreSQL, test connection
psql postgresql://user:password@localhost:5432/prajadwani
```

## Docker Setup (Alternative)

If you prefer containerized deployment:

```bash
# Build and run with Docker Compose
docker-compose up -d

# View logs
docker-compose logs -f

# Access services
# Frontend: http://localhost:3000
# Backend: http://localhost:8000
# AI Engine: http://localhost:8001

# Stop services
docker-compose down
```

## Next Steps

1. **Explore the API:** Visit http://localhost:8000/docs
2. **Try the UI:** Visit http://localhost:3000
3. **Read service READMEs:**
   - Backend: `backend/README.md`
   - Frontend: `frontend/README.md`
   - AI Engine: `ai-engine/README.md`
4. **Start developing:** Create your first feature branch
5. **Run tests:** Set up and run unit tests
6. **Deploy:** Follow deployment guide for production setup

## Performance Tips

- Use development mode (`--reload`) only during development
- For testing, consider using SQLite
- Monitor resource usage with `top` or `Activity Monitor`
- Clear browser cache if experiencing issues
- Rebuild Next.js if static files aren't updating

## Getting Help

- Check individual service README files
- Review API documentation at http://localhost:8000/docs
- Check terminal output for error messages
- Verify all services are running on correct ports
- Check .env file configuration

## Production Deployment

For production deployment, see:
- `deployment/docker-compose.prod.yml` - Production Docker setup
- `deployment/scripts/deploy.sh` - Automated deployment script
- `deployment/nginx/nginx.conf` - Nginx configuration
- Main `README.md` - Deployment section

---

**Happy coding! 🎉**
