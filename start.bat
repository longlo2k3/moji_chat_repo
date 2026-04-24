@echo off
cls
echo =======================================================
echo        MOJI REALTIME CHAT APP - KHOI DONG DU AN
echo =======================================================
echo.
echo 1. Chay moi truong Web (Backend + Web Frontend)
echo 2. Chay moi truong Mobile (Backend + React Native)
echo.
echo =======================================================
set /p choice="Nhap lua chon cua ban (1 hoac 2): "

if "%choice%"=="1" (
    echo.
    echo 🚀 Dang khoi dong Web...
    npm run dev:web
) else if "%choice%"=="2" (
    echo.
    echo 📱 Dang khoi dong Mobile...
    npm run dev:mobile
) else (
    echo.
    echo ❌ Lua chon khong hop le. Vui long tat va mo lai.
    pause
)