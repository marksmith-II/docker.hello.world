# Docker Learning - Spring Boot Application

A simple Spring Boot application containerized with Docker and Docker Compose, designed to demonstrate containerization best practices and multi-container orchestration.

## Purpose

This project serves as a learning example for:
- **Docker containerization** - Building and running Java applications in containers
- **Multi-stage Docker builds** - Optimizing image size by separating build and runtime stages
- **Docker Compose** - Orchestrating multiple containers (application + database)
- **Spring Boot with PostgreSQL** - Setting up a full-stack application with database connectivity
- **Container networking** - Understanding how containers communicate with each other

## Project Structure

```
docker-learning/
├── Dockerfile              # Multi-stage build configuration
├── docker-compose.yml     # Service orchestration configuration
├── pom.xml                # Maven project configuration
├── README.md              # This file
└── src/
    └── main/
        ├── java/
        │   └── com/
        │       └── example/
        │           ├── DemoApplication.java      # Main Spring Boot application
        │           └── controller/
        │               └── HelloController.java  # REST controller
        └── resources/
            └── application.properties            # Application configuration
```

## Prerequisites

Before running this application, ensure you have the following installed:

- **Docker** (version 20.10 or later)
  - Download from: https://www.docker.com/products/docker-desktop
- **Docker Compose** (version 2.0 or later)
  - Usually included with Docker Desktop

Verify your installation:
```bash
docker --version
docker-compose --version
```

## Technologies Used

- **Java 17** - Programming language
- **Spring Boot 3.1.5** - Application framework
- **Maven 3.8.5** - Build tool
- **PostgreSQL 15** - Database
- **Docker** - Containerization platform
- **Docker Compose** - Container orchestration

## How to Run the Application

### Option 1: Using Docker Compose (Recommended)

This is the easiest way to run the entire application stack:

```bash
# Build and start all services
docker-compose up --build

# Or run in detached mode (background)
docker-compose up --build -d
```

This command will:
1. Build the Spring Boot application Docker image
2. Pull the PostgreSQL image (if not already cached)
3. Start both the database and application containers
4. Set up networking between containers

### Option 2: Build and Run Separately

If you want more control over the process:

```bash
# Build the application image
docker build -t docker-learning-backend .

# Start the database
docker-compose up db -d

# Run the application container
docker run -p 8080:8080 \
  -e SPRING_DATASOURCE_URL=jdbc:postgresql://host.docker.internal:5432/mydb \
  -e SPRING_DATASOURCE_USERNAME=postgres \
  -e SPRING_DATASOURCE_PASSWORD=password \
  docker-learning-backend
```

## Accessing the Application

Once the containers are running, you can access the application at:

- **Application**: http://localhost:8080
- **Database**: localhost:5432

### Available Endpoints

- `GET /` - Returns a simple greeting message: "Hello from Docker!"

### Testing the Application

You can test the application using:

**Browser:**
```
http://localhost:8080
```

**PowerShell:**
```powershell
Invoke-WebRequest -Uri http://localhost:8080
```

**curl (if available):**
```bash
curl http://localhost:8080
```

## Docker Compose Commands

### Start Services
```bash
docker-compose up              # Start in foreground
docker-compose up -d           # Start in background (detached)
docker-compose up --build      # Rebuild images before starting
```

### Stop Services
```bash
docker-compose down            # Stop and remove containers
docker-compose down -v         # Also remove volumes (deletes database data)
docker-compose stop            # Stop containers without removing them
```

### View Logs
```bash
docker-compose logs            # View all logs
docker-compose logs backend    # View backend logs only
docker-compose logs -f         # Follow logs in real-time
```

### Check Service Status
```bash
docker-compose ps              # List running services
docker-compose top             # Show running processes
```

## Docker Build Details

The Dockerfile uses a **multi-stage build** approach:

1. **Build Stage**: Uses Maven image to compile and package the application
   - Copies `pom.xml` first for better layer caching
   - Downloads dependencies
   - Compiles source code
   - Creates the JAR file

2. **Runtime Stage**: Uses a lightweight JRE image
   - Only copies the final JAR file
   - Results in a much smaller final image (~200MB vs ~800MB)

## Database Configuration

The application is configured to connect to PostgreSQL with:
- **Database**: `mydb`
- **Username**: `postgres`
- **Password**: `password`
- **Port**: `5432`

These can be customized via environment variables in `docker-compose.yml`.

## Troubleshooting

### Port Already in Use
If port 8080 or 5432 is already in use, modify the port mappings in `docker-compose.yml`:
```yaml
ports:
  - "8081:8080"  # Use 8081 instead of 8080
```

### Container Won't Start
Check the logs:
```bash
docker-compose logs backend
docker-compose logs db
```

### Rebuild After Code Changes
```bash
docker-compose up --build
```

### Clean Everything and Start Fresh
```bash
docker-compose down -v
docker system prune -a
docker-compose up --build
```

## Development

### Making Changes

1. Edit source files in `src/main/java/`
2. Rebuild the container: `docker-compose up --build`
3. Changes will be reflected after rebuild

### Adding Dependencies

1. Update `pom.xml` with new dependencies
2. Rebuild: `docker-compose up --build`
3. Maven will download new dependencies during build

## Learning Resources

This project demonstrates:
- ✅ Multi-stage Docker builds
- ✅ Docker layer caching optimization
- ✅ Container networking
- ✅ Environment variable configuration
- ✅ Volume persistence
- ✅ Service dependencies
- ✅ Spring Boot containerization

## License

This is a learning project. Feel free to use and modify as needed.

## Author

Created as part of Docker learning journey.

