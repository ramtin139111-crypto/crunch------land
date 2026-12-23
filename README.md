# Crunch Land: مرحلهٔ ۱
## راه‌اندازی Supabase
1. در supabase.com یک پروژه بسازید.
2. SQL Editor: کل `schema.sql` را یک بار اجرا کنید.
3. Authentication: ثبت‌نام عمومی (Allow new users to sign up) را خاموش کنید.
4. Authentication > Users > Add user: حساب مدیر را بسازید (Auto confirm).
5. SQL Editor: `insert into admins select id from auth.users where email='ایمیل-مدیر';`
6. Project URL و کلید anon/publishable را در `config.js` بگذارید.
## انتشار (GitHub Pages)
همهٔ فایل‌ها را با همین ساختار آپلود کنید. پنل: `آدرس-سایت/admin.html`
