@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Compilare client Windows WebView (fara server Go si fara config.txt)...
set CGO_ENABLED=1
go mod tidy
go build -ldflags="-H=windowsgui -s -w" -o HaimanaRadioClient.exe main.go
if errorlevel 1 (
    echo EROARE la compilare. Verifica daca ai Go + GCC/MinGW instalat.
    pause
    exit /b 1
)
echo GATA: HaimanaRadioClient.exe a fost creat.
pause
