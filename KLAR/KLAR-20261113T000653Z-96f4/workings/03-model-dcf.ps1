# KLAR (Klarna Group plc) Stage 03 model
# Units: USD millions except per-share amounts, percentages and GMV (also USD millions).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check.
if (([decimal]10 / [decimal]4) -ne [decimal]2.5) { throw 'Decimal arithmetic sanity check failed.' }

# Common valuation constants.
[decimal]$treasury10y = [decimal]5.10 / [decimal]100
[decimal]$impliedErp = [decimal]4.41 / [decimal]100
[decimal]$r = $treasury10y + $impliedErp
[decimal]$shares = [decimal]449.226682
[decimal]$excessAssets = 0
[decimal]$terminalGrowthDefault = [decimal]3.0 / [decimal]100

# June 30, 2026 capital classification.
# General debt = senior unsecured bonds + subordinated notes + commercial paper + lease liabilities.
# Warehouse funding, financial-institution funding, deposits and derivatives are operating funding.
[decimal]$generalDebtJune = 399 + 179 + 92 + 65
[decimal]$commonInvestedCapitalJune = 2441
[decimal]$investedCapitalJune = $generalDebtJune + $commonInvestedCapitalJune
[decimal]$L = $generalDebtJune / $investedCapitalJune

# Operating-balance-sheet anchors at June 30, 2026.
[decimal]$grossCreditPartnerAssetsJune = 8831 + 718 + 204 + 279
[decimal]$allocatedOperatingFundingJune = $grossCreditPartnerAssetsJune * [decimal]0.88
[decimal]$netCreditPartnerAssetsJune = $grossCreditPartnerAssetsJune - $allocatedOperatingFundingJune
[decimal]$fixedAssetsJune = 34 + 345
[decimal]$goodwillJune = 664
[decimal]$otherOperatingNetJune = $investedCapitalJune - $netCreditPartnerAssetsJune - $fixedAssetsJune - $goodwillJune

# Common, estimated June 30-to-valuation-date roll-forward. These cash flows occurred before the
# valuation date and are excluded from DCF receipts. The latest filed balance sheet is June 30.
[decimal]$fy26RevenueGuideMid = 4120
[decimal]$h1Revenue = 2054
[decimal]$q3RevenueGuideMid = 960
[decimal]$q4RevenueImplied = $fy26RevenueGuideMid - $h1Revenue - $q3RevenueGuideMid
[decimal]$postJuneRevenue = $q3RevenueGuideMid + ([decimal]43 / [decimal]92) * $q4RevenueImplied
[decimal]$postJuneDa = $postJuneRevenue * [decimal]0.0214
[decimal]$postJuneCapex = $postJuneRevenue * [decimal]0.0078
[decimal]$postJuneWc = $postJuneRevenue * [decimal]0.0050
[decimal]$postJuneOther = $postJuneRevenue * [decimal]0.0270
[decimal]$postJuneNetInvestment = $postJuneCapex - $postJuneDa + $postJuneWc + $postJuneOther
[decimal]$openingDebt = $generalDebtJune + $L * $postJuneNetInvestment
[decimal]$openingGrossCreditAssets = $grossCreditPartnerAssetsJune + $postJuneOther / ([decimal]1 - [decimal]0.88)
[decimal]$openingOperatingFunding = $allocatedOperatingFundingJune + [decimal]0.88 * $postJuneOther / ([decimal]1 - [decimal]0.88)
[decimal]$openingNetCreditAssets = $openingGrossCreditAssets - $openingOperatingFunding
[decimal]$openingFixedAssets = $fixedAssetsJune + $postJuneCapex - $postJuneDa
[decimal]$openingGoodwill = $goodwillJune
[decimal]$openingOtherOperatingNet = $otherOperatingNetJune + $postJuneWc
[decimal]$openingInvestedCapital = $openingNetCreditAssets + $openingFixedAssets + $openingGoodwill + $openingOtherOperatingNet
[decimal]$openingCommonInvestedCapital = $openingInvestedCapital - $openingDebt

