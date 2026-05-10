# Deployment Guide - Infinityfree

## Step 1: Create Infinityfree Account
1. Go to https://www.infinityfree.net/
2. Click "Sign Up"
3. Enter your email and password
4. Create account

## Step 2: Create New Website
1. After login, click **"Create Website"**
2. Choose domain: `rwggm.epizy.com` (or similar)
3. Click **"Create"**

## Step 3: Get FTP Credentials
1. In dashboard, click your website
2. Scroll to **"FTP Details"**
3. Note down:
   - **FTP Host:** (example: files.infinityfree.com)
   - **FTP Username:** (your username)
   - **FTP Password:** (your password)

## Step 4: Upload Files via FTP

### Option A: Using FileZilla (Recommended)
1. Download FileZilla: https://filezilla-project.org/
2. File → Site Manager
3. Enter:
   - Host: (your FTP host from step 3)
   - Username: (your FTP username)
   - Password: (your FTP password)
4. Connect
5. Upload these files to `htdocs/`:
   - `index.php`
   - `.htaccess`
   - `rwggm/` folder (all contents)
   - All other root files

### Option B: Using Infinityfree File Manager
1. In dashboard, click **"File Manager"**
2. Navigate to `htdocs` folder
3. Upload files directly (may take longer for large files)

## Step 5: Create MySQL Database

1. In dashboard, click **"MySQL Manager"** or **"PHPMyAdmin"**
2. Create new database:
   - Database name: `rwggm_db`
   - Note the username/password
3. Click **"Create"**

## Step 6: Import Database Schema

1. Open **PHPMyAdmin**
2. Select your database `rwggm_db`
3. Click **"Import"**
4. Upload file: `rwggm/backend/db.sql`
5. Click **"Go"** (import completes)

## Step 7: Update Config File

Edit `rwggm/backend/config.php` on the server:
- Change `DB_HOST` from `localhost` to your Infinityfree DB host (usually `localhost`)
- Change `DB_NAME` to `rwggm_db`
- Change `DB_USER` to your MySQL username
- Change `DB_PASS` to your MySQL password

Or upload this modified `config.php`:

```php
<?php
// config/database.php
class Database {
    private $host = "localhost";              // Usually localhost for shared hosting
    private $db_name = "rwggm_db";            // Your database name
    private $username = "your_db_user";       // Your MySQL username (from PHPMyAdmin)
    private $password = "your_db_password";   // Your MySQL password
    public $conn;

    public function getConnection() {
        $this->conn = null;
        try {
            $this->conn = new PDO(
                "mysql:host=" . $this->host . ";dbname=" . $this->db_name,
                $this->username,
                $this->password
            );
            $this->conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            $this->conn->exec("set names utf8");
        } catch(PDOException $exception) {
            echo "Connection error: " . $exception->getMessage();
        }
        return $this->conn;
    }
}

define('SITE_NAME', 'Revealed Word of God Global Ministry');
define('SITE_URL', 'https://rwggm.epizy.com');
define('ADMIN_EMAIL', 'revealedwordng@gmail.com');
define('UPLOAD_DIR', __DIR__ . '/../uploads/');
define('MAX_UPLOAD_SIZE', 5242880);

if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}

error_reporting(E_ALL);
ini_set('display_errors', 1);
```

## Step 8: Test Your Website

1. Visit: `https://rwggm.epizy.com`
   - You should see your front page
   
2. Visit: `https://rwggm.epizy.com/backend/admin/`
   - Login with: `admin` / `admin123`

3. Check if database is working by:
   - Adding a test event in admin panel
   - Checking if it appears on frontend

## Step 9: Connect Custom Domain (Optional)

If you have your own domain (e.g., `revealedword.com`):
1. In Infinityfree dashboard, click **"Addon Domains"**
2. Add your domain
3. Update domain DNS to point to Infinityfree nameservers
4. Wait 24-48 hours for DNS propagation

## Troubleshooting

| Issue | Solution |
|-------|----------|
| 404 errors | Enable `.htaccess` support - contact Infinityfree support |
| Database connection error | Check DB credentials in `config.php` |
| Admin panel blank | Check error logs in File Manager |
| Uploads not working | Ensure `rwggm/uploads/` has write permissions (777) |
| File upload size | Infinityfree limit is typically 5MB - check their limits |

## Support

- Infinityfree Help: https://www.infinityfree.net/support/
- Contact their support if you have access issues

---

**That's it!** Your site is now live and accessible worldwide! 🎉
