# PowerShell script to start the test environment
Write-Host "🧪 Starting Construction Equipment Rental System Test Suite" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Cyan

# Function to check if a port is in use
function Test-Port {
    param([int]$Port)
    try {
        $connection = New-Object System.Net.Sockets.TcpClient
        $connection.Connect("localhost", $Port)
        $connection.Close()
        return $true
    } catch {
        return $false
    }
}

# Clean up existing processes
Write-Host "🧹 Cleaning up existing processes..." -ForegroundColor Yellow
Set-Location backend
try {
    npm run dev:clean
    Start-Sleep -Seconds 3
} catch {
    Write-Host "Warning: Clean up script failed, continuing..." -ForegroundColor Yellow
}

# Start backend server
Write-Host "🔍 Starting backend server..." -ForegroundColor Blue
$backendJob = Start-Job -ScriptBlock {
    Set-Location "C:\Users\Vartotojas\Egzaminas\backend"
    npm run dev
}

# Wait for server to be ready
Write-Host "⏳ Waiting for server to be ready..." -ForegroundColor Yellow
$timeout = 30
$elapsed = 0
do {
    Start-Sleep -Seconds 2
    $elapsed += 2
    if (Test-Port -Port 5003) {
        Write-Host "✅ Backend server is ready!" -ForegroundColor Green
        break
    }
    if ($elapsed -ge $timeout) {
        Write-Host "❌ Timeout waiting for backend server" -ForegroundColor Red
        Stop-Job $backendJob
        exit 1
    }
} while ($elapsed -lt $timeout)

# Run tests
Write-Host "🧪 Running tests..." -ForegroundColor Magenta
Set-Location ..\tests
try {
    npm test
    Write-Host "✅ Test suite completed successfully!" -ForegroundColor Green
} catch {
    Write-Host "❌ Tests failed!" -ForegroundColor Red
} finally {
    # Clean up
    Write-Host "🧹 Cleaning up..." -ForegroundColor Yellow
    Stop-Job $backendJob -ErrorAction SilentlyContinue
    Remove-Job $backendJob -ErrorAction SilentlyContinue
}

Read-Host "Press Enter to exit"
