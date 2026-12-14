#tag DesktopWindow
Begin DesktopWindow MainWindow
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
   Height          =   560
   ImplicitInstance=   True
   MacProcID       =   0
   MaximumHeight   =   32000
   MaximumWidth    =   32000
   MenuBar         =   1324097535
   MenuBarVisible  =   False
   MinimumHeight   =   560
   MinimumWidth    =   640
   Resizeable      =   True
   Title           =   "WinSigner - a macOS application for signing Windows .exe and .msi"
   Type            =   0
   Visible         =   True
   Width           =   640
   Begin DesktopLabel lblExe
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
      Text            =   "Application:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   22
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopTextField txtExe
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
      Hint            =   "Path to the Windows .exe or .msi to sign"
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Multiline       =   False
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
   Begin DesktopButton btnBrowseExe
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
      Tooltip         =   "Choose the Windows application to sign"
      Top             =   19
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   90
   End
   Begin DesktopLabel lblPfx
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
      Text            =   "Certificate (.pfx):"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   56
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopTextField txtPfx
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
      Hint            =   "Path to the PKCS#12 code-signing certificate"
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Multiline       =   False
      Password        =   False
      ReadOnly        =   False
      Scope           =   0
      TabIndex        =   4
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   ""
      TextAlignment   =   0
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   54
      Transparent     =   False
      Underline       =   False
      ValidationMask  =   ""
      Visible         =   True
      Width           =   360
   End
   Begin DesktopButton btnBrowsePfx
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
      TabIndex        =   5
      TabPanelIndex   =   0
      TabStop         =   True
      Tooltip         =   "Choose the code-signing certificate"
      Top             =   55
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   90
   End
   Begin DesktopLabel lblPassword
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
      TabIndex        =   6
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   "Password:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   90
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopTextField txtPassword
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
      Hint            =   "Certificate password"
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Multiline       =   False
      Password        =   True
      ReadOnly        =   False
      Scope           =   0
      TabIndex        =   7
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
   Begin DesktopButton btnTestCert
      AllowAutoDeactivate=   True
      Bold            =   False
      Cancel          =   False
      Caption         =   "Test Cert…"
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
      TabIndex        =   18
      TabPanelIndex   =   0
      TabStop         =   True
      Tooltip         =   "Make a self-signed test certificate (test.pfx on the Desktop) protected by this password"
      Top             =   87
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   90
   End
   Begin DesktopLabel lblAppName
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
      TabIndex        =   8
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   "App name:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   124
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopTextField txtAppName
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
      Hint            =   "Shown in the Windows UAC prompt (optional)"
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Multiline       =   False
      Password        =   False
      ReadOnly        =   False
      Scope           =   0
      TabIndex        =   9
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
      Width           =   360
   End
   Begin DesktopLabel lblAppURL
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
      TabIndex        =   10
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   "App URL:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   158
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopTextField txtAppURL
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
      Hint            =   "Publisher URL embedded in the signature (optional)"
      Index           =   -2147483648
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      MaximumCharactersAllowed=   0
      Multiline       =   False
      Password        =   False
      ReadOnly        =   False
      Scope           =   0
      TabIndex        =   11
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
   Begin DesktopLabel lblTimestamp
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
      TabIndex        =   12
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   "Timestamp server:"
      TextAlignment   =   3
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   192
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   130
   End
   Begin DesktopPopupMenu popTimestamp
      AllowAutoDeactivate=   True
      Bold            =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   20
      Index           =   -2147483648
      InitialValue    =   "http://timestamp.digicert.com\nhttp://timestamp.sectigo.com\nhttp://timestamp.globalsign.com/tsa/r6advanced1"
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      Scope           =   0
      SelectedRowIndex=   0
      TabIndex        =   13
      TabPanelIndex   =   0
      TabStop         =   True
      Tooltip         =   "RFC 3161 timestamp authority"
      Top             =   190
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   360
   End
   Begin DesktopButton btnSign
      AllowAutoDeactivate=   True
      Bold            =   False
      Cancel          =   False
      Caption         =   "Sign"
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
      TabIndex        =   14
      TabPanelIndex   =   0
      TabStop         =   True
      Tooltip         =   "Sign the application with the chosen certificate"
      Top             =   230
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   100
   End
   Begin DesktopButton btnVerify
      AllowAutoDeactivate=   True
      Bold            =   False
      Cancel          =   False
      Caption         =   "Verify"
      Default         =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   24
      Index           =   -2147483648
      Italic          =   False
      Left            =   270
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      MacButtonStyle  =   0
      Scope           =   0
      TabIndex        =   15
      TabPanelIndex   =   0
      TabStop         =   True
      Tooltip         =   "Verify the Authenticode signature of the chosen application"
      Top             =   230
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   100
   End
   Begin DesktopButton btnCreateMSI
      AllowAutoDeactivate=   True
      Bold            =   False
      Cancel          =   False
      Caption         =   "Create MSI…"
      Default         =   False
      Enabled         =   True
      FontName        =   "System"
      FontSize        =   0.0
      FontUnit        =   0
      Height          =   24
      Index           =   -2147483648
      Italic          =   False
      Left            =   380
      LockBottom      =   False
      LockedInPosition=   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      MacButtonStyle  =   0
      Scope           =   0
      TabIndex        =   17
      TabPanelIndex   =   0
      TabStop         =   True
      Tooltip         =   "Package a signed application folder into a signed .msi installer"
      Top             =   230
      Transparent     =   False
      Underline       =   False
      Visible         =   True
      Width           =   120
   End
   Begin DesktopTextArea txtOutput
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
      Height          =   270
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
      TabIndex        =   16
      TabPanelIndex   =   0
      TabStop         =   True
      Text            =   ""
      TextAlignment   =   0
      TextColor       =   &c000000
      Tooltip         =   "osslsigncode output"
      Top             =   270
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
		Private Function CreateTestCertificate(password As String) As FolderItem
		  // Make a self-signed code-signing certificate for testing, saved to the
		  // Desktop as test.pfx. Uses macOS's own /usr/bin/openssl.
		  Var tempDir As FolderItem = SpecialFolder.Temporary
		  Var keyFile As FolderItem = tempDir.Child("winsigner_key.pem")
		  Var certFile As FolderItem = tempDir.Child("winsigner_cert.pem")
		  Var passFile As FolderItem = tempDir.Child("winsigner_pass.txt")
		  Var pfxFile As FolderItem = SpecialFolder.Desktop.Child("test.pfx")
		  Var result As FolderItem = Nil
		  
		  Try
		    // The export password goes in a file, not on the command line, so
		    // openssl does not stop to ask for it and it is not visible in ps.
		    Var t As TextOutputStream = TextOutputStream.Create(passFile)
		    t.Write(password)
		    t.Close
		    
		    Var qKey As String = QuotePath(keyFile.NativePath)
		    Var qCert As String = QuotePath(certFile.NativePath)
		    Var qPass As String = QuotePath(passFile.NativePath)
		    Var qPfx As String = QuotePath(pfxFile.NativePath)
		    
		    Var cmd1 As String = "/usr/bin/openssl req -x509 -newkey rsa:3072 -keyout " + qKey + " -out " + qCert + " -days 365 -nodes -subj '/CN=My Test Signing Certificate' 2>&1"
		    Var cmd2 As String = "/usr/bin/openssl pkcs12 -export -out " + qPfx + " -inkey " + qKey + " -in " + qCert + " -passout file:" + qPass + " 2>&1"
		    
		    Var code1 As Integer = RunTool(cmd1)
		    If code1 = 0 Then
		      Var code2 As Integer = RunTool(cmd2)
		      If code2 = 0 And pfxFile.Exists Then
		        result = pfxFile
		      End If
		    End If
		  Catch e As RuntimeException
		    txtOutput.Text = "Certificate error: " + e.Message
		  End Try
		  
		  // Always remove the unencrypted private key and the password file
		  Var tempFiles() As FolderItem = Array(keyFile, certFile, passFile)
		  For Each f As FolderItem In tempFiles
		    Try
		      If f.Exists Then
		        f.Remove
		      End If
		    Catch e As RuntimeException
		      System.DebugLog("CreateTestCertificate cleanup: " + e.Message)
		    End Try
		  Next
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function QuotePath(p As String) As String
		  // Wrap a path/value in single quotes, escaping any embedded single quotes,
		  // so it is safe to pass through /bin/sh via the Shell class.
		  Var escaped As String = p.ReplaceAll("'", "'\''")
		  Var quoted As String = "'" + escaped + "'"
		  Return quoted
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function RunTool(cmd As String) As Integer
		  // Run a shell command synchronously, show its output in the log area,
		  // and return the exit code.
		  Var sh As New Shell
		  sh.ExecuteMode = Shell.ExecuteModes.Synchronous
		  sh.TimeOut = 120000
		  
		  Try
		    sh.Execute(cmd)
		  Catch e As RuntimeException
		    txtOutput.Text = "Shell error: " + e.Message
		    Return -1
		  End Try
		  
		  txtOutput.Text = sh.Result
		  Return sh.ExitCode
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function ToolPath() As String
		  // Locate osslsigncode — Apple Silicon Homebrew first, then Intel Homebrew.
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
		    System.DebugLog("ToolPath: " + e.Message)
		  End Try
		  
		  Return ""
		End Function
	#tag EndMethod


