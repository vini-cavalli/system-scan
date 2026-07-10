@echo off
:: Configura o terminal para UTF-8 para evitar problemas com acentos
chcp 65001 > nul

set OUTPUT_FILE=relatorio_sistema.txt

echo =================================================== > "%OUTPUT_FILE%"
echo           RELATÓRIO GERAL DO COMPUTADOR            >> "%OUTPUT_FILE%"
echo           Gerado em: %date% às %time%              >> "%OUTPUT_FILE%"
echo =================================================== >> "%OUTPUT_FILE%"
echo. >> "%OUTPUT_FILE%"

echo [+] Coletando informações do sistema...
echo --------------------------------------------------- >> "%OUTPUT_FILE%"
echo INFORMAÇÕES DO SISTEMA                          >> "%OUTPUT_FILE%"
echo --------------------------------------------------- >> "%OUTPUT_FILE%"
systeminfo | findstr /B /C:"Nome do host" /C:"Nome do SO" /C:"Versão do SO" /C:"Fabricante do sistema" /C:"Modelo do sistema" /C:"Tipo de sistema" /C:"Processador(es)" /C:"Quantidade de memória física total" >> "%OUTPUT_FILE%"
echo. >> "%OUTPUT_FILE%"

echo [+] Coletando informações de rede e IP externo...
echo --------------------------------------------------- >> "%OUTPUT_FILE%"
echo INFORMAÇÕES DE REDE                             >> "%OUTPUT_FILE%"
echo --------------------------------------------------- >> "%OUTPUT_FILE%"
echo --- IP Público (Internet) --- >> "%OUTPUT_FILE%"

:: Escreve o texto sem pular linha e adiciona o IP do curl na sequência
<nul set /p ="Meu IP Externo: " >> "%OUTPUT_FILE%"
curl -s api.ipify.org >> "%OUTPUT_FILE%"
echo. >> "%OUTPUT_FILE%"
echo. >> "%OUTPUT_FILE%"

echo --- Configurações de IP Local --- >> "%OUTPUT_FILE%"
ipconfig /all | findstr /C:"Endereço IPv4" /C:"Máscara de Sub-rede" /C:"Gateway Padrão" /C:"Servidores DNS" /C:"Descrição" >> "%OUTPUT_FILE%"
echo. >> "%OUTPUT_FILE%"
echo --- Conexões de Rede Ativas --- >> "%OUTPUT_FILE%"
netstat -ano | findstr "ESTABLISHED" >> "%OUTPUT_FILE%"
echo. >> "%OUTPUT_FILE%"

echo [+] Listando programas instalados (Isso pode demorar alguns segundos)...
echo --------------------------------------------------- >> "%OUTPUT_FILE%"
echo PROGRAMAS E RECURSOS INSTALADOS                 >> "%OUTPUT_FILE%"
echo --------------------------------------------------- >> "%OUTPUT_FILE%"
wmic product get name,version /format:table 2>nul >> "%OUTPUT_FILE%"
echo. >> "%OUTPUT_FILE%"

echo [+] Listando arquivos baixados recentemente...
echo --------------------------------------------------- >> "%OUTPUT_FILE%"
echo ARQUIVOS BAIXADOS (Pasta Downloads)            >> "%OUTPUT_FILE%"
echo --------------------------------------------------- >> "%OUTPUT_FILE%"
if exist "%USERPROFILE%\Downloads" (
    dir "%USERPROFILE%\Downloads" /B /O:-D >> "%OUTPUT_FILE%"
) else (
    echo Pasta Downloads não encontrada. >> "%OUTPUT_FILE%"
)
echo. >> "%OUTPUT_FILE%"

echo =================================================== >> "%OUTPUT_FILE%"
echo               FIM DO RELATÓRIO                      >> "%OUTPUT_FILE%"
echo =================================================== >> "%OUTPUT_FILE%"

echo.
echo [Sucesso] Relatório gerado com sucesso em "%OUTPUT_FILE%"!
pause
