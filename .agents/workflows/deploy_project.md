---
description: Quy trình hoàn thành dự án và tự động đẩy code lên GitHub cùng Cloudflare
---
Quy trình này hướng dẫn Antigravity cách xử lý khi người dùng yêu cầu "hoàn thành project" hoặc "đẩy code lên":

### 1. Đẩy mã nguồn lên GitHub (Kích hoạt tự động xuất bản qua Cloudflare Pages)
Thực thi khối lệnh sau để tạo repo hoặc cập nhật repo hiện tại:
// turbo
```powershell
if (!(Test-Path .git)) {
    git init
    git add .
    git commit -m "Lưu phiên bản hoàn thiện dự án"
    
    # Lấy tên thư mục hiện tại làm tên repo
    $repoName = (Get-Item .).Name
    gh repo create $repoName --public --source=. --remote=origin --push
} else {
    git add .
    git commit -m "Cập nhật dự án"
    git push -u origin main
}
```

### 2. Triển khai trực tiếp lên Cloudflare qua Wrangler (Wrangler CLI)
Đồng thời, thực thi lệnh sau để đẩy thẳng thư mục hiện tại lên mạng internet (Dự phòng cho Cách 1 hoặc dùng khi cần test nhanh).
// turbo
```powershell
# Sẽ yêu cầu tạo project Cloudflare nếu đẩy lần đầu
wrangler pages deploy .
```
