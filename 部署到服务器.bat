@echo off
chcp 65001 >nul
title 外贸口语培训小程序 - 服务器部署工具
color 0A

echo ============================================================
echo   塑料物流包装外贸口语训练营 - 服务器部署工具
echo   版本: v1.3.0
echo ============================================================
echo.

:: 设置源目录
set "SOURCE_DIR=D:\优盖特客户数据\外贸口语培训小程序\飞书部署包"
set "ZIP_FILE=D:\优盖特客户数据\外贸口语培训小程序\oral-training-v1.3.0.zip"

echo [1/4] 正在检查部署文件...
if not exist "%SOURCE_DIR%" (
    echo [错误] 部署包目录不存在: %SOURCE_DIR%
    pause
    exit /b 1
)
echo [完成] 部署文件检查通过
echo.

echo [2/4] 正在打包部署文件...
if exist "%ZIP_FILE%" del "%ZIP_FILE%"

:: 使用PowerShell压缩文件
powershell -Command "Compress-Archive -Path '%SOURCE_DIR%\*' -DestinationPath '%ZIP_FILE%' -Force"

if not exist "%ZIP_FILE%" (
    echo [错误] 打包失败
    pause
    exit /b 1
)
echo [完成] 打包成功: %ZIP_FILE%
echo.

echo [3/4] 部署文件信息:
dir "%ZIP_FILE%" | findstr "oral-training"
echo.

echo [4/4] 部署说明:
echo ============================================================
echo  部署包已生成: oral-training-v1.3.0.zip
echo.
echo  请按以下步骤部署到服务器:
echo.
echo  1. 将压缩包上传到服务器网站目录
echo     例如: /var/www/html/oral-training/
echo.
echo  2. 解压文件到该目录
echo     unzip oral-training-v1.3.0.zip
echo.
echo  3. 确保可以通过HTTPS访问
echo     例如: https://your-domain.com/oral-training/
echo.
echo  4. 在飞书后台配置网页应用链接
echo     链接: https://your-domain.com/oral-training/pages/index/index.html
echo.
echo  详细步骤请参考:
echo  飞书网页应用部署方案.md
echo ============================================================
echo.

echo 是否打开部署包所在目录? (Y/N)
set /p open_dir=
if /i "%open_dir%"=="Y" (
    start explorer "D:\优盖特客户数据\外贸口语培训小程序"
)

echo.
echo 按任意键退出...
pause >nul
