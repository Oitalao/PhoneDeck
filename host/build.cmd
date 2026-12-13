@echo off
rem Gera o Italophone.exe (PhoneDeck) na pasta do programa; ou em outra pasta: build.cmd <pasta>
cd /d %~dp0
set SAIDA=..\..\Italophone.exe
if not "%~1"=="" set SAIDA=%~1\Italophone.exe
C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe /nologo /target:winexe /optimize+ /out:"%SAIDA%" /win32icon:italophone.ico /r:System.Windows.Forms.dll /r:System.Drawing.dll /r:System.Net.Http.dll /r:System.Management.dll Italophone.cs
