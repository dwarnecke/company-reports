$ErrorActionPreference = 'Stop'

# Vertiv model-stage DCF. USD millions except per-share amounts and ratios.
# All rate and forecast inputs are stated here so later stages can change and rerun them.

# Common constants
[decimal]$treasury10Y = 0.0488       # U.S. Treasury, 2026-11-09 observation
[decimal]$impliedErp = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$equityHurdle = $treasury10Y + $impliedErp
[decimal]$shares = 392.746774
[decimal]$excessAssets = 1511.7
[decimal]$openingDebt = 2928.5
[decimal]$openingOperatingEquity = 5502.0 - $excessAssets
[decimal]$openingInvestedCapital = $openingDebt + $openingOperatingEquity
[decimal]$commonDebtShare = $openingDebt / $openingInvestedCapital
[decimal]$operatingCash = 750.0
[decimal]$openingNwc = -420.9
[decimal]$openingLongLivedAssets = $openingInvestedCapital - $operatingCash - $openingNwc

# Latest TTM regional revenue, derived from FY2025 + 9M2026 - 9M2025.
[decimal]$openingAmericasRevenue = 8760.3
[decimal]$openingApacRevenue = 2504.9
[decimal]$openingEmeaRevenue = 1851.4
[decimal]$openingRevenue = $openingAmericasRevenue + $openingApacRevenue + $openingEmeaRevenue

[decimal]$historicalRoic = 0.3056
$periodEnds = @('2027-11-10','2028-11-10','2029-11-10','2030-11-10','2031-11-10','2032-11-10','2033-11-10','2034-11-10','2035-11-10','2036-11-10')

function Get-DecimalPower {
    param([decimal]$Base, [int]$Exponent)
    [decimal]$result = 1
    if ($Exponent -eq 0) { return $result }
    1..$Exponent | ForEach-Object { $result = $result * $Base }
    return $result
}

function New-Spec {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$AmericasGrowth, [decimal[]]$ApacGrowth, [decimal[]]$EmeaGrowth,
        [decimal[]]$Price, [decimal[]]$OperatingMargin, [decimal[]]$AdjustedGap,
        [decimal[]]$DaRatio, [decimal[]]$CapexRatio, [decimal[]]$NwcRatio,
        [decimal[]]$OtherRatio, [decimal[]]$TaxRate, [decimal[]]$InterestRate,
        [decimal[]]$SbcRatio, [decimal]$TerminalGrowth,
        [int[]]$Commercial, [int[]]$Service, [int[]]$ExternalMarket,
        [int[]]$Quality, [int[]]$Delivery, [decimal[]]$Impairment,
        [int[]]$RoadmapFailure, [decimal[]]$AdvanceDecline, [int[]]$DemandStatement,
        [int[]]$Distress
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        AmericasGrowth=$AmericasGrowth; ApacGrowth=$ApacGrowth; EmeaGrowth=$EmeaGrowth
        Price=$Price; OperatingMargin=$OperatingMargin; AdjustedGap=$AdjustedGap
        DaRatio=$DaRatio; CapexRatio=$CapexRatio; NwcRatio=$NwcRatio
        OtherRatio=$OtherRatio; TaxRate=$TaxRate; InterestRate=$InterestRate
        SbcRatio=$SbcRatio; TerminalGrowth=$TerminalGrowth
        Commercial=$Commercial; Service=$Service; ExternalMarket=$ExternalMarket
        Quality=$Quality; Delivery=$Delivery; Impairment=$Impairment
        RoadmapFailure=$RoadmapFailure; AdvanceDecline=$AdvanceDecline
        DemandStatement=$DemandStatement; Distress=$Distress
    }
}

