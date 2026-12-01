@echo off
setlocal EnableExtensions
title Modusk - Git Updater
cd /d "%~dp0"

echo =====================================
echo          MODUSK GIT UPDATER
echo =====================================
echo.

:: Detect Git in PATH
where git.exe >nul 2>&1

if not errorlevel 1 (
    set "GIT=git"
) else (
    echo Git was not found in PATH.
    echo.

    :: Check for previously saved custom path
    if exist "git_path.txt" (
        set /p GIT=<git_path.txt
        if exist "%GIT%" goto git_found
    )

    echo Enter the full path to git.exe:
    set /p "GIT=> "

    if not exist "%GIT%" (
        echo.
        echo ERROR: git.exe was not found at that location.
        pause
        exit /b 1
    )

    echo %GIT%>git_path.txt
)

:git_found
echo Using Git: %GIT%
echo.

:: Check repository
if not exist ".git" (
    echo ERROR: This folder is not a Git repository.
    pause
    exit /b 1
)

:: Check for changes
"%GIT%" status --short

if errorlevel 1 (
    echo ERROR: Git status failed.
    pause
    exit /b 1
)

:: Detect changes
set "CHANGES="

for /f "delims=" %%i in ('"%GIT%" status --porcelain') do set "CHANGES=1"

if not defined CHANGES (
    echo.
    echo No changes detected.
    pause
    exit /b 0
)

echo.
set /p "MESSAGE=Enter commit message: "

if not defined MESSAGE (
    echo.
    echo ERROR: Commit message cannot be empty.
    pause
    exit /b 1
)

echo.
echo Staging changes...
"%GIT%" add -A

if errorlevel 1 (
    echo ERROR: Failed to stage changes.
    pause
    exit /b 1
)

echo Creating commit...
"%GIT%" commit -m "%MESSAGE%"

if errorlevel 1 (
    echo ERROR: Commit failed.
    pause
    exit /b 1
)

echo.
echo Pushing to GitHub...
"%GIT%" push

if errorlevel 1 (
    echo ERROR: Push failed. Your commit is saved locally.
    pause
    exit /b 1
)

echo.
echo =====================================
echo       UPDATE SUCCESSFUL!
echo =====================================
pause