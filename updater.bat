@echo off
setlocal
title Modusk - Git Updater

cd /d "%~dp0"

echo =====================================
echo          MODUSK GIT UPDATER
echo =====================================
echo.

set "GIT_EXE="

:: Search Desktop first
echo Searching Desktop for local Git installation...
if exist "%USERPROFILE%\Desktop" (
    for /d %%D in ("%USERPROFILE%\Desktop\*") do (
        if not defined GIT_EXE (
            echo %%~nxD | findstr /i "git" >nul
            if not errorlevel 1 (
                if exist "%%~fD\bin\git.exe" (
                    set "GIT_EXE=%%~fD\bin\git.exe"
                )
            )
        )
    )
)

:: Search Downloads if not found
if not defined GIT_EXE (
    echo Searching Downloads for local Git installation...
    if exist "%USERPROFILE%\Downloads" (
        for /d %%D in ("%USERPROFILE%\Downloads\*") do (
            if not defined GIT_EXE (
                echo %%~nxD | findstr /i "git" >nul
                if not errorlevel 1 (
                    if exist "%%~fD\bin\git.exe" (
                        set "GIT_EXE=%%~fD\bin\git.exe"
                    )
                )
            )
        )
    )
)

:: Fallback to PATH
if defined GIT_EXE (
    echo.
    echo Local Git found:
    echo %GIT_EXE%
) else (
    echo.
    echo No local Git installation found.
    echo Checking system PATH...

    where git >nul 2>&1
    if errorlevel 1 (
        echo ERROR: Git could not be found.
        echo Install portable Git or add Git to PATH.
        pause
        exit /b 1
    )

    set "GIT_EXE=git"
    echo Using Git from PATH.
)

:: Verify Git
echo.
"%GIT_EXE%" --version
if errorlevel 1 (
    echo ERROR: Git executable failed.
    pause
    exit /b 1
)

:: Check repository
if not exist ".git" (
    echo.
    echo ERROR: This folder is not a Git repository.
    pause
    exit /b 1
)

:: Check for changes
echo.
echo Checking for changes...

set "HAS_CHANGES="

for /f "delims=" %%A in ('"%GIT_EXE%" status --porcelain') do (
    set "HAS_CHANGES=1"
)

if errorlevel 1 (
    echo ERROR: Could not check Git status.
    pause
    exit /b 1
)

if not defined HAS_CHANGES (
    echo No changes detected.
    pause
    exit /b 0
)

"%GIT_EXE%" status --short

:: Ask for commit message
echo.
set /p "MESSAGE=Enter commit message: "

if not defined MESSAGE (
    echo ERROR: Commit message cannot be empty.
    pause
    exit /b 1
)

:: Stage changes
echo.
echo Staging changes...
"%GIT_EXE%" add -A

if errorlevel 1 (
    echo ERROR: Failed to stage changes.
    pause
    exit /b 1
)

:: Commit
echo.
echo Creating commit...
"%GIT_EXE%" commit -m "%MESSAGE%"

if errorlevel 1 (
    echo ERROR: Commit failed.
    pause
    exit /b 1
)

:: Push
echo.
echo Pushing to GitHub...
"%GIT_EXE%" push

if errorlevel 1 (
    echo.
    echo ERROR: Push failed.
    echo Your commit is still saved locally.
    pause
    exit /b 1
)

echo.
echo =====================================
echo       UPDATE SUCCESSFUL!
echo =====================================
pause