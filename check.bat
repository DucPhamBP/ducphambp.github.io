@echo off
rem Xem thu website tren may: bam dup file nay, trinh duyet se mo http://localhost:4000
rem Tat server: dong cua so nay (hoac Ctrl+C).
set "PATH=E:\Ruby33-x64\bin;E:\Ruby33-x64\msys64\ucrt64\bin;E:\Ruby33-x64\msys64\usr\bin;%PATH%"
cd /d "%~dp0"
start "" /b cmd /c "timeout /t 8 /nobreak >nul & start http://localhost:4000/"
bundle exec jekyll serve
pause
