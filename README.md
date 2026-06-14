# git.xaybandongtien.vn

Kho file cong khai cua he sinh thai Xay Ban Dong Tien.

## Cau truc

```text
public/
  index.html        Trang chu
  assets/style.css  Giao dien
  files/            Thu muc chua file cong khai
deploy/
  nginx.conf        Cau hinh Nginx mau
  deploy.sh         Script cap nhat tren VPS
```

## Them file moi

1. Dat file vao `public/files/`.
2. Neu muon file noi bat tren trang chu, sua danh sach trong `public/index.html`.
3. Commit va push:

```bash
git add .
git commit -m "Add release file"
git push origin main
```

4. Tren VPS:

```bash
sudo /var/www/git.xaybandongtien.vn/deploy/deploy.sh
```

Nginx se tu hien danh sach tat ca file tai:

```text
https://git.xaybandongtien.vn/files/
```

## Cai dat VPS Ubuntu

```bash
sudo apt update
sudo apt install -y git nginx certbot python3-certbot-nginx
sudo git clone git@github.com:YOUR_ACCOUNT/git.xaybandongtien.vn.git /var/www/git.xaybandongtien.vn
sudo cp /var/www/git.xaybandongtien.vn/deploy/nginx.conf /etc/nginx/sites-available/git.xaybandongtien.vn
sudo ln -s /etc/nginx/sites-available/git.xaybandongtien.vn /etc/nginx/sites-enabled/git.xaybandongtien.vn
sudo nginx -t
sudo systemctl reload nginx
sudo certbot --nginx -d git.xaybandongtien.vn
```

Sua `YOUR_ACCOUNT` thanh tai khoan GitHub cua ban truoc khi clone.

## Bao mat

Chi dat file duoc phep cong khai vao `public/files/`. Khong upload API key, file
`.env`, database, private key, ma nguon rieng tu hoac du lieu nguoi dung.

