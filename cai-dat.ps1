# BỘ CÀI MÁY TRỢ LÝ VẬN HÀNH (Windows) - Hằng China, 04/12/2026
# Làm 1 lần: cài Git (nếu thiếu) -> lưu mã GitHub chị Hằng gửi -> tải bộ não team + kho xưởng web vào Documents.
# Không chứa mật khẩu hay mã nào. Mã chỉ nằm trên máy Linh.
$ErrorActionPreference = "Continue"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$CHU = "hangchinaaibusiness-svg"
$TK_TRO_LY = "tro-ly-hang-china"
function Buoc($n, $t) { Write-Host ""; Write-Host "=== BƯỚC $n. $t ===" -ForegroundColor Yellow }
function Ok($t) { Write-Host "  [OK] $t" -ForegroundColor Green }
function Loi($t) { Write-Host "  [LỖI] $t" -ForegroundColor Red }

Write-Host "BỘ CÀI MÁY TRỢ LÝ VẬN HÀNH - HẰNG CHINA" -ForegroundColor Cyan

Buoc 1 "Kiểm tra Git"
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "  Máy chưa có Git, đang cài (1-2 phút)..."
    winget install --id Git.Git -e --silent --accept-package-agreements --accept-source-agreements | Out-Null
    $env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [Environment]::GetEnvironmentVariable("Path", "User")
}
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Loi "Chưa cài được Git. Vào git-scm.com/download/win tải về cài, xong bấm lại file cai-dat.bat."
    exit 1
}
Ok (git --version)

Buoc 2 "Dán mã GitHub chị Hằng gửi"
Write-Host "  Bấm chuột phải để dán (chữ sẽ không hiện ra, bình thường), rồi bấm Enter."
$an = Read-Host "  Mã GitHub" -AsSecureString
$ma = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($an)).Trim()
if ($ma.Length -lt 20) { Loi "Mã quá ngắn, kiểm tra lại tin nhắn chị Hằng gửi."; exit 1 }
$fileMa = Join-Path $HOME ".git-credentials"
[IO.File]::WriteAllText($fileMa, "https://${TK_TRO_LY}:$ma@github.com`n", (New-Object System.Text.UTF8Encoding($false)))
git config --global --replace-all credential.helper ""
git config --global --add credential.helper store
$env:GIT_TERMINAL_PROMPT = "0"
$env:GCM_INTERACTIVE = "never"
git config --global user.name "Tro ly Hang China"
git config --global user.email "tro-ly-hang-china@users.noreply.github.com"
git config --global core.longpaths true
$thu = git ls-remote "https://github.com/$CHU/bo-nao-hang-china-team.git" 2>&1
if ($LASTEXITCODE -ne 0) {
    Loi "Mã không đúng hoặc đã hết hạn. Nhắn chị Hằng tạo mã mới rồi bấm lại cai-dat.bat."
    exit 1
}
Ok "Mã đúng, máy đã nhớ đăng nhập GitHub."

$docs = [Environment]::GetFolderPath("MyDocuments")
Set-Location $docs

Buoc 3 "Tải BỘ NÃO TEAM về Documents"
$nao = Join-Path $docs "bo-nao-hang-china-team"
if (Test-Path (Join-Path $nao ".git")) {
    git -C $nao pull --ff-only
    Ok "Đã có sẵn, vừa cập nhật bản mới nhất."
} else {
    git clone "https://github.com/$CHU/bo-nao-hang-china-team.git"
    if ($LASTEXITCODE -eq 0) { Ok "Đã tải xong: $nao" } else { Loi "Tải bộ não lỗi, chụp màn hình gửi chị Hằng." }
}

Buoc 4 "Tải KHO XƯỞNG WEB (nhánh linh)"
$xw = Join-Path $docs "xuong-web-hang-china"
if (Test-Path (Join-Path $xw ".git")) {
    git -C $xw pull --ff-only
    Ok "Đã có sẵn, vừa cập nhật."
} else {
    git clone -b linh "https://github.com/$CHU/xuong-web-hang-china.git" 2>&1 | Out-Host
    if ($LASTEXITCODE -eq 0) { Ok "Đã tải xong: $xw" }
    else { Loi "Chưa tải được. Mở Gmail Trợ lý, bấm Accept thư mời 'xuong-web-hang-china' của GitHub, rồi bấm lại cai-dat.bat." }
}

Write-Host ""
Write-Host "XONG! Giờ mở app Claude -> tab Code -> chọn thư mục bo-nao-hang-china-team trong Documents" -ForegroundColor Cyan
Write-Host "-> gõ:  /hmh-AIOS-linh-bat-dau-ngay" -ForegroundColor Cyan