# FY2026 guide and quarterly seasonality used to build the first 12-month period from components.
[decimal]$fy26GmvGuideMid = 150000
[decimal]$h1Gmv = 70316
[decimal]$q2Gmv = 36648
[decimal]$q1Gmv = $h1Gmv - $q2Gmv
[decimal]$q3GmvGuideMid = 35500
[decimal]$q4GmvImplied = $fy26GmvGuideMid - $h1Gmv - $q3GmvGuideMid
[decimal]$q1Revenue = 1012
[decimal]$q2Revenue = 1042
[decimal]$q3Revenue = 960
[decimal]$q4Revenue = 1106
[decimal]$futureQ4Fraction = [decimal]49 / [decimal]92
[decimal]$nextQ4ElapsedFraction = [decimal]43 / [decimal]92
[decimal]$fy27GmvElapsedFraction = ($q1Gmv + $q2Gmv + $q3GmvGuideMid + $nextQ4ElapsedFraction * $q4GmvImplied) / $fy26GmvGuideMid
[decimal]$fy27RevenueElapsedFraction = ($q1Revenue + $q2Revenue + $q3Revenue + $nextQ4ElapsedFraction * $q4Revenue) / $fy26RevenueGuideMid

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal]$Fy27GmvGrowth, [decimal]$Fy27TakeRate,
        [decimal[]]$GmvGrowth, [decimal[]]$TakeRate,
        [decimal[]]$PreInterestAdjustedMargin, [decimal[]]$DaPct,
        [decimal[]]$CapexPct, [decimal[]]$WcPct, [decimal[]]$SbcPct,
        [decimal[]]$RestructuringPct, [decimal[]]$NetOtherPct,
        [decimal]$OperatingFundingShare, [decimal[]]$GeneralDebtRate,
        [decimal[]]$TaxRate, [decimal[]]$NciPct, [decimal]$TerminalGrowth
    )
    foreach ($a in @($PreInterestAdjustedMargin,$DaPct,$CapexPct,$WcPct,$SbcPct,$RestructuringPct,$NetOtherPct,$GeneralDebtRate,$TaxRate,$NciPct)) {
        if ($a.Count -ne 10) { throw "$Id requires ten annual assumptions." }
    }
    if ($GmvGrowth.Count -ne 9 -or $TakeRate.Count -ne 9) { throw "$Id requires nine post-period-1 driver assumptions." }
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Fy27GmvGrowth=$Fy27GmvGrowth; Fy27TakeRate=$Fy27TakeRate
        GmvGrowth=$GmvGrowth; TakeRate=$TakeRate; PreInterestAdjustedMargin=$PreInterestAdjustedMargin
        DaPct=$DaPct; CapexPct=$CapexPct; WcPct=$WcPct; SbcPct=$SbcPct
        RestructuringPct=$RestructuringPct; NetOtherPct=$NetOtherPct
        OperatingFundingShare=$OperatingFundingShare; GeneralDebtRate=$GeneralDebtRate
        TaxRate=$TaxRate; NciPct=$NciPct; TerminalGrowth=$TerminalGrowth
    }
}

$outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Capital-light network' -Probability 0.23 -Fy27GmvGrowth 0.18 -Fy27TakeRate 0.0282 `
        -GmvGrowth ([decimal[]](0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.03)) `
        -TakeRate ([decimal[]](0.0284,0.0286,0.0287,0.0287,0.0286,0.0285,0.0283,0.0282,0.0282)) `
        -PreInterestAdjustedMargin ([decimal[]](0.130,0.150,0.170,0.185,0.195,0.202,0.207,0.210,0.211,0.211)) `
        -DaPct ([decimal[]](0.021,0.020,0.019,0.018,0.017,0.016,0.015,0.015,0.015,0.015)) `
        -CapexPct ([decimal[]](0.008,0.009,0.010,0.011,0.012,0.013,0.014,0.015,0.015,0.015)) `
        -WcPct ([decimal[]](0.010,0.008,0.007,0.006,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SbcPct ([decimal[]](0.033,0.030,0.027,0.025,0.023,0.021,0.019,0.017,0.015,0.015)) `
        -RestructuringPct ([decimal[]](0.002,0,0,0,0,0,0,0,0,0)) `
        -NetOtherPct ([decimal[]](0.045,0.043,0.040,0.038,0.036,0.034,0.032,0.030,0.028,0.028)) `
        -OperatingFundingShare 0.90 `
        -GeneralDebtRate ([decimal[]](0.070,0.069,0.068,0.067,0.066,0.065,0.065,0.065,0.065,0.065)) `
        -TaxRate ([decimal[]](0.30,0.28,0.27,0.26,0.25,0.25,0.25,0.25,0.25,0.25)) `
        -NciPct ([decimal[]](0.0050,0.0047,0.0043,0.0040,0.0037,0.0035,0.0033,0.0031,0.0030,0.0030)) -TerminalGrowth 0.03),
    (New-Outcome -Id 'O2' -Name 'Deposit-bank expansion' -Probability 0.39 -Fy27GmvGrowth 0.15 -Fy27TakeRate 0.0290 `
        -GmvGrowth ([decimal[]](0.13,0.11,0.09,0.08,0.07,0.06,0.05,0.04,0.03)) `
        -TakeRate ([decimal[]](0.0295,0.0300,0.0303,0.0303,0.0302,0.0301,0.0300,0.0300,0.0300)) `
        -PreInterestAdjustedMargin ([decimal[]](0.115,0.130,0.145,0.157,0.167,0.175,0.180,0.183,0.186,0.186)) `
        -DaPct ([decimal[]](0.021,0.020,0.019,0.018,0.017,0.016,0.015,0.015,0.015,0.015)) `
        -CapexPct ([decimal[]](0.008,0.009,0.010,0.011,0.012,0.013,0.014,0.015,0.015,0.015)) `
        -WcPct ([decimal[]](0.010,0.008,0.007,0.006,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SbcPct ([decimal[]](0.033,0.031,0.029,0.027,0.025,0.023,0.021,0.019,0.018,0.018)) `
        -RestructuringPct ([decimal[]](0.002,0,0,0,0,0,0,0,0,0)) `
        -NetOtherPct ([decimal[]](0.045,0.046,0.046,0.045,0.043,0.041,0.040,0.038,0.037,0.037)) `
        -OperatingFundingShare 0.88 `
        -GeneralDebtRate ([decimal[]](0.070,0.069,0.068,0.067,0.066,0.065,0.065,0.065,0.065,0.065)) `
        -TaxRate ([decimal[]](0.30,0.28,0.27,0.26,0.25,0.25,0.25,0.25,0.25,0.25)) `
        -NciPct ([decimal[]](0.0050,0.0048,0.0046,0.0044,0.0042,0.0040,0.0038,0.0036,0.0035,0.0035)) -TerminalGrowth 0.03),
    (New-Outcome -Id 'O3' -Name 'Checkout commoditization' -Probability 0.24 -Fy27GmvGrowth 0.06 -Fy27TakeRate 0.0270 `
        -GmvGrowth ([decimal[]](0.06,0.05,0.04,0.035,0.030,0.030,0.028,0.026,0.025)) `
        -TakeRate ([decimal[]](0.0268,0.0265,0.0262,0.0260,0.0258,0.0257,0.0256,0.0255,0.0255)) `
        -PreInterestAdjustedMargin ([decimal[]](0.070,0.080,0.090,0.095,0.100,0.105,0.108,0.110,0.112,0.112)) `
        -DaPct ([decimal[]](0.022,0.022,0.021,0.021,0.020,0.020,0.020,0.020,0.020,0.020)) `
        -CapexPct ([decimal[]](0.010,0.012,0.014,0.016,0.018,0.020,0.020,0.020,0.020,0.020)) `
        -WcPct ([decimal[]](0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SbcPct ([decimal[]](0.035,0.034,0.032,0.030,0.029,0.028,0.027,0.026,0.025,0.025)) `
        -RestructuringPct ([decimal[]](0.003,0.002,0.001,0,0,0,0,0,0,0)) `
        -NetOtherPct ([decimal[]](0.030,0.028,0.025,0.022,0.019,0.016,0.014,0.012,0.011,0.011)) `
        -OperatingFundingShare 0.80 `
        -GeneralDebtRate ([decimal[]](0.075,0.075,0.074,0.073,0.072,0.071,0.070,0.070,0.070,0.070)) `
        -TaxRate ([decimal[]](0.30,0.28,0.27,0.26,0.25,0.25,0.25,0.25,0.25,0.25)) `
        -NciPct ([decimal[]](0.0052,0.0050,0.0048,0.0046,0.0044,0.0042,0.0040,0.0038,0.0037,0.0037)) -TerminalGrowth 0.025),
    (New-Outcome -Id 'O4' -Name 'Credit retrenchment' -Probability 0.11 -Fy27GmvGrowth -0.10 -Fy27TakeRate 0.0265 `
        -GmvGrowth ([decimal[]](-0.08,-0.05,-0.02,0,0.01,0.015,0.02,0.018,0.015)) `
        -TakeRate ([decimal[]](0.0260,0.0255,0.0250,0.0247,0.0245,0.0245,0.0245,0.0245,0.0245)) `
        -PreInterestAdjustedMargin ([decimal[]](-0.030,-0.050,-0.040,-0.020,0,0.020,0.040,0.060,0.082,0.082)) `
        -DaPct ([decimal[]](0.023,0.024,0.024,0.023,0.023,0.022,0.022,0.022,0.022,0.022)) `
        -CapexPct ([decimal[]](0.007,0.008,0.010,0.013,0.016,0.019,0.022,0.022,0.022,0.022)) `
        -WcPct ([decimal[]](-0.010,-0.008,-0.005,-0.002,0,0.001,0.002,0.002,0.002,0.002)) `
        -SbcPct ([decimal[]](0.035,0.040,0.040,0.038,0.035,0.032,0.030,0.028,0.025,0.025)) `
        -RestructuringPct ([decimal[]](0.010,0.020,0.020,0.010,0.005,0,0,0,0,0)) `
        -NetOtherPct ([decimal[]](-0.050,-0.040,-0.030,-0.010,0,0.005,0.010,0.015,0.020,0.020)) `
        -OperatingFundingShare 0.75 `
        -GeneralDebtRate ([decimal[]](0.090,0.100,0.100,0.095,0.090,0.085,0.080,0.080,0.080,0.080)) `
        -TaxRate ([decimal[]](0,0,0,0,0,0,0.25,0.25,0.25,0.25)) `
        -NciPct ([decimal[]](0.0060,0.0060,0.0060,0.0060,0.0060,0.0055,0.0050,0.0045,0.0040,0.0040)) -TerminalGrowth 0.015)
)

