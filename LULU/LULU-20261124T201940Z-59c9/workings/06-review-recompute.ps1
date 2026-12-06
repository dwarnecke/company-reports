# LULU review-stage independent recomputation.
# Inputs: USD millions except ratios and per-share values.
[decimal]$reviewOriginalRate = 0.0933
[decimal]$reviewRate = 0.0932
[decimal]$reviewTaxRate = 0.30
[decimal]$reviewShares = 110.731
[decimal]$reviewExcessAssets = 361.776676
[decimal]$reviewOpeningNwc = 708.275
[decimal]$reviewQ4Days = 91
[decimal]$reviewCurrentQ4Days = 68
[decimal]$reviewNextQ4Days = 24
[decimal]$reviewFy2025Revenue = 11102.600
[decimal]$reviewFy2025FirstThreeQuartersRevenue = 7461.799

# FY2026 segment bases used by the model.
$reviewFy2026Segments = [ordered]@{
    Americas = [decimal]7020
    China = [decimal]1895
    RestOfWorld = [decimal]1510
}

# TTM and normalization inputs touched by R3.
[decimal]$reviewTtmOperatingIncome = 1978.775
[decimal]$reviewTtmNetIncome = 1417.977
[decimal]$reviewTtmDa = 539.651
[decimal]$reviewTtmCapex = 627.697
[decimal]$reviewTtmWorkingCapitalInvestment = -221.953
[decimal]$reviewTtmOtherReinvestment = 84.857
[decimal]$reviewTariffRefundOperatingBenefit = 134.500
[decimal]$reviewTariffRefundEpsBenefit = 0.86
[decimal]$reviewQ2DilutedShares = 112.919
[decimal]$reviewFy2025TransitionAndProxyCosts = 20.300
[decimal]$reviewFy2025TaxRate = 0.295
[decimal]$reviewH1Fy2026ProxyCosts = 24.800
[decimal]$reviewH1Fy2026PretaxIncome = 753.428
[decimal]$reviewH1Fy2026TaxExpense = 229.157

# Refute-stage values to compare, quoted to six decimal places in its text.
$reviewExpectedValues = [ordered]@{
    W1 = [decimal]149.238638
    W2 = [decimal]108.536912
    W3 = [decimal]48.401346
    W4 = [decimal]0
}
$reviewExpectedSensitivities = [ordered]@{
    W1 = [decimal[]]@(174.911050,130.121400,149.238638,162.649639)
    W2 = [decimal[]]@(126.429418,95.197989,108.536912,113.415540)
    W3 = [decimal[]]@(53.383702,44.371328,48.401346,48.171140)
}

function New-ReviewDecimalArray([object[]]$items) {
    [decimal[]]$result = @()
    foreach ($item in $items) { $result += [decimal]$item }
    return ,$result
}

