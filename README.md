# Card Demo Backend - Microservices

This project contains multiple Spring Boot microservices for a card management system.

## Services

The backend consists of 5 microservices, each running on a different port:

| Service | Port | Description |
|---------|------|-------------|
| Login | 8080 | Authentication service |
| Accounts | 8081 | Account management service |
| Bill Payment | 8082 | Bill payment processing service |
| Card Management | 8083 | Card management service |
| Transactions | 8084 | Transaction processing service |

## Prerequisites

- Java 21
- Maven (or use the included Maven wrapper)
- PostgreSQL or H2 Database (H2 is configured by default)

## Getting Started

### Start All Services

To start all microservices at once, run:

```powershell
.\start.ps1
```

This script will:
- Start all 5 services in the background
- Create a `logs` directory with separate log files for each service
- Display the service URLs

### Stop All Services

To stop all running services:

```powershell
Get-Process -Name 'java' | Where-Object {$_.CommandLine -like '*spring-boot*'} | Stop-Process -Force
```

### Start Individual Services

To start a single service manually:

```powershell
cd <service-name>
.\mvnw.cmd spring-boot:run
```

For example:
```powershell
cd accounts
.\mvnw.cmd spring-boot:run
```

## Service URLs

Once started, the services are available at:

- **Login**: http://localhost:8080
  - Swagger UI: http://localhost:8080/swagger-ui.html
  - API Docs: http://localhost:8080/api-docs
  - Actuator: http://localhost:8080/actuator

- **Accounts**: http://localhost:8081
  - Swagger UI: http://localhost:8081/swagger-ui.html
  - API Docs: http://localhost:8081/api-docs
  - Actuator: http://localhost:8081/actuator

- **Bill Payment**: http://localhost:8082
  - Swagger UI: http://localhost:8082/swagger-ui.html
  - API Docs: http://localhost:8082/api-docs
  - Actuator: http://localhost:8082/actuator

- **Card Management**: http://localhost:8083
  - Swagger UI: http://localhost:8083/swagger-ui.html
  - API Docs: http://localhost:8083/api-docs
  - Actuator: http://localhost:8083/actuator

- **Transactions**: http://localhost:8084
  - Swagger UI: http://localhost:8084/swagger-ui.html
  - API Docs: http://localhost:8084/api-docs
  - Actuator: http://localhost:8084/actuator

## Sample Data

Each service includes Flyway migrations with sample data. The sample data includes:

- 5 sample accounts (ACC00000001 through ACC00000005)
- Multiple cards linked to these accounts
- Sample transactions for testing

## Project Structure

```
backend/
├── start.ps1           # PowerShell script to start all services
├── start.sh            # Bash script to start all services (Linux/Mac)
├── logs/               # Log files for each service
├── accounts/           # Accounts microservice
├── bill-payment/       # Bill payment microservice
├── card-management/    # Card management microservice
├── login/              # Login microservice
└── transactions/       # Transactions microservice
```

## Development

Each service is configured with:
- H2 in-memory database (can be switched to PostgreSQL)
- Spring Boot DevTools for hot reload
- Flyway for database migrations
- Spring Security
- Actuator endpoints
- OpenAPI/Swagger documentation

## Logs

Service logs are written to the `logs/` directory with the following naming convention:
- `logs/login.log`
- `logs/accounts.log`
- `logs/bill-payment.log`
- `logs/card-management.log`
- `logs/transactions.log`

## Troubleshooting

### Port Already in Use

If you get a "port already in use" error, check which process is using the port:

```powershell
netstat -ano | findstr :<port>
```

Then stop the process:

```powershell
Stop-Process -Id <PID> -Force
```

### Service Won't Start

Check the log file in the `logs/` directory for the specific service to see error details.

### Database Issues

The services are configured to use H2 in-memory database by default. To switch to PostgreSQL, update the `application.properties` file in each service's `src/main/resources/` directory.
