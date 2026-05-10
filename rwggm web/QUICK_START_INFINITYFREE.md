# 🚀 DEPLOY IN 30 MINUTES - Quick Start Guide

## **STEP 1: Create Account (3 min)**

1. Open: https://www.infinityfree.net/
2. Click **"Sign Up"** (top right)
3. Enter:
   - Email: your@email.com
   - Password: strong password
4. Verify email
5. Login

---

## **STEP 2: Create Website (5 min)**

1. In dashboard, click **"Create Website"**
2. Enter subdomain: `rwggm` (becomes `rwggm.epizy.com`)
3. Click **"Create"**
4. Wait for confirmation (~2 minutes)

✅ Your website URL: `https://rwggm.epizy.com`

---

## **STEP 3: Download & Install FileZilla (5 min)**

1. Download: https://filezilla-project.org/
2. Install it
3. Launch FileZilla

---

## **STEP 4: Get FTP Credentials (2 min)**

1. Back in Infinityfree dashboard
2. Find your website
3. Look for **"FTP Accounts"** section
4. Copy:
   - **FTP Host:** (example: files.infinityfree.com)
   - **FTP Username:** (your username)
   - **FTP Password:** (shown in dashboard)

---

## **STEP 5: Connect FileZilla to Your Server (2 min)**

1. Open FileZilla
2. Click **File → Site Manager**
3. Click **"New Site"**
4. Enter:
   ```
   Host: files.infinityfree.com          (from step 4)
   Username: your_infinityfree_username  (from step 4)
   Password: your_password                (from step 4)
   Port: 21
   ```
5. Click **"Connect"**

---

## **STEP 6: Upload Files (10 min)**

1. FileZilla right side shows server folders
2. Navigate to: **`htdocs`** (double-click)
3. Left side: Open your project folder
4. Find file: **`rwggm-infinityfree-ready.zip`**
5. Drag and drop to right panel (htdocs)
6. Wait for upload ✅

---

## **STEP 7: Extract Files on Server (2 min)**

1. In FileZilla right panel, right-click the ZIP file
2. Select **"Extract"** (or use Infinityfree File Manager)
3. Files should now be extracted in `htdocs`

---

## **STEP 8: Create Database (5 min)**

1. Back in Infinityfree dashboard
2. Click **"MySQL Manager"** or **"PHPMyAdmin"**
3. Create new database:
   - Name: `rwggm_db`
   - Click **"Create"**
4. Note your **MySQL username** and **password** (shown on screen)

---

## **STEP 9: Import Database Tables (3 min)**

1. In PHPMyAdmin
2. Select database: `rwggm_db`
3. Click **"Import"** tab
4. Click **"Choose File"**
5. Select: `rwggm/backend/db.sql` (from your computer)
6. Click **"Import"** ✅

Tables created! ✅

---

## **STEP 10: Update Config File (5 min)**

Via FileZilla or File Manager:

1. Navigate to: `rwggm → backend`
2. Download `config.php` to your computer
3. Edit it in Notepad:
   ```php
   private $db_name = "rwggm_db";           // ← database name
   private $username = "inf_username";      // ← your MySQL username
   private $password = "your_db_password";  // ← your MySQL password
   ```
4. Save the file
5. Upload back via FileZilla (overwrite)

---

## **STEP 11: Test Your Site (3 min)**

### Frontend:
Visit: **`https://rwggm.epizy.com`**

Should see your church website! ✅

### Admin Panel:
Visit: **`https://rwggm.epizy.com/backend/admin/`**

Login:
- Username: `admin`
- Password: `admin123`

✅ **Your site is LIVE!** 🎉

---

## **TROUBLESHOOTING**

### "404 Not Found"
- Check files uploaded to `htdocs` correctly
- Verify `.htaccess` file exists
- Contact Infinityfree support to enable mod_rewrite

### "Database Connection Error"
- Check username/password in `config.php`
- Verify database name in PHPMyAdmin
- Make sure database was imported successfully

### "Blank Admin Page"
- Check PHP error logs
- Verify all `rwggm/backend/admin/` files uploaded
- Check file permissions (should be 644 for files, 755 for folders)

### "Cannot Upload Files"
- Check `rwggm/uploads/` folder exists
- Set permissions to 755 (read/write enabled)
- Check Infinityfree file size limits (usually 5MB)

---

## **🎯 YOU'RE DONE!**

Your church management system is now live on:

**`https://rwggm.epizy.com`**

Share this link with your community! 📱

---

## **Next Steps**

1. ✏️ Change default admin password
2. 🎨 Add your church logo/branding
3. 📅 Create events, schedules, gallery
4. 👥 Add staff/prayer requests
5. 🔗 Share with your congregation

**Need help?** Contact:
- Infinityfree Support: https://www.infinityfree.net/support/
- Documentation: INFINITYFREE_DEPLOYMENT.md

---

**Happy deploying! 🚀**
