@echo off
REM ==========================================================================
REM  Zet alles klaar voor de schermopname van BE-opdracht 04 (Overzicht Allergenen)
REM  Zorg dat WampServer draait (groen icoon) voordat je dit script start.
REM ==========================================================================
cd /d "%~dp0"
set MYSQL=C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe

echo [1/4] Tabellen en testdata aanmaken (database\createscript.sql)...
"%MYSQL%" -u root < database\createscript.sql || goto fout

echo [2/4] Stored procedures aanmaken (database\storedprocedures.sql)...
"%MYSQL%" -u root < database\storedprocedures.sql || goto fout

echo [3/4] Accounts aanmaken (o.a. manager@jamin.nl / jamin1234)...
php artisan migrate --force || goto fout
php artisan db:seed --force || goto fout
php artisan view:clear

echo [4/4] Server starten op http://localhost:8000  (stoppen met Ctrl+C)
start "" http://localhost:8000/login
php artisan serve
goto :eof

:fout
echo.
echo Er ging iets mis. Draait WampServer? Klopt het pad naar mysql.exe bovenaan dit bestand?
pause
