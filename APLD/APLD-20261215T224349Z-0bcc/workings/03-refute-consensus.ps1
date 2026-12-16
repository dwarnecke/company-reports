$ErrorActionPreference = 'Stop'
# USD millions. S&P Global Market Intelligence via Simply Wall St, December 15.
[decimal[]]$streetRevenue = @(991,1900,3000)
[decimal[]]$streetEarnings = @(-504.6,-163.0,-37.2)
[decimal[]]$publishedEPS = @(-1.61,-0.52,0.11)
[decimal]$actualQ1Revenue = 341.875
[decimal]$actualQ1CommonContinuing = -221.028
[datetime]$valuationCutoff = '2026-12-15'
[datetime]$fy27Start = '2026-06-01'
[datetime]$fy28Start = '2027-06-01'
[datetime]$fy29Start = '2028-06-01'
[datetime]$fy30Start = '2029-06-01'
. "$PSScriptRoot\03-refute-audit.ps1" -FunctionsOnly
$cases = @{}
foreach($id in 'A','B','C','D','E') { $cases[$id] = Invoke-Audit $id 7 $publishedR }
$periodOneStart = $valuationCutoff.AddDays(1)
$periodTwoStart = $periodOneStart.AddYears(1)
$periodThreeStart = $periodTwoStart.AddYears(1)
$fy27Days = [decimal]($fy28Start-$fy27Start).Days
$fy28Days = [decimal]($fy29Start-$fy28Start).Days
$fy29Days = [decimal]($fy30Start-$fy29Start).Days
$remaining27 = [decimal]($fy28Start-$periodOneStart).Days
$early28 = [decimal]($periodTwoStart-$fy28Start).Days
$remaining28 = [decimal]($fy29Start-$periodTwoStart).Days
$early29 = [decimal]($periodThreeStart-$fy29Start).Days
$p1Sources = @(($remaining27/$fy27Days),($early28/$fy28Days))
$p2Sources = @(($remaining28/$fy28Days),($early29/$fy29Days))

