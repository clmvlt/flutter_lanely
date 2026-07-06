Option Explicit

Dim AVD_NAME
AVD_NAME = "Pixel_7_API_35"

Dim shell, fso, sdkRoot, emulatorDir, emulatorExe
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

sdkRoot = ResolveSdkRoot(shell, fso)
If sdkRoot = "" Then
  Fail "Android SDK introuvable." & vbCrLf & _
       "Verifie ANDROID_SDK_ROOT / ANDROID_HOME ou %LOCALAPPDATA%\Android\Sdk."
End If

emulatorDir = fso.BuildPath(sdkRoot, "emulator")
emulatorExe = fso.BuildPath(emulatorDir, "emulator.exe")
If Not fso.FileExists(emulatorExe) Then
  Fail "emulator.exe introuvable." & vbCrLf & emulatorExe
End If

If Not AvdExists(shell, emulatorExe, AVD_NAME) Then
  Fail "AVD introuvable : " & AVD_NAME & vbCrLf & vbCrLf & _
       "AVD disponibles :" & vbCrLf & ListAvds(shell, emulatorExe)
End If

shell.CurrentDirectory = emulatorDir
shell.Run """" & emulatorExe & """ -avd " & AVD_NAME, 0, False

Function ResolveSdkRoot(sh, f)
  Dim candidates, i, p
  candidates = Array( _
    sh.ExpandEnvironmentStrings("%ANDROID_SDK_ROOT%"), _
    sh.ExpandEnvironmentStrings("%ANDROID_HOME%"), _
    f.BuildPath(sh.ExpandEnvironmentStrings("%LOCALAPPDATA%"), "Android\Sdk"))
  For i = 0 To UBound(candidates)
    p = candidates(i)
    If Len(p) > 0 And InStr(p, "%") = 0 Then
      If f.FolderExists(p) Then
        ResolveSdkRoot = p
        Exit Function
      End If
    End If
  Next
  ResolveSdkRoot = ""
End Function

Function ListAvds(sh, exe)
  Dim exec, out
  Set exec = sh.Exec("""" & exe & """ -list-avds")
  out = exec.StdOut.ReadAll()
  ListAvds = Trim(out)
End Function

Function AvdExists(sh, exe, name)
  Dim list, lines, i
  list = ListAvds(sh, exe)
  lines = Split(list, vbLf)
  For i = 0 To UBound(lines)
    If Trim(Replace(lines(i), vbCr, "")) = name Then
      AvdExists = True
      Exit Function
    End If
  Next
  AvdExists = False
End Function

Sub Fail(message)
  MsgBox message, vbExclamation, "Lancement emulateur"
  WScript.Quit 1
End Sub
