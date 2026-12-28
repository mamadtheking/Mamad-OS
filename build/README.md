# Mamad OS — Windows 10 customization build

This folder contains the first build components for Mamad OS.

## Target
- Base: genuine Windows 10 Pro 22H2 installation media (build 19045).
- Architecture: x64.
- Appearance: inspired by the Windows 11 visual language, with a MamadOS dark theme and neon-green accents.
- This remains Windows 10 underneath; it is not Windows 11 and does not require Windows 11.
- Updates: user-controlled; MamadOS update checks and installs are opt-in.

## Current status
This is a **customization starter**, not an installable ISO. A genuine Windows 10 ISO is required as the base, and the final image must be assembled and tested on a Windows build machine or VM. This repository does not include Microsoft's Windows files or license.

## Apply
1. Install Windows 10 Pro 22H2 from media you are licensed to use.
2. Open PowerShell as Administrator.
3. Run:
   `Set-ExecutionPolicy -Scope Process Bypass`
   `.\MamadOS-Setup.ps1`
4. Restart Windows.

The setup script configures Windows Update to notify before downloading/installing and prevents automatic restart while a user is signed in. It does not disable security updates or bypass Windows licensing.

## Planned next steps
- Implement the full Windows 11-inspired green visual theme using supported Windows 10 customization methods.
- Add signed branding assets and OEM information.
- Build and test a bootable ISO from a user-supplied, licensed Windows source.
