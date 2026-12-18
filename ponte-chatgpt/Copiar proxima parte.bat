@echo off
rem Cada clique copia a proxima parte da mensagem para o ChatGPT. Depois da ultima, volta para a 1.
setlocal
set "D=%~dp0partes"
set N=1
if exist "%D%\proxima.txt" set /p N=<"%D%\proxima.txt"
if not exist "%D%\%N%.txt" set N=1
powershell -NoProfile -WindowStyle Hidden -Command "Get-Content -Raw -Encoding UTF8 '%D%\%N%.txt' | Set-Clipboard"
set /a M=N+1
if not exist "%D%\%M%.txt" set M=1
>"%D%\proxima.txt" echo %M%
powershell -NoProfile -WindowStyle Hidden -Command "Add-Type -AssemblyName PresentationFramework; [void][System.Windows.MessageBox]::Show('Parte %N% copiada. Cole no ChatGPT (Ctrl+V) e envie. Depois clique de novo aqui para a proxima.','Mensagem para o ChatGPT')"