function Get-PeriodOneDrivers([object]$o) {
    [decimal]$fy27Gmv = $fy26GmvGuideMid * ([decimal]1 + $o.Fy27GmvGrowth)
    [decimal]$fy27Revenue = $fy27Gmv * $o.Fy27TakeRate
    [decimal]$gmv = $futureQ4Fraction * $q4GmvImplied + $fy27GmvElapsedFraction * $fy27Gmv
    [decimal]$revenue = $futureQ4Fraction * $q4Revenue + $fy27RevenueElapsedFraction * $fy27Revenue
    [pscustomobject]@{ Gmv=$gmv; Revenue=$revenue; TakeRate=$revenue/$gmv; Fy27Gmv=$fy27Gmv; Fy27Revenue=$fy27Revenue }
}

function Invoke-OutcomeModel {
    param([object]$Outcome, [bool]$ZeroBorrowing = $false)
    $p1 = Get-PeriodOneDrivers $Outcome
    [decimal]$debt = $openingDebt
    [decimal]$grossCreditAssets = $openingGrossCreditAssets
    [decimal]$operatingFunding = $openingOperatingFunding
    [decimal]$fixedAssets = $openingFixedAssets
    [decimal]$goodwill = $openingGoodwill
    [decimal]$otherOperatingNet = $openingOtherOperatingNet
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$priorGmv = 0
    $rows = @()

    for ($t=1; $t -le 10; $t++) {
        if ($t -eq 1) {
            [decimal]$gmv = $p1.Gmv
            [decimal]$revenue = $p1.Revenue
        } else {
            [decimal]$gmv = $priorGmv * ([decimal]1 + $Outcome.GmvGrowth[$t-2])
            [decimal]$revenue = $gmv * $Outcome.TakeRate[$t-2]
        }
        [decimal]$openingDebtForPeriod = $debt
        [decimal]$preInterestAdjustedOi = $revenue * $Outcome.PreInterestAdjustedMargin[$t-1]
        [decimal]$interest = $openingDebtForPeriod * $Outcome.GeneralDebtRate[$t-1]
        [decimal]$reportedAdjustedOi = $preInterestAdjustedOi - $interest
        [decimal]$da = $revenue * $Outcome.DaPct[$t-1]
        [decimal]$capex = $revenue * $Outcome.CapexPct[$t-1]
        [decimal]$sbc = $revenue * $Outcome.SbcPct[$t-1]
        [decimal]$restructuring = $revenue * $Outcome.RestructuringPct[$t-1]
        [decimal]$operatingProfit = $reportedAdjustedOi - $da - $sbc - $restructuring
        [decimal]$tax = 0
        if ($operatingProfit -gt 0) { $tax = $operatingProfit * $Outcome.TaxRate[$t-1] }
        [decimal]$netIncomeTotal = $operatingProfit - $tax
        [decimal]$nciClaim = $revenue * $Outcome.NciPct[$t-1]
        [decimal]$commonNetIncome = $netIncomeTotal - $nciClaim
        [decimal]$wcInvestment = $revenue * $Outcome.WcPct[$t-1]
        [decimal]$otherInvestment = $revenue * $Outcome.NetOtherPct[$t-1]
        [decimal]$grossCreditInvestment = $otherInvestment / ([decimal]1 - $Outcome.OperatingFundingShare)
        [decimal]$operatingFundingChange = $grossCreditInvestment * $Outcome.OperatingFundingShare
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$netBorrowing = 0
        if (-not $ZeroBorrowing) { $netBorrowing = $L * $netInvestment }
        [decimal]$ownerCash = $commonNetIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing

        $discountFactor = $discountFactor * ([decimal]1 + $r)
        [decimal]$pvOwnerCash = $ownerCash / $discountFactor
        $pvExplicit += $pvOwnerCash

        $grossCreditAssets += $grossCreditInvestment
        $operatingFunding += $operatingFundingChange
        $fixedAssets += $capex - $da
        $otherOperatingNet += $wcInvestment
        $debt += $netBorrowing
        [decimal]$netCreditAssets = $grossCreditAssets - $operatingFunding
        [decimal]$investedCapital = $netCreditAssets + $fixedAssets + $goodwill + $otherOperatingNet
        [decimal]$commonInvestedCapital = $investedCapital - $debt

        $rows += [pscustomobject]@{
            Period=$t; EndDate=([datetime]'2026-11-12').AddYears($t).ToString('yyyy-MM-dd')
            Gmv=$gmv; Revenue=$revenue; TakeRate=$revenue/$gmv
            PreInterestAdjustedOi=$preInterestAdjustedOi; Interest=$interest; ReportedAdjustedOi=$reportedAdjustedOi
            Da=$da; Sbc=$sbc; Restructuring=$restructuring; OperatingProfit=$operatingProfit
            Tax=$tax; NciClaim=$nciClaim; CommonNetIncome=$commonNetIncome
            Capex=$capex; WcInvestment=$wcInvestment; GrossCreditInvestment=$grossCreditInvestment
            OperatingFundingChange=$operatingFundingChange; OtherInvestment=$otherInvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            PvOwnerCash=$pvOwnerCash; DiscountFactor=$discountFactor
            GrossCreditAssets=$grossCreditAssets; OperatingFunding=$operatingFunding; NetCreditAssets=$netCreditAssets
            FixedAssets=$fixedAssets; Goodwill=$goodwill; OtherOperatingNet=$otherOperatingNet
            InvestedCapital=$investedCapital; Debt=$debt; CommonInvestedCapital=$commonInvestedCapital
        }
        $priorGmv = $gmv
    }

    $last = $rows[-1]
    [decimal]$terminalOwnerCash = $last.OwnerCash * ([decimal]1 + $Outcome.TerminalGrowth)
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $Outcome.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$flooredEquity = [math]::Max([double]$unflooredEquity,0)
    [decimal]$perShare = $flooredEquity / $shares

    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; PvExplicit=$pvExplicit; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity
        EquityValue=$flooredEquity; PerShare=$perShare; ZeroBorrowing=$ZeroBorrowing
    }
}

