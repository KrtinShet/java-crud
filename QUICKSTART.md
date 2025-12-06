# Quick Start Guide - Windows

## Prerequisites Checklist

Before starting, ensure you have:
- [ ] Java JDK 17+ installed (`java -version`)
- [ ] Maven installed (`mvn -version`)
- [ ] Node.js 18+ installed (`node -v`)
- [ ] Docker Desktop running

---

## Option 1: Automated Start (Recommended for Windows)

Simply double-click `start-all.bat` and it will:
1. Start MySQL in Docker
2. Start the backend server
3. Start the frontend server

---

## Option 2: Manual Start

### Step 1: Start MySQL Database

```bash
docker-compose up -d
```

Wait 10 seconds for MySQL to initialize.

### Step 2: Start Backend

Open a new Command Prompt:
```bash
cd backend
mvn spring-boot:run
```

Wait for message: "Started CrudApplication"

### Step 3: Start Frontend

Open another Command Prompt:
```bash
cd frontend
npm run dev
```

### Step 4: Open Application

Browser: http://localhost:5173

---

## Verify Everything is Running

- **MySQL**: `docker ps` (should show crud-mysql container)
- **Backend**: http://localhost:8080/api/items (should return [])
- **Frontend**: http://localhost:5173 (should show the app UI)

---

## Stop Everything

Double-click `stop-all.bat` or run:
```bash
docker-compose down
```

Then press `Ctrl+C` in backend and frontend terminals.

---

## Common Issues

**MySQL not starting:**
- Make sure Docker Desktop is running
- Run: `docker-compose down -v` then `docker-compose up -d`

**Backend error: Port 8080 in use:**
```bash
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

**Frontend error: npm not found:**
- Restart terminal after installing Node.js

---

## Test the CRUD Operations

1. **Create**: Fill the form and click "Create Item"
2. **Read**: View items in the table
3. **Update**: Click "Edit" button on any item
4. **Delete**: Click "Delete" button on any item

---

## Project Structure

```
java-crud-app/
├── backend/          # Spring Boot API (Port 8080)
├── frontend/         # React App (Port 5173)
├── docker-compose.yml # MySQL Database (Port 3306)
└── README.md         # Full documentation
```

---

## Next Steps

See README.md for:
- Detailed setup instructions
- API endpoint documentation
- Customization guide for Library/Hospital systems
- Troubleshooting tips
