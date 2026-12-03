@echo off
rem ============================================================
rem  Cozinha do Ave - programa de impressao de taloes
rem  Envia para as impressoras os ficheiros que a app guarda nas
rem  Transferencias:
rem    cda-imprimir-caixa-*.txt   -> impressora da CAIXA  (contas)
rem    cda-imprimir-cozinha-*.txt -> impressora da COZINHA (encomendas)
rem  Deixe esta janela aberta (pode minimizar).
rem ============================================================
title Impressoras de taloes - Cozinha do Ave

rem ---- impressora da CAIXA (contas) ----
set "CAIXA_PARTILHA=G"
set "CAIXA_NOME=Generic / Text Only"

rem ---- impressora da COZINHA (encomendas) ----
set "COZINHA_PARTILHA=cos"
set "COZINHA_NOME=cos"

set "PASTA=%USERPROFILE%\Downloads"

echo.
echo   A aguardar taloes da app Cozinha do Ave...
echo   Caixa:   %CAIXA_NOME%  (partilha %CAIXA_PARTILHA%)
echo   Cozinha: %COZINHA_NOME%  (partilha %COZINHA_PARTILHA%)
echo   Nao feche esta janela. Pode minimiza-la.
echo.

:ciclo
for %%f in ("%PASTA%\cda-imprimir-*.txt") do call :imprime "%%f"
timeout /t 2 /nobreak >nul
goto ciclo

:imprime
set "PART=%CAIXA_PARTILHA%"
set "NOME=%CAIXA_NOME%"
set "ONDE=caixa"
echo %~n1 | find /i "-cozinha-" >nul && (set "PART=%COZINHA_PARTILHA%" & set "NOME=%COZINHA_NOME%" & set "ONDE=cozinha")
echo   %time:~0,8%  %ONDE%: %~nx1
rem copia sem a marca de "transferido da Internet" (senao imprimia [ZoneTransfer])
type "%~1" > "%TEMP%\cda-talao.bin"
copy /b "%TEMP%\cda-talao.bin" "\\%COMPUTERNAME%\%PART%" >nul 2>&1
if not errorlevel 1 goto feito
copy /b "%TEMP%\cda-talao.bin" "\\127.0.0.1\%PART%" >nul 2>&1
if not errorlevel 1 goto feito
echo   (envio direto falhou - a usar o Bloco de notas, sem corte)
notepad /pt "%~1" "%NOME%"
:feito
del /q "%~1" >nul 2>&1
goto :eof
