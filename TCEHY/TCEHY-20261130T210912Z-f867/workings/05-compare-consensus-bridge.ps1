$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Only comparison inputs are set here. Currency amounts are RMB millions,
# except the stated USD/ADR outputs. MarketScreener, November 30 snapshot.
$CalendarSales = @(817949d, 889311d, 971975d)
$CalendarCommon = @(226109d, 222176d, 242347d)
$CalendarEps = @(24.6d, 24.2d, 27.0d)
$FourthQuarterSales = @(209081d, 232698d, $null)
$FourthQuarterCommon = @(48783d, $null, $null)
$FourthQuarterEps = @(5.19d, $null, $null)
$UobAdjustedConsensus = @(262862.3d, 273392.7d, 299014d)
$UobPartsRmbBillions = @(1511d, 564d, 1022d, 372d, 466d)
$UobReportedSubtotalRmbBillions = 3097d
$UobPortfolioHaircut = 0.15d
$UobCloudMultiple = 5d
$DbsCoreMultiple = 16d
$SibitRate = 0.10d
$SibitGrowth = 0.025d
$SibitYears = 5
$SibitShares = 9.092644829d
$SibitEquityValue = 2064288d
$MorningstarMarchEquityValue = 5890611d
$MorningstarMarchWacc = 0.083d
$MorningstarMarchPerpetuityYear = 20
$MorningstarMarchShares = 9.275d
$MorganSummaryDiscount = 0.10d
$MorganSummaryGrowth = 0.03d
$MorganSummaryHaircut = 0.30d
$MorganSummaryShares = 9.279d
$AuditScript = Join-Path $PSScriptRoot '04-refute-independent.ps1'

$CheckFactor = 1d
for ($i = 1; $i -le 2; $i++) { $CheckFactor *= 1.10d }
if (121d / $CheckFactor -ne 100d) { throw 'Known discounting calculation failed.' }

# Use the refute stage's corrected inputs and independently reconstructed rows.
. $AuditScript > $null
$Refuted = @{}
$WeightedBase = 0d
foreach ($Id in @('A', 'B', 'C', 'D')) {
    $Refuted[$Id] = Calculate-Case $AuditCases[$Id] $Rate $ExcessAfter
    $WeightedBase += $Odds[$Id] * $Refuted[$Id].Value
}
if ((Absolute ($WeightedBase - $AfterWeighted)) -gt 0.0000000001d) {
    throw 'Bridge starting value fails to match the refuted value.'
}

function Get-NovemberPeriod {
    param([decimal[]]$Annual, [object[]]$Quarter, [int]$Period)
    $Earlier = $Period - 1
    $Following = $Period
    $DecEarlier = $Annual[$Earlier] / 12d
    $DecFollowing = $Annual[$Following] / 12d
    if ($null -ne $Quarter[$Earlier]) { $DecEarlier = [decimal]$Quarter[$Earlier] / 3d }
    if ($null -ne $Quarter[$Following]) { $DecFollowing = [decimal]$Quarter[$Following] / 3d }
    return $DecEarlier + $Annual[$Following] - $DecFollowing
}
if ((Get-NovemberPeriod @(120d, 240d) @($null, $null) 1) -ne 230d) {
    throw 'Known calendar rebase calculation failed.'
}

