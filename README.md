# System Optimization Scripts

Basic maintenance scripts for Windows and Unix-like systems.

## Structure

- `windows/optimization.bat` - Runs built-in Windows repair and cleanup commands.
- `unix/optimization.sh` - Runs package checks, cleanup, updates, filesystem checks, DNS flush, and optional malware scan.


### Windows

- Run from an elevated Command Prompt (Administrator).
- Uses built-in tools like `sfc`, `DISM`, `chkdsk`, `cleanmgr`, and Windows Defender (`MpCmdRun.exe`).

### Unix/Linux/macOS

- Run with a user that has `sudo` access.
- Script supports package-manager-specific paths (`apt`, `yum`, `brew`) where available.
- Optional malware scan requires `clamscan` (ClamAV).


