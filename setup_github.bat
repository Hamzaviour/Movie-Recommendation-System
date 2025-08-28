@echo off
setlocal enabledelayedexpansion

REM GitHub Setup Script for Movie Recommendation System (Windows)
REM Created by Hamza Younas | Elevvo Pathways

echo ================================
echo 🎬 Movie Recommendation System
echo GitHub Setup ^& Push Script
echo ================================
echo.

REM Check prerequisites
echo [INFO] Checking prerequisites...

REM Check if Git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Git is not installed. Please install Git first.
    pause
    exit /b 1
)

REM Check if we're in the right directory
if not exist "app.py" (
    echo [ERROR] Please run this script from the Movie Recommendation System directory.
    echo [ERROR] Make sure app.py and requirements.txt are present.
    pause
    exit /b 1
)

if not exist "requirements.txt" (
    echo [ERROR] Please run this script from the Movie Recommendation System directory.
    echo [ERROR] Make sure app.py and requirements.txt are present.
    pause
    exit /b 1
)

echo [SUCCESS] Prerequisites check passed

REM Get user input
echo.
echo [INFO] Gathering repository information...

set /p GITHUB_USERNAME="Enter your GitHub username: "
if "!GITHUB_USERNAME!"=="" (
    echo [ERROR] GitHub username cannot be empty
    pause
    exit /b 1
)

set /p REPO_NAME="Enter repository name (default: movie-recommendation-system): "
if "!REPO_NAME!"=="" (
    set REPO_NAME=movie-recommendation-system
)

set /p COMMIT_MESSAGE="Enter initial commit message (default: Adding): "
if "!COMMIT_MESSAGE!"=="" (
    set COMMIT_MESSAGE=Adding
)

REM Confirm details
echo.
echo [INFO] Repository Details:
echo   GitHub Username: !GITHUB_USERNAME!
echo   Repository Name: !REPO_NAME!
echo   Repository URL: https://github.com/!GITHUB_USERNAME!/!REPO_NAME!
echo   Commit Message: !COMMIT_MESSAGE!
echo.

set /p CONFIRM="Is this correct? (y/N): "
if /i not "!CONFIRM!"=="y" (
    echo [ERROR] Setup cancelled by user
    pause
    exit /b 1
)

REM Initialize Git repository
echo.
echo [INFO] Initializing Git repository...

if exist ".git" (
    echo [WARNING] Existing Git repository found. Removing...
    rmdir /s /q .git
)

git init
git branch -M main

echo [SUCCESS] Git repository initialized

REM Create .gitignore if it doesn't exist
if not exist ".gitignore" (
    echo [INFO] Creating .gitignore file...
    (
        echo # Streamlit secrets ^(contains API keys^)
        echo .streamlit/secrets.toml
        echo.
        echo # Python cache
        echo __pycache__/
        echo *.py[cod]
        echo *$py.class
        echo.
        echo # Virtual environment
        echo venv/
        echo env/
        echo ENV/
        echo movie_rec_env/
        echo.
        echo # IDE files
        echo .vscode/
        echo .idea/
        echo *.swp
        echo *.swo
        echo.
        echo # OS files
        echo .DS_Store
        echo Thumbs.db
        echo.
        echo # Logs
        echo *.log
        echo.
        echo # Temporary files
        echo *.tmp
        echo *.temp
        echo.
        echo # Jupyter Notebook checkpoints
        echo .ipynb_checkpoints/
    ) > .gitignore
    echo [SUCCESS] .gitignore created
) else (
    echo [INFO] .gitignore already exists
)

