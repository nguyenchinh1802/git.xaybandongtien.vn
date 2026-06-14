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
bash /home/git.xaybandongtien.vn/repository/deploy/deploy.sh
```

Nginx se tu hien danh sach tat ca file tai:

```text
https://git.xaybandongtien.vn/files/
```

## Cau truc tren VPS

```bash
/home/git.xaybandongtien.vn/
  repository/   Ban clone Git, khong public ra web
  public_html/  Chi chua noi dung duoc dong bo tu repository/public/
```

Khong clone repository truc tiep vao `public_html`, vi nhu vay se public ca
`README.md`, thu muc `deploy/` va co the lam sai duong dan cua website.

## Cai dat tren VPS CentOS 7

```bash
yum install -y git rsync
cd /home/git.xaybandongtien.vn
git clone https://github.com/nguyenchinh1802/git.xaybandongtien.vn.git repository
bash repository/deploy/deploy.sh
```

Sau moi lan push tu may tinh, chay lai:

```bash
bash /home/git.xaybandongtien.vn/repository/deploy/deploy.sh
```

## Bao mat

Chi dat file duoc phep cong khai vao `public/files/`. Khong upload API key, file
`.env`, database, private key, ma nguon rieng tu hoac du lieu nguoi dung.
