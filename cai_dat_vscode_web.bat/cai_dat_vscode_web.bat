@echo off
setlocal EnableExtensions
title Cai dat VS Code cho lap trinh Web - HTML, CSS, JavaScript

echo ============================================================
echo   CAI DAT MAY HOC LAP TRINH WEB
echo   Visual Studio Code + Git + Extension + Cau hinh
echo ============================================================
echo.
echo File nay se lan luot:
echo   1. Cai Visual Studio Code, neu may chua co
echo   2. Cai Git, neu may chua co
echo   3. Cai cac extension cho HTML, CSS, JavaScript
echo   4. Cau hinh VS Code cho hoc Web
echo   5. Khai bao ten va email cho Git
echo   6. Tao thu muc Documents\Web de luu bai
echo.
echo Luu y: may can co Internet, mat khoang 5 den 10 phut.
echo Neu Windows hoi "Do you want to allow this app to make changes",
echo em bam Yes.
echo.
pause

rem ---------- Kiem tra winget ----------
where winget >nul 2>&1
if errorlevel 1 goto no_winget

rem ---------- 1. Visual Studio Code ----------
echo.
echo [1/6] Visual Studio Code
call :find_code
if defined CODE_CMD goto vscode_ok
echo Dang cai Visual Studio Code, vui long cho...
winget install -e --id Microsoft.VisualStudioCode --accept-package-agreements --accept-source-agreements --override "/SILENT /mergetasks=!runcode,addcontextmenufiles,addcontextmenufolders,addtopath"
call :find_code
if not defined CODE_CMD goto vscode_fail
:vscode_ok
echo OK: da co Visual Studio Code.

rem ---------- 2. Git ----------
echo.
echo [2/6] Git
call :find_git
if defined GIT_CMD goto git_ok
echo Dang cai Git, vui long cho...
winget install -e --id Git.Git --accept-package-agreements --accept-source-agreements
call :find_git
if not defined GIT_CMD goto git_fail
:git_ok
for %%I in ("%GIT_CMD%") do set "PATH=%%~dpI;%PATH%"
echo OK: da co Git.

rem ---------- 3. Extension ----------
echo.
echo [3/6] Cai extension cho VS Code
for %%E in (ritwickdey.LiveServer esbenp.prettier-vscode formulahendry.auto-rename-tag ecmel.vscode-html-css usernamehw.errorlens vscode-icons-team.vscode-icons) do (
  echo   - %%E
  call "%CODE_CMD%" --install-extension %%E --force >nul
)
echo OK: da cai xong extension.

rem ---------- 4. Cau hinh VS Code ----------
echo.
echo [4/6] Cau hinh VS Code
set "NEWSET=%TEMP%\vscode_settings_moi.json"
> "%NEWSET%" echo {
>>"%NEWSET%" echo   "editor.tabSize": 2,
>>"%NEWSET%" echo   "editor.insertSpaces": true,
>>"%NEWSET%" echo   "editor.detectIndentation": false,
>>"%NEWSET%" echo   "editor.fontSize": 16,
>>"%NEWSET%" echo   "editor.wordWrap": "on",
>>"%NEWSET%" echo   "editor.formatOnSave": true,
>>"%NEWSET%" echo   "editor.defaultFormatter": "esbenp.prettier-vscode",
>>"%NEWSET%" echo   "editor.minimap.enabled": false,
>>"%NEWSET%" echo   "editor.bracketPairColorization.enabled": true,
>>"%NEWSET%" echo   "editor.linkedEditing": true,
>>"%NEWSET%" echo   "files.autoSave": "afterDelay",
>>"%NEWSET%" echo   "files.autoSaveDelay": 1000,
>>"%NEWSET%" echo   "files.trimTrailingWhitespace": true,
>>"%NEWSET%" echo   "files.insertFinalNewline": true,
>>"%NEWSET%" echo   "workbench.iconTheme": "vscode-icons",
>>"%NEWSET%" echo   "liveServer.settings.donotShowInfoMsg": true,
>>"%NEWSET%" echo   "liveServer.settings.donotVerifyTags": true,
>>"%NEWSET%" echo   "git.confirmSync": false
>>"%NEWSET%" echo }

set "SETDIR=%APPDATA%\Code\User"
set "SETFILE=%SETDIR%\settings.json"
if not exist "%SETDIR%" mkdir "%SETDIR%"
if exist "%SETFILE%" goto settings_merge
copy /y "%NEWSET%" "%SETFILE%" >nul
echo OK: da tao file cau hinh VS Code.
goto settings_done

