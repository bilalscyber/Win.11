# win11-silentupgrade.ps1
# Windows 11 silent upgrade via Installation Assistant

# ==== Configuration ====
$LogFile = "C:\Windows\Temp\Win11Upgrade.log"
$downloadPath = "C:\Windows\Temp\Windows11InstallationAssistant.exe"
$assistantURL = "https://go.microsoft.com/fwlink/?linkid=2171764"

# ==== Logging Function ====
function Log {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $LogFile -Value "$timestamp : $Message"
}

# ==== Start Logging ====
Log "=== Windows 11 Silent Upgrade Script Started ==="

# ==== Download Installation Assistant ====
Try {
    Log "Downloading Windows 11 Installation Assistant..."
    Invoke-WebRequest -Uri $assistantURL -OutFile $downloadPath -UseBasicParsing
    Log "Download complete: $downloadPath"
}
Catch {
    Log "ERROR: Failed to download Assistant: $_"
    Exit 1
}

# ==== Launch Installation Assistant with Specified Switches ====
Try {
    Log "Launching Installation Assistant with: /QuietInstall /SkipEULA /Auto Upgrade"
    $arguments = "/QuietInstall /SkipEULA /Auto Upgrade"
    Start-Process -FilePath $downloadPath -ArgumentList $arguments -NoNewWindow -Wait
    Log "Assistant launched successfully."
}
Catch {
    Log "ERROR launching Assistant: $_"
    Exit 1
}

Log "=== Script completed. Monitor upgrade progress via Windows Update logs. ==="
