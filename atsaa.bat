@echo off
chcp 65001 >nul
color 0A
title Anlik Tehdit ve Surec Analiz Araci
setlocal enabledelayedexpansion

:: ============================================================
::  ANLIK TEHDIT VE SUREC ANALIZ ARACI (ATSAA)
::  Egitim ve kisisel sistem analizi amaciyla hazirlanmistir.
:: ============================================================

:: --- Supheli olarak izlenecek anahtar kelimeler (ornek liste) ---
set "SUSPECT_LIST=keylogger rat netcat nc.exe mimikatz meterpreter ncat cryptor stealer trojan backdoor"

:MENU
cls
echo ============================================================
echo           ANLIK TEHDIT VE SUREC ANALIZ ARACI (ATSAA)
echo ============================================================
echo.
echo   [1] Supheli / Potansiyel Zararli Surecleri Tara
echo   [2] Aktif Dis Baglantilari Listele (ESTABLISHED)
echo   [3] Tum Calisan Uygulamalari (PID ile) Goster
echo   [4] PID Numarasi ile Surec Sonlandir (taskkill)
echo   [5] Cikis
echo.
echo ============================================================
set /p secim="Bir secenek girin (1-5): "

if "%secim%"=="1" goto SCAN_SUSPECT
if "%secim%"=="2" goto SCAN_NET
if "%secim%"=="3" goto SHOW_ALL
if "%secim%"=="4" goto KILL_PID
if "%secim%"=="5" goto EXIT
goto MENU

:: ============================================================
:: 1) Supheli surec / gecici klasor taramasi
:: ============================================================
:SCAN_SUSPECT
cls
echo ============================================================
echo   [1] SUPHELI SUREC VE GECICI KLASOR TARAMASI
echo ============================================================
echo.
set "found=0"

echo --- Anahtar Kelime Taramasi (isim bazli) ---
for %%K in (%SUSPECT_LIST%) do (
    tasklist /fi "imagename eq *%%K*" 2>nul | findstr /i "%%K" >nul
    if not errorlevel 1 (
        echo [UYARI] Supheli isimle eslesen surec bulundu: %%K
        tasklist /fi "imagename eq *%%K*" /fo table
        set "found=1"
        echo.
    )
)

echo.
echo --- AppData / Temp Klasorunden Calisan Uygulamalar ---
for /f "tokens=2,*" %%A in ('tasklist /v /fo list ^| findstr /i "Resim Image"') do (
    rem bu blok asagidaki wmic dongusu ile degistirildi
)

wmic process get ProcessId,ExecutablePath 2>nul | findstr /i "AppData Temp" > "%temp%\_atsaa_tmp.txt"
if exist "%temp%\_atsaa_tmp.txt" (
    for /f "usebackq delims=" %%L in ("%temp%\_atsaa_tmp.txt") do (
        echo [UYARI] Gecici/AppData konumundan calisan surec: %%L
        set "found=1"
    )
    del "%temp%\_atsaa_tmp.txt" >nul 2>&1
)

if "%found%"=="0" (
    echo [TEMIZ] Taranan listeye gore supheli bir surece rastlanmadi.
    echo Not: Bu tarama basit isim/konum eslestirmesine dayanir,
    echo kapsamli bir antivirus/EDR analizinin yerini tutmaz.
)

echo.
pause
goto MENU

:: ============================================================
:: 2) Aktif dis baglantilar (ESTABLISHED)
:: ============================================================
:SCAN_NET
cls
echo ============================================================
echo   [2] AKTIF DIS BAGLANTILAR (ESTABLISHED)
echo ============================================================
echo.
echo  Protokol   Yerel Adres            Uzak Adres (IP:Port)      Durum         PID
echo ------------------------------------------------------------------------------
netstat -ano | findstr /i "ESTABLISHED"
echo ------------------------------------------------------------------------------
echo.
echo Ipucu: Yukaridaki PID'nin hangi uygulamaya ait oldugunu gormek icin
echo        3 numarali menuyu kullanabilir, supheli bulursaniz 4 numarali
echo        menuden PID ile sonlandirabilirsiniz.
echo.
pause
goto MENU

:: ============================================================
:: 3) Tum calisan uygulamalar (PID ile)
:: ============================================================
:SHOW_ALL
cls
echo ============================================================
echo   [3] TUM CALISAN UYGULAMALAR (PID ile)
echo ============================================================
echo.
tasklist /fo table
echo.
pause
goto MENU

:: ============================================================
:: 4) PID ile surec sonlandirma
:: ============================================================
:KILL_PID
cls
echo ============================================================
echo   [4] PID NUMARASI ILE SUREC SONLANDIR
echo ============================================================
echo.
tasklist /fo table
echo.
set /p killpid="Sonlandirmak istediginiz PID numarasini girin (iptal icin 0): "

if "%killpid%"=="0" goto MENU

tasklist /fi "PID eq %killpid%" 2>nul | findstr /i "%killpid%" >nul
if errorlevel 1 (
    echo [HATA] Bu PID numarasina sahip bir surec bulunamadi.
    pause
    goto MENU
)

echo.
set /p onay="PID %killpid% sonlandirilacak. Emin misiniz? (E/H): "
if /i "%onay%"=="E" (
    taskkill /PID %killpid% /F
    echo.
    echo Islem tamamlandi.
) else (
    echo Islem iptal edildi.
)
echo.
pause
goto MENU

:: ============================================================
:: 5) Cikis
:: ============================================================
:EXIT
cls
echo Program kapatiliyor...
timeout /t 1 >nul
exit