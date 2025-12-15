@echo off
echo.
echo Starting NEBULA Operating System...
echo.
if not exist os.img (
    echo ERROR: os.img not found!
    echo Run build.ps1 first!
    pause
    exit
)
qemu-system-i386 -fda os.img -boot a -m 32
echo.
echo Operating System Closed .
pause
