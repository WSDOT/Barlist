REM - Script to prepare for Release

REM - Update Barlist Files
cd %ARPDIR%\Barlist\Barlist
call UpdateBinFiles.bat

cd %ARPDIR%\Barlist\BXF
call UpdateBinFiles.bat

cd %ARPDIR%\Barlist\ExcelExporter
call UpdateBinFiles.bat

REM - Update Barlist Files

cd %ARPDIR%\Barlist
SET BINTARGET=bin
SET REGFREECOM=%ARPDIR%\BridgeLink\RegFreeCOM

REM - Application files
xcopy /Y /d %REGFREECOM%\x64\Release\Barlist.dll 	%BINTARGET%\x64\
xcopy /Y /d %REGFREECOM%\x64\Release\Application.Manifest.Barlist 	%BINTARGET%\x64\
xcopy /Y /d %REGFREECOM%\x64\Release\Barlist.Manifest.BridgeLink 	%BINTARGET%\x64\

REM - The standalone program isn't installed. Remove copies that were staged before (BuildRelease.bat copies everything in bin)
for %%f in (Barlist.exe BarlistDriver.exe) do if exist %BINTARGET%\x64\%%f del /F /Q %BINTARGET%\x64\%%f
