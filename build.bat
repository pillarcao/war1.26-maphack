@echo off
echo.
echo   [*] Compiling map.exe...
echo.
"C:\Users\balji\AppData\Local\Microsoft\WinGet\Packages\BrechtSanders.WinLibs.POSIX.UCRT_Microsoft.Winget.Source_8wekyb3d8bbwe\mingw64\bin\g++.exe" -o map.exe map.cpp -static -lkernel32 -lshell32
if %errorlevel%==0 (
    echo   [+] Build successful!
    echo.
    echo   Run: map.exe
) else (
    echo   [!] Build failed!
)
echo.
pause
