# สร้างรูปด้วย OpenRouter (โมเดล gpt-image) — สำหรับ Windows (PowerShell)
# วิธีใช้:
#   powershell -ExecutionPolicy Bypass -File image-kit\gen-image.ps1 -Prompt "คำสั่งภาษาอังกฤษ" -Out images\web\my-hero.png -Size 1824x1024
# ตัวเลือก: -Size (กว้างxสูง หาร 16 ลงตัว, ค่าเริ่มต้น 1536x1536)  -Quality low|medium|high  -NoRef (ไม่ส่งรูปต้นแบบขวด)
# key อ่านจากไฟล์ .env บรรทัด OPENROUTER_API_KEY=...
param(
  [Parameter(Mandatory = $true)][string]$Prompt,
  [Parameter(Mandatory = $true)][string]$Out,
  [string]$Size = "1536x1536",
  [string]$Quality = "high",
  [switch]$NoRef
)
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$EnvFile = Join-Path $Root ".env"
$Key = $null
if (Test-Path $EnvFile) {
  foreach ($line in Get-Content $EnvFile -Encoding UTF8) {
    if ($line.Trim().StartsWith("OPENROUTER_API_KEY=")) { $Key = $line.Split("=", 2)[1].Trim().Trim('"') }
  }
}
if (-not $Key) { $Key = $env:OPENROUTER_API_KEY }
if (-not $Key) { Write-Error "ไม่พบ OPENROUTER_API_KEY ในไฟล์ .env"; exit 1 }

$Style = Get-Content (Join-Path $PSScriptRoot "style.txt") -Raw -Encoding UTF8
$Body = @{ model = "openai/gpt-image-2.6-sunburst"; prompt = "$Style`n$Prompt"; size = $Size; quality = $Quality; n = 1 }
if (-not $NoRef) {
  $RefBytes = [IO.File]::ReadAllBytes((Join-Path $Root "images\web\lineup.webp"))
  $Body.images = @("data:image/webp;base64," + [Convert]::ToBase64String($RefBytes))
}
$Json = $Body | ConvertTo-Json -Depth 5
$Sw = [Diagnostics.Stopwatch]::StartNew()
$Res = Invoke-RestMethod -Uri "https://openrouter.ai/api/v1/images" -Method Post `
  -Headers @{ Authorization = "Bearer $Key" } -ContentType "application/json; charset=utf-8" `
  -Body ([Text.Encoding]::UTF8.GetBytes($Json)) -TimeoutSec 300
$Item = $Res.data[0]
if ($Item.b64_json) { $Bytes = [Convert]::FromBase64String($Item.b64_json) }
else { $Bytes = (Invoke-WebRequest -Uri $Item.url -UseBasicParsing).Content }
$OutPath = if ([IO.Path]::IsPathRooted($Out)) { $Out } else { Join-Path (Get-Location) $Out }
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $OutPath) | Out-Null
[IO.File]::WriteAllBytes($OutPath, $Bytes)
$Cost = $Res.usage.cost
Write-Output ("บันทึกรูปที่ {0} ใช้เวลา {1:N0} วินาที{2}" -f $Out, $Sw.Elapsed.TotalSeconds, $(if ($Cost) { " ค่าใช้จ่าย {0:N3} ดอลลาร์" -f $Cost } else { "" }))
