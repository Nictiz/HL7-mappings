@echo off
setlocal EnableDelayedExpansion

set "fixtures=%~dp0..\versturen_kernset\fhir_instance"
set "output=%~dp0..\versturen_kernset\fhir_instance\fhir_json"

cd /d "%fixtures%"

REM Set FHIR version to STU3
fhir spec STU3

if errorlevel 1 (
    echo ERROR: Unable to set FHIR version to STU3.
    pause
    exit /b 1
)

REM Display active FHIR version
fhir spec

echo Converting FHIR XML fixtures to JSON...

for /R "%fixtures%" %%F in (*.xml) do (
    echo.
    echo Converting %%~fF

    REM Determine relative directory
    for %%D in ("%%~dpF.") do set "relative=%%~nxD"
	echo !relative!

    REM Create output directory
    set "target=%output%\!relative!"

    if not exist "!target!" mkdir "!target!"

    pushd "%%~dpF"

    fhir clear
    fhir push "%%~nxF"
    fhir save "!target!\%%~nF.json" --json --pretty

    popd
)

echo Conversion completed.

pause
endlocal