$specs = @(
    (New-Spec -Id 'O1' -Name 'Architecture leader' -Probability 0.30 `
        -AmericasGrowth @(0.48,0.21,0.20,0.18,0.15,0.12,0.10,0.08,0.06,0.05) `
        -ApacGrowth @(0.28,0.18,0.18,0.16,0.13,0.10,0.08,0.07,0.06,0.05) `
        -EmeaGrowth @(0.23,0.20,0.18,0.16,0.13,0.10,0.08,0.07,0.06,0.05) `
        -Price @(0.02,0.02,0.02,0.015,0.015,0.01,0.01,0.01,0.01,0.01) `
        -OperatingMargin @(0.235,0.245,0.255,0.265,0.270,0.270,0.268,0.265,0.260,0.255) `
        -AdjustedGap @(0.020,0.018,0.017,0.015,0.015,0.015,0.015,0.015,0.015,0.015) `
        -DaRatio @(0.032,0.031,0.030,0.029,0.028,0.028,0.028,0.028,0.028,0.028) `
        -CapexRatio @(0.040,0.040,0.038,0.036,0.035,0.034,0.033,0.032,0.032,0.032) `
        -NwcRatio @(-0.010,0.000,0.005,0.010,0.010,0.010,0.010,0.010,0.010,0.010) `
        -OtherRatio @(0.050,0.050,0.025,0.020,0.025,0.027,0.028,0.029,0.030,0.030) `
        -TaxRate @(0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24) `
        -InterestRate @(0.052,0.055,0.060,0.060,0.060,0.060,0.060,0.060,0.060,0.060) `
        -SbcRatio @(0.0045,0.0045,0.0045,0.0045,0.0045,0.0042,0.0040,0.0040,0.0040,0.0040) `
        -TerminalGrowth 0.035 `
        -Commercial @(0,1,1,1,1,1,1,1,1,1) -Service @(0,1,1,1,1,1,1,1,1,1) `
        -ExternalMarket @(1,1,1,1,1,1,1,1,1,1) -Quality @(0,0,0,0,0,0,0,0,0,0) `
        -Delivery @(0,0,0,0,0,0,0,0,0,0) -Impairment @(0,0,0,0,0,0,0,0,0,0) `
        -RoadmapFailure @(0,0,0,0,0,0,0,0,0,0) -AdvanceDecline @(0,0,0,0,0,0,0,0,0,0) `
        -DemandStatement @(0,0,0,0,0,0,0,0,0,0) -Distress @(0,0,0,0,0,0,0,0,0,0)),
    (New-Spec -Id 'O2' -Name 'Balanced scaling' -Probability 0.42 `
        -AmericasGrowth @(0.40,0.14,0.11,0.09,0.07,0.06,0.05,0.045,0.04,0.04) `
        -ApacGrowth @(0.25,0.12,0.10,0.08,0.06,0.05,0.05,0.045,0.04,0.04) `
        -EmeaGrowth @(0.20,0.12,0.09,0.07,0.06,0.05,0.04,0.04,0.035,0.035) `
        -Price @(0.015,0.015,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01) `
        -OperatingMargin @(0.225,0.230,0.235,0.235,0.230,0.225,0.220,0.215,0.210,0.205) `
        -AdjustedGap @(0.020,0.018,0.017,0.015,0.015,0.015,0.015,0.015,0.015,0.015) `
        -DaRatio @(0.032,0.032,0.031,0.031,0.030,0.030,0.030,0.030,0.030,0.030) `
        -CapexRatio @(0.038,0.036,0.035,0.034,0.033,0.032,0.032,0.032,0.032,0.032) `
        -NwcRatio @(0.000,0.010,0.020,0.030,0.035,0.040,0.040,0.040,0.040,0.040) `
        -OtherRatio @(0.030,0.030,0.020,0.020,0.025,0.030,0.035,0.038,0.040,0.040) `
        -TaxRate @(0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24) `
        -InterestRate @(0.052,0.055,0.060,0.060,0.060,0.060,0.060,0.060,0.060,0.060) `
        -SbcRatio @(0.0045,0.0045,0.0045,0.0045,0.0045,0.0042,0.0040,0.0040,0.0040,0.0040) `
        -TerminalGrowth 0.030 `
        -Commercial @(0,1,1,1,1,1,1,1,1,1) -Service @(0,0,0,0,0,0,0,0,0,0) `
        -ExternalMarket @(1,1,1,1,1,1,1,1,1,1) -Quality @(0,0,0,0,0,0,0,0,0,0) `
        -Delivery @(0,0,0,0,0,0,0,0,0,0) -Impairment @(0,0,0,0,0,0,0,0,0,0) `
        -RoadmapFailure @(0,0,0,0,0,0,0,0,0,0) -AdvanceDecline @(0,0.05,0.10,0.15,0.15,0.15,0.15,0.15,0.15,0.15) `
        -DemandStatement @(0,0,0,0,0,0,0,0,0,0) -Distress @(0,0,0,0,0,0,0,0,0,0)),
    (New-Spec -Id 'O3' -Name 'Execution overload' -Probability 0.14 `
        -AmericasGrowth @(0.24,0.04,0.02,0.03,0.05,0.05,0.045,0.04,0.035,0.035) `
        -ApacGrowth @(0.20,0.06,0.04,0.05,0.06,0.05,0.045,0.04,0.035,0.035) `
        -EmeaGrowth @(0.10,0.05,0.03,0.04,0.05,0.05,0.045,0.04,0.035,0.035) `
        -Price @(0.01,0.01,0.005,0.005,0.01,0.01,0.01,0.01,0.01,0.01) `
        -OperatingMargin @(0.170,0.145,0.130,0.140,0.150,0.160,0.170,0.175,0.180,0.180) `
        -AdjustedGap @(0.025,0.025,0.025,0.022,0.020,0.020,0.018,0.018,0.018,0.018) `
        -DaRatio @(0.033,0.035,0.036,0.035,0.034,0.033,0.032,0.032,0.032,0.032) `
        -CapexRatio @(0.035,0.030,0.028,0.030,0.032,0.033,0.033,0.033,0.033,0.033) `
        -NwcRatio @(0.060,0.080,0.080,0.070,0.060,0.050,0.050,0.050,0.050,0.050) `
        -OtherRatio @(0.030,0.030,0.025,0.025,0.030,0.035,0.038,0.040,0.040,0.040) `
        -TaxRate @(0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25) `
        -InterestRate @(0.052,0.055,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065) `
        -SbcRatio @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005) `
        -TerminalGrowth 0.025 `
        -Commercial @(0,0,0,0,0,0,0,0,0,0) -Service @(0,0,0,0,0,0,0,0,0,0) `
        -ExternalMarket @(1,1,1,1,1,1,1,1,1,1) -Quality @(0,1,1,0,0,0,0,0,0,0) `
        -Delivery @(0,1,1,0,0,0,0,0,0,0) -Impairment @(0,600,0,0,0,0,0,0,0,0) `
        -RoadmapFailure @(0,1,1,1,1,1,1,1,1,1) -AdvanceDecline @(0,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10) `
        -DemandStatement @(0,0,0,0,0,0,0,0,0,0) -Distress @(0,0,0,0,0,0,0,0,0,0)),
    (New-Spec -Id 'O4' -Name 'Buildout reversal' -Probability 0.12 `
        -AmericasGrowth @(0.00,-0.20,-0.10,0.00,0.03,0.04,0.04,0.035,0.03,0.025) `
        -ApacGrowth @(0.05,-0.15,-0.10,0.01,0.04,0.04,0.04,0.035,0.03,0.025) `
        -EmeaGrowth @(-0.05,-0.18,-0.10,0.00,0.03,0.04,0.04,0.035,0.03,0.025) `
        -Price @(0.00,-0.02,-0.01,0.00,0.01,0.01,0.01,0.01,0.01,0.01) `
        -OperatingMargin @(0.080,0.030,0.050,0.080,0.110,0.130,0.150,0.160,0.170,0.180) `
        -AdjustedGap @(0.025,0.030,0.030,0.025,0.022,0.020,0.020,0.018,0.018,0.018) `
        -DaRatio @(0.035,0.045,0.045,0.040,0.038,0.035,0.033,0.032,0.032,0.032) `
        -CapexRatio @(0.025,0.015,0.015,0.020,0.025,0.030,0.032,0.033,0.033,0.033) `
        -NwcRatio @(0.120,0.140,0.120,0.100,0.080,0.070,0.060,0.050,0.050,0.050) `
        -OtherRatio @(0.005,0.005,0.005,0.010,0.015,0.020,0.025,0.028,0.030,0.030) `
        -TaxRate @(0.23,0.23,0.23,0.23,0.23,0.23,0.23,0.23,0.23,0.23) `
        -InterestRate @(0.052,0.080,0.080,0.080,0.075,0.070,0.065,0.065,0.065,0.065) `
        -SbcRatio @(0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006) `
        -TerminalGrowth 0.020 `
        -Commercial @(0,0,0,0,0,0,0,0,0,0) -Service @(0,0,0,0,0,0,0,0,0,0) `
        -ExternalMarket @(0,0,0,1,1,1,1,1,1,1) -Quality @(0,0,0,0,0,0,0,0,0,0) `
        -Delivery @(0,0,0,0,0,0,0,0,0,0) -Impairment @(0,600,0,0,0,0,0,0,0,0) `
        -RoadmapFailure @(0,0,0,0,0,0,0,0,0,0) -AdvanceDecline @(0.10,0.30,0.40,0.35,0.30,0.25,0.20,0.20,0.20,0.20) `
        -DemandStatement @(0,1,1,1,0,0,0,0,0,0) -Distress @(0,0,0,0,0,0,0,0,0,0))
)

