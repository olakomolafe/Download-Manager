Set ws = CreateObject("WScript.Shell")
Set oShell = CreateObject("WScript.Shell")

startupFolder = oShell.SpecialFolders("Startup")
shortcutPath = startupFolder & "\OlasDownloadManager.lnk"

Set shortcut = ws.CreateShortcut(shortcutPath)
shortcut.TargetPath = oShell.ExpandEnvironmentStrings("%USERPROFILE%\OneDrive\Desktop\Ola2\ola\download-manager\start_server.bat")
shortcut.WorkingDirectory = oShell.ExpandEnvironmentStrings("%USERPROFILE%\OneDrive\Desktop\Ola2\ola\download-manager")
shortcut.WindowStyle = 0
shortcut.Description = "Ola's Download Manager"
shortcut.Save

WScript.Echo "Startup shortcut created!"
