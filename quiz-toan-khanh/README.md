# Quiz Toán

Bài thực hành CodeCombat (Game Development) của em **Đặng Vân Khánh (FX83932)**,
đã chuyển thành một dự án web chạy trong Visual Studio Code.

## Cấu trúc thư mục

```
quiz-toan-khanh/
├── index.html        Trang chính (khung HTML)
├── css/
│   └── style.css     Giao diện (CSS)
├── js/
│   └── script.js     Xử lý bấm chọn, nộp bài, làm lại (JavaScript + jQuery)
├── images/           Ảnh của quiz (SVG)
├── .vscode/
│   └── extensions.json   Gợi ý extension khi mở thư mục bằng VS Code
├── .gitignore
└── README.md
```

## Cách chạy

1. Mở VS Code, chọn **File > Open Folder** và mở thư mục `quiz-toan-khanh`.
2. Bấm chuột phải vào `index.html`, chọn **Open with Live Server**.
3. Trình duyệt tự mở trang quiz. Cần có Internet để tải thư viện jQuery.

## Những chỗ khác với bản trên CodeCombat

- Tách một khối code thành 3 file: HTML, CSS, JavaScript.
- Tự nạp jQuery (CodeCombat đã nạp sẵn, ở ngoài thì không có).
- Ảnh nội bộ `/file/db/thang.type/...` của CodeCombat không dùng được ở ngoài,
  đã thay bằng ảnh trong thư mục `images/`.
- Sửa lỗi bấm chọn: hàm `highlightSelected` trước đây chọn nhầm các đáp án
  khác thay vì đáp án vừa bấm.
- Thêm `<!DOCTYPE html>`, `lang="vi"`, `<title>`, `viewport` và kiểu cho nút bấm.

## Xem trang trên GitHub Pages

Sau khi đưa lên GitHub và bật Pages, trang chạy tại:
`https://<tên-tài-khoản-github>.github.io/quiz-toan-khanh/`
