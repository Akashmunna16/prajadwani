#!/bin/bash

# Prajadwani Project Validation Script
# This script validates the project structure and verifies all components are properly configured

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Counters
CHECKS_PASSED=0
CHECKS_FAILED=0

# Helper functions
print_header() {
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}========================================${NC}"
}

check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} $1"
        ((CHECKS_PASSED++))
    else
        echo -e "${RED}✗${NC} $1 (MISSING)"
        ((CHECKS_FAILED++))
    fi
}

check_directory() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✓${NC} $1"
        ((CHECKS_PASSED++))
    else
        echo -e "${RED}✗${NC} $1 (MISSING)"
        ((CHECKS_FAILED++))
    fi
}

check_command() {
    if command -v "$1" &> /dev/null; then
        echo -e "${GREEN}✓${NC} $1 available"
        ((CHECKS_PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} $1 not found (optional)"
    fi
}

# Start validation
print_header "PRAJADWANI PROJECT VALIDATION"

# Check system requirements
echo -e "\n${BLUE}System Requirements:${NC}"
check_command "python3"
check_command "python"
check_command "node"
check_command "npm"
check_command "docker"
check_command "docker-compose"

# Check project structure
echo -e "\n${BLUE}Project Structure:${NC}"
check_directory "backend"
check_directory "frontend"
check_directory "ai-engine"
check_directory "deployment"
check_directory ".github"

# Check backend files
echo -e "\n${BLUE}Backend Files:${NC}"
check_file "backend/app/main.py"
check_file "backend/app/config.py"
check_file "backend/app/__init__.py"
check_file "backend/app/api/__init__.py"
check_file "backend/app/models/__init__.py"
check_file "backend/app/agents/__init__.py"
check_file "backend/app/services/__init__.py"
check_file "backend/app/utils/__init__.py"
check_file "backend/requirements.txt"
check_file "backend/Dockerfile"
check_file "backend/README.md"

# Check frontend files
echo -e "\n${BLUE}Frontend Files:${NC}"
check_file "frontend/app/layout.tsx"
check_file "frontend/app/page.tsx"
check_file "frontend/package.json"
check_file "frontend/tsconfig.json"
check_file "frontend/tailwind.config.js"
check_file "frontend/next.config.js"
check_file "frontend/Dockerfile"
check_file "frontend/README.md"

# Check AI engine files
echo -e "\n${BLUE}AI Engine Files:${NC}"
check_file "ai-engine/main.py"
check_file "ai-engine/__init__.py"
check_file "ai-engine/agents/__init__.py"
check_file "ai-engine/models/__init__.py"
check_file "ai-engine/utils/__init__.py"
check_file "ai-engine/requirements.txt"
check_file "ai-engine/Dockerfile"
check_file "ai-engine/README.md"

# Check configuration files
echo -e "\n${BLUE}Configuration Files:${NC}"
check_file "docker-compose.yml"
check_file ".env.example"
check_file ".gitignore"
check_file "README.md"
check_file "SETUP.md"
check_file ".github/copilot-instructions.md"
check_file "deployment/nginx/nginx.conf"
check_file "deployment/scripts/deploy.sh"
check_file "deployment/docker-compose.prod.yml"

# Check Python files for syntax errors
echo -e "\n${BLUE}Python Syntax Validation:${NC}"
if command -v python3 &> /dev/null; then
    if python3 -m py_compile backend/app/main.py 2>/dev/null; then
        echo -e "${GREEN}✓${NC} Backend main.py - valid syntax"
        ((CHECKS_PASSED++))
    else
        echo -e "${RED}✗${NC} Backend main.py - syntax error"
        ((CHECKS_FAILED++))
    fi
    
    if python3 -m py_compile ai-engine/main.py 2>/dev/null; then
        echo -e "${GREEN}✓${NC} AI Engine main.py - valid syntax"
        ((CHECKS_PASSED++))
    else
        echo -e "${RED}✗${NC} AI Engine main.py - syntax error"
        ((CHECKS_FAILED++))
    fi
fi

# Print summary
echo -e "\n${BLUE}========================================${NC}"
echo -e "${BLUE}VALIDATION SUMMARY${NC}"
echo -e "${BLUE}========================================${NC}"
echo -e "Checks passed: ${GREEN}$CHECKS_PASSED${NC}"
echo -e "Checks failed: ${RED}$CHECKS_FAILED${NC}"

if [ $CHECKS_FAILED -eq 0 ]; then
    echo -e "\n${GREEN}✓ All validations passed!${NC}"
    echo -e "\nNext steps:"
    echo -e "1. Copy environment file: ${YELLOW}cp .env.example .env${NC}"
    echo -e "2. Follow setup guide: ${YELLOW}cat SETUP.md${NC}"
    echo -e "3. Start backend: ${YELLOW}cd backend && python3 -m venv venv && source venv/bin/activate && pip install -r requirements.txt && uvicorn app.main:app --reload${NC}"
    echo -e "4. Start frontend: ${YELLOW}cd frontend && npm install && npm run dev${NC}"
    echo -e "5. Start AI engine: ${YELLOW}cd ai-engine && python3 -m venv venv && source venv/bin/activate && pip install -r requirements.txt && uvicorn ai_engine.main:app --reload --port 8001${NC}"
    exit 0
else
    echo -e "\n${RED}✗ Some validations failed. Please check the issues above.${NC}"
    exit 1
fi
