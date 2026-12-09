@echo off
chcp 65001 >nul
title 小宇宙播客下载器
cd /d "%~dp0"

rem 有的机器 PATH 里的 python 是精简版，没有 tkinter，双击会一闪而过。
rem 这里先挑一个能 import tkinter 的解释器，再启动。
set "PYEXE="

for %%V in (3.12 3.11 3.10 3.9) do (
    if not defined PYEXE (
        py -%%V -c "import tkinter" >nul 2>&1
        if not errorlevel 1 set "PYEXE=py -%%V"
    )
)

for %%P in (
    "%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
    "%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
    "%LOCALAPPDATA%\Programs\Python\Python310\python.exe"
    "C:\Python312\python.exe"
    "C:\Python311\python.exe"
    "C:\Python310\python.exe"
) do (
    if not defined PYEXE if exist %%P (
        %%P -c "import tkinter" >nul 2>&1
        if not errorlevel 1 set "PYEXE=%%P"
    )
)

if not defined PYEXE (
    python -c "import tkinter" >nul 2>&1
    if not errorlevel 1 set "PYEXE=python"
)

if not defined PYEXE (
    echo.
    echo 没找到带 tkinter 的 Python。
    echo 安装 Python 3.10 或更高版本时，安装界面要勾选 "tcl/tk and IDLE"。
    echo 也可以用免安装的 exe 版本，双击就能开。
    echo.
    pause
    exit /b 1
)

%PYEXE% xiaoyuzhou_watcher.py
if errorlevel 1 pause
