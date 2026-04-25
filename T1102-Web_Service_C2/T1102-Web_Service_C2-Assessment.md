# T1102 – Web Service C2 | Assessment

## MCQ 1
Using Discord/GitHub/Slack as a C2 channel bypasses security controls because:
A) These services are encrypted  B) Traffic to trusted cloud services is typically whitelisted by firewalls and not inspected  ✅
C) These services block malicious code  D) The API tokens are undetectable

## MCQ 2
A C2 agent polling a GitHub Gist every 60 seconds would appear in logs as:
A) A port scan  B) Regular HTTPS GET requests to api.github.com — indistinguishable from legitimate GitHub usage  ✅
C) A DNS flood  D) An exploit attempt

## MCQ 3
Detection of web service C2 requires:
A) Blocking all GitHub/Discord traffic  B) CASB + UBA to detect unusual API usage patterns (unexpected repos, channels, or posting from server accounts)  ✅
C) Deep packet inspection of all HTTPS  D) IP blocking

## Fill 1
PowerShell cmdlet to make REST API calls to web services:
**Answer:** `Invoke-RestMethod`

## Fill 2
The technique of using legitimate cloud infrastructure to hide C2 traffic is known as:
**Answer:** "Living off the Cloud" (or "cloud-based C2")
