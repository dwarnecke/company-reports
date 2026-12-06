# Compare-stage convention bridge from the corrected probability-weighted value.
# Monetary units are USD millions except per-share values. This imports the
# independently recomputed DCF engine from 04-refute-audit.ps1; that engine uses
# System.Decimal and repeated multiplication for every discount factor.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

# Outside-method inputs.
[decimal]$fundamentalyticsRate = D '0.085'
[decimal]$fundamentalyticsGrowth = D '0.025'
[decimal]$iowaRate = D '0.0855'
[decimal]$restructuringProbability = D '0.03'
[decimal]$restructuringValue = D '0'

function Weighted-Value([decimal]$rate,[decimal]$terminalGrowth,[bool]$holdMoatedR) {
 [decimal]$savedG = $g
 [decimal]$result = $restructuringProbability * $restructuringValue
 $g = $terminalGrowth
 foreach ($c in $cases) {
   [decimal]$savedR = $c.R
   if ($holdMoatedR -and $c.ID -ne 'W3' -and $rate -ne $baseDiscountRate) {
     # RunCase normally shifts a moated R with r for sensitivity analysis. Offset
     # that shift here so the bridge changes the outside discount-rate convention
     # and nothing else. W3 has no moat and therefore retains R=r by policy.
     $c.R = $savedR - ($rate - $baseDiscountRate)
   }
   $x = RunCase $c $rate $true $false $true $true
   $result += $c.Prob * $x.Value
   $c.R = $savedR
 }
 $g = $savedG
 return $result
}

# Required small known check using repeated multiplication.
[decimal]$known = D '1'
[decimal]$knownStep = (D '1') / (D '1.10')
$known *= $knownStep
$known *= $knownStep
Write-Output ('KNOWN 1/(1.10)^2 = {0:N8}' -f [decimal]::Round($known,8))

[decimal]$baseValue = Weighted-Value $baseDiscountRate (D '0.0375') $true
[decimal]$fundRateOnly = Weighted-Value $fundamentalyticsRate (D '0.0375') $true
[decimal]$fundRateAndG = Weighted-Value $fundamentalyticsRate $fundamentalyticsGrowth $true
[decimal]$iowaRateOnly = Weighted-Value $iowaRate (D '0.0375') $true

Write-Output ('BASE corrected weighted value={0:N2}' -f [decimal]::Round($baseValue,2))
Write-Output ('FUND step1 r 9.32% -> 8.50%: value={0:N2}; effect={1:N2}' -f [decimal]::Round($fundRateOnly,2),[decimal]::Round(($fundRateOnly-$baseValue),2))
Write-Output ('FUND step2 g 3.75% -> 2.50% after rate step: value={0:N2}; incremental_effect={1:N2}' -f [decimal]::Round($fundRateAndG,2),[decimal]::Round(($fundRateAndG-$fundRateOnly),2))
Write-Output ('IOWA step1 r 9.32% -> 8.55%: value={0:N2}; effect={1:N2}' -f [decimal]::Round($iowaRateOnly,2),[decimal]::Round(($iowaRateOnly-$baseValue),2))

