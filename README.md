# Hướng dẫn đưa web **Góc Học Tập** lên mạng (Miễn phí 100%)

Bộ file này gồm:
- `index.html`: Giao diện trang web (xem bài không cần đăng nhập + nút **Đăng nhập Admin** riêng).
- `config.js`: Nơi điền thông tin kết nối Supabase và đổi tiêu đề/môn học.
- `supabase_schema.sql`: Mã tạo bảng `posts` và khóa bảo mật chỉ cho phép duy nhất email Admin thêm/sửa/xóa.

---

## Bước 1: Tạo cơ sở dữ liệu miễn phí trên Supabase
1. Vào [https://supabase.com](https://supabase.com) → tạo tài khoản (miễn phí) → **New project**.
2. Mở mục **SQL Editor** → **New query** → dán toàn bộ nội dung file `supabase_schema.sql`.
3. Đổi tất cả 4 chỗ `YOUR_ADMIN_EMAIL@gmail.com` thành **email Admin của bạn** → bấm **Run**.
4. Khóa đăng ký tự do để không ai khác tạo tài khoản:
   - Vào **Authentication** → **Sign In / Providers** (hoặc **Settings** → **Auth**) → tắt **Allow new users to sign up**.
   - Vào **Authentication** → **Users** → **Add user** → **Create new user** → nhập **email Admin + mật khẩu** của bạn và bật **Auto Confirm User**.
5. Lấy thông tin kết nối ở mục **Project Settings** → **API Keys** (hoặc nút **Connect**):
   - **Project URL** (dạng `https://xxxx.supabase.co`)
   - **Publishable Key** (dạng `sb_publishable_...`)
   > ⚠️ **Không bao giờ** dán Secret Key (`sb_secret_...`) hay `service_role` key vào code web!

---

## Bước 2: Điền `config.js`
Mở `config.js` và thay 2 dòng:
```js
SUPABASE_URL: "https://xxxx.supabase.co",
SUPABASE_PUBLISHABLE_KEY: "sb_publishable_..."
```

---

## Bước 3: Đưa web lên mạng (chọn 1 trong 2 cách)

### Cách A: GitHub Pages (Dễ quản lý, link dạng `https://ten-cua-ban.github.io/goc-hoc-tap/`)
1. Đưa 2 file `index.html` và `config.js` lên một GitHub repository công khai.
2. Vào **Settings** → **Pages** → Source chọn nhánh `main` → `/ (root)` → **Save**.

### Cách B: Netlify Drop (Kéo thả không cần GitHub)
1. Vào [https://app.netlify.com/drop](https://app.netlify.com/drop).
2. Kéo thả cả thư mục `goc-hoc-tap` vào → nhận ngay link web công khai!
