param([switch]$Save)
$ErrorActionPreference = 'Stop'
$shareCount = [decimal]106.285321
$priorTreasury = [decimal]0.0484
$equityPremium = [decimal]0.0462
$growth = [decimal]0.0225
$valuation = Import-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv')
$sourceFiscalQ4 = @{ OldSales=[decimal]319.9; NewSales=[decimal]430; OldNI=[decimal]41.4 }
$sourceFiscalYears = @{ Sales27=[decimal]1419; Sales28=[decimal]1605; NI27=[decimal]102.5; NI28=[decimal]197.9 }
$stub = [decimal]15/92
$stubNI27 = $sourceFiscalYears.NI27*[decimal]15/365
$fy28InP2 = [decimal]351/366
$reportedConsensus = @{
    1 = @{ Revenue=$sourceFiscalYears.Sales27+($sourceFiscalQ4.OldSales-$sourceFiscalQ4.NewSales)*$stub; NI=$sourceFiscalYears.NI27-$stubNI27+$sourceFiscalQ4.OldNI*$stub }
    2 = @{ Revenue=$sourceFiscalQ4.NewSales*$stub+$sourceFiscalYears.Sales28*$fy28InP2; NI=$stubNI27+$sourceFiscalYears.NI28*$fy28InP2 }
}
$caseNames = [ordered]@{A='Haynesville Clears';B='Associated Surplus';C='Constrained Supply';D='Contracted Power';E='Eagle Ford Breaks';F='Capital Restructuring'}
if (1 / ([decimal]1.1 * [decimal]1.1) * 121 -lt [decimal]99.99999) { throw 'Decimal factor test failed' }
function Cent([decimal]$amount) {[math]::Round($amount,2,[MidpointRounding]::AwayFromZero)}
$totProb = [decimal]0
$weightExact = [decimal]0
$weightPrinted = [decimal]0
$stages = [decimal[]]@(0,0,0,0,0)
$outcomeRows = foreach ($case in $valuation) {
    $p = [decimal]$case.Prob
    $v = Cent ([decimal]$case.Final)
    $totProb += $p
    if ($p -lt 0 -or $p -gt 1 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) -or $p % [decimal]0.01 -ne 0) { throw "Probability step for $($case.ID)" }
    $weightExact += $p*[decimal]$case.Final
    $weightPrinted += $p*$v
    $stages[0] += $p*[decimal]$case.Old
    $stages[1] += $p*[decimal]$case.AfterTaxFloor
    $stages[2] += $p*[decimal]$case.AfterInterestCap
    $stages[3] += $p*[decimal]$case.AfterClosing
    $stages[4] += $p*[decimal]$case.Final
    if (!$caseNames[$case.ID]) { throw 'Missing outcome ID or name' }
    [ordered]@{ name=$caseNames[$case.ID]; probability=$p; fair_value=$v }
}
if ([math]::Abs($totProb-1) -gt [decimal]0.000000001) { throw 'Outcome probabilities do not sum to one' }
$inv = [Globalization.CultureInfo]::InvariantCulture
$objects = foreach ($o in $outcomeRows) {
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f ($o.name | ConvertTo-Json -Compress),$o.probability.ToString('0.00',$inv),$o.fair_value.ToString('0.00',$inv)
}
$json = "[`n" + ($objects -join ",`n") + "`n]"
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $valuation.Count) {throw 'JSON length mismatch'}
$weightFromJson = [decimal]0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $o = $parsed[$i]; $ref = $outcomeRows[$i]
    if (($o.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $o.name -cne $ref.name -or [decimal]$o.probability -ne $ref.probability -or [decimal]$o.fair_value -ne $ref.fair_value) {throw 'JSON does not match outcome table'}
    $weightFromJson += [decimal]$o.probability*[decimal]$o.fair_value
}
if ($weightFromJson -ne $weightPrinted -or (Cent $weightPrinted) -ne (Cent $weightExact)) { throw 'Rounded outcome table disagrees with rebuild' }
$marketShare = ([decimal]208779.7+[decimal]34151.7+213703-172776)/365/113210
$r = $priorTreasury+$equityPremium
$excessAssets = [decimal]109.5388695652173913043478261
$tolerance = [decimal]0.000001
$closingPV = [decimal]1
for ($period=1; $period -le 10; $period++) {$closingPV *= 1+$r}
foreach ($case in $valuation | Where-Object ID -ne 'F') {
    $schedule = Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$($case.ID).csv")
    $pvCheck = [decimal]0
    $periodDivisor = [decimal]1
    foreach ($row in $schedule) {
        $periodDivisor *= 1+$r
        $cash = [decimal]$row.CashNI+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WC-[decimal]$row.Other+[decimal]$row.Borrow+[decimal]$row.Claims
        $difference = [decimal]$row.Assets-[decimal]$row.Debt-[decimal]$row.OtherClaims-[decimal]$row.Equity
        if ([math]::Abs($cash-[decimal]$row.Owner) -gt $tolerance -or [math]::Abs($difference) -gt $tolerance) {throw "Recheck of operating totals failed for $($case.ID), period $($row.P)"}
        $pvCheck += $cash/$periodDivisor
    }
    $netReinvestment = $growth/$r*[decimal]$case.TermNOPAT
    $perpetuity = ([decimal]$case.TermNI-$netReinvestment+[decimal]$case.TermBorrow)/($r-$growth)
    $rawCheck = ($pvCheck+($perpetuity+[decimal]$case.CreditValue)/$closingPV+$excessAssets)/$shareCount
    if ([math]::Abs($netReinvestment-[decimal]$case.TermInvest) -gt $tolerance -or [math]::Abs($rawCheck-[decimal]$case.FinalRaw) -gt $tolerance -or (Cent ([math]::Max([decimal]0,$rawCheck))) -ne (Cent ([decimal]$case.Final))) {throw "Recheck of terminal totals failed for $($case.ID)"}
}
'Terminal reinvestment share {0:P6}; rebuilt trailing physical gas {1:F3} MMcf/d, U.S. share {2:P4}' -f ($growth/$r),($marketShare*113210),$marketShare
'Stages {0}; from printed outcomes {1:F6}; weighted cents {2:F2}' -f ($stages -join ' / '),$weightPrinted,(Cent $weightPrinted)