REM Create README.md if it doesn't exist
if not exist "README.md" (
    echo [INFO] Creating README.md...
    (
        echo # 🎬 Movie Recommendation System
        echo.
        echo A professional Machine Learning-powered movie recommendation system built with **Streamlit** and **scikit-learn**. Features multiple recommendation algorithms including Collaborative Filtering and Matrix Factorization with a beautiful, animated user interface.
        echo.
        echo ![Python]^(https://img.shields.io/badge/python-v3.8+-blue.svg^)
        echo ![Streamlit]^(https://img.shields.io/badge/streamlit-v1.28+-red.svg^)
        echo ![License]^(https://img.shields.io/badge/license-MIT-green.svg^)
        echo.
        echo ## ✨ Features
        echo.
        echo - **Multiple Recommendation Algorithms**:
        echo   - User-based Collaborative Filtering
        echo   - Item-based Collaborative Filtering  
        echo   - Matrix Factorization ^(SVD^)
        echo.
        echo - **Professional UI**:
        echo   - Animated gradient banners
        echo   - Movie posters from TMDB API
        echo   - Responsive grid layout
        echo   - Professional styling with custom themes
        echo.
        echo - **Interactive Features**:
        echo   - User selection ^(943 users available^)
        echo   - Adjustable recommendation count ^(5-20^)
        echo   - Real-time movie poster fetching
        echo   - User demographics display
        echo.
        echo ## 🚀 Quick Start
        echo.
        echo ### 1. Clone the Repository
        echo ```bash
        echo git clone https://github.com/!GITHUB_USERNAME!/!REPO_NAME!.git
        echo cd !REPO_NAME!
        echo ```
        echo.
        echo ### 2. Install Dependencies
        echo ```bash
        echo pip install -r requirements.txt
        echo ```
        echo.
        echo ### 3. Run the Application
        echo ```bash
        echo streamlit run app.py
        echo ```
        echo.
        echo ### 4. Open in Browser
        echo Navigate to `http://localhost:8501`
        echo.
        echo ## 👨‍💻 Author
        echo.
        echo **Hamza Younas**
        echo - GitHub: [@!GITHUB_USERNAME!]^(https://github.com/!GITHUB_USERNAME!^)
        echo - Organization: **Elevvo Pathways**
        echo.
        echo ---
        echo.
        echo ⭐ **Star this repository if you found it helpful!**
        echo.
        echo **Created with ❤️ by Hamza Younas ^| Elevvo Pathways**
    ) > README.md
    echo [SUCCESS] README.md created
) else (
    echo [INFO] README.md already exists
)

REM Stage and commit files
echo.
echo [INFO] Staging and committing files...

git add .
git commit -m "!COMMIT_MESSAGE!"

echo [SUCCESS] Files committed successfully

REM Add remote and push to GitHub
echo.
echo [INFO] Adding GitHub remote and pushing...

set REPO_URL=https://github.com/!GITHUB_USERNAME!/!REPO_NAME!.git
git remote add origin !REPO_URL!

echo [INFO] Pushing to GitHub...
echo [WARNING] You may need to enter your GitHub credentials

git push -u origin main

if %errorlevel% equ 0 (
    echo [SUCCESS] Successfully pushed to GitHub!
) else (
    echo [ERROR] Failed to push to GitHub
    echo [WARNING] Make sure:
    echo [WARNING] 1. The repository exists on GitHub: !REPO_URL!
    echo [WARNING] 2. You have write access to the repository
    echo [WARNING] 3. Your GitHub credentials are correct
    pause
    exit /b 1
)

REM Display completion message
echo.
echo 🎉 GitHub Setup Complete!
echo =========================
echo.
echo ✅ Repository Details:
echo    📁 Repository: https://github.com/!GITHUB_USERNAME!/!REPO_NAME!
echo    🌐 Clone URL: git clone https://github.com/!GITHUB_USERNAME!/!REPO_NAME!.git
echo.
echo 🚀 Next Steps:
echo    1. Visit your repository: https://github.com/!GITHUB_USERNAME!/!REPO_NAME!
echo    2. Deploy to Streamlit Cloud:
echo       • Go to https://share.streamlit.io
echo       • Connect this repository
echo       • Set main file: app.py
echo       • Add TMDB API key to secrets
echo.
echo 🎬 Your Movie Recommendation System is now on GitHub!
echo.
echo Created by Hamza Younas ^| Elevvo Pathways

pause
