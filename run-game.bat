@echo off
echo ===================================================
echo Starting NeonGrid
echo ===================================================

:: Check if the project is built
if not exist "build\classes\java\main" (
    echo [WARNING] Project doesn't seem to be built.
    echo Running setup first...
    call setup.bat
)

echo [INFO] Launching Fullscreen Client...
call gradlew.bat runClient1
