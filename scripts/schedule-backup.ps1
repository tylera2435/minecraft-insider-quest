# Schedule Minecraft Backup Task
# Run this once to set up the 20-minute backup schedule

$taskName = "MinecraftAutoBackup"
$scriptPath = "C:\Users\Aiden\MinecraftServer\auto-backup.ps1"

# Create the scheduled task
$action = New-ScheduledTaskAction -Execute "PowerShell.exe" -Argument "-ExecutionPolicy Bypass -File `"$scriptPath`""
$trigger = New-ScheduledTaskTrigger -Once -At (Get-Date) -RepetitionInterval (New-TimeSpan -Minutes 20) -RepetitionDuration (New-TimeSpan -Days 365)
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable

Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Settings $settings -Description "Auto-backup Minecraft server every 20 minutes" -User $env:USERNAME -RunLevel Highest -Force

Write-Host "Scheduled task '$taskName' created to run every 20 minutes"
Write-Host "To view: Get-ScheduledTask -TaskName $taskName"
Write-Host "To stop: Unregister-ScheduledTask -TaskName $taskName -Confirm:`$false"