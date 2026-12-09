Write-Host "=== НАСТРОЙКА WINDOWS ===" -ForegroundColor Cyan

# 1. Темная тема
Set-ItemProperty -Path "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name "AppsUseLightTheme" -Value 0
Set-ItemProperty -Path "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name "SystemUsesLightTheme" -Value 0

# 2. Скачиваем и ставим обои
$url = "https://raw.githubusercontent.com/109282828/WinSetup/main/wallpaper.png"
$path = "C:\Users\sam\Pictures\Wallpapers\wallpaper.png"

mkdir C:\Users\sam\Pictures\Wallpapers -Force | Out-Null
Invoke-WebRequest -Uri $url -OutFile $path
Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name Wallpaper -Value $path
rundll32.exe user32.dll,UpdatePerUserSystemParameters

# 3. Ускорение (отключение телеметрии и GameDVR)
Set-ItemProperty -Path "HKCU:\System\GameConfigStore" -Name "GameDVR_Enabled" -Value 0
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR" -Name "AllowGameDVR" -Value 0
powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
sc config "DiagTrack" start= disabled

Write-Host "=== ГОТОВО! ПЕРЕЗАГРУЗИ ПК ===" -ForegroundColor Green
