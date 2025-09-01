@echo off
setlocal

if "%1"=="" (
  echo Usage: publish-github.bat ^<github-username/repo^>
  echo Example: publish-github.bat kevinktg/jackim
  exit /b 1
)

set "REPO=%~1"
for /f "tokens=1,2 delims=/" %%a in ("%REPO%") do (
  set "GH_USER=%%a"
  set "GH_REPO=%%b"
)

where git >nul 2>&1
if errorlevel 1 (
  echo Error: git is not installed or not in PATH.
  exit /b 1
)

:: Initialize repo if not already
if not exist .git (
  echo Initializing new git repository...
  git init
  git checkout -b main
) else (
  for /f "delims=" %%b in ('git branch --show-current 2^>nul') do set CURBR=%%b
  if not "%CURBR%"=="main" (
    echo Switching to main branch...
    git checkout -B main
  )
)

:: Commit current content
git add -A
git commit -m "Initial publish" 2>nul || echo Nothing to commit, continuing...

:: Set remote
for /f "delims=" %%r in ('git remote') do set HAVE_REMOTE=1
if not defined HAVE_REMOTE (
  echo Adding remote origin: https://github.com/%REPO%.git
  git remote add origin https://github.com/%REPO%.git
) else (
  echo Remote already exists. Skipping add.
)

:: Push
echo Pushing to GitHub...
git push -u origin main
if errorlevel 1 (
  echo Push failed. Ensure you have access to %REPO% and credentials are set.
  exit /b 1
)

echo.
echo GitHub Pages will deploy via workflow on pushes to main.
echo Repository: https://github.com/%REPO%
echo Pages (after first deploy): https://%GH_USER%.github.io/%GH_REPO%

echo If Pages URL is different (org/user site), check repo Settings ^> Pages.
exit /b 0
