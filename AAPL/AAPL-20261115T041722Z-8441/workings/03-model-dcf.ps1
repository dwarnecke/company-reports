# Apple Inc. outcome DCF model
# Valuation date: 2026-11-14
# Units: USD millions except per-share amounts, rates as decimals

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Common sourced inputs
# -----------------------------
[decimal]$Treasury10Y = 0.0515       # U.S. Treasury, 2026-11-13 nominal 10-year par yield
[decimal]$ImpliedERP = 0.0441        # Damodaran, 2026-11-01, TTM adjusted-payout ERP
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 14592.305         # diluted shares, millions
[decimal]$ExcessAssets = 114435      # pro forma excess cash and investments at valuation date
[decimal]$OpeningDebt = 88175        # pro forma principal debt at valuation date
[decimal]$LatestBSDebt = 80111       # 2026-09-26 carrying debt used for L
[decimal]$OpeningInvestedCapital = 85269
[decimal]$L = $LatestBSDebt / $OpeningInvestedCapital
[decimal]$TaxRate = 0.17
[decimal]$DebtRate = 0.0500           # sustainable refinancing judgment
[decimal]$BaseRevenue = 478834

# FY2026 quarterly revenue used to construct the 365 future days in period 1.
[decimal]$Q1FY26 = 143756
[decimal]$Q2FY26 = 111184
[decimal]$Q3FY26 = 109417
[decimal]$Q4FY26 = 114477
[decimal]$Q1Days = 91
[decimal]$Q1DaysRemaining = 42
[decimal]$NextQ1DaysIncluded = 50

$BaseCategories = [ordered]@{
    iPhone = [decimal]254098
    Mac = [decimal]37929
    iPad = [decimal]27929
    WHA = [decimal]35577
    Services = [decimal]123301
}

# Q4 run-rate and one-off removal inputs.
[decimal]$Q4TariffRefundPretax = 1144.77
[decimal]$Q4TariffRefundAfterTax = 731.5159
[decimal]$Q4TaxBenefit = $Q4TariffRefundPretax - $Q4TariffRefundAfterTax
[decimal]$Q4RevenueAnnualized = $Q4FY26 * 4
[decimal]$Q4GrossMarginExRefund = (54820 - $Q4TariffRefundPretax) / $Q4FY26
[decimal]$Q4OperatingMarginExRefund = (35631 - $Q4TariffRefundPretax) / $Q4FY26
[decimal]$Q4CapexAnnualized = (9041 - 6799) * 4
[decimal]$Q4DAAnnualized = (13423 - 9973) * 4
[decimal]$Q4TaxRateExRefund = (5424 - $Q4TaxBenefit) / (36135 - $Q4TariffRefundPretax)
[decimal]$GuidanceRevenueLow = $Q1FY26 * 1.07
[decimal]$GuidanceRevenueHigh = $Q1FY26 * 1.10
[decimal]$GuidanceRevenueMid = ($GuidanceRevenueLow + $GuidanceRevenueHigh) / 2

# Known-calculation and integrity tests.
if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }
if ($R -ne [decimal]0.0956) { throw 'Hurdle-rate sum failed.' }
if (($Q1FY26 + $Q2FY26 + $Q3FY26 + $Q4FY26) -ne $BaseRevenue) { throw 'Quarterly revenue does not sum to FY2026.' }

