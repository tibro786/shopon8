# cPanel Deployment Summary
## প্রজেক্ট: Legal Case Management System

### ✅ প্রস্তুতি সম্পন্ন

**ফাইল স্ট্রাকচার:**
- ✅ প্রজেক্ট সঠিকভাবে গঠিত (Laravel 12.x)
- ✅ public/ ফোল্ডার প্রস্তুত
- ✅ storage/ ফোল্ডার প্রস্তুত
- ✅ vendor/ ফোল্ডার উপস্থিত (dependencies installed)
- ✅ .htaccess ফাইল কনফিগার করা আছে

**ডেটাবেস:**
- ✅ database.sql ফাইল প্রস্তুত
- ✅ সকল টেবিল স্কিমা অন্তর্ভুক্ত

**কনফিগারেশন:**
- ✅ env.production.example ফাইল তৈরি করা হয়েছে
- ✅ CPANEL_DEPLOYMENT_GUIDE.md বিস্তারিত নির্দেশনা সহ উপস্থিত

### 📋 cPanel এ আপলোড করার ধাপ

**1. ফাইল আপলোড:**
- cPanel File Manager বা FTP ব্যবহার করে `public_html` ফোল্ডারে সকল ফাইল আপলোড করুন
- নিচের ফাইলগুলো আপলোড করবেন না:
  - `node_modules/`
  - `.git/`
  - `storage/framework/cache/*`
  - `storage/framework/sessions/*`
  - `storage/framework/views/*`
  - `storage/logs/*`

**2. .env ফাইল তৈরি:**
- `env.production.example` থেকে কপি করে `.env` নামে সেভ করুন
- নিচের তথ্যগুলো আপডেট করুন:
  - `APP_KEY`: আপনার লোকাল APP_KEY ব্যবহার করুন অথবা `php artisan key:generate` রান করুন
  - `APP_URL`: আপনার ডোমেইন নাম দিন
  - `DB_DATABASE`: cPanel এ তৈরি করা ডেটাবেস নাম
  - `DB_USERNAME`: cPanel ডেটাবেস ইউজারনেম
  - `DB_PASSWORD`: ডেটাবেস পাসওয়ার্ড

**3. ফাইল পারমিশন:**
File Manager এ নিচের ফোল্ডারগুলোর পারমিশন 755 সেট করুন:
- `storage/`
- `storage/app/`
- `storage/framework/`
- `storage/framework/cache/`
- `storage/framework/sessions/`
- `storage/framework/views/`
- `storage/logs/`
- `bootstrap/cache/`

অন্যান্য ফাইলের পারমিশন 644 সেট করুন।

**4. ডেটাবেস ইমপোর্ট:**
- cPanel → phpMyAdmin এ যান
- আপনার ডেটাবেস সিলেক্ট করুন
- Import ট্যাবে ক্লিক করুন
- `database.sql` ফাইল আপলোড করুন
- Go বাটনে ক্লিক করুন

**5. Laravel কমান্ড রান (SSH থাকলে):**
```bash
cd ~/public_html
php artisan optimize
php artisan storage:link
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

SSH না থাকলে:
- লোকালে `php artisan key:generate` রান করে APP_KEY পান
- ডেটাবেস ম্যানুয়ালি ইমপোর্ট করুন

### 🔧 গুরুত্বপূর্ণ নোট

- **PHP Version:** cPanel এ PHP 8.2 বা উচ্চতর ভার্সন নিশ্চিত করুন
- **SSL:** HTTPS এনাবল করুন
- **APP_DEBUG:** .env ফাইলে `APP_DEBUG=false` রাখুন
- **Backup:** নিয়মিত ব্যাকআপ নিন

### 📝 সমস্যা সমাধান

**500 Internal Server Error:**
- .env ফাইল চেক করুন
- ডেটাবেস ক্রেডেনশিয়াল যাচাই করুন
- PHP ভার্সন চেক করুন
- storage/logs/laravel.log দেখুন

**403 Forbidden:**
- ফাইল পারমিশন চেক করুন
- .htaccess ফাইল আছে কিনা দেখুন

**ডেটাবেস কানেকশন এরর:**
- DB_HOST, DB_DATABASE, DB_USERNAME, DB_PASSWORD চেক করুন
- ডেটাবেস ইউজারের পারমিশন চেক করুন

### ✅ ডিপ্লয়মেন্ট চেকলিস্ট

- [ ] সকল ফাইল public_html এ আপলোড করা হয়েছে
- [ ] .env ফাইল সঠিকভাবে কনফিগার করা হয়েছে
- [ ] ফাইল পারমিশন সেট করা হয়েছে
- [ ] ডেটাবেস ইমপোর্ট সফল হয়েছে
- [ ] Laravel কমান্ড রান করা হয়েছে
- [ ] ব্রাউজারে অ্যাপ্লিকেশন লোড হচ্ছে
- [ ] লগইন ফাংশনালিটি কাজ করছে
- [ ] SSL সার্টিফিকেট এনাবল করা হয়েছে

---

**প্রস্তুতকারী:** Cascade AI Assistant  
**তারিখ:** 2026-04-24  
**Laravel Version:** 12.x  
**PHP Version:** 8.2+