$ModelCommon = @{}
for ($Period = 1; $Period -le 2; $Period++) {
    $ConsensusSales = Get-NovemberPeriod $CalendarSales $FourthQuarterSales $Period
    $ConsensusCommon = Get-NovemberPeriod $CalendarCommon $FourthQuarterCommon $Period
    $EpsAtProviderDenominators = (Get-NovemberPeriod $CalendarEps $FourthQuarterEps $Period) / ($UsdBillionInCny / 1000d)
    $FlatSales = Get-NovemberPeriod $CalendarSales @($null, $null, $null) $Period
    $FlatCommon = Get-NovemberPeriod $CalendarCommon @($null, $null, $null) $Period
    $WeightedSales = 0d
    $WeightedCommon = 0d
    foreach ($Id in @('A', 'B', 'C', 'D')) {
        $Result = $Refuted[$Id]
        $Row = $Result.Rows[$Period - 1]
        $StartDebt = $OpeningDebt
        if ($Period -gt 1) { $StartDebt = $Result.Rows[$Period - 2].Debt }
        $CommonIncome = ($Row.EBIT - $StartDebt * [decimal]$AuditCases[$Id].Interest) * (1d - $Row.Tax) * $Parent
        $ModelCommon["$Id-$Period"] = $CommonIncome
        $WeightedSales += $Odds[$Id] * $Row.Sales
        $WeightedCommon += $Odds[$Id] * $CommonIncome
        'P{0} {1} | Sales {2:F9} | net income {3:F9} | EPS {4:F9}' -f
            $Period, $Id, (Usd-Bn $Row.Sales), (Usd-Bn $CommonIncome), ((Usd-Bn $CommonIncome) / $DilutedAdrBillions)
    }
    'P{0} weighted | Sales {1:F9} | net income {2:F9} | EPS {3:F9}' -f
        $Period, (Usd-Bn $WeightedSales), (Usd-Bn $WeightedCommon), ((Usd-Bn $WeightedCommon) / $DilutedAdrBillions)
    'P{0} consensus | Sales {1:F9} | net income {2:F9} | EPS {3:F9} | published EPS at provider denominators, rebased {4:F9}' -f
        $Period, (Usd-Bn $ConsensusSales), (Usd-Bn $ConsensusCommon), ((Usd-Bn $ConsensusCommon) / $DilutedAdrBillions), $EpsAtProviderDenominators
    'P{0} flat monthly sensitivity | Sales {1:F9} | Net income {2:F9}' -f
        $Period, (Usd-Bn $FlatSales), (Usd-Bn $FlatCommon)
    $AdjustedConsensus = Usd-Bn (Get-NovemberPeriod $UobAdjustedConsensus @($null, $null, $null) $Period)
    'P{0} UOB Bloomberg adjusted net income {1:F9}; fixed-share adjusted EPS {2:F9}' -f
        $Period, $AdjustedConsensus, ($AdjustedConsensus / $DilutedAdrBillions)
    $BaseSales = $Refuted.A.Rows[$Period - 1].Sales
    $BaseIncome = $ModelCommon["A-$Period"]
    $IncomeGap = $ConsensusCommon - $BaseIncome
    $SalesScale = ($ConsensusSales - $BaseSales) * ($BaseIncome / $BaseSales)
    'P{0} gaps | total {1:F9} | scale {2:F9} | basis plus margin {3:F9} | share-count effect on income 0' -f
        $Period, (Usd-Bn $IncomeGap), (Usd-Bn $SalesScale), (Usd-Bn ($IncomeGap - $SalesScale))
}

function Get-BridgeWeightedValue {
    param(
        [decimal]$Discount,
        [int]$Years = 10,
        [decimal]$GrowthOverride = -1d,
        [decimal]$AssetAdjustment = 0d,
        [decimal]$Shares = $DilutedAdrBillions,
        [switch]$Firm,
        [int]$FadeToCostBy = 0,
        [decimal]$FadeHurdle = $Discount,
        [switch]$CapitaliseLastEquityCashFlow,
        [switch]$RemoveExcess
    )
    $Total = 0d
    foreach ($Id in @('A', 'B', 'C', 'D')) {
        $Case = $Refuted[$Id]
        $G = $Case.G
        if ($GrowthOverride -ge 0d) { $G = $GrowthOverride }
        if ($Discount -le $G) { throw 'Terminal growth is not below the discount rate.' }
        $DiscountFactor = 1d
        $PV = 0d
        $PreviousCapital = $OpeningOperatingCapital
        for ($Year = 1; $Year -le $Years; $Year++) {
            $Row = $Case.Rows[$Year - 1]
            $Cash = $Row.Cash
            if ($Firm) { $Cash = ($Row.Nopat - ($Row.Capital - $PreviousCapital)) * $Parent }
            $DiscountFactor /= (1d + $Discount)
            $PV += $Cash * $DiscountFactor
            $PreviousCapital = $Row.Capital
        }
        $Return = $Case.R
        if ($CapitaliseLastEquityCashFlow) {
            if ($Firm) { throw 'Last equity cash flow cannot be used for a firm-value bridge.' }
            $TerminalCash = $Row.Cash * (1d + $G)
        } elseif ($FadeToCostBy -gt $Years) {
            if (-not $Firm) { throw 'This bridge fade is specified for firm cash flow.' }
            $FadePeriods = $FadeToCostBy - $Years
            $Nopat = $Row.Nopat
            for ($Year = 1; $Year -le $FadePeriods; $Year++) {
                $Nopat *= (1d + $G)
                $FadingReturn = $Return + ($FadeHurdle - $Return) * $Year / $FadePeriods
                $Cash = $Nopat * (1d - $G / $FadingReturn) * $Parent
                $DiscountFactor /= (1d + $Discount)
                $PV += $Cash * $DiscountFactor
            }
            $TerminalCash = $Nopat * (1d + $G) * (1d - $G / $FadeHurdle) * $Parent
        } else {
            $NextNopat = $Row.Nopat * (1d + $G)
            $Investment = $NextNopat * $G / $Return
            $TerminalCash = ($NextNopat - $Investment) * $Parent
            if (-not $Firm) {
                $InterestAfterTax = $Row.Debt * [decimal]$AuditCases[$Id].Interest * (1d - $Row.Tax)
                $TerminalCash += ($Leverage * $Investment - $InterestAfterTax) * $Parent
            }
        }
        $Assets = $ExcessAfter + $AssetAdjustment
        if ($RemoveExcess) { $Assets = 0d }
        if ($Firm) { $Assets -= $OpeningDebt * $Parent }
        $RawValue = (Usd-Bn ($PV + $TerminalCash * $DiscountFactor / ($Discount - $G) + $Assets)) / $Shares
        $Total += $Odds[$Id] * [math]::Max(0d, $RawValue)
    }
    return $Total
}

