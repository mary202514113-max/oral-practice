@echo off
chcp 65001 >nul
title 塑料物流包装外贸口语训练营 - 启动器
color 0A

echo.
echo ╔════════════════════════════════════════════╗
echo ║   塑料物流包装外贸口语训练营启动器        ║
echo ║   Plastic Packaging Oral Training Launcher ║
echo ╚════════════════════════════════════════════╝
echo.

echo [信息] 正在启动外贸口语训练应用...
echo [提示] 首次使用请使用Chrome浏览器以确保最佳语音识别效果
echo.

REM 设置本地服务器端口
set PORT=8000
set APP_PATH="飞书微应用\training_app.html"

echo [1/4] 检查文件是否存在...
if exist %APP_PATH% (
    echo [✓] 找到应用文件: %APP_PATH%
) else (
    echo [✗] 错误: 找不到应用文件
    echo [提示] 请确保文件存在于: %APP_PATH%
    pause
    exit /b 1
)

echo [2/4] 检查浏览器...
REM 尝试使用默认浏览器打开
start "" %APP_PATH%

echo [3/4] 应用启动中...
echo.
echo ╔════════════════════════════════════════════╗
echo ║             应用功能说明                    ║
echo ╠════════════════════════════════════════════╣
echo ║ 1. 30天口语对话课程 (每天15分钟)            ║
echo ║ 2. 实时语音识别与AI对话                     ║
echo ║ 3. 塑料物流包装专业术语库                   ║
echo ║ 4. 外贸商务沟通技巧训练                     ║
echo ║ 5. 进度自动跟踪与本地保存                   ║
echo ╚════════════════════════════════════════════╝
echo.

echo [4/4] 使用说明:
echo.
echo 1. 首次使用需要授权麦克风权限
echo 2. 建议使用Chrome或Edge浏览器
echo 3. 每天完成15分钟训练
echo 4. 所有进度自动保存到浏览器本地
echo 5. 如需飞书部署，请参考"部署指南.md"
echo.

echo [成功] 应用已成功启动!
echo [时间] %date% %time%
echo.

choice /c YN /n /m "是否打开部署指南? (Y/N): "
if errorlevel 2 goto end
if errorlevel 1 goto open_guide

:open_guide
if exist "部署指南.md" (
    start "" "部署指南.md"
    echo [信息] 部署指南已打开
) else (
    echo [信息] 部署指南文件不存在
)

:end
echo.
echo ╔════════════════════════════════════════════╗
echo ║       感谢使用！05号龙虾博士出品           ║
echo ║   © 2026 优盖特塑胶科技 - 外贸培训部       ║
echo ╚════════════════════════════════════════════╝
echo.
pause