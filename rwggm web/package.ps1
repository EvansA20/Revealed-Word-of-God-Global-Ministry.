# PowerShell script to create deployment package
Write-Host "Creating deployment package..." -ForegroundColor Green

$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$deployDir = "revealed-word-ministry-deploy"
$zipFile = "revealed-word-ministry-$timestamp.zip"

# Create deployment directory
New-Item -ItemType Directory -Force -Path $deployDir | Out-Null

# Copy all files except excluded ones
Copy-Item * -Destination $deployDir -Recurse -Exclude @('.git', 'node_modules', '.DS_Store', '*.log', 'deploy.sh', 'package.sh', 'package.ps1')

# Copy production config
Copy-Item "config.production.php" "$deployDir\backend\config.php" -Force

# Create zip file
Compress-Archive -Path $deployDir -DestinationPath $zipFile -Force

# Cleanup
Remove-Item -Recurse -Force $deployDir

Write-Host "Deployment package created: $zipFile" -ForegroundColor Green
Write-Host "Upload the ZIP file to your hosting provider and extract it" -ForegroundColor Green