$consensusMarkdown = [Collections.Generic.List[string]]::new()
$consensusMarkdown.Add('| Period | Series | Revenue, $m | Net income, $m | EPS, $ |')
$consensusMarkdown.Add('|---|---|---:|---:|---:|')
foreach ($p in 1,2) {
    $sumRev = [decimal]0; $sumNI = [decimal]0
    foreach ($case in $valuation | Where-Object ID -ne 'F') {
        $sumRev += [decimal]$case.Prob*[decimal]$case."P${p}Sales"
        $sumNI += [decimal]$case.Prob*[decimal]$case."P${p}BookNI"
    }
    $a = $valuation | Where-Object ID -eq 'A'
    $aRev = [decimal]$a."P${p}Sales"
    $aNI = [decimal]$a."P${p}BookNI"
    $c = $reportedConsensus[$p]
    $gap = $c.NI-$aNI
    $scale = ($c.Revenue-$aRev)*$aNI/$aRev
    $consensusMarkdown.Add(('| P{0} | MarketScreener, re-based | {1:F2} | {2:F2} | {3:F2} |' -f $p,$c.Revenue,$c.NI,($c.NI/$shareCount)))
    $consensusMarkdown.Add(('| P{0} | Probability-weighted modeled contribution | {1:F2} | {2:F2} | {3:F2} |' -f $p,$sumRev,$sumNI,($sumNI/$shareCount)))
    $consensusMarkdown.Add(('| P{0} | A, Haynesville Clears | {1:F2} | {2:F2} | {3:F2} |' -f $p,$aRev,$aNI,($aNI/$shareCount)))
    'P{0} gap {1:F4}; mechanical scale {2:F4}; basis + margin together {3:F4}; conditional weighted revenue {4:F4}; NI {5:F4}' -f $p,$gap,$scale,($gap-$scale),($sumRev/[decimal]0.95),($sumNI/[decimal]0.95)
}
$consensusMarkdown | Write-Output
$json

if ($Save) {
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Value $consensusMarkdown -Encoding UTF8
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-verified-outcomes.json') -Value $json -Encoding UTF8
}