function Get-ValueAtRate([object]$Model, [decimal]$DiscountRate) {
    [decimal]$df = 1
    [decimal]$pv = 0
    foreach ($row in $Model.Rows) {
        $df = $df * ([decimal]1 + $DiscountRate)
        $pv += $row.OwnerCash / $df
    }
    $last = $Model.Rows[-1]
    [decimal]$tv = ($last.OwnerCash * ([decimal]1 + $Model.Outcome.TerminalGrowth)) / ($DiscountRate - $Model.Outcome.TerminalGrowth)
    [decimal]$equity = $pv + $tv / $df + $excessAssets
    [decimal]$floored = [math]::Max([double]$equity,0)
    return $floored / $shares
}

function Get-PreFadeValue([object]$Model, [int]$PreFadePeriod = 5) {
    $o = $Model.Outcome
    $last = $Model.Rows[-1]
    $i = $PreFadePeriod - 1
    [decimal]$revenue = $last.Revenue
    [decimal]$preInterestAdjustedOi = $revenue * $o.PreInterestAdjustedMargin[$i]
    [decimal]$interest = $last.Debt * $o.GeneralDebtRate[$i]
    [decimal]$da = $revenue * $o.DaPct[$i]
    [decimal]$capex = $revenue * $o.CapexPct[$i]
    [decimal]$sbc = $revenue * $o.SbcPct[$i]
    [decimal]$restructuring = $revenue * $o.RestructuringPct[$i]
    [decimal]$profit = $preInterestAdjustedOi - $interest - $da - $sbc - $restructuring
    [decimal]$tax = 0
    if ($profit -gt 0) { $tax = $profit * $o.TaxRate[$i] }
    [decimal]$commonNi = $profit - $tax - $revenue * $o.NciPct[$i]
    [decimal]$wc = $revenue * $o.WcPct[$i]
    [decimal]$other = $revenue * $o.NetOtherPct[$i]
    [decimal]$netInvestment = $capex - $da + $wc + $other
    [decimal]$netBorrowing = $L * $netInvestment
    [decimal]$ownerCash = $commonNi + $da - $capex - $wc - $other + $netBorrowing
    [decimal]$tv = $ownerCash * ([decimal]1 + $o.TerminalGrowth) / ($r - $o.TerminalGrowth)
    [decimal]$equity = $Model.PvExplicit + $tv / $last.DiscountFactor + $excessAssets
    [decimal]$floored = [math]::Max([double]$equity,0)
    [pscustomobject]@{ OwnerCash=$ownerCash; PerShare=$floored/$shares }
}

