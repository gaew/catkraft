# CatKraft Website

เว็บแนะนำบริษัท CatKraft สำหรับอัปขึ้น GitHub แล้วติดตั้งบน AWS Lightsail Ubuntu + Nginx

## โครงสร้างไฟล์

```text
catkraft-website/
├── index.html
├── assets/
│   ├── css/style.css
│   └── js/main.js
├── install_lightsail.sh
└── README.md
```

## วิธีแก้ข้อมูลติดต่อ

เปิดไฟล์ `index.html` แล้วค้นหา:

```html
your-email@example.com
@catkraft
```

แก้เป็นอีเมลและ Line จริงของบริษัท

## วิธีอัปขึ้น GitHub

```bash
git init
git add .
git commit -m "Initial CatKraft website"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/catkraft-website.git
git push -u origin main
```

## วิธีติดตั้งบน AWS Lightsail Ubuntu

SSH เข้า Server แล้วรัน:

```bash
sudo apt update
sudo apt install -y git nginx
cd /var/www
sudo git clone https://github.com/YOUR_USERNAME/catkraft-website.git catkraft
sudo chown -R www-data:www-data /var/www/catkraft
```

สร้าง Nginx config:

```bash
sudo nano /etc/nginx/sites-available/catkraft
```

ใส่เนื้อหานี้:

```nginx
server {
    listen 80;
    server_name _;

    root /var/www/catkraft;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }
}
```

เปิดใช้งานเว็บ:

```bash
sudo ln -s /etc/nginx/sites-available/catkraft /etc/nginx/sites-enabled/catkraft
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl restart nginx
```

เปิดเบราว์เซอร์ไปที่ Public IP ของ Lightsail ได้เลย

## อัปเดตเว็บหลังแก้ใน GitHub

```bash
cd /var/www/catkraft
sudo git pull
sudo systemctl reload nginx
```
