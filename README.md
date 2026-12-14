# WinSigner

A macOS desktop application, written in Xojo 2026 (API 2), that signs Windows
applications (`.exe` and `.msi` files) with an Authenticode digital signature
— and builds Windows MSI installers — without needing a Windows machine.

WinSigner is a graphical front end for two open-source command-line tools:

- **osslsigncode** — produces the same Authenticode signatures as Microsoft's
  `signtool.exe`
- **wixl** (part of **msitools**) — compiles WiX source into `.msi`
  installer packages, like Microsoft's WiX Toolset

---

## Download

**[Download the latest release](https://github.com/supcumps/WinSigner/releases/latest)**: unzip and drag `WInsigner.app` to your Applications folder.

The app is a Universal build (Apple Silicon and Intel), signed with a Developer ID and notarised by Apple, so it opens without Gatekeeper warnings. You still need Homebrew's `osslsigncode` (and `msitools` for MSI creation); see [Requirements](#requirements) below.

You only need Xojo if you want to build WinSigner from source.

---

## Why sign a Windows application?

Windows checks downloaded programs for a digital signature. An unsigned
program triggers warnings from SmartScreen and Windows Defender, and users see
"Unknown publisher" when they run it. A signed program shows the publisher's
name and proves the file has not been altered since it was signed.

---

## Requirements

- macOS with [Homebrew](https://brew.sh) installed
- The **osslsigncode** command-line tool (for signing and verifying)
- The **msitools** package, which provides **wixl** (only needed for
  creating MSI installers)
- A code-signing certificate in PKCS#12 format (`.pfx` or `.p12`)
- An internet connection when signing (for the timestamp server)

---

## How the terminal commands are included

WinSigner does **not** bundle osslsigncode or wixl inside the application.
Instead it runs them as external commands, looking for each binary at the two
standard Homebrew locations:

| Architecture | Path checked |
|---|---|
| Apple Silicon | `/opt/homebrew/bin/` |
| Intel | `/usr/local/bin/` |

You have two ways to make the tools available:

**Option 1 — let WinSigner install them.** If a tool is missing when it is
first needed, WinSigner offers to install it for you by running
`brew install osslsigncode` or `brew install msitools` (after asking your
permission). Homebrew itself must already be installed — WinSigner will not
install Homebrew. The app is unresponsive while the installation runs; this
can take a few minutes.

**Option 2 — install them yourself.** Open Terminal and run:

```bash
brew install osslsigncode msitools
```

Either way, nothing else is required — there are no paths to configure.
Tools installed by any other method (MacPorts, built from source) will not be
found unless they are linked into one of the two Homebrew directories above.

---

## Getting a certificate

### For testing — make your own (free)

A self-signed certificate lets you test the whole signing process. Windows
will not trust it, but the signature itself is real and verifiable.

**Note:** macOS ships LibreSSL, not OpenSSL 3, so use the `-nodes` flag
(not `-noenc`):

```bash
openssl req -x509 -newkey rsa:3072 -keyout /tmp/key.pem -out /tmp/cert.pem \
  -days 365 -nodes -subj "/CN=My Test Signing Certificate"

openssl pkcs12 -export -out ~/Desktop/test.pfx \
  -inkey /tmp/key.pem -in /tmp/cert.pem
```

The second command asks you to set an export password — remember it, as
WinSigner will need it.

### For real releases — buy one, or use the Microsoft Store

Certificate authorities (DigiCert, Sectigo and others) sell code-signing
certificates. Since 2023 these are normally delivered on hardware tokens or
via cloud signing services rather than as plain `.pfx` files, so check that
the certificate you buy can be exported or used in file form.

Alternatively, publishing through the **Microsoft Store** (MSIX packaging)
avoids certificates entirely — Microsoft signs your app after certification.

---

## Signing an application

1. **Application** — click *Choose…* and select the Windows `.exe` or `.msi`
   you want to sign.
2. **Certificate (.pfx)** — click *Choose…* and select your certificate file.
3. **Password** — enter the certificate's password.
4. **App name** *(optional)* — a friendly name embedded in the signature,
   shown in the Windows UAC prompt.
5. **App URL** *(optional)* — your website, embedded in the signature.
6. **Timestamp server** — leave on DigiCert unless it is unreachable; the
   other two entries are alternatives.
7. Click **Sign**.

The signed file is written **next to the original** with `-signed` added to
its name, e.g. `MyApp.exe` becomes `MyApp-signed.exe`. The original file is
never modified. The full osslsigncode output appears in the log area.

### Verifying a signature

Select any signed `.exe`/`.msi` in the **Application** field and click
**Verify**. The log shows the certificate details, the file digest, and the
timestamp chain.

**Expected result with a self-signed certificate:** the digest and timestamp
verify, but the log ends with *"Error: self-signed certificate ...
Signature verification: failed"*. This is normal — it means the signature is
intact but the certificate does not chain to a trusted authority. A
CA-issued certificate verifies cleanly.

---

## Creating an MSI installer

Click **Create MSI…** on the main window. First fill in the certificate and
password on the main window — the finished MSI is signed with them.

1. **App folder** — click *Choose…* and select the folder containing the
   Windows application: the signed `.exe` plus every DLL, resource, and
   subfolder it needs. The entire folder tree is packaged.
2. **Main executable** — pick the `.exe` that gets the Start-menu shortcut.
   It **must already be code-signed** (WinSigner verifies this and refuses
   to package an unsigned executable; a self-signed certificate produces a
   warning you can accept).
3. **Product name**, **Version** (dotted numeric, e.g. `1.0.0`), and
   **Manufacturer** — shown in Windows *Programs and Features*.
4. Click **Verify and Build MSI**.

The result is written next to the app folder as
`ProductName-Version-signed.msi` (the intermediate unsigned MSI is kept too).
The installer puts the app under *Program Files*, adds a Start-menu shortcut,
and supports clean upgrades: installing a newer version automatically removes
the older one.

### The `msi_manifest.json` file

On first build, WinSigner writes `msi_manifest.json` into the app folder. It
records the installer's **UpgradeCode** and a stable GUID for every file, so
that rebuilding the MSI after an update keeps the identifiers Windows relies
on for upgrade logic. **Keep this file with the app folder and commit it to
version control** — deleting it makes the next MSI look like an unrelated
product to Windows, breaking automatic upgrades.

---

## Why timestamp?

The timestamp server adds a countersignature proving *when* the file was
signed. Without it, the signature becomes invalid the day the certificate
expires. With it, the signature remains valid indefinitely. WinSigner always
timestamps, using the RFC 3161 protocol with SHA-256.

---

## How WinSigner works internally

### Signing (MainWindow)

Three private helper methods:

- **ToolPath** — finds the osslsigncode binary in either Homebrew location
  and returns its full path, or an empty string if it is not installed.
- **QuotePath** — wraps every user-supplied value in single quotes (escaping
  embedded quotes) so paths with spaces pass safely through the shell.
- **RunTool** — runs the assembled command synchronously via Xojo's `Shell`
  class, shows the combined output in the log area, and returns the exit code.

The **Sign** button assembles and runs a command of this form:

```bash
osslsigncode sign -pkcs12 CERT.pfx -pass PASSWORD \
  -n "App name" -i "https://app.url" \
  -h sha256 -ts http://timestamp.digicert.com \
  -in ORIGINAL.exe -out ORIGINAL-signed.exe
```

The **Verify** button runs:

```bash
osslsigncode verify -in FILE.exe
```

An exit code of 0 means success; anything else shows a failure message and
leaves the details in the log.

### MSI creation (MSIWindow + MSIBuilder module)

The **Verify and Build MSI** button runs a four-step pipeline:

1. **Verify** — `osslsigncode verify` on the main executable; refuses to
   continue if it carries no signature at all.
2. **Generate** — walks the app folder and generates a WiX v3 source
   document (`.wxs`) in the temporary folder: one `Component` per file with
   a stable GUID from `msi_manifest.json`, a directory tree mirroring the
   folder, a Start-menu shortcut, and `MajorUpgrade` handling.
3. **Build** — compiles the source into an MSI:

   ```bash
   wixl -a x64 -o ProductName-Version.msi installer.wxs
   ```

4. **Sign** — the same `osslsigncode sign` command as above, applied to the
   MSI, producing `ProductName-Version-signed.msi`.

The `MSIBuilder` module also provides the tool-discovery helpers
(`SigncodePath`, `WixlPath`, `BrewPath`) and `EnsureSigncode`/`EnsureWixl`,
which offer the Homebrew installation described earlier when a tool is
missing.

The App class includes an `UnhandledException` handler that writes any crash
details to `/tmp/xmcp_debug.log` before the app terminates.

---

## Security notes

- The certificate password is passed to osslsigncode on the command line, so
  it is briefly visible in the process list (`ps`) while signing runs. This
  is acceptable for a personal tool on your own Mac; do not use WinSigner on
  a shared machine with an untrusted user base.
- Keep `.pfx` files and their passwords private — anyone holding both can
  sign software in your name.

---

## Licence and credits

WinSigner by JHL Consultants. Built with Xojo 2026.
Signing engine: [osslsigncode](https://github.com/mtrojnar/osslsigncode)
(GPL-3.0). Installer builder: [msitools/wixl](https://gitlab.gnome.org/GNOME/msitools)
(LGPL-2.1). Both installed separately via Homebrew.