function Show-Step {
    param([string]$Name, [decimal]$From, [decimal]$To)
    '{0} | from {1:F9} | to {2:F9} | change {3:F9}' -f $Name, $From, $To, ($To - $From)
}
$StartingValue = Get-BridgeWeightedValue $Rate
if ((Absolute ($StartingValue - $WeightedBase)) -gt 0.0000000001d) {
    throw 'Reconstructed bridge fails to match the refuted starting value.'
}
$FirmCash = Get-BridgeWeightedValue $Rate -Firm
Show-Step 'Firm cash flow and subtract allocated opening debt' $StartingValue $FirmCash
$MethodFade = Get-BridgeWeightedValue $Rate -Firm -FadeToCostBy $MorningstarMarchPerpetuityYear
Show-Step 'Morningstar diagnostic fade to financing cost at year 20 (March 2025 length)' $FirmCash $MethodFade
$LegacyWacc = Get-BridgeWeightedValue $MorningstarMarchWacc -Firm -FadeToCostBy $MorningstarMarchPerpetuityYear -FadeHurdle $Rate
Show-Step 'Morningstar March 2025 rate, not attributed to current report' $MethodFade $LegacyWacc
$LegacyHurdle = Get-BridgeWeightedValue $MorningstarMarchWacc -Firm -FadeToCostBy $MorningstarMarchPerpetuityYear
Show-Step 'Morningstar March 2025 perpetuity reinvestment hurdle' $LegacyWacc $LegacyHurdle
$LegacyDiluted = Get-BridgeWeightedValue $MorningstarMarchWacc -Firm -FadeToCostBy $MorningstarMarchPerpetuityYear -Shares $MorningstarMarchShares
Show-Step 'Morningstar March 2025 projected diluted shares' $LegacyHurdle $LegacyDiluted
'Morningstar March 2025 published RMB equity divided by its shares and translated at run FX {0:F9}' -f
    ((Usd-Bn $MorningstarMarchEquityValue) / $MorningstarMarchShares)

$SibitDiscounted = Get-BridgeWeightedValue $SibitRate
Show-Step 'Sibit 10 percent equity discount rate' $StartingValue $SibitDiscounted
$SibitFiveYear = Get-BridgeWeightedValue $SibitRate -Years $SibitYears
Show-Step 'Sibit five-year horizon, own year-five economics' $SibitDiscounted $SibitFiveYear
$SibitTerminal = Get-BridgeWeightedValue $SibitRate -Years $SibitYears -GrowthOverride $SibitGrowth
Show-Step 'Sibit 2.5 percent terminal growth' $SibitFiveYear $SibitTerminal
$SibitCashContinuation = Get-BridgeWeightedValue $SibitRate -Years $SibitYears -GrowthOverride $SibitGrowth -CapitaliseLastEquityCashFlow
Show-Step 'Sibit grow last explicit equity cash flow for terminal cash flow' $SibitTerminal $SibitCashContinuation
$SibitAsset = Get-BridgeWeightedValue $SibitRate -Years $SibitYears -GrowthOverride $SibitGrowth -CapitaliseLastEquityCashFlow -RemoveExcess
Show-Step 'Sibit exclude all opening excess assets' $SibitCashContinuation $SibitAsset
$SibitShareBridge = Get-BridgeWeightedValue $SibitRate -Years $SibitYears -GrowthOverride $SibitGrowth -CapitaliseLastEquityCashFlow -RemoveExcess -Shares $SibitShares
Show-Step 'Sibit substitute October legal share count' $SibitAsset $SibitShareBridge
$SibitRebased = (Usd-Bn $SibitEquityValue) / $SibitShares
'Sibit disclosed forward equity value at fixed run FX {0:F9}; residual from bridge {1:F9}' -f
    $SibitRebased, ($SibitRebased - $SibitShareBridge)