function Get-Forecast {
    param([pscustomobject]$Spec, [decimal]$DebtShare, [bool]$HoldYear5Ratios = $false, [decimal]$DiscountRate = $equityHurdle)

    [decimal]$americas = $openingAmericasRevenue
    [decimal]$apac = $openingApacRevenue
    [decimal]$emea = $openingEmeaRevenue
    [decimal]$priorRevenue = $openingRevenue
    [decimal]$nwc = $openingNwc
    [decimal]$debt = $openingDebt
    [decimal]$longLived = $openingLongLivedAssets
    [decimal]$pvCash = 0
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$ratioIndex = $i
        if ($HoldYear5Ratios -and $i -gt 4) { $ratioIndex = 4 }
        $americas = $americas * (1 + $Spec.AmericasGrowth[$i])
        $apac = $apac * (1 + $Spec.ApacGrowth[$i])
        $emea = $emea * (1 + $Spec.EmeaGrowth[$i])
        [decimal]$revenue = $americas + $apac + $emea
        [decimal]$revenueGrowth = $revenue / $priorRevenue - 1
        [decimal]$volumeGrowth = (1 + $revenueGrowth) / (1 + $Spec.Price[$i]) - 1
        [decimal]$operatingMargin = $Spec.OperatingMargin[$ratioIndex]
        [decimal]$operatingProfit = $revenue * $operatingMargin
        [decimal]$openingPeriodDebt = $debt
        [decimal]$interest = $openingPeriodDebt * $Spec.InterestRate[$i]
        [decimal]$pretax = $operatingProfit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $Spec.TaxRate[$ratioIndex] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $Spec.DaRatio[$ratioIndex]
        [decimal]$capex = $revenue * $Spec.CapexRatio[$ratioIndex]
        [decimal]$endingNwc = $revenue * $Spec.NwcRatio[$ratioIndex]
        [decimal]$wcInvestment = $endingNwc - $nwc
        [decimal]$otherReinvestment = $revenue * $Spec.OtherRatio[$ratioIndex]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $DebtShare * $netInvestment
        $debt = $openingPeriodDebt + $netBorrowing
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$ownerCashMargin = $ownerCash / $revenue
        $longLived = $longLived + $capex + $otherReinvestment - $da
        [decimal]$investedCapital = $operatingCash + $endingNwc + $longLived
        [decimal]$ownerCapital = $investedCapital - $debt
        [decimal]$discountFactor = Get-DecimalPower -Base (1 + $DiscountRate) -Exponent ($i + 1)
        [decimal]$pvOwnerCash = $ownerCash / $discountFactor
        $pvCash = $pvCash + $pvOwnerCash
        [decimal]$sbc = $revenue * $Spec.SbcRatio[$ratioIndex]
        $rows.Add([pscustomobject]@{
            Period=($i+1); EndDate=$periodEnds[$i]; Americas=$americas; Apac=$apac; Emea=$emea
            Revenue=$revenue; Growth=$revenueGrowth; Price=$Spec.Price[$i]; Volume=$volumeGrowth
            OperatingMargin=$operatingMargin; AdjustedMargin=($operatingMargin+$Spec.AdjustedGap[$ratioIndex])
            OperatingProfit=$operatingProfit; OpeningDebt=$openingPeriodDebt; InterestRate=$Spec.InterestRate[$i]
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; SBC=$sbc
            DA=$da; Capex=$capex; EndingNwc=$endingNwc; WcInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin; OperatingCash=$operatingCash
            LongLived=$longLived; InvestedCapital=$investedCapital; EndingDebt=$debt; OwnerCapital=$ownerCapital
            DiscountFactor=$discountFactor; PvOwnerCash=$pvOwnerCash
        })
        $priorRevenue = $revenue
        $nwc = $endingNwc
    }

    $last = $rows[9]
    [int]$terminalRatioIndex = 9
    if ($HoldYear5Ratios) { $terminalRatioIndex = 4 }
    [decimal]$terminalRevenue = $last.Revenue * (1 + $Spec.TerminalGrowth)
    [decimal]$terminalOperatingProfit = $terminalRevenue * $Spec.OperatingMargin[$terminalRatioIndex]
    [decimal]$terminalInterest = $last.EndingDebt * $Spec.InterestRate[9]
    [decimal]$terminalPretax = $terminalOperatingProfit - $terminalInterest
    [decimal]$terminalTax = 0
    if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $Spec.TaxRate[$terminalRatioIndex] }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalDa = $terminalRevenue * $Spec.DaRatio[$terminalRatioIndex]
    [decimal]$terminalCapex = $terminalRevenue * $Spec.CapexRatio[$terminalRatioIndex]
    [decimal]$terminalNwc = $terminalRevenue * $Spec.NwcRatio[$terminalRatioIndex]
    [decimal]$terminalWcInvestment = $terminalNwc - $last.EndingNwc
    [decimal]$terminalOther = $terminalRevenue * $Spec.OtherRatio[$terminalRatioIndex]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOther
    [decimal]$terminalNetBorrowing = $DebtShare * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate - $Spec.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$equityValue = $pvCash + $pvTerminal + $excessAssets
    [decimal]$perShare = $equityValue / $shares

    [decimal]$terminalLongLived = $last.LongLived + $terminalCapex + $terminalOther - $terminalDa
    [decimal]$terminalInvestedCapital = $operatingCash + $terminalNwc + $terminalLongLived
    [decimal]$reinvestmentRate = 0
    if ($terminalNetIncome -ne 0) { $reinvestmentRate = $terminalNetInvestment / $terminalNetIncome }
    [decimal]$returnOnNewCapital = 0
    if ($reinvestmentRate -ne 0) { $returnOnNewCapital = $Spec.TerminalGrowth / $reinvestmentRate }
    [decimal]$balanceSheetReturn = 0
    if (($terminalInvestedCapital - $last.InvestedCapital) -ne 0) {
        $balanceSheetReturn = ($terminalNetIncome - $last.NetIncome) / ($terminalInvestedCapital - $last.InvestedCapital)
    }

    return [pscustomobject]@{
        Spec=$Spec; Rows=$rows; DebtShare=$DebtShare; DiscountRate=$DiscountRate
        PvCash=$pvCash; TerminalRevenue=$terminalRevenue; TerminalOperatingMargin=$Spec.OperatingMargin[$terminalRatioIndex]
        TerminalNetIncome=$terminalNetIncome; TerminalDA=$terminalDa; TerminalCapex=$terminalCapex
        TerminalNwc=$terminalNwc; TerminalWcInvestment=$terminalWcInvestment; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        EquityValue=$equityValue; PerShare=$perShare; TerminalInvestedCapital=$terminalInvestedCapital
        ReinvestmentRate=$reinvestmentRate; ReturnOnNewCapital=$returnOnNewCapital
        BalanceSheetReturn=$balanceSheetReturn
    }
}

