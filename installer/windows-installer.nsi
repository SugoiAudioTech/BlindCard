; ===========================================
; Blind Card Windows Installer (NSIS)
; VST3 + AAX (Pro Tools) + Standalone, packaged from the signed build\ tree.
; Build (PowerShell, from installer\):
;   & "C:\Program Files (x86)\NSIS\makensis.exe" "-DVERSION=1.0.5" "windows-installer.nsi"
; ===========================================

Unicode true
!include "MUI2.nsh"
!include "x64.nsh"

!ifndef VERSION
  !define VERSION "1.0.5"
!endif

!define PRODUCT_NAME    "Blind Card"
!define PRODUCT_KEY     "BlindCard"
!define PUBLISHER       "Sugoi Audio"
!define WEBSITE         "https://sugoiaudio.com"

!define ARTEFACTS       "..\build\BlindCard_artefacts\Release"
!define VST3_BUILD_DIR  "${ARTEFACTS}\VST3\Blind Card.vst3"
!define AAX_BUILD_DIR   "${ARTEFACTS}\AAX\Blind Card.aaxplugin"
!define SA_BUILD_EXE    "${ARTEFACTS}\Standalone\Blind Card.exe"

!define VST3_INSTALL_DIR "$PROGRAMFILES64\Common Files\VST3"
!define AAX_INSTALL_DIR  "$PROGRAMFILES64\Common Files\Avid\Audio\Plug-Ins"
!define UNINST_KEY       "Software\Microsoft\Windows\CurrentVersion\Uninstall\${PRODUCT_KEY}"

Name "${PRODUCT_NAME} ${VERSION}"
OutFile "..\dist\BlindCard-${VERSION}-Windows.exe"
InstallDir "$PROGRAMFILES64\Sugoi Audio\Blind Card"
RequestExecutionLevel admin

VIProductVersion "${VERSION}.0"
VIAddVersionKey "ProductName" "${PRODUCT_NAME}"
VIAddVersionKey "CompanyName" "${PUBLISHER}"
VIAddVersionKey "FileDescription" "Blind Card VST3 + AAX + Standalone Installer"
VIAddVersionKey "FileVersion" "${VERSION}"
VIAddVersionKey "ProductVersion" "${VERSION}"
VIAddVersionKey "LegalCopyright" "Copyright ${U+A9} 2026 Sugoi Audio. All rights reserved."

!define MUI_ABORTWARNING
!define MUI_WELCOMEPAGE_TITLE "Welcome to ${PRODUCT_NAME} ${VERSION} Setup"
!define MUI_WELCOMEPAGE_TEXT "This wizard will install ${PRODUCT_NAME}:$\r$\n$\r$\n  - VST3 plug-in (Common Files\VST3)$\r$\n  - AAX plug-in for Pro Tools (Common Files\Avid\Audio\Plug-Ins)$\r$\n  - Standalone application$\r$\n$\r$\nPlease close any DAW before continuing."

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "..\LICENSE"
!insertmacro MUI_PAGE_COMPONENTS
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "English"
!insertmacro MUI_LANGUAGE "TradChinese"
!insertmacro MUI_LANGUAGE "SimpChinese"
!insertmacro MUI_LANGUAGE "Japanese"
!insertmacro MUI_LANGUAGE "Korean"

Function .onInit
    ${IfNot} ${RunningX64}
        MessageBox MB_ICONSTOP "${PRODUCT_NAME} requires 64-bit Windows."
        Abort
    ${EndIf}
    SetRegView 64
FunctionEnd

Section "VST3 plug-in" SecVST3
    RMDir /r "${VST3_INSTALL_DIR}\Blind Card.vst3"
    SetOutPath "${VST3_INSTALL_DIR}"
    File /r "${VST3_BUILD_DIR}"
SectionEnd

Section "AAX plug-in (Pro Tools)" SecAAX
    RMDir /r "${AAX_INSTALL_DIR}\Blind Card.aaxplugin"
    SetOutPath "${AAX_INSTALL_DIR}"
    File /r "${AAX_BUILD_DIR}"
SectionEnd

Section "Standalone application" SecSA
    SetOutPath "$INSTDIR"
    File "${SA_BUILD_EXE}"
    CreateDirectory "$SMPROGRAMS\Sugoi Audio"
    CreateShortcut "$SMPROGRAMS\Sugoi Audio\Blind Card.lnk" "$INSTDIR\Blind Card.exe"
SectionEnd

Section "-Uninstaller"
    SetOutPath "$INSTDIR"
    WriteUninstaller "$INSTDIR\uninstall.exe"
    WriteRegStr HKLM "${UNINST_KEY}" "DisplayName" "${PRODUCT_NAME} ${VERSION}"
    WriteRegStr HKLM "${UNINST_KEY}" "DisplayVersion" "${VERSION}"
    WriteRegStr HKLM "${UNINST_KEY}" "Publisher" "${PUBLISHER}"
    WriteRegStr HKLM "${UNINST_KEY}" "URLInfoAbout" "${WEBSITE}"
    WriteRegStr HKLM "${UNINST_KEY}" "UninstallString" "$\"$INSTDIR\uninstall.exe$\""
    WriteRegDWORD HKLM "${UNINST_KEY}" "NoModify" 1
    WriteRegDWORD HKLM "${UNINST_KEY}" "NoRepair" 1
SectionEnd

Section "Uninstall"
    SetRegView 64
    RMDir /r "${VST3_INSTALL_DIR}\Blind Card.vst3"
    RMDir /r "${AAX_INSTALL_DIR}\Blind Card.aaxplugin"
    Delete "$SMPROGRAMS\Sugoi Audio\Blind Card.lnk"
    RMDir "$SMPROGRAMS\Sugoi Audio"
    Delete "$INSTDIR\Blind Card.exe"
    Delete "$INSTDIR\uninstall.exe"
    RMDir "$INSTDIR"
    DeleteRegKey HKLM "${UNINST_KEY}"
SectionEnd
