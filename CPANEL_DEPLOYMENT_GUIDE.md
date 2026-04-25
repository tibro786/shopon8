# cPanel Deployment Guide
## Legal Case Management System

### Prerequisites
- cPanel hosting account
- MySQL database
- FTP access or File Manager access
- SSH access (optional but recommended)

### Step 1: Prepare Files for Upload

**Files to Upload to `public_html` (Root Directory):**
- All files and folders from the project EXCEPT:
  - `node_modules/` (don't upload)
  - `vendor/` (don't upload - will install on server)
  - `.git/` (don't upload)
  - `storage/framework/cache/*` (don't upload)
  - `storage/framework/sessions/*` (don't upload)
  - `storage/framework/views/*` (don't upload)
  - `storage/logs/*` (don't upload)

**Essential Files to Upload:**
- `app/`
- `bootstrap/`
- `config/`
- `database/`
- `lang/`
- `public/` (upload contents to root, not the folder itself)
- `resources/`
- `routes/`
- `storage/` (create empty folders if needed)
- `tests/`
- `vendor/` (or install on server)
- `.env` (create on server)
- `.htaccess`
- `artisan`
- `composer.json`
- `composer.lock`
- `package.json`
- `vite.config.js`

### Step 2: Upload Files

**Option A: Using File Manager**
1. Login to cPanel
2. Go to File Manager → public_html
3. Upload all files using the Upload button
4. Extract any zip files if uploaded as zip

**Option B: Using FTP**
1. Use FileZilla or similar FTP client
2. Connect to your cPanel FTP account
3. Upload all files to `public_html`

### Step 3: Create .env File

1. In File Manager, create a new file named `.env` in `public_html`
2. Copy the following configuration:

```env
APP_NAME="Md Shopon Miah"
APP_ENV=production
APP_KEY=base64:your-app-key-here
APP_DEBUG=false
APP_URL=https://yourdomain.com

APP_LOCALE=en
APP_FALLBACK_LOCALE=en
APP_FAKER_LOCALE=en_US

APP_MAINTENANCE_DRIVER=file

BCRYPT_ROUNDS=12

LOG_CHANNEL=stack
LOG_STACK=single
LOG_DEPRECATIONS_CHANNEL=null
LOG_LEVEL=error

DB_CONNECTION=mysql
DB_HOST=your_mysql_host
DB_PORT=3306
DB_DATABASE=bottolaj_database
DB_USERNAME=your_cpanel_username
DB_PASSWORD=your_database_password

SESSION_DRIVER=database
SESSION_LIFETIME=120
SESSION_ENCRYPT=false
SESSION_PATH=/
SESSION_DOMAIN=null

BROADCAST_CONNECTION=log
FILESYSTEM_DISK=local
QUEUE_CONNECTION=database

CACHE_STORE=database

MAIL_MAILER=log
MAIL_SCHEME=null
MAIL_HOST=your_mail_host
MAIL_PORT=2525
MAIL_USERNAME=null
MAIL_PASSWORD=null
MAIL_FROM_ADDRESS="hello@example.com"
MAIL_FROM_NAME="${APP_NAME}"

VITE_APP_NAME="${APP_NAME}"
```

**Important:**
- Replace `your-app-key-here` with your local APP_KEY from your development environment
- Replace `yourdomain.com` with your actual domain
- Replace `your_cpanel_username` with your cPanel database username
- Replace `your_database_password` with your database password

### Step 4: Set File Permissions

In File Manager, select the following folders and set permissions:

**Folders (755):**
- `storage/`
- `storage/app/`
- `storage/framework/`
- `storage/framework/cache/`
- `storage/framework/sessions/`
- `storage/framework/views/`
- `storage/logs/`
- `bootstrap/cache/`

**Files (644):**
- All other files

**How to set permissions:**
1. Right-click on folder/file
2. Select "Change Permissions"
3. Enter the permission number (755 or 644)
4. Click OK

### Step 5: Install Dependencies

**Option A: Using SSH (Recommended)**
```bash
cd ~/public_html
composer install --no-dev --optimize-autoloader
npm install
npm run build
```

**Option B: Without SSH**
1. Upload `vendor/` folder from your local development environment
2. Upload compiled assets from `public/build/` (run `npm run build` locally first)

### Step 6: Import Database

**Option A: Using phpMyAdmin**
1. Go to cPanel → phpMyAdmin
2. Select your database `bottolaj_database`
3. Click "Import" tab
4. Choose the `database.sql` file from your project
5. Click "Go"

**Option B: Using SSH**
```bash
cd ~/public_html
mysql -u your_cpanel_username -p bottolaj_database < database.sql
```

### Step 7: Run Laravel Commands

**Using SSH:**
```bash
cd ~/public_html
php artisan key:generate
php artisan migrate --force
php artisan optimize
php artisan storage:link
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

**Without SSH:**
- Most of these commands require SSH access
- If you don't have SSH, ensure you:
  - Generate APP_KEY locally and add to .env
  - Import database.sql manually
  - Run `php artisan optimize` if possible via cPanel Terminal

### Step 8: Verify Deployment

1. Visit your domain: `https://yourdomain.com`
2. Check if the application loads correctly
3. Test login functionality
4. Check if database connections work

### Troubleshooting

**403 Forbidden Error:**
- Check file permissions (755 for folders, 644 for files)
- Ensure .htaccess is present in root

**500 Internal Server Error:**
- Check .env file configuration
- Verify database credentials
- Check PHP version (should be 8.1 or higher)
- Check error logs in `storage/logs/laravel.log`

**Database Connection Error:**
- Verify DB_HOST, DB_DATABASE, DB_USERNAME, DB_PASSWORD in .env
- Ensure database exists in cPanel
- Check database user has proper permissions

**Assets Not Loading:**
- Run `npm run build` locally and upload `public/build/` folder
- Or run `npm install && npm run build` on server via SSH

### Security Recommendations

1. **Keep .env file protected** - The .htaccess file already blocks access
2. **Disable debug mode** - Set `APP_DEBUG=false` in .env
3. **Use HTTPS** - Enable SSL certificate in cPanel
4. **Regular backups** - Backup database and files regularly
5. **Update dependencies** - Keep Laravel and packages updated

### Post-Deployment Checklist

- [ ] All files uploaded to public_html
- [ ] .env file created with correct configuration
- [ ] File permissions set correctly
- [ ] Dependencies installed (vendor folder)
- [ ] Database imported successfully
- [ ] Laravel optimization commands run
- [ ] Application loads in browser
- [ ] Login functionality works
- [ ] Database operations work
- [ ] Assets (CSS/JS) load correctly
- [ ] SSL certificate enabled

### Support

If you encounter issues:
1. Check `storage/logs/laravel.log` for error messages
2. Verify .env configuration
3. Check cPanel error logs
4. Ensure PHP version is compatible (8.1+)
5. Verify database credentials

---

**Deployment Date:** 2026-04-24
**Application:** Legal Case Management System
**Laravel Version:** 11.x
**PHP Version:** 8.1+