# Outcome inputs. Interpolation anchors are years 1, 5 and 10.
$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Agentic expansion'; Probability=[decimal]0.20
        Growth1=[decimal]0.08; Growth2=[decimal]0.05; Q1GuidanceGrowth=[decimal]0.10
        OCF1=[decimal]0.235; OCF5=[decimal]0.275; OCF10=[decimal]0.280
        GM1=[decimal]0.460; GM5=[decimal]0.510; GM10=[decimal]0.520
        Capex1=[decimal]0.026; Capex5=[decimal]0.032; Capex10=[decimal]0.030
        DA1=[decimal]0.030; DA5=[decimal]0.030; DA10=[decimal]0.028
        WCFactor=[decimal]0.25; TerminalG=[decimal]0.040
        Diffs=@{iPhone=[decimal]-0.010; Mac=[decimal]0; iPad=[decimal]0; WHA=[decimal]0.020; Services=[decimal]0.030}
    },
    [pscustomobject]@{
        ID='O2'; Name='Ecosystem renewal'; Probability=[decimal]0.42
        Growth1=[decimal]0.05; Growth2=[decimal]0.03; Q1GuidanceGrowth=[decimal]0.085
        OCF1=[decimal]0.230; OCF5=[decimal]0.255; OCF10=[decimal]0.250
        GM1=[decimal]0.455; GM5=[decimal]0.490; GM10=[decimal]0.490
        Capex1=[decimal]0.023; Capex5=[decimal]0.027; Capex10=[decimal]0.026
        DA1=[decimal]0.030; DA5=[decimal]0.028; DA10=[decimal]0.026
        WCFactor=[decimal]0.25; TerminalG=[decimal]0.038
        Diffs=@{iPhone=[decimal]0; Mac=[decimal]0; iPad=[decimal]-0.005; WHA=[decimal]0; Services=[decimal]0.020}
    },
    [pscustomobject]@{
        ID='O3'; Name='Supplier capture'; Probability=[decimal]0.13
        Growth1=[decimal]0.04; Growth2=[decimal]0.025; Q1GuidanceGrowth=[decimal]0.085
        OCF1=[decimal]0.215; OCF5=[decimal]0.195; OCF10=[decimal]0.205
        GM1=[decimal]0.435; GM5=[decimal]0.420; GM10=[decimal]0.440
        Capex1=[decimal]0.022; Capex5=[decimal]0.025; Capex10=[decimal]0.025
        DA1=[decimal]0.030; DA5=[decimal]0.028; DA10=[decimal]0.026
        WCFactor=[decimal]0.35; TerminalG=[decimal]0.030
        Diffs=@{iPhone=[decimal]0.005; Mac=[decimal]0.005; iPad=[decimal]0; WHA=[decimal]0; Services=[decimal]-0.010}
    },
    [pscustomobject]@{
        ID='O4'; Name='Platform dilution'; Probability=[decimal]0.17
        Growth1=[decimal]0.015; Growth2=[decimal]0.01; Q1GuidanceGrowth=[decimal]0.07
        OCF1=[decimal]0.220; OCF5=[decimal]0.175; OCF10=[decimal]0.170
        GM1=[decimal]0.445; GM5=[decimal]0.420; GM10=[decimal]0.410
        Capex1=[decimal]0.020; Capex5=[decimal]0.022; Capex10=[decimal]0.022
        DA1=[decimal]0.030; DA5=[decimal]0.026; DA10=[decimal]0.024
        WCFactor=[decimal]0.25; TerminalG=[decimal]0.020
        Diffs=@{iPhone=[decimal]0.010; Mac=[decimal]0.005; iPad=[decimal]0.005; WHA=[decimal]0.005; Services=[decimal]-0.030}
    },
    [pscustomobject]@{
        ID='O5'; Name='Franchise fracture'; Probability=[decimal]0.08
        Growth1=[decimal]-0.035; Growth2=[decimal]-0.01; Q1GuidanceGrowth=[decimal]0.07
        OCF1=[decimal]0.200; OCF5=[decimal]0.140; OCF10=[decimal]0.120
        GM1=[decimal]0.430; GM5=[decimal]0.380; GM10=[decimal]0.340
        Capex1=[decimal]0.018; Capex5=[decimal]0.016; Capex10=[decimal]0.020
        DA1=[decimal]0.030; DA5=[decimal]0.024; DA10=[decimal]0.020
        WCFactor=[decimal]0.20; TerminalG=[decimal]0.000
        Diffs=@{iPhone=[decimal]-0.010; Mac=[decimal]-0.005; iPad=[decimal]0; WHA=[decimal]0; Services=[decimal]0.010}
    }
)

