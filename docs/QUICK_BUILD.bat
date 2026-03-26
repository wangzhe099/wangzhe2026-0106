@echo off
cd /d c:\Users\Lenovo\CodeBuddy\Claw
echo Building Vue3 project...
call npm run build
echo.
if exist dist (
    echo Build successful!
    dir dist
) else (
    echo Build failed!
)
pause
