$ErrorActionPreference = 'Stop'

# Walmart refute-stage independent recomputation.
# USD millions except per-share amounts. Every arithmetic input and calculated
# amount is [decimal]. Discount factors are built by repeated multiplication.

# Required small known calculation.
[decimal]$knownLeft = 7
[decimal]$knownRight = 4
[decimal]$knownResult = $knownLeft * $knownRight
if ($knownResult -ne [decimal]28) { throw 'Decimal arithmetic check failed.' }

function ConvertTo-Decimals([string]$Text) {
    return [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

# Valuation and capital inputs.
[decimal]$treasury = 0.0491
[decimal]$erp = 0.0441
[decimal]$discountRate = $treasury + $erp
[decimal]$reportedModelRate = 0.0933
[decimal]$shares = 7952
[decimal]$cash = 13432
[decimal]$ttmRevenueInput = 745179
[decimal]$operatingCashRatio = 0.015
[decimal]$investmentFairValueJanuary = 5675
[decimal]$excessAssets = $cash - ($ttmRevenueInput * $operatingCashRatio) + $investmentFairValueJanuary
[decimal]$openingDebt = 64292
[decimal]$latestEquityIncludingNci = 106468
[decimal]$latestRedeemableNci = 293
[decimal]$openingInvestedCapital = $openingDebt + $latestEquityIncludingNci + $latestRedeemableNci - $cash - $investmentFairValueJanuary
[decimal]$debtFraction = $openingDebt / $openingInvestedCapital
[decimal]$openingPpe = 146694
[decimal]$openingNwc = ($ttmRevenueInput * $operatingCashRatio) + 12769 + 70630 + 4611 - 71410 - 32550 - 487
[decimal]$openingOtherNoa = $openingInvestedCapital - $openingPpe - $openingNwc
[decimal]$interestRate = (2799 - 2090 + 1736) / ((51523 + $openingDebt) / 2)
[decimal]$taxRate = 0.24
[decimal]$nciRate = 0.025

# TTM baseline bridge inputs.
[decimal]$fy26Revenue = 713163
[decimal]$priorNineRevenue = 522507
[decimal]$currentNineRevenue = 554523
[decimal]$fy26OperatingIncome = 29825
[decimal]$priorNineOperatingIncome = 21117
[decimal]$currentNineOperatingIncome = 24646
[decimal]$fy26NetIncome = 22270
[decimal]$priorNineNetIncome = 17878
[decimal]$currentNineNetIncome = 17114
[decimal]$fy26Da = 14203
[decimal]$priorNineDa = 10462
[decimal]$currentNineDa = 11763
[decimal]$fy26Capex = 26642
[decimal]$priorNineCapex = 18627
[decimal]$currentNineCapex = 22621
[decimal]$fy26Acquisitions = 53
[decimal]$priorNineAcquisitions = 44
[decimal]$currentNineAcquisitions = 998
[decimal]$fy26CoreWcCash = -1136 - 1443 + 1611 + 1607
[decimal]$priorNineCoreWcCash = -2128 - 8221 + 7277 + 894
[decimal]$currentNineCoreWcCash = -1749 - 11898 + 8842 + 1179

# Period-one bridge inputs.
[decimal]$fy27Us = 504398
[decimal]$fy27International = 147465
[decimal]$fy27Sams = 103367
[decimal]$corporateRevenue = 83
[decimal]$remainingFy27Days = 68
[decimal]$nextFyDays = 297
[decimal]$yearDays = 365

# Outcome inputs re-entered from the model report, rather than importing its script.
$cases = @(
    [pscustomobject]@{
        Id='O1'; Name='Integrated Flywheel'; Probability=[decimal]0.50; G=[decimal]0.0325; R=[decimal]0.125; Moat=$true
        UsGrowth=ConvertTo-Decimals '0.045,0.045,0.0425,0.040,0.038,0.036,0.035,0.034,0.033,0.0325'
        IntlGrowth=ConvertTo-Decimals '0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.0375,0.035,0.0325'
        SamsGrowth=ConvertTo-Decimals '0.060,0.055,0.050,0.045,0.040,0.0375,0.035,0.034,0.033,0.0325'
        UsMargin=ConvertTo-Decimals '0.0555,0.0570,0.0585,0.0595,0.0605,0.0610,0.0615,0.0620,0.0623,0.0625'
        IntlMargin=ConvertTo-Decimals '0.0435,0.0445,0.0455,0.0465,0.0475,0.0480,0.0485,0.0490,0.0495,0.0500'
        SamsMargin=ConvertTo-Decimals '0.0260,0.0270,0.0280,0.0290,0.0300,0.0305,0.0310,0.0315,0.0318,0.0320'
        CorpCost=ConvertTo-Decimals '0.0038,0.00375,0.00370,0.00365,0.00360,0.00355,0.00350,0.00345,0.00340,0.00335'
        Capex=ConvertTo-Decimals '0.042,0.043,0.043,0.041,0.039,0.037,0.035,0.0335,0.0325,0.032'
        Da=ConvertTo-Decimals '0.0215,0.0220,0.0225,0.0230,0.0235,0.0240,0.0243,0.0245,0.0247,0.0248'
        Nwc=ConvertTo-Decimals '-0.0075,-0.0080,-0.0085,-0.0090,-0.0095,-0.0100,-0.0100,-0.0100,-0.0100,-0.0100'
        Other=ConvertTo-Decimals '0.0020,0.0020,0.0018,0.0015,0.0012,0.0010,0.0010,0.0010,0.0010,0.0010'
        Reset=ConvertTo-Decimals '0,0,0,0,0,0,0,0,0,0'
    },
    [pscustomobject]@{
        Id='O2'; Name='Scale Retailer'; Probability=[decimal]0.30; G=[decimal]0.030; R=[decimal]0.105; Moat=$true
        UsGrowth=ConvertTo-Decimals '0.035,0.0325,0.030,0.030,0.029,0.029,0.029,0.030,0.030,0.030'
        IntlGrowth=ConvertTo-Decimals '0.045,0.040,0.035,0.0325,0.030,0.030,0.030,0.030,0.030,0.030'
        SamsGrowth=ConvertTo-Decimals '0.040,0.0375,0.035,0.0325,0.030,0.030,0.030,0.030,0.030,0.030'
        UsMargin=ConvertTo-Decimals '0.0545,0.0548,0.0550,0.0548,0.0545,0.0543,0.0540,0.0538,0.0535,0.0533'
        IntlMargin=ConvertTo-Decimals '0.0415,0.0418,0.0420,0.0418,0.0415,0.0413,0.0410,0.0408,0.0405,0.0403'
        SamsMargin=ConvertTo-Decimals '0.0250,0.0255,0.0260,0.0258,0.0255,0.0253,0.0250,0.0250,0.0250,0.0250'
        CorpCost=ConvertTo-Decimals '0.0039,0.00385,0.00380,0.00380,0.00380,0.00380,0.00380,0.00380,0.00380,0.00380'
        Capex=ConvertTo-Decimals '0.040,0.040,0.039,0.037,0.035,0.0335,0.0325,0.0315,0.0305,0.030'
        Da=ConvertTo-Decimals '0.0215,0.0220,0.0225,0.0230,0.0234,0.0237,0.0239,0.0240,0.0240,0.0240'
        Nwc=ConvertTo-Decimals '-0.0070,-0.0070,-0.0070,-0.0070,-0.0075,-0.0075,-0.0075,-0.0075,-0.0075,-0.0075'
        Other=ConvertTo-Decimals '0.0010,0.0010,0.0010,0.0008,0.0007,0.0005,0.0005,0.0005,0.0005,0.0005'
        Reset=ConvertTo-Decimals '0,0,0,0,0,0,0,0,0,0'
    },
    [pscustomobject]@{
        Id='O3'; Name='Channel Erosion'; Probability=[decimal]0.15; G=[decimal]0.020; R=[decimal]0; Moat=$false
        UsGrowth=ConvertTo-Decimals '0.020,0.010,0.000,-0.010,-0.010,0.000,0.005,0.010,0.015,0.020'
        IntlGrowth=ConvertTo-Decimals '0.015,0.000,-0.020,-0.030,-0.020,-0.010,0.000,0.010,0.015,0.020'
        SamsGrowth=ConvertTo-Decimals '0.025,0.015,0.000,-0.010,-0.010,0.000,0.005,0.010,0.015,0.020'
        UsMargin=ConvertTo-Decimals '0.0520,0.0480,0.0440,0.0410,0.0390,0.0380,0.0375,0.0370,0.0368,0.0365'
        IntlMargin=ConvertTo-Decimals '0.0390,0.0350,0.0300,0.0260,0.0240,0.0230,0.0230,0.0235,0.0240,0.0245'
        SamsMargin=ConvertTo-Decimals '0.0240,0.0220,0.0200,0.0190,0.0185,0.0185,0.0190,0.0195,0.0200,0.0200'
        CorpCost=ConvertTo-Decimals '0.0042,0.0045,0.0048,0.0050,0.0052,0.0053,0.0053,0.0052,0.0051,0.0050'
        Capex=ConvertTo-Decimals '0.038,0.035,0.032,0.028,0.025,0.024,0.024,0.0245,0.025,0.025'
        Da=ConvertTo-Decimals '0.0210,0.0215,0.0215,0.0210,0.0205,0.0200,0.0198,0.0198,0.0198,0.0200'
        Nwc=ConvertTo-Decimals '-0.0060,-0.0040,-0.0020,0.0000,0.0020,0.0030,0.0030,0.0020,0.0010,0.0000'
        Other=ConvertTo-Decimals '0.0005,0.0005,0.0002,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000'
        Reset=ConvertTo-Decimals '0,0,0,0,0,0,0,0,0,0'
    },
    [pscustomobject]@{
        Id='O4'; Name='Forced Reset'; Probability=[decimal]0.05; G=[decimal]0.025; R=[decimal]0.105; Moat=$true
        UsGrowth=ConvertTo-Decimals '0.020,-0.010,0.000,0.010,0.015,0.020,0.0225,0.023,0.024,0.025'
        IntlGrowth=ConvertTo-Decimals '-0.050,-0.100,-0.050,0.000,0.010,0.020,0.0225,0.023,0.024,0.025'
        SamsGrowth=ConvertTo-Decimals '0.025,0.000,0.005,0.010,0.015,0.020,0.0225,0.023,0.024,0.025'
        UsMargin=ConvertTo-Decimals '0.0470,0.0430,0.0440,0.0460,0.0480,0.0490,0.0500,0.0505,0.0510,0.0515'
        IntlMargin=ConvertTo-Decimals '0.0320,0.0200,0.0240,0.0280,0.0310,0.0330,0.0340,0.0350,0.0355,0.0360'
        SamsMargin=ConvertTo-Decimals '0.0230,0.0200,0.0220,0.0240,0.0250,0.0260,0.0265,0.0270,0.0275,0.0280'
        CorpCost=ConvertTo-Decimals '0.0060,0.0065,0.0055,0.0048,0.0044,0.0042,0.0041,0.0040,0.0039,0.0038'
        Capex=ConvertTo-Decimals '0.032,0.025,0.028,0.032,0.033,0.033,0.0325,0.032,0.0315,0.031'
        Da=ConvertTo-Decimals '0.0210,0.0215,0.0215,0.0215,0.0220,0.0225,0.0230,0.0233,0.0235,0.0237'
        Nwc=ConvertTo-Decimals '-0.0050,-0.0020,0.0000,0.0010,0.0010,0.0005,0.0000,-0.0010,-0.0020,-0.0030'
        Other=ConvertTo-Decimals '0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005'
        Reset=ConvertTo-Decimals '5000,3000,1000,0,0,0,0,0,0,0'
    }
)

function Invoke-Recomputation {
    param(
        [Parameter(Mandatory)]$Case,
        [Parameter(Mandatory)][decimal]$Rate,
        [bool]$NoBorrowing = $false,
        [bool]$HoldPeriodThreeRatios = $false
    )

    [decimal]$us = 0
    [decimal]$intl = 0
    [decimal]$sams = 0
    [decimal]$priorNwc = $openingNwc
    [decimal]$netPpe = $openingPpe
    [decimal]$otherNoa = $openingOtherNoa
    [decimal]$debt = $openingDebt
    [decimal]$discountFactor = 1
    [decimal]$explicitPv = 0
    [decimal]$maxBalanceError = 0
    $schedule = @()

    for ($period = 0; $period -lt 10; $period++) {
        if ($period -eq 0) {
            $us = $fy27Us * (($remainingFy27Days / $yearDays) + ($nextFyDays / $yearDays) * (1 + $Case.UsGrowth[$period]))
            $intl = $fy27International * (($remainingFy27Days / $yearDays) + ($nextFyDays / $yearDays) * (1 + $Case.IntlGrowth[$period]))
            $sams = $fy27Sams * (($remainingFy27Days / $yearDays) + ($nextFyDays / $yearDays) * (1 + $Case.SamsGrowth[$period]))
        } else {
            $us *= 1 + $Case.UsGrowth[$period]
            $intl *= 1 + $Case.IntlGrowth[$period]
            $sams *= 1 + $Case.SamsGrowth[$period]
        }

        [int]$ratioPeriod = $period
        if ($HoldPeriodThreeRatios -and $period -gt 2) { $ratioPeriod = 2 }
        [decimal]$revenue = $us + $intl + $sams + $corporateRevenue
        [decimal]$operatingIncome = ($us * $Case.UsMargin[$ratioPeriod]) + ($intl * $Case.IntlMargin[$ratioPeriod]) + ($sams * $Case.SamsMargin[$ratioPeriod]) - ($revenue * $Case.CorpCost[$ratioPeriod])
        [decimal]$interest = $debt * $interestRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$netIncomeCommon = $pretax * (1 - $taxRate) * (1 - $nciRate)
        [decimal]$da = $revenue * $Case.Da[$ratioPeriod]
        [decimal]$capex = $revenue * $Case.Capex[$ratioPeriod]
        [decimal]$endingNwc = $revenue * $Case.Nwc[$ratioPeriod]
        [decimal]$wcInvestment = $endingNwc - $priorNwc
        [decimal]$otherInvestment = ($revenue * $Case.Other[$period]) + $Case.Reset[$period]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrowing = 0
        if (-not $NoBorrowing) { $borrowing = $debtFraction * $netInvestment }
        [decimal]$ownerCashFlow = $netIncomeCommon - $netInvestment + $borrowing

        $netPpe += $capex - $da
        $otherNoa += $otherInvestment
        $debt += $borrowing
        [decimal]$investedCapital = $netPpe + $endingNwc + $otherNoa
        [decimal]$ownerCapital = $investedCapital - $debt
        [decimal]$balanceError = $investedCapital - $debt - $ownerCapital
        [decimal]$absoluteBalanceError = $balanceError
        if ($absoluteBalanceError -lt 0) { $absoluteBalanceError = -$absoluteBalanceError }
        if ($absoluteBalanceError -gt $maxBalanceError) { $maxBalanceError = $absoluteBalanceError }

        $discountFactor *= 1 + $Rate
        [decimal]$presentValue = $ownerCashFlow / $discountFactor
        $explicitPv += $presentValue
        $schedule += [pscustomobject]@{ Period=$period+1; Revenue=$revenue; OperatingIncome=$operatingIncome; NetIncomeCommon=$netIncomeCommon; Da=$da; Capex=$capex; WcInvestment=$wcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCashFlow=$ownerCashFlow; PresentValue=$presentValue; Nwc=$endingNwc; NetPpe=$netPpe; OtherNoa=$otherNoa; InvestedCapital=$investedCapital; Debt=$debt; OwnerCapital=$ownerCapital; BalanceError=$balanceError }
        $priorNwc = $endingNwc
    }

    $last = $schedule[-1]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $Case.G)
    [decimal]$terminalOperatingIncome = $terminalRevenue * ($last.OperatingIncome / $last.Revenue)
    [decimal]$terminalNetIncomeCommon = ($terminalOperatingIncome - ($last.Debt * $interestRate)) * (1 - $taxRate) * (1 - $nciRate)
    [decimal]$terminalNopat = $terminalOperatingIncome * (1 - $taxRate)
    [decimal]$terminalReturn = $Rate
    if ($Case.Moat) { $terminalReturn = $Case.R }
    [decimal]$terminalNetInvestment = ($Case.G / $terminalReturn) * $terminalNopat
    [decimal]$terminalBorrowing = 0
    if (-not $NoBorrowing) { $terminalBorrowing = $debtFraction * $terminalNetInvestment }
    [decimal]$terminalOwnerCashFlow = $terminalNetIncomeCommon - $terminalNetInvestment + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCashFlow / ($Rate - $Case.G)
    [decimal]$terminalPv = $terminalValue / $discountFactor
    [decimal]$equityValue = $explicitPv + $terminalPv + $excessAssets
    [decimal]$perShare = $equityValue / $shares
    if ($perShare -lt 0) { $perShare = 0 }

    return [pscustomobject]@{ Id=$Case.Id; Name=$Case.Name; Probability=$Case.Probability; Schedule=$schedule; ExplicitPv=$explicitPv; TerminalNopat=$terminalNopat; TerminalNetInvestment=$terminalNetInvestment; TerminalOwnerCashFlow=$terminalOwnerCashFlow; TerminalValue=$terminalValue; TerminalPv=$terminalPv; EquityValue=$equityValue; PerShare=$perShare; MaxBalanceError=$maxBalanceError }
}

# Independent baseline bridge.
[decimal]$ttmRevenue = $fy26Revenue - $priorNineRevenue + $currentNineRevenue
[decimal]$ttmOperatingIncome = $fy26OperatingIncome - $priorNineOperatingIncome + $currentNineOperatingIncome
[decimal]$ttmNetIncome = $fy26NetIncome - $priorNineNetIncome + $currentNineNetIncome
[decimal]$ttmDa = $fy26Da - $priorNineDa + $currentNineDa
[decimal]$ttmCapex = $fy26Capex - $priorNineCapex + $currentNineCapex
[decimal]$ttmAcquisitions = $fy26Acquisitions - $priorNineAcquisitions + $currentNineAcquisitions
[decimal]$ttmWcInvestment = -($fy26CoreWcCash - $priorNineCoreWcCash + $currentNineCoreWcCash)

# Correctly timed TTM ROIC cross-check. Because October investment fair values
# are not disclosed, show both a no-investment-offset measure and a timing-only
# measure that applies the model's January $5,675 balance to both endpoints.
[decimal]$october2025Debt = 8401 + 3523 + 842 + 34445 + 5916
[decimal]$october2025Equity = 102206
[decimal]$october2025RedeemableNci = 306
[decimal]$october2025Cash = 10582
[decimal]$october2026CapitalNoInvestmentOffset = 64292 + 106468 + 293 - 13432
[decimal]$october2025CapitalNoInvestmentOffset = $october2025Debt + $october2025Equity + $october2025RedeemableNci - $october2025Cash
[decimal]$normalizedNopat = 33535 * (1 - $taxRate)
[decimal]$correctTtmRoicNoInvestmentOffset = $normalizedNopat / (($october2025CapitalNoInvestmentOffset + $october2026CapitalNoInvestmentOffset) / 2)
[decimal]$correctTtmRoicTimingOnly = $normalizedNopat / ((($october2025CapitalNoInvestmentOffset - $investmentFairValueJanuary) + ($october2026CapitalNoInvestmentOffset - $investmentFairValueJanuary)) / 2)

'KNOWN|{0} x {1} = {2}' -f $knownLeft,$knownRight,$knownResult
'BASELINE|Revenue={0:N0}|Operating income={1:N0}|Net income={2:N0}|D&A={3:N0}|Capex={4:N0}|WC investment={5:N0}|Acquisitions={6:N0}' -f $ttmRevenue,$ttmOperatingIncome,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmWcInvestment,$ttmAcquisitions
'CONSTANTS|r={0:P4}|L={1:P6}|Excess assets={2:N3}|Interest rate={3:P6}' -f $discountRate,$debtFraction,$excessAssets,$interestRate
'ROIC|Correct endpoints, no undisclosed October investment offset={0:P4}|Timing-only, holding January investment assumption={1:P4}' -f $correctTtmRoicNoInvestmentOffset,$correctTtmRoicTimingOnly

$results = @()
[decimal]$probabilityTotal = 0
[decimal]$weightedValue = 0
[decimal]$reportedWeightedValue = 0
foreach ($case in $cases) {
    $reported = Invoke-Recomputation -Case $case -Rate $reportedModelRate
    $base = Invoke-Recomputation -Case $case -Rate $discountRate
    $lowRate = Invoke-Recomputation -Case $case -Rate ($discountRate - [decimal]0.01)
    $highRate = Invoke-Recomputation -Case $case -Rate ($discountRate + [decimal]0.01)
    $noBorrow = Invoke-Recomputation -Case $case -Rate $discountRate -NoBorrowing $true
    $held = Invoke-Recomputation -Case $case -Rate $discountRate -HoldPeriodThreeRatios $true
    $probabilityTotal += $case.Probability
    $weightedValue += $case.Probability * $base.PerShare
    $reportedWeightedValue += $case.Probability * $reported.PerShare
    $results += $base
    'OUTCOME|{0}|Per share={1:N6}|Explicit PV={2:N3}|P11 NOPAT={3:N3}|P11 net investment={4:N3}|P11 owner CF={5:N3}|TV={6:N3}|PV TV={7:N3}|Equity={8:N3}|Max balance error={9:N8}' -f $case.Id,$base.PerShare,$base.ExplicitPv,$base.TerminalNopat,$base.TerminalNetInvestment,$base.TerminalOwnerCashFlow,$base.TerminalValue,$base.TerminalPv,$base.EquityValue,$base.MaxBalanceError
    'CHANGE|{0}|Reported-rate value={1:N6}|Corrected value={2:N6}|Per-share effect={3:N6}|Weighted effect={4:N6}' -f $case.Id,$reported.PerShare,$base.PerShare,($base.PerShare-$reported.PerShare),($case.Probability*($base.PerShare-$reported.PerShare))
    'SENSITIVITY|{0}|r-100bp={1:N6}|r+100bp={2:N6}|No borrowing={3:N6}|P3 ratios held={4:N6}' -f $case.Id,$lowRate.PerShare,$highRate.PerShare,$noBorrow.PerShare,$held.PerShare
    $base.Schedule | ForEach-Object {
        'ROW|{0}|P{1}|Revenue={2:N3}|OpInc={3:N3}|NI common={4:N3}|Net investment={5:N3}|Borrowing={6:N3}|Owner CF={7:N3}|PV={8:N3}|IC={9:N3}|Debt={10:N3}|Owner capital={11:N3}|Balance={12:N8}' -f $case.Id,$_.Period,$_.Revenue,$_.OperatingIncome,$_.NetIncomeCommon,$_.NetInvestment,$_.Borrowing,$_.OwnerCashFlow,$_.PresentValue,$_.InvestedCapital,$_.Debt,$_.OwnerCapital,$_.BalanceError
    }
}
'TOTAL|Probability={0:N6}|Reported-rate weighted value={1:N6}|Corrected weighted value={2:N6}|Effect={3:N6}' -f $probabilityTotal,$reportedWeightedValue,$weightedValue,($weightedValue-$reportedWeightedValue)