$models = @{}
$zeroBorrowModels = @{}
[decimal]$probabilitySum = 0
foreach ($o in $outcomes) {
    $models[$o.Id] = Invoke-OutcomeModel -Outcome $o
    $zeroBorrowModels[$o.Id] = Invoke-OutcomeModel -Outcome $o -ZeroBorrowing $true
    $probabilitySum += $o.Probability
}
$probabilitySum += [decimal]0.03
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001) { throw "Probability sum failed: $probabilitySum" }

# Model output.
'CONSTANTS'
'Treasury={0:P4}; ERP={1:P4}; r={2:P4}; shares={3:N6}m; excess={4:N1}; debt={5:N1}; common IC={6:N1}; IC={7:N1}; L={8:P6}' -f $treasury10y,$impliedErp,$r,$shares,$excessAssets,$generalDebtJune,$commonInvestedCapitalJune,$investedCapitalJune,$L
'June-to-valuation roll: revenue={0:N2}; D&A={1:N2}; capex={2:N2}; WC={3:N2}; other={4:N2}; net investment={5:N2}; valuation-date opening debt={6:N2}; opening IC={7:N2}' -f $postJuneRevenue,$postJuneDa,$postJuneCapex,$postJuneWc,$postJuneOther,$postJuneNetInvestment,$openingDebt,$openingInvestedCapital
''