if (($Outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum -ne [decimal]1) {
    throw 'Outcome probabilities do not sum to one.'
}

function Get-InterpolatedDecimal {
    param([int]$Year, [decimal]$Y1, [decimal]$Y5, [decimal]$Y10)
    if ($Year -le 5) {
        return $Y1 + (($Y5 - $Y1) * ([decimal]($Year - 1) / [decimal]4))
    }
    return $Y5 + (($Y10 - $Y5) * ([decimal]($Year - 5) / [decimal]5))
}

function Get-Period1Revenue {
    param($Outcome)
    [decimal]$Q1FY27 = $Q1FY26 * (1 + $Outcome.Q1GuidanceGrowth)
    [decimal]$RestQ1 = $Q1FY27 * ($Q1DaysRemaining / $Q1Days)
    [decimal]$Middle = ($Q2FY26 + $Q3FY26 + $Q4FY26) * (1 + $Outcome.Growth1)
    [decimal]$EarlyQ1FY28 = $Q1FY27 * (1 + $Outcome.Growth1) * ($NextQ1DaysIncluded / $Q1Days)
    return $RestQ1 + $Middle + $EarlyQ1FY28
}

function Get-CategoryRevenue {
    param([hashtable]$Prior, [decimal]$TargetGrowth, [hashtable]$Diffs)
    [decimal]$PriorTotal = 0
    [decimal]$WeightedDiff = 0
    foreach ($Key in $Prior.Keys) {
        $PriorTotal += [decimal]$Prior[$Key]
        $WeightedDiff += [decimal]$Prior[$Key] * [decimal]$Diffs[$Key]
    }
    [decimal]$AverageDiff = $WeightedDiff / $PriorTotal
    $Next = [ordered]@{}
    foreach ($Key in $Prior.Keys) {
        [decimal]$CategoryGrowth = $TargetGrowth + [decimal]$Diffs[$Key] - $AverageDiff
        $Next[$Key] = [decimal]$Prior[$Key] * (1 + $CategoryGrowth)
    }
    return $Next
}

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Year)
    [decimal]$Factor = 1
    1..$Year | ForEach-Object { $Factor = $Factor * (1 + $Rate) }
    return $Factor
}

function Get-ValueAtRate {
    param($Rows, $Terminal, [decimal]$Rate, [decimal]$TerminalGrowth, [bool]$ZeroBorrowing)
    [decimal]$PV = 0
    foreach ($Row in $Rows) {
        [decimal]$Cash = if ($ZeroBorrowing) { $Row.OwnerCashZeroBorrow } else { $Row.OwnerCash }
        $PV += $Cash / (Get-DiscountFactor -Rate $Rate -Year $Row.Year)
    }
    [decimal]$TerminalCash = if ($ZeroBorrowing) { $Terminal.OwnerCashZeroBorrow } else { $Terminal.OwnerCash }
    [decimal]$TV = $TerminalCash / ($Rate - $TerminalGrowth)
    $PV += $TV / (Get-DiscountFactor -Rate $Rate -Year 10)
    [decimal]$Unfloored = ($PV + $ExcessAssets) / $Shares
    if ($Unfloored -lt 0) { return [decimal]0 }
    return $Unfloored
}

