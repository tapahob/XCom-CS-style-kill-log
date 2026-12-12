@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || exit /b 1
set "KL_PROFILE=%CD%\XPiratez-HD-3D\user"
set "ENGINE=%CD%\XPiratez-HD-3D\bin\OpenXcom-KillLog.exe"
if not exist "%KL_PROFILE%\mods\Piratez\metadata.yml" goto wrong_folder
if not exist "%KL_PROFILE%\options.cfg" goto wrong_folder
if defined XPIRATEZ_HD_DATA goto launch
rem The combined installation links its Piratez mod to the existing HD game's user\mods.
for /f "delims=" %%D in ('powershell.exe -NoProfile -NonInteractive -Command "$link = Get-Item -LiteralPath ([IO.Path]::Combine($env:KL_PROFILE,'mods','Piratez')); if ($link.Target) { [IO.Path]::GetFullPath([IO.Path]::Combine($link.Target[0],'..','..','..')) }"') do set "XPIRATEZ_HD_DATA=%%D"
:launch
if not defined XPIRATEZ_HD_DATA goto missing_data
if not exist "%XPIRATEZ_HD_DATA%\standard\xcom1\metadata.yml" goto missing_data
start "" /D "%CD%\XPiratez-HD-3D" "%ENGINE%" -data "%XPIRATEZ_HD_DATA%/" -user "%KL_PROFILE%/" -cfg "%KL_PROFILE%/" %*
exit /b
:missing_data
echo Cannot find the XPiratez HD game data. Set XPIRATEZ_HD_DATA to the folder containing its standard and common folders.
pause
exit /b 1
:wrong_folder
echo Extract the HD package beside play-HD-3D.bat in a working combined OpenXcom3D and XPiratez HD installation.
pause
exit /b 1
