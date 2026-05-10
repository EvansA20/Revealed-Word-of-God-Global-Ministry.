#!/bin/bash

# Revealed Word Ministry Deployment Script
# Run this script on your server after uploading files

echo "🚀 Starting Revealed Word Ministry Deployment..."

# Check if we're in the right directory
if [ ! -f "index.html" ]; then
    echo "❌ Error: Please run this script from the project root directory"
    exit 1
fi

# Set permissions
echo "📁 Setting file permissions..."
chmod -R 755 uploads/
chmod -R 755 backend/uploads/
chmod 644 backend/config.php
chmod 644 backend/db.sql

# Check PHP version
echo "🐘 Checking PHP version..."
php_version=$(php -r "echo PHP_VERSION;")
echo "PHP Version: $php_version"

if php -r "exit(version_compare(PHP_VERSION, '7.4', '<') ? 1 : 0)"; then
    echo "❌ Error: PHP 7.4 or higher is required"
    exit 1
fi

# Check if .htaccess exists
if [ -f ".htaccess" ]; then
    echo "✅ .htaccess file found"
else
    echo "⚠️  .htaccess file not found - URL rewriting may not work"
fi

# Check database connection (if config is set)
echo "🗄️  Checking database configuration..."
if grep -q "DB_HOST.*localhost" backend/config.php; then
    echo "⚠️  Database is configured for localhost - update config.php for production"
fi

echo ""
echo "✅ Deployment preparation complete!"
echo ""
echo "📋 Next steps:"
echo "1. Update backend/config.php with your database credentials"
echo "2. Import backend/db.sql into your MySQL database"
echo "3. Access your site and test the admin panel"
echo "4. Change the default admin password"
echo ""
echo "🔗 Admin URL: https://yourdomain.com/backend/admin/"
echo "👤 Default login: admin / admin123"
echo ""
echo "📖 See DEPLOYMENT_GUIDE.md for detailed instructions"