function Get-PartitionRows {
    param([pscustomobject]$Spec, [pscustomobject]$Forecast)
    $output = [System.Collections.Generic.List[object]]::new()
    [int]$marginHitsP3P5 = 0
    [int]$cashHitsP3P5 = 0
    [int]$shareHitsP2P5 = 0
    [int]$persistenceHits = 0
    [int]$leaderCandidateByP5 = 0
    [int]$executionEver = 0
    [int]$reversalEver = 0
    [int]$distressEver = 0
    [decimal[]]$servedMarketGrowth = @(0.18,0.17,0.16,0.15,0.13,0.11,0.09,0.07,0.05,0.04)

    for ($i=0; $i -lt 10; $i++) {
        $row = $Forecast.Rows[$i]
        if ($i -ge 2 -and $i -le 4 -and $row.AdjustedMargin -ge 0.27) { $marginHitsP3P5++ }
        if ($i -ge 2 -and $i -le 4 -and $row.OwnerCashMargin -ge 0.13) { $cashHitsP3P5++ }
        [int]$shareGainPass = 0
        if ($i -ge 1 -and $i -le 4 -and ($row.Growth - $servedMarketGrowth[$i]) -ge 0.02) {
            $shareGainPass = 1; $shareHitsP2P5++
        }
        if ($i -ge 5 -and $row.OwnerCashMargin -ge 0.11) { $persistenceHits++ }
        if ($i -eq 4 -and $Spec.Commercial[$i] -eq 1 -and $Spec.Service[$i] -eq 1 -and
            $shareHitsP2P5 -ge 2 -and $marginHitsP3P5 -ge 2 -and $cashHitsP3P5 -ge 2) {
            $leaderCandidateByP5 = 1
        }

        [int]$distressPass = $Spec.Distress[$i]
        if ($distressPass -eq 1) { $distressEver = 1 }
        [int]$demandPass = 0
        [int]$cashCapacityCorroborator = 0
        if ($Spec.AdvanceDecline[$i] -gt 0.25 -or $Spec.Impairment[$i] -gt 0 -or $Spec.DemandStatement[$i] -eq 1) {
            $cashCapacityCorroborator = 1
        }
        if ($i -ge 1 -and $row.Growth -le -0.10 -and $Forecast.Rows[$i-1].Growth -le -0.10 -and $cashCapacityCorroborator -eq 1) {
            $demandPass = 1
        }
        if ($row.Growth -le -0.25 -and $cashCapacityCorroborator -eq 1) { $demandPass = 1 }
        if ($demandPass -eq 1) { $reversalEver = 1 }

        [int]$marginFailure = 0
        [int]$cashFailure = 0
        if ($i -ge 1 -and $row.OperatingMargin -lt 0.15 -and $Forecast.Rows[$i-1].OperatingMargin -lt 0.15 -and
            $row.Growth -ge 0 -and $Forecast.Rows[$i-1].Growth -ge 0) { $marginFailure = 1 }
        if ($i -ge 1 -and $row.OwnerCashMargin -lt 0.05 -and $Forecast.Rows[$i-1].OwnerCashMargin -lt 0.05) { $cashFailure = 1 }
        [int]$executionIndicatorCount = $Spec.Quality[$i] + $Spec.Delivery[$i] + $Spec.RoadmapFailure[$i] + $marginFailure + $cashFailure
        if ($Spec.Impairment[$i] -ge 500) { $executionIndicatorCount++ }
        [int]$executionPass = 0
        if ($Spec.ExternalMarket[$i] -eq 1 -and $executionIndicatorCount -ge 2 -and $distressEver -eq 0 -and $reversalEver -eq 0) {
            $executionPass = 1; $executionEver = 1
        }

        [int]$leaderFinalPass = 0
        if ($i -eq 9 -and $leaderCandidateByP5 -eq 1 -and $persistenceHits -ge 3 -and
            $distressEver -eq 0 -and $reversalEver -eq 0 -and $executionEver -eq 0) { $leaderFinalPass = 1 }
        [int]$residualPass = 0
        if ($i -eq 9 -and $distressEver -eq 0 -and $reversalEver -eq 0 -and $executionEver -eq 0 -and $leaderFinalPass -eq 0) {
            $residualPass = 1
        }
        $output.Add([pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]; Growth=$row.Growth; ServedMarketGrowth=$servedMarketGrowth[$i]
            ShareGainPass=$shareGainPass; AdjustedMargin=$row.AdjustedMargin; OwnerCashMargin=$row.OwnerCashMargin
            Commercial=$Spec.Commercial[$i]; Service=$Spec.Service[$i]; PersistenceHits=$persistenceHits
            AdvanceDecline=$Spec.AdvanceDecline[$i]; CashCapacityCorroborator=$cashCapacityCorroborator
            DemandPass=$demandPass; ExternalMarket=$Spec.ExternalMarket[$i]
            Quality=$Spec.Quality[$i]; Delivery=$Spec.Delivery[$i]; Impairment=$Spec.Impairment[$i]
            RoadmapFailure=$Spec.RoadmapFailure[$i]; MarginFailure=$marginFailure; CashFailure=$cashFailure
            ExecutionIndicators=$executionIndicatorCount; ExecutionPass=$executionPass
            DistressPass=$distressPass; LeaderCandidateByP5=$leaderCandidateByP5
            LeaderFinalPass=$leaderFinalPass; ResidualPass=$residualPass
        })
    }
    return $output
}

