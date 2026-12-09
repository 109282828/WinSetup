Write-Host "=== EXTREME BOOST ACTIVATED ===" -ForegroundColor Cyan

# 1. Максимальное питание процессора и GPU
powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMAX 100
powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMIN 100
powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR PERFBOOSTMODE 2
powercfg -setacvalueindex SCHEME_CURRENT SUB_SLEEP STANDBYIDLE 0
powercfg -setactive SCHEME_CURRENT

# 2. Отключение GameDVR и Xbox Game Bar
Set-ItemProperty -Path "HKCU:\System\GameConfigStore" -Name "GameDVR_Enabled" -Value 0
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR" -Name "AllowGameDVR" -Value 0
Get-AppxPackage *xboxapp* | Remove-AppxPackage -ErrorAction SilentlyContinue

# 3. Жесткое ускорение сети
netsh int tcp set global autotuninglevel=normal
netsh int tcp set global rss=enabled
netsh int tcp set global ecncapability=enabled
netsh int tcp set global timestamps=disabled
netsh int tcp set supplemental Internet congestionprovider=ctcp
ipconfig /flushdns

# 4. Отключение телеметрии
$services = @("DiagTrack", "SysMain", "MapsBroker", "RetailDemo", "dmwappushservice")
foreach ($svc in $services) {
    sc.exe config $svc start= disabled
    sc.exe stop $svc
}

# 5. Отключение визуальных эффектов (Максимальный FPS)
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" -Name "VisualFXSetting" -Value 2
Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "UserPreferencesMask" -Value ([byte[]](0x90,0x12,0x03,0x80,0x10,0x00,0x00,0x00))

# 6. Очистка памяти
Clear-RecycleBin -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue

Write-Host "=== BOOST COMPLETE. REBOOTING... ===" -ForegroundColor Green
