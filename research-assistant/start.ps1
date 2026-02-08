# Script to free port 8080 and start the Spring Boot application

Write-Host "Checking port 8080..." -ForegroundColor Cyan

# Stop any process using port 8080
$procId = (Get-NetTCPConnection -LocalPort 8080 -ErrorAction SilentlyContinue).OwningProcess | Select-Object -First 1
if ($procId) {
    Write-Host "Found process $procId using port 8080. Stopping it..." -ForegroundColor Yellow
    Stop-Process -Id $procId -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
    Write-Host "Port 8080 is now free!" -ForegroundColor Green
} else {
    Write-Host "Port 8080 is free." -ForegroundColor Green
}

Write-Host "`nStarting Spring Boot application...`n" -ForegroundColor Cyan
mvn spring-boot:run
