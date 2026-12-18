' Abre o estudio de video como um app, maximizado, sem barra do navegador e sem janela de console.
' Liga antes um servidor local escondido (servidor.py, so no proprio PC): o YouTube e a gravacao
' de video precisam dele. Sem Python, abre direto do disco (tudo funciona, menos tocar da internet).
' Usa o Chrome; se nao achar, usa o Edge (que ja vem no Windows).
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
pasta = fso.GetParentFolderName(WScript.ScriptFullName)
url = "file:///" & Replace(pasta, "\", "/") & "/index.html"

py = ""
For Each c In Array(sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Programs\Python\Python312\pythonw.exe", _
                    sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Programs\Python\Python313\pythonw.exe", _
                    sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Programs\Python\Python311\pythonw.exe")
  If py = "" And fso.FileExists(c) Then py = c
Next
If py = "" Then
  On Error Resume Next
  Set ex = sh.Exec("where pythonw")
  If Err.Number = 0 Then py = Trim(Split(ex.StdOut.ReadAll, vbCrLf)(0))
  On Error GoTo 0
End If
If py <> "" Then
  sh.Run """" & py & """ """ & pasta & "\servidor.py""", 0, False
  WScript.Sleep 900
  url = "http://127.0.0.1:8766/index.html"
End If

perfil = sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\alien_addiction_estudio"
args = " --app=""" & url & """ --start-maximized --autoplay-policy=no-user-gesture-required --user-data-dir=""" & perfil & """"

chrome = ""
For Each c In Array(sh.ExpandEnvironmentStrings("%ProgramFiles%") & "\Google\Chrome\Application\chrome.exe", _
                    sh.ExpandEnvironmentStrings("%ProgramFiles(x86)%") & "\Google\Chrome\Application\chrome.exe", _
                    sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Google\Chrome\Application\chrome.exe")
  If chrome = "" And fso.FileExists(c) Then chrome = c
Next

If chrome <> "" Then
  sh.Run """" & chrome & """" & args, 1, False
Else
  sh.Run "msedge" & args, 1, False
End If
