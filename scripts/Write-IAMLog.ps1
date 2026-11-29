
# ==========================================
# Edward Technologies - IAM Audit Logging
# ==========================================

function Write-IAMLog {
    param (
        [string]$Action,
        [string]$Username,
        [string]$Status,
        [string]$Details = ""
    )

    $LogFile = "C:\IAM-Automation\Logs\IAM-Audit.log"

    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    $LogEntry = "$Timestamp | $Action | $Username | $Status | $Details"

    Add-Content -Path $LogFile -Value $LogEntry
}
