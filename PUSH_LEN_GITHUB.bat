@echo off
chcp 65001 >nul
title Day Device Tree ORANGEFOX (klimt) len GitHub
where git >nul 2>&1 || (echo [ERR] Chua cai Git! & pause & exit /b 1)
set /p REPO_URL=Dan link GitHub Repo (.git): 
if "%REPO_URL%"=="" exit /b 1
git init && git add -A && git commit -m "TLP Auto Device Tree" && git branch -M main
git remote remove origin 2>nul
git remote add origin "%REPO_URL%"
git push -u origin main --force
echo [OK] Da day len GitHub!
pause
