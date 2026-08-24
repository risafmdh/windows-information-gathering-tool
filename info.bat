@echo off
setlocal EnableExtensions
title RAIZED CYBER - WINDOWS SECURITY AUDITOR
color 0A

:: Report location = same folder as this BAT file
set "REPORT_DIR=%~dp0Reports"

if not exist "%REPORT_DIR%" mkdir "%REPORT_DIR%"

:: Create timestamp
for /f "tokens=1-3 delims=/ " %%a in ("%date%") do (
    set "DD=%%a"
    set "MM=%%b"
    set "YYYY=%%c"
)

for /f "tokens=1-3 delims=:." %%a in ("%time%") do (
    set "HH=%%a"
    set "MIN=%%b"
    set "SEC=%%c"
)

set "REPORT=%REPORT_DIR%\Security_Audit_%YYYY%-%MM%-%DD%_%HH%-%MIN%-%SEC%.txt"

(
echo ============================================================
echo              RAIZED CYBER - SYSTEM AUDITOR
echo ============================================================
echo Authorized security assessment / system inventory only.
echo Report generated: %date% %time%
echo ============================================================
echo.

echo [1] SYSTEM INFORMATION
echo ------------------------------------------------------------
hostname
whoami
ver
systeminfo
echo.

echo [2] HARDWARE
echo ------------------------------------------------------------
wmic cpu get Name,NumberOfCores,NumberOfLogicalProcessors,MaxClockSpeed
wmic computersystem get Manufacturer,Model,TotalPhysicalMemory
wmic bios get Manufacturer,SMBIOSBIOSVersion,ReleaseDate
wmic diskdrive get Model,Size,InterfaceType
echo.

echo [3] DISK / STORAGE
echo ------------------------------------------------------------
wmic logicaldisk get DeviceID,FileSystem,FreeSpace,Size,VolumeName
echo.

echo [4] NETWORK CONFIGURATION
echo ------------------------------------------------------------
ipconfig /all
echo.

echo [5] NETWORK CONNECTIONS / LISTENING PORTS
echo ------------------------------------------------------------
netstat -ano
echo.

echo [6] RUNNING PROCESSES
echo ------------------------------------------------------------
tasklist /v
echo.

echo [7] RUNNING SERVICES
echo ------------------------------------------------------------
sc query type= service state= all
echo.

echo [8] LOCAL USER ACCOUNTS
echo ------------------------------------------------------------
net user
echo.

echo [9] LOCAL ADMINISTRATORS
echo ------------------------------------------------------------
net localgroup administrators
echo.

echo [10] GROUP MEMBERSHIPS
echo ------------------------------------------------------------
whoami /groups
echo.

echo [11] WINDOWS FIREWALL
echo ------------------------------------------------------------
netsh advfirewall show allprofiles
echo.

echo [12] WINDOWS DEFENDER STATUS
echo ------------------------------------------------------------
powershell -NoProfile -Command "Get-MpComputerStatus | Select-Object AntivirusEnabled,AntispywareEnabled,RealTimeProtectionEnabled,IoavProtectionEnabled,NISEnabled,AMServiceEnabled"
echo.

echo [13] WINDOWS UPDATE / HOTFIXES
echo ------------------------------------------------------------
wmic qfe get HotFixID,InstalledOn,Description
echo.

echo [14] STARTUP PROGRAMS
echo ------------------------------------------------------------
wmic startup get Caption,Command,Location,User
echo.

echo [15] SCHEDULED TASKS
echo ------------------------------------------------------------
schtasks /query /fo LIST
echo.

echo [16] SYSTEM ENVIRONMENT
echo ------------------------------------------------------------
whoami
echo COMPUTERNAME=%COMPUTERNAME%
echo USERNAME=%USERNAME%
echo USERPROFILE=%USERPROFILE%
echo.

echo [17] SYSTEM UPTIME
echo ------------------------------------------------------------
powershell -NoProfile -Command "(Get-Date) - (Get-CimInstance Win32_OperatingSystem).LastBootUpTime"
echo.

echo [18] USB DEVICES
echo ------------------------------------------------------------
powershell -NoProfile -Command "Get-PnpDevice -PresentOnly | Where-Object {$_.Class -eq 'USB'} | Select-Object Status,Class,FriendlyName"
echo.

echo [19] RECENT SECURITY EVENTS
echo ------------------------------------------------------------
powershell -NoProfile -Command "Get-WinEvent -FilterHashtable @{LogName='Security';Id=4624,4625} -MaxEvents 20 | Select-Object TimeCreated,Id,ProviderName"
echo.

echo ============================================================
echo                     AUDIT COMPLETE
echo ============================================================

) > "%REPORT%" 2>&1

echo.
echo ============================================================
echo              AUDIT COMPLETED SUCCESSFULLY
echo ============================================================
echo.
echo Report saved to:
echo %REPORT%
echo.
echo Reports folder:
echo %REPORT_DIR%
echo.
echo ============================================================

pause
endlocal