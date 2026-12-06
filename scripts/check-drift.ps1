<#
.SYNOPSIS
    Detects configuration drift in Azure Resource Groups against expected state.
#>
param(
    [Parameter(Mandatory=$true)]
    [string]$WorkingDirectory
)

Set-Location $WorkingDirectory
Write-Host "Running Terraform plan for drift detection in $WorkingDirectory..."
terraform plan -detailed-exitcode
if ($LASTEXITCODE -eq 2) {
    Write-Warning "Drift detected! Review changes before next apply."
    exit 2
} elseif ($LASTEXITCODE -eq 0) {
    Write-Host "No drift detected. Infrastructure matches desired state."
} else {
    Write-Error "Terraform plan failed."
    exit 1
}
