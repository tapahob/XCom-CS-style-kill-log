@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || exit /b 1
if not exist "standard\xcom1\metadata.yml" goto wrong_folder
if not exist "SDL.dll" goto wrong_folder
if exist "user\options.cfg" if exist "play.bat" goto portable
start "" /D "%CD%" "%CD%\OpenXcom-KillLog.exe" -data "%CD%/" %*
exit /b
:portable
start "" /D "%CD%" "%CD%\OpenXcom-KillLog.exe" -data "%CD%/" -user "%CD%\user/" -cfg "%CD%\user/" %*
exit /b
:wrong_folder
echo Extract the classic Windows x64 package beside OpenXcom.exe and the standard folder.
pause
exit /b 1
