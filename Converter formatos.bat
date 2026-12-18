@echo off
setlocal EnableExtensions
title Converter video para todos os formatos
where ffmpeg >nul 2>nul
if errorlevel 1 (
  echo O ffmpeg nao foi encontrado. Instale com:  winget install Gyan.FFmpeg
  pause
  exit /b 1
)
if "%~1"=="" (
  echo Arraste um video exportado pelo estudio EM CIMA deste arquivo.
  echo Sai uma pasta com MP4 compativel, MP4 H.265, MOV, MKV, AVI, GIF de previa e MP3.
  pause
  exit /b 0
)
:proximo
if "%~1"=="" goto fim
set "IN=%~1"
set "NOME=%~n1"
set "OUT=%~dp1%~n1 - formatos"
if not exist "%OUT%" mkdir "%OUT%"
echo.
echo === %~nx1 ===
echo [1/7] MP4 compativel (H.264 + AAC, toca em qualquer lugar)...
ffmpeg -hide_banner -loglevel error -y -i "%IN%" -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -c:a aac -b:a 256k -movflags +faststart "%OUT%\%NOME% (compativel).mp4"
echo [2/7] MP4 H.265 (arquivo menor)...
ffmpeg -hide_banner -loglevel error -y -i "%IN%" -c:v libx265 -preset medium -crf 22 -pix_fmt yuv420p -tag:v hvc1 -c:a aac -b:a 256k -movflags +faststart "%OUT%\%NOME% (H265).mp4"
echo [3/7] MOV (editores como Premiere, DaVinci, iMovie)...
ffmpeg -hide_banner -loglevel error -y -i "%IN%" -c:v libx264 -preset medium -crf 16 -pix_fmt yuv420p -c:a aac -b:a 320k "%OUT%\%NOME%.mov"
echo [4/7] MKV...
ffmpeg -hide_banner -loglevel error -y -i "%IN%" -c copy "%OUT%\%NOME%.mkv"
echo [5/7] AVI...
ffmpeg -hide_banner -loglevel error -y -i "%IN%" -c:v mpeg4 -q:v 3 -pix_fmt yuv420p -c:a libmp3lame -b:a 320k "%OUT%\%NOME%.avi"
echo [6/7] GIF de previa (12 s, 480 px)...
ffmpeg -hide_banner -loglevel error -y -t 12 -i "%IN%" -vf "fps=15,scale=480:-1:flags=lanczos,split[a][b];[a]palettegen=max_colors=128[p];[b][p]paletteuse=dither=bayer" "%OUT%\%NOME% (previa).gif"
echo [7/7] MP3 (so o audio)...
ffmpeg -hide_banner -loglevel error -y -i "%IN%" -vn -c:a libmp3lame -b:a 320k "%OUT%\%NOME%.mp3"
shift
goto proximo
:fim
echo.
echo Pronto! Os arquivos estao na pasta "%OUT%".
if not defined SEM_ABRIR start "" "%OUT%"
if not defined SEM_ABRIR timeout /t 4 >nul
