@echo off
setlocal
rem Compila o SDIO (x64 Release): 1) 7zip.lib (C)  2) 7zipcpp.lib (C++)  3) install64.exe  4) SDI_x64R.exe
rem Requer Visual Studio 2022 (ou Build Tools) com "Desenvolvimento para desktop com C++".
set "VCVARS="
for %%P in ("%ProgramFiles(x86)%\Microsoft Visual Studio\2022\BuildTools" "%ProgramFiles%\Microsoft Visual Studio\2022\Community" "%ProgramFiles%\Microsoft Visual Studio\2022\Professional" "%ProgramFiles%\Microsoft Visual Studio\2022\Enterprise") do (
  if exist "%%~P\VC\Auxiliary\Build\vcvars64.bat" if not defined VCVARS set "VCVARS=%%~P\VC\Auxiliary\Build\vcvars64.bat"
)
if not defined VCVARS ( echo Visual Studio 2022 com C++ nao encontrado. & exit /b 1 )
call "%VCVARS%" >nul || exit /b 1
set "ROOT=%~dp0"

echo [1/4] 7zip.lib
set "C=%ROOT%external\SevenZ\build\C"
set "O=%ROOT%obj\Release_x64\7zip"
if not exist "%O%" mkdir "%O%"
if not exist "%ROOT%lib\Release_x64" mkdir "%ROOT%lib\Release_x64"
pushd "%O%"
cl /nologo /c /O2 /MT /DZ7_ST /D_CRT_SECURE_NO_WARNINGS /DNDEBUG /DWIN32 /I"%C%" ^
 "%C%\7zAlloc.c" "%C%\7zArcIn.c" "%C%\7zBuf.c" "%C%\7zBuf2.c" "%C%\7zCrc.c" "%C%\7zCrcOpt.c" "%C%\7zDec.c" "%C%\7zFile.c" "%C%\7zStream.c" ^
 "%C%\Alloc.c" "%C%\Bcj2.c" "%C%\Bra.c" "%C%\Bra86.c" "%C%\BraIA64.c" "%C%\CpuArch.c" "%C%\Delta.c" "%C%\LzFind.c" "%C%\LzmaDec.c" "%C%\LzmaEnc.c" ^
 "%C%\Lzma2Dec.c" "%C%\Lzma86Dec.c" "%C%\Lzma86Enc.c" "%C%\Ppmd7.c" "%C%\Ppmd7Dec.c" "%C%\Sha256.c" "%C%\Sha256Opt.c" "%C%\Sort.c" "%C%\Threads.c" || exit /b 1
lib /nologo /OUT:"%ROOT%lib\Release_x64\7zip.lib" *.obj || exit /b 1
popd

echo [2/4] 7zipcpp.lib (extracao 7z: codigo C++ do 7-Zip em external\SevenZ\build\CPP)
set "CP=%ROOT%external\SevenZ\build\CPP"
set "O2=%ROOT%obj\Release_x64\7zipcpp"
if not exist "%O2%" mkdir "%O2%"
pushd "%O2%"
rem arquivos C++ (sem as telas GUI/FileManager) + fontes C extras que o 7zip.lib nao tem
dir /s /b "%CP%\*.cpp" | findstr /v /i /c:"\FileManager" /c:"\GUI" /c:"\Bundles" /c:"CompressCall" /c:"StdAfx.cpp" /c:"DllExports" > list.txt
for %%F in ("%C%\*.c") do echo %%F| findstr /r /i /c:"\\Blake2" /c:"\\Sha3" /c:"\\Xxh" /c:"\\ZstdDec" /c:"\\Md5" /c:"\\Sha512" /c:"\\SwapBytes" /c:"\\Aes" /c:"\\7zCrc" /c:"\\CpuArch" /c:"\\LzmaLib" /c:"\\Ppmd7" /c:"\\Ppmd8" /c:"\\Sha1Opt" /c:"\\Sha256" /c:"\\XzCrc64Opt" >nul || echo %%F>> list.txt
cl /nologo /c /O2 /MT /std:c++17 /EHsc /MP /DNDEBUG /DWIN32 /DUNICODE /D_UNICODE /D_CRT_SECURE_NO_WARNINGS /DZ7_ST /I"%CP%" /I"%C%" @list.txt || exit /b 1
lib /nologo /OUT:"%ROOT%lib\Release_x64\7zipcpp.lib" *.obj || exit /b 1
popd

echo [3/4] install64.exe
pushd "%ROOT%source"
cl /nologo /O1 /MT /D_CRT_SECURE_NO_WARNINGS /DUNICODE /D_UNICODE install64.c /Fe:..\resources\install64.exe /link /SUBSYSTEM:WINDOWS newdev.lib setupapi.lib shell32.lib advapi32.lib user32.lib || exit /b 1
del /q install64.obj 2>nul
popd

echo [4/4] SDI_x64R.exe
pushd "%ROOT%project\vs_sdi"
msbuild SDI.vcxproj /m /p:Configuration=Release /p:Platform=x64 /p:PlatformToolset=v143 /v:minimal /nologo /nr:false || exit /b 1
popd
echo.
echo Pronto: %ROOT%SDI_x64R.exe
echo Para usar, copie o exe para uma pasta com a pasta tools\SDIO (idiomas e temas), drivers\ e indexes\.
