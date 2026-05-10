# 🚀 GitHub + Vercel Deployment Guide

## Step 1: Create GitHub Repository

### Option A: Using GitHub CLI (Recommended)
```bash
# Install GitHub CLI first: https://cli.github.com/
gh auth login
gh repo create rwggm-web --public --source=. --remote=origin --push
```

### Option B: Manual GitHub Setup
1. Go to https://github.com/new
2. Repository name: `rwggm-web`
3. Make it **Public**
4. **Don't** initialize with README
5. Click **"Create repository"**

6. Copy the commands from GitHub:
```bash
git remote add origin https://github.com/Y
EvansA20/rwggm-web.git
git branch -M main
git push -u origin main
```

---

## Step 2: Connect to Vercel

### Option A: Using Vercel CLI
```bash
# Install Vercel CLI
npm install -g vercel

# Login and deploy
vercel login
vercel --prod
```

### Option B: Using Vercel Dashboard
1. Go to https://vercel.com
2. Click **"New Project"**
3. Import your GitHub repository: `rwggm-web`
4. Configure build settings:
   - **Framework Preset:** Other
   - **Root Directory:** Leave empty
   - **Build Command:** Leave empty
   - **Output Directory:** Leave empty

5. Add Environment Variables:
   ```
   DB_HOST=your_database_host
   DB_NAME=your_database_name
   DB_USER=your_database_user
   DB_PASS=your_database_password
   SITE_URL=https://your-project.vercel.app
   ```

6. Click **"Deploy"**

---

## Step 3: Database Setup for Vercel

**⚠️ Important:** Vercel doesn't support MySQL databases directly. You have 3 options:

### Option A: Use PlanetScale (Recommended for Vercel)
1. Go to https://planetscale.com
2. Create free account
3. Create new database: `rwggm_db`
4. Get connection details
5. Update Vercel environment variables

### Option B: Use Railway or Render
1. Deploy database to Railway: https://railway.app
2. Or Render: https://render.com
3. Connect via environment variables

### Option C: Use Infinityfree (Already configured)
Keep using Infinityfree for database, Vercel for frontend only.

---

## Step 4: Configure Environment Variables

In Vercel dashboard → Project Settings → Environment Variables:

```env
# Database (if using external DB)
DB_HOST=your_db_host
DB_NAME=rwggm_db
DB_USER=your_db_user
DB_PASS=your_db_password

# Site Configuration
SITE_URL=https://rwggm-web.vercel.app
ADMIN_EMAIL=revealedwordng@gmail.com

# Security
ENABLE_DEBUG=false
```

---

## Step 5: Custom Domain (Optional)

1. In Vercel dashboard → Project Settings → Domains
2. Add your domain: `revealedword.com`
3. Update DNS records as instructed
4. Update `SITE_URL` environment variable

---

## Step 6: Continuous Deployment

**Automatic deployments** happen when you:
- Push to `main` branch
- Create a pull request
- Merge changes

---

## Alternative: GitHub Actions for Multiple Deployments

If you want to deploy to multiple platforms, create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Multiple Platforms

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  deploy-infinityfree:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v3
    - name: Deploy to Infinityfree
      uses: SamKirkland/FTP-Deploy-Action@v4.3.4
      with:
        server: files.infinityfree.com
        username: ${{ secrets.FTP_USERNAME }}
        password: ${{ secrets.FTP_PASSWORD }}
        local-dir: ./
        server-dir: htdocs/

  deploy-vercel:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v3
    - name: Deploy to Vercel
      run: |
        npm install -g vercel
        vercel --prod --yes
      env:
        VERCEL_TOKEN: ${{ secrets.VERCEL_TOKEN }}
```

---

## File Structure for Deployment

```
rwggm-web/
├── .github/workflows/     # GitHub Actions
├── rwggm/
│   ├── backend/          # PHP API
│   └── frontend/         # Static files
├── vercel.json           # Vercel config
├── .gitignore           # Git ignore rules
└── README.md            # Project docs
```

---

## Testing Your Deployment

1. **Frontend:** `https://rwggm-web.vercel.app`
2. **Admin:** `https://rwggm-web.vercel.app/backend/admin/`
3. **API Test:** `https://rwggm-web.vercel.app/backend/event api.php`

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| PHP not working on Vercel | Vercel has limited PHP support. Consider Railway or Render |
| Database connection failed | Check environment variables and database accessibility |
| 404 errors | Check `vercel.json` routing configuration |
| Build failed | Check Vercel build logs for specific errors |

---

## Cost Comparison

| Platform | Free Tier | PHP Support | MySQL Support |
|----------|-----------|-------------|---------------|
| **Infinityfree** | ✅ Unlimited | ✅ Full | ✅ Full |
| **Vercel** | ✅ 100GB bandwidth | ⚠️ Limited | ❌ No |
| **Railway** | ✅ $5/month credit | ✅ Full | ✅ Full |
| **Render** | ✅ 750 hours/month | ✅ Full | ✅ Full |

---

**Recommended Setup:**
1. **GitHub** for code hosting
2. **Infinityfree** for full PHP/MySQL hosting
3. **Vercel** for frontend/CDN (optional)

---

**Ready to deploy?** Follow the steps above and your site will be live with continuous deployment! 🎉