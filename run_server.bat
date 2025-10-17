@echo off
echo Python Web Uygulamasi Baslatiliyor...
echo.

REM Sanal ortami aktiflestirir
if exist venv\Scripts\activate.bat (
    echo Sanal ortam aktiflestirildi.
    call venv\Scripts\activate.bat
) else (
    echo Sanal ortam bulunamadi. Olusturuluyor...
    python -m venv venv
    call venv\Scripts\activate.bat
    echo Bagimliliklar yukleniyor...
    pip install -r requirements.txt
)

echo.
echo Uygulama baslatiliyor...
echo Tarayicinizda http://localhost:5000 adresini acin
echo Durdurmak icin Ctrl+C basin
echo.

python example_app.py

pause