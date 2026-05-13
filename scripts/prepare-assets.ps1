$source = "C:\Users\Administrator\Downloads\Telegram Desktop"
$destination = Join-Path $PSScriptRoot "..\public\assets"

New-Item -ItemType Directory -Force -Path $destination | Out-Null

Add-Type -AssemblyName System.Drawing

function Save-WebJpeg($sourcePath, $destinationPath, $rotateType = "RotateNoneFlipNone", $crop = $null) {
  $image = [System.Drawing.Image]::FromFile($sourcePath)
  try {
    $image.RotateFlip([System.Drawing.RotateFlipType]::$rotateType)
    $maxSide = 1500.0
    $scale = [Math]::Min(1.0, $maxSide / [double]([Math]::Max($image.Width, $image.Height)))
    $width = [Math]::Max(1, [int][Math]::Round($image.Width * $scale))
    $height = [Math]::Max(1, [int][Math]::Round($image.Height * $scale))
    $resized = New-Object System.Drawing.Bitmap($width, $height)
    try {
      $graphics = [System.Drawing.Graphics]::FromImage($resized)
      try {
        $graphics.Clear([System.Drawing.Color]::White)
        $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
        $graphics.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
        $graphics.DrawImage($image, 0, 0, $width, $height)
      } finally {
        $graphics.Dispose()
      }

      if ($crop -ne $null) {
        $sourceBitmap = $resized
        $resized = New-Object System.Drawing.Bitmap($crop[2], $crop[3])
        $graphics = [System.Drawing.Graphics]::FromImage($resized)
        try {
          $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
          $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
          $graphics.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
          $graphics.DrawImage($sourceBitmap, (New-Object System.Drawing.Rectangle(0, 0, $crop[2], $crop[3])), (New-Object System.Drawing.Rectangle($crop[0], $crop[1], $crop[2], $crop[3])), [System.Drawing.GraphicsUnit]::Pixel)
        } finally {
          $graphics.Dispose()
          $sourceBitmap.Dispose()
        }
      }

      $codec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq "image/jpeg" }
      $parameters = New-Object System.Drawing.Imaging.EncoderParameters(1)
      $parameters.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter([System.Drawing.Imaging.Encoder]::Quality, 82L)
      $resized.Save($destinationPath, $codec, $parameters)
    } finally {
      $resized.Dispose()
    }
  } finally {
    $image.Dispose()
  }
}

Save-WebJpeg (Join-Path $source "IMG_3216.JPG") (Join-Path $destination "gojo-front.jpg") "Rotate90FlipNone" @(170, 505, 770, 470)
Save-WebJpeg (Join-Path $source "IMG_3215.PNG") (Join-Path $destination "gojo-back.jpg") "RotateNoneFlipNone" @(60, 540, 505, 330)
Save-WebJpeg (Join-Path $source "IMG_3209.JPG") (Join-Path $destination "naruto-front.jpg") "Rotate90FlipNone" @(35, 420, 1055, 585)
Save-WebJpeg (Join-Path $source "IMG_3210.JPG") (Join-Path $destination "naruto-back.jpg") "Rotate90FlipNone" @(155, 520, 835, 465)
Save-WebJpeg (Join-Path $source "IMG_3211.PNG") (Join-Path $destination "luffy-front.jpg") "RotateNoneFlipNone" @(85, 500, 480, 367)
Save-WebJpeg (Join-Path $source "IMG_3212.PNG") (Join-Path $destination "luffy-back.jpg") "RotateNoneFlipNone" @(70, 527, 427, 317)

Write-Host "Assets prepared in $destination"