function Invoke-OutcomeModel {
    param($Outcome, [bool]$HoldPreFade = $false)

    [decimal]$Period1Revenue = Get-Period1Revenue -Outcome $Outcome
    [decimal]$P1Growth = ($Period1Revenue / $BaseRevenue) - 1
    $PriorCategories = @{}
    foreach ($Key in $BaseCategories.Keys) { $PriorCategories[$Key] = [decimal]$BaseCategories[$Key] }
    $Categories = Get-CategoryRevenue -Prior $PriorCategories -TargetGrowth $P1Growth -Diffs $Outcome.Diffs

    [decimal]$PriorRevenue = $BaseRevenue
    [decimal]$InvestedCapital = $OpeningInvestedCapital
    [decimal]$Debt = $OpeningDebt
    [decimal]$PV = 0
    [decimal]$PVZero = 0
    $Rows = @()

    for ($Year = 1; $Year -le 10; $Year++) {
        if ($Year -eq 1) {
            [decimal]$Revenue = $Period1Revenue
        } else {
            [decimal]$Growth = if ($Year -le 5 -or $HoldPreFade) { $Outcome.Growth1 } else { $Outcome.Growth2 }
            $Categories = Get-CategoryRevenue -Prior $Categories -TargetGrowth $Growth -Diffs $Outcome.Diffs
            [decimal]$Revenue = 0
            foreach ($Key in $Categories.Keys) { $Revenue += [decimal]$Categories[$Key] }
        }

        if ($HoldPreFade -and $Year -gt 5) {
            [decimal]$OCFTargetMargin = $Outcome.OCF5
            [decimal]$GrossMarginPct = $Outcome.GM5
            [decimal]$CapexPct = $Outcome.Capex5
            [decimal]$DAPct = $Outcome.DA5
        } else {
            [decimal]$OCFTargetMargin = Get-InterpolatedDecimal -Year $Year -Y1 $Outcome.OCF1 -Y5 $Outcome.OCF5 -Y10 $Outcome.OCF10
            [decimal]$GrossMarginPct = Get-InterpolatedDecimal -Year $Year -Y1 $Outcome.GM1 -Y5 $Outcome.GM5 -Y10 $Outcome.GM10
            [decimal]$CapexPct = Get-InterpolatedDecimal -Year $Year -Y1 $Outcome.Capex1 -Y5 $Outcome.Capex5 -Y10 $Outcome.Capex10
            [decimal]$DAPct = Get-InterpolatedDecimal -Year $Year -Y1 $Outcome.DA1 -Y5 $Outcome.DA5 -Y10 $Outcome.DA10
        }

        [decimal]$DA = $Revenue * $DAPct
        [decimal]$Capex = $Revenue * $CapexPct
        [decimal]$WCInvestment = ($Revenue - $PriorRevenue) * $Outcome.WCFactor
        [decimal]$OtherReinvestment = 0
        [decimal]$NetInvestment = $Capex - $DA + $WCInvestment + $OtherReinvestment
        [decimal]$Interest = $Debt * $DebtRate

        # Solve the operating statement so debt-neutral owner cash equals the Weigh-stage margin.
        [decimal]$OwnerCashZeroBorrow = $Revenue * $OCFTargetMargin
        [decimal]$NetIncome = $OwnerCashZeroBorrow - $DA + $Capex + $WCInvestment + $OtherReinvestment
        [decimal]$PretaxIncome = $NetIncome / (1 - $TaxRate)
        [decimal]$OperatingIncome = $PretaxIncome + $Interest
        [decimal]$Tax = $PretaxIncome * $TaxRate
        [decimal]$GrossProfit = $Revenue * $GrossMarginPct
        [decimal]$OperatingExpense = $GrossProfit - $OperatingIncome
        if ($OperatingExpense -lt 0) { throw "$($Outcome.ID) year $Year implies negative operating expense." }

        [decimal]$NetBorrowing = $L * $NetInvestment
        [decimal]$OwnerCash = $OwnerCashZeroBorrow + $NetBorrowing
        [decimal]$EndingIC = $InvestedCapital + $NetInvestment
        [decimal]$EndingDebt = $Debt + $NetBorrowing
        [decimal]$OwnerCapital = $EndingIC - $EndingDebt
        [decimal]$DiscountFactor = Get-DiscountFactor -Rate $R -Year $Year
        [decimal]$PVCash = $OwnerCash / $DiscountFactor
        [decimal]$PVCashZero = $OwnerCashZeroBorrow / $DiscountFactor
        $PV += $PVCash
        $PVZero += $PVCashZero

        $Rows += [pscustomobject]@{
            Year=$Year; EndDate=(Get-Date '2026-11-14').AddYears($Year).ToString('yyyy-MM-dd')
            iPhone=[decimal]$Categories.iPhone; Mac=[decimal]$Categories.Mac; iPad=[decimal]$Categories.iPad
            WHA=[decimal]$Categories.WHA; Services=[decimal]$Categories.Services
            Revenue=$Revenue; Growth=($Revenue/$PriorRevenue)-1
            GrossMarginPct=$GrossMarginPct; GrossProfit=$GrossProfit; OperatingExpense=$OperatingExpense
            OperatingIncome=$OperatingIncome; OperatingMarginPct=$OperatingIncome/$Revenue
            Interest=$Interest; PretaxIncome=$PretaxIncome; Tax=$Tax; NetIncome=$NetIncome
            DA=$DA; Capex=$Capex; WCInvestment=$WCInvestment; OtherReinvestment=$OtherReinvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
            OwnerCashZeroBorrow=$OwnerCashZeroBorrow; OwnerCash=$OwnerCash
            OwnerCashMargin=$OwnerCash/$Revenue; OCFMarginZeroBorrow=$OCFTargetMargin
            InvestedCapital=$EndingIC; Debt=$EndingDebt; OwnerCapital=$OwnerCapital
            DiscountFactor=$DiscountFactor; PVCash=$PVCash; NOPAT=$OperatingIncome*(1-$TaxRate)
        }

        $PriorRevenue = $Revenue
        $InvestedCapital = $EndingIC
        $Debt = $EndingDebt
    }

    $R10 = $Rows[-1]
    [decimal]$TerminalRevenue = $R10.Revenue * (1 + $Outcome.TerminalG)
    if ($HoldPreFade) {
        [decimal]$TerminalOCFMargin = $Outcome.OCF5
        [decimal]$TerminalGM = $Outcome.GM5
        [decimal]$TerminalCapexPct = $Outcome.Capex5
        [decimal]$TerminalDAPct = $Outcome.DA5
    } else {
        [decimal]$TerminalOCFMargin = $Outcome.OCF10
        [decimal]$TerminalGM = $Outcome.GM10
        [decimal]$TerminalCapexPct = $Outcome.Capex10
        [decimal]$TerminalDAPct = $Outcome.DA10
    }
    [decimal]$TerminalDA = $TerminalRevenue * $TerminalDAPct
    [decimal]$TerminalCapex = $TerminalRevenue * $TerminalCapexPct
    [decimal]$TerminalWC = ($TerminalRevenue - $R10.Revenue) * $Outcome.WCFactor
    [decimal]$TerminalOther = 0
    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWC + $TerminalOther
    [decimal]$TerminalInterest = $R10.Debt * $DebtRate
    # Terminal operating margin is held at period 10. Owner cash is then derived,
    # rather than forcing an owner-cash margin that could make NOPAT jump merely
    # because terminal working-capital investment changes.
    [decimal]$TerminalOI = $TerminalRevenue * $R10.OperatingMarginPct
    [decimal]$TerminalPretax = $TerminalOI - $TerminalInterest
    [decimal]$TerminalNI = $TerminalPretax * (1-$TaxRate)
    [decimal]$TerminalTax = $TerminalPretax * $TaxRate
    [decimal]$TerminalNOPAT = $TerminalOI * (1-$TaxRate)
    [decimal]$TerminalOwnerCashZero = $TerminalNI + $TerminalDA - $TerminalCapex - $TerminalWC - $TerminalOther
    [decimal]$TerminalNetBorrow = $L * $TerminalNetInvestment
    [decimal]$TerminalOwnerCash = $TerminalOwnerCashZero + $TerminalNetBorrow
    [decimal]$TerminalIC = $R10.InvestedCapital + $TerminalNetInvestment
    [decimal]$TerminalDebt = $R10.Debt + $TerminalNetBorrow
    [decimal]$TV = $TerminalOwnerCash / ($R-$Outcome.TerminalG)
    [decimal]$TVZero = $TerminalOwnerCashZero / ($R-$Outcome.TerminalG)
    [decimal]$DF10 = Get-DiscountFactor -Rate $R -Year 10
    [decimal]$PVTV = $TV / $DF10
    [decimal]$PVTVZero = $TVZero / $DF10
    [decimal]$OperatingEquityValue = $PV + $PVTV
    [decimal]$OperatingEquityValueZero = $PVZero + $PVTVZero
    [decimal]$EquityValue = $OperatingEquityValue + $ExcessAssets
    [decimal]$EquityValueZero = $OperatingEquityValueZero + $ExcessAssets
    [decimal]$UnflooredPerShare = $EquityValue / $Shares
    [decimal]$UnflooredPerShareZero = $EquityValueZero / $Shares
    [decimal]$PerShare = if ($UnflooredPerShare -lt 0) { 0 } else { $UnflooredPerShare }
    [decimal]$PerShareZero = if ($UnflooredPerShareZero -lt 0) { 0 } else { $UnflooredPerShareZero }
    [decimal]$ReinvestmentRate = if ($TerminalNOPAT -ne 0) { $TerminalNetInvestment/$TerminalNOPAT } else { 0 }
    $RONICFormula = if ($ReinvestmentRate -ne 0) { $Outcome.TerminalG/$ReinvestmentRate } else { $null }
    $RONICBalanceSheet = if ($TerminalNetInvestment -ne 0) { ($TerminalNOPAT-$R10.NOPAT)/$TerminalNetInvestment } else { $null }

    $Terminal = [pscustomobject]@{
        Revenue=$TerminalRevenue; Growth=$Outcome.TerminalG; GrossMarginPct=$TerminalGM
        OperatingIncome=$TerminalOI; OperatingMarginPct=$TerminalOI/$TerminalRevenue
        Interest=$TerminalInterest; Tax=$TerminalTax; NetIncome=$TerminalNI
        DA=$TerminalDA; Capex=$TerminalCapex; WCInvestment=$TerminalWC; OtherReinvestment=$TerminalOther
        NetInvestment=$TerminalNetInvestment; NetBorrowing=$TerminalNetBorrow
        OwnerCashZeroBorrow=$TerminalOwnerCashZero; OwnerCash=$TerminalOwnerCash
        InvestedCapital=$TerminalIC; Debt=$TerminalDebt; NOPAT=$TerminalNOPAT
        ReinvestmentRate=$ReinvestmentRate; RONICFormula=$RONICFormula; RONICBalanceSheet=$RONICBalanceSheet
        TerminalValue=$TV; TerminalValueZero=$TVZero
    }

    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$Rows; Terminal=$Terminal
        PVExplicit=$PV; PVTerminal=$PVTV; OperatingEquityValue=$OperatingEquityValue
        EquityValue=$EquityValue; UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
        EquityValueZero=$EquityValueZero; UnflooredPerShareZero=$UnflooredPerShareZero; PerShareZero=$PerShareZero
        PerShareRateDown=(Get-ValueAtRate -Rows $Rows -Terminal $Terminal -Rate ($R-[decimal]0.01) -TerminalGrowth $Outcome.TerminalG -ZeroBorrowing $false)
        PerShareRateUp=(Get-ValueAtRate -Rows $Rows -Terminal $Terminal -Rate ($R+[decimal]0.01) -TerminalGrowth $Outcome.TerminalG -ZeroBorrowing $false)
    }
}

