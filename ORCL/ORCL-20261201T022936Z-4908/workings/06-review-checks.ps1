Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Oracle common at November 30, 2026. USD billions unless per share.
$reviewDate = [datetime]'2026-11-30'
$expectedTreasury = [decimal]0.0493
$expectedPremium = [decimal]0.0441
$compareTransfer = [decimal]0.05
$legacyTermPrincipal = [decimal]4.600
$legacyTermOldRate = [decimal]0.0529
$legacyTermHedgedRate = [decimal]0.0474
$preferredConversionDate = [datetime]'2029-01-15'
$distressResolutionPeriod = 3
$caseNames = [ordered]@{
    A = 'Enterprise Platform'
    B = 'Contracted Compute'
    C = 'Capacity Reset'
    D = 'Software Displacement'
    E = 'Credit Event'
}

# Reuse the running driver's definitions without changing an earlier stage's artifact.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null
$refuteDocument = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '..\04-refute.md')
$compareDocument = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '..\05-compare.md')
$reviewWeights = [ordered]@{}
foreach ($outcomeId in $caseNames.Keys) { $reviewWeights[$outcomeId] = $weights[$outcomeId] }
$reviewWeights['B'] -= $compareTransfer
$reviewWeights['C'] += $compareTransfer

function Assert-Review([decimal]$a, [decimal]$b, [string]$measure, [decimal]$allowed = 0.000000001) {
    if ([math]::Abs($a - $b) -gt $allowed) { throw "$measure failed: $a versus $b" }
}

function Get-Cents([decimal]$value) {
    [math]::Round($value, 2, [MidpointRounding]::AwayFromZero)
}

function Read-OutcomeRows([string]$markdown) {
    $rowPattern = '(?m)^\|\s*([A-E])\s*\|\s*([^|\r\n]+?)\s*\|\s*(0\.\d{2})\s*\|\s*\$(\d+\.\d{2})(?:\s+\(\u2212\$(\d+\.\d{2}) unfloored\))?\s*\|'
    $rows = [ordered]@{}
    foreach ($row in [regex]::Matches($markdown,$rowPattern)) {
        $key = $row.Groups[1].Value
        if ($rows.Contains($key)) { throw "Duplicate reported outcome $key" }
        $raw = $null
        if ($row.Groups[5].Success) { $raw = -[decimal]$row.Groups[5].Value }
        $rows[$key] = [pscustomobject]@{
            Name = $row.Groups[2].Value
            Probability = [decimal]$row.Groups[3].Value
            Value = [decimal]$row.Groups[4].Value
            Raw = $raw
        }
    }
    if ($rows.Count -ne $caseNames.Count) { throw 'Reported outcome table has missing rows' }
    $rows
}

function Compare-ReportRows($predictions, $recomputed, $probabilities, [string]$stage) {
    foreach ($outcomeId in $caseNames.Keys) {
        if ($caseNames[$outcomeId] -cne $predictions[$outcomeId].Name) { throw "$stage $outcomeId name" }
        $approvedCase = $recomputed[$outcomeId]
        Assert-Review $predictions[$outcomeId].Probability $probabilities[$outcomeId] "$stage $outcomeId probability"
        Assert-Review (Get-Cents $approvedCase.Floor) $predictions[$outcomeId].Value "$stage $outcomeId printed value"
        if ($null -ne $predictions[$outcomeId].Raw) {
            Assert-Review (Get-Cents $approvedCase.Raw) $predictions[$outcomeId].Raw "$stage $outcomeId printed raw value"
        }
    }
}

