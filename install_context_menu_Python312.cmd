@echo off
@color 71

chcp 65001

cd %~dp0
set arg1=%~1

REG ADD "HKCR\*\shell\Add_date" /ve /t REG_SZ /d "Добавить текущую дату к имени" /f
REG ADD "HKCR\*\shell\Add_date" /v "Icon" /t REG_SZ /d "%~dp0\rename.ico" /f
REG ADD "HKCR\*\shell\Add_date" /v "Position" /t REG_SZ /d "Top" /f

REG ADD "HKCR\*\shell\Add_date\command" /ve /t REG_SZ /d "\"C:\Python312\python.exe\" \"%~dp0Add_date.py\" \"%%1\"" /f

@REM Directory
REG ADD "HKCR\Directory\shell\Add_date" /ve /t REG_SZ /d "Добавить текущую дату к имени" /f
REG ADD "HKCR\Directory\shell\Add_date" /v "Icon" /t REG_SZ /d "%~dp0\rename.ico" /f
REG ADD "HKCR\Directory\shell\Add_date" /v "Position" /t REG_SZ /d "Top" /f

REG ADD "HKCR\Directory\shell\Add_date\command" /ve /t REG_SZ /d "\"C:\Python312\python.exe\" \"%~dp0Add_date.py\" \"%%v\"" /f


REM [HKEY_CLASSES_ROOT\*\shell\Add_date]
REM @="Добавить текущую дату к имени"
REM "Icon"="D:\\YandexDisk\\_Projects_Py\\Add_date\\rename.ico"
REM "Position"="Top"

REM [HKEY_CLASSES_ROOT\*\shell\Add_date\command]
REM @="\"C:\\Python312\\python.exe\" \"D:\\YandexDisk\\_Projects_Py\\Add_date\\Add_date.py\" \"%1\""


@REM Directory
REM [HKEY_CLASSES_ROOT\Directory\shell\Add_date]
REM @="Добавить текущую дату к имени"
REM "Icon"="D:\\YandexDisk\\_Projects_Py\\Add_date\\rename.ico"
REM "Position"="Top"

REM [HKEY_CLASSES_ROOT\Directory\shell\Add_date\command]
REM @="\"C:\\Python312\\python.exe\" \"D:\\YandexDisk\\_Projects_Py\\Add_date\\Add_date.py\" \"%v\""