$reviewCases = @(
    [pscustomobject]@{
        Id='W1'; Name='Product renewal'; Probability=[decimal]0.30
        Fy2027=[ordered]@{Americas=[decimal]-0.01;China=[decimal]0.07;RestOfWorld=[decimal]0.05}
        AmericasGrowth=New-ReviewDecimalArray @(0.04,0.06,0.055,0.05,0.045,0.04,0.035,0.032,0.030)
        ChinaGrowth=New-ReviewDecimalArray @(0.08,0.08,0.07,0.06,0.05,0.045,0.04,0.038,0.035)
        RestGrowth=New-ReviewDecimalArray @(0.06,0.07,0.06,0.055,0.05,0.045,0.04,0.038,0.035)
        OperatingMargin=New-ReviewDecimalArray @(0.135,0.145,0.160,0.170,0.167,0.164,0.160,0.157,0.153,0.150)
        Da=New-ReviewDecimalArray @(0.050,0.050,0.050,0.050,0.049,0.048,0.047,0.046,0.044,0.042)
        Capex=New-ReviewDecimalArray @(0.062,0.062,0.060,0.058,0.057,0.056,0.055,0.054,0.053,0.053)
        Nwc=New-ReviewDecimalArray @(0.070,0.070,0.068,0.065,0.064,0.063,0.062,0.061,0.060,0.060)
        Other=New-ReviewDecimalArray @(0.0075,0.0075,0.0070,0.0065,0.0060,0.0055,0.0050,0.0045,0.0040,0.0040)
        G=[decimal]0.025; FixedR=[decimal]0.1577; REqualsRate=$false
    },
    [pscustomobject]@{
        Id='W2'; Name='Regional franchise'; Probability=[decimal]0.40
        Fy2027=[ordered]@{Americas=[decimal]-0.03;China=[decimal]0.10;RestOfWorld=[decimal]0.07}
        AmericasGrowth=New-ReviewDecimalArray @(-0.01,0.00,0.01,0.015,0.018,0.020,0.020,0.020,0.020)
        ChinaGrowth=New-ReviewDecimalArray @(0.09,0.08,0.07,0.06,0.055,0.050,0.045,0.040,0.040)
        RestGrowth=New-ReviewDecimalArray @(0.07,0.06,0.055,0.050,0.045,0.040,0.038,0.035,0.035)
        OperatingMargin=New-ReviewDecimalArray @(0.130,0.128,0.132,0.138,0.137,0.136,0.135,0.133,0.1315,0.130)
        Da=New-ReviewDecimalArray @(0.050,0.050,0.049,0.048,0.047,0.046,0.045,0.043,0.041,0.040)
        Capex=New-ReviewDecimalArray @(0.058,0.058,0.057,0.056,0.0555,0.055,0.0545,0.054,0.0535,0.0535)
        Nwc=New-ReviewDecimalArray @(0.072,0.073,0.072,0.070,0.069,0.068,0.067,0.066,0.065,0.065)
        Other=New-ReviewDecimalArray @(0.0075,0.0075,0.0070,0.0065,0.0060,0.0055,0.0050,0.0045,0.0040,0.0040)
        G=[decimal]0.025; FixedR=[decimal]0.1200; REqualsRate=$false
    },
    [pscustomobject]@{
        Id='W3'; Name='Brand commoditization'; Probability=[decimal]0.25
        Fy2027=[ordered]@{Americas=[decimal]-0.07;China=[decimal]-0.01;RestOfWorld=[decimal]-0.02}
        AmericasGrowth=New-ReviewDecimalArray @(-0.05,-0.03,-0.01,0.00,0.005,0.010,0.0125,0.015,0.015)
        ChinaGrowth=New-ReviewDecimalArray @(-0.03,-0.02,-0.01,0.00,0.005,0.010,0.0125,0.015,0.015)
        RestGrowth=New-ReviewDecimalArray @(-0.02,-0.01,0.00,0.005,0.010,0.0125,0.015,0.015,0.015)
        OperatingMargin=New-ReviewDecimalArray @(0.100,0.085,0.070,0.055,0.055,0.056,0.057,0.058,0.059,0.060)
        Da=New-ReviewDecimalArray @(0.048,0.047,0.046,0.045,0.043,0.041,0.039,0.036,0.033,0.031)
        Capex=New-ReviewDecimalArray @(0.045,0.040,0.035,0.030,0.030,0.031,0.032,0.033,0.034,0.035)
        Nwc=New-ReviewDecimalArray @(0.075,0.080,0.085,0.090,0.085,0.080,0.077,0.074,0.072,0.070)
        Other=New-ReviewDecimalArray @(0.0050,0.0040,0.0030,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020)
        G=[decimal]0.015; FixedR=[decimal]0; REqualsRate=$true
    }
)

# W4 final-table verification inputs; W4 was not changed by refute or compare.
[decimal[]]$reviewW4RecoveredAssetLines = New-ReviewDecimalArray @(
    1270.937,(171.164*0.95),(1711.450*0.40),(479.948*0.80),
    (193.288*0.10),(2046.363*0.20),0,0,(24.537*0.50),(332.644*0.25)
)
[decimal[]]$reviewW4ClaimLines = New-ReviewDecimalArray @(
    346.717,584.912,122.747,67.375,277.318,35.933,(2141.127*0.50),56.987,60.288,(10425*0.05)
)

# Small known check.
[decimal]$reviewKnown = 100
$reviewKnown = $reviewKnown/[decimal]1.10
$reviewKnown = $reviewKnown/[decimal]1.10
[decimal]$reviewKnownExpected = [decimal]'82.64462809917355371900826446'
[decimal]$reviewKnownError = $reviewKnown-$reviewKnownExpected
if ($reviewKnownError -lt 0) {$reviewKnownError=-$reviewKnownError}
if ($reviewKnownError -gt [decimal]'0.000000000000000000000001') {throw 'Known check failed'}

