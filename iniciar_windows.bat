@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo  AURA ETIQUETAS - Inicio local
echo.
where py >nul 2>&1
if %errorlevel%==0 (
    set "PYTHON=py -3"
) else (
    where python >nul 2>&1
    if %errorlevel%==0 (
        set "PYTHON=python"
    ) else (
        echo Python no esta instalado. Se intentara instalar Python 3.12 con winget...
        where winget >nul 2>&1
        if errorlevel 1 (
            echo.
            echo No se encontro winget. Instala Python 3.12 o superior desde https://www.python.org/downloads/
            echo Luego vuelve a ejecutar este archivo.
            pause
            exit /b 1
        )
        winget install --id Python.Python.3.12 --exact --scope user --accept-package-agreements --accept-source-agreements
        if errorlevel 1 (
            echo.
            echo No se pudo instalar Python automaticamente.
            echo Instala Python 3.12 o superior desde https://www.python.org/downloads/ y vuelve a ejecutar este archivo.
            pause
            exit /b 1
        )
        set "PYTHON=%LocalAppData%\Programs\Python\Python312\python.exe"
        if not exist "%LocalAppData%\Programs\Python\Python312\python.exe" (
            echo.
            echo Python se instalo, pero no se encontro en la ruta esperada.
            echo Cierra esta ventana, abre una nueva y vuelve a ejecutar iniciar_windows.bat.
            pause
            exit /b 1
        )
    )
)
%PYTHON% --version >nul 2>&1
if errorlevel 1 (
  echo Se requiere Python 3.10 o superior. Instala o repara Python y vuelve a ejecutar este archivo.
  pause
  exit /b 1
)
if not exist ".venv\Scripts\python.exe" (
  echo Preparando entorno local por primera vez...
  %PYTHON% -m venv .venv
  if errorlevel 1 (pause & exit /b 1)
)
echo Verificando dependencias...
".venv\Scripts\python.exe" -m pip install --disable-pip-version-check -r requirements.txt -q
if errorlevel 1 (
  echo No se pudieron instalar las dependencias. Verifica tu conexion.
  pause
  exit /b 1
)
echo Iniciando...
".venv\Scripts\python.exe" app.py
if errorlevel 1 pause
