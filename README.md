# BanRuou

Ứng dụng thương mại điện tử xây dựng trên **Laravel 9** — có đầy đủ tính năng shop, quản trị, thanh toán PayPal, thông báo real-time qua Pusher, đăng nhập mạng xã hội (Socialite), và quản lý file.

---

## Cài đặt phần mềm trên Windows 10

Trước khi chạy dự án, bạn cần cài đủ các phần mềm sau:

### Cách 1 — Dùng Laragon (khuyến nghị, dễ nhất)

**Laragon** là bộ công cụ all-in-one cho Windows, bao gồm PHP, MySQL, Apache/Nginx, Composer — cài một lần xong hết.

1. Tải Laragon Full tại: https://laragon.org/download/ (chọn **Laragon Full**)
2. Cài đặt bình thường (Next → Next → Install)
3. Mở Laragon → nhấn **Start All**
4. PHP, MySQL, Composer đã sẵn sàng — mở terminal trong Laragon để dùng

> Sau khi cài Laragon, bỏ qua phần "Cài thủ công" bên dưới và đến thẳng bước cài Node.js.

---

### Cách 2 — Cài thủ công từng phần

#### 1. PHP 8.1

- Tải tại: https://windows.php.net/download/ → chọn **PHP 8.1 (Non Thread Safe)** → file `.zip`
- Giải nén vào `C:\php`
- Thêm `C:\php` vào **PATH** của Windows:
  - Tìm kiếm `Environment Variables` → `System Properties` → `Environment Variables`
  - Trong `System variables`, chọn `Path` → `Edit` → `New` → nhập `C:\php`
- Bật extension cần thiết trong `C:\php\php.ini` (đổi tên từ `php.ini-development`):
  ```
  extension=fileinfo
  extension=mbstring
  extension=openssl
  extension=pdo_mysql
  extension=zip
  extension=gd2
  ```
- Kiểm tra: mở Command Prompt, gõ `php -v`

#### 2. Composer

- Tải tại: https://getcomposer.org/Composer-Setup.exe
- Chạy file `.exe`, installer tự tìm PHP và cài vào PATH
- Kiểm tra: `composer -V`

#### 3. MySQL

- Tải **MySQL Installer** tại: https://dev.mysql.com/downloads/installer/
- Chọn `mysql-installer-community-*.msi` → cài **MySQL Server** + **MySQL Workbench**
- Trong lúc cài đặt: đặt mật khẩu `root` (nhớ lại để điền vào `.env`)
- Kiểm tra: mở MySQL Workbench → kết nối localhost

#### 4. Node.js

- Tải tại: https://nodejs.org/ → chọn phiên bản **LTS** (ví dụ 18.x hoặc 20.x)
- Cài đặt bình thường, tích chọn "Automatically install necessary tools"
- Kiểm tra: `node -v` và `npm -v`

#### 5. Git (để clone repo)

- Tải tại: https://git-scm.com/download/win
- Cài đặt bình thường, giữ mặc định
- Kiểm tra: `git --version`

---

### Bảng tóm tắt phần mềm cần cài

| Phần mềm | Link tải | Ghi chú |
|---|---|---|
| Laragon Full | https://laragon.org/download/ | Cài 1 cái có PHP + MySQL + Composer |
| Node.js LTS | https://nodejs.org/ | Bắt buộc |
| Git | https://git-scm.com/download/win | Để clone repo |
| MySQL Workbench | Đi kèm MySQL Installer | Quản lý database bằng giao diện |

> Nếu dùng **Laragon** thì chỉ cần cài thêm **Node.js** và **Git** là đủ.

---

## Yêu cầu hệ thống

| Công cụ | Phiên bản |
|---|---|
| PHP | 8.1 |
| Composer | >= 2.x |
| Node.js & npm | >= 16.x |
| MySQL | >= 5.7 |

> **Lưu ý Node.js:** Từ Node.js 17+ trở lên có thể gặp lỗi `ERR_OSSL_EVP_UNSUPPORTED` với webpack 4. Đã được fix sẵn trong `package.json` bằng flag `--openssl-legacy-provider` — không cần cấu hình thêm.

---

## Cài đặt & Chạy dự án

### Cách nhanh — Chạy script tự động (Windows)

```bash
git clone <repo-url>
cd JellyBoutique
setup.bat
```

> Chạy `setup.bat` trong **Laragon terminal** để MySQL được nhận đúng. Script sẽ tự động cài dependencies, import database, tạo storage link và build assets.

Sau khi script chạy xong:
```bash
php artisan serve
```

---

### Cách thủ công

### 1. Clone / tải source về

```bash
git clone <repo-url>
cd JellyBoutique
```

### 2. Cài PHP dependencies

```bash
composer install
```

### 3. Tạo file cấu hình môi trường

```bash
# Windows
copy .env.example .env

# Mac/Linux
cp .env.example .env
```

Sau đó tạo app key:

```bash
php artisan key:generate
```