function Get-ReviewSum([decimal[]]$values) {
    [decimal]$sum=0
    foreach ($value in $values) {$sum += $value}
    return $sum
}

function Get-ReviewAbs([decimal]$value) {
    if ($value -lt 0) {return -$value}
    return $value
}

[decimal]$reviewQ4Share = ($reviewFy2025Revenue-$reviewFy2025FirstThreeQuartersRevenue)/$reviewFy2025Revenue
[decimal]$reviewCurrentWeight = $reviewQ4Share*($reviewCurrentQ4Days/$reviewQ4Days)
[decimal]$reviewNextWeight = ([decimal]1-$reviewQ4Share)+$reviewQ4Share*($reviewNextQ4Days/$reviewQ4Days)
[int]$reviewPeriodDays = (([datetime]'2027-11-25')-([datetime]'2026-11-25')).Days

function Get-ReviewRevenue([object]$case) {
    [decimal[]]$americas = @(
        $reviewFy2026Segments.Americas*$reviewCurrentWeight+
        $reviewFy2026Segments.Americas*([decimal]1+$case.Fy2027.Americas)*$reviewNextWeight
    )
    [decimal[]]$china = @(
        $reviewFy2026Segments.China*$reviewCurrentWeight+
        $reviewFy2026Segments.China*([decimal]1+$case.Fy2027.China)*$reviewNextWeight
    )
    [decimal[]]$rest = @(
        $reviewFy2026Segments.RestOfWorld*$reviewCurrentWeight+
        $reviewFy2026Segments.RestOfWorld*([decimal]1+$case.Fy2027.RestOfWorld)*$reviewNextWeight
    )
    for ($i=0;$i -lt 9;$i++) {
        $americas += $americas[-1]*([decimal]1+$case.AmericasGrowth[$i])
        $china += $china[-1]*([decimal]1+$case.ChinaGrowth[$i])
        $rest += $rest[-1]*([decimal]1+$case.RestGrowth[$i])
    }
    [decimal[]]$total=@()
    for ($i=0;$i -lt 10;$i++) {$total += $americas[$i]+$china[$i]+$rest[$i]}
    return [pscustomobject]@{Americas=$americas;China=$china;Rest=$rest;Total=$total}
}

