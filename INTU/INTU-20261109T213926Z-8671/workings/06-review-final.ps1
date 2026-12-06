# INTU Stage 6 final review.
# USD millions except per-share amounts. The Stage 4 driver arrays and source
# inputs are reused, but every schedule and DCF is independently rebuilt below.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ((([decimal]2 + [decimal]3) * [decimal]4 / [decimal]2) -ne 10) { throw 'Decimal test failed' }
"Known decimal test=$((([decimal]2 + [decimal]3) * [decimal]4 / [decimal]2))"

# Expected final outputs stated by Refute/Compare, used only after recomputation.
$Expected = [ordered]@{
    A = [decimal]'664.70'
    C = [decimal]'446.69'
    M = [decimal]'295.55'
    E = [decimal]'111.07'
    D = [decimal]'0.00'
    Weighted = [decimal]'415.54'
}

# Import only the already-recorded Stage 4 inputs and driver arrays. Output is
# suppressed; no Stage 4 calculated result is used by Review-Case.
$null = . .\04-refute-recompute.ps1

function Abs-Decimal([decimal]$Value) {
    if ($Value -lt 0) { -$Value } else { $Value }
}

function Review-Case($Case, [decimal]$LValue, [decimal]$ExcessValue,
                     [decimal]$InitialIC, [decimal]$CashIncome) {
    [decimal]$business = $GuideSegment.B * (1 + $ElapsedShare * $Case.BG[1])
    [decimal]$consumer = $GuideSegment.C * (1 + $ElapsedShare * $Case.CG[1])
    [decimal]$mailchimp = $GuideSegment.M * (1 + $ElapsedShare * $Case.MG[1])
    [decimal]$debt = $OpeningCorporateDebt
    [decimal]$ic = $InitialIC
    [decimal]$priorRevenue = $FY26Revenue
    [decimal]$discount = 1
    [decimal]$pvExplicit = 0
    $rows = New-Object System.Collections.Generic.List[object]

    for ($t = 1; $t -le 10; $t++) {
        $i = $t - 1
        if ($t -gt 1) {
            $business *= 1 + $Case.BG[$i]
            $consumer *= 1 + $Case.CG[$i]
            $mailchimp *= 1 + $Case.MG[$i]
        }
        [decimal]$revenue = $business + $consumer + $mailchimp
        [decimal]$opIncome = $revenue * $Case.OM[$i]
        [decimal]$interest = $debt * $InterestRates[$i]
        [decimal]$netIncome = ($opIncome - $interest) * (1 - $TaxRate) + $CashIncome
        [decimal]$da = $revenue * $Case.DA[$i]
        [decimal]$capex = $revenue * $Case.CX[$i]
        [decimal]$wc = $revenue * $Case.WC[$i]
        [decimal]$other = $revenue * $Case.OI[$i]
        [decimal]$netInvestment = $capex - $da + $wc + $other
        [decimal]$borrowing = $LValue * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $other + $borrowing
        $debt += $borrowing
        $ic += $netInvestment
        $discount *= 1 + $R
        [decimal]$pvCash = $ownerCash / $discount
        $pvExplicit += $pvCash
        $rows.Add([pscustomobject]@{
            Period=$t; Revenue=$revenue; NetIncome=$netIncome; DA=$da; Capex=$capex;
            WC=$wc; Other=$other; Borrowing=$borrowing; OwnerCash=$ownerCash;
            EndingDebt=$debt; EndingIC=$ic; PVCash=$pvCash;
            TTShare=$Case.TT[$i]; Erosion=$Case.Erode[$i]
        })
        $priorRevenue = $revenue
    }

    $last = $rows[9]
    [decimal]$termRevenue = $last.Revenue * (1 + $Case.G)
    [decimal]$termNI = ($termRevenue * $Case.OM[9] - $last.EndingDebt * $InterestRates[9]) * (1 - $TaxRate)
    [decimal]$termDA = $termRevenue * $Case.DA[9]
    [decimal]$termCapex = $termRevenue * $Case.CX[9]
    [decimal]$termWC = $termRevenue * $Case.WC[9]
    [decimal]$termOther = $termRevenue * $Case.OI[9]
    [decimal]$termNetInvestment = $termCapex - $termDA + $termWC + $termOther
    [decimal]$termBorrowing = $LValue * $termNetInvestment
    [decimal]$termCore = $termNI + $termDA - $termCapex - $termWC - $termOther + $termBorrowing
    [decimal]$terminalValue = $termCore / ($R - $Case.G) + $CashIncome / $R
    [decimal]$pvTerminal = $terminalValue / (Power (1 + $R) 10)
    [decimal]$value = ($pvExplicit + $pvTerminal + $ExcessValue) / $Shares

    [pscustomobject]@{
        Rows=$rows; PVExplicit=$pvExplicit; TerminalRevenue=$termRevenue;
        TerminalCore=$termCore; TerminalValue=$terminalValue; PVTerminal=$pvTerminal;
        Excess=$ExcessValue; Value=$value
    }
}