:settings_merge
copy /y "%SETFILE%" "%SETFILE%.bak" >nul
echo Da co cau hinh cu, em duoc sao luu tai settings.json.bak
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $new = Get-Content -Raw -LiteralPath '%NEWSET%' | ConvertFrom-Json; $old = Get-Content -Raw -LiteralPath '%SETFILE%' | ConvertFrom-Json; foreach ($p in $new.PSObject.Properties) { $old | Add-Member -NotePropertyName $p.Name -NotePropertyValue $p.Value -Force }; $old | ConvertTo-Json -Depth 10 | Set-Content -Encoding UTF8 -LiteralPath '%SETFILE%'; exit 0 } catch { exit 1 }"
if errorlevel 1 goto settings_manual
echo OK: da gop cau hinh moi vao cau hinh cu.
goto settings_done

:settings_manual
echo Khong gop tu dong duoc, file cau hinh cu van giu nguyen.
set "SETTINGS_MANUAL=1"

:settings_done

rem ---------- 5. Git ----------
echo.
echo [5/6] Khai bao ten va email cho Git
set "OLD_NAME="
set "OLD_EMAIL="
for /f "delims=" %%A in ('git config --global user.name 2^>nul') do set "OLD_NAME=%%A"
for /f "delims=" %%A in ('git config --global user.email 2^>nul') do set "OLD_EMAIL=%%A"
if defined OLD_NAME if defined OLD_EMAIL goto git_cfg_have
echo Nhap ten va email, nen dung email da dang ky tai khoan GitHub.
set "GIT_NAME="
set "GIT_EMAIL="
set /p GIT_NAME=Ho ten cua em, khong dau cung duoc:
set /p GIT_EMAIL=Email GitHub cua em:
if defined GIT_NAME git config --global user.name "%GIT_NAME%"
if defined GIT_EMAIL git config --global user.email "%GIT_EMAIL%"
goto git_cfg_done
:git_cfg_have
echo Git da co ten %OLD_NAME% va email %OLD_EMAIL%, giu nguyen.
:git_cfg_done
git config --global init.defaultBranch main
git config --global core.autocrlf true
echo OK: da cau hinh Git.

rem ---------- 6. Thu muc lam bai ----------
echo.
echo [6/6] Tao thu muc luu bai
set "DOCS="
for /f "usebackq delims=" %%D in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('MyDocuments')"`) do set "DOCS=%%D"
if not defined DOCS set "DOCS=%USERPROFILE%\Documents"
set "WEBDIR=%DOCS%\Web"
if not exist "%WEBDIR%" mkdir "%WEBDIR%"
if defined SETTINGS_MANUAL copy /y "%NEWSET%" "%WEBDIR%\settings_goi_y.json" >nul
echo OK: thu muc bai cua em la %WEBDIR%

echo.
echo ============================================================
echo   HOAN TAT
echo ============================================================
echo   Thu muc luu bai : %WEBDIR%
echo   Git             : da khai bao xong
echo   Extension       : Live Server, Prettier, Auto Rename Tag,
echo                     HTML CSS Support, Error Lens, vscode-icons
if defined SETTINGS_MANUAL echo   Luu y           : chua gop duoc cau hinh, xem file settings_goi_y.json trong thu muc Web
echo.
echo Buoc tiep theo: giai nen thu muc quiz-toan-khanh vao thu muc Web,
echo roi mo thu muc do bang VS Code.
echo.
echo Dang mo VS Code...
call "%CODE_CMD%" "%WEBDIR%"
echo.
pause
exit /b 0

rem ---------- Cac loi ----------
:no_winget
echo.
echo KHONG TIM THAY winget tren may nay.
echo Cach xu ly:
echo   - Cap nhat Windows, roi mo Microsoft Store va cap nhat App Installer
echo   - Hoac cai tay hai phan mem sau, roi chay lai file nay:
echo       Visual Studio Code : https://code.visualstudio.com
echo       Git                : https://git-scm.com/download/win
echo.
pause
exit /b 1

:vscode_fail
echo.
echo CHUA CAI DUOC Visual Studio Code.
echo Em tai ban cai tay tai https://code.visualstudio.com roi chay lai file nay.
echo.
pause
exit /b 1

:git_fail
echo.
echo CHUA CAI DUOC Git.
echo Em tai ban cai tay tai https://git-scm.com/download/win roi chay lai file nay.
echo.
pause
exit /b 1

rem ---------- Ham tim VS Code va Git ----------
:find_code
set "CODE_CMD="
if exist "%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd" set "CODE_CMD=%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd"
if not defined CODE_CMD if exist "%ProgramFiles%\Microsoft VS Code\bin\code.cmd" set "CODE_CMD=%ProgramFiles%\Microsoft VS Code\bin\code.cmd"
exit /b 0

:find_git
set "GIT_CMD="
if exist "%ProgramFiles%\Git\cmd\git.exe" set "GIT_CMD=%ProgramFiles%\Git\cmd\git.exe"
if not defined GIT_CMD if exist "%LOCALAPPDATA%\Programs\Git\cmd\git.exe" set "GIT_CMD=%LOCALAPPDATA%\Programs\Git\cmd\git.exe"
if not defined GIT_CMD for /f "delims=" %%G in ('where git 2^>nul') do set "GIT_CMD=%%G"
exit /b 0
