# PowerShell script to start all Spring Boot microservices
# Each service runs on a different port:
# - login: 8080
# - accounts: 8081
# - bill-payment: 8082
# - card-management: 8083
# - transactions: 8084

Write-Host "Starting all microservices..." -ForegroundColor Green

# Create logs directory if it doesn't exist
$logsDir = Join-Path $PSScriptRoot "logs"
if (-not (Test-Path $logsDir)) {
    New-Item -ItemType Directory -Path $logsDir | Out-Null
}

# Function to start a service
function Start-Service {
    param(
        [string]$ServiceName,
        [string]$ServiceDir
    )
    
    Write-Host "Starting $ServiceName..." -ForegroundColor Cyan
    
    $fullPath = Join-Path $PSScriptRoot $ServiceDir
    $logFile = Join-Path $logsDir "$ServiceName.log"
    
    # Start the Maven process in the background
    $process = Start-Process -FilePath "cmd.exe" `
        -ArgumentList "/c", "cd /d `"$fullPath`" && mvnw.cmd spring-boot:run > `"$logFile`" 2>&1" `
        -WindowStyle Minimized `
        -PassThru
    
    Write-Host "$ServiceName started (PID: $($process.Id))" -ForegroundColor Yellow
}

# Start each service
Start-Service -ServiceName "login" -ServiceDir "login"
Start-Sleep -Seconds 2

Start-Service -ServiceName "accounts" -ServiceDir "accounts"
Start-Sleep -Seconds 2

Start-Service -ServiceName "bill-payment" -ServiceDir "bill-payment"
Start-Sleep -Seconds 2

Start-Service -ServiceName "card-management" -ServiceDir "card-management"
Start-Sleep -Seconds 2

Start-Service -ServiceName "transactions" -ServiceDir "transactions"

Write-Host ""
Write-Host "All services have been started!" -ForegroundColor Green
Write-Host "Logs are available in the 'logs' directory" -ForegroundColor Gray
Write-Host ""
Write-Host "Service URLs:" -ForegroundColor White
Write-Host "  - Login:           http://localhost:8080" -ForegroundColor Gray
Write-Host "  - Accounts:        http://localhost:8081" -ForegroundColor Gray
Write-Host "  - Bill Payment:    http://localhost:8082" -ForegroundColor Gray
Write-Host "  - Card Management: http://localhost:8083" -ForegroundColor Gray
Write-Host "  - Transactions:    http://localhost:8084" -ForegroundColor Gray
Write-Host ""
Write-Host "To stop all services, run: " -NoNewline -ForegroundColor White
Write-Host "Get-Process -Name 'java' | Where-Object {`$_.CommandLine -like '*spring-boot*'} | Stop-Process -Force" -ForegroundColor Yellow