$rebased = @(
    [pscustomobject]@{Revenue=$streetRevenue[0]*$p1Sources[0]+$streetRevenue[1]*$p1Sources[1]; Earnings=$streetEarnings[0]*$p1Sources[0]+$streetEarnings[1]*$p1Sources[1]}
    [pscustomobject]@{Revenue=$streetRevenue[1]*$p2Sources[0]+$streetRevenue[2]*$p2Sources[1]; Earnings=$streetEarnings[1]*$p2Sources[0]+$streetEarnings[2]*$p2Sources[1]}
)
"P1 weights $remaining27/$fy27Days and $early28/$fy28Days"
"P2 weights $remaining28/$fy28Days and $early29/$fy29Days"
for($index=0;$index -lt 2;$index++){
    $p=$index+1
    $consensus=$rebased[$index]
    $base=$cases.B.Years[$index]
    $gap=$consensus.Earnings-$base.Common
    $scale=($consensus.Revenue-$base.Revenue)*$base.Common/$base.Revenue
    [decimal]$weightedSales=0; [decimal]$weightedEarnings=0
    foreach($id in 'A','B','C','D'){
        $weightedSales += [decimal]$plans[$id].Prob*$cases[$id].Years[$index].Revenue
        $weightedEarnings += [decimal]$plans[$id].Prob*$cases[$id].Years[$index].Common
    }
    'P{0} consensus {1:F3} {2:F3} {3:F4}; weighted {4:F3} {5:F3} {6:F4}; B {7:F3} {8:F3} {9:F4}; gap {10:F3} scale {11:F3} combined basis and margin {12:F3}' -f $p,$consensus.Revenue,$consensus.Earnings,($consensus.Earnings/$grossShares),$weightedSales,$weightedEarnings,($weightedEarnings/$grossShares),$base.Revenue,$base.Common,($base.Common/$grossShares),$gap,$scale,($gap-$scale)
}
$remainingFY27Days = [decimal]($fy28Start-[datetime]'2026-09-01').Days
$revenueStub = ($streetRevenue[0]-$actualQ1Revenue)*$remaining27/$remainingFY27Days+$streetRevenue[1]*$p1Sources[1]
$earningsStub = ($streetEarnings[0]-$actualQ1CommonContinuing)*$remaining27/$remainingFY27Days+$streetEarnings[1]*$p1Sources[1]
'P1 alternative, remove reported August quarter first: {0:F3} {1:F3} {2:F4}' -f $revenueStub,$earningsStub,($earningsStub/$grossShares)
'P1 and P2 delta comparisons use normalized earnings to common, not the vendor EPS line.'
[decimal]$probability = 0; [decimal]$printWeighted = 0; [decimal]$rawWeighted = 0
$names=@{A='Power-led expansion'; B='Contracted platform'; C='Tenant credit reset'; D='Delivery reset'; E='Capital restructuring'}
$formatted = foreach($id in 'A','B','C','D','E'){
    $path=$plans[$id]
    $case=$cases[$id]
    $fair = [math]::Round([decimal]$case.Fair,2,[MidpointRounding]::AwayFromZero)
    $probability += [decimal]$path.Prob
    $printWeighted += [decimal]$path.Prob*$fair
    $rawWeighted += [decimal]$path.Prob*$case.Fair
    $invariant = [System.Globalization.CultureInfo]::InvariantCulture
    $probText = ([decimal]$path.Prob).ToString('F2',$invariant)
    $valueText = $fair.ToString('F2',$invariant)
    '{' + '"name":"' + $names[$id] + '","probability":' + $probText + ',"fair_value":' + $valueText + '}'
}
$json = '[' + ($formatted -join ',') + ']'
$parsed = ConvertFrom-Json -InputObject $json
if($parsed.Count -ne 5 -or $probability -ne 1){throw 'Count or probabilities'}
$ids=@('A','B','C','D','E')
[decimal]$jsonWeighted=0
for($index=0;$index -lt $parsed.Count;$index++){
    $entry=$parsed[$index]
    $id=$ids[$index]
    if((($entry.PSObject.Properties.Name | Sort-Object) -join ',') -ne 'fair_value,name,probability' -or $entry.name -ne $names[$id] -or [decimal]$entry.probability -ne [decimal]$plans[$id].Prob -or [decimal]$entry.fair_value -ne [math]::Round([decimal]$cases[$id].Fair,2,[MidpointRounding]::AwayFromZero)){
        throw "JSON schema or value discrepancy in $id, entry $($entry | ConvertTo-Json -Compress), keys $($entry.PSObject.Properties.Name -join ','), expected $($names[$id]), prob $($plans[$id].Prob), fair $($cases[$id].Fair)."
    }
    $jsonWeighted+=[decimal]$entry.probability*[decimal]$entry.fair_value
}
$rounding=[MidpointRounding]::AwayFromZero
if([math]::Round($printWeighted,2,$rounding) -ne [math]::Round($rawWeighted,2,$rounding) -or $jsonWeighted -ne $printWeighted){throw 'Weighted arithmetic mismatch'}
'Printed outcomes weighted {0:F8}; unrounded weighted {1:F8}; checked formatted weighted {2:F2}; prob {3:F9}' -f $printWeighted,$rawWeighted,$jsonWeighted,$probability
Set-Content -LiteralPath "$PSScriptRoot\03-refute-outcomes-validated.json" -Value $json
'End-period balances'
foreach($id in 'A','B','C','D'){
    $case=$cases[$id]
    $first=$case.Years[0]; $last=$case.Years[-1]
    'Path {0}: start {1:F2} debt {2:F2} PPE {3:F2} WC {4:F2} Other {5:F2} first margin {6:P2}; last assets {7:F2} debt {8:F2} pref {9:F2} NCI {10:F2} common {11:F2}, last margin {12:P2}, discount factor {13:F9}' -f $id,($first.Assets-$first.Invest),($first.Debt-$first.DebtFlow),($first.PPE-$first.Capex+$first.DA),($first.WC-$first.WCChange),($first.Other-$first.OtherChange),($first.EBIT/$first.Revenue),$last.Assets,$last.Debt,$last.Pref,$last.Minority,$last.CommonBook,($last.EBIT/$last.Revenue),$case.TerminalDisc
}
'Raw JSON follows'
$json
'Anchor checks'
'Cloud P1 capex {0:F3}; escrow principal cash price {1:F5}, debt-based interest {2:F3}; terminal R reinvest percentage {3:P6}' -f ([decimal]2300*([datetime]'2027-08-31'-$valuationCutoff).Days/365),$escrowCashPrice,($contractDebt*[decimal]0.085*$escrowTermFraction),($terminalGrowth/$publishedR)








