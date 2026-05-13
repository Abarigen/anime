$source = "C:\Users\Administrator\Downloads\Telegram Desktop"
$destination = Join-Path $PSScriptRoot "..\public\assets"

New-Item -ItemType Directory -Force -Path $destination | Out-Null

Copy-Item -LiteralPath (Join-Path $source "IMG_3216.JPG") -Destination (Join-Path $destination "gojo-front.jpg") -Force
Copy-Item -LiteralPath (Join-Path $source "IMG_3215.PNG") -Destination (Join-Path $destination "gojo-back.png") -Force
Copy-Item -LiteralPath (Join-Path $source "IMG_3209.JPG") -Destination (Join-Path $destination "naruto-front.jpg") -Force
Copy-Item -LiteralPath (Join-Path $source "IMG_3210.JPG") -Destination (Join-Path $destination "naruto-back.jpg") -Force
Copy-Item -LiteralPath (Join-Path $source "IMG_3211.PNG") -Destination (Join-Path $destination "luffy-front.png") -Force
Copy-Item -LiteralPath (Join-Path $source "IMG_3212.PNG") -Destination (Join-Path $destination "luffy-back.png") -Force

Remove-Item -LiteralPath `
  (Join-Path $destination "gojo-back.jpg"), `
  (Join-Path $destination "luffy-front.jpg"), `
  (Join-Path $destination "luffy-back.jpg") `
  -Force -ErrorAction SilentlyContinue

Write-Host "Original assets copied to $destination"
