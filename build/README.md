# Mamad OS — Windows 10 customization build

This folder contains the first reproducible build components for Mamad OS.

## Target
- Base: genuine Windows 10 Pro 22H2 installation media (22H2 / build 19045).
- Architecture: x64.
- Goal: a familiar Windows desktop with Mamad OS branding and user-controlled updates.
- No Microsoft account is required by the customization script; account setup remains in Windows Setup.

## Current status
This is a **customization starter**, not an installable ISO. A genuine Windows 10 ISO is required as the base, and the final image must be assembled and tested on a Windows build machine or VM. This repository does not include Microsoft's Windows files or license.

## Apply
1. Install Windows 10 Pro 22H2 from media you are licensed to use.
2. Open PowerShell as Administrator.
3. Run:
   `Set-ExecutionPolicy -Scope Process Bypass`
   ` .\MamadOS-Setup.ps1`
4. Restart Windows.

The script changes Windows Update to notify before downloading/installing and prevents automatic restart while a user is signed in. It does not disable security updates or bypass Windows licensing.

## Planned next steps
- Add signed branding assets and OEM information.
- Add an optional unattended setup file.
- Build and test a bootable ISO from a user-supplied, licensed Windows source.
