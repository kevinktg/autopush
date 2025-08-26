@echo off
setlocal enabledelayedexpansion

echo ========================================
echo Document & Research Repository Organizer
echo ========================================
echo.

:: Create directory structure if it doesn't exist
if not exist "audio" mkdir audio
if not exist "reports" mkdir reports
if not exist "documents" mkdir documents
if not exist "research" mkdir research

:: Counter for file numbering
set /a audio_count=1
set /a report_count=1
set /a doc_count=1
set /a research_count=1

echo Processing files...

:: Process all subdirectories (like migration-aus)
for /d %%d in (*) do (
    echo Processing folder: %%d
    
    :: Process audio files
    for %%f in ("%%d\*.mp3" "%%d\*.wav" "%%d\*.m4a" "%%d\*.aac" "%%d\*.flac") do (
        if exist "%%f" (
            set "new_name=audio_!audio_count!%%~xf"
            echo Moving: %%f -^> audio\!new_name!
            move "%%f" "audio\!new_name!" >nul
            set /a audio_count+=1
        )
    )
    
    :: Process HTML files (categorize by size)
    for %%f in ("%%d\*.html") do (
        if exist "%%f" (
            for %%A in ("%%f") do set size=%%~zA
            if !size! lss 10240 (
                set "new_name=email_!report_count!%%~xf"
                echo Moving: %%f -^> reports\!new_name! (email size)
            ) else (
                set "new_name=website_!report_count!%%~xf"
                echo Moving: %%f -^> reports\!new_name! (website size)
            )
            move "%%f" "reports\!new_name!" >nul
            set /a report_count+=1
        )
    )
    
    :: Process document files
    for %%f in ("%%d\*.pdf" "%%d\*.docx" "%%d\*.doc" "%%d\*.txt" "%%d\*.md") do (
        if exist "%%f" (
            set "new_name=document_!doc_count!%%~xf"
            echo Moving: %%f -^> documents\!new_name!
            move "%%f" "documents\!new_name!" >nul
            set /a doc_count+=1
        )
    )
    
    :: Process research files
    for %%f in ("%%d\*.png" "%%d\*.jpg" "%%d\*.jpeg" "%%d\*.gif" "%%d\*.svg" "%%d\*.csv" "%%d\*.json" "%%d\*.xml") do (
        if exist "%%f" (
            set "new_name=research_!research_count!%%~xf"
            echo Moving: %%f -^> research\!new_name!
            move "%%f" "research\!new_name!" >nul
            set /a research_count+=1
        )
    )
)

:: Also process files in root directory
echo Processing root directory files...

:: Audio files in root
for %%f in (*.mp3 *.wav *.m4a *.aac *.flac) do (
    if exist "%%f" (
        set "new_name=audio_!audio_count!%%~xf"
        echo Moving: %%f -^> audio\!new_name!
        move "%%f" "audio\!new_name!" >nul
        set /a audio_count+=1
    )
)

:: HTML files in root
for %%f in (*.html) do (
    if exist "%%f" (
        for %%A in ("%%f") do set size=%%~zA
        if !size! lss 10240 (
            set "new_name=email_!report_count!%%~xf"
            echo Moving: %%f -^> reports\!new_name! (email size)
        ) else (
            set "new_name=website_!report_count!%%~xf"
            echo Moving: %%f -^> reports\!new_name! (website size)
        )
        move "%%f" "reports\!new_name!" >nul
        set /a report_count+=1
    )
)

:: Document files in root
for %%f in (*.pdf *.docx *.doc *.txt *.md) do (
    if exist "%%f" (
        set "new_name=document_!doc_count!%%~xf"
        echo Moving: %%f -^> documents\!new_name!
        move "%%f" "documents\!new_name!" >nul
        set /a doc_count+=1
    )
)

:: Research files in root
for %%f in (*.png *.jpg *.jpeg *.gif *.svg *.csv *.json *.xml) do (
    if exist "%%f" (
        set "new_name=research_!research_count!%%~xf"
        echo Moving: %%f -^> research\!new_name!
        move "%%f" "research\!new_name!" >nul
        set /a research_count+=1
    )
)

:: Remove empty directories
for /d %%d in (*) do (
    dir "%%d" /b >nul 2>&1
    if errorlevel 1 (
        echo Removing empty directory: %%d
        rmdir "%%d"
    )
)

echo.
echo ========================================
echo Organization Complete!
echo ========================================
echo.
echo Files organized into:
echo - audio/     : %audio_count% files
echo - reports/   : %report_count% files  
echo - documents/ : %doc_count% files
echo - research/  : %research_count% files
echo.
echo Run 'git add . && git commit -m "Organize files"' to commit changes
pause
