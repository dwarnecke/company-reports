$ErrorActionPreference = 'Stop'

# AMAT review-stage independent recomputation.
# USD millions except per-share amounts. Forecast drivers and filed baseline
# inputs are imported from the refute-stage calculation registry, then every
# formula affected by R1 is independently reimplemented below.
$priorOutput = . "$PSScriptRoot\04-refute-amat.ps1"

function ReviewF2([decimal]$x) { $x.ToString('0.00', [cultureinfo]::InvariantCulture) }
function ReviewP4([decimal]$x) { ([decimal]100*$x).ToString('0.0000', [cultureinfo]::InvariantCulture) + '%' }

# Required decimal test.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed' }

function ReviewDcf($o, [decimal]$L, [decimal]$excess, [decimal]$openingOther) {
    # Period 1 is date-aligned from the remainder of guided Q1, the rest of
    # FY2027 and 14/91 of the FY2028 quarterly average.
    [decimal]$fy27S = $baseSemi * (1 + $o.F27[0])
    [decimal]$fy27A = $baseAgs  * (1 + $o.F27[1])
    [decimal]$fy27O = $baseOther* (1 + $o.F27[2])
    [decimal]$fy28S = $fy27S * (1 + $o.F28[0])
    [decimal]$fy28A = $fy27A * (1 + $o.F28[1])
    [decimal]$fy28O = $fy27O * (1 + $o.F28[2])
    [decimal]$semi  = $q1Semi  * $remain/$q1Days + ($fy27S-$q1Semi)  + ($fy28S/4)*$nextStub/$normalQuarter
    [decimal]$ags   = $q1Ags   * $remain/$q1Days + ($fy27A-$q1Ags)   + ($fy28A/4)*$nextStub/$normalQuarter
    [decimal]$other = $q1Other * $remain/$q1Days + ($fy27O-$q1Other) + ($fy28O/4)*$nextStub/$normalQuarter

    [decimal]$debt = $debt0
    [decimal]$nwc = $nwc0
    [decimal]$ppe = $ppe0
    [decimal]$otherAssets = $openingOther
    [decimal]$discountDenominator = 1
    [decimal]$explicitPv = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $j = $i-1
            $semi  = $semi  * (1+$o.GS[$j])
            $ags   = $ags   * (1+$o.GA[$j])
            $other = $other * (1+$o.GO[$j])
        }
        [decimal]$revenue = $semi+$ags+$other
        [decimal]$ebit = $revenue*$o.OM[$i]
        [decimal]$interest = $debt*$rates[$i]
        [decimal]$pretax = $ebit-$interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax*$o.Tax[$i] } else { 0 }
        [decimal]$netIncome = $pretax-$tax
        [decimal]$da = $revenue*$o.DA[$i]
        [decimal]$capex = $revenue*$o.Cap[$i]
        [decimal]$wcInvestment = $revenue*$o.WC[$i]
        [decimal]$otherInvestment = $revenue*$o.Other[$i]
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$otherInvestment
        [decimal]$netBorrowing = $L*$netInvestment
        [decimal]$ownerCash = $netIncome+$da-$capex-$wcInvestment-$otherInvestment+$netBorrowing

        $nwc = $nwc+$wcInvestment
        $ppe = $ppe+$capex-$da
        $otherAssets = $otherAssets+$otherInvestment
        $debt = $debt+$netBorrowing
        [decimal]$investedCapital = $opCash+$nwc+$ppe+$otherAssets
        if ([math]::Abs([double]($debt-$L*$investedCapital)) -gt 0.000001) { throw "$($o.ID) financing roll-forward failed in period $($i+1)" }
        if ([math]::Abs([double]($ownerCash-($netIncome+$da-$capex-$wcInvestment-$otherInvestment+$netBorrowing))) -gt 0.000001) { throw "$($o.ID) owner-cash bridge failed in period $($i+1)" }

        $discountDenominator = $discountDenominator*(1+$r)
        [decimal]$discountFactor = 1/$discountDenominator
        [decimal]$pv = $ownerCash*$discountFactor
        $explicitPv = $explicitPv+$pv
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=([datetime]'2026-11-14').AddYears($i+1).ToString('yyyy-MM-dd')
            Revenue=$revenue; NetIncome=$netIncome; OwnerCash=$ownerCash
            InvestedCapital=$investedCapital; Debt=$debt; DiscountFactor=$discountFactor; PV=$pv
        }
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue*(1+$o.G)
    [decimal]$terminalEbit = $terminalRevenue*$o.OM[9]
    [decimal]$terminalPretax = $terminalEbit-$last.Debt*$rates[9]
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax*$o.Tax[9] } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax-$terminalTax
    [decimal]$terminalDa = $terminalRevenue*$o.DA[9]
    [decimal]$terminalCapex = $terminalRevenue*$o.Cap[9]
    [decimal]$terminalWc = $terminalRevenue*$o.WC[9]
    [decimal]$terminalOther = $terminalRevenue*$o.Other[9]
    [decimal]$terminalNetInvestment = $terminalCapex-$terminalDa+$terminalWc+$terminalOther
    [decimal]$terminalBorrowing = $L*$terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash/($r-$o.G)
    [decimal]$pvTerminal = $terminalValue*$last.DiscountFactor
    [decimal]$equityValue = $explicitPv+$pvTerminal+$excess
    [decimal]$perShare = $equityValue/$shares

    return [pscustomobject]@{
        ID=$o.ID; Name=$o.Name; Probability=$o.P; Rows=$rows
        ExplicitPV=$explicitPv; TerminalRevenue=$terminalRevenue
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue
        PVTerminal=$pvTerminal; Excess=$excess; EquityValue=$equityValue; PerShare=$perShare
    }
}

