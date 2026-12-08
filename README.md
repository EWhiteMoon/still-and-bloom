# Still & Bloom

Không gian cá nhân: tài chính, ngân sách, ước mơ, lịch (có lịch âm Việt Nam), thói quen và mục tiêu năm.
Website tĩnh (không cần build) + Supabase (đăng nhập, database, đồng bộ) + Vercel (hosting).

## Cấu trúc
- `index.html` – toàn bộ ứng dụng
- `config.js` – URL và anon key của Supabase (khóa công khai, an toàn)
- `supabase/schema.sql` – bảng dữ liệu và Row Level Security
- `vercel.json` – header bảo mật

## Bước 1 – Supabase
1. Vào supabase.com, đăng ký, **New project** (chọn vùng gần Việt Nam, ví dụ Singapore), đặt mật khẩu database.
2. **SQL Editor → New query**, dán toàn bộ `supabase/schema.sql`, bấm **Run**.
3. **Project Settings → API**: chép **Project URL** và khóa **anon / publishable**. Không dùng `service_role`.
4. Mở `config.js`, điền hai giá trị này.

## Bước 2 – GitHub
1. Tạo repository mới trên github.com (có thể để Private).
2. Tải lên toàn bộ tệp trong thư mục này (nút **Add file → Upload files**), hoặc dùng git:
   `git init && git add . && git commit -m "Still & Bloom" && git branch -M main && git remote add origin <URL repo> && git push -u origin main`

## Bước 3 – Vercel
1. vercel.com → đăng nhập bằng GitHub → **Add New → Project** → chọn repo.
2. **Framework Preset: Other**, để trống Build Command và Output Directory → **Deploy**.
3. Có URL dạng `ten-du-an.vercel.app`. Mỗi lần push lên GitHub, Vercel tự deploy lại.

## Bước 4 – Hoàn tất đăng nhập
1. Supabase → **Authentication → URL Configuration**: đặt **Site URL** = URL Vercel của em, thêm URL đó vào **Redirect URLs**.
2. Mở website, **Đăng ký** (xác nhận email nếu Supabase yêu cầu), rồi đăng nhập.
3. Nhập lại dữ liệu từ Artifact: trong Artifact vào **Dữ liệu → Xuất JSON**; trên website vào **Dữ liệu → Nhập JSON**.

## Kiểm tra sau triển khai
Thêm một giao dịch → tải lại trang → đăng nhập trên điện thoại cùng tài khoản → dữ liệu phải xuất hiện.
Mục **Dữ liệu** hiển thị trạng thái lưu. Xuất JSON định kỳ để sao lưu.

## Ghi chú
- Dữ liệu chia nhỏ theo tháng (`tx_YYYY-MM`, `day_YYYY-MM`) nên dùng được nhiều năm.
- Hai thiết bị sửa cùng lúc: bản lưu sau thắng, theo từng tài liệu.
- Nhắc nhở chỉ hoạt động khi trang đang mở. Chưa có đồng bộ Google Calendar.
