; Instalador do PhoneDeck (antes Italophone; Inno Setup 6). Gerado por publicar.ps1 a partir de dist\PhoneDeck.
; Instala só para o usuário atual: não pede senha de administrador.

#define Nome "PhoneDeck"
; nome antigo (ate a 1.5.0): o mesmo AppId instala por cima e mantem a pasta, o config.txt e os
; atalhos de teclado; o que tinha o nome antigo (Italophone.exe, valor do Run, atalhos) sai
#define Antigo "Italophone"
#ifndef Versao
  #define Versao "1.5.2"
#endif
#define Exe "PhoneDeck.exe"

[Setup]
AppId={{8C1F4E2A-6B3D-4F7A-9E25-1D0B7A3C5E91}
AppName={#Nome}
AppVersion={#Versao}
AppVerName={#Nome} {#Versao}
AppPublisher=Ítalo Sêne
AppPublisherURL=https://github.com/Oitalao/PhoneDeck
AppSupportURL=https://github.com/Oitalao/PhoneDeck/issues
AppUpdatesURL=https://github.com/Oitalao/PhoneDeck/releases
VersionInfoVersion={#Versao}
VersionInfoDescription=Instalador do {#Nome}
DefaultDirName={localappdata}\Programs\{#Nome}
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableReadyPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.19041
OutputDir=..\dist
OutputBaseFilename={#Nome}-{#Versao}-setup
SetupIconFile=..\host\phonedeck.ico
UninstallDisplayIcon={app}\{#Exe}
UninstallDisplayName={#Nome}
WizardStyle=modern
Compression=lzma2/ultra64
SolidCompression=yes
CloseApplications=no
RestartApplications=no
ShowLanguageDialog=no

[Languages]
Name: "pt"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Messages]
pt.WelcomeLabel2=Isto vai instalar o [name/ver] no seu computador.%n%nCom o celular Android ligado no cabo USB, o mouse e o teclado do computador passam para o celular, o som do celular toca no computador e a tela dele pode aparecer numa janela. Não precisa de senha de administrador.
pt.FinishedLabel=O [name] foi instalado e fica perto do relógio.%n%nNo celular, ligue a "Depuração USB" (veja o guia no site) e ligue o cabo. Na primeira vez, toque em "Permitir" na tela do celular.

[Tasks]
Name: "iniciar"; Description: "Abrir o PhoneDeck quando o computador ligar (recomendado)"
Name: "atalho"; Description: "Criar um atalho na área de trabalho"; Flags: unchecked

[Files]
; config.txt e o registro (phonedeck.log) ficam: atualizar não apaga a arrumação das telas.
Source: "..\dist\PhoneDeck\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[InstallDelete]
; arquivos com o nome antigo (ate a 1.5.1)
Type: files; Name: "{app}\{#Antigo}.exe"
Type: files; Name: "{app}\{#Antigo}.apk"
Type: files; Name: "{app}\italophone-servidor.jar"

[Icons]
Name: "{autoprograms}\{#Nome}"; Filename: "{app}\{#Exe}"
Name: "{autodesktop}\{#Nome}"; Filename: "{app}\{#Exe}"; Tasks: atalho
Name: "{userstartup}\{#Nome}"; Filename: "{app}\{#Exe}"; Tasks: iniciar

[Run]
Filename: "{app}\{#Exe}"; Description: "Abrir o PhoneDeck agora"; Flags: postinstall nowait skipifsilent
Filename: "{app}\{#Exe}"; Flags: nowait skipifnotsilent

[UninstallDelete]
Type: files; Name: "{app}\config.txt"
Type: files; Name: "{app}\phonedeck.log"
Type: files; Name: "{app}\italophone.log"
Type: files; Name: "{app}\scrcpy-som.txt"
Type: files; Name: "{app}\scrcpy-tela.txt"
Type: files; Name: "{app}\atualizacao.txt"
Type: files; Name: "{app}\nomes_apps.txt"

[Code]
// Fecha o PhoneDeck (PhoneDeck.exe, ou Italophone.exe ate a 1.5.0) e o que ele abriu (som, tela e o adb da pasta dele) antes de trocar os arquivos.
procedure FecharPrograma();
var
  R: Integer;
  Pasta: String;
begin
  Pasta := ExpandConstant('{app}');
  // apostrofo no caminho (ex.: usuario D'Avila) quebraria o texto do PowerShell
  StringChangeEx(Pasta, '''', '''''', True);
  Exec('taskkill.exe', '/IM PhoneDeck.exe /IM Italophone.exe /F', '', SW_HIDE, ewWaitUntilTerminated, R);
  Exec('powershell.exe', '-NoProfile -ExecutionPolicy Bypass -Command "Get-Process scrcpy,adb -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith(''' + Pasta + '\'', ''OrdinalIgnoreCase'') } | Stop-Process -Force"',
       '', SW_HIDE, ewWaitUntilTerminated, R);
  Sleep(800);
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
begin
  FecharPrograma();
  Result := '';
end;

// O que tinha o nome antigo (Italophone, ate a 1.5.0, ou atalhos criados a mao): os atalhos novos
// PhoneDeck ja foram criados. Abrir com o Windows agora e pelo atalho da pasta Inicializacao, nao
// mais pelo valor "Italophone" do Run.
procedure TirarNomeAntigo();
begin
  DeleteFile(ExpandConstant('{userprograms}\{#Antigo}.lnk'));
  DeleteFile(ExpandConstant('{userdesktop}\{#Antigo}.lnk'));
  DeleteFile(ExpandConstant('{userstartup}\{#Antigo}.lnk'));
  RegDeleteValue(HKEY_CURRENT_USER, 'Software\Microsoft\Windows\CurrentVersion\Run', '{#Antigo}');
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
  begin
    TirarNomeAntigo();
    // "Abrir quando o computador ligar" desmarcado numa atualizacao: tira o atalho que ficou
    if not WizardIsTaskSelected('iniciar') then
      DeleteFile(ExpandConstant('{userstartup}\{#Nome}.lnk'));
  end;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usUninstall then FecharPrograma();
end;
