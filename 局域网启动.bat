@echo off
chcp 65001 > nul
echo =====================================================
echo   外贸口语训练营 - 局域网共享服务器
echo =====================================================
echo.

:: 获取本机IP地址
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /i "IPv4"') do (
    set IP=%%a
    goto :found
)
:found
set IP=%IP: =%

echo 正在启动服务器...
echo.
echo ✅ 服务器已启动！
echo.
echo 📱 同事访问地址：
echo    http://%IP%:8899
echo.
echo 🌐 本机访问地址：
echo    http://localhost:8899
echo.
echo ⚠️  请确保防火墙允许8899端口（或临时关闭防火墙）
echo 按 Ctrl+C 可停止服务器
echo =====================================================

cd /d "D:\优盖特客户数据\外贸口语培训小程序\飞书微应用"
python -m http.server 8899
pause
