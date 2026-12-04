@echo off

echo Stopping Explorer...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 5 /nobreak >nul

echo Deleting icon cache...
attrib -h -s -r "%localappdata%\IconCache.db" >nul 2>&1
del /f /q "%localappdata%\IconCache.db" >nul 2>&1
del /f /q "%localappdata%\Microsoft\Windows\Explorer\iconcache*" >nul 2>&1

echo Deleting thumbnail cache...
del /f /q "%localappdata%\Microsoft\Windows\Explorer\thumbcache*" >nul 2>&1

echo Starting Explorer...
start explorer.exe

echo Done.
pause
