@echo off

rem Make dentned installation folders
rem Copyright (c) Davide Gironi, 2015

rem set destination path
setlocal
set "DESTPATH=Working\%~1"

rem Find the single framework output containing the application.
set "OUTPUTPATH="
set /a OUTPUTCOUNT=0
for /d %%F in ("%DESTPATH%\DentneD\*") do (
    if exist "%%~fF\DentneD.exe" (
        set "OUTPUTPATH=%%~fF"
        set /a OUTPUTCOUNT+=1
    )
)
if not "%OUTPUTCOUNT%"=="1" (
    echo Expected exactly one DentneD framework output; found %OUTPUTCOUNT%. 1>&2
    exit /b 1
)
if not exist "%OUTPUTPATH%\www\" (
    echo Missing website in "%OUTPUTPATH%\www". 1>&2
    exit /b 1
)

move "%OUTPUTPATH%" "%DESTPATH%\Bin" >nul || exit /b 1
if exist "%DESTPATH%\DentneD\README.md" move /y "%DESTPATH%\DentneD\README.md" "%DESTPATH%\Bin\README.md" >nul || exit /b 1
rmdir /s /q "%DESTPATH%\DentneD" || exit /b 1
move "%DESTPATH%\Bin\www" "%DESTPATH%\www" >nul || exit /b 1
mkdir "%DESTPATH%\DentneD" || exit /b 1
move "%DESTPATH%\Bin" "%DESTPATH%\DentneD\Bin" >nul || exit /b 1
move "%DESTPATH%\License" "%DESTPATH%\DentneD\Bin\" >nul || exit /b 1
move "%DESTPATH%\www" "%DESTPATH%\DentneD-www" >nul || exit /b 1
move "%DESTPATH%\_DBDump" "%DESTPATH%\Install\" >nul || exit /b 1
if not exist "%DESTPATH%\DentneD\Data" mkdir "%DESTPATH%\DentneD\Data" || exit /b 1
if not exist "%DESTPATH%\DentneD\Data\Attachments" mkdir "%DESTPATH%\DentneD\Data\Attachments" || exit /b 1
if not exist "%DESTPATH%\DentneD\Data\Datas" mkdir "%DESTPATH%\DentneD\Data\Datas" || exit /b 1
if not exist "%DESTPATH%\DentneD\Data\Invoices" mkdir "%DESTPATH%\DentneD\Data\Invoices" || exit /b 1
if not exist "%DESTPATH%\DentneD\Temp" mkdir "%DESTPATH%\DentneD\Temp" || exit /b 1

exit /b 0