function Test-PriorLogRow(
    [string]$document, [string]$finding, [string]$outcomeId,
    [decimal]$oldProbability, [decimal]$newProbability, $oldCase, $newCase,
    [bool]$showRaw, [string]$suffix = ''
) {
    $beforeValue = '$' + (Get-Cents $oldCase.Floor).ToString('0.00')
    $afterValue = '$' + (Get-Cents $newCase.Floor).ToString('0.00')
    if ($showRaw) {
        $minus = [char]0x2212
        $beforeValue += " ($minus" + '$' + (Get-Cents (-$oldCase.Raw)).ToString('0.00') + ')'
        $afterValue += " ($minus" + '$' + (Get-Cents (-$newCase.Raw)).ToString('0.00') + ')'
    }
    $arrow = [char]0x2192
    $line = '| {0} | {1} | {2:F2} {3} {4:F2} | {5} {3} {6}{7} |' -f $finding,$outcomeId,$oldProbability,$arrow,$newProbability,$beforeValue,$afterValue,$suffix
    if (-not $document.Contains($line)) { throw "Prior change log mismatch: $line" }
}

function Review-ContinuingCase($drivers, [decimal]$discount, [int]$revision, [bool]$noBorrow, [bool]$freeze) {
    $case = Measure-GoingConcern $drivers $discount $revision $noBorrow $freeze
    $growth = [decimal]$drivers.g
    $discountPower = [decimal]1
    $explicitPV = [decimal]0
    $carryDebt = $openingDebt
    foreach ($row in $case.Rows) {
        $j = $row.Period - 1
        $yearEnd = $reviewDate.AddYears($row.Period)
        if ($yearEnd.Month -ne 11 -or $yearEnd.Day -ne 30) { throw 'Forecast cutoff moved' }
        if ($j -eq 0) {
            Assert-Review $row.Revenue ((Add-Decimals $drivers.Rest27) + (Add-Decimals $drivers.First28)) 'P1 fiscal split'
            Assert-Review $row.Interest $openingInterest 'P1 opening interest'
        }
        $yearIncome = $row.EBIT - $row.Interest - $row.Tax - $row.Minority - [decimal]$preferredCash[$j]
        $reinvestment = $row.Capex + $row.WC + $row.Other - $row.DA
        $cash = $yearIncome - $reinvestment + $row.Borrow
        $discountPower *= 1 + $discount
        $explicitPV += $cash / $discountPower
        $carryDebt += $row.Borrow
        Assert-Review $row.NI $yearIncome "P$($row.Period) net income"
        Assert-Review $row.Investment $reinvestment "P$($row.Period) operating investment"
        Assert-Review $row.PV ($cash/$discountPower) "P$($row.Period) discounted owner cash"
        Assert-Review $row.Debt $carryDebt "P$($row.Period) financing debt"
        Assert-Review $row.Capital ($row.Equity+$carryDebt) "P$($row.Period) operating balance"
    }
    $last = $case.Rows[-1]
    $capitalReturn = [decimal]$drivers.Return
    if ($null -eq $drivers.Return) { $capitalReturn = $discount }
    $year11Nopat = $last.EBIT * (1+$growth) * [decimal]0.79
    $year11NI = $year11Nopat - $case.TerminalInterest * [decimal]0.79 - $last.Minority * (1+$growth)
    $year11Investment = $year11Nopat * $growth / $capitalReturn
    if ($freeze -and $revision -lt 5) {
        $held = $case.Rows[5]
        $nextRevenue = $last.Revenue * (1+$growth)
        $year11Investment = (($held.Capex - $held.DA) / $held.Revenue + [decimal]$drivers.Tech) * $nextRevenue +
            $held.WCStockRatio * ($nextRevenue - $last.Revenue)
    }
    $year11Borrow = $year11Investment * $debtShare
    if ($noBorrow) { $year11Borrow = [decimal]0 }
    $terminal = ($year11NI - $year11Investment + $year11Borrow) / ($discount - $growth)
    $excess = $openingExcess
    if ($revision -ge 1) { $excess += $q2SbcCashAdjustment }
    $raw = ($explicitPV + $terminal / $discountPower + $excess) / $shares
    Assert-Review $case.TerminalInvestment $year11Investment 'P11 net investment'
    Assert-Review $case.TerminalNI $year11NI 'P11 net income'
    Assert-Review $case.TerminalBorrow $year11Borrow 'P11 borrowing'
    Assert-Review $case.TerminalValue $terminal 'P10 terminal value'
    Assert-Review $case.ExplicitPV $explicitPV 'P1-P10 PV'
    Assert-Review $case.Raw $raw 'Unfloored value'
    Assert-Review $case.Floor ([math]::Max([decimal]0,$raw)) 'Equity floor'
    $case
}