$reviewOriginal = @()
$reviewCorrected = @()
foreach ($o in $outcomes) {
    $reviewOriginal += ReviewDcf $o $originalL $originalExcess $other0Reported
    $reviewCorrected += ReviewDcf $o $correctedL $correctedExcess $correctedOther0
}

$reported = @{
    W1=[pscustomobject]@{Before=[decimal]'379.54';After=[decimal]'381.50';Effect=[decimal]'1.97'}
    W2=[pscustomobject]@{Before=[decimal]'231.06';After=[decimal]'232.87';Effect=[decimal]'1.81'}
    W3=[pscustomobject]@{Before=[decimal]'144.35';After=[decimal]'146.06';Effect=[decimal]'1.70'}
    W4=[pscustomobject]@{Before=[decimal]'109.53';After=[decimal]'111.21';Effect=[decimal]'1.67'}
    W5=[pscustomobject]@{Before=[decimal]'79.58';After=[decimal]'81.23';Effect=[decimal]'1.65'}
}
$priorReportedEquity = @{
    W1=[decimal]'304439.06'; W2=[decimal]'185828.10'; W3=[decimal]'116552.80'
    W4=[decimal]'88743.61';  W5=[decimal]'64818.56'
}

[decimal]$probabilityTotal=0
[decimal]$weightedOriginal=0
[decimal]$weightedCorrected=0
$reviewFindings=@()

Write-Output "Decimal test: 10 / 4 = $known"
Write-Output "R1 recomputation and prior-stage comparison:"
Write-Output 'ID|Original exact|Original rounded|Corrected exact|Corrected rounded|Exact effect|Rounded exact effect|Prior stated effect'
for ($i=0; $i-lt $reviewCorrected.Count; $i++) {
    $before=$reviewOriginal[$i]
    $after=$reviewCorrected[$i]
    $prior=$reported[$after.ID]
    $probabilityTotal += $after.Probability
    $weightedOriginal += $after.Probability*$before.PerShare
    $weightedCorrected += $after.Probability*$after.PerShare
    $roundedBefore=[decimal](ReviewF2 $before.PerShare)
    $roundedAfter=[decimal](ReviewF2 $after.PerShare)
    $roundedEffect=[decimal](ReviewF2 ($after.PerShare-$before.PerShare))
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $after.ID,$before.PerShare,(ReviewF2 $before.PerShare),$after.PerShare,(ReviewF2 $after.PerShare),($after.PerShare-$before.PerShare),(ReviewF2 ($after.PerShare-$before.PerShare)),(ReviewF2 $prior.Effect))
    if ($roundedBefore-ne$prior.Before -or $roundedAfter-ne$prior.After) { throw "$($after.ID) prior outcome table does not reproduce" }
    if ($roundedEffect-ne$prior.Effect) {
        $reviewFindings += [pscustomobject]@{Kind='Effect';ID=$after.ID;Before=$prior.Effect;After=$roundedEffect}
    }
    $roundedEquity=[decimal](ReviewF2 $after.EquityValue)
    if ($roundedEquity-ne$priorReportedEquity[$after.ID]) {
        $reviewFindings += [pscustomobject]@{Kind='EquityTotal';ID=$after.ID;Before=$priorReportedEquity[$after.ID];After=$roundedEquity}
    }
}
if ([math]::Abs([double]($probabilityTotal-1)) -gt 0.000000001) { throw 'Probability total is outside tolerance' }

Write-Output ("Probability total={0}; weighted original exact={1}; rounded={2}; weighted corrected exact={3}; rounded={4}; effect exact={5}; rounded={6}" -f $probabilityTotal,$weightedOriginal,(ReviewF2 $weightedOriginal),$weightedCorrected,(ReviewF2 $weightedCorrected),($weightedCorrected-$weightedOriginal),(ReviewF2 ($weightedCorrected-$weightedOriginal)))

