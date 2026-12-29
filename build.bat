@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || exit /b 1

call :build windows amd64 .exe || goto done
call :build darwin amd64 || goto done
call :build linux amd64 || goto done
call :build darwin arm64

:done
set "result=%errorlevel%"
popd
exit /b %result%

:build
set "GOOS=%1"
set "GOARCH=%2"
go build -o "build\tinydfs-%GOARCH%-%GOOS%%3" ./tinydfs
exit /b %errorlevel%
