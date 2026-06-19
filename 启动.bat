@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ========================================
echo   在惊奇分享 · 本地服务器
echo   关闭弹出的小黑窗即可停止服务器
echo ========================================
start "jingqi-share server" cmd /k py -3.12 -m http.server 8123
timeout /t 2 >nul
start "" http://localhost:8123/
echo 已在浏览器打开 http://localhost:8123/
echo 若页面打不开，等一两秒后手动刷新即可。
