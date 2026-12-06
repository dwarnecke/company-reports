# FIS review-stage audit. USD millions except per-share values.
# Recomputes every outcome affected by R1/R2 from the recorded model drivers,
# verifies the change ledger, final table, weighted value, and final JSON.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Import definitions and source inputs, but suppress the refute-stage report.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Assert-Close([string]$label,[decimal]$actual,[decimal]$expected,[decimal]$tolerance) {
    if ([math]::Abs([double]($actual-$expected)) -gt [double]$tolerance) {
        throw "$label failed: actual=$actual expected=$expected tolerance=$tolerance"
    }
}
function Assert-True([string]$label,[bool]$condition) {
    if (-not $condition) { throw "$label failed" }
}

if ((Dec '7.5')/(Dec '3') -ne (Dec '2.5')) { throw 'Independent decimal test failed' }

# R1 source quantities and corrected financing denominator.
Assert-Close 'TTM revenue' $ttm.Revenue (Dec '12938') (Dec '0')
Assert-Close 'TTM net income' $ttm.NetIncome (Dec '3464') (Dec '0')
Assert-Close 'TTM D&A' $ttm.DA (Dec '2437') (Dec '0')
Assert-Close 'TTM capex' $ttm.Capex (Dec '1454') (Dec '0')
Assert-Close 'TTM working capital' $ttm.WC (Dec '557') (Dec '0')
Assert-Close 'TTM other reinvestment' $ttm.Other (Dec '457') (Dec '0')
Assert-Close 'TTM SBC' $ttm.SBC (Dec '191') (Dec '0')
Assert-Close 'TTM net borrowing' $ttm.NetBorrow (Dec '7753') (Dec '0')
Assert-Close 'TTM owner cash before borrowing' $ttmOwnerCashBeforeBorrow (Dec '3433') (Dec '0')
Assert-Close 'TTM owner cash after borrowing' $ttmOwnerCash (Dec '11186') (Dec '0')

$reviewExcess=$cash-$minimumOperatingCash
$reviewOperatingIc=$debt0+$totalEquity-$reviewExcess
$reviewL=$debt0/$reviewOperatingIc
Assert-Close 'Excess assets' $reviewExcess (Dec '240') (Dec '0')
Assert-Close 'Operating invested capital' $reviewOperatingIc (Dec '36760') (Dec '0')
Assert-Close 'Correct leverage' $reviewL $correctL (Dec '0.000000000000001')

# Recompute every changed outcome rather than reading the earlier result objects.
$review=[ordered]@{}
foreach($id in @('O1','O2','O3','O4','O5','O6')) {
    $review[$id]=Calc $id $cases[$id] $reviewOperatingIc $reviewL $true
}

$expectedFinal=[ordered]@{
    O1=[ordered]@{Name='Portfolio separation';Probability=Dec '.15';Value=Dec '62.80'}
    O2=[ordered]@{Name='Platform acceleration';Probability=Dec '.17';Value=Dec '76.22'}
    O3=[ordered]@{Name='Recurring normalization';Probability=Dec '.38';Value=Dec '60.89'}
    O4=[ordered]@{Name='Captive stagnation';Probability=Dec '.20';Value=Dec '43.42'}
    O5=[ordered]@{Name='Core displacement';Probability=Dec '.08';Value=Dec '24.59'}
    O6=[ordered]@{Name='Funding failure';Probability=Dec '.02';Value=Dec '0.00'}
}
$expectedBefore=[ordered]@{O1=Dec '63.1898';O2=Dec '77.1796';O3=Dec '61.5480';O4=Dec '43.1696';O5=Dec '23.8173';O6=Dec '0.0000'}
$expectedAfterR1=[ordered]@{O1=Dec '63.1499';O2=Dec '77.1209';O3=Dec '61.5057';O4=Dec '43.1491';O5=Dec '23.8159';O6=Dec '0.0000'}
$expectedAfterR2=[ordered]@{O1=Dec '62.8042';O2=Dec '76.2176';O3=Dec '60.8888';O4=Dec '43.4212';O5=Dec '24.5873';O6=Dec '0.0000'}

$probability=Dec '0';$weightedFull=Dec '0';$weightedDisplayed=Dec '0'
foreach($id in $expectedFinal.Keys) {
    Assert-True "$id name" ($cases[$id].Name -eq $expectedFinal[$id].Name)
    Assert-Close "$id probability" $cases[$id].Prob $expectedFinal[$id].Probability (Dec '0')
    Assert-Close "$id final value to cents" (RoundD $review[$id].PerShare 2) $expectedFinal[$id].Value (Dec '0')
    Assert-Close "$id final value to four decimals" (RoundD $review[$id].PerShare 4) $expectedAfterR2[$id] (Dec '0')
    $probability+=$cases[$id].Prob
    $weightedFull+=$cases[$id].Prob*$review[$id].PerShare
    $weightedDisplayed+=$expectedFinal[$id].Probability*$expectedFinal[$id].Value
}
Assert-Close 'Probability sum' $probability (Dec '1') (Dec '0.000000001')
Assert-Close 'Full-precision weighted value to cents' (RoundD $weightedFull 2) (Dec '56.17') (Dec '0')
Assert-Close 'Displayed weighted value to cents' (RoundD $weightedDisplayed 2) (Dec '56.17') (Dec '0')