function Review-Distress([decimal]$ExcessValue, [decimal]$CashIncome) {
    [decimal]$p1Revenue = $FY27RevenueMid * (1 + $ElapsedShare * ([decimal]-0.10))
    [decimal]$p1NI = ($p1Revenue * [decimal]0.27 - $OpeningCorporateDebt * [decimal]0.0466) * (1 - $TaxRate) + $CashIncome
    [decimal]$p1Owner = $p1NI + $p1Revenue * ([decimal]0.036 - [decimal]0.010 - [decimal]0.020 - [decimal]0.030)
    [decimal]$p2Revenue = $p1Revenue * [decimal]0.70
    [decimal]$p2NI = $p2Revenue * ([decimal]-0.15) - $OpeningCorporateDebt * [decimal]0.070
    [decimal]$p2Owner = $p2NI + $p2Revenue * ([decimal]0.05 - [decimal]0.005 + [decimal]0.05 - [decimal]0.15) - 500
    [decimal]$p3Owner = -6000
    [decimal]$unfloored = ($p1Owner / (Power (1 + $R) 1) + $p2Owner / (Power (1 + $R) 2) + $p3Owner / (Power (1 + $R) 3) + $ExcessValue) / $Shares
    [pscustomobject]@{Value=if($unfloored -lt 0){[decimal]0}else{$unfloored}; Unfloored=$unfloored}
}

$Original = [ordered]@{}
$AfterR1 = [ordered]@{}
$AfterR2 = [ordered]@{}
$Final = [ordered]@{}
foreach ($id in @('A','C','M','E')) {
    $Original[$id] = Review-Case $Cases[$id] $ReportedL $ReportedExcess $ReportedInvestedCapital 0
    $AfterR1[$id] = Review-Case $Cases[$id] $CorrectedL ($ReportedExcess - $PledgedSPVCash) $CorrectedInvestedCapital 0
    $AfterR2[$id] = Review-Case $Cases[$id] $CorrectedL $CorrectedExcess $CorrectedInvestedCapital 0
    $Final[$id] = Review-Case $Cases[$id] $CorrectedL $CorrectedExcess $CorrectedInvestedCapital $AfterTaxOperatingCashIncome
}
$Original.D = Review-Distress $ReportedExcess 0
$AfterR1.D = Review-Distress ($ReportedExcess - $PledgedSPVCash) 0
$AfterR2.D = Review-Distress $CorrectedExcess 0
$Final.D = Review-Distress $CorrectedExcess $AfterTaxOperatingCashIncome

[decimal]$probability = 0
[decimal]$weightedOriginal = 0
[decimal]$weightedR1 = 0
[decimal]$weightedR2 = 0
[decimal]$weightedFinal = 0
foreach ($id in @('A','C','M','E')) {
    [decimal]$p = $Cases[$id].P
    $probability += $p
    $weightedOriginal += $p * $Original[$id].Value
    $weightedR1 += $p * $AfterR1[$id].Value
    $weightedR2 += $p * $AfterR2[$id].Value
    $weightedFinal += $p * $Final[$id].Value
}
$probability += [decimal]0.005
$weightedOriginal += [decimal]0.005 * $Original.D.Value
$weightedR1 += [decimal]0.005 * $AfterR1.D.Value
$weightedR2 += [decimal]0.005 * $AfterR2.D.Value
$weightedFinal += [decimal]0.005 * $Final.D.Value

if ((Abs-Decimal ($probability - 1)) -gt [decimal]'0.000000001') { throw "Probability total failed: $probability" }
foreach ($id in @('A','C','M','E','D')) {
    if ([decimal]::Round($Final[$id].Value,2,[System.MidpointRounding]::AwayFromZero) -ne $Expected[$id]) {
        throw "Final value mismatch for ${id}: $($Final[$id].Value) vs $($Expected[$id])"
    }
}
if ([decimal]::Round($weightedFinal,2,[System.MidpointRounding]::AwayFromZero) -ne $Expected.Weighted) {
    throw "Weighted value mismatch: $weightedFinal vs $($Expected.Weighted)"
}

