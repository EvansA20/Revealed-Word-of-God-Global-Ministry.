#!/bin/bash

# Package script for deployment
echo "📦 Creating deployment package..."

# Create deployment directory
DEPLOY_DIR="revealed-word-ministry-deploy"
mkdir -p "$DEPLOY_DIR"

# Copy all files except development files
rsync -av --exclude='.git' \
         --exclude='node_modules' \
         --exclude='.DS_Store' \
         --exclude='*.log' \
         --exclude='deploy.sh' \
         --exclude='package.sh' \
         . "$DEPLOY_DIR/"

# Create production config from template
cp config.production.php "$DEPLOY_DIR/backend/config.php"

# Set permissions
chmod +x "$DEPLOY_DIR/deploy.sh"

# Create zip file
ZIP_FILE="revealed-word-ministry-$(date +%Y%m%d-%H%M%S).zip"
zip -r "$ZIP_FILE" "$DEPLOY_DIR"

# Cleanup
rm -rf "$DEPLOY_DIR"

echo "✅ Deployment package created: $ZIP_FILE"
echo ""
echo "📋 Package contents:"
echo "├── index.html (Frontend)"
echo "├── backend/ (Backend files)"
echo "├── uploads/ (Upload directories)"
echo "├── .htaccess (Apache config)"
echo "├── docker-compose.yml (Docker deployment)"
echo "├── Dockerfile (Container config)"
echo "├── DEPLOYMENT_GUIDE.md (Instructions)"
echo "└── deploy.sh (Deployment script)"
echo ""
echo "🚀 Upload the ZIP file to your hosting provider and extract it"