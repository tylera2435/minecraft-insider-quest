# Minecraft Server Auto-Backup Script
# Runs every 20 minutes, keeps only the last backup

param(
    [string]$ServerDir = "C:\Users\Aiden\MinecraftServer",
    [string]$BackupDir = "C:\Users\Aiden\MinecraftServer\backups"
)

# Create backups directory if it doesn't exist
if (-not (Test-Path $BackupDir)) {
    New-Item -ItemType Directory -Path $BackupDir | Out-Null
}

# Generate timestamp for backup name
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backupName = "backup_$timestamp"
$backupPath = Join-Path $BackupDir $backupName

# Create backup using the existing backup script
Set-Location $ServerDir
.\backup-server.ps1

Write-Host "Backup created: $backupName"

# Find all backups (excluding the latest which is the current world state)
$backups = Get-ChildItem $BackupDir -Directory | Sort-Object Name -Descending

# If we have more than 2 backups (old + current), delete the oldest ones
# We keep: latest backup + the one from 20 minutes ago (so we don't delete too aggressively)
if ($backups.Count -gt 2) {
    # Keep the 2 most recent backups
    for ($i = 2; $i -lt $backups.Count; $i++) {
        $oldBackup = $backups[$i]
        Remove-Item -Recurse -Force $oldBackup.FullName
        Write-Host "Deleted old backup: $($oldBackup.Name)"
    }
}

# Update chat with backup status (via management server or file log)
$logEntry = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Backup completed: $backupName"
Add-Content -Path "$ServerDir\backup-log.txt" -Value $logEntry

Write-Host "Auto-backup cycle complete"