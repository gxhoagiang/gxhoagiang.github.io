// CẤU HÌNH KẾT NỐI SUPABASE — điền sau khi tạo dự án (xem docs/HUONG-DAN-QUAN-TRI.md, mục "Thiết lập Supabase").
//
// - SUPABASE_URL      : Project Settings → API → Project URL   (dạng https://xxxx.supabase.co)
// - SUPABASE_ANON_KEY : Project Settings → API → "anon" / "publishable" key
//
// KHÓA "anon" là khóa CÔNG KHAI, được thiết kế để đặt trong mã nguồn trình duyệt; an toàn nhờ Row Level Security.
// TUYỆT ĐỐI KHÔNG dán khóa "service_role" hoặc mật khẩu cơ sở dữ liệu vào bất kỳ file nào trong repository này.
export const SUPABASE_URL = "https://kdnshjjnljdhvdywjlez.supabase.co";
export const SUPABASE_ANON_KEY = "sb_publishable_Y1t_zMn9aAsR0ih2mh-0vg_sJw84TH4";   // khóa Publishable: công khai theo thiết kế

// Tự động báo GitHub dựng lại website sau khi xuất bản. Để false cho tới khi đã triển khai Edge Function "trigger-build".
export const TRIGGER_BUILD = false;   // đổi thành true SAU KHI triển khai Edge Function "trigger-build" (mục A6 trong hướng dẫn)
