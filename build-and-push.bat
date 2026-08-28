@echo off
REM Script để build và push Docker image lên GitHub Container Registry (GHCR) cho Windows

REM Cấu hình
set IMAGE_NAME=demo-ghcr
set VERSION=0.0.1-SNAPSHOT
set GITHUB_USERNAME=your-github-username
set GHCR_REGISTRY=ghcr.io

REM Full image name
set FULL_IMAGE_NAME=%GHCR_REGISTRY%/%GITHUB_USERNAME%/%IMAGE_NAME%:%VERSION%
set LATEST_IMAGE_NAME=%GHCR_REGISTRY%/%GITHUB_USERNAME%/%IMAGE_NAME%:latest

echo ==========================================
echo Building Docker image...
echo ==========================================

REM Build Docker image
docker build -t %FULL_IMAGE_NAME% -t %LATEST_IMAGE_NAME% .

if %ERRORLEVEL% EQU 0 (
    echo ==========================================
    echo Build thanh cong!
    echo Image: %FULL_IMAGE_NAME%
    echo ==========================================
) else (
    echo Build that bai!
    exit /b 1
)

echo.
echo ==========================================
echo Dang nhap vao GHCR...
echo ==========================================
echo Chay lenh sau de dang nhap (can GitHub Personal Access Token voi quyen write:packages^):
echo docker login %GHCR_REGISTRY% -u %GITHUB_USERNAME%
echo.
set /p REPLY="Da dang nhap xong? (y/n): "

if /i "%REPLY%"=="y" (
    echo ==========================================
    echo Pushing image len GHCR...
    echo ==========================================

    REM Push ca 2 tags
    docker push %FULL_IMAGE_NAME%
    docker push %LATEST_IMAGE_NAME%

    if %ERRORLEVEL% EQU 0 (
        echo ==========================================
        echo Push thanh cong!
        echo Image co the pull bang lenh:
        echo docker pull %FULL_IMAGE_NAME%
        echo hoac:
        echo docker pull %LATEST_IMAGE_NAME%
        echo ==========================================
    ) else (
        echo Push that bai!
        exit /b 1
    )
) else (
    echo Huy push image.
    exit /b 0
)