# Verify R1 and R2 ledger paths for all affected outcomes.
$weightedBefore=Dec '0';$weightedR1=Dec '0';$weightedR2=Dec '0'
foreach($id in $cases.Keys) {
    $before=Calc $id $cases[$id] $reportedIc $reportedL $false
    $afterR1=Calc $id $cases[$id] $reviewOperatingIc $reviewL $false
    Assert-Close "$id before value" (RoundD $before.PerShare 4) $expectedBefore[$id] (Dec '0')
    Assert-Close "$id after R1 value" (RoundD $afterR1.PerShare 4) $expectedAfterR1[$id] (Dec '0')
    Assert-Close "$id after R2 value" (RoundD $review[$id].PerShare 4) $expectedAfterR2[$id] (Dec '0')
    $weightedBefore+=$cases[$id].Prob*$before.PerShare
    $weightedR1+=$cases[$id].Prob*$afterR1.PerShare
    $weightedR2+=$cases[$id].Prob*$review[$id].PerShare
}
Assert-Close 'Weighted before' (RoundD $weightedBefore 4) (Dec '56.5265') (Dec '0')
Assert-Close 'Weighted after R1' (RoundD $weightedR1 4) (Dec '56.4903') (Dec '0')
Assert-Close 'Weighted after R2' (RoundD $weightedR2 4) (Dec '56.1666') (Dec '0')

# R2 mechanics and valuation identities for each changed operating outcome.
foreach($id in @('O1','O2','O3','O4','O5')) {
    $x=$review[$id];$last=$x.Rows[-1];$t=$x.Terminal
    Assert-Close "$id terminal net investment" $t.NetInv ($cases[$id].G*$last.IC) (Dec '0.000001')
    if ($cases[$id].G -gt 0) {
        Assert-Close "$id terminal RONC/ROIC identity" $t.RONC $t.TerminalROIC (Dec '0.000000000001')
    } else {
        Assert-Close "$id zero-growth net investment" $t.NetInv (Dec '0') (Dec '0.000001')
        Assert-Close "$id zero-growth recorded RONC" $t.RONC (Dec '0') (Dec '0')
    }
    Assert-Close "$id equity identity" $x.Equity ($x.ExplicitPV+$t.PVTV+$reviewExcess) (Dec '0.000001')
    Assert-Close "$id per-share identity" $x.PerShare ($x.Equity/$shares) (Dec '0.000001')
}

# The final serialization must parse, contain exactly the required fields, and match.
$json=@'
[
  {"name": "Portfolio separation", "probability": 0.15, "fair_value": 62.80},
  {"name": "Platform acceleration", "probability": 0.17, "fair_value": 76.22},
  {"name": "Recurring normalization", "probability": 0.38, "fair_value": 60.89},
  {"name": "Captive stagnation", "probability": 0.20, "fair_value": 43.42},
  {"name": "Core displacement", "probability": 0.08, "fair_value": 24.59},
  {"name": "Funding failure", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsed=$json | ConvertFrom-Json
Assert-True 'JSON outcome count' ($parsed.Count -eq 6)
$jsonProb=Dec '0';$jsonWeighted=Dec '0'
for($i=0;$i -lt $parsed.Count;$i++) {
    $id="O$($i+1)";$propertyNames=@($parsed[$i].PSObject.Properties.Name)
    Assert-True "$id JSON fields" (($propertyNames -join ',') -eq 'name,probability,fair_value')
    Assert-True "$id JSON name" ($parsed[$i].name -eq $expectedFinal[$id].Name)
    $jp=Dec ([string]$parsed[$i].probability);$jv=Dec ([string]$parsed[$i].fair_value)
    Assert-Close "$id JSON probability" $jp $expectedFinal[$id].Probability (Dec '0')
    Assert-Close "$id JSON fair value" $jv $expectedFinal[$id].Value (Dec '0')
    $jsonProb+=$jp;$jsonWeighted+=$jp*$jv
}
Assert-Close 'JSON probability sum' $jsonProb (Dec '1') (Dec '0.000000001')
Assert-Close 'JSON weighted value' (RoundD $jsonWeighted 2) (Dec '56.17') (Dec '0')

"DECIMAL TEST | 7.5 / 3 = $((Dec '7.5')/(Dec '3'))"
"R1 | cash $cash - minimum operating cash $minimumOperatingCash = excess assets $reviewExcess; debt $debt0 + equity $totalEquity - excess $reviewExcess = operating IC $reviewOperatingIc; L = $reviewL"
"TTM | Revenue $($ttm.Revenue) | NI $($ttm.NetIncome) | DA $($ttm.DA) | Capex $($ttm.Capex) | WC $($ttm.WC) | Other $($ttm.Other) | Net borrowing $($ttm.NetBorrow) | Owner cash $ttmOwnerCash"
foreach($id in @('O1','O2','O3','O4','O5')) {
    $x=$review[$id];$t=$x.Terminal
    "$id CHANGED | after R1 $(RoundD $expectedAfterR1[$id] 4) | terminal revenue $(RoundD $t.Revenue 1) | terminal net investment $(RoundD $t.NetInv 1) | RONC $(RoundD ($t.RONC*100) 2)% | PV explicit $(RoundD $x.ExplicitPV 1) | PV terminal $(RoundD $t.PVTV 1) | equity $(RoundD $x.Equity 1) | per share $(RoundD $x.PerShare 4)"
}
"O6 UNCHANGED | per share $(RoundD $review.O6.PerShare 4) | unfloored $(RoundD $review.O6.Unfloored 4)"
"PROBABILITY | $probability"
"WEIGHTED | full precision $weightedFull -> $(RoundD $weightedFull 2); displayed values $weightedDisplayed -> $(RoundD $weightedDisplayed 2); JSON $jsonWeighted -> $(RoundD $jsonWeighted 2)"
"CHANGE LOG | before $(RoundD $weightedBefore 4) | after R1 $(RoundD $weightedR1 4) | after R2 $(RoundD $weightedR2 4)"
"JSON | parsed $($parsed.Count) rows; exact fields and table match"
