@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION

ECHO "INFINEON TC399X"

::=============================================================================
:: Define Drive/Path Pairs (drive:[PATH])
::=============================================================================
set         "drives=T:[D:\02_Projects\01_TC399X_P],"
set "drives=!drives!R:[D:\02_Projects\11_RTE],"
set "drives=!drives!W:[D:\51_Workspace\WS],"
set "drives=!drives!E:[D:\02_Projects\01_TC399X_MW]"

::=============================================================================
:: Loop through all drives and mount them
:: SETLOCAL — Creates a local scope for environment variables. 
::            Any variables set within this scope won't persist after the 
::            script ends (they're isolated from the rest of the system).
:: ENABLEDELAYEDEXPANSION — Enables delayed variable expansion, 
::            allowing you to use !variable! syntax instead of %variable% 
::to reference variables whose values change during loops.
::=============================================================================
SETLOCAL ENABLEDELAYEDEXPANSION
for %%a in (%drives%) do (
    for /f "tokens=1,2 delims=[]" %%i in ("%%a") do (
        set "new_drive=%%i"
        set "mount_path=%%j"
        
        echo Mounting !new_drive! to !mount_path!
        
        :: Remove possible old drive mapping
        subst !new_drive! /D >NUL 2>&1
        
        :: Mount path as new drive
        subst !new_drive! !mount_path!
    )
)
ENDLOCAL
echo.
echo Mapped drives are:
subst
echo.

pause

