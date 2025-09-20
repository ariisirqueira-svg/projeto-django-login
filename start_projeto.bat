@echo off
setlocal
REM Vai para a pasta onde este .bat está
cd /d "%~dp0"

REM Confere se é a pasta certa (precisa existir manage.py)
if not exist "manage.py" (
  echo [ERRO] Rode este .bat DENTRO da pasta do projeto (onde fica o manage.py).
  pause
  exit /b 1
)

REM Ativa o venv pelo CMD (não precisa liberar scripts do PowerShell)
call ".\.venv\Scripts\activate.bat" || (
  echo [ERRO] Nao achei .venv\Scripts\activate.bat. Crie o venv com: py -m venv .venv
  pause
  exit /b 1
)

REM Sobe o servidor
py manage.py runserver