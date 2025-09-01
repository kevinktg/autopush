@echo off
setlocal enabledelayedexpansion

set FORCE=0
if "%1"=="--force" set FORCE=1

if exist index.html (
  if not "%FORCE%"=="1" (
    echo index.html already exists. Use --force to overwrite.
    exit /b 0
  )
)

echo Creating dark-themed index.html ...
(
  echo ^<!DOCTYPE html^>
  echo ^<html lang="en"^>
  echo ^<head^>
  echo   ^<meta charset="UTF-8" /^>
  echo   ^<meta name="viewport" content="width=device-width, initial-scale=1" /^>
  echo   ^<title^>Research Portal^</title^>
  echo   ^<style^>
  echo     :root { --bg:#1a1a1a; --panel:#2d2d2d; --text:#e0e0e0; --accent:#4a9eff; --accent2:#50fa7b; }
  echo     *{box-sizing:border-box} body{margin:0;background:var(--bg);color:var(--text);font-family:system-ui,-apple-system,Segoe UI,Roboto,Arial,sans-serif}
  echo     header{padding:24px 20px;border-bottom:1px solid #3a3a3a;background:#121212;position:sticky;top:0}
  echo     h1{margin:0;font-size:20px;letter-spacing:.3px}
  echo     main{max-width:1000px;margin:20px auto;padding:0 16px}
  echo     .card{background:var(--panel);border:1px solid #3a3a3a;border-radius:12px;margin:16px 0;padding:16px}
  echo     a{color:var(--accent);text-decoration:none}
  echo     a:hover{text-decoration:underline}
  echo     ul{margin:8px 0 0 20px}
  echo     .tag{display:inline-block;background:#1f3a5a;border:1px solid #2e5f93;color:#b8d8ff;padding:2px 8px;border-radius:999px;font-size:12px;margin-left:8px}
  echo   ^</style^>
  echo ^</head^>
  echo ^<body^>
  echo   ^<header^>
  echo     ^<h1^>Research Portal ^<span class="tag"^>Dark^</span^>^</h1^>
  echo   ^</header^>
  echo   ^<main^>
  echo     ^<section class="card"^>
  echo       ^<h2^>Overview^</h2^>
  echo       ^<p^>Organized assets are available below. Audio autoplays when opened. HTML reports are split into email-sized and website-sized.^</p^>
  echo     ^</section^>
  echo     ^<section class="card"^>
  echo       ^<h2^>Audio^</h2^>
  echo       ^<ul^>
  echo         ^<li^>^<a href="audio/"^>audio/^</a^>^</li^>
  echo       ^</ul^>
  echo     ^</section^>
  echo     ^<section class="card"^>
  echo       ^<h2^>Reports^</h2^>
  echo       ^<ul^>
  echo         ^<li^>^<a href="reports/"^>reports/^</a^> (email_*.html, website_*.html)^</li^>
  echo       ^</ul^>
  echo     ^</section^>
  echo     ^<section class="card"^>
  echo       ^<h2^>Documents^</h2^>
  echo       ^<ul^>
  echo         ^<li^>^<a href="documents/"^>documents/^</a^>^</li^>
  echo       ^</ul^>
  echo     ^</section^>
  echo     ^<section class="card"^>
  echo       ^<h2^>Research^</h2^>
  echo       ^<ul^>
  echo         ^<li^>^<a href="research/"^>research/^</a^>^</li^>
  echo       ^</ul^>
  echo     ^</section^>
  echo   ^</main^>
  echo ^</body^>
  echo ^</html^>
) > index.html

echo Done. Open index.html to preview.
exit /b 0