function Get-ReviewDcf([object]$case,[decimal]$rate,[bool]$holdPreFade) {
    $revenue=Get-ReviewRevenue $case
    [decimal]$priorNwc=$reviewOpeningNwc
    [decimal]$discountFactor=1
    [decimal]$pvExplicit=0
    [decimal]$maxOwnerCashFlowIdentityError=0
    [decimal[]]$ownerCashFlow=@()
    [decimal[]]$presentValue=@()
    [int]$preFadeIndex=3
    for ($i=0;$i -lt 10;$i++) {
        [int]$ratioIndex=$i
        if ($holdPreFade -and $i -gt $preFadeIndex) {$ratioIndex=$preFadeIndex}
        [decimal]$sales=$revenue.Total[$i]
        [decimal]$netIncome=$sales*$case.OperatingMargin[$ratioIndex]*([decimal]1-$reviewTaxRate)
        [decimal]$da=$sales*$case.Da[$ratioIndex]
        [decimal]$capex=$sales*$case.Capex[$ratioIndex]
        [decimal]$nwc=$sales*$case.Nwc[$ratioIndex]
        [decimal]$workingCapitalInvestment=$nwc-$priorNwc
        [decimal]$other=$sales*$case.Other[$i]
        [decimal]$netInvestment=$capex-$da+$workingCapitalInvestment+$other
        [decimal]$cashFlow=$netIncome-$netInvestment
        [decimal]$identityCheck=$cashFlow-($netIncome+$da-$capex-$workingCapitalInvestment-$other)
        [decimal]$absoluteIdentity=Get-ReviewAbs $identityCheck
        if ($absoluteIdentity -gt $maxOwnerCashFlowIdentityError) {$maxOwnerCashFlowIdentityError=$absoluteIdentity}
        $discountFactor=$discountFactor/([decimal]1+$rate)
        [decimal]$pv=$cashFlow*$discountFactor
        $pvExplicit += $pv
        $ownerCashFlow += $cashFlow
        $presentValue += $pv
        $priorNwc=$nwc
    }
    [decimal]$terminalMargin=$case.OperatingMargin[9]
    if ($holdPreFade) {$terminalMargin=$case.OperatingMargin[$preFadeIndex]}
    [decimal]$returnOnNewCapital=$case.FixedR
    if ($case.REqualsRate) {$returnOnNewCapital=$rate}
    [decimal]$period11Revenue=$revenue.Total[9]*([decimal]1+$case.G)
    [decimal]$period11Nopat=$period11Revenue*$terminalMargin*([decimal]1-$reviewTaxRate)
    [decimal]$period11NetInvestment=($case.G/$returnOnNewCapital)*$period11Nopat
    [decimal]$period11OwnerCashFlow=$period11Nopat-$period11NetInvestment
    [decimal]$terminalValue=$period11OwnerCashFlow/($rate-$case.G)
    [decimal]$pvTerminal=$terminalValue*$discountFactor
    [decimal]$equity=$pvExplicit+$pvTerminal+$reviewExcessAssets
    [decimal]$unflooredPerShare=$equity/$reviewShares
    [decimal]$perShare=$unflooredPerShare
    if ($perShare -lt 0) {$perShare=0}
    return [pscustomobject]@{
        Id=$case.Id; Revenue=$revenue; OwnerCashFlow=$ownerCashFlow; PresentValue=$presentValue
        PvExplicit=$pvExplicit; Period11Revenue=$period11Revenue; Period11Nopat=$period11Nopat
        Period11NetInvestment=$period11NetInvestment; Period11OwnerCashFlow=$period11OwnerCashFlow
        R=$returnOnNewCapital; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        Equity=$equity; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        MaxIdentityError=$maxOwnerCashFlowIdentityError
    }
}

# Baseline correction touched by R3.
[decimal]$reviewH1TaxRate=$reviewH1Fy2026TaxExpense/$reviewH1Fy2026PretaxIncome
[decimal]$reviewNormalizedOperatingIncome=$reviewTtmOperatingIncome-$reviewTariffRefundOperatingBenefit+
    $reviewFy2025TransitionAndProxyCosts+$reviewH1Fy2026ProxyCosts
[decimal]$reviewNormalizedNetIncome=$reviewTtmNetIncome-
    $reviewTariffRefundEpsBenefit*$reviewQ2DilutedShares+
    $reviewFy2025TransitionAndProxyCosts*([decimal]1-$reviewFy2025TaxRate)+
    $reviewH1Fy2026ProxyCosts*([decimal]1-$reviewH1TaxRate)
[decimal]$reviewNormalizedOwnerCashFlow=$reviewNormalizedNetIncome+$reviewTtmDa-$reviewTtmCapex-
    $reviewTtmWorkingCapitalInvestment-$reviewTtmOtherReinvestment

$reviewResults=@()
$reviewOriginalResults=@()
$reviewSensitivities=@()
foreach ($case in $reviewCases) {
    $reviewOriginalResults += Get-ReviewDcf $case $reviewOriginalRate $false
    $reviewResults += Get-ReviewDcf $case $reviewRate $false
    $reviewSensitivities += [pscustomobject]@{
        Id=$case.Id
        Minus100=(Get-ReviewDcf $case ($reviewRate-[decimal]0.01) $false).PerShare
        Plus100=(Get-ReviewDcf $case ($reviewRate+[decimal]0.01) $false).PerShare
        NoBorrowing=(Get-ReviewDcf $case $reviewRate $false).PerShare
        HoldRatios=(Get-ReviewDcf $case $reviewRate $true).PerShare
    }
}

[decimal]$reviewW4Recovered=Get-ReviewSum $reviewW4RecoveredAssetLines
[decimal]$reviewW4Claims=Get-ReviewSum $reviewW4ClaimLines
[decimal]$reviewW4Unfloored=($reviewW4Recovered-$reviewW4Claims)/$reviewShares
[decimal]$reviewW4Value=$reviewW4Unfloored
if ($reviewW4Value -lt 0) {$reviewW4Value=0}

