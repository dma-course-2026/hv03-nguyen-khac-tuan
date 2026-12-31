# Bài tập Tuần 15 - Quản lý tài khoản khách hàng

## 1. Nhận diện vấn đề trên bảng Excel ban đầu

1. **Một dòng đại diện cho gì và cột nào định danh duy nhất:**
   - Mỗi dòng trong bảng Excel đại diện cho **một tài khoản** của một khách hàng
   - Cột **`Mã tài khoản`** (`account_id`) là cột giúp tìm đúng một dòng duy nhất (từ `A101` đến `A105`)

2. **Những thông tin bị lưu lặp lại:**
   - Thông tin khách hàng (mã khách, tên khách, mã chi nhánh quản lý) bị lặp lại theo số tài khoản họ mở, ví dụ `C01 - An` lặp ở 2 dòng `A101` và `A102`, `C03 - Chi` lặp ở 2 dòng `A104` và `A105`
   - Thông tin chi nhánh (mã chi nhánh, tên chi nhánh) bị lặp lại ở nhiều dòng, ví dụ `B01 - Hà Nội` xuất hiện ở cả 3 dòng `A101`, `A102`, `A103` và `B02 - Đà Nẵng` xuất hiện ở `A104`, `A105`

3. **Tình huống An (`C01`) đổi tên:**
   - Phải sửa cả 2 dòng **`A101`** và **`A102`**
   - Nếu chỉ sửa một dòng (ví dụ sửa `A101` mà quên `A102`) thì cùng một khách hàng `C01` sẽ tồn tại 2 tên khác nhau trong bảng, gây sai lệch và không nhất quán dữ liệu

4. **Tình huống mở chi nhánh mới `B03` chưa có khách hàng:**
   - Không thể ghi nhận `B03` vào bảng Excel mà không tạo dữ liệu giả
   - Vì mỗi dòng bắt buộc phải có thông tin tài khoản và khách hàng (6 cột đều bắt buộc khi có đối tượng), nên nếu chưa có khách hay tài khoản thì không có dòng hợp lệ để lưu `B03`

5. **Tình huống Bình (`C02`) đóng tài khoản `A103`:**
   - Nếu xóa dòng `A103`, ngoài thông tin tài khoản thanh toán `A103`, bảng còn **mất luôn hồ sơ khách hàng `C02 - Bình`** và thông tin Bình thuộc chi nhánh `B01`

## 2. Thiết kế lại dữ liệu (3 bảng trong schema `w15_homework`)

Tách bảng Excel thành 3 bảng độc lập theo 3 thực thể: **chi nhánh**, **khách hàng**, và **tài khoản**

### Bảng 1: `w15_homework.branches`

| branch_id | branch_name |
|---|---|
| B01 | Hà Nội |
| B02 | Đà Nẵng |

- **Grain:** Mỗi dòng đại diện cho một chi nhánh ngân hàng
- **Khóa chính (PK):** `branch_id`
- **Khóa ngoại (FK):** Không có
- **Lý do nhóm cột:** `branch_name` chỉ phụ thuộc vào từng chi nhánh, tách riêng giúp thêm được chi nhánh mới như `B03` ngay cả khi chưa có khách hàng nào mà không cần tạo tài khoản hay khách giả

### Bảng 2: `w15_homework.customers`

| customer_id | customer_name | branch_id |
|---|---|---|
| C01 | An | B01 |
| C02 | Bình | B01 |
| C03 | Chi | B02 |

- **Grain:** Mỗi dòng đại diện cho một khách hàng
- **Khóa chính (PK):** `customer_id`
- **Khóa ngoại (FK):** `branch_id` tham chiếu `w15_homework.branches(branch_id)`
- **Lý do nhóm cột:** Mỗi khách hàng chỉ có một tên hiện tại và thuộc đúng một chi nhánh quản lý. Khi An (`C01`) đổi tên, chỉ cần sửa đúng 1 dòng trong bảng này. Khi Bình (`C02`) đóng tài khoản `A103` ở bảng tài khoản, hồ sơ `C02 - Bình` ở bảng khách hàng vẫn được giữ nguyên

### Bảng 3: `w15_homework.accounts`

