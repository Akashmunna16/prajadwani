# Prajadwani - Complaint Management Platform

A comprehensive, AI-powered complaint management system enabling citizens to file and track complaints while providing officers and government agencies with tools for efficient complaint processing and analytics.

## 🚀 LIVE - Fully Functional!

| Service | URL | Status |
|---------|-----|--------|
| **Frontend** | http://localhost:3001 | ✅ Running |
| **Backend API** | http://localhost:8000 | ✅ Running |
| **API Docs** | http://localhost:8000/docs | ✅ Available |
| **AI Engine** | http://localhost:8001 | 🔧 Deploying |

## 🎯 Project Overview

Prajadwani is a multi-service application consisting of:

- **Backend API**: FastAPI-based REST API for complaint management
- **Frontend**: Next.js web application with role-based UI
- **AI Engine**: Python-based AI service for complaint analysis and processing
- **Database**: SQLite (development) / PostgreSQL (production)
- **Reverse Proxy**: Nginx for request routing and load balancing

## 🏗️ Architecture

### Backend (`backend/`)
- FastAPI application with SQLAlchemy ORM
- RESTful APIs for complaints, officers, reports, and authentication
- Multiple agents for complaint processing
- Services for OCR, notifications, and storage
- SQLite database (development ready)
- PostgreSQL support (production)

### Frontend (`frontend/`)
- Next.js 14 with TypeScript
- Tailwind CSS for styling
- Role-based components (Citizen, Officer, Government)
- Real-time complaint tracking
- Analytics and reporting dashboards

### AI Engine (`ai-engine/`)
- Autonomous complaint analysis agents
- Priority classification
- Workflow recommendations
- Pattern learning and fraud detection
- Trend prediction

### Deployment
- Docker containerization for all services
- Docker Compose for orchestration
- Nginx reverse proxy
- Production-ready configuration

## 🚀 Quick Start

### Prerequisites
- **Python 3.11+** (for backend and AI engine)
- **Node.js 18+** (for frontend)
- **Docker & Docker Compose** (optional, for containerized deployment)

### Validate Project Installation
```bash
# Run validation script to check project structure
bash validate.sh
```

Expected output: **✓ All validations passed!**

### Development Setup (Local)

#### 1. Clone and setup environment
```bash
git clone <repository-url>
cd prajadwani
cp .env.example .env
```

#### 2. Backend Setup
```bash
cd backend

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Run the backend server
uvicorn app.main:app --reload --port 8000
```
The backend will be available at `http://localhost:8000`
API documentation: `http://localhost:8000/docs`

#### 3. Frontend Setup (in a new terminal)
```bash
cd frontend

# Install dependencies
npm install

# Run development server
npm run dev
```
The frontend will be available at `http://localhost:3000`

#### 4. AI Engine Setup (in a new terminal)
```bash
cd ai-engine

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Run the AI engine server
uvicorn ai_engine.main:app --reload --port 8001
```
The AI engine will be available at `http://localhost:8001`

### Docker Compose Setup (Recommended for Production)

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

**Access points:**
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- API Documentation: http://localhost:8000/docs
- AI Engine: http://localhost:8001

## 📁 Project Structure

```
prajadwani/
├── backend/                 # FastAPI backend
│   ├── app/
│   │   ├── api/            # API endpoints
│   │   ├── models/         # Database models
│   │   ├── agents/         # AI agents
│   │   ├── services/       # Business logic
│   │   └── utils/          # Helper functions
│   ├── alembic/            # Database migrations
│   └── requirements.txt
│
├── frontend/               # Next.js frontend
│   ├── app/
│   │   ├── components/     # React components
│   │   ├── lib/            # Utilities and API client
│   │   └── types/          # TypeScript types
│   └── package.json
│
├── ai-engine/              # Python AI service
│   ├── agents/             # AI agents
│   ├── models/             # ML models
│   ├── utils/              # Text processing
│   └── requirements.txt
│
├── deployment/             # Deployment configurations
│   ├── nginx/              # Nginx configuration
│   └── scripts/            # Deployment scripts
│
├── docker-compose.yml      # Docker Compose (development)
├── .env.example           # Environment variables template
└── README.md              # This file
```

