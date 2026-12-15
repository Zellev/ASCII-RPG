Set BGM = CreateObject("WMPlayer.OCX.7")
Set AMB = CreateObject("WMPlayer.OCX.7")
Set SFX = CreateObject("WMPlayer.OCX.7")
Set FSO = CreateObject("Scripting.FileSystemObject")
Set WMI = GetObject("winmgmts:\\.\root\cimv2")

' Resolve root GAME folder (one level above audio\)
audioDir = FSO.GetParentFolderName(WScript.ScriptFullName)
baseDir = FSO.GetParentFolderName(audioDir)

BGM.settings.setMode "loop", True
BGM.settings.volume = 20

AMB.settings.setMode "loop", True
AMB.settings.volume = 25

SFX.settings.setMode "loop", False
SFX.settings.volume = 45

currentTrack = ""
currentAmbient = ""
ctrlFile = baseDir & "\audio\state\now_playing.txt"
ambFile = baseDir & "\audio\state\ambient.txt"
sfxFile = baseDir & "\audio\state\sfx.txt"

WScript.Sleep 400
tick = 0

Do
    ' Check every ~1s if game terminal window is still open
    If tick Mod 10 = 0 Then
        Set Procs = WMI.ExecQuery("SELECT ProcessId FROM Win32_Process WHERE (Name='cmd.exe' OR Name='WindowsTerminal.exe') AND (CommandLine LIKE '%main.bat%' OR CommandLine LIKE '%ASCii-RPG%')")
        If Procs.Count = 0 Then Exit Do
    End If
    tick = tick + 1

    ' --- Channel 1: Main BGM (audiogm\*.wav) ---
    If FSO.FileExists(ctrlFile) Then
        targetTrack = ReadFirstLine(FSO, ctrlFile)
        If targetTrack <> currentTrack Then
            currentTrack = targetTrack
            BGM.Controls.stop
            If currentTrack <> "" Then
                trackPath = baseDir & "\audio\bgm\" & currentTrack
                If FSO.FileExists(trackPath) Then
                    BGM.URL = trackPath
                    BGM.Controls.play
                End If
            End If
        End If
    End If

    ' --- Channel 2: Ambient Loop (audiombient\*.wav) ---
    If FSO.FileExists(ambFile) Then
        targetAmbient = ReadFirstLine(FSO, ambFile)
        If targetAmbient <> currentAmbient Then
            currentAmbient = targetAmbient
            AMB.Controls.stop
            If currentAmbient <> "" Then
                ambPath = baseDir & "\audio\ambient\" & currentAmbient
                If FSO.FileExists(ambPath) Then
                    AMB.URL = ambPath
                    AMB.Controls.play
                End If
            End If
        End If
    End If

    ' --- Channel 3: One-Shot SFX (audio\sfx\*.wav) ---
    If FSO.FileExists(sfxFile) Then
        targetSfx = ReadFirstLine(FSO, sfxFile)
        If targetSfx <> "" Then
            ClearFile FSO, sfxFile
            sfxPath = baseDir & "\audio\sfx\" & targetSfx
            If FSO.FileExists(sfxPath) Then
                SFX.Controls.stop
                SFX.URL = sfxPath
                SFX.Controls.play
            End If
        End If
    End If

    WScript.Sleep 100
Loop

BGM.Controls.stop
AMB.Controls.stop
SFX.Controls.stop

Function ReadFirstLine(fsoObj, filePath)
    Dim result, f
    result = ""
    On Error Resume Next
    Set f = fsoObj.OpenTextFile(filePath, 1)
    If Err.Number = 0 Then
        If Not f.AtEndOfStream Then
            result = Trim(f.ReadLine)
        End If
        f.Close
    End If
    Err.Clear
    On Error GoTo 0
    ReadFirstLine = result
End Function

Sub ClearFile(fsoObj, filePath)
    Dim f
    On Error Resume Next
    Set f = fsoObj.OpenTextFile(filePath, 2, True)
    If Err.Number = 0 Then
        f.Write ""
        f.Close
    End If
    Err.Clear
    On Error GoTo 0
End Sub
