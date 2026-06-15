@echo off
set DIR=%~dp0
for %%f in ("%DIR%input\*.*") do (
    "%DIR%markitdown-env\Scripts\markitdown.exe" "%%f" -o "%DIR%output\%%~nf.md"
    echo Converted: %%~nxf -^> %%~nf.md
)
echo.
echo Done. Check the output folder.
pause
