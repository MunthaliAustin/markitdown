@echo off
set DIR=%~dp0

if "%~1"=="" (
    echo No file was dropped onto this script.
    echo Drag one or more files onto this icon to convert them.
    pause
    exit /b
)

:loop
if "%~1"=="" goto done
set NAME=%~n1
"%DIR%markitdown-env\Scripts\markitdown.exe" "%~1" -o "%DIR%output\%NAME%.md"
echo Converted: %~nx1 -^> %NAME%.md
shift
goto loop

:done
echo.
echo Done. Check the output folder.
pause
