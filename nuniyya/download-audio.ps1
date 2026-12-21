# تنزيل صوتيات النونية بصوت طه الفهد (6 ملفات، نحو 147MB) إلى public\audio
# الاستعمال في PowerShell من داخل مجلد nuniyya:  .\download-audio.ps1
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force -Path "public\audio" | Out-Null
foreach ($i in "01","02","03","04","05","06") {
  $f = "public\audio\noneyah_$i.mp3"
  if ((Test-Path $f) -and ((Get-Item $f).Length -gt 0)) { Write-Host "موجود: $f"; continue }
  Write-Host "تنزيل noneyah_$i.mp3 ..."
  Invoke-WebRequest -Uri "https://archive.org/download/noneyah_06/noneyah_$i.mp3" -OutFile "$f.part"
  Move-Item "$f.part" $f -Force
}
Get-ChildItem public\audio
Write-Host "تم. الصوتيات في public\audio"
