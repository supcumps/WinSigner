#tag DesktopWindow
Begin DesktopWindow MSIWindow
   Backdrop        =   0
   BackgroundColor =   &cFFF8CE00
   Composite       =   False
   DefaultLocation =   2
   FullScreen      =   False
   HasBackgroundColor=   True
   HasCloseButton  =   True
   HasFullScreenButton=   False
   HasMaximizeButton=   True
   HasMinimizeButton=   True
   HasTitleBar     =   True
   Height          =   540
   ImplicitInstance=   True
   MacProcID       =   0
   MaximumHeight   =   32000
   MaximumWidth    =   32000
   MenuBar         =   1324097535
   MenuBarVisible  =   False
   MinimumHeight   =   540
   MinimumWidth    =   640
   Resizeable      =   True
   Title           =   "Create MSI Installer"
   Type            =   0
   Visible         =   True
   Width           =   640
   Begin DesktopLabel lblFolder
      AllowAutoDeactivate=   True
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   20
      Index           =   -2147483648
      Italic          =   False
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      Multiline       =   False
      Scope           =   0
      Selectable      =   False
      TabIndex        =   0
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   "App folder:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   22
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopTextField txtFolder
      AllowAutoDeactivate=   True
      AllowFocusRing  =   True
      AllowSpellChecking=   False
      AllowTabs       =   False
      BackgroundColor =   &cFFFFFF
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Format          =   ""
      HasBorder       =   True
      Height          =   22
      Hint            =   "Folder containing the signed .exe and its files"
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Password        =   False
      ReadOnly        =   False
      Scope           =   0
      TabIndex        =   1
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   ""
      TextAlignment   =   0
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   20
      Transparent     =   False
      Underline       =   False
      ValidationMask  =   ""
      Visible         =   True
      Width           =   360
   End
   Begin DesktopButton btnBrowseFolder
      AllowAutoDeactivate=   True
      Bold            =   False
      Cancel          =   False
      Caption         =   "Choose…"
      Default         =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   24
      Index           =   -2147483648
      Italic          =   False
      Left            =   530
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   False
      LockRight       =   True
      LockTop         =   True
      MacButtonStyle  =   0
      Scope           =   0
      TabIndex        =   2
      TabPanelIndex   =   0
      TabStop         =   True
      Tooltip         =   "Choose the folder containing the application to package"
      Top             =   19
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   90
   End
   Begin DesktopLabel lblMainExe
      AllowAutoDeactivate=   True
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   20
      Index           =   -2147483648
      Italic          =   False
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      Multiline       =   False
      Scope           =   0
      Selectable      =   False
      TabIndex        =   3
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   "Main executable:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   56
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopPopupMenu popMainExe
      AllowAutoDeactivate=   True
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   20
      Index           =   -2147483648
      InitialValue    =   ""
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      Scope           =   0
      SelectedRowIndex=   -1
      TabIndex        =   4
      TabPanelIndex   =   0
      TabStop         =   True
      Tooltip         =   "The .exe that gets the Start-menu shortcut and must be signed"
      Top             =   54
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   360
   End
   Begin DesktopLabel lblProduct
      AllowAutoDeactivate=   True
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   20
      Index           =   -2147483648
      Italic          =   False
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      Multiline       =   False
      Scope           =   0
      Selectable      =   False
      TabIndex        =   5
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   "Product name:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   90
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopTextField txtProduct
      AllowAutoDeactivate=   True
      AllowFocusRing  =   True
      AllowSpellChecking=   False
      AllowTabs       =   False
      BackgroundColor =   &cFFFFFF
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Format          =   ""
      HasBorder       =   True
      Height          =   22
      Hint            =   "Shown in Programs and Features, e.g. HeartWork Analysis"
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Password        =   False
      ReadOnly        =   False
      Scope           =   0
      TabIndex        =   6
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   ""
      TextAlignment   =   0
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   88
      Transparent     =   False
      Underline       =   False
      ValidationMask  =   ""
      Visible         =   True
      Width           =   360
   End
   Begin DesktopLabel lblVersion
      AllowAutoDeactivate=   True
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   20
      Index           =   -2147483648
      Italic          =   False
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      Multiline       =   False
      Scope           =   0
      Selectable      =   False
      TabIndex        =   7
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   "Version:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   124
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopTextField txtVersion
      AllowAutoDeactivate=   True
      AllowFocusRing  =   True
      AllowSpellChecking=   False
      AllowTabs       =   False
      BackgroundColor =   &cFFFFFF
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Format          =   ""
      HasBorder       =   True
      Height          =   22
      Hint            =   "e.g. 1.0.0"
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Password        =   False
      ReadOnly        =   False
      Scope           =   0
      TabIndex        =   8
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   ""
      TextAlignment   =   0
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   122
      Transparent     =   False
      Underline       =   False
      ValidationMask  =   ""
      Visible         =   True
      Width           =   120
   End
   Begin DesktopLabel lblManufacturer
      AllowAutoDeactivate=   True
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   20
      Index           =   -2147483648
      Italic          =   False
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      Multiline       =   False
      Scope           =   0
      Selectable      =   False
      TabIndex        =   9
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   "Manufacturer:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   158
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopTextField txtManufacturer
      AllowAutoDeactivate=   True
      AllowFocusRing  =   True
      AllowSpellChecking=   False
      AllowTabs       =   False
      BackgroundColor =   &cFFFFFF
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Format          =   ""
      HasBorder       =   True
      Height          =   22
      Hint            =   "e.g. JHL Consultants"
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Password        =   False
      ReadOnly        =   False
      Scope           =   0
      TabIndex        =   10
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   ""
      TextAlignment   =   0
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   156
      Transparent     =   False
      Underline       =   False
      ValidationMask  =   ""
      Visible         =   True
      Width           =   360
   End
   Begin DesktopButton btnBuild
      AllowAutoDeactivate=   True
      Bold            =   False
      Cancel          =   False
      Caption         =   "Verify and Build MSI"
      Default         =   True
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   24
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      MacButtonStyle  =   0
      Scope           =   0
      TabIndex        =   11
      TabPanelIndex   =   0
      TabStop         =   True
      Tooltip         =   "Verify the .exe signature, build the MSI with wixl, then sign it"
      Top             =   196
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   170
   End
   Begin DesktopTextArea txtLog
      AllowAutoDeactivate=   True
      AllowFocusRing  =   True
      AllowSpellChecking=   False
      AllowStyledText =   False
      AllowTabs       =   False
      BackgroundColor =   &cFFFFFF
      Bold            =   False
      Enabled         =   True
      FontName        =   "Menlo"
      FontSize        =   11.0
      FontUnit        =   0
      Format          =   ""
      HasBorder       =   True
      HasHorizontalScrollbar=   False
      HasVerticalScrollbar=   True
      Height          =   280
      HideSelection   =   True
      Index           =   -2147483648
      Italic          =   False
      Left            =   20
      LineHeight      =   0.0
      LineSpacing     =   1.0
      LockBottom      =   True
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Multiline       =   True
      ReadOnly        =   True
      Scope           =   0
      TabIndex        =   12
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   ""
      TextAlignment   =   0
      TextColor       =   &c000000
      Tooltip         =   "wixl and osslsigncode output"
      Top             =   240
      Transparent     =   False
      Underline       =   False
      UnicodeMode     =   1
      ValidationMask  =   ""
      Visible         =   True
      Width           =   600
   End
