# 简单截图方法（全屏截图）Set-ExecutionPolicy RemoteSigned -Scope Process -Force
Sleep 3
Add-Type -AssemblyName System.Windows.Forms
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$bitmap = New-Object System.Drawing.Bitmap $screen.Width, $screen.Height
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.CopyFromScreen(0, 0, 0, 0, $screen.Size)
$bitmap.Save("C:\Temp\fullscreen.png")
$graphics.Dispose()
$bitmap.Dispose()