#tag EndWindowCode

#tag Events btnBrowseExe
	#tag Event
		Sub Pressed()
		  // Let the user choose the Windows .exe or .msi to sign.
		  Try
		    Var dlg As New OpenFileDialog
		    dlg.Title = "Choose the Windows application to sign"
		    dlg.PromptText = "Select a Windows .exe or .msi file"
		    
		    Var f As FolderItem = dlg.ShowModal
		    If f <> Nil Then
		      txtExe.Text = f.NativePath
		    End If
		  Catch e As RuntimeException
		    Var msg As String = "Could not open the file dialog: " + e.Message
		    MessageBox(msg)
		  End Try
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events btnBrowsePfx
	#tag Event
		Sub Pressed()
		  // Let the user choose the PKCS#12 (.pfx/.p12) code-signing certificate.
		  Try
		    Var dlg As New OpenFileDialog
		    dlg.Title = "Choose the code-signing certificate"
		    dlg.PromptText = "Select a PKCS#12 (.pfx / .p12) certificate file"
		    
		    Var f As FolderItem = dlg.ShowModal
		    If f <> Nil Then
		      txtPfx.Text = f.NativePath
		    End If
		  Catch e As RuntimeException
		    Var msg As String = "Could not open the file dialog: " + e.Message
		    MessageBox(msg)
		  End Try
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events btnTestCert
	#tag Event
		Sub Pressed()
		  // Make a self-signed test certificate on the Desktop, protected by the
		  // password typed in the Password field, and select it for signing.
		  Try
		    Var pw As String = txtPassword.Text
		    If pw.Trim = "" Then
		      MessageBox("Type a password for the new test certificate in the Password box first.")
		      Return
		    End If
		    
		    Var existing As FolderItem = SpecialFolder.Desktop.Child("test.pfx")
		    If existing.Exists Then
		      Var d As New MessageDialog
		      d.Message = "test.pfx already exists on your Desktop."
		      d.Explanation = "Replace it with a new test certificate? The old certificate will be lost."
		      d.ActionButton.Caption = "Replace"
		      d.CancelButton.Visible = True
		      Var btn As MessageDialogButton = d.ShowModal
		      If btn <> d.ActionButton Then
		        Return
		      End If
		    End If
		    
		    Var pfx As FolderItem = CreateTestCertificate(pw)
		    If pfx <> Nil Then
		      txtPfx.Text = pfx.NativePath
		      MessageBox("Test certificate saved to your Desktop as test.pfx and selected for signing. Windows will treat it as untrusted: use it for testing only.")
		    Else
		      MessageBox("Could not create the test certificate. See the output log.")
		    End If
		  Catch e As RuntimeException
		    Var errMsg As String = "Test certificate error: " + e.Message
		    MessageBox(errMsg)
		  End Try
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events btnSign
	#tag Event
		Sub Pressed()
		  // Assemble and run the osslsigncode sign command; writes NAME-signed.EXT next to the original.
		  Try
		    Var tool As String = ToolPath
		    If tool.Trim = "" Then
		      MessageBox("osslsigncode not found. Install it with: brew install osslsigncode")
		      Return
		    End If
		    
		    Var inPath As String = txtExe.Text.Trim
		    Var pfxPath As String = txtPfx.Text.Trim
		    Var pw As String = txtPassword.Text
		    
		    If inPath = "" Or pfxPath = "" Then
		      MessageBox("Choose both an application and a certificate first.")
		      Return
		    End If
		    
		    // Build the output path: insert -signed before the extension
		    Var extPart As String = inPath.Right(4)
		    Var extLower As String = extPart.Lowercase
		    Var outPath As String
		    If extLower = ".exe" Or extLower = ".msi" Then
		      Var pathLen As Integer = inPath.Length
		      Var baseLen As Integer = pathLen - 4
		      Var basePart As String = inPath.Left(baseLen)
		      outPath = basePart + "-signed" + extPart
		    Else
		      outPath = inPath + "-signed"
		    End If
		    
		    // osslsigncode will not overwrite an existing file, so offer to replace it
		    Var outFile As New FolderItem(outPath, FolderItem.PathModes.Native)
		    If outFile.Exists Then
		      Var d As New MessageDialog
		      d.Message = "The signed file already exists."
		      d.Explanation = "Replace " + outFile.Name + " with a newly signed copy?"
		      d.ActionButton.Caption = "Replace"
		      d.CancelButton.Visible = True
		      Var btn As MessageDialogButton = d.ShowModal
		      If btn <> d.ActionButton Then
		        Return
		      End If
		      outFile.Remove
		    End If
		    
		    Var qTool As String = QuotePath(tool)
		    Var qIn As String = QuotePath(inPath)
		    Var qOut As String = QuotePath(outPath)
		    Var qPfx As String = QuotePath(pfxPath)
		    // Pass the password in a private temp file (-readpass), not on the command line
		    Var passFile As FolderItem = MSIBuilder.WritePasswordFile(pw)
		    If passFile = Nil Then
		      MessageBox("Could not write the temporary password file.")
		      Return
		    End If
		    Var qPw As String = QuotePath(passFile.NativePath)
		    Var tsURL As String = popTimestamp.SelectedRowText
		    
		    Var cmd As String = qTool + " sign -pkcs12 " + qPfx + " -readpass " + qPw
		    
		    Var nameVal As String = txtAppName.Text.Trim
		    If nameVal <> "" Then
		      Var qName As String = QuotePath(nameVal)
		      cmd = cmd + " -n " + qName
		    End If
		    
		    Var urlVal As String = txtAppURL.Text.Trim
		    If urlVal <> "" Then
		      Var qURL As String = QuotePath(urlVal)
		      cmd = cmd + " -i " + qURL
		    End If
		    
		    cmd = cmd + " -h sha256 -ts " + tsURL
		    cmd = cmd + " -in " + qIn + " -out " + qOut + " 2>&1"
		    
		    Var exitCode As Integer = RunTool(cmd)
		    MSIBuilder.RemoveFileQuietly(passFile)
		    If exitCode = 0 Then
		      Var msg As String = "Signed successfully: " + outPath
		      MessageBox(msg)
		    Else
		      MessageBox("Signing failed. See the output log for details.")
		    End If
		  Catch e As RuntimeException
		    Var errMsg As String = "Signing error: " + e.Message
		    MessageBox(errMsg)
		  End Try
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events btnVerify
	#tag Event
		Sub Pressed()
		  // Run osslsigncode verify on the chosen file and show the full report in the log.
		  Try
		    Var tool As String = ToolPath
		    If tool.Trim = "" Then
		      MessageBox("osslsigncode not found. Install it with: brew install osslsigncode")
		      Return
		    End If
		    
		    Var inPath As String = txtExe.Text.Trim
		    If inPath = "" Then
		      MessageBox("Choose an application first.")
		      Return
		    End If
		    
		    Var qTool As String = QuotePath(tool)
		    Var qIn As String = QuotePath(inPath)
		    Var cmd As String = qTool + " verify -in " + qIn + " 2>&1"
		    
		    Var exitCode As Integer = RunTool(cmd)
		    If exitCode = 0 Then
		      MessageBox("Signature verified OK.")
		    Else
		      Var lowerOut As String = txtOutput.Text.Lowercase
		      If lowerOut.Contains("no signature found") Then
		        MessageBox("This file is not signed. Sign makes a separate copy whose name ends in -signed: choose that file, then press Verify.")
		      Else
		        MessageBox("The file is signed, but the signature could not be fully verified - see the output log. A self-signed test certificate always reports an untrusted chain: this is expected.")
		      End If
		    End If
		  Catch e As RuntimeException
		    Var errMsg As String = "Verification error: " + e.Message
		    MessageBox(errMsg)
		  End Try
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events btnCreateMSI
	#tag Event
		Sub Pressed()
		  // Open the MSI creation window.
		  MSIWindow.Show
		End Sub
	#tag EndEvent
#tag EndEvents
