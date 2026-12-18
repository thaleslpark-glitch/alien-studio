@echo off
rem Monta o kit-visualizer.zip para anexar no ChatGPT, com o index.html e o gosto.json mais recentes.
setlocal
set "P=%~dp0"
set "K=%TEMP%\kit-visualizer"
if exist "%K%" rmdir /s /q "%K%"
mkdir "%K%\cenas" "%K%\transicoes"
copy /y "%P%..\index.html" "%K%\" >nul
copy /y "%P%CONTRATO.md" "%K%\" >nul
copy /y "%P%COMANDO.txt" "%K%\" >nul
copy /y "%P%..\cenas\*.glsl" "%K%\cenas\" >nul
copy /y "%P%transicoes-que-ja-existem.glsl" "%K%\transicoes\" >nul
if exist "%P%..\transicoes\*.glsl" copy /y "%P%..\transicoes\*.glsl" "%K%\transicoes\" >nul
if exist "%P%..\gosto.json" (copy /y "%P%..\gosto.json" "%K%\" >nul) else (echo {"pares":{},"cenas":{},"trans":{},"log":[]}> "%K%\gosto.json")
if exist "%P%..\combos.json" copy /y "%P%..\combos.json" "%K%\" >nul
powershell -NoProfile -WindowStyle Hidden -Command "Compress-Archive -Path '%K%\*' -DestinationPath '%P%kit-visualizer.zip' -Force"
rmdir /s /q "%K%"
echo Pronto: kit-visualizer.zip
if not defined SEM_ABRIR explorer /select,"%P%kit-visualizer.zip"