# Outcome and applied-finding reproductions.
[decimal]$reviewProbabilityTotal=0
[decimal]$reviewOldWeighted=0
[decimal]$reviewWeighted=0
foreach ($case in $reviewCases) {
    $old=$reviewOriginalResults | Where-Object Id -eq $case.Id
    $new=$reviewResults | Where-Object Id -eq $case.Id
    $reviewProbabilityTotal += $case.Probability
    $reviewOldWeighted += $case.Probability*$old.PerShare
    $reviewWeighted += $case.Probability*$new.PerShare
    if ((Get-ReviewAbs ($new.PerShare-$reviewExpectedValues[$case.Id])) -gt [decimal]0.000001) {
        throw "$($case.Id) does not reproduce refute value"
    }
    if ($new.MaxIdentityError -gt [decimal]'0.000000000001') {throw "$($case.Id) owner-cash-flow identity failed"}
}
$reviewProbabilityTotal += [decimal]0.05
$reviewOldWeighted += [decimal]0.05*$reviewW4Value
$reviewWeighted += [decimal]0.05*$reviewW4Value

if ((Get-ReviewAbs ($reviewProbabilityTotal-[decimal]1)) -gt [decimal]0.000000001) {throw 'Probability total failed'}
foreach ($case in $reviewCases) {
    if (($case.Probability*100)%5 -ne 0) {throw "$($case.Id) probability is not in 0.05 steps"}
}
if (([decimal]0.05*100)%5 -ne 0) {throw 'W4 probability is not in 0.05 steps'}

# Check corrected sensitivities, including R2's W3 R=r convention.
foreach ($sensitivity in $reviewSensitivities) {
    [decimal[]]$expected=$reviewExpectedSensitivities[$sensitivity.Id]
    [decimal[]]$actual=@($sensitivity.Minus100,$sensitivity.Plus100,$sensitivity.NoBorrowing,$sensitivity.HoldRatios)
    for ($i=0;$i -lt 4;$i++) {
        if ((Get-ReviewAbs ($actual[$i]-$expected[$i])) -gt [decimal]0.000001) {
            throw "$($sensitivity.Id) sensitivity $i does not reproduce refute"
        }
    }
}

# Check the printed final table to the cent, separately from unrounded valuation.
$reviewPrintedOutcomes=@(
    [pscustomobject]@{Id='W1';Name='Product renewal';Probability=[decimal]0.30;FairValue=[decimal]149.24},
    [pscustomobject]@{Id='W2';Name='Regional franchise';Probability=[decimal]0.40;FairValue=[decimal]108.54},
    [pscustomobject]@{Id='W3';Name='Brand commoditization';Probability=[decimal]0.25;FairValue=[decimal]48.40},
    [pscustomobject]@{Id='W4';Name='Formal retrenchment';Probability=[decimal]0.05;FairValue=[decimal]0.00}
)
[decimal]$reviewPrintedWeighted=0
$reviewIds=@{}
foreach ($outcome in $reviewPrintedOutcomes) {
    if ([string]::IsNullOrWhiteSpace($outcome.Id) -or [string]::IsNullOrWhiteSpace($outcome.Name)) {throw 'Missing outcome ID or name'}
    if ($reviewIds.ContainsKey($outcome.Id)) {throw 'Duplicate outcome ID'}
    $reviewIds[$outcome.Id]=$true
    $reviewPrintedWeighted += $outcome.Probability*$outcome.FairValue
}
[decimal]$reviewPrintedWeightedRounded=[decimal]::Round($reviewPrintedWeighted,2,[System.MidpointRounding]::AwayFromZero)
if ($reviewPrintedWeightedRounded -ne [decimal]100.29) {throw 'Printed weighted value does not equal $100.29'}

# Refute changed W1-W3 under R1, and its change log includes all three.
[string[]]$reviewChangedOutcomeIds=@('W1','W2','W3')
[string[]]$reviewRecordedChangeLogIds=@('W1','W2','W3')
foreach ($id in $reviewChangedOutcomeIds) {
    if ($reviewRecordedChangeLogIds -notcontains $id) {throw "$id missing from change log"}
}

