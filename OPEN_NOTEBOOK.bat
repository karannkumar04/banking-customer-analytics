@echo off
rem Sets the project up the first time, then opens the notebook in your browser. Double-click this file.
setlocal
cd /d "%~dp0"
if exist .venv\Scripts\jupyter-notebook.exe goto run
set PY=
where py >nul 2>nul && set PY=py -3
if not defined PY where python >nul 2>nul && set PY=python
if not defined PY echo Install Python 3.11 or newer from python.org, then run this again.& goto fail
%PY% -c "import sys; sys.exit(sys.version_info < (3, 11))" || (echo Python 3.11 or newer is needed.& goto fail)
echo First run: installing packages. This can take a few minutes.
if not exist .venv %PY% -m venv .venv || goto fail
.venv\Scripts\python -m pip install -q -r requirements.txt || goto fail
echo ok> .venv\ready
:run
echo Keep this window open while you use the notebook.
.venv\Scripts\python -m notebook Banking_Customer_Analytics.ipynb %* || goto fail
exit /b 0
:fail
echo.
echo The notebook did not open. The message above says why.
pause
exit /b 1
