#tag Module
Protected Module MSIBuilder
	#tag Method, Flags = &h1
		Protected Function SigncodePath() As String
		  // Locate osslsigncode - Apple Silicon Homebrew first, then Intel Homebrew.
		  Try
		    Var f As New FolderItem("/opt/homebrew/bin/osslsigncode", FolderItem.PathModes.Native)
		    If f <> Nil And f.Exists Then
		      Return f.NativePath
		    End If
		    
		    f = New FolderItem("/usr/local/bin/osslsigncode", FolderItem.PathModes.Native)
		    If f <> Nil And f.Exists Then
		      Return f.NativePath
		    End If
		  Catch e As RuntimeException
		    System.DebugLog("SigncodePath: " + e.Message)
		  End Try
		  
		  Return ""
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function WixlPath() As String
		  // Locate wixl (msitools) - Apple Silicon Homebrew first, then Intel Homebrew.
		  Try
		    Var f As New FolderItem("/opt/homebrew/bin/wixl", FolderItem.PathModes.Native)
		    If f <> Nil And f.Exists Then
		      Return f.NativePath
		    End If
		    
		    f = New FolderItem("/usr/local/bin/wixl", FolderItem.PathModes.Native)
		    If f <> Nil And f.Exists Then
		      Return f.NativePath
		    End If
		  Catch e As RuntimeException
		    System.DebugLog("WixlPath: " + e.Message)
		  End Try
		  
		  Return ""
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function QuoteArg(p As String) As String
		  // Wrap a path/value in single quotes, escaping any embedded single quotes,
		  // so it is safe to pass through /bin/sh via the Shell class.
		  Var escaped As String = p.ReplaceAll("'", "'\''")
		  Var quoted As String = "'" + escaped + "'"
		  Return quoted
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function RunShell(cmd As String, ByRef output As String, timeoutMS As Integer = 300000) As Integer
		  // Run a shell command synchronously, return its exit code, and pass
		  // stdout/stderr back through the output parameter.
		  Var sh As New Shell
		  sh.ExecuteMode = Shell.ExecuteModes.Synchronous
		  sh.TimeOut = timeoutMS
		  
		  Try
		    sh.Execute(cmd)
		  Catch e As RuntimeException
		    output = "Shell error: " + e.Message
		    Return -1
		  End Try
		  
		  output = sh.Result
		  Return sh.ExitCode
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function WritePasswordFile(pw As String) As FolderItem
		  // Write the certificate password to a private temporary file so it can be
		  // passed to osslsigncode with -readpass instead of on the command line,
		  // where any process could see it with ps. Returns Nil on failure.
		  // The caller must delete the file with RemoveFileQuietly when done.
		  Var f As FolderItem = SpecialFolder.Temporary.Child("winsigner_pw_" + NewGUID + ".txt")
		  Try
		    Var t As TextOutputStream = TextOutputStream.Create(f)
		    f.Permissions = &o600
		    t.Write(pw)
		    t.Close
		  Catch e As RuntimeException
		    System.DebugLog("WritePasswordFile: " + e.Message)
		    RemoveFileQuietly(f)
		    Return Nil
		  End Try
		  Return f
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Sub RemoveFileQuietly(f As FolderItem)
		  // Delete a temporary file if it exists, logging rather than raising errors.
		  If f = Nil Then
		    Return
		  End If
		  Try
		    If f.Exists Then
		      f.Remove
		    End If
		  Catch e As RuntimeException
		    System.DebugLog("RemoveFileQuietly: " + e.Message)
		  End Try
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function NewGUID() As String
		  // Generate an uppercase v4 UUID using the system uuidgen tool.
		  Var sh As New Shell
		  sh.ExecuteMode = Shell.ExecuteModes.Synchronous
		  
		  Try
		    sh.Execute("/usr/bin/uuidgen")
		  Catch e As RuntimeException
		    System.DebugLog("NewGUID: " + e.Message)
		    Return ""
		  End Try
		  
		  Var g As String = sh.Result.Trim
		  Return g
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function XMLEscape(s As String) As String
		  // Escape the five XML special characters for use in attribute values.
		  Var t As String = s
		  t = t.ReplaceAll("&", "&amp;")
		  t = t.ReplaceAll("<", "&lt;")
		  t = t.ReplaceAll(">", "&gt;")
		  Var quoteChar As String = Chr(34)
		  t = t.ReplaceAll(quoteChar, "&quot;")
		  t = t.ReplaceAll("'", "&apos;")
		  Return t
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function CleanKeyPart(s As String) As String
		  // Strip characters that are not safe in a Windows registry key path segment.
		  Var t As String = s
		  t = t.ReplaceAll("\", "")
		  t = t.ReplaceAll("/", "")
		  Var quoteChar As String = Chr(34)
		  t = t.ReplaceAll(quoteChar, "")
		  t = t.ReplaceAll("<", "")
		  t = t.ReplaceAll(">", "")
		  t = t.ReplaceAll("&", "and")
		  Return t
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function IsValidVersion(v As String) As Boolean
		  // MSI ProductVersion must be dotted numeric, e.g. 1.0.0 - accept 2 to 4 parts.
		  Var parts() As String = v.Split(".")
		  If parts.Count < 2 Or parts.Count > 4 Then
		    Return False
		  End If
		  
		  For Each part As String In parts
		    If part.Trim = "" Then
		      Return False
		    End If
		    Var lastIndex As Integer = part.Length - 1
		    For i As Integer = 0 To lastIndex
		      Var ch As String = part.Middle(i, 1)
		      If ch < "0" Or ch > "9" Then
		        Return False
		      End If
		    Next
		  Next
		  
		  Return True
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Sub ListExecutables(root As FolderItem, prefix As String, results() As String)
		  // Recursively collect the relative paths (using / separators) of all .exe
		  // files under root.
		  Try
		    For Each item As FolderItem In root.Children
		      Var itemName As String = item.Name
		      If Not itemName.BeginsWith(".") Then
		        If item.IsFolder Then
		          Var newPrefix As String = prefix + itemName + "/"
		          ListExecutables(item, newPrefix, results)
		        Else
		          Var lowerName As String = itemName.Lowercase
		          Var replaced As Boolean = IsReplacedBySignedCopy(root, itemName)
		          If lowerName.EndsWith(".exe") And Not replaced Then
		            Var rel As String = prefix + itemName
		            results.Add(rel)
		          End If
		        End If
		      End If
		    Next
		  Catch e As RuntimeException
		    System.DebugLog("ListExecutables: " + e.Message)
		  End Try
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function LoadManifest(root As FolderItem) As Dictionary
		  // Load msi_manifest.json from the app folder, creating stable GUIDs on
		  // first use. The manifest keeps the UpgradeCode and per-file Component
		  // GUIDs constant between builds so Windows upgrade logic works cleanly.
		  Var manifest As New Dictionary
		  Var comps As New Dictionary
		  manifest.Value("Components") = comps
		  
		  Try
		    Var f As FolderItem = root.Child("msi_manifest.json")
		    If f <> Nil And f.Exists Then
		      Var t As TextInputStream = TextInputStream.Open(f)
		      Var raw As String = t.ReadAll
		      t.Close
		      
		      Var parsed As Variant = ParseJSON(raw)
		      Var d As Dictionary = parsed
		      
		      If d.HasKey("UpgradeCode") Then
		        manifest.Value("UpgradeCode") = d.Value("UpgradeCode")
		      End If
		      If d.HasKey("ShortcutGUID") Then
		        manifest.Value("ShortcutGUID") = d.Value("ShortcutGUID")
		      End If
		      If d.HasKey("Components") Then
		        Var pc As Dictionary = d.Value("Components")
		        For Each key As Variant In pc.Keys
		          Var ks As String = key
		          Var vs As String = pc.Value(key)
		          comps.Value(ks) = vs
		        Next
		      End If
		    End If
		  Catch e As RuntimeException
		    System.DebugLog("LoadManifest: " + e.Message)
		  End Try
		  
		  If Not manifest.HasKey("UpgradeCode") Then
		    Var g As String = NewGUID
		    manifest.Value("UpgradeCode") = g
		  End If
		  If Not manifest.HasKey("ShortcutGUID") Then
		    Var g2 As String = NewGUID
		    manifest.Value("ShortcutGUID") = g2
		  End If
		  
		  Return manifest
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Sub SaveManifest(root As FolderItem, manifest As Dictionary)
		  // Persist the manifest (UpgradeCode + Component GUIDs) as JSON in the app folder.
		  Try
		    Var json As String = GenerateJSON(manifest)
		    Var f As FolderItem = root.Child("msi_manifest.json")
		    Var t As TextOutputStream = TextOutputStream.Create(f)
		    t.Write(json)
		    t.Close
		  Catch e As RuntimeException
		    System.DebugLog("SaveManifest: " + e.Message)
		  End Try
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub EmitDirectory(d As FolderItem, relPrefix As String, indent As String, ByRef xml As String, compRefs() As String, ByRef counter As Integer, comps As Dictionary, ByRef changed As Boolean)
		  // Recursively emit Directory/Component/File elements mirroring the folder
		  // tree. One Component per file, each with a stable GUID from the manifest.
		  Try
		    For Each item As FolderItem In d.Children
		      Var itemName As String = item.Name
		      Var skipIt As Boolean = False
		      If itemName.BeginsWith(".") Then
		        skipIt = True
		      End If
		      If itemName = "msi_manifest.json" Then
		        skipIt = True
		      End If
		      Var lowerName As String = itemName.Lowercase
		      If lowerName.EndsWith(".wxs") Or lowerName.EndsWith(".msi") Then
		        skipIt = True
		      End If
		      If Not item.IsFolder Then
		        Var replaced As Boolean = IsReplacedBySignedCopy(d, itemName)
		        If replaced Then
		          skipIt = True
		        End If
		      End If
		      
		      If Not skipIt Then
		        If item.IsFolder Then
		          counter = counter + 1
		          Var dirNum As String = counter.ToString
		          Var escDirName As String = XMLEscape(itemName)
		          xml = xml + indent + "<Directory Id=""D" + dirNum + """ Name=""" + escDirName + """>" + EndOfLine
		          Var newPrefix As String = relPrefix + itemName + "/"
		          Var newIndent As String = indent + "  "
		          EmitDirectory(item, newPrefix, newIndent, xml, compRefs, counter, comps, changed)
		          xml = xml + indent + "</Directory>" + EndOfLine
		        Else
		          counter = counter + 1
		          Var idNum As String = counter.ToString
		          Var compId As String = "C" + idNum
		          Var fileId As String = "F" + idNum
		          Var installName As String = InstalledName(d, itemName)
		          Var relPath As String = relPrefix + installName
		          Var guid As String
		          If comps.HasKey(relPath) Then
		            guid = comps.Value(relPath)
		          Else
		            guid = NewGUID
		            comps.Value(relPath) = guid
		            changed = True
		          End If
		          Var escFileName As String = XMLEscape(installName)
		          Var escSource As String = XMLEscape(item.NativePath)
		          xml = xml + indent + "<Component Id=""" + compId + """ Guid=""" + guid + """>" + EndOfLine
		          xml = xml + indent + "  <File Id=""" + fileId + """ Name=""" + escFileName + """ Source=""" + escSource + """ KeyPath=""yes""/>" + EndOfLine
		          xml = xml + indent + "</Component>" + EndOfLine
		          compRefs.Add(compId)
		        End If
		      End If
		    Next
		  Catch e As RuntimeException
		    System.DebugLog("EmitDirectory: " + e.Message)
		  End Try
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function GenerateWXS(root As FolderItem, mainExeRel As String, productName As String, version As String, manufacturer As String, manifest As Dictionary, ByRef changed As Boolean) As String
		  // Generate a complete WiX v3 source document for the app folder, suitable
		  // for compilation with wixl (msitools). Installs under Program Files with
		  // a Start-menu shortcut for the main executable and MajorUpgrade handling.
		  Var comps As Dictionary = manifest.Value("Components")
		  Var upgradeCode As String = manifest.Value("UpgradeCode")
		  Var shortcutGUID As String = manifest.Value("ShortcutGUID")
		  
		  Var escProduct As String = XMLEscape(productName)
		  Var escManufacturer As String = XMLEscape(manufacturer)
		  Var regManufacturer As String = CleanKeyPart(manufacturer)
		  Var regProduct As String = CleanKeyPart(productName)
		  
		  Var compRefs() As String
		  Var counter As Integer = 0
		  
		  // ---- Recursively emit the Component/File tree mirroring the app folder ----
		  Var body As String
		  EmitDirectory(root, "", "          ", body, compRefs, counter, comps, changed)
		  
		  // ---- Product/Package header: per-machine install, embedded cab, MajorUpgrade ----
		  Var xml As String
		  xml = "<?xml version=""1.0"" encoding=""utf-8""?>" + EndOfLine
		  xml = xml + "<Wix xmlns=""http://schemas.microsoft.com/wix/2006/wi"">" + EndOfLine
		  xml = xml + "  <Product Id=""*"" Name=""" + escProduct + """ Version=""" + version + """ Manufacturer=""" + escManufacturer + """ UpgradeCode=""" + upgradeCode + """ Language=""1033"">" + EndOfLine
		  xml = xml + "    <Package InstallerVersion=""200"" Compressed=""yes"" InstallScope=""perMachine"" Description=""" + escProduct + " Installer""/>" + EndOfLine
		  xml = xml + "    <MajorUpgrade DowngradeErrorMessage=""A newer version of " + escProduct + " is already installed.""/>" + EndOfLine
		  xml = xml + "    <Media Id=""1"" Cabinet=""app.cab"" EmbedCab=""yes""/>" + EndOfLine
		  // ---- Directory skeleton: Program Files and Start menu, app tree nested inside ----
		  xml = xml + "    <Directory Id=""TARGETDIR"" Name=""SourceDir"">" + EndOfLine
		  xml = xml + "      <Directory Id=""ProgramFiles64Folder"">" + EndOfLine
		  xml = xml + "        <Directory Id=""INSTALLDIR"" Name=""" + escProduct + """>" + EndOfLine
		  xml = xml + body
		  xml = xml + "        </Directory>" + EndOfLine
		  xml = xml + "      </Directory>" + EndOfLine
		  xml = xml + "      <Directory Id=""ProgramMenuFolder"">" + EndOfLine
		  xml = xml + "        <Directory Id=""AppMenuDir"" Name=""" + escProduct + """/>" + EndOfLine
		  xml = xml + "      </Directory>" + EndOfLine
		  xml = xml + "    </Directory>" + EndOfLine
		  
		  // ---- Start-menu shortcut; the HKCU registry value serves as its KeyPath ----
		  // The main exe may be App-signed.exe, installed as App.exe - point the shortcut there
		  Var relParts() As String = mainExeRel.Split("/")
		  Var lastIdx As Integer = relParts.LastIndex
		  Var exeFolder As FolderItem = root
		  For i As Integer = 0 To lastIdx - 1
		    exeFolder = exeFolder.Child(relParts(i))
		  Next
		  Var exeName As String = relParts(lastIdx)
		  Var exeInstalled As String = InstalledName(exeFolder, exeName)
		  relParts(lastIdx) = exeInstalled
		  Var installedRel As String = String.FromArray(relParts, "/")
		  Var winRel As String = installedRel.ReplaceAll("/", "\")
		  Var escWinRel As String = XMLEscape(winRel)
		  
		  xml = xml + "    <DirectoryRef Id=""AppMenuDir"">" + EndOfLine
		  xml = xml + "      <Component Id=""AppShortcut"" Guid=""" + shortcutGUID + """>" + EndOfLine
		  xml = xml + "        <Shortcut Id=""StartMenuShortcut"" Name=""" + escProduct + """ Target=""[INSTALLDIR]" + escWinRel + """ WorkingDirectory=""INSTALLDIR""/>" + EndOfLine
		  xml = xml + "        <RemoveFolder Id=""RemoveAppMenuDir"" On=""uninstall""/>" + EndOfLine
		  xml = xml + "        <RegistryValue Root=""HKCU"" Key=""Software\" + regManufacturer + "\" + regProduct + """ Name=""installed"" Type=""integer"" Value=""1"" KeyPath=""yes""/>" + EndOfLine
		  xml = xml + "      </Component>" + EndOfLine
		  xml = xml + "    </DirectoryRef>" + EndOfLine
		  
		  // ---- Single feature referencing every generated component ----
		  xml = xml + "    <Feature Id=""MainFeature"" Title=""" + escProduct + """ Level=""1"">" + EndOfLine
		  For Each ref As String In compRefs
		    xml = xml + "      <ComponentRef Id=""" + ref + """/>" + EndOfLine
		  Next
		  xml = xml + "      <ComponentRef Id=""AppShortcut""/>" + EndOfLine
		  xml = xml + "    </Feature>" + EndOfLine
		  xml = xml + "  </Product>" + EndOfLine
		  xml = xml + "</Wix>" + EndOfLine
		  
		  Return xml
		End Function
	#tag EndMethod


	#tag Method, Flags = &h1
		Protected Function BrewPath() As String
		  // Locate Homebrew - Apple Silicon first, then Intel.
		  Try
		    Var f As New FolderItem("/opt/homebrew/bin/brew", FolderItem.PathModes.Native)
		    If f <> Nil And f.Exists Then
		      Return f.NativePath
		    End If
		    
		    f = New FolderItem("/usr/local/bin/brew", FolderItem.PathModes.Native)
		    If f <> Nil And f.Exists Then
		      Return f.NativePath
		    End If
		  Catch e As RuntimeException
		    System.DebugLog("BrewPath: " + e.Message)
		  End Try
		  
		  Return ""
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function OfferBrewInstall(displayName As String, brewPackage As String) As Boolean
		  // Ask the user for permission, then install the package with Homebrew.
		  // Returns True if the install completed successfully.
		  Var brew As String = BrewPath
		  If brew.Trim = "" Then
		    Var noBrewMsg As String = displayName + " is not installed and Homebrew could not be found. Install Homebrew first, then run: brew install " + brewPackage
		    MessageBox(noBrewMsg)
		    Return False
		  End If
		  
		  Var d As New MessageDialog
		  d.Message = displayName + " is not installed."
		  d.Explanation = "Install it now with Homebrew (brew install " + brewPackage + ")? This may take a few minutes and the app will be unresponsive while it runs."
		  d.ActionButton.Caption = "Install"
		  d.CancelButton.Visible = True
		  Var btn As MessageDialogButton = d.ShowModal
		  If btn <> d.ActionButton Then
		    Return False
		  End If
		  
		  Var qBrew As String = QuoteArg(brew)
		  Var cmd As String = qBrew + " install " + brewPackage + " 2>&1"
		  Var out As String
		  Var code As Integer = RunShell(cmd, out, 900000)
		  System.DebugLog(out)
		  If code <> 0 Then
		    Var failMsg As String = "Homebrew installation failed. Run it manually in Terminal: brew install " + brewPackage
		    MessageBox(failMsg)
		    Return False
		  End If
		  
		  Return True
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function EnsureSigncode() As String
		  // Return the osslsigncode path, offering a Homebrew install if missing.
		  Var p As String = SigncodePath
		  If p.Trim <> "" Then
		    Return p
		  End If
		  
		  Var ok As Boolean = OfferBrewInstall("osslsigncode", "osslsigncode")
		  If Not ok Then
		    Return ""
		  End If
		  
		  p = SigncodePath
		  Return p
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Protected Function EnsureWixl() As String
		  // Return the wixl path, offering a Homebrew install of msitools if missing.
		  Var p As String = WixlPath
		  If p.Trim <> "" Then
		    Return p
		  End If
		  
		  Var ok As Boolean = OfferBrewInstall("wixl (msitools)", "msitools")
		  If Not ok Then
		    Return ""
		  End If
		  
		  p = WixlPath
		  Return p
		End Function
	#tag EndMethod



	#tag Method, Flags = &h21
		Private Function UnsignedTwinName(name As String) As String
		  // "App-signed.exe" -> "App.exe". Returns "" if the name does not end in -signed.exe.
		  Var lowerName As String = name.Lowercase
		  If Not lowerName.EndsWith("-signed.exe") Then
		    Return ""
		  End If
		  Var baseLen As Integer = name.Length - 11
		  Var basePart As String = name.Left(baseLen)
		  Return basePart + ".exe"
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function SignedTwinName(name As String) As String
		  // "App.exe" -> "App-signed.exe", the name the Sign button gives its output.
		  // Returns "" for anything that is not a plain .exe.
		  Var lowerName As String = name.Lowercase
		  If Not lowerName.EndsWith(".exe") Then
		    Return ""
		  End If
		  If lowerName.EndsWith("-signed.exe") Then
		    Return ""
		  End If
		  Var baseLen As Integer = name.Length - 4
		  Var basePart As String = name.Left(baseLen)
		  Return basePart + "-signed.exe"
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function IsReplacedBySignedCopy(folder As FolderItem, name As String) As Boolean
		  // True for App.exe when App-signed.exe sits next to it: the signed copy is
		  // packaged in its place, so the unsigned original is left out of the MSI.
		  Var twin As String = SignedTwinName(name)
		  If twin = "" Then
		    Return False
		  End If
		  Var f As FolderItem = folder.Child(twin)
		  If f <> Nil And f.Exists Then
		    Return True
		  End If
		  Return False
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function InstalledName(folder As FolderItem, name As String) As String
		  // The name a file gets on Windows: App-signed.exe is installed as App.exe
		  // when the unsigned App.exe sits next to it. Other files keep their name.
		  Var twin As String = UnsignedTwinName(name)
		  If twin = "" Then
		    Return name
		  End If
		  Var f As FolderItem = folder.Child(twin)
		  If f <> Nil And f.Exists Then
		    Return twin
		  End If
		  Return name
		End Function
	#tag EndMethod


	#tag Note, Name = How MSIBuilder Works
		
		Shared engine for the Create MSI window. The pipeline (driven by
		MSIWindow.btnBuild) is:
		
		1. Verify   - osslsigncode verify confirms the main .exe is code-signed.
		2. Generate - GenerateWXS walks the app folder and emits a WiX v3 source
		   document: one Component per file (stable GUID from msi_manifest.json),
		   a Directory tree mirroring the folder, a Start-menu shortcut, and
		   MajorUpgrade handling.
		3. Build    - wixl -a x64 compiles the .wxs into an MSI.
		4. Sign     - osslsigncode signs the MSI with the certificate details
		   from the main window, writing ProductName-Version-signed.msi.
		
		External tools are NOT bundled. SigncodePath / WixlPath / BrewPath look
		in the two Homebrew locations (/opt/homebrew/bin on Apple Silicon,
		/usr/local/bin on Intel); EnsureSigncode / EnsureWixl offer to run
		brew install when a tool is missing.
		
		Files made by the Sign button (App-signed.exe) are installed under the
		original name (App.exe), and the unsigned original beside them is left out.
		
		msi_manifest.json (saved in the app folder) preserves the UpgradeCode
		and per-file Component GUIDs between builds, so Windows treats a rebuilt
		MSI as an upgrade of the same product rather than a new one.
	#tag EndNote

End Module
#tag EndModule
