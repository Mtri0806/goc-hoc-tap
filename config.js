// Cấu hình trang web Góc Học Tập
// Sau khi tạo project trên Supabase (https://supabase.com),
// hãy dán Project URL và Publishable Key (sb_publishable_...) vào bên dưới.
// LƯU Ý BẢO MẬT: Chỉ dùng Publishable Key (hoặc legacy anon key).
// TUYỆT ĐỐI KHÔNG bao giờ dán Secret Key (sb_secret_...) hoặc service_role key vào file này!

window.APP_CONFIG = {
  // Tùy chỉnh giao diện trang web
  SITE_TITLE: "Góc Học Tập",
  BANNER_TITLE: "Tổng hợp bài tập & link Quizizz",
  BANNER_SUBTITLE: "Bấm vào nút \"Vào làm bài\" để bắt đầu ngay — không cần đăng nhập.",
  SUBJECTS: ["Toán", "Tiếng Anh", "Ngữ Văn", "Khoa Học", "Tin Học", "Khác"],

  // Thông tin kết nối Supabase (lấy ở: Project Settings -> API Keys / Data API)
  SUPABASE_URL: "https://mvdpqblgqdzjbprctudg.supabase.co",
  SUPABASE_PUBLISHABLE_KEY: "sb_publishable_EgIQmtTu1Y4ksav5De44Iw_NCEo0Twp"
};