function Get-DistressForecast {
    # Representative O5 path: severe refund/working-capital shock in P1 and restructuring in P2.
    [decimal]$revenue = 12000.0
    [decimal]$operatingMargin = -0.02
    [decimal]$operatingProfit = $revenue * $operatingMargin
    [decimal]$interestRate = 0.08
    [decimal]$interest = $openingDebt * $interestRate
    [decimal]$pretax = $operatingProfit - $interest
    [decimal]$tax = 0
    [decimal]$netIncome = $pretax
    [decimal]$da = $revenue * 0.04
    [decimal]$capex = $revenue * 0.02
    [decimal]$endingNwc = $revenue * 0.15
    [decimal]$wcInvestment = $endingNwc - $openingNwc
    [decimal]$other = $revenue * 0.015
    [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
    [decimal]$netBorrowing = 0
    [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
    [decimal]$pvP1 = $ownerCash / (1 + $equityHurdle)
    [decimal]$commonRecoveryAtP2 = 0
    [decimal]$pvRecovery = $commonRecoveryAtP2 / (Get-DecimalPower -Base (1 + $equityHurdle) -Exponent 2)
    [decimal]$unflooredEquity = $excessAssets + $pvP1 + $pvRecovery
    [decimal]$reportedEquity = $unflooredEquity
    if ($reportedEquity -lt 0) { $reportedEquity = 0 }
    return [pscustomobject]@{
        Revenue=$revenue; Growth=($revenue/$openingRevenue-1); OperatingMargin=$operatingMargin
        OperatingProfit=$operatingProfit; InterestRate=$interestRate; Interest=$interest; Pretax=$pretax
        Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; EndingNwc=$endingNwc
        WcInvestment=$wcInvestment; OtherReinvestment=$other; NetInvestment=$netInvestment
        NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=($ownerCash/$revenue)
        PvP1=$pvP1; CommonRecovery=$commonRecoveryAtP2; PvRecovery=$pvRecovery
        UnflooredEquity=$unflooredEquity; EquityValue=$reportedEquity; PerShare=($reportedEquity/$shares)
    }
}

$results = @{}
foreach ($spec in $specs) {
    $base = Get-Forecast -Spec $spec -DebtShare $commonDebtShare
    $noBorrowing = Get-Forecast -Spec $spec -DebtShare 0
    $preFade = Get-Forecast -Spec $spec -DebtShare $commonDebtShare -HoldYear5Ratios $true
    $lowRate = Get-Forecast -Spec $spec -DebtShare $commonDebtShare -DiscountRate ($equityHurdle - 0.01)
    $highRate = Get-Forecast -Spec $spec -DebtShare $commonDebtShare -DiscountRate ($equityHurdle + 0.01)
    $partitions = Get-PartitionRows -Spec $spec -Forecast $base
    $results[$spec.Id] = [pscustomobject]@{ Base=$base; NoBorrowing=$noBorrowing; PreFade=$preFade; LowRate=$lowRate; HighRate=$highRate; Partitions=$partitions }
}
$distress = Get-DistressForecast

# Period-1 comparison inputs from Q3 2026 and the Q4/FY2026 guidance release.
[decimal]$q4RevenueMidpoint = 4413.0
[decimal]$q4RevenueAnnualized = $q4RevenueMidpoint * 4
[decimal]$q3RevenueAnnualized = 4312.8 * 4
[decimal]$q4AdjustedMarginMidpoint = 0.258
[decimal]$q3AdjustedMargin = 0.252
[decimal]$q3GaapMargin = 983.8 / 4312.8
[decimal]$fyCapexGuideDerived = 14650.0 * 0.04
[decimal]$q3CapexAnnualized = (139.1 + 2.7) * 4
[decimal]$q3DaAnnualized = (39.8 + 68.1) * 4
[decimal]$q3TaxRate = 230.3 / 994.8
[decimal]$remainingQ4Days = 51
[decimal]$nextCalendarYearDaysInP1 = 314
[decimal]$remainingQ4GuidanceRevenue = $q4RevenueMidpoint * $remainingQ4Days / 92

Write-Output 'DECIMAL ARITHMETIC CHECK'
Write-Output ('Known check: (1.20 + 2.30) / 0.50 = {0:N2}' -f (([decimal]1.20 + [decimal]2.30) / [decimal]0.50))
Write-Output ('r = {0:N4} + {1:N4} = {2:N4}' -f $treasury10Y,$impliedErp,$equityHurdle)
Write-Output ('Opening invested capital = {0:N1}; L = {1:N1} / {0:N1} = {2:P6}' -f $openingInvestedCapital,$openingDebt,$commonDebtShare)
Write-Output ''
Write-Output 'PERIOD-1 COMPONENT AND COMPARISON TABLE'
Write-Output ('Common evidence: Q4 revenue midpoint {0:N1}, annualized {1:N1}; Q3 revenue annualized {2:N1}; Q4 adjusted margin midpoint {3:P1}; Q3 GAAP/adjusted margin {4:P2}/{5:P1}; derived FY capex guide {6:N1}; Q3 capex/D&A annualized {7:N1}/{8:N1}; Q3 tax rate {9:P2}' -f $q4RevenueMidpoint,$q4RevenueAnnualized,$q3RevenueAnnualized,$q4AdjustedMarginMidpoint,$q3GaapMargin,$q3AdjustedMargin,$fyCapexGuideDerived,$q3CapexAnnualized,$q3DaAnnualized,$q3TaxRate)
Write-Output 'ID Revenue  Q4-remain  Jan1-Nov10 Implied CY27  Adj margin Capex   D&A Tax rate'
foreach ($spec in $specs) {
    $p1 = $results[$spec.Id].Base.Rows[0]
    [decimal]$janToNovRevenue = $p1.Revenue - $remainingQ4GuidanceRevenue
    [decimal]$impliedCalendar2027Revenue = $janToNovRevenue * 365 / $nextCalendarYearDaysInP1
    Write-Output ('{0,-2} {1,9:N1} {2,10:N1} {3,11:N1} {4,12:N1} {5,10:P1} {6,7:N1} {7,6:N1} {8,8:P1}' -f $spec.Id,$p1.Revenue,$remainingQ4GuidanceRevenue,$janToNovRevenue,$impliedCalendar2027Revenue,$p1.AdjustedMargin,$p1.Capex,$p1.DA,($p1.Tax/$p1.Pretax))
}
[decimal]$distressJanToNovRevenue = $distress.Revenue - $remainingQ4GuidanceRevenue
[decimal]$distressImpliedCalendar2027Revenue = $distressJanToNovRevenue * 365 / $nextCalendarYearDaysInP1
Write-Output ('O5 {0,9:N1} {1,10:N1} {2,11:N1} {3,12:N1} {4,10} {5,7:N1} {6,6:N1} {7,8:P1}' -f $distress.Revenue,$remainingQ4GuidanceRevenue,$distressJanToNovRevenue,$distressImpliedCalendar2027Revenue,'0.5% adj',$distress.Capex,$distress.DA,0)

foreach ($spec in $specs) {
    $result = $results[$spec.Id]
    $forecast = $result.Base
    Write-Output ''
    Write-Output (('{0} {1} - INCOME AND OWNER-CASH SCHEDULE' -f $spec.Id,$spec.Name).ToUpper())
    Write-Output 'P End date       Americas   APAC   EMEA Revenue Growth Price Volume Op margin Op profit Interest Pretax Tax Net income SBC D&A Capex WC invest Other reinv Net borrow Owner cash OCF margin'
    foreach ($x in $forecast.Rows) {
        Write-Output ('{0,2} {1} {2,9:N1} {3,7:N1} {4,7:N1} {5,9:N1} {6,6:P1} {7,5:P1} {8,6:P1} {9,8:P1} {10,9:N1} {11,8:N1} {12,8:N1} {13,7:N1} {14,9:N1} {15,6:N1} {16,6:N1} {17,6:N1} {18,9:N1} {19,11:N1} {20,10:N1} {21,10:N1} {22,9:P1}' -f $x.Period,$x.EndDate,$x.Americas,$x.Apac,$x.Emea,$x.Revenue,$x.Growth,$x.Price,$x.Volume,$x.OperatingMargin,$x.OperatingProfit,$x.Interest,$x.Pretax,$x.Tax,$x.NetIncome,$x.SBC,$x.DA,$x.Capex,$x.WcInvestment,$x.OtherReinvestment,$x.NetBorrowing,$x.OwnerCash,$x.OwnerCashMargin)
    }
    Write-Output ''
    Write-Output 'OPERATING BALANCE SHEET AND DISCOUNT SCHEDULE'
    Write-Output 'P End date       Op cash   NWC  Long-lived Invested cap Opening debt Ending debt Owner capital Discount factor PV owner cash'
    foreach ($x in $forecast.Rows) {
        Write-Output ('{0,2} {1} {2,8:N1} {3,7:N1} {4,11:N1} {5,12:N1} {6,12:N1} {7,11:N1} {8,13:N1} {9,15:N6} {10,13:N1}' -f $x.Period,$x.EndDate,$x.OperatingCash,$x.EndingNwc,$x.LongLived,$x.InvestedCapital,$x.OpeningDebt,$x.EndingDebt,$x.OwnerCapital,$x.DiscountFactor,$x.PvOwnerCash)
    }
    Write-Output ''
    Write-Output 'PARTITION TEST FORECAST'
    Write-Output 'P Growth Market Share Adj mgn OCF mgn Comm Serv Persist Advance Corrob Demand External Qual Deliv Impair Roadmap MgnFail CashFail Exec# Exec Distress O1-P5 O1-final Resid'
    foreach ($x in $result.Partitions) {
        Write-Output ('{0,2} {1,6:P1} {2,6:P1} {3,5} {4,7:P1} {5,7:P1} {6,4} {7,4} {8,7} {9,7:P0} {10,6} {11,6} {12,8} {13,4} {14,5} {15,6:N0} {16,7} {17,7} {18,8} {19,5} {20,4} {21,8} {22,6} {23,8} {24,5}' -f $x.Period,$x.Growth,$x.ServedMarketGrowth,$x.ShareGainPass,$x.AdjustedMargin,$x.OwnerCashMargin,$x.Commercial,$x.Service,$x.PersistenceHits,$x.AdvanceDecline,$x.CashCapacityCorroborator,$x.DemandPass,$x.ExternalMarket,$x.Quality,$x.Delivery,$x.Impairment,$x.RoadmapFailure,$x.MarginFailure,$x.CashFailure,$x.ExecutionIndicators,$x.ExecutionPass,$x.DistressPass,$x.LeaderCandidateByP5,$x.LeaderFinalPass,$x.ResidualPass)
    }
    Write-Output ''
    Write-Output 'TERMINAL AND VALUE'
    Write-Output ('Terminal revenue {0:N1}; op margin {1:P2}; NI {2:N1}; D&A {3:N1}; capex {4:N1}; WC investment {5:N1}; other reinvestment {6:N1}' -f $forecast.TerminalRevenue,$forecast.TerminalOperatingMargin,$forecast.TerminalNetIncome,$forecast.TerminalDA,$forecast.TerminalCapex,$forecast.TerminalWcInvestment,$forecast.TerminalOther)
    Write-Output ('Terminal net investment {0:N1}; net borrowing {1:N1}; owner cash {2:N1}; reinvestment rate {3:P2}; g/reinvestment {4:P2}; balance-sheet incremental return {5:P2}' -f $forecast.TerminalNetInvestment,$forecast.TerminalNetBorrowing,$forecast.TerminalOwnerCash,$forecast.ReinvestmentRate,$forecast.ReturnOnNewCapital,$forecast.BalanceSheetReturn)
    Write-Output ('PV explicit cash {0:N1}; PV terminal {1:N1}; excess assets {2:N1}; equity value {3:N1}; per share {4:N2}' -f $forecast.PvCash,$forecast.PvTerminal,$excessAssets,$forecast.EquityValue,$forecast.PerShare)
    Write-Output ('Per share no net borrowing {0:N2}; pre-fade-ratios sensitivity {1:N2}; r-100bp {2:N2}; r+100bp {3:N2}' -f $result.NoBorrowing.PerShare,$result.PreFade.PerShare,$result.LowRate.PerShare,$result.HighRate.PerShare)
}

Write-Output ''
Write-Output 'O5 FINANCIAL DISTRESS - EVENT VALUE'
Write-Output ('P1 revenue {0:N1}; growth {1:P1}; op margin {2:P1}; NI {3:N1}; D&A {4:N1}; capex {5:N1}; WC investment {6:N1}; other {7:N1}; net borrowing {8:N1}; owner cash {9:N1}; OCF margin {10:P1}' -f $distress.Revenue,$distress.Growth,$distress.OperatingMargin,$distress.NetIncome,$distress.DA,$distress.Capex,$distress.WcInvestment,$distress.OtherReinvestment,$distress.NetBorrowing,$distress.OwnerCash,$distress.OwnerCashMargin)
Write-Output ('PV P1 {0:N1}; P2 common recovery {1:N1}; excess assets {2:N1}; unfloored equity {3:N1}; reported equity {4:N1}; per share {5:N2}' -f $distress.PvP1,$distress.CommonRecovery,$excessAssets,$distress.UnflooredEquity,$distress.EquityValue,$distress.PerShare)
Write-Output 'O5 partition: P1 distress pass 0; P2 restructuring/ordinary-financing-unavailable pass 1; P3-P10 absorbed into the P2 common recovery and not valued as a going concern.'

[decimal]$weightedValue = 0
Write-Output ''
Write-Output 'OUTCOME VALUES'
Write-Output 'ID Name                    Probability Per share Weighted contribution'
foreach ($spec in $specs) {
    [decimal]$value = $results[$spec.Id].Base.PerShare
    [decimal]$contribution = $spec.Probability * $value
    $weightedValue += $contribution
    Write-Output ('{0,-2} {1,-23} {2,10:P2} {3,9:N2} {4,21:N2}' -f $spec.Id,$spec.Name,$spec.Probability,$value,$contribution)
}
[decimal]$distressContribution = [decimal]0.02 * $distress.PerShare
$weightedValue += $distressContribution
Write-Output ('O5 {0,-23} {1,10:P2} {2,9:N2} {3,21:N2}' -f 'Financial distress',[decimal]0.02,$distress.PerShare,$distressContribution)
Write-Output ('Probability-weighted scenario value: {0:N2}' -f $weightedValue)