# Corrected share-loss test: current, intervening, and two-period-prior values
# must all remain at least five points below the reference level.
$eRows = $Final.E.Rows
$eSharePassP5 = $eRows[4].TTShare -le -5 -and $eRows[3].TTShare -le -5 -and $eRows[2].TTShare -le -5
$counterexamplePass = ([decimal]-5 -le -5) -and ([decimal]0 -le -5) -and ([decimal]-5 -le -5)
if (-not $eSharePassP5 -or $counterexamplePass) { throw 'Corrected E share test failed' }

# Build and parse the final JSON using rounded table values.
$Descriptions = @{
    A='External AI distribution and the accountant and mid-market ecosystem become material new-customer channels while owner-cash margins remain above 21%.'
    C='Existing QuickBooks and tax workflow switching costs support renewed customer acquisition, service attachment, and durable owner cash generation.'
    M='Customer acquisition remains weak, but switching costs preserve a mature cash-generative franchise driven by price, mix, and existing-customer cross-sell.'
    E='AI, migration tools, low-price tax products, or partner and regulatory displacement persistently erode customer demand, growth, and owner-cash margins.'
    D='Severe operating, credit, legal, cyber, or partner losses close refinancing access and force default, rescue financing, or creditor-led restructuring.'
}
$Names = @{A='Agentic expansion';C='Platform compounding';M='Franchise maturity';E='Open-stack erosion';D='Funding failure'}
$JsonObjects = New-Object System.Collections.Generic.List[object]
foreach ($id in @('A','C','M','E','D')) {
    [decimal]$p = if($id -eq 'D'){[decimal]0.005}else{$Cases[$id].P}
    $JsonObjects.Add([ordered]@{
        id=$id; name=$Names[$id]; description=$Descriptions[$id]; probability=$p;
        fair_value=[decimal]::Round($Final[$id].Value,2,[System.MidpointRounding]::AwayFromZero)
    })
}
$Json = $JsonObjects | ConvertTo-Json -Depth 4
$Parsed = $Json | ConvertFrom-Json
if ($Parsed.Count -ne 5) { throw 'JSON object count failed' }
if (($Parsed.id | Sort-Object -Unique).Count -ne 5) { throw 'JSON IDs are not unique' }
[decimal]$jsonProbability = 0
[decimal]$jsonWeighted = 0
foreach ($item in $Parsed) {
    if ($item.probability -isnot [ValueType] -or $item.fair_value -isnot [ValueType]) { throw 'JSON numeric type failed' }
    $jsonProbability += [decimal]$item.probability
    $jsonWeighted += [decimal]$item.probability * [decimal]$item.fair_value
}
if ((Abs-Decimal ($jsonProbability - 1)) -gt [decimal]'0.000000001') { throw 'JSON probability failed' }
if ([decimal]::Round($jsonWeighted,2) -ne [decimal]::Round($weightedFinal,2)) { throw 'JSON weighted value failed' }

"Inputs corrected_excess=$CorrectedExcess corrected_ic=$CorrectedInvestedCapital corrected_L=$CorrectedL cash_income=$AfterTaxOperatingCashIncome r=$R shares=$Shares"
"Probability=$probability weighted_original=$weightedOriginal weighted_R1=$weightedR1 weighted_R2=$weightedR2 weighted_final=$weightedFinal"
"Effects weighted: R1=$($weightedR1-$weightedOriginal) R2=$($weightedR2-$weightedR1) R3=$($weightedFinal-$weightedR2) R4=0"
foreach ($id in @('A','C','M','E','D')) {
    "Value $id original=$($Original[$id].Value) R1=$($AfterR1[$id].Value) R2=$($AfterR2[$id].Value) final=$($Final[$id].Value) expected=$($Expected[$id])"
}
foreach ($id in @('A','C','M','E')) {
    "Schedule $id"
    foreach ($row in $Final[$id].Rows) {
        "P$($row.Period) Revenue=$($row.Revenue) NI=$($row.NetIncome) OCF=$($row.OwnerCash) Debt=$($row.EndingDebt) IC=$($row.EndingIC) PV=$($row.PVCash)"
    }
    "Terminal $id Revenue=$($Final[$id].TerminalRevenue) CoreOCF=$($Final[$id].TerminalCore) TV=$($Final[$id].TerminalValue) PVTV=$($Final[$id].PVTerminal) PVExplicit=$($Final[$id].PVExplicit) Excess=$($Final[$id].Excess) Value=$($Final[$id].Value)"
}
"Distress unfloored=$($Final.D.Unfloored) floored=$($Final.D.Value)"
"E share test P5=$eSharePassP5 counterexample=$counterexamplePass"
"JSON probability=$jsonProbability weighted_from_rounded_values=$jsonWeighted rounded=$([decimal]::Round($jsonWeighted,2))"
$Json
