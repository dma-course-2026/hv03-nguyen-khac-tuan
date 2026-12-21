# Bài tập Tuần 13 - SQL cơ bản (PostgreSQL)

## 1. Môi trường máy đang dùng

- Hệ điều hành: macOS (Apple Silicon)
- PostgreSQL: 16.16
- Công cụ: DBeaver Community 26.3.1
- Kết nối: `localhost:5432`, database `dma_course`, user `dma`

## 2. Core A - Trả lời câu hỏi hiểu bài

### Câu 1: Phân loại 4 loại dữ liệu

| Dữ liệu | Loại | Lý do |
|---|---|---|
| Bảng sản phẩm | Có cấu trúc | Dữ liệu chia rõ theo từng hàng, từng cột cố định (mã, tên, giá, tồn kho...), kiểu dữ liệu thống nhất |
| JSON sự kiện website | Bán cấu trúc | Có cấu trúc cặp key-value nên máy đọc được, nhưng mỗi sự kiện có thể có số lượng trường khác nhau |
| Ảnh hóa đơn | Phi cấu trúc | Chỉ là file hình ảnh, không có hàng cột để truy vấn hay tính toán trực tiếp |
| Ghi âm cuộc gọi | Phi cấu trúc | Là file âm thanh, không theo khung bảng hay định dạng cố định |

### Câu 2: Dùng AI/OCR với ảnh hóa đơn

- AI/OCR giúp đọc chữ và số trên ảnh hóa đơn (tên hàng, số lượng, đơn giá, tổng tiền...) để chuyển thành dữ liệu dạng bảng thay vì phải nhập tay
- Trước khi lưu vào database và chạy SQL, vẫn phải kiểm tra lại vì ảnh có thể bị mờ, chói hoặc chụp lệch làm OCR đọc nhầm số (ví dụ đọc nhầm `0` thành `O`, thiếu số `0`, sai dấu phẩy). Nếu dữ liệu đầu vào sai thì SQL cộng tổng ra cũng sẽ sai theo

### Câu 3: Phân biệt DBeaver, JDBC driver, PostgreSQL, SQL, `dma_course` và `dma`

- **DBeaver:** Phần mềm có giao diện gõ lệnh SQL, bấm chạy và xem bảng kết quả cho dễ nhìn
- **JDBC driver:** Thư viện trung gian nằm trong DBeaver, làm cầu nối để DBeaver nói chuyện được với PostgreSQL
- **PostgreSQL:** Hệ quản trị cơ sở dữ liệu chạy nền phía sau, trực tiếp lưu dữ liệu, giữ các ràng buộc và xử lý câu lệnh SQL
- **SQL:** Ngôn ngữ dùng để tạo bảng và thêm, đọc, sửa, xóa dữ liệu trong PostgreSQL
- **`dma_course`:** Tên database riêng tạo cho khóa học trên server PostgreSQL ở máy (chứa schema `public` và bảng bài tập)
- **`dma`:** Tài khoản đăng nhập vào database `dma_course`

### Câu 4: 4 thao tác CRUD và sự khác nhau giữa C (CRUD) với `CREATE TABLE`

- **C (Create):** Thêm dòng dữ liệu mới -> `INSERT`
- **R (Read):** Đọc dữ liệu -> `SELECT`
- **U (Update):** Sửa dữ liệu đang có -> `UPDATE`
- **D (Delete):** Xóa dòng dữ liệu -> `DELETE`

Chữ **C** trong CRUD là thêm **dữ liệu mới** vào bảng đã có (`INSERT` - nhóm DML). Còn `CREATE TABLE` là tạo **cấu trúc bảng** lúc đầu (nhóm DDL), nên hai cái này không giống nhau

## 3. Thứ tự chạy các file SQL

1. Chạy [`01-setup.sql`](./01-setup.sql): kiểm tra đúng database `dma_course` và user `dma`, tạo bảng `public.hw13_products` (9 cột), xem bảng rỗng, thêm 8 sản phẩm mẫu rồi đọc lại theo `product_id` tăng dần
2. Chạy [`02-practice.sql`](./02-practice.sql) từ trên xuống:
   - Chạy `Q1` đến `Q6` trên đúng 8 dòng ban đầu
   - Chạy `M1` đến `M3` (đều có `SELECT` kiểm tra trước và sau khi sửa/xóa) -> bảng còn 7 dòng
   - Chạy phần đổi cấu trúc cột: thêm `description`, đổi tên sang `internal_note`, rồi xóa `internal_note` -> bảng về lại 9 cột và 7 dòng (mã 1 đến 7)
   - Chạy thêm phần Stretch (`IN`, `DISTINCT`, `GROUP BY`) trên 7 dòng cuối
3. Chạy riêng từng câu trong [`03-constraint-tests.sql`](./03-constraint-tests.sql) để kiểm tra lỗi ràng buộc, sau đó đếm lại số dòng xem có bị thêm dòng lỗi nào không

## 4. Kết quả kiểm tra

- **Sau `01-setup.sql`:** Bảng tạo đủ 9 cột, thêm đủ 8 dòng mẫu; cột `created_on` tự điền ngày hiện tại (`2026-12-21`) và `is_active` tự điền `TRUE`.
- **Sau `Q1`-`Q6`:**
  - `Q1`: 8 dòng.
  - `Q2`: 3 dòng (Áo, Mũ, Bình nước).
  - `Q3`: 3 dòng (Áo `100000`, Mũ `80000`, Sổ `30000`)
  - `Q4`: 5 dòng chưa có ghi chú (mã 1, 3, 5, 6, 8)
  - `Q5`: 8 dòng kèm cột tính `inventory_value`
  - `Q6`: 4 dòng thuộc Văn phòng phẩm hoặc gia dụng và còn tồn
- **Sau `M1`-`M3` và Core F:** Bảng còn 7 dòng, 9 cột (mã 1 đổi giá `120000` và tồn `7`, mã 2 đổi `is_active = FALSE`, mã 8 đã xóa).
- **Kết quả chạy 4 câu lỗi cố ý trong `03-constraint-tests.sql`:**
  - **T1 (trùng `product_id = 1`):** `ERROR: duplicate key value violates unique constraint "hw13_products_pkey"`
  - **T2 (trùng `product_code = 'P001'`):** `ERROR: duplicate key value violates unique constraint "hw13_products_product_code_key"`
  - **T3 (`product_name` là `NULL`):** `ERROR: null value in column "product_name" of relation "hw13_products" violates not-null constraint`
  - **T4 (`unit_price` âm `-5000`):** `ERROR: new row for relation "hw13_products" violates check constraint "hw13_products_unit_price_check"`
  - Đếm lại bằng `SELECT COUNT(*)`: vẫn giữ nguyên **7 dòng**, không dòng lỗi nào lọt vào bảng.

## 5. Ảnh chụp kết quả trên DBeaver

Kết quả bảng `public.hw13_products`:

![Kết quả bảng dữ liệu](./images/setup.jpg)

Kết quả truy vấn trong `02-practice.sql`:

![Kết quả thực hành 02-practice.sql](./images/practice.jpg)

Kiểm tra số dòng (`total_rows = 7`) sau khi chạy `03-constraint-tests.sql`:

![Kiểm tra ràng buộc 03-constraint-tests.sql](./images/constraint-test.jpg)
