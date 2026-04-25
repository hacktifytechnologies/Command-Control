# T1568.002 – DGA Agent Simulation
# Generates daily domain list and tries each until one resolves
function Get-DGADomains {
    param($Date = (Get-Date), $Count = 10)
    $domains = @()
    $seed = "HacktifyC2Seed_$($Date.Year)_$($Date.Month)_$($Date.Day)"
    for ($i = 0; $i -lt $Count; $i++) {
        $hash = [System.Security.Cryptography.MD5]::Create()
        $bytes = [System.Text.Encoding]::UTF8.GetBytes("${seed}_$i")
        $h = [BitConverter]::ToString($hash.ComputeHash($bytes)) -replace '-','' | Select-Object -First 12
        $domains += ($h.ToLower().Substring(0,12) + ".com")
    }
    return $domains
}

$domains = Get-DGADomains -Count 10
Write-Host "[*] Today's DGA domain list (agent tries each):"
foreach ($d in $domains) {
    Write-Host "  Trying: $d"
    try {
        $null = [Net.Dns]::GetHostAddresses($d)
        Write-Host "[+] RESOLVED: $d — this is the active C2!" -ForegroundColor Green
        break
    } catch {
        Write-Host "  [-] NXDOMAIN: $d" -ForegroundColor Gray
    }
}
Write-Host ""
Write-Host "[*] Flag: $(Get-Content 'C:\Windows\System32\flag_T1568_002.txt' 2>$null)"
