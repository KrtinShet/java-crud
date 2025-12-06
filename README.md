# Simple CRUD Application

A full-stack CRUD application boilerplate built with **Java Spring Boot**, **MySQL**, and **React (Vite)**. This project serves as a simple starting point for building more complex applications like Library Management Systems or Hospital Management Systems.

## Tech Stack

### Backend
- Java 17
- Spring Boot 3.2.0
- Spring Data JPA
- MySQL 8.0
- Maven

### Frontend
- React 18
- Vite
- Axios
- CSS3

### Database
- MySQL 8.0 (Docker)

---

## Project Structure

```
java-crud-app/
├── backend/                        # Spring Boot application
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/com/example/crud/
│   │   │   │   ├── CrudApplication.java
│   │   │   │   ├── controller/
│   │   │   │   │   └── ItemController.java
│   │   │   │   ├── model/
│   │   │   │   │   └── Item.java
│   │   │   │   ├── repository/
│   │   │   │   │   └── ItemRepository.java
│   │   │   │   ├── service/
│   │   │   │   │   └── ItemService.java
│   │   │   │   └── config/
│   │   │   │       └── CorsConfig.java
│   │   │   └── resources/
│   │   │       └── application.properties
│   │   └── test/
│   └── pom.xml
├── frontend/                       # React Vite application
│   ├── src/
│   │   ├── components/
│   │   │   ├── ItemList.jsx
│   │   │   └── ItemForm.jsx
│   │   ├── services/
│   │   │   └── api.js
│   │   ├── App.jsx
│   │   ├── App.css
│   │   └── main.jsx
│   └── package.json
├── docker-compose.yml
└── README.md
```

---

## Prerequisites (Windows)

Before running this application, make sure you have the following installed:

1. **Java Development Kit (JDK) 17 or higher**
   - Download from [Oracle](https://www.oracle.com/java/technologies/downloads/) or [OpenJDK](https://adoptium.net/)
   - Verify: `java -version`

2. **Maven 3.6+**
   - Download from [Apache Maven](https://maven.apache.org/download.cgi)
   - Verify: `mvn -version`

3. **Node.js 18+ and npm**
   - Download from [nodejs.org](https://nodejs.org/)
   - Verify: `node -v` and `npm -v`

4. **Docker Desktop for Windows**
   - Download from [Docker](https://www.docker.com/products/docker-desktop/)
   - Verify: `docker -v` and `docker-compose -v`

5. **Git** (optional)
   - Download from [git-scm.com](https://git-scm.com/download/win)

---

## Setup Instructions

### 1. Start MySQL Database

First, start the MySQL database using Docker Compose:

```bash
docker-compose up -d
```

This will:
- Pull MySQL 8.0 image (if not already available)
- Create a database named `cruddb`
- Create user `cruduser` with password `crudpassword`
- Expose MySQL on port `3306`

Verify the database is running:
```bash
docker ps
```

### 2. Start Backend (Spring Boot)

Open a new terminal and navigate to the backend folder:

```bash
cd backend
```

Build and run the Spring Boot application:

```bash
mvn clean install
mvn spring-boot:run
```

The backend will start on **http://localhost:8080**

You should see:
```
Started CrudApplication in X.XXX seconds
```

### 3. Start Frontend (React)

Open another terminal and navigate to the frontend folder:

```bash
cd frontend
```

Install dependencies (first time only):
```bash
npm install
```

Start the development server:
```bash
npm run dev
```

The frontend will start on **http://localhost:5173**

### 4. Access the Application

Open your browser and go to:
```
http://localhost:5173
```

You should see the CRUD application interface!

---

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/items` | Get all items |
| GET | `/api/items/{id}` | Get item by ID |
| POST | `/api/items` | Create new item |
| PUT | `/api/items/{id}` | Update item |
| DELETE | `/api/items/{id}` | Delete item |

### Example Request/Response

**Create Item (POST /api/items)**
```json
{
  "name": "Laptop",
  "description": "Dell XPS 15",
  "quantity": 5
}
```

**Response**
```json
{
  "id": 1,
  "name": "Laptop",
  "description": "Dell XPS 15",
  "quantity": 5,
  "createdAt": "2025-12-06T10:00:00",
  "updatedAt": "2025-12-06T10:00:00"
}
```

---

## Database Schema

The application uses a simple `items` table:

```sql
CREATE TABLE items (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

---

## Stopping the Application

### Stop Frontend
Press `Ctrl + C` in the frontend terminal

### Stop Backend
Press `Ctrl + C` in the backend terminal

### Stop MySQL Database
```bash
docker-compose down
```

To stop and remove all data:
```bash
docker-compose down -v
```

---

## Troubleshooting (Windows)

### Backend Issues

**Problem: Port 8080 already in use**
```bash
# Find process using port 8080
netstat -ano | findstr :8080

# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F
```

**Problem: MySQL connection failed**
- Make sure Docker Desktop is running
- Check if MySQL container is running: `docker ps`
- Restart the container: `docker-compose restart`

### Frontend Issues

**Problem: Port 5173 already in use**
- Kill the process using port 5173 or change the port in `vite.config.js`

**Problem: API calls failing (CORS errors)**
- Make sure backend is running on port 8080
- Check browser console for specific errors

### Database Issues

**Problem: Docker command not found**
- Make sure Docker Desktop is running
- Restart your terminal after installing Docker

**Problem: Container fails to start**
```bash
# Check logs
docker-compose logs mysql

# Remove old containers and volumes
docker-compose down -v
docker-compose up -d
```

---

## Customization Guide

### For Library Management System

1. Rename `Item` to `Book` in:
   - `backend/src/main/java/com/example/crud/model/Book.java`
   - Update repository, service, controller accordingly

2. Add fields like:
   - `author`, `isbn`, `publisher`, `category`

3. Update frontend components to reflect book-specific fields

### For Hospital Management System

1. Rename `Item` to `Patient` in:
   - `backend/src/main/java/com/example/crud/model/Patient.java`
   - Update repository, service, controller accordingly

2. Add fields like:
   - `age`, `gender`, `contact`, `admissionDate`, `department`

3. Update frontend components to reflect patient-specific fields

---

## Testing with Postman/cURL

### Get all items
```bash
curl http://localhost:8080/api/items
```

### Create item
```bash
curl -X POST http://localhost:8080/api/items ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Test Item\",\"description\":\"Test Description\",\"quantity\":10}"
```

### Update item
```bash
curl -X PUT http://localhost:8080/api/items/1 ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Updated Item\",\"description\":\"Updated Description\",\"quantity\":20}"
```

### Delete item
```bash
curl -X DELETE http://localhost:8080/api/items/1
```

---

## Technologies Used

- **Spring Boot**: Backend framework
- **Spring Data JPA**: ORM for database operations
- **MySQL**: Relational database
- **React**: Frontend library
- **Vite**: Fast build tool for React
- **Axios**: HTTP client for API calls
- **Docker**: Containerization for MySQL

---

## License

This project is open source and available for educational purposes.

---

## Next Steps

1. Add authentication and authorization
2. Implement pagination and search
3. Add input validation and error handling
4. Create relationships between entities
5. Add unit and integration tests
6. Deploy to cloud platforms

---

## Support

For issues or questions, please check:
- Spring Boot Documentation: https://spring.io/projects/spring-boot
- React Documentation: https://react.dev/
- Vite Documentation: https://vitejs.dev/
