@echo off
cls
echo Eawear Yonetim Programi baslatiliyor...

:: Gerekli dosyalarin oldugundan emin ol
if not exist mysql-connector-j-9.4.0.jar (
    echo MySQL JDBC Surucusu bulunamadi.
    goto end
)
if not exist jcalendar-1.4.jar (
    echo JCalendar kutuphanesi bulunamadi.
    goto end
)

:: Programi calistir
java -cp ".;mysql-connector-j-9.4.0.jar;jcalendar-1.4.jar" EawearGUI

:end
echo.
pause