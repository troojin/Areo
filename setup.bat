@echo off
title Areo Setup
if "%~1"=="" (
    echo Usage: run.bat yourfile.ts
    exit /b 1
)

if not exist node_modules (
    echo Installing ts-node, typescript, and @types/node...
    call npm install -D typescript ts-node @types/node
)

npx ts-node %1