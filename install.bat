@echo off
echo Installing System Monitor Widget...
echo.

:: Request admin privileges
if not "%1"=="admin" (
    powershell -Command "Start-Process cmd -ArgumentList '/c cd /d \"%CD%\" && install.bat admin' -Verb RunAs"
    exit /b 0
)

:: Create installation directory
mkdir "C:\Program Files\monitoring" 2>nul
if not exist "C:\Program Files\monitoring" (
    echo Error: Failed to create installation directory.
    pause
    exit /b 1
)

:: Copy executable and all DLLs from build directory
echo Copying files...
xcopy /Y "build\Release\*.exe" "C:\Program Files\monitoring\"
xcopy /Y "build\Release\*.dll" "C:\Program Files\monitoring\"

:: Copy resources
mkdir "C:\Program Files\monitoring\resources" 2>nul
mkdir "C:\Program Files\monitoring\plugins\iconengines" 2>nul
mkdir "C:\Program Files\monitoring\plugins\imageformats" 2>nul
mkdir "C:\Program Files\monitoring\plugins\platforms" 2>nul
mkdir "C:\Program Files\monitoring\plugins\styles" 2>nul
copy /Y "build\Release\resources\styles.qss" "C:\Program Files\monitoring\resources"
@REM copy /Y "build\Release\resources\charging.png" "C:\Program Files\monitoring\resources"
@REM copy /Y "build\Release\resources\100.png" "C:\Program Files\monitoring\resources"
@REM copy /Y "build\Release\resources\75.png" "C:\Program Files\monitoring\resources"
@REM copy /Y "build\Release\resources\50.png" "C:\Program Files\monitoring\resources"
@REM copy /Y "build\Release\resources\25.png" "C:\Program Files\monitoring\resources"
xcopy /Y "build\Release\plugins\iconengines\*.dll" "C:\Program Files\monitoring\plugins\iconengines"
xcopy /Y "build\Release\plugins\imageformats\*.dll" "C:\Program Files\monitoring\plugins\imageformats"
xcopy /Y "build\Release\plugins\platforms\*.dll" "C:\Program Files\monitoring\plugins\platforms"
xcopy /Y "build\Release\plugins\styles\*.dll" "C:\Program Files\monitoring\plugins\styles"

:: Copy platforms directory if it exists
if exist "build\Release\platforms" (
    xcopy /Y /E "build\Release\platforms" "C:\Program Files\monitoring\platforms\"
)

:: Add to registry for startup
echo Adding to startup...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "monitoring" /t REG_SZ /d "C:\Program Files\monitoring\system-monitor-widget.exe" /f

echo.
echo Installation complete!
echo Launching System Monitor Widget...
echo.
start "" "C:\Program Files\monitoring\monitoring.exe"
exit /b 0