function Review-Distress([decimal]$discount, [int]$revision, [bool]$noBorrow, [bool]$applyConversion = $false) {
    $estimate = [decimal]24 + [decimal]10.5 / ($discount-[decimal]0.015)
    $senior = $openingDebt + [decimal]25 + [decimal]5
    if (-not $applyConversion -or $reviewDate.AddYears($distressResolutionPeriod) -lt $preferredConversionDate) {
        $senior += [decimal]5
    }
    if ($revision -lt 6 -or -not $noBorrow) { $senior += [decimal]9 }
    $discountPower = [decimal]1
    foreach ($year in 1..$distressResolutionPeriod) { $discountPower *= 1 + $discount }
    $raw = ($estimate-$senior)/$discountPower/$shares
    $floor = [math]::Max([decimal]0,$raw)
    if (-not $applyConversion) {
        $case = Measure-Distress $discount $revision $noBorrow
        Assert-Review $case.Estate $estimate 'Credit Event gross estate'
        Assert-Review $case.Claims $senior 'Credit Event senior claims'
        Assert-Review $case.Raw $raw 'Credit Event unfloored recovery'
        Assert-Review $case.Floor $floor 'Credit Event recovery floor'
    }
    [pscustomobject]@{ Estate = $estimate; Claims = $senior; Raw = $raw; Floor = $floor }
}

function Review-CaseSet([int]$revision) {
    $cases = [ordered]@{}
    foreach ($outcomeId in $scenarios.Keys) {
        $cases[$outcomeId] = Review-ContinuingCase $scenarios[$outcomeId] $rate $revision $false $false
    }
    $cases['E'] = Review-Distress $rate $revision $false
    $cases
}

function Get-WeightedValue($caseSet, $probabilities, [bool]$printed) {
    $terms = foreach ($outcomeId in $caseNames.Keys) {
        $value = $caseSet[$outcomeId].Floor
        if ($printed) { $value = Get-Cents $value }
        $probabilities[$outcomeId] * $value
    }
    Add-Decimals $terms
}

# Decimal arithmetic check and the source-backed opening inputs affected by R1 and R4.
$decimalFactor = [decimal]1
foreach ($year in 1..2) { $decimalFactor *= [decimal]1.10 }
Assert-Review ([decimal]121/$decimalFactor) 100 'Decimal example'
Assert-Review $rate ($expectedTreasury+$expectedPremium) 'Discount rate'
Assert-Review $shares ([decimal]3.031501149+[decimal]0.086206897+[decimal]0.034+[decimal]0.031238285) 'Share count'
Assert-Review $debtShare ([decimal]134.522/[decimal]168.241) 'Debt share'
Assert-Review $openingDebt ([decimal]134.522+10+[decimal]1.3) 'Opening financing debt'
Assert-Review $openingInterest ([decimal]4*[decimal]1.428+[decimal]0.77675+[decimal]0.078) 'Opening financing interest'
$sourceAugustWorking = [decimal]6 + [decimal]11.394 + [decimal]4.594 - [decimal]14.180 - [decimal]6.247 - [decimal]14.834 - [decimal]15.955
$estimatedNovemberWorking = [decimal]6 + [decimal]12.7 + [decimal]4.9 - [decimal]13.95 - [decimal]6.5 - [decimal]14.8 - [decimal]20
$estimatedQuarterIncome = ([decimal]7 + [decimal]0.3 - [decimal]1.428 - [decimal]0.77675*26/365) * [decimal]0.81 -
    [decimal]0.06 - [decimal]0.08125
$estimatedCapex = [decimal]24.5 + [decimal]1.5 + [decimal]6.5 - [decimal]6.247
$estimatedQuarterOwner = $estimatedQuarterIncome + [decimal]3.85 + [decimal]0.176 - $estimatedCapex -
    ($estimatedNovemberWorking-$sourceAugustWorking) - [decimal]0.060 + [decimal]1.300
Assert-Review $q2Owner $estimatedQuarterOwner 'Prevaluation owner cash proxy'
$cashBridge = [decimal]33.477 + [decimal]9.878500051 + [decimal]9.9573225 - [decimal]0.030 -
    [decimal]1.5157505745 + $estimatedQuarterOwner + [decimal]1.127
Assert-Review ($openingExcess+$q2SbcCashAdjustment) $cashBridge 'Excess asset bridge'
$nonOCI = ([decimal]67.357+[decimal]19.345-[decimal]14.926) - ([decimal]18.101+[decimal]7.388-[decimal]3.347)
$nonControllingProfit = [decimal]0.222+[decimal]0.053-[decimal]0.047
Assert-Review $minorityRate ($nonControllingProfit/$nonOCI) 'Minority non-OCI proxy'
foreach ($outcomeId in $reviewWeights.Keys) {
    Assert-Review ($reviewWeights[$outcomeId] % [decimal]0.05) 0 "$outcomeId probability step"
}
Assert-Review (Add-Decimals $reviewWeights.Values) 1 'Compare probability sum'
Assert-Review (Add-Decimals $weights.Values) 1 'Refute probability sum'
'Probability checks: both tables sum to 1.00; all increments are 0.05.'

$statedEffects = @(0.301,0.018,0.683,1.044,0,0)
$allRevisions = @(foreach ($revision in 0..6) { Review-CaseSet $revision })
foreach ($revision in 1..6) {
    $previousValue = Get-WeightedValue $allRevisions[$revision-1] $weights $false
    $updatedValue = Get-WeightedValue $allRevisions[$revision] $weights $false
    $increment = $updatedValue - $previousValue
    Assert-Review $increment ([decimal]$statedEffects[$revision-1]) "R$revision stated impact" 0.0005
    'R{0} effect={1:+0.000000;-0.000000;0.000000}' -f $revision,$increment
    if ($revision -le 4) {
        foreach ($outcomeId in $scenarios.Keys) {
            $priorLogArgs = @($refuteDocument, "R$revision", $outcomeId, $weights[$outcomeId], $weights[$outcomeId],
                $allRevisions[$revision-1][$outcomeId], $allRevisions[$revision][$outcomeId], ($outcomeId -eq 'D'))
            Test-PriorLogRow @priorLogArgs
        }
    }
}
foreach ($outcomeId in $scenarios.Keys) {
    $beforeFreeze = Review-ContinuingCase $scenarios[$outcomeId] $rate 4 $false $true
    $afterFreeze = Review-ContinuingCase $scenarios[$outcomeId] $rate 6 $false $true
    Test-PriorLogRow $refuteDocument 'R5' $outcomeId $weights[$outcomeId] $weights[$outcomeId] $beforeFreeze $afterFreeze ($outcomeId -in @('C','D')) ', held ratios'
    'R5 {0} held-ratio raw value {1:F6} to {2:F6}, P11 investment {3:F6} to {4:F6}' -f $outcomeId,$beforeFreeze.Raw,$afterFreeze.Raw,$beforeFreeze.TerminalInvestment,$afterFreeze.TerminalInvestment
}
$beforeNoBorrow = Review-Distress $rate 0 $true
$afterNoBorrow = Review-Distress $rate 6 $true
Test-PriorLogRow $refuteDocument 'R6' 'E' $weights['E'] $weights['E'] $beforeNoBorrow $afterNoBorrow $true ', without new borrowing'
'R6 E no-new-borrowing raw value {0:F6} to {1:F6}, claims {2:F3} to {3:F3}' -f $beforeNoBorrow.Raw,$afterNoBorrow.Raw,$beforeNoBorrow.Claims,$afterNoBorrow.Claims

$publishedRefute = Read-OutcomeRows $refuteDocument
$publishedCompare = Read-OutcomeRows $compareDocument
$before = $allRevisions[6]
Compare-ReportRows $publishedRefute $before $weights 'Refute'
Compare-ReportRows $publishedCompare $before $reviewWeights 'Compare'
foreach ($outcomeId in @('B','C')) {
    Test-PriorLogRow $compareDocument 'C1' $outcomeId $weights[$outcomeId] $reviewWeights[$outcomeId] $before[$outcomeId] $before[$outcomeId] $false
}
$afterC1 = Get-WeightedValue $before $reviewWeights $false
$beforeC1 = Get-WeightedValue $before $weights $false
Assert-Review ($afterC1-$beforeC1) ($compareTransfer*($before.C.Floor-$before.B.Floor)) 'C1 reconciliation'
Assert-Review ($afterC1-$beforeC1) ([decimal]-3.844) 'C1 printed impact' 0.0005
Assert-Review (Get-Cents (Get-WeightedValue $before $reviewWeights $true)) ([decimal]93.07) 'Compare total from printed cents'
'C1 effect={0:F6}; Compare unrounded={1:F9}; total from printed cents={2:F6}' -f ($afterC1-$beforeC1),$afterC1,(Get-WeightedValue $before $reviewWeights $true)

# V1. The August interest run rate already contains the effect of the term loan's swaps.
# Remove the hedged rate when its principal reprices. The model retains the disclosed-balance proxy.
Assert-Review $legacyTranches[0][4] $legacyTermPrincipal 'Term principal carried into Review'
Assert-Review $legacyTranches[0][5] $legacyTermOldRate 'Legacy term rate in R3'
$legacyTranches[0][5] = $legacyTermHedgedRate
$after = Review-CaseSet 6
$refiIncrease = $legacyTermPrincipal*($legacyTermOldRate-$legacyTermHedgedRate)
foreach ($outcomeId in $scenarios.Keys) {
    Assert-Review ($after[$outcomeId].Rows[1].Interest-$before[$outcomeId].Rows[1].Interest) $refiIncrease "V1 $outcomeId P2"
    Assert-Review $after[$outcomeId].Rows[0].Interest $before[$outcomeId].Rows[0].Interest "V1 $outcomeId P1"
}
$afterV1Value = Get-WeightedValue $after $reviewWeights $false

