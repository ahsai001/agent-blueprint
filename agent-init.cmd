@echo off
REM ==============================================================================
REM agent-init: Windows CMD / Batch Wrapper
REM Quick wrapper for agent-init.ps1 on Windows
REM ==============================================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0agent-init.ps1" %*