[decimal]$weightedValue = 0
foreach ($o in $outcomes) {
    $m = $models[$o.Id]
    $z = $zeroBorrowModels[$o.Id]
    $prefade = Get-PreFadeValue $m
    $lowRate = Get-ValueAtRate $m ($r-[decimal]0.01)
    $highRate = Get-ValueAtRate $m ($r+[decimal]0.01)
    $weightedValue += $o.Probability * $m.PerShare
    "OUTCOME $($o.Id) $($o.Name)"
    'P1: GMV={0:N1}; revenue={1:N1}; take={2:P3}; adjusted margin after general interest={3:P2}; D&A={4:N1}; capex={5:N1}; tax rate={6:P1}' -f $m.Rows[0].Gmv,$m.Rows[0].Revenue,$m.Rows[0].TakeRate,($m.Rows[0].ReportedAdjustedOi/$m.Rows[0].Revenue),$m.Rows[0].Da,$m.Rows[0].Capex,$o.TaxRate[0]
    'VALUATION: explicit PV={0:N2}; terminal PV={1:N2}; unfloored equity={2:N2}; per share={3:N2}; zero-borrow per share={4:N2}; r-100bp={5:N2}; r+100bp={6:N2}; P5-ratios terminal sensitivity={7:N2}' -f $m.PvExplicit,$m.PvTerminal,$m.UnflooredEquity,$m.PerShare,$z.PerShare,$lowRate,$highRate,$prefade.PerShare
    'Income and owner cash'
    'P | End | GMV | Revenue | Take | AdjOI(after debt interest) | D&A | SBC | Restruct | General interest | Op profit | Tax | NCI | Common NI | Capex | WC invest | Other reinvest | Net borrow | Owner cash | PV owner cash'
    foreach ($x in $m.Rows) {
        '{0} | {1} | {2:N0} | {3:N1} | {4:P2} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N1} | {18:N1} | {19:N1}' -f $x.Period,$x.EndDate,$x.Gmv,$x.Revenue,$x.TakeRate,$x.ReportedAdjustedOi,$x.Da,$x.Sbc,$x.Restructuring,$x.Interest,$x.OperatingProfit,$x.Tax,$x.NciClaim,$x.CommonNetIncome,$x.Capex,$x.WcInvestment,$x.OtherInvestment,$x.NetBorrowing,$x.OwnerCash,$x.PvOwnerCash
    }
    'Operating balance sheet'
    'P | Gross credit/partner assets | Operating funding allocated | Net credit/partner assets | Fixed assets | Goodwill | Other operating net | Invested capital | General debt | Common invested capital'
    foreach ($x in $m.Rows) {
        '{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1}' -f $x.Period,$x.GrossCreditAssets,$x.OperatingFunding,$x.NetCreditAssets,$x.FixedAssets,$x.Goodwill,$x.OtherOperatingNet,$x.InvestedCapital,$x.Debt,$x.CommonInvestedCapital
    }
    $t10=$m.Rows[-1]; $t9=$m.Rows[-2]
    [decimal]$equityReinvestment=$t10.NetInvestment-$t10.NetBorrowing
    [decimal]$reinvestmentRate=0; [decimal]$impliedReturn=0; [decimal]$marginalReturn=0
    if ($t10.CommonNetIncome -ne 0) { $reinvestmentRate=$equityReinvestment/$t10.CommonNetIncome }
    if ($reinvestmentRate -ne 0) { $impliedReturn=$o.TerminalGrowth/$reinvestmentRate }
    if (($t10.CommonInvestedCapital-$t9.CommonInvestedCapital) -ne 0) { $marginalReturn=($t10.CommonNetIncome-$t9.CommonNetIncome)/($t10.CommonInvestedCapital-$t9.CommonInvestedCapital) }
    'TERMINAL: revenue={0:N1}; adjusted margin={1:P2}; common-NI margin={2:P2}; D&A={3:N1}; capex={4:N1}; WC={5:N1}; other={6:N1}; net investment={7:N1}; net borrowing={8:N1}; owner cash={9:N1}; owner-cash margin={10:P2}; g={11:P2}; equity reinvestment rate={12:P2}; g/reinvestment={13:P2}; P9-P10 marginal common return={14:P2}; opening common IC={15:N1}' -f $t10.Revenue,($t10.ReportedAdjustedOi/$t10.Revenue),($t10.CommonNetIncome/$t10.Revenue),$t10.Da,$t10.Capex,$t10.WcInvestment,$t10.OtherInvestment,$t10.NetInvestment,$t10.NetBorrowing,$t10.OwnerCash,($t10.OwnerCash/$t10.Revenue),$o.TerminalGrowth,$reinvestmentRate,$impliedReturn,$marginalReturn,$t9.CommonInvestedCapital
    ''
}
'O5 Resolution event: pre-event common receipts=0; common recovery=0; unfloored=0; floored=0; per share=0.'
'Probability-weighted scenario value per share: {0:N2}' -f $weightedValue
