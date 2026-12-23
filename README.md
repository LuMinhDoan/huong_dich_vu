# HDV · 3TV Tour

Ứng dụng quản lý tour dùng Express/EJS, Spring Boot 3.3.4 và MySQL 8.0. Docker Compose chạy MySQL. Frontend và backend chạy trực tiếp trên Windows.

## Chạy lần đầu

Cài JDK 21, Maven 3.9 trở lên, Node.js 22 trở lên, npm và Docker Desktop với Linux containers. Mở PowerShell tại thư mục gốc. Đảm bảo cổng 3124 và 8080 đang trống vì giao diện và CORS dùng các cổng này.

```powershell
npm --prefix Frontend ci
if (!(Test-Path Frontend/.env)) { Copy-Item Frontend/.env.example Frontend/.env }
if (!(Test-Path Backend/.env)) { Copy-Item Backend/.env.example Backend/.env }
node -e "console.log(require('node:crypto').randomBytes(48).toString('base64'))"
```

Chạy lại lệnh cuối để tạo giá trị riêng cho từng biến. Không chia sẻ các tệp .env.

- Trong `Frontend/.env`, điền DB_PASSWORD, COOKIE_SIGNED và JWT_SECRET. Giữ DB_USER=root cho Compose. Nếu máy đã dùng 3306, đổi DB_PORT sang một cổng trống, ví dụ 33376.
- Trong `Backend/.env`, điền BACKEND_JWT_SECRET bằng chuỗi Base64 vừa tạo. Điền MAIL_USERNAME và MAIL_PASSWORD khi cần gửi thư. Giữ cả hai dòng nếu chưa cấu hình thư.
- Để thử thanh toán, cấu hình PAYPAL_CLIENT_ID và PAYPAL_SECRET cho môi trường sandbox trong `Frontend/.env`.

```powershell
docker compose --env-file Frontend/.env up -d --wait
node start.cjs
```

Có thể chạy Run-HDV.cmd thay cho lệnh Node. Lần đầu Maven cần Internet để tải thư viện. Sau khi Spring Boot khởi động, mở [trang chủ](http://localhost:3124). Backend dùng [API danh sách tour](http://localhost:8080/api/v1/tours/tours).

## Dữ liệu

Compose chỉ nạp `Access/database_HDV.sql` khi volume mới. Bản khởi tạo gồm 51 tour, 189 lịch, 50 chi tiết và các bảng danh mục liên quan. Số tour hiển thị phụ thuộc ngày khởi hành. Tài khoản, thông tin khách và đơn hàng được để trống. Đăng ký tài khoản mới qua giao diện.

Nếu dùng MySQL có sẵn, bỏ qua bước Compose và cấu hình DB_HOST, DB_PORT, DB_USER, DB_PASSWORD cho database tourdlhdv. Chỉ nhập SQL vào database trống. Sao lưu dữ liệu trước khi thay đổi cấu trúc.

## Kiểm tra và dừng

```powershell
npm --prefix Frontend test
npm --prefix Frontend audit
npm --prefix Frontend audit --omit=dev
mvn -f Backend/pom.xml test
docker compose --env-file Frontend/.env ps
Invoke-RestMethod http://localhost:8080/api/v1/tours/total
```

Lệnh audit đầu kiểm tra toàn bộ phụ thuộc. Lệnh sau chỉ kiểm tra các gói dùng khi chạy ứng dụng. Khi nâng Sequelize, nodemon hoặc Sequelize CLI, hãy rà soát các phiên bản ghim trong mục overrides của Frontend/package.json và chạy lại npm --prefix Frontend ci.

Bài kiểm tra Node đối chiếu mã tour, album, tệp JPEG và các bảng riêng tư trong SQL. Maven kiểm tra biên dịch, hiện chưa có unit test Java. Xem [nguồn ảnh](Frontend/src/public/studio/tour-album/credits.html). Một số ảnh tải từ Wikimedia cần kết nối mạng.

Nhấn Ctrl+C để dừng ứng dụng. Dùng lệnh sau để dừng MySQL và giữ volume dữ liệu.

```powershell
docker compose --env-file Frontend/.env down
```
