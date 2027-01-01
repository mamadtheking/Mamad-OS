# Mamad OS — graphical update panel
# Windows 10/11 x64 · PowerShell 5.1+
# Manual only: no silent downloads or installations.
[CmdletBinding()]
param([string]$CheckerPath = (Join-Path $PSScriptRoot 'MamadOS-Updater.ps1'))

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()
if (-not (Test-Path -LiteralPath $CheckerPath -PathType Leaf)) {
    [System.Windows.Forms.MessageBox]::Show(('فایل بررسی‌کننده پیدا نشد: ' + $CheckerPath), 'Mamad OS', 'OK', 'Error') | Out-Null
    exit 1
}
$form = New-Object System.Windows.Forms.Form
$form.Text = 'Mamad OS | مرکز به‌روزرسانی'
$form.StartPosition = 'CenterScreen'
$form.Size = New-Object System.Drawing.Size(560, 390)
$form.MinimumSize = New-Object System.Drawing.Size(560, 390)
$form.BackColor = [System.Drawing.Color]::FromArgb(17, 20, 19)
$form.ForeColor = [System.Drawing.Color]::White
$form.RightToLeft = 'Yes'
$form.RightToLeftLayout = $true
$form.Font = New-Object System.Drawing.Font('Segoe UI', 10)
$title = New-Object System.Windows.Forms.Label
$title.Text = 'مرکز به‌روزرسانی Mamad OS'
$title.Font = New-Object System.Drawing.Font('Segoe UI', 19, [System.Drawing.FontStyle]::Bold)
$title.ForeColor = [System.Drawing.Color]::FromArgb(0, 255, 102)
$title.TextAlign = 'MiddleCenter'
$title.Location = New-Object System.Drawing.Point(25, 25)
$title.Size = New-Object System.Drawing.Size(495, 48)
$form.Controls.Add($title)
$subtitle = New-Object System.Windows.Forms.Label
$subtitle.Text = 'نسخه‌های جدید را فقط با اجازهٔ خودت بررسی و نصب کن.'
$subtitle.TextAlign = 'MiddleCenter'
$subtitle.Location = New-Object System.Drawing.Point(35, 85)
$subtitle.Size = New-Object System.Drawing.Size(475, 35)
$subtitle.ForeColor = [System.Drawing.Color]::FromArgb(205, 215, 208)
$form.Controls.Add($subtitle)
$status = New-Object System.Windows.Forms.Label
$status.Text = 'وضعیت: آماده'
$status.TextAlign = 'MiddleCenter'
$status.BorderStyle = 'FixedSingle'
$status.Location = New-Object System.Drawing.Point(55, 145)
$status.Size = New-Object System.Drawing.Size(435, 55)
$status.ForeColor = [System.Drawing.Color]::FromArgb(0, 255, 102)
$status.BackColor = [System.Drawing.Color]::FromArgb(25, 31, 28)
$form.Controls.Add($status)
$check = New-Object System.Windows.Forms.Button
$check.Text = 'بررسی به‌روزرسانی'
$check.Location = New-Object System.Drawing.Point(155, 225)
$check.Size = New-Object System.Drawing.Size(250, 48)
$check.FlatStyle = 'Flat'
$check.FlatAppearance.BorderColor = [System.Drawing.Color]::FromArgb(0, 255, 102)
$check.BackColor = [System.Drawing.Color]::FromArgb(0, 105, 48)
$check.ForeColor = [System.Drawing.Color]::White
$check.Font = New-Object System.Drawing.Font('Segoe UI', 11, [System.Drawing.FontStyle]::Bold)
$form.Controls.Add($check)
$note = New-Object System.Windows.Forms.Label
$note.Text = 'هیچ دانلود یا نصبی بدون تأیید جداگانه انجام نمی‌شود.'
$note.TextAlign = 'MiddleCenter'
$note.Location = New-Object System.Drawing.Point(35, 295)
$note.Size = New-Object System.Drawing.Size(475, 30)
$note.ForeColor = [System.Drawing.Color]::FromArgb(170, 180, 173)
$form.Controls.Add($note)
$check.Add_Click({
    $status.Text = 'وضعیت: بررسی در پنجرهٔ PowerShell باز می‌شود...'
    $check.Enabled = $false
    try {
        $powershell = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
        Start-Process -FilePath $powershell -ArgumentList @('-NoProfile', '-ExecutionPolicy', 'RemoteSigned', '-File', $CheckerPath) -Wait
        $status.Text = 'وضعیت: بررسی تمام شد؛ نتیجه را در پنجرهٔ PowerShell ببین.'
    } catch {
        $status.Text = 'خطا در اجرای بررسی‌کننده.'
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message, 'Mamad OS', 'OK', 'Error') | Out-Null
    } finally { $check.Enabled = $true }
})
[void]$form.ShowDialog()