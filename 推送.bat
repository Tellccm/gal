@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo.
echo ============================================
echo   推送 Gal 资源到 https://github.com/Tellccm/gal
echo ============================================
echo.
echo [1/2] 登录 GitHub
echo       浏览器会弹出一个授权页面，点「Authorize」即可。
echo       如果没弹窗，把下面出现的网址复制到浏览器里打开。
echo.

call git credential-manager github login
if errorlevel 1 (
    echo.
    echo 登录失败或被取消。
    pause
    exit /b 1
)

echo.
echo [2/2] 推送 46 个文件（约 21 MB）...
echo.

git -c http.proxy=socks5h://127.0.0.1:10808 push -u origin main
if errorlevel 1 (
    echo.
    echo 推送失败。可能是网络问题，重试一次看看：
    echo   git -c http.proxy=socks5h://127.0.0.1:10808 push -u origin main
    pause
    exit /b 1
)

echo.
echo ============================================
echo   完成。地址：
echo   https://github.com/Tellccm/gal
echo   https://testingcf.jsdelivr.net/gh/Tellccm/gal@main/gal-block.html
echo ============================================
echo.
echo 把这个结果告诉助手，剩下的接线由它完成。
pause