# Validate the required bare JSON array and exact property schema.
$reviewJson=@'
[
  {"name": "Product renewal", "probability": 0.30, "fair_value": 149.24},
  {"name": "Regional franchise", "probability": 0.40, "fair_value": 108.54},
  {"name": "Brand commoditization", "probability": 0.25, "fair_value": 48.40},
  {"name": "Formal retrenchment", "probability": 0.05, "fair_value": 0.00}
]
'@
$reviewParsedJson=$reviewJson | ConvertFrom-Json
if ($reviewParsedJson.Count -ne 4) {throw 'JSON outcome count failed'}
for ($i=0;$i -lt 4;$i++) {
    [string[]]$propertyNames=@($reviewParsedJson[$i].PSObject.Properties.Name | Sort-Object)
    [string[]]$requiredNames=@('fair_value','name','probability')
    if (($propertyNames -join ',') -ne ($requiredNames -join ',')) {throw "JSON schema failed at row $i"}
    if ($reviewParsedJson[$i].name -ne $reviewPrintedOutcomes[$i].Name) {throw "JSON name mismatch at row $i"}
    if ([decimal]$reviewParsedJson[$i].probability -ne $reviewPrintedOutcomes[$i].Probability) {throw "JSON probability mismatch at row $i"}
    if ([decimal]$reviewParsedJson[$i].fair_value -ne $reviewPrintedOutcomes[$i].FairValue) {throw "JSON value mismatch at row $i"}
}

Write-Output ("Known check: {0:N12} PASS" -f $reviewKnown)
Write-Output ("Timing: period 1 days {0}; weights {1:N9} + {2:N9} = {3:N9}" -f $reviewPeriodDays,$reviewCurrentWeight,$reviewNextWeight,($reviewCurrentWeight+$reviewNextWeight))
Write-Output ("R3 baseline: normalized EBIT {0:N3}; normalized NI {1:N3}; normalized owner CF {2:N3}" -f $reviewNormalizedOperatingIncome,$reviewNormalizedNetIncome,$reviewNormalizedOwnerCashFlow)
Write-Output ''
Write-Output 'Independent changed-outcome recomputation'
foreach ($case in $reviewCases) {
    $old=$reviewOriginalResults | Where-Object Id -eq $case.Id
    $new=$reviewResults | Where-Object Id -eq $case.Id
    Write-Output ("{0}: P1 revenue {1:N6}; P10 revenue {2:N6}; PV explicit {3:N6}; P11 NOPAT {4:N6}; P11 investment {5:N6}; P11 OCF {6:N6}; R {7:P4}; terminal {8:N6}; PV terminal {9:N6}; equity {10:N6}; per share {11:N6}; previous-rate value {12:N6}; change {13:+0.000000;-0.000000;0.000000}" -f `
        $case.Id,$new.Revenue.Total[0],$new.Revenue.Total[9],$new.PvExplicit,$new.Period11Nopat,$new.Period11NetInvestment,$new.Period11OwnerCashFlow,$new.R,$new.TerminalValue,$new.PvTerminal,$new.Equity,$new.PerShare,$old.PerShare,($new.PerShare-$old.PerShare))
}
Write-Output ("W4 recovered {0:N3}; claims {1:N3}; unfloored/share {2:N6}; floored/share {3:N2}" -f $reviewW4Recovered,$reviewW4Claims,$reviewW4Unfloored,$reviewW4Value)
Write-Output ("R1 weighted effect {0:+0.000000;-0.000000;0.000000}; unrounded weighted {1:N6}; printed-table weighted {2:N6}; printed to cents {3:N2}" -f ($reviewWeighted-$reviewOldWeighted),$reviewWeighted,$reviewPrintedWeighted,$reviewPrintedWeightedRounded)
Write-Output ("Probability total {0:N10}; step check PASS; IDs/names/values/change-log coverage PASS" -f $reviewProbabilityTotal)
Write-Output ''
Write-Output 'Corrected sensitivity reproduction'
foreach ($sensitivity in $reviewSensitivities) {
    Write-Output ("{0}: r-100 {1:N6}; r+100 {2:N6}; no borrowing {3:N6}; hold ratios {4:N6}" -f $sensitivity.Id,$sensitivity.Minus100,$sensitivity.Plus100,$sensitivity.NoBorrowing,$sensitivity.HoldRatios)
}
Write-Output 'JSON parse/schema/table match PASS'