# V2. The stated end-P3 resolution occurs after the Series D mandatory conversion.
# The denominator already includes the as-converted common shares.
$after['E'] = Review-Distress $rate 6 $false $true
$recoveryLow = Review-Distress ($rate-[decimal]0.01) 6 $false $true
$recoveryHigh = Review-Distress ($rate+[decimal]0.01) 6 $false $true
$recoveryNoBorrow = Review-Distress $rate 6 $true $true
Assert-Review ($before.E.Claims-$after.E.Claims) 5 'V2 preferred claim removal'
Assert-Review ($afterNoBorrow.Claims-$recoveryNoBorrow.Claims) 5 'V2 no-borrowing preferred removal'
$updatedFullValue = Get-WeightedValue $after $reviewWeights $false
$updatedPrintedValue = Get-WeightedValue $after $reviewWeights $true
Assert-Review (Get-Cents $updatedFullValue) (Get-Cents $updatedPrintedValue) 'Final weighted rounding'
'V1 prior coupon removed at refinancing decreased by {0:F6} billion; weighted effect={1:F9}' -f $refiIncrease,($afterV1Value-$afterC1)
'V2 estate={0:F6}; claims={1:F6}; converted preference={2:F2}; weighted effect={3:F9}; E raw sensitivities low/high/no borrowing={4:F6}/{5:F6}/{6:F6}' -f $after.E.Estate,$after.E.Claims,($before.E.Claims-$after.E.Claims),($updatedFullValue-$afterV1Value),$recoveryLow.Raw,$recoveryHigh.Raw,$recoveryNoBorrow.Raw
'Final weighted unrounded={0:F9}; weighted from printed table={1:F6}; rounded={2:F2}' -f $updatedFullValue,$updatedPrintedValue,(Get-Cents $updatedPrintedValue)
foreach ($outcomeId in $caseNames.Keys) {
    'Base {0}: {1:F9} to {2:F9}; raw {3:F9} to {4:F9}' -f $outcomeId,$before[$outcomeId].Floor,$after[$outcomeId].Floor,$before[$outcomeId].Raw,$after[$outcomeId].Raw
}
foreach ($outcomeId in $scenarios.Keys) {
    $drivers = $scenarios[$outcomeId]
    $case = $after[$outcomeId]
    $low = Review-ContinuingCase $drivers ($rate-[decimal]0.01) 6 $false $false
    $high = Review-ContinuingCase $drivers ($rate+[decimal]0.01) 6 $false $false
    $noDebt = Review-ContinuingCase $drivers $rate 6 $true $false
    $hold = Review-ContinuingCase $drivers $rate 6 $false $true
    'Sensitivity {0}: floor {1:F6}/{2:F6}/{3:F6}/{4:F6}; raw {5:F6}/{6:F6}/{7:F6}/{8:F6}' -f $outcomeId,$low.Floor,$high.Floor,$noDebt.Floor,$hold.Floor,$low.Raw,$high.Raw,$noDebt.Raw,$hold.Raw
    'Terminal {0}: Interest={1:F6}; NI={2:F6}; owner={3:F6}; TV={4:F6}; PVTV={5:F6}; ExplicitPV={6:F6}; NOPAT={7:F6}; I11={8:F6}; Borrow={9:F6}; Factor={10:F9}' -f $outcomeId,$case.TerminalInterest,$case.TerminalNI,$case.TerminalOwner,$case.TerminalValue,$case.TerminalPV,$case.ExplicitPV,$case.TerminalNOPAT,$case.TerminalInvestment,$case.TerminalBorrow,$case.Factor
    foreach ($row in $case.Rows) {
        'Annual {0} P{1} {2:yyyy-MM-dd} revenue={3:F4}; interest={4:F4}; tax={5:F4}; NI={6:F4}; owner={7:F4}; equity={8:F4}; balance residual={9:F8}' -f $outcomeId,$row.Period,$reviewDate.AddYears($row.Period),$row.Revenue,$row.Interest,$row.Tax,$row.NI,$row.Owner,$row.Equity,$row.Balance
    }
}

# Key set, bare-array form, order and values are checked against the final table.
$culture = [Globalization.CultureInfo]::InvariantCulture
$jsonLines = foreach ($outcomeId in $caseNames.Keys) {
    $encodedName = ConvertTo-Json -InputObject $caseNames[$outcomeId] -Compress
    $pText = ([decimal]$reviewWeights[$outcomeId]).ToString('0.00',$culture)
    $vText = (Get-Cents $after[$outcomeId].Floor).ToString('0.00',$culture)
    '  {"name": ' + $encodedName + ', "probability": ' + $pText + ', "fair_value": ' + $vText + '}'
}
$jsonText = '[' + [Environment]::NewLine + ($jsonLines -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']'
$decoded = ConvertFrom-Json -InputObject $jsonText
if ($decoded.Count -ne $caseNames.Count) { throw 'JSON array length mismatch' }
$index = 0
foreach ($outcomeId in $caseNames.Keys) {
    $obj = $decoded[$index]
    if (($obj.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'Unexpected JSON keys' }
    if ($obj.name -cne $caseNames[$outcomeId]) { throw 'JSON name mismatch' }
    Assert-Review ([decimal]$obj.probability) $reviewWeights[$outcomeId] 'JSON probability'
    Assert-Review ([decimal]$obj.fair_value) (Get-Cents $after[$outcomeId].Floor) 'JSON fair value'
    $index++
}
$jsonText
