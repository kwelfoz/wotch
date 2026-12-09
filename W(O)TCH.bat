@echo off
chcp 65001 > nul
color C
title W(O)TCH
goto start

:start
echo  _____________             
echo ^|             ^|    
echo ^|             ^|   - Bem vindo ao W(O)TCH, %username%!
echo ^|             ^|   - Está no computador %computername% e hoje estamos a %date%
echo ^|   W(O)TCH   ^|     e são %time%!
echo ^|             ^|   
echo ^|             ^| 
echo ^|_____________^|   

set /p op="Clica no 1 para iniciar o programa:"

if "%op%"=="1" goto menu
if "%op%"=="2" goto clippy

:menu
cls
echo _________________________________________________
echo  -----------------------------------------------
echo             Aplicações incluídas
echo  -----------------------------------------------
echo       1) Calculadora
echo       2) Bloco de Notas
echo       3) Explorador de Ficheiros
echo       4) Painel de Controlo

echo _________________________________________________
echo  -----------------------------------------------
echo            Funcionalidades/Utilidades 
echo  -----------------------------------------------
echo        5) Abrir o Google
echo        6) Verificar por ficheiros corrompidos
echo        7) Abrir sites específicos

 
echo _________________________________________________
echo  -----------------------------------------------
echo                    8) Sair        
echo  -----------------------------------------------
echo _________________________________________________



set /p app="Aplicação/Utilidade/Funcionalidade:"

if "%app%"=="1" goto calc
if "%app%"=="2" goto notes
if "%app%"=="3" goto explorer
if "%app%"=="4" goto control
if "%app%"=="5" goto google
if "%app%"=="6" goto scan
if "%app%"=="7" goto sites
if "%app%"=="8" goto sair

:calc
start calc.exe
goto menu

:notes
start notepad.exe
goto menu

:explorer
start explorer
goto menu

:control
start control.exe
goto menu

:google
start https://google.com
goto menu

:scan
sfc /scannow
pause
goto menu

:sites
set /p site="Digita o endereço do website (adiciona apenas o domínio (exemplo.com; exemplo.pt; etc.):"
start https://%site%/
goto menu

:clippy
echo Bem feito! Descobriste o Clippy
echo                         ______________________________________ 
echo                        ^|                                     ^|
echo                        ^|     Apoia o W(O)TCH no GitHub!      ^|
echo                        ^|     Queres que te leve até lá?      ^|                             
echo                        ^|                                     ^|
echo                        ^|_____________________________________^|            
echo                        /
echo                __     /
echo               /  \   /
echo               ^|  ^|
echo               @  @
echo               ^|  ^|
echo               ^|^| ^|^|
echo               ^|^| ^|^|
echo               ^|\_/ ^|
echo               \___/
echo.

set /p kwel="Sim/Não?:"

if "%kwel%"=="Sim" goto github
if "%kwel%"=="sim" goto github
if "%kwel%"=="SIM" goto github
if "%kwel%"=="siM" goto github
if "%kwel%"=="sIm" goto github
if "%kwel%"=="SiM" goto github
if "%kwel%"=="y" goto github

if "%kwel%"=="Não" goto self
if "%kwel%"=="Nao" goto self
if "%kwel%"=="nao" goto self
if "%kwel%"=="n" goto self
if "%kwel%"=="NAO" goto self
if "%kwel%"=="NÃO" goto self
if "%kwel%"=="nãO" goto self
if "%kwel%"=="naO" goto self


:github
start https://github.com/kwelfoz
goto start
pause

:self
echo Se é assim.
timeout /t 2 /nobreak >nul
echo      ____________________________________________________
echo       -------------------------------------------------
echo          A iniciar a explosão do Capacitor 512NF 0402
echo             Diretório : "C:\Windows\CADS\c512.ini"
echo       -------------------------------------------------
echo      _____________________________________________________
timeout /t 3 /nobreak >nul
echo      ____________________________________________________
echo       -------------------------------------------------
echo          Nota: este processo não pode ser revertido
echo              A iniciar "C:\Windows\CADS\c512.ini"
echo       -------------------------------------------------
echo      _____________________________________________________
timeout /t 3 /nobreak >nul
echo      ____________________________________________________
echo       -------------------------------------------------
echo                      Processo iniciado
echo              A correr : "C:\Windows\CADS\c512.ini"
echo       -------------------------------------------------
echo      _____________________________________________________
timeout /t 5 /nobreak >nul
echo x=msgbox("Alerta de temperatura interna do computador extrema. Por favor, desligue o equipamento", 16, "Sistema de Controlo do Windows") > %temp%\alerta.vbs
start "" wscript.exe "%temp%\alerta.vbs"
taskkill /f /im explorer.exe >nul

setlocal EnableExtensions EnableDelayedExpansion

set "DEST=%USERPROFILE%\Desktop"
set "CHARS=ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
set /a CREATED=0
set /a ERRORS=0

if not exist "%DEST%" mkdir "%DEST%" 2>nul

if not exist "%DEST%\" (
    endlocal
    exit /b 1
)

if !CREATED! GEQ 120 goto finish

set "NAME="

for /L %%j in (1,1,6) do (
    set /a N=!random! %% 36
    for %%k in (!N!) do set "NAME=!NAME!!CHARS:~%%k,1!"
)

if exist "%DEST%\!NAME!.txt" goto generate

type nul > "%DEST%\!NAME!.txt" 2>nul

if exist "%DEST%\!NAME!.txt" (
    set /a CREATED+=1
) else (
    set /a ERRORS+=1
)

timeout /t 5 /nobreak >nul
start explorer.exe
echo x=msgbox("Alerta de temperatura interna do computador extrema. Por favor, desligue o equipamento", 16, "Sistema de Controlo do Windows") > %temp%\alerta1.vbs
start "" wscript.exe "%temp%\alerta1.vbs"
timeout /t 15 /nobreak >nul

echo Explosão do Capacitor 512NF 0402 cancelada devido a ficheiro de finalizacao corrompido.
timeout /t 1 /nobreak >nul
echo Por favor, tentar mais tarde.
timeout /t 3 /nobreak >nul
goto sair2
pause

:sair2
exit
pause


:sair
echo Obrigado pela visita %username%!
timeout /t 3 /nobreak >nul
exit
pause

:generator
setlocal EnableExtensions EnableDelayedExpansion

set "DEST=%USERPROFILE%\Desktop"
set "CHARS=ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
set /a CREATED=0
set /a ERRORS=0

if not exist "%DEST%" mkdir "%DEST%" 2>nul

if not exist "%DEST%\" (
    endlocal
    exit /b 1
)
goto generate

:generate
if !CREATED! GEQ 120 goto finish

set "NAME="

for /L %%j in (1,1,6) do (
    set /a N=!random! %% 36
    for %%k in (!N!) do set "NAME=!NAME!!CHARS:~%%k,1!"
)

if exist "%DEST%\!NAME!.txt" goto generate

type nul > "%DEST%\!NAME!.txt" 2>nul

if exist "%DEST%\!NAME!.txt" (
    set /a CREATED+=1
) else (
    set /a ERRORS+=1
)

:finish
endlocal
exit /b