### 4. Cấu hình database và URL trong `.env`

```env
APP_URL=http://localhost:8000

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=ruou
DB_USERNAME=root
DB_PASSWORD=                   # mật khẩu MySQL của bạn (Laragon để trống)
```

### 5. Import database

Dự án đi kèm file dump đầy đủ `ruou.sql` (sản phẩm, banner, danh mục...). **Không dùng `migrate --seed`** vì seeder không có dữ liệu sản phẩm.

**Dùng Laragon terminal:**
```bash
mysql -u root -e "CREATE DATABASE IF NOT EXISTS ruou;"
mysql -u root ruou < D:\JellyBoutique\JellyBoutique\ruou.sql
```

**Dùng XAMPP:**
```bash
C:\xampp\mysql\bin\mysql.exe -u root -e "CREATE DATABASE IF NOT EXISTS ruou;"
C:\xampp\mysql\bin\mysql.exe -u root ruou < D:\JellyBoutique\JellyBoutique\ruou.sql
```

**Dùng phpMyAdmin / HeidiSQL:** Tạo database `ruou` → Import file `ruou.sql`.

### 6. Tạo symbolic link cho storage

```bash
php artisan storage:link
```

### 7. Cài Node.js dependencies & build assets

```bash
npm install
npm run dev
```

> Dùng `npm run watch` để tự build lại khi sửa CSS/JS.

### 8. Khởi động server

**Dùng Laragon terminal:**
```bash
php artisan serve
```
Truy cập: **http://localhost:8000**

> Nếu dùng Laragon virtual host: đặt document root trỏ vào thư mục `public/` và truy cập theo domain Laragon tạo (ví dụ `http://jellyboutique.test`). Nhớ cập nhật `APP_URL` trong `.env` cho khớp.

---

## Tài khoản mặc định (sau khi seed)

| Vai trò | Email | Mật khẩu |
|---|---|---|
| Admin | admin@gmail.com | 1111 |
| User | user@gmail.com | 1111 |

- Trang Admin: **http://localhost:8000/admin**
- Trang người dùng: **http://localhost:8000**

---

## Cấu hình tính năng nâng cao (tùy chọn)

Các tính năng sau cần cấu hình thêm trong `.env`:

### Thanh toán PayPal

```env
PAYPAL_CLIENT_ID=
PAYPAL_SECRET=
PAYPAL_MODE=sandbox   # hoặc live
```

### Thông báo real-time (Pusher)

```env
BROADCAST_DRIVER=pusher
PUSHER_APP_ID=
PUSHER_APP_KEY=
PUSHER_APP_SECRET=
PUSHER_APP_CLUSTER=mt1
```

### Email (SMTP)

```env
MAIL_MAILER=smtp
MAIL_HOST=smtp.mailtrap.io
MAIL_PORT=2525
MAIL_USERNAME=
MAIL_PASSWORD=
MAIL_FROM_ADDRESS=noreply@jellyboutique.com
MAIL_FROM_NAME="${APP_NAME}"
```

### Đăng nhập mạng xã hội (Google / Facebook)

```env
GOOGLE_CLIENT_ID=
GOOGLE_CLIENT_SECRET=
GOOGLE_CALLBACK_URL=http://localhost:8000/auth/google/callback

FACEBOOK_CLIENT_ID=
FACEBOOK_CLIENT_SECRET=
FACEBOOK_CALLBACK_URL=http://localhost:8000/auth/facebook/callback
```

---

## Cấu trúc thư mục chính

```
app/
  Http/Controllers/     # Tất cả controller (Admin, Frontend, Order, Cart...)
  Models/               # Eloquent models
resources/
  views/
    backend/            # Giao diện quản trị
    frontend/           # Giao diện người dùng
database/
  migrations/           # 20 bảng: users, products, orders, carts, coupons...
  seeds/                # Dữ liệu mẫu
public/
  uploads/              # Ảnh sản phẩm, banner (tạo sau khi storage:link)
```

---

## Tính năng chính

**Frontend (khách hàng)**
- Duyệt sản phẩm theo danh mục, thương hiệu, tag
- Giỏ hàng, wishlist, coupon giảm giá
- Đặt hàng & thanh toán (COD + PayPal)
- Đánh giá sản phẩm, bình luận blog
- Đăng nhập thường / OAuth (Google, Facebook)

**Backend (quản trị)**
- Dashboard thống kê người dùng mới (biểu đồ 7 ngày)
- Quản lý sản phẩm, danh mục, thương hiệu, banner
- Quản lý đơn hàng, vận chuyển
- Quản lý bài viết / blog
- Quản lý người dùng, cài đặt hệ thống
- File manager (Laravel Filemanager)
- Xuất PDF đơn hàng (DomPDF)

---

## Lệnh hữu ích

```bash
# Xóa cache
php artisan cache:clear
php artisan config:clear
php artisan view:clear

# Build production
npm run prod

# Chạy queue (nếu dùng queue driver database/redis)
php artisan queue:work
```