$Models = @()
$PreFadeModels = @{}
foreach ($Outcome in $Outcomes) {
    $Models += Invoke-OutcomeModel -Outcome $Outcome
    $PreFadeModels[$Outcome.ID] = Invoke-OutcomeModel -Outcome $Outcome -HoldPreFade $true
}

[decimal]$WeightedValue = 0
foreach ($Model in $Models) { $WeightedValue += $Model.Outcome.Probability * $Model.PerShare }

Write-Output ('DECIMAL_TEST={0}' -f (([decimal]2+[decimal]3)))
Write-Output ('R={0:F8}; Treasury={1:F8}; ERP={2:F8}; L={3:F10}; probability_sum={4:F10}' -f $R,$Treasury10Y,$ImpliedERP,$L,(($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum))
Write-Output ('Guidance revenue low/mid/high={0:F3}/{1:F3}/{2:F3}; Q4 annualized revenue={3:F3}; ex-refund GM={4:P4}; ex-refund OM={5:P4}; capex={6:F3}; DA={7:F3}; ex-refund tax={8:P4}' -f $GuidanceRevenueLow,$GuidanceRevenueMid,$GuidanceRevenueHigh,$Q4RevenueAnnualized,$Q4GrossMarginExRefund,$Q4OperatingMarginExRefund,$Q4CapexAnnualized,$Q4DAAnnualized,$Q4TaxRateExRefund)

foreach ($Model in $Models) {
    Write-Output "`n=== $($Model.Outcome.ID) $($Model.Outcome.Name) ==="
    $Model.Rows | Format-Table Year,EndDate,@{n='Revenue';e={'{0:F1}' -f $_.Revenue}},@{n='Growth';e={'{0:P2}' -f $_.Growth}},@{n='GM';e={'{0:P2}' -f $_.GrossMarginPct}},@{n='OM';e={'{0:P2}' -f $_.OperatingMarginPct}},@{n='NI';e={'{0:F1}' -f $_.NetIncome}},@{n='DA';e={'{0:F1}' -f $_.DA}},@{n='Capex';e={'{0:F1}' -f $_.Capex}},@{n='WC';e={'{0:F1}' -f $_.WCInvestment}},@{n='NetBorrow';e={'{0:F1}' -f $_.NetBorrowing}},@{n='OwnerCash';e={'{0:F1}' -f $_.OwnerCash}},@{n='OCM';e={'{0:P2}' -f $_.OwnerCashMargin}} -AutoSize | Out-String | Write-Output
    $Model.Rows | Format-Table Year,@{n='iPhone';e={'{0:F1}' -f $_.iPhone}},@{n='Mac';e={'{0:F1}' -f $_.Mac}},@{n='iPad';e={'{0:F1}' -f $_.iPad}},@{n='WHA';e={'{0:F1}' -f $_.WHA}},@{n='Services';e={'{0:F1}' -f $_.Services}},@{n='IC';e={'{0:F1}' -f $_.InvestedCapital}},@{n='Debt';e={'{0:F1}' -f $_.Debt}},@{n='OwnerCapital';e={'{0:F1}' -f $_.OwnerCapital}},@{n='DF';e={'{0:F5}' -f $_.DiscountFactor}},@{n='PV_OCF';e={'{0:F1}' -f $_.PVCash}} -AutoSize | Out-String | Write-Output
    $T=$Model.Terminal
    Write-Output ('Terminal: revenue={0:F1}; g={1:P3}; OM={2:P3}; NI={3:F1}; DA={4:F1}; capex={5:F1}; WC={6:F1}; net investment={7:F1}; net borrowing={8:F1}; OCF={9:F1}; reinvest rate={10:P3}; RONIC formula={11}; RONIC BS={12}' -f $T.Revenue,$T.Growth,$T.OperatingMarginPct,$T.NetIncome,$T.DA,$T.Capex,$T.WCInvestment,$T.NetInvestment,$T.NetBorrowing,$T.OwnerCash,$T.ReinvestmentRate,$(if($null-ne $T.RONICFormula){'{0:P3}'-f $T.RONICFormula}else{'n/m'}),$(if($null-ne $T.RONICBalanceSheet){'{0:P3}'-f $T.RONICBalanceSheet}else{'n/m'}))
    Write-Output ('Value: explicit PV={0:F1}; terminal PV={1:F1}; excess assets={2:F1}; equity={3:F1}; per share={4:F2}; zero-borrow per share={5:F2}; r-100bp={6:F2}; r+100bp={7:F2}; pre-fade held={8:F2}' -f $Model.PVExplicit,$Model.PVTerminal,$ExcessAssets,$Model.EquityValue,$Model.PerShare,$Model.PerShareZero,$Model.PerShareRateDown,$Model.PerShareRateUp,$PreFadeModels[$Model.Outcome.ID].PerShare)
}

Write-Output "`nWEIGHTED_VALUE=$('{0:F6}' -f $WeightedValue)"