| account_id | account_type | customer_id |
|---|---|---|
| A101 | Thanh toán | C01 |
| A102 | Tiết kiệm | C01 |
| A103 | Thanh toán | C02 |
| A104 | Thanh toán | C03 |
| A105 | Tiết kiệm | C03 |

- **Grain:** Mỗi dòng đại diện cho một tài khoản ngân hàng
- **Khóa chính (PK):** `account_id`
- **Khóa ngoại (FK):** `customer_id` tham chiếu `w15_homework.customers(customer_id)`
- **Lý do nhóm cột:** Loại tài khoản gắn với từng tài khoản cụ thể và mỗi tài khoản thuộc về đúng một khách hàng thông qua `customer_id`, không lặp lại tên khách hàng hay tên chi nhánh

## 3. Sơ đồ ERD trên DBeaver

![Sơ đồ ERD schema w15_homework](./images/erd-w15-homework.jpg)

**Ghi chú về quan hệ một - nhiều:**
- `branches` (1) -> `customers` (0..N): một chi nhánh có thể chưa quản lý khách hàng nào hoặc quản lý nhiều khách hàng; mỗi khách hàng thuộc đúng một chi nhánh
- `customers` (1) -> `accounts` (0..N): một khách hàng có thể chưa mở tài khoản nào (như `C04 - Dung`) hoặc có nhiều tài khoản; mỗi tài khoản thuộc đúng một khách hàng

## 4. Thứ tự chạy SQL

1. Mở DBeaver kết nối vào database `dma_course` bằng user `dma`
2. Chạy script đầu vào `03-homework-input.sql` một lần để tạo bảng nguồn `w15_input.account_export` (5 dòng từ `A101` đến `A105`)
3. Chạy tuần tự [`homework.sql`](./homework.sql):
   - Kiểm tra kết nối và 5 dòng nguồn
   - Tạo schema `w15_homework` và 3 bảng `branches`, `customers`, `accounts`
   - Nạp dữ liệu từ `w15_input.account_export` sang 3 bảng mới
   - Chạy Q1, Q2, Q3 trên dữ liệu ban đầu
   - Chạy lệnh thêm khách hàng `C04 - Dung` rồi chạy Q4

## 5. Kết quả tự kiểm tra Q1 - Q4

- **Q1 (Khách hàng và chi nhánh quản lý):** trả về **3 dòng** (`C01 - An - Hà Nội`, `C02 - Bình - Hà Nội`, `C03 - Chi - Đà Nẵng`). Mỗi dòng đại diện cho **một khách hàng** kèm chi nhánh quản lý của khách đó
- **Q2 (Tài khoản và tên chủ tài khoản):** trả về **5 dòng** (`A101` đến `A105`). Mỗi dòng đại diện cho **một tài khoản** kèm tên chủ tài khoản
- **Q3 (Khôi phục bảng Excel ban đầu):** trả về **5 dòng**, đủ 6 cột theo đúng thứ tự (`account_id`, `account_type`, `customer_id`, `customer_name`, `branch_id`, `branch_name`), đối chiếu từng dòng khớp 100% với `w15_input.account_export`. Mỗi dòng đại diện cho **một tài khoản** kèm thông tin chủ tài khoản và chi nhánh quản lý
- **Q4 (Tất cả khách hàng sau khi thêm `C04 - Dung`):** trả về **6 dòng** (`C01` có 2 dòng, `C02` có 1 dòng, `C03` có 2 dòng, `C04` có 1 dòng). Mỗi dòng đại diện cho **một tài khoản của khách hàng, hoặc chính khách hàng đó nếu họ chưa mở tài khoản nào**
  - **Dung có xuất hiện không:** Có, vì dùng `LEFT JOIN` từ `customers` sang `accounts`
  - **Các cột tài khoản của Dung hiển thị gì:** Cả `account_id` và `account_type` đều là `NULL` vì Dung chưa mở tài khoản nào
  - **Vì sao số dòng kết quả (6 dòng) lớn hơn số khách hàng (4 người):** Vì quan hệ giữa `customers` và `accounts` là một - nhiều; những khách có 2 tài khoản như An (`C01`) và Chi (`C03`) sẽ tạo ra 2 dòng trong kết quả `JOIN`
