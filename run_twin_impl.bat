@echo off
setlocal
set "VIVADO_BAT=E:\Xilinx\Vivado\2023.2\bin\vivado.bat"
if not exist "%VIVADO_BAT%" (
    echo [ERROR] Vivado 2023.2 was not found.
    pause
    exit /b 1
)
if not exist "%~dp0logs" mkdir "%~dp0logs"
call "%VIVADO_BAT%" -mode batch -source "%~dp0scripts\run_twin_impl.tcl" -log "%~dp0logs\twin_implementation.log" -journal "%~dp0logs\twin_implementation.jou"
set "RESULT=%ERRORLEVEL%"
if not "%~1"=="--no-pause" pause
exit /b %RESULT%
