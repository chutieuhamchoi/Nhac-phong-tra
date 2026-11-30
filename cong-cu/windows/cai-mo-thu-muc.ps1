# Cài một lần trên máy Windows của Ông chủ (không cần quyền quản trị).
# Sau khi cài, nút "📂 Mở thư mục" trên trang Nhạc Phòng Trà Studio mở thẳng
# thư mục video của bài trong File Explorer (G:\My Drive\Nhac_Phong_Tra\NPT-xxxx\video).
# Gỡ cài đặt: chạy lại file này với tham số -Go
param([switch]$Go)
$ErrorActionPreference = 'Stop'
$thuMuc = Join-Path $env:LOCALAPPDATA 'NhacPhongTra'
$script = Join-Path $thuMuc 'mo-thu-muc.ps1'
$khoa   = 'HKCU:\Software\Classes\nptmo'

if ($Go) {
  Remove-Item $khoa -Recurse -Force -ErrorAction SilentlyContinue
  Remove-Item $thuMuc -Recurse -Force -ErrorAction SilentlyContinue
  Write-Host 'Đã gỡ trình mở thư mục Nhạc Phòng Trà.'; return
}

New-Item -ItemType Directory -Force -Path $thuMuc | Out-Null
@'
param([string]$url)
# Chỉ nhận dạng nptmo:NPT-xxxx hoặc nptmo:NPT-xxxx/short-01.mp4 — không mở gì ngoài thư mục Nhac_Phong_Tra.
$v = [uri]::UnescapeDataString(($url -replace '^nptmo:/*', '')).Trim('/ ')
if ($v -notmatch '^(NPT-\d{4})(?:/([A-Za-z0-9._-]+\.(?:mp4|png|jpg|mp3)))?$') { exit 1 }
$ma = $Matches[1]; $tep = $Matches[2]
$goc = @('G:\My Drive\Nhac_Phong_Tra', 'G:\Drive của tôi\Nhac_Phong_Tra', (Join-Path $env:USERPROFILE 'My Drive\Nhac_Phong_Tra')) |
  Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (-not $goc) { Start-Process explorer.exe 'G:\'; exit 2 }
$dich = Join-Path $goc "$ma\video"
if (-not (Test-Path -LiteralPath $dich)) { $dich = Join-Path $goc $ma }
if (-not (Test-Path -LiteralPath $dich)) { $dich = $goc }
$f = if ($tep) { Join-Path $dich $tep }
if ($f -and (Test-Path -LiteralPath $f)) { Start-Process explorer.exe "/select,`"$f`"" }
else { Start-Process explorer.exe "`"$dich`"" }
'@ | Set-Content -LiteralPath $script -Encoding UTF8

New-Item -Path "$khoa\shell\open\command" -Force | Out-Null
Set-ItemProperty -Path $khoa -Name '(default)' -Value 'URL:Nhac Phong Tra - mo thu muc'
Set-ItemProperty -Path $khoa -Name 'URL Protocol' -Value ''
$lenh = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$script`" `"%1`""
Set-ItemProperty -Path "$khoa\shell\open\command" -Name '(default)' -Value $lenh
Write-Host 'Đã cài xong. Tải lại trang Nhạc Phòng Trà Studio rồi bấm "📂 Mở thư mục".'
Write-Host 'Lần đầu trình duyệt hỏi "Mở Windows PowerShell?" - tích "Luôn cho phép" rồi bấm Mở.'