# Check that all five R1 changes were recorded and Compare adopted no later change.
$refuteText=Get-Content "$PSScriptRoot\..\04-refute.md" -Raw
$compareText=Get-Content "$PSScriptRoot\..\05-compare.md" -Raw
foreach($id in 'W1','W2','W3','W4','W5') {
    if ($refuteText -notmatch "(?s)\*\*R1\*\*\s*\|\s*$id\s*\|") { throw "R1 change log omits $id" }
    $expectedValue=[regex]::Escape('$'+(ReviewF2 $reported[$id].After))
    if ($compareText -notmatch "(?s)\|\s*\*\*$id\*\*\s*\|.*?\|\s*\*\*$expectedValue\*\*\s*\|") { throw "Compare table mismatch for $id" }
}
if ($compareText -notmatch 'No adopted discrepancies') { throw 'Compare change log is not unchanged' }

# Reperform applied R2 calculation using its filed inputs.
$reviewOldIC24=[decimal]19001+[decimal]6259-[decimal]12258
$reviewOldIC25=[decimal]20415+[decimal]6555-[decimal]12900
$reviewOldIC26=[decimal]26106+[decimal]6532-[decimal]14095
$reviewIC24=$reviewOldIC24+$opCash
$reviewIC25=$reviewOldIC25+$opCash
$reviewIC26=$reviewOldIC26+$opCash
$reviewNopat25=[decimal]8289*(1-[decimal]2273/[decimal]9271)
$reviewNopat26=[decimal]11087*(1-[decimal]1449/[decimal]11537)
$reviewRoic25=$reviewNopat25/(($reviewIC24+$reviewIC25)/2)
$reviewRoic26=$reviewNopat26/(($reviewIC25+$reviewIC26)/2)
Write-Output ("R2 ROIC: FY2025={0}; FY2026={1}" -f (ReviewP4 $reviewRoic25),(ReviewP4 $reviewRoic26))
if ((ReviewF2 ([decimal]100*$reviewRoic25))-ne'37.84' -or (ReviewF2 ([decimal]100*$reviewRoic26))-ne'50.21') { throw 'R2 ROIC correction failed' }

# Exact final JSON, followed by structural and numeric validation.
$json=@'
[
  {"name": "Co-innovation leadership", "probability": 0.28, "fair_value": 381.50},
  {"name": "Durable incumbency", "probability": 0.47, "fair_value": 232.87},
  {"name": "China localization", "probability": 0.16, "fair_value": 146.06},
  {"name": "Global displacement", "probability": 0.07, "fair_value": 111.21},
  {"name": "Compliance exclusion", "probability": 0.02, "fair_value": 81.23}
]
'@
$parsed=$json|ConvertFrom-Json
if ($parsed.Count-ne 5) { throw 'JSON outcome count failed' }
for($i=0;$i-lt 5;$i++) {
    $propertyNames=@($parsed[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -cne 'name,probability,fair_value') { throw "JSON field set failed at row $i" }
    if ([decimal]$parsed[$i].probability-ne$reviewCorrected[$i].Probability) { throw "JSON probability mismatch at row $i" }
    if ([decimal]$parsed[$i].fair_value-ne[decimal](ReviewF2 $reviewCorrected[$i].PerShare)) { throw "JSON fair value mismatch at row $i" }
    if ($parsed[$i].name-cne$reviewCorrected[$i].Name) { throw "JSON name mismatch at row $i" }
}

Write-Output "Changed schedules (R1):"
Write-Output 'ID|Period|End date|Revenue|Net income|Owner cash|Closing debt|Discount factor|PV owner cash'
foreach($result in $reviewCorrected) {
    foreach($row in $result.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $result.ID,$row.Period,$row.EndDate,(ReviewF2 $row.Revenue),(ReviewF2 $row.NetIncome),(ReviewF2 $row.OwnerCash),(ReviewF2 $row.Debt),$row.DiscountFactor.ToString('0.000000',[cultureinfo]::InvariantCulture),(ReviewF2 $row.PV))
    }
}
Write-Output 'ID|Explicit PV|Terminal revenue|Terminal owner cash|Terminal value|PV terminal|Excess assets|Equity value|Per share'
foreach($result in $reviewCorrected) {
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $result.ID,(ReviewF2 $result.ExplicitPV),(ReviewF2 $result.TerminalRevenue),(ReviewF2 $result.TerminalOwnerCash),(ReviewF2 $result.TerminalValue),(ReviewF2 $result.PVTerminal),(ReviewF2 $result.Excess),(ReviewF2 $result.EquityValue),(ReviewF2 $result.PerShare))
}
Write-Output "Review findings requiring correction: $($reviewFindings.Count)"
foreach($finding in $reviewFindings) { Write-Output ("{0}|{1}: prior={2}; recomputed={3}" -f $finding.Kind,$finding.ID,(ReviewF2 $finding.Before),(ReviewF2 $finding.After)) }
Write-Output 'Validated JSON:'
Write-Output $json
Write-Output (Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz')