End
#tag EndDesktopWindow

#tag WindowCode
	#tag Method, Flags = &h21
		Private Sub AppendLog(s As String)
		  // Append one line to the build log area.
		  txtLog.Text = txtLog.Text + s + EndOfLine
		End Sub
	#tag EndMethod


#tag EndWindowCode

#tag Events btnBrowseFolder
	#tag Event
		Sub Pressed()
		  // Let the user choose the application folder and populate the .exe popup.
		  Try
		    Var dlg As New SelectFolderDialog
		    dlg.Title = "Choose the application folder"
		    dlg.PromptText = "Select the folder containing the signed .exe and its files"
		    
		    Var f As FolderItem = dlg.ShowModal
		    If f = Nil Then
		      Return
		    End If
		    
		    txtFolder.Text = f.NativePath
		    
		    popMainExe.RemoveAllRows
		    Var exes() As String
		    MSIBuilder.ListExecutables(f, "", exes)
		    For Each exePath As String In exes
		      popMainExe.AddRow(exePath)
		    Next
		    If popMainExe.RowCount > 0 Then
		      popMainExe.SelectedRowIndex = 0
		    Else
		      MessageBox("No .exe files were found in that folder.")
		    End If
		    
		    If txtProduct.Text.Trim = "" Then
		      txtProduct.Text = f.Name
		    End If
		  Catch e As RuntimeException
		    Var msg As String = "Could not open the folder dialog: " + e.Message
		    MessageBox(msg)
		  End Try
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events btnBuild
	#tag Event
		Sub Pressed()
		  // Verify the main .exe is signed, generate WiX source, build the MSI with
		  // wixl, then Authenticode-sign the MSI using the certificate details from
		  // the main window.
		  Try
		    txtLog.Text = ""
		    
		    // ---- Gather and validate inputs ----
		    Var rootPath As String = txtFolder.Text.Trim
		    If rootPath = "" Then
		      MessageBox("Choose the application folder first.")
		      Return
		    End If
		    
		    Var root As New FolderItem(rootPath, FolderItem.PathModes.Native)
		    If root = Nil Or Not root.Exists Or Not root.IsFolder Then
		      MessageBox("The application folder could not be found.")
		      Return
		    End If
		    
		    If popMainExe.SelectedRowIndex < 0 Then
		      MessageBox("Choose the main executable.")
		      Return
		    End If
		    Var mainExeRel As String = popMainExe.SelectedRowText
		    
		    Var productName As String = txtProduct.Text.Trim
		    Var version As String = txtVersion.Text.Trim
		    Var manufacturer As String = txtManufacturer.Text.Trim
		    If productName = "" Or version = "" Or manufacturer = "" Then
		      MessageBox("Product name, version, and manufacturer are all required.")
		      Return
		    End If
		    
		    Var versionOK As Boolean = MSIBuilder.IsValidVersion(version)
		    If Not versionOK Then
		      MessageBox("Version must be dotted numeric, e.g. 1.0.0")
		      Return
		    End If
		    
		    // ---- Certificate details come from the main window ----
		    Var pfxPath As String = MainWindow.txtPfx.Text.Trim
		    Var pw As String = MainWindow.txtPassword.Text
		    If pfxPath = "" Or pw = "" Then
		      MessageBox("Enter the certificate and password on the main window first - the finished MSI will be signed with them.")
		      Return
		    End If
		    
		    // ---- Locate tools ----
		    Var signTool As String = MSIBuilder.EnsureSigncode
		    If signTool.Trim = "" Then
		      Return
		    End If
		    Var wixlTool As String = MSIBuilder.EnsureWixl
		    If wixlTool.Trim = "" Then
		      Return
		    End If
		    
		    // ---- Step 1: require the main .exe to be code-signed ----
		    Var exeAbs As String = root.NativePath + "/" + mainExeRel
		    Var qSign As String = MSIBuilder.QuoteArg(signTool)
		    Var qExe As String = MSIBuilder.QuoteArg(exeAbs)
		    Var verifyCmd As String = qSign + " verify -in " + qExe + " 2>&1"
		    AppendLog("== Verifying signature of " + mainExeRel + " ==")
		    Var verifyOut As String
		    Var verifyCode As Integer = MSIBuilder.RunShell(verifyCmd, verifyOut)
		    AppendLog(verifyOut)
		    
		    If verifyCode <> 0 Then
		      Var lowerOut As String = verifyOut.Lowercase
		      If lowerOut.Contains("no signature found") Then
		        MessageBox("The main executable is NOT code-signed. Sign it first, then create the MSI.")
		        Return
		      End If
		      
		      // A signature exists but the chain could not be verified - typical of
		      // a self-signed test certificate.
		      Var d As New MessageDialog
		      d.Message = "The executable is signed, but the signature could not be fully verified."
		      d.Explanation = "This is expected with a self-signed test certificate. Proceed with MSI creation anyway?"
		      d.ActionButton.Caption = "Proceed"
		      d.CancelButton.Visible = True
		      Var btn As MessageDialogButton = d.ShowModal
		      If btn <> d.ActionButton Then
		        Return
		      End If
		    End If
		    
		    // ---- Step 2: generate the WiX source and persist the GUID manifest ----
		    AppendLog("== Generating WiX source ==")
		    Var manifest As Dictionary = MSIBuilder.LoadManifest(root)
		    Var changed As Boolean = False
		    Var wxs As String = MSIBuilder.GenerateWXS(root, mainExeRel, productName, version, manufacturer, manifest, changed)
		    
		    Var wxsFile As FolderItem = SpecialFolder.Temporary.Child("winsigner_installer.wxs")
		    Var t As TextOutputStream = TextOutputStream.Create(wxsFile)
		    t.Write(wxs)
		    t.Close
		    AppendLog("WiX source written to " + wxsFile.NativePath)
		    
		    MSIBuilder.SaveManifest(root, manifest)
		    
		    // ---- Step 3: build the MSI with wixl ----
		    Var parentDir As FolderItem = root.Parent
		    Var msiName As String = productName + "-" + version + ".msi"
		    Var msiFile As FolderItem = parentDir.Child(msiName)
		    
		    Var qWixl As String = MSIBuilder.QuoteArg(wixlTool)
		    Var qMsi As String = MSIBuilder.QuoteArg(msiFile.NativePath)
		    Var qWxs As String = MSIBuilder.QuoteArg(wxsFile.NativePath)
		    Var wixlCmd As String = qWixl + " -a x64 -o " + qMsi + " " + qWxs + " 2>&1"
		    AppendLog("== Building MSI ==")
		    Var wixlOut As String
		    Var wixlCode As Integer = MSIBuilder.RunShell(wixlCmd, wixlOut)
		    AppendLog(wixlOut)
		    If wixlCode <> 0 Then
		      MessageBox("wixl failed to build the MSI - see the log for details.")
		      Return
		    End If
		    AppendLog("MSI built: " + msiFile.NativePath)
		    
		    // ---- Step 4: sign the MSI with the main window certificate settings ----
		    Var signedName As String = productName + "-" + version + "-signed.msi"
		    Var signedFile As FolderItem = parentDir.Child(signedName)
		    // osslsigncode will not overwrite, so remove a signed MSI left by an earlier build
		    If signedFile.Exists Then
		      AppendLog("Replacing existing " + signedName)
		      signedFile.Remove
		    End If
		    Var qPfx As String = MSIBuilder.QuoteArg(pfxPath)
		    // Pass the password in a private temp file (-readpass), not on the command line
		    Var passFile As FolderItem = MSIBuilder.WritePasswordFile(pw)
		    If passFile = Nil Then
		      MessageBox("Could not write the temporary password file. The unsigned MSI has been kept.")
		      Return
		    End If
		    Var qPw As String = MSIBuilder.QuoteArg(passFile.NativePath)
		    Var qSigned As String = MSIBuilder.QuoteArg(signedFile.NativePath)
		    Var tsURL As String = MainWindow.popTimestamp.SelectedRowText
		    
		    Var signCmd As String = qSign + " sign -pkcs12 " + qPfx + " -readpass " + qPw
		    
		    Var nameVal As String = MainWindow.txtAppName.Text.Trim
		    If nameVal <> "" Then
		      Var qName As String = MSIBuilder.QuoteArg(nameVal)
		      signCmd = signCmd + " -n " + qName
		    End If
		    
		    Var urlVal As String = MainWindow.txtAppURL.Text.Trim
		    If urlVal <> "" Then
		      Var qURL As String = MSIBuilder.QuoteArg(urlVal)
		      signCmd = signCmd + " -i " + qURL
		    End If
		    
		    signCmd = signCmd + " -h sha256 -ts " + tsURL
		    signCmd = signCmd + " -in " + qMsi + " -out " + qSigned + " 2>&1"
		    
		    AppendLog("== Signing MSI ==")
		    Var signOut As String
		    Var signCode As Integer = MSIBuilder.RunShell(signCmd, signOut)
		    MSIBuilder.RemoveFileQuietly(passFile)
		    AppendLog(signOut)
		    If signCode <> 0 Then
		      MessageBox("The MSI was built but signing failed - see the log. The unsigned MSI has been kept.")
		      Return
		    End If
		    
		    Var doneMsg As String = "Signed MSI created: " + signedFile.NativePath
		    AppendLog(doneMsg)
		    MessageBox(doneMsg)
		  Catch e As RuntimeException
		    Var errMsg As String = "MSI creation error: " + e.Message
		    MessageBox(errMsg)
		  End Try
		End Sub
	#tag EndEvent
#tag EndEvents
