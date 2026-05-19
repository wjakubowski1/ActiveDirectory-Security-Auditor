# ====================================================================
# Active Directory Security Posture Auditor
# ====================================================================
# This script performs a baseline security audit of the local Windows
# Server environment and Active Directory configurations.

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "   Active Directory Security Posture Auditor" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan

# Check Windows Firewall Profiles Status
Write-Host "`n[*] Checking Windows Firewall Status..." -ForegroundColor Yellow
$firewallProfiles = Get-NetFirewallProfile

foreach ($profile in $firewallProfiles) {
    if ($profile.Enabled -eq $true) {
        Write-Host "    [+] $($profile.Name) Profile: ENABLED" -ForegroundColor Green
    } else {
        Write-Host "    [-] $($profile.Name) Profile: DISABLED (SECURITY WARNING!)" -ForegroundColor Red
    }
}

# Check Active Directory Domain Password Policy
Write-Host "`n[*] Checking Domain Password Policy..." -ForegroundColor Yellow
try {
    $pwdPolicy = Get-ADDefaultDomainPasswordPolicy
    Write-Host "    [+] Minimum Password Length: $($pwdPolicy.MinPasswordLength) characters" -ForegroundColor White
    Write-Host "    [+] Password History Count:  $($pwdPolicy.PasswordHistoryCount) remembered passwords" -ForegroundColor White
    
    if ($pwdPolicy.ComplexityEnabled -eq $true) {
        Write-Host "    [+] Complexity Enabled:      TRUE" -ForegroundColor Green
    } else {
        Write-Host "    [-] Complexity Enabled:      FALSE (SECURITY WARNING!)" -ForegroundColor Red
    }
} catch {
    Write-Host "    [-] Error: Active Directory module not found. Is this a Domain Controller?" -ForegroundColor Red
}

# Audit 'Domain Admins' Group Members
Write-Host "`n[*] Auditing 'Domain Admins' Group Members..." -ForegroundColor Yellow
try {
    $domainAdmins = @(Get-ADGroupMember -Identity "Domain Admins")
    
    foreach ($admin in $domainAdmins) {
        Write-Host "    [!] Highly Privileged Account Found: $($admin.Name)" -ForegroundColor DarkCyan
    }
    
    $adminCount = $domainAdmins.Count
    Write-Host "    [*] Total Domain Admins: $adminCount" -ForegroundColor White
    
} catch {
    Write-Host "    [-] Error: Could not retrieve Domain Admins. Ensure AD module is loaded." -ForegroundColor Red
}

Write-Host "`n==================================================" -ForegroundColor Cyan
Write-Host "   Audit Completed!" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
