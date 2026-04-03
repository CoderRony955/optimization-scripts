@echo off 

echo (1) Starting scan for corrupt files. 
sfc /scannow

echo (2) Starting disk clean-up from temporary and unusal files. 
cleanmgr 

echo (3) Starting operation to scan Windows system corrupted images and fixes them
DISM /Online /Cleanup-Image /CheckHealth 

echo (4) Performing a deep scan for Windows courrpt images, it may takes some time.
DISM /Online /Cleanup-Image /ScanHealth 

echo (5) Starting operation to scan Windows system corrupted images and fixes them
DISM /Online /Cleanup-Image /RestoreHealth 

echo (6) Scan for disk errors
chkdsk C: /f /r 

echo (8) Flushing DNS cache.
ipconfig /flushdns 

echo (9) Starting quick malware scan.
"%ProgramFiles%\Windows Defender\MpCmdRun.exe" -Scan -ScanType 1 
echo Done! Now you can Restart your Windows system.

pause