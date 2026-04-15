@echo off
echo ===================================================
echo NeonGrid - Setup and Initialization
echo ===================================================
echo.

:: Check if Java is installed
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java is not installed or not in your PATH!
    echo Please install Java 11 or higher to build and run this game.
    pause
    exit /b
)

:: Check if the Gradle wrapper exists, if not, download it
if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo [INFO] Gradle Wrapper missing. Downloading...
    mkdir gradle\wrapper 2>nul
    powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/gradle/gradle/master/gradlew' -OutFile 'gradlew'"
    powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/gradle/gradle/master/gradlew.bat' -OutFile 'gradlew.bat'"
    powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar'"
    powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.properties' -OutFile 'gradle\wrapper\gradle-wrapper.properties'"
)

echo [INFO] Downloading project dependencies and building the game (This might take a minute)...
call gradlew.bat build -x test

if %errorlevel% neq 0 (
    echo [ERROR] Build failed. Please check the logs above.
    pause
    exit /b
)

echo.
echo ===================================================
echo Setup Complete! 
echo All dependencies installed. You can now run the game.
echo ===================================================
pause
