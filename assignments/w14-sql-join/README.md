# Bài tập Tuần 14 - Theo dõi các lần nhập hàng (SQL JOIN)

## 1. Môi trường và chuẩn bị dữ liệu đầu vào

- **Môi trường:** PostgreSQL 16.16 (macOS), database `dma_course`, user `dma`
- **Chuẩn bị hai bảng từ Bài 01:**
  1. Tạo và nạp bảng `public.product_categories` trước với 3 danh mục (`1 - Thời trang`, `2 - Văn phòng phẩm`, `3 - Gia dụng`)
  2. Tạo và nạp bảng `public.dml_products` với 5 sản phẩm (`1 - Áo`, `2 - Túi`, `3 - Bút`, `4 - Sổ`, `5 - Mũ`), có khóa ngoại `category_id` trỏ sang `public.product_categories`
  3. Kiểm tra đúng 3 danh mục và 5 sản phẩm trước khi chạy [`homework.sql`](./homework.sql)

## 2. Thứ tự chạy [`homework.sql`](./homework.sql)

1. Kiểm tra kết nối (`dma_course`, `dma`) và dữ liệu đầu vào ở 2 bảng mẫu
2. Tạo bảng `public.stock_receipts` (có khóa ngoại `product_id` tham chiếu `public.dml_products` và ràng buộc `quantity > 0`), nạp 5 lần nhập (`101` đến `105`)
3. Sửa số lượng của mã `102` từ `4` lên `5` và xóa mã `105` (đều có `SELECT` kiểm tra trước và sau), sau đó bảng còn 4 lần nhập (`101`, `102`, `103`, `104`)
4. Lấy 2 lần nhập gần nhất theo `received_on DESC, receipt_id DESC` -> kết quả trả về đúng thứ tự **`104`, `102`**
5. Chạy các câu truy vấn `JOIN` (`Q1` đến `Q3`) và phần Stretch (`RIGHT JOIN`)

## 3. Kết quả kiểm tra chính của Q1 - Q3 và Stretch

- **Q1 (Xem lịch sử nhập hàng):** trả về **4 dòng**:
  - `101` | `2026-01-05` | Áo | `6` | Quần áo và phụ kiện
  - `102` | `2026-01-08` | Áo | `5` | Quần áo và phụ kiện
  - `103` | `2026-01-07` | Bút | `10` | Đồ dùng học tập và làm việc
  - `104` | `2026-01-08` | Sổ | `8` | Đồ dùng học tập và làm việc
- **Q2 (Xem tất cả sản phẩm kèm lần nhập nếu có - `LEFT JOIN`):** trả về **6 dòng**, gồm 4 dòng có lần nhập (Áo 2 dòng, Bút 1 dòng, Sổ 1 dòng) và 2 dòng có `receipt_id`, `received_on` là `NULL` (Túi và Mũ)
- **Q3 (Tìm sản phẩm chưa có lần nhập nào):** lọc `WHERE r.receipt_id IS NULL` từ Q2, trả về **2 dòng**: **`2 - Túi`** và **`5 - Mũ`**
- **Stretch (Viết lại Q2 bằng `RIGHT JOIN`):** đổi thứ tự `public.stock_receipts` và `public.dml_products` -> kết quả trả về **6 dòng**, khớp hoàn toàn với Q2

## 4. Vì sao "Áo" xuất hiện hai lần trong Q1 nhưng không phải lỗi trùng dữ liệu?

Trong Q1, mỗi dòng kết quả đại diện cho **một lần nhập hàng** (grain là 1 dòng của bảng `stock_receipts`, phân loại bằng khóa chính `receipt_id`)

Sản phẩm **Áo** (`product_id = 1`) thực tế có **2 lần nhập khác nhau**: lần `101` vào ngày `2026-01-05` và lần `102` vào ngày `2026-01-08`. Vì vậy khi nối từ `stock_receipts` sang `dml_products` và `product_categories`, Áo xuất hiện ở 2 dòng với 2 mã `receipt_id` khác nhau là đúng với dữ liệu thực tế, không phải lỗi nhân bản hay trùng dữ liệu do `JOIN`

## 5. Ảnh chụp kết quả chạy trên DBeaver

Kết quả truy vấn `JOIN` (6 dòng, giữ đầy đủ cả các sản phẩm chưa có lần nhập như Túi và Mũ với giá trị `NULL`):

![Kết quả thực hành Tuần 14 trên DBeaver](./images/homework-result.jpg)
