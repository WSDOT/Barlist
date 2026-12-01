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
REM - BarlistDriver.exe is released as Barlist.exe. Its TargetName isn't Barlist because the Barlist DLL project uses that name in
REM - the same folder: their Barlist.lib and Barlist.pdb files conflict when the solution is rebuilt in Visual Studio
copy /Y %REGFREECOM%\x64\Release\BarlistDriver.exe 	%BINTARGET%\x64\Barlist.exe
xcopy /Y /d %REGFREECOM%\x64\Release\Application.Manifest.Barlist 	%BINTARGET%\x64\
xcopy /Y /d %REGFREECOM%\x64\Release\Barlist.Manifest.BridgeLink 	%BINTARGET%\x64\