## 🔄 API Endpoints

### Authentication
- `POST /api/auth/login` - User login
- `POST /api/auth/logout` - User logout
- `GET /api/auth/me` - Get current user

### Complaints
- `POST /api/complaints/` - Create complaint
- `GET /api/complaints/` - List complaints
- `GET /api/complaints/{id}` - Get complaint details
- `PUT /api/complaints/{id}` - Update complaint
- `DELETE /api/complaints/{id}` - Delete complaint

### Officers
- `POST /api/officers/` - Create officer
- `GET /api/officers/` - List officers
- `GET /api/officers/{id}` - Get officer details
- `PUT /api/officers/{id}` - Update officer

### Reports
- `POST /api/reports/` - Create report
- `GET /api/reports/` - List reports
- `GET /api/reports/{id}` - Get report details

### AI Engine
- `POST /analyze/priority` - Analyze complaint priority
- `POST /workflow/recommend` - Get workflow recommendations

## 🐳 Docker Commands

```bash
# Start all services
docker-compose up -d

# Stop all services
docker-compose down

# View logs
docker-compose logs -f [service_name]

# Rebuild images
docker-compose build

# Access backend shell
docker-compose exec backend /bin/bash

# Run database migrations
docker-compose exec backend alembic upgrade head
```

## 🔧 Configuration

### Environment Variables
See `.env.example` for all available configuration options.

Key variables:
- `DATABASE_URL` - Database connection string
- `JWT_SECRET_KEY` - JWT signing key
- `AI_ENGINE_URL` - AI Engine service URL
- `FRONTEND_URL` - Frontend application URL

## 📊 Features

### For Citizens
- File complaints with detailed information
- Attach images and documents
- Real-time tracking of complaint status
- Receive notifications on updates
- Rate and review complaint handling

### For Officers
- Dashboard with complaint overview
- Complaint queue management
- Assign and prioritize complaints
- Add notes and updates
- Generate reports

### For Government
- Analytics and insights
- Heat maps showing complaint concentrations
- Performance metrics
- Trend analysis
- Export reports

## 🔐 Security

- JWT-based authentication
- Role-based access control
- Input validation and sanitization
- CORS configuration
- Rate limiting
- SQL injection prevention (SQLAlchemy)

## 🧪 Testing

```bash
# Backend tests (create tests in backend/tests/)
docker-compose exec backend pytest

# Frontend tests (create tests in frontend/__tests__/)
npm test
```

## 📈 Deployment

### Production Deployment
```bash
# Build images
docker-compose -f deployment/docker-compose.prod.yml build

# Start services
docker-compose -f deployment/docker-compose.prod.yml up -d

# Stop services
docker-compose -f deployment/docker-compose.prod.yml down
```

### Environment Setup
1. Copy `.env.example` to `.env` and update with production values
2. Update database URL: `postgresql://user:password@hostname:5432/prajadwani`
3. Generate secure JWT secret key
4. Configure SSL certificates in `deployment/nginx/ssl/`
5. Run deploy script: `bash deployment/scripts/deploy.sh`

## 🤝 Contributing

1. Create a feature branch (`git checkout -b feature/amazing-feature`)
2. Commit changes (`git commit -m 'Add amazing feature'`)
3. Push to branch (`git push origin feature/amazing-feature`)
4. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see LICENSE file for details.

## 📞 Support

For issues, questions, or suggestions:
- Open an issue in the repository
- Email: support@prajadwani.com
- Documentation: See individual service READMEs in `backend/`, `frontend/`, and `ai-engine/` directories

## 🙏 Acknowledgments

- FastAPI for the backend framework
- Next.js for the frontend framework
- PostgreSQL for the database
- Docker for containerization

---

**Prajadwani** - Making complaint management simple and effective.
