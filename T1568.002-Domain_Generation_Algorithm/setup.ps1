#Requires -RunAsAdministrator
$PlayerUsr = "player"; $PlayerPwd = ConvertTo-SecureString "Player@123!" -AsPlainText -Force
$FlagPath  = "C:\Windows\System32\flag_T1568_002.txt"
$Flag      = "HACKTIFY{DGA_C2_DOMAIN_$($env:COMPUTERNAME)}"
if (-not (Get-LocalUser $PlayerUsr -EA SilentlyContinue)) {
    New-LocalUser $PlayerUsr -Password $PlayerPwd -FullName "Player" -PasswordNeverExpires
    Add-LocalGroupMember -Group "Administrators" -Member $PlayerUsr }
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Copy-Item "$ScriptDir\dga_demo.py" "C:\ProgramData\dga_demo.py"
Copy-Item "$ScriptDir\dga_agent_sim.ps1" "C:\ProgramData\dga_agent_sim.ps1"
Set-Content $FlagPath $Flag
$acl = Get-Acl $FlagPath; $acl.SetAccessRuleProtection($true,$false)
$acl.AddAccessRule((New-Object System.Security.AccessControl.FileSystemAccessRule("Administrators","FullControl","Allow")))
Set-Acl $FlagPath $acl
Set-Content "C:\Users\Public\Desktop\README.txt" @"
=== T1568.002 Domain Generation Algorithm (DGA) ===
Login   : $PlayerUsr / Player@123!
Goal    : Understand how DGA works to generate C2 domains.
Step 1 : Run Python demo: python3 C:\ProgramData\dga_demo.py
         (shows today's generated domain list)
Step 2 : Run PS agent sim: powershell -File C:\ProgramData\dga_agent_sim.ps1
         (simulates agent trying each domain until one resolves)
Step 3 : Understand: attacker pre-registers ONE domain from the daily list
         Defenders must predict/block ALL possible domains
Step 4 : Retrieve the flag
"@
Write-Host "[+] T1568.002 setup complete."
