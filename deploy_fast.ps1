$ErrorActionPreference = "Stop"

Write-Host "Đang tải Git Portable bằng thư viện cURL quốc tế..."
$url = "https://github.com/git-for-windows/git/releases/download/v2.44.0.windows.1/MinGit-2.44.0-64-bit.zip"
$zipPath = "$env:TEMP\mingit.zip"
$extractPath = "$env:USERPROFILE\MinGit"

if (!(Test-Path "$extractPath\cmd\git.exe")) {
    # Su dung curl.exe goc cua he dieu hanh de download sieu toc
    curl.exe -L -o $zipPath $url
    Expand-Archive -Path $zipPath -DestinationPath $extractPath -Force
}

$env:PATH = "$extractPath\cmd;" + $env:PATH

$userPath = [Environment]::GetEnvironmentVariable("PATH", "User")
if ($userPath -notmatch "MinGit\\cmd") {
    [Environment]::SetEnvironmentVariable("PATH", "$extractPath\cmd;" + $userPath, "User")
}

Write-Host "Cài đặt Git cấu hình cơ bản..."
git config --global init.defaultBranch main
git config --global user.name "AI Automated User"
git config --global user.email "user@automated.local"

Write-Host "Khởi tạo Kho lưu trữ..."
if (!(Test-Path .git)) {
    git init
    git add .
    git commit -m "Auto commit project"
    $repoName = (Get-Item .).Name
    Write-Host "Đang tạo và push lên GitHub repo: $repoName"
    gh repo create $repoName --public --source=. --remote=origin --push
} else {
    git add .
    git commit -m "Update project"
    git push -u origin main
}

Write-Host "Deploy lên Cloudflare..."
wrangler pages deploy . --project-name vn30
