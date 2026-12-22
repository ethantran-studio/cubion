@AGENTS.md

## Ghi chú riêng cho Claude Code

- Trả lời chủ dự án bằng tiếng Việt, báo kết quả trước, câu đầy đủ.
- Quyết định thiết kế làm thay đổi chi phí hoặc ngoại hình (chọn linh kiện, kiểu vỏ…) thì hỏi bằng `AskUserQuestion`, đặt phương án khuyên dùng lên đầu. Chi tiết kỹ thuật có mặc định hợp lý thì tự quyết và nói rõ trong báo cáo.
- Xem preview bằng trình duyệt nhúng của Orca: bật server có `timeout`, `orca tab create --url http://127.0.0.1:8765/preview/`, kiểm bằng `orca eval --expression '...'` (các phần tử có `id` truy cập trực tiếp được, ví dụ `simRun.click()`), chụp bằng `orca screenshot`. Biến trong module script (`S`, `C`, `controls`) không truy cập được từ `eval`.
- Ảnh render trong `docs/images/` đọc trực tiếp bằng Read để tự kiểm tra trước khi báo cáo.
- Việc dò tìm trên web nhiều bước (ví dụ tìm file STEP của hãng) giao cho agent chạy nền, tải về `/tmp/`, không ghi vào repo.