$UobAssetDelta = (1d - $UobPortfolioHaircut) * ($ListedMark + $PrivateMark) -
    (0.85d * $ListedMark + 0.60d * $PrivateMark)
$UobPortfolio = Get-BridgeWeightedValue $Rate -AssetAdjustment $UobAssetDelta
Show-Step 'UOB apply 15 percent portfolio discount to our existing balances' $StartingValue $UobPortfolio
'UOB components add to USD bn {0:F9}, versus reported subtotal USD bn {1:F9}' -f
    (Usd-Bn (1000d * (Add-Decimal $UobPartsRmbBillions))), (Usd-Bn (1000d * $UobReportedSubtotalRmbBillions))
$WeightedCloud = 0d
foreach ($Id in @('A', 'B', 'C', 'D')) {
    $Fy27CloudSales = $FY26[5] * (Growth-Factor $AuditCases[$Id].Growth[5] 1)
    $WeightedCloud += $Odds[$Id] * $Fy27CloudSales
}
'UOB cloud standalone 5x from FY2027 weighted cloud sales USD bn {0:F9}; gross contribution per ADR {1:F9}' -f
    (Usd-Bn $WeightedCloud), ((Usd-Bn $WeightedCloud) * $UobCloudMultiple / $DilutedAdrBillions)

$MorganRate = Get-BridgeWeightedValue $MorganSummaryDiscount -Firm
Show-Step 'Morgan Stanley summary use 10 percent firm discount rate' $FirmCash $MorganRate
$MorganGrowth = Get-BridgeWeightedValue $MorganSummaryDiscount -Firm -GrowthOverride $MorganSummaryGrowth
Show-Step 'Morgan Stanley summary use 3 percent terminal growth' $MorganRate $MorganGrowth
$MorganAssetDelta = (1d - $MorganSummaryHaircut) * ($ListedMark + $PrivateMark) -
    (0.85d * $ListedMark + 0.60d * $PrivateMark)
$MorganPortfolio = Get-BridgeWeightedValue $MorganSummaryDiscount -Firm -GrowthOverride $MorganSummaryGrowth -AssetAdjustment $MorganAssetDelta
Show-Step 'Morgan Stanley summary apply 30 percent uniform investment discount' $MorganGrowth $MorganPortfolio
$MorganShares = Get-BridgeWeightedValue $MorganSummaryDiscount -Firm -GrowthOverride $MorganSummaryGrowth -AssetAdjustment $MorganAssetDelta -Shares $MorganSummaryShares
Show-Step 'Morgan Stanley summary substitute its displayed diluted shares' $MorganPortfolio $MorganShares

# Calendar 2027 uses the model's December 2026 stub and P2 run rate for
# December 2027. The multiple replaces the present value of the operating stream.
$WeightedCore27 = 0d
foreach ($Id in @('A', 'B', 'C', 'D')) {
    $Dec26Common = ($QuarterEbit / 3d - $OpeningDebt * [decimal]$AuditCases[$Id].Interest / 12d) *
        (1d - $Refuted[$Id].Rows[0].Tax) * $Parent
    $Core27 = $ModelCommon["$Id-1"] - $Dec26Common + $ModelCommon["$Id-2"] / 12d
    $WeightedCore27 += $Odds[$Id] * $Core27
}
$BaseAssetPerShare = (Usd-Bn ($ExcessAfter * (1d - $Odds.E))) / $DilutedAdrBillions
$DbsCoreOnOurEarnings = (Usd-Bn $WeightedCore27) * $DbsCoreMultiple / $DilutedAdrBillions
$DbsMultipleWithAllAssets = $DbsCoreOnOurEarnings + $BaseAssetPerShare
Show-Step 'DBS replace operating DCF with 16 times calendar-2027 model normalized earnings' $StartingValue $DbsMultipleWithAllAssets
$DbsListedOnly = $DbsCoreOnOurEarnings + (Usd-Bn (0.85d * $ListedMark * (1d - $Odds.E))) / $DilutedAdrBillions
Show-Step 'DBS retain only our discounted listed investees as separate asset add-on' $DbsMultipleWithAllAssets $DbsListedOnly
'DBS diagnostic calendar 2027 weighted model core earnings in USD bn {0:F9}' -f (Usd-Bn $WeightedCore27)
