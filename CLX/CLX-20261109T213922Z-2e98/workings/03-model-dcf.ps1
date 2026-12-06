# CLX model-stage DCF
# Valuation date: 2026-11-09
# Units: USD millions except per-share data, ratios, and dates.
# All key arithmetic uses [decimal]. [math] is used only for display/CAGR tests.

$valuationDate = [datetime]'2026-11-09'
$treasury10Y = [decimal]'0.0486'       # 2026-11-06, US Treasury nominal 10-year par yield
$impliedErp = [decimal]'0.0441'        # 2026-11-01, Damodaran TTM adjusted-payout implied ERP
$r = $treasury10Y + $impliedErp
$shares = [decimal]'121.555396'
$excessAssets = [decimal]34

# Latest reported balance sheet, 2026-09-30.
$openingDebt = [decimal]5158
$openingTotalEquityIncludingNci = [decimal]121
$openingInvestedCapital = $openingDebt + $openingTotalEquityIncludingNci - $excessAssets
$L = $openingDebt / $openingInvestedCapital
$openingCashTotal = [decimal]184
$openingNwc = [decimal]58              # AR 745 + inventory 774 + prepaid 228 - AP/accruals 1689
$openingPpe = [decimal]1482
$openingIntangibles = [decimal]1581    # trademarks 988 + other intangibles 593
$openingGoodwill = [decimal]1944
$openingOtherNoa = $openingInvestedCapital - $openingNwc - $openingPpe - $openingIntangibles - $openingGoodwill

# TTM segment starting points: FY26 + Q1 FY27 - Q1 FY26.
$startingSegments = [ordered]@{
    HW = [decimal]3050
    HH = [decimal]1848
    LS = [decimal]1161
    IN = [decimal]1141
}

$probabilities = [ordered]@{
    HYG = [decimal]'0.23'
    RES = [decimal]'0.45'
    GOJ = [decimal]'0.15'
    ERO = [decimal]'0.15'
    FIN = [decimal]'0.02'
}

function DecArray([string]$values) {
    return @($values.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function BoolArray([string]$values) {
    return @($values.Split(',') | ForEach-Object { [int]$_.Trim() })
}

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [array]$HwGrowth,
        [array]$HhGrowth,
        [array]$LsGrowth,
        [array]$InGrowth,
        [array]$GrossMargin,
        [array]$EbitMargin,
        [array]$DaPct,
        [array]$CapexPct,
        [array]$NwcPct,
        [array]$OtherPct,
        [array]$TaxRate,
        [array]$InterestRate,
        [array]$HouseholdMargin,
        [array]$CoreShareLoss,
        [array]$CategoryGap,
        [array]$Synergy,
        [array]$ProGrowth,
        [array]$GoodwillImpairment,
        [array]$IntangibleImpairment,
        [decimal]$TerminalGrowth,
        [decimal]$TerminalGrossMargin,
        [decimal]$TerminalEbitMargin,
        [decimal]$TerminalDaPct,
        [decimal]$TerminalCapexPct,
        [decimal]$TerminalNwcPct,
        [decimal]$TerminalOtherPct,
        [decimal]$TerminalTaxRate,
        [decimal]$TerminalInterestRate,
        [int]$DefaultPeriod
    )
    return [ordered]@{
        Id = $Id; Name = $Name
        HwGrowth = $HwGrowth; HhGrowth = $HhGrowth; LsGrowth = $LsGrowth; InGrowth = $InGrowth
        GrossMargin = $GrossMargin; EbitMargin = $EbitMargin; DaPct = $DaPct; CapexPct = $CapexPct
        NwcPct = $NwcPct; OtherPct = $OtherPct; TaxRate = $TaxRate; InterestRate = $InterestRate
        HouseholdMargin = $HouseholdMargin; CoreShareLoss = $CoreShareLoss; CategoryGap = $CategoryGap
        Synergy = $Synergy; ProGrowth = $ProGrowth
        GoodwillImpairment = $GoodwillImpairment; IntangibleImpairment = $IntangibleImpairment
        TerminalGrowth = $TerminalGrowth; TerminalGrossMargin = $TerminalGrossMargin
        TerminalEbitMargin = $TerminalEbitMargin; TerminalDaPct = $TerminalDaPct
        TerminalCapexPct = $TerminalCapexPct; TerminalNwcPct = $TerminalNwcPct
        TerminalOtherPct = $TerminalOtherPct; TerminalTaxRate = $TerminalTaxRate
        TerminalInterestRate = $TerminalInterestRate; DefaultPeriod = $DefaultPeriod
    }
}

$tenTax = DecArray '0.23,0.23,0.23,0.23,0.23,0.23,0.23,0.23,0.23,0.23'
$zeroImpair = DecArray '0,0,0,0,0,0,0,0,0,0'

$outcomes = [ordered]@{}
$outcomes.HYG = New-Outcome -Id HYG -Name 'ProCare platform' `
    -HwGrowth (DecArray '0.13,0.06,0.055,0.05,0.045,0.04,0.037,0.034,0.031,0.028') `
    -HhGrowth (DecArray '0.02,0.025,0.03,0.03,0.028,0.026,0.024,0.022,0.021,0.02') `
    -LsGrowth (DecArray '0.025,0.03,0.032,0.032,0.03,0.028,0.026,0.024,0.022,0.02') `
    -InGrowth (DecArray '0.035,0.04,0.04,0.038,0.035,0.032,0.03,0.028,0.026,0.025') `
    -GrossMargin (DecArray '0.418,0.425,0.432,0.438,0.442,0.444,0.445,0.445,0.444,0.44') `
    -EbitMargin (DecArray '0.15,0.16,0.168,0.175,0.18,0.182,0.183,0.182,0.18,0.175') `
    -DaPct (DecArray '0.039,0.038,0.037,0.036,0.035,0.034,0.033,0.0325,0.032,0.032') `
    -CapexPct (DecArray '0.03,0.03,0.031,0.032,0.033,0.034,0.035,0.036,0.037,0.038') `
    -NwcPct (DecArray '0.01,0.012,0.013,0.014,0.015,0.015,0.015,0.015,0.015,0.015') `
    -OtherPct (DecArray '0.003,0.003,0.0035,0.004,0.0045,0.005,0.0055,0.006,0.0065,0.007') `
    -TaxRate $tenTax `
    -InterestRate (DecArray '0.041,0.043,0.047,0.05,0.052,0.053,0.054,0.055,0.055,0.055') `
    -HouseholdMargin (DecArray '0.09,0.11,0.13,0.145,0.155,0.16,0.162,0.163,0.163,0.16') `
    -CoreShareLoss (BoolArray '0,0,0,0,0,0,0,0,0,0') `
    -CategoryGap (DecArray '0,0.002,0.004,0.005,0.005,0.005,0.004,0.003,0.002,0.002') `
    -Synergy (DecArray '20,45,50,55,55,55,55,55,55,55') `
    -ProGrowth (DecArray '0.04,0.05,0.05,0.045,0.04,0.038,0.035,0.033,0.031,0.03') `
    -GoodwillImpairment $zeroImpair -IntangibleImpairment $zeroImpair `
    -TerminalGrowth ([decimal]'0.025') -TerminalGrossMargin ([decimal]'0.44') `
    -TerminalEbitMargin ([decimal]'0.175') -TerminalDaPct ([decimal]'0.032') `
    -TerminalCapexPct ([decimal]'0.038') -TerminalNwcPct ([decimal]'0.015') `
    -TerminalOtherPct ([decimal]'0.007') -TerminalTaxRate ([decimal]'0.23') `
    -TerminalInterestRate ([decimal]'0.055') -DefaultPeriod 0

$outcomes.RES = New-Outcome -Id RES -Name 'Branded resilience' `
    -HwGrowth (DecArray '0.10,0.025,0.025,0.024,0.023,0.022,0.021,0.02,0.019,0.018') `
    -HhGrowth (DecArray '0.01,0.018,0.02,0.02,0.019,0.018,0.017,0.016,0.015,0.014') `
    -LsGrowth (DecArray '0.015,0.022,0.024,0.024,0.022,0.02,0.019,0.018,0.017,0.016') `
    -InGrowth (DecArray '0.025,0.03,0.03,0.028,0.026,0.024,0.022,0.02,0.019,0.018') `
    -GrossMargin (DecArray '0.415,0.418,0.421,0.424,0.426,0.427,0.426,0.425,0.423,0.421') `
    -EbitMargin (DecArray '0.145,0.15,0.154,0.157,0.159,0.16,0.159,0.158,0.157,0.155') `
    -DaPct (DecArray '0.039,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.0315,0.031') `
    -CapexPct (DecArray '0.03,0.03,0.031,0.032,0.033,0.034,0.035,0.036,0.0365,0.037') `
    -NwcPct (DecArray '0.009,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01') `
    -OtherPct (DecArray '0.002,0.002,0.0025,0.003,0.0035,0.004,0.0045,0.005,0.0052,0.0055') `
    -TaxRate $tenTax `
    -InterestRate (DecArray '0.043,0.046,0.05,0.053,0.055,0.056,0.057,0.058,0.058,0.058') `
    -HouseholdMargin (DecArray '0.08,0.095,0.11,0.12,0.125,0.13,0.13,0.13,0.128,0.125') `
    -CoreShareLoss (BoolArray '1,0,0,0,0,0,0,0,0,0') `
    -CategoryGap (DecArray '-0.005,0,0.001,0.001,0.001,0.001,0,0,0,0') `
    -Synergy (DecArray '20,45,50,50,50,50,50,50,50,50') `
    -ProGrowth (DecArray '0.02,0.025,0.02,0.02,0.02,0.02,0.02,0.018,0.018,0.018') `
    -GoodwillImpairment $zeroImpair -IntangibleImpairment $zeroImpair `
    -TerminalGrowth ([decimal]'0.02') -TerminalGrossMargin ([decimal]'0.421') `
    -TerminalEbitMargin ([decimal]'0.155') -TerminalDaPct ([decimal]'0.031') `
    -TerminalCapexPct ([decimal]'0.037') -TerminalNwcPct ([decimal]'0.01') `
    -TerminalOtherPct ([decimal]'0.0055') -TerminalTaxRate ([decimal]'0.23') `
    -TerminalInterestRate ([decimal]'0.058') -DefaultPeriod 0

$outcomes.GOJ = New-Outcome -Id GOJ -Name 'GOJO overhang' `
    -HwGrowth (DecArray '0.08,-0.01,-0.02,0,0.005,0.01,0.012,0.014,0.015,0.015') `
    -HhGrowth (DecArray '0.005,0.01,0.012,0.014,0.015,0.015,0.015,0.015,0.015,0.015') `
    -LsGrowth (DecArray '0.01,0.015,0.018,0.018,0.018,0.017,0.017,0.016,0.016,0.015') `
    -InGrowth (DecArray '0.02,0.025,0.025,0.023,0.022,0.02,0.019,0.018,0.017,0.016') `
    -GrossMargin (DecArray '0.408,0.398,0.392,0.395,0.398,0.4,0.4,0.398,0.396,0.394') `
    -EbitMargin (DecArray '0.135,0.123,0.115,0.12,0.125,0.128,0.13,0.13,0.129,0.128') `
    -DaPct (DecArray '0.04,0.04,0.039,0.038,0.037,0.036,0.035,0.034,0.033,0.032') `
    -CapexPct (DecArray '0.027,0.026,0.026,0.027,0.028,0.029,0.03,0.032,0.034,0.036') `
    -NwcPct (DecArray '0.007,0.006,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005') `
    -OtherPct (DecArray '0.001,0.001,0.001,0.0015,0.002,0.003,0.004,0.005,0.0065,0.008') `
    -TaxRate $tenTax `
    -InterestRate (DecArray '0.05,0.055,0.06,0.062,0.064,0.065,0.066,0.067,0.068,0.068') `
    -HouseholdMargin (DecArray '0.075,0.08,0.085,0.09,0.095,0.1,0.102,0.103,0.103,0.102') `
    -CoreShareLoss (BoolArray '0,0,0,0,0,0,0,0,0,0') `
    -CategoryGap (DecArray '0,0,0,0,0,0,0,0,0,0') `
    -Synergy (DecArray '10,20,25,30,30,30,30,30,30,30') `
    -ProGrowth (DecArray '-0.02,-0.03,-0.02,0,0.005,0.01,0.012,0.014,0.015,0.015') `
    -GoodwillImpairment (DecArray '0,0,600,0,0,0,0,0,0,0') `
    -IntangibleImpairment (DecArray '0,0,300,0,0,0,0,0,0,0') `
    -TerminalGrowth ([decimal]'0.015') -TerminalGrossMargin ([decimal]'0.394') `
    -TerminalEbitMargin ([decimal]'0.128') -TerminalDaPct ([decimal]'0.032') `
    -TerminalCapexPct ([decimal]'0.036') -TerminalNwcPct ([decimal]'0.005') `
    -TerminalOtherPct ([decimal]'0.008') -TerminalTaxRate ([decimal]'0.23') `
    -TerminalInterestRate ([decimal]'0.068') -DefaultPeriod 0

$outcomes.ERO = New-Outcome -Id ERO -Name 'Brand erosion' `
    -HwGrowth (DecArray '0.08,-0.01,-0.015,-0.015,-0.01,-0.005,0,0.002,0.003,0.004') `
    -HhGrowth (DecArray '-0.02,-0.03,-0.03,-0.025,-0.02,-0.015,-0.01,-0.005,0,0.002') `
    -LsGrowth (DecArray '-0.01,-0.02,-0.02,-0.018,-0.015,-0.01,-0.005,0,0.002,0.003') `
    -InGrowth (DecArray '0.01,0.005,0,-0.005,-0.005,0,0.002,0.003,0.004,0.005') `
    -GrossMargin (DecArray '0.398,0.385,0.375,0.365,0.358,0.352,0.348,0.345,0.342,0.34') `
    -EbitMargin (DecArray '0.12,0.105,0.095,0.087,0.08,0.075,0.072,0.07,0.068,0.067') `
    -DaPct (DecArray '0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.03,0.03') `
    -CapexPct (DecArray '0.025,0.024,0.024,0.024,0.025,0.026,0.027,0.029,0.031,0.032') `
    -NwcPct (DecArray '0.005,0.004,0.003,0.002,0.001,0,0,0,0,0') `
    -OtherPct (DecArray '0.001,0.001,0.001,0.001,0.001,0.001,0.0012,0.0014,0.0016,0.0018') `
    -TaxRate $tenTax `
    -InterestRate (DecArray '0.055,0.06,0.065,0.068,0.07,0.072,0.073,0.074,0.075,0.075') `
    -HouseholdMargin (DecArray '0.06,0.05,0.04,0.035,0.03,0.025,0.02,0.02,0.02,0.02') `
    -CoreShareLoss (BoolArray '1,1,1,1,1,1,1,1,1,1') `
    -CategoryGap (DecArray '-0.012,-0.015,-0.018,-0.018,-0.016,-0.015,-0.014,-0.013,-0.012,-0.012') `
    -Synergy (DecArray '20,45,50,50,50,50,50,50,50,50') `
    -ProGrowth (DecArray '0.03,0.035,0.035,0.032,0.03,0.028,0.025,0.022,0.02,0.02') `
    -GoodwillImpairment $zeroImpair `
    -IntangibleImpairment (DecArray '0,0,0,200,0,0,0,0,0,0') `
    -TerminalGrowth ([decimal]'0.005') -TerminalGrossMargin ([decimal]'0.34') `
    -TerminalEbitMargin ([decimal]'0.067') -TerminalDaPct ([decimal]'0.03') `
    -TerminalCapexPct ([decimal]'0.032') -TerminalNwcPct ([decimal]'0') `
    -TerminalOtherPct ([decimal]'0.0018') -TerminalTaxRate ([decimal]'0.23') `
    -TerminalInterestRate ([decimal]'0.075') -DefaultPeriod 0

$outcomes.FIN = New-Outcome -Id FIN -Name 'Financing break' `
    -HwGrowth (DecArray '0,-0.08,-0.15,0,0,0,0,0,0,0') `
    -HhGrowth (DecArray '-0.05,-0.12,-0.2,0,0,0,0,0,0,0') `
    -LsGrowth (DecArray '-0.04,-0.1,-0.18,0,0,0,0,0,0,0') `
    -InGrowth (DecArray '-0.03,-0.08,-0.15,0,0,0,0,0,0,0') `
    -GrossMargin (DecArray '0.38,0.34,0.3,0,0,0,0,0,0,0') `
    -EbitMargin (DecArray '0.09,0.04,-0.02,0,0,0,0,0,0,0') `
    -DaPct (DecArray '0.038,0.037,0.035,0,0,0,0,0,0,0') `
    -CapexPct (DecArray '0.022,0.015,0.01,0,0,0,0,0,0,0') `
    -NwcPct (DecArray '0.003,0,-0.01,0,0,0,0,0,0,0') `
    -OtherPct (DecArray '0,0,0,0,0,0,0,0,0,0') `
    -TaxRate $tenTax `
    -InterestRate (DecArray '0.07,0.09,0.12,0,0,0,0,0,0,0') `
    -HouseholdMargin (DecArray '0.04,0,-0.05,0,0,0,0,0,0,0') `
    -CoreShareLoss (BoolArray '1,1,1,0,0,0,0,0,0,0') `
    -CategoryGap (DecArray '-0.02,-0.04,-0.08,0,0,0,0,0,0,0') `
    -Synergy (DecArray '0,0,0,0,0,0,0,0,0,0') `
    -ProGrowth (DecArray '-0.05,-0.1,-0.2,0,0,0,0,0,0,0') `
    -GoodwillImpairment (DecArray '0,500,1000,0,0,0,0,0,0,0') `
    -IntangibleImpairment (DecArray '0,300,700,0,0,0,0,0,0,0') `
    -TerminalGrowth ([decimal]0) -TerminalGrossMargin ([decimal]0) `
    -TerminalEbitMargin ([decimal]0) -TerminalDaPct ([decimal]0) `
    -TerminalCapexPct ([decimal]0) -TerminalNwcPct ([decimal]0) `
    -TerminalOtherPct ([decimal]0) -TerminalTaxRate ([decimal]'0.23') `
    -TerminalInterestRate ([decimal]0) -DefaultPeriod 3

function Get-ProThreeYearCagr {
    param([array]$Growth, [int]$Index)
    if ($Index -lt 2) { return [decimal]0 }
    $factor = [decimal]1
    for ($j = $Index - 2; $j -le $Index; $j++) { $factor *= ([decimal]1 + $Growth[$j]) }
    return [decimal]([math]::Pow([double]$factor, (1.0 / 3.0)) - 1.0)
}

function Invoke-Forecast {
    param(
        [System.Collections.IDictionary]$Outcome,
        [decimal]$DiscountRate,
        [switch]$ForceZeroBorrowing,
        [switch]$HoldPreFade
    )
    $segment = [ordered]@{ HW = $startingSegments.HW; HH = $startingSegments.HH; LS = $startingSegments.LS; IN = $startingSegments.IN }
    $debt = $openingDebt
    $nwc = $openingNwc
    $ppe = $openingPpe
    $intangibles = $openingIntangibles
    $goodwill = $openingGoodwill
    $otherNoa = $openingOtherNoa
    $cumGojoImpairment = [decimal]0
    $discountFactor = [decimal]1
    $pvOwnerCash = [decimal]0
    $rows = @()
    $previousRevenue = $startingSegments.HW + $startingSegments.HH + $startingSegments.LS + $startingSegments.IN
    $previousNopat = [decimal]0
    $defaulted = $false

    for ($t = 1; $t -le 10; $t++) {
        $i = $t - 1
        $useIndex = $i
        if ($HoldPreFade -and $t -ge 6) { $useIndex = 4 }
        if ($Outcome.DefaultPeriod -gt 0 -and $t -gt $Outcome.DefaultPeriod) {
            $defaulted = $true
        }

        if ($defaulted) {
            $discountFactor *= ([decimal]1 + $DiscountRate)
            $rows += [pscustomobject]@{ Period=$t; EndDate=$valuationDate.AddYears($t); HW=0; HH=0; LS=0; IN=0; Revenue=0; RevenueGrowth=0; GrossMargin=0; GrossProfit=0; EbitMargin=0; EBIT=0; SBC=0; Interest=0; EBT=0; Tax=0; NCI=0; NetIncome=0; DA=0; Capex=0; NWC=0; WCInvestment=0; OtherReinvestment=0; NetInvestment=0; NetBorrowing=0; OwnerCash=0; OperatingOwnerCash=0; DebtEnd=$debt; PPE=$ppe; Intangibles=$intangibles; Goodwill=$goodwill; OtherNOA=$otherNoa; InvestedCapital=($nwc+$ppe+$intangibles+$goodwill+$otherNoa); EBITDA=0; NetLeverage=999; HouseholdMargin=0; CoreShareLoss=1; CategoryGap=-1; Synergy=0; ProGrowth=0; Pro3YCagr=0; CumGojoImpairment=$cumGojoImpairment; CoreErosionYear=1; FinancingEvent=1; DiscountFactor=$discountFactor; PV=0; NOPAT=0 }
            continue
        }

        $segment.HW *= ([decimal]1 + $Outcome.HwGrowth[$useIndex])
        $segment.HH *= ([decimal]1 + $Outcome.HhGrowth[$useIndex])
        $segment.LS *= ([decimal]1 + $Outcome.LsGrowth[$useIndex])
        $segment.IN *= ([decimal]1 + $Outcome.InGrowth[$useIndex])
        $revenue = $segment.HW + $segment.HH + $segment.LS + $segment.IN
        $revenueGrowth = ($revenue / $previousRevenue) - [decimal]1
        $grossMargin = $Outcome.GrossMargin[$useIndex]
        $ebitMargin = $Outcome.EbitMargin[$useIndex]
        $grossProfit = $revenue * $grossMargin
        $ebit = $revenue * $ebitMargin
        $sbc = $revenue * [decimal]'0.007'
        $da = $revenue * $Outcome.DaPct[$useIndex]
        $capex = $revenue * $Outcome.CapexPct[$useIndex]
        $interest = $debt * $Outcome.InterestRate[$useIndex]
        $ebt = $ebit - $interest
        $tax = [decimal]0
        if ($ebt -gt 0) { $tax = $ebt * $Outcome.TaxRate[$useIndex] }
        $nci = [decimal]0
        if ($ebt -gt 0) { $nci = $revenue * [decimal]'0.0015' }
        $netIncome = $ebt - $tax - $nci
        $targetNwc = $revenue * $Outcome.NwcPct[$useIndex]
        $wcInvestment = $targetNwc - $nwc
        $otherReinvestment = $revenue * $Outcome.OtherPct[$useIndex]
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $financingShare = $L
        if ($ForceZeroBorrowing) { $netBorrowing = [decimal]0 }
        if ($ForceZeroBorrowing) { $financingShare = [decimal]0 }
        $operatingOwnerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        $ownerCash = $operatingOwnerCash + $netBorrowing
        $debtEnd = $debt + $netBorrowing
        if ($debtEnd -lt 0) { $debtEnd = [decimal]0 }

        $depreciation = $da * [decimal]'0.65'
        $amortization = $da - $depreciation
        $ppe = $ppe + $capex - $depreciation
        $intangibles = $intangibles + $otherReinvestment - $amortization - $Outcome.IntangibleImpairment[$i]
        if ($intangibles -lt 0) { $intangibles = [decimal]0 }
        $goodwill -= $Outcome.GoodwillImpairment[$i]
        if ($goodwill -lt 0) { $goodwill = [decimal]0 }
        $cumGojoImpairment += $Outcome.GoodwillImpairment[$i] + $Outcome.IntangibleImpairment[$i]
        $nwc = $targetNwc
        $investedCapital = $nwc + $ppe + $intangibles + $goodwill + $otherNoa
        $ebitda = $ebit + $da
        $netLeverage = [decimal]999
        if ($ebitda -gt 0) { $netLeverage = ($debtEnd - $openingCashTotal) / $ebitda }
        $nopat = $ebit * ([decimal]1 - $Outcome.TaxRate[$useIndex])
        $pro3y = Get-ProThreeYearCagr -Growth $Outcome.ProGrowth -Index $i

        $testShare = [int]($Outcome.CoreShareLoss[$i] -eq 1 -or $Outcome.CategoryGap[$i] -le [decimal]'-0.01')
        $testMargin = [int]($grossMargin -lt [decimal]'0.40' -and $Outcome.HouseholdMargin[$i] -lt [decimal]'0.10')
        $operatingOcfMargin = $operatingOwnerCash / $revenue
        $testCash = [int]($operatingOcfMargin -lt [decimal]'0.06')
        $coreErosionYear = [int](($testShare + $testMargin + $testCash) -ge 2)
        $financingEvent = [int]($Outcome.DefaultPeriod -gt 0 -and $t -ge $Outcome.DefaultPeriod)

        $discountFactor *= ([decimal]1 + $DiscountRate)
        $pv = $ownerCash / $discountFactor
        $pvOwnerCash += $pv
        $rows += [pscustomobject]@{
            Period=$t; EndDate=$valuationDate.AddYears($t); HW=$segment.HW; HH=$segment.HH; LS=$segment.LS; IN=$segment.IN
            Revenue=$revenue; RevenueGrowth=$revenueGrowth; GrossMargin=$grossMargin; GrossProfit=$grossProfit
            EbitMargin=$ebitMargin; EBIT=$ebit; SBC=$sbc; Interest=$interest; EBT=$ebt; Tax=$tax; NCI=$nci; NetIncome=$netIncome
            DA=$da; Capex=$capex; NWC=$nwc; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OperatingOwnerCash=$operatingOwnerCash
            FinancingShare=$financingShare
            DebtEnd=$debtEnd; PPE=$ppe; Intangibles=$intangibles; Goodwill=$goodwill; OtherNOA=$otherNoa; InvestedCapital=$investedCapital
            EBITDA=$ebitda; NetLeverage=$netLeverage; HouseholdMargin=$Outcome.HouseholdMargin[$i]
            CoreShareLoss=$Outcome.CoreShareLoss[$i]; CategoryGap=$Outcome.CategoryGap[$i]; Synergy=$Outcome.Synergy[$i]
            ProGrowth=$Outcome.ProGrowth[$i]; Pro3YCagr=$pro3y; CumGojoImpairment=$cumGojoImpairment
            CoreErosionYear=$coreErosionYear; FinancingEvent=$financingEvent; DiscountFactor=$discountFactor; PV=$pv; NOPAT=$nopat
        }
        $previousRevenue = $revenue
        $previousNopat = $nopat
        $debt = $debtEnd
    }

    $terminalValue = [decimal]0
    $terminalPv = [decimal]0
    $terminal = $null
    if ($Outcome.DefaultPeriod -eq 0) {
        $last = $rows[-1]
        $termGrowth = $Outcome.TerminalGrowth
        $termGrossMargin = $Outcome.TerminalGrossMargin
        $termEbitMargin = $Outcome.TerminalEbitMargin
        $termDaPct = $Outcome.TerminalDaPct
        $termCapexPct = $Outcome.TerminalCapexPct
        $termNwcPct = $Outcome.TerminalNwcPct
        $termOtherPct = $Outcome.TerminalOtherPct
        $termTaxRate = $Outcome.TerminalTaxRate
        $termInterestRate = $Outcome.TerminalInterestRate
        if ($HoldPreFade) {
            $termGrowth = $last.RevenueGrowth
            $termGrossMargin = $Outcome.GrossMargin[4]
            $termEbitMargin = $Outcome.EbitMargin[4]
            $termDaPct = $Outcome.DaPct[4]
            $termCapexPct = $Outcome.CapexPct[4]
            $termNwcPct = $Outcome.NwcPct[4]
            $termOtherPct = $Outcome.OtherPct[4]
            $termTaxRate = $Outcome.TaxRate[4]
            $termInterestRate = $Outcome.InterestRate[4]
        }
        $termRevenue = $last.Revenue * ([decimal]1 + $termGrowth)
        $termEbit = $termRevenue * $termEbitMargin
        $termDa = $termRevenue * $termDaPct
        $termCapex = $termRevenue * $termCapexPct
        $termInterest = $last.DebtEnd * $termInterestRate
        $termEbt = $termEbit - $termInterest
        $termTax = [decimal]0
        if ($termEbt -gt 0) { $termTax = $termEbt * $termTaxRate }
        $termNci = [decimal]0
        if ($termEbt -gt 0) { $termNci = $termRevenue * [decimal]'0.0015' }
        $termNi = $termEbt - $termTax - $termNci
        $termNwc = $termRevenue * $termNwcPct
        $termWcInv = $termNwc - $last.NWC
        $termOther = $termRevenue * $termOtherPct
        $termNetInvestment = $termCapex - $termDa + $termWcInv + $termOther
        $termNetBorrowing = $last.FinancingShare * $termNetInvestment
        if ($ForceZeroBorrowing) { $termNetBorrowing = [decimal]0 }
        $termOperatingOwnerCash = $termNi + $termDa - $termCapex - $termWcInv - $termOther
        $termOwnerCash = $termOperatingOwnerCash + $termNetBorrowing
        $terminalValue = $termOwnerCash / ($DiscountRate - $termGrowth)
        $terminalPv = $terminalValue / $rows[-1].DiscountFactor
        $termNopat = $termEbit * ([decimal]1 - $termTaxRate)
        $reinvestmentRate = [decimal]0
        $impliedRonc = [decimal]0
        $bsIncrementalReturn = [decimal]0
        if ($termNopat -ne 0) { $reinvestmentRate = $termNetInvestment / $termNopat }
        if ($reinvestmentRate -ne 0) { $impliedRonc = $termGrowth / $reinvestmentRate }
        if ($termNetInvestment -ne 0) { $bsIncrementalReturn = ($termNopat - $last.NOPAT) / $termNetInvestment }
        $termPpe = $last.PPE + $termCapex - ($termDa * [decimal]'0.65')
        $termIntang = $last.Intangibles + $termOther - ($termDa * [decimal]'0.35')
        $termIc = $termNwc + $termPpe + $termIntang + $last.Goodwill + $last.OtherNOA
        $overallRoic = [decimal]0
        if ($last.InvestedCapital -ne 0) { $overallRoic = $termNopat / $last.InvestedCapital }
        $terminal = [pscustomobject]@{
            Revenue=$termRevenue; Growth=$termGrowth; GrossMargin=$termGrossMargin; EbitMargin=$termEbitMargin
            EBIT=$termEbit; NOPAT=$termNopat; Interest=$termInterest; NetIncome=$termNi; DA=$termDa; Capex=$termCapex
            NWC=$termNwc; WCInvestment=$termWcInv; OtherReinvestment=$termOther; NetInvestment=$termNetInvestment
            NetBorrowing=$termNetBorrowing; FinancingShare=$last.FinancingShare; OwnerCash=$termOwnerCash; ReinvestmentRate=$reinvestmentRate
            ImpliedRONC=$impliedRonc; BalanceSheetIncrementalReturn=$bsIncrementalReturn; OverallROIC=$overallRoic
            InvestedCapital=$termIc; TerminalValue=$terminalValue; PV=$terminalPv
        }
    }

    $unflooredEquityValue = $pvOwnerCash + $terminalPv + $excessAssets
    $equityValue = $unflooredEquityValue
    if ($equityValue -lt 0) { $equityValue = [decimal]0 }
    $perShare = $equityValue / $shares
    $unflooredPerShare = $unflooredEquityValue / $shares
    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Rows=$rows; Terminal=$terminal; PVOwnerCash=$pvOwnerCash
        PVTerminal=$terminalPv; UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue
        PerShare=$perShare; UnflooredPerShare=$unflooredPerShare; Rate=$DiscountRate
    }
}

function Fmt([decimal]$number, [int]$digits = 1) { return $number.ToString("N$digits") }
function Pct([decimal]$number, [int]$digits = 1) { return ($number * [decimal]100).ToString("N$digits") + '%' }

Write-Output ("Known decimal test: 2 + 3 = {0}" -f ([decimal]2 + [decimal]3))
Write-Output ("r = {0} + {1} = {2}" -f $treasury10Y, $impliedErp, $r)
Write-Output ("Invested capital = debt {0} + total equity incl NCI {1} - excess assets {2} = {3}" -f $openingDebt, $openingTotalEquityIncludingNci, $excessAssets, $openingInvestedCapital)
Write-Output ("L = {0} / {1} = {2:P6}" -f $openingDebt, $openingInvestedCapital, $L)
Write-Output ("Opening operating balance components: NWC {0}; PP&E {1}; intangibles {2}; goodwill {3}; other NOA {4}; total {5}" -f $openingNwc, $openingPpe, $openingIntangibles, $openingGoodwill, $openingOtherNoa, ($openingNwc+$openingPpe+$openingIntangibles+$openingGoodwill+$openingOtherNoa))
Write-Output ""

$results = [ordered]@{}
$weighted = [decimal]0
foreach ($id in $outcomes.Keys) {
    $base = Invoke-Forecast -Outcome $outcomes[$id] -DiscountRate $r
    $zeroBorrow = Invoke-Forecast -Outcome $outcomes[$id] -DiscountRate $r -ForceZeroBorrowing
    $lowRate = Invoke-Forecast -Outcome $outcomes[$id] -DiscountRate ($r - [decimal]'0.01')
    $highRate = Invoke-Forecast -Outcome $outcomes[$id] -DiscountRate ($r + [decimal]'0.01')
    $preFade = Invoke-Forecast -Outcome $outcomes[$id] -DiscountRate $r -HoldPreFade
    $results[$id] = [pscustomobject]@{ Base=$base; ZeroBorrow=$zeroBorrow; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade }
    $weighted += $probabilities[$id] * $base.PerShare

    Write-Output ("===== {0}: {1} =====" -f $id, $outcomes[$id].Name)
    Write-Output "P|End|HW|HH|LS|IN|Revenue|Growth|GM|EBITm|EBIT|Interest|Tax|NI common|D&A|Capex|WC inv|Other reinv|Net borrow|Owner cash|Debt end"
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1:yyyy-MM-dd}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}" -f $row.Period,$row.EndDate,(Fmt $row.HW),(Fmt $row.HH),(Fmt $row.LS),(Fmt $row.IN),(Fmt $row.Revenue),(Pct $row.RevenueGrowth),(Pct $row.GrossMargin),(Pct $row.EbitMargin),(Fmt $row.EBIT),(Fmt $row.Interest),(Fmt $row.Tax),(Fmt $row.NetIncome),(Fmt $row.DA),(Fmt $row.Capex),(Fmt $row.WCInvestment),(Fmt $row.OtherReinvestment),(Fmt $row.NetBorrowing),(Fmt $row.OwnerCash),(Fmt $row.DebtEnd))
    }
    Write-Output "P|NWC|PP&E|Intangibles|Goodwill|Other NOA|Invested capital|EBITDA|Net leverage|Financing share|Op owner cash margin|SBC"
    foreach ($row in $base.Rows) {
        $opMargin = [decimal]0
        if ($row.Revenue -ne 0) { $opMargin = $row.OperatingOwnerCash / $row.Revenue }
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}" -f $row.Period,(Fmt $row.NWC),(Fmt $row.PPE),(Fmt $row.Intangibles),(Fmt $row.Goodwill),(Fmt $row.OtherNOA),(Fmt $row.InvestedCapital),(Fmt $row.EBITDA),(Fmt $row.NetLeverage 2),(Pct $row.FinancingShare 1),(Pct $opMargin),(Fmt $row.SBC))
    }
    Write-Output "P|Core share loss|Category gap|GM<40 & HH<10|OpOCF<6|Erosion year|Synergy|Pro growth|Pro 3Y CAGR|Cum GOJO impairment|Financing event"
    foreach ($row in $base.Rows) {
        $marginTest = [int]($row.GrossMargin -lt [decimal]'0.40' -and $row.HouseholdMargin -lt [decimal]'0.10')
        $cashTest = [int]($row.Revenue -eq 0 -or ($row.OperatingOwnerCash / $row.Revenue) -lt [decimal]'0.06')
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}" -f $row.Period,$row.CoreShareLoss,(Pct $row.CategoryGap),$marginTest,$cashTest,$row.CoreErosionYear,(Fmt $row.Synergy),(Pct $row.ProGrowth),(Pct $row.Pro3YCagr),(Fmt $row.CumGojoImpairment),$row.FinancingEvent)
    }
    if ($null -ne $base.Terminal) {
        $tm = $base.Terminal
        Write-Output ("Terminal: revenue {0}; growth {1}; EBIT margin {2}; NI {3}; D&A {4}; capex {5}; WC inv {6}; other {7}; net investment {8}; net borrowing {9}; owner cash {10}; TV {11}; PV TV {12}" -f (Fmt $tm.Revenue),(Pct $tm.Growth),(Pct $tm.EbitMargin),(Fmt $tm.NetIncome),(Fmt $tm.DA),(Fmt $tm.Capex),(Fmt $tm.WCInvestment),(Fmt $tm.OtherReinvestment),(Fmt $tm.NetInvestment),(Fmt $tm.NetBorrowing),(Fmt $tm.OwnerCash),(Fmt $tm.TerminalValue),(Fmt $tm.PV))
        Write-Output ("Terminal reinvestment rate {0}; implied RONC {1}; balance-sheet incremental return {2}; overall ROIC {3}; terminal IC {4}" -f (Pct $tm.ReinvestmentRate 2),(Pct $tm.ImpliedRONC 2),(Pct $tm.BalanceSheetIncrementalReturn 2),(Pct $tm.OverallROIC 2),(Fmt $tm.InvestedCapital))
    }
    Write-Output ("Value: PV OCF {0}; PV terminal {1}; excess assets {2}; unfloored equity {3}; per share {4}; zero-borrow per share {5}; r-100bp {6}; r+100bp {7}; P5-ratios-held {8}" -f (Fmt $base.PVOwnerCash),(Fmt $base.PVTerminal),(Fmt $excessAssets),(Fmt $base.UnflooredEquityValue),(Fmt $base.PerShare 2),(Fmt $zeroBorrow.PerShare 2),(Fmt $lowRate.PerShare 2),(Fmt $highRate.PerShare 2),(Fmt $preFade.PerShare 2))
    Write-Output ""
}

Write-Output ("Probability-weighted scenario value per share: {0}" -f (Fmt $weighted 2))
Write-Output ("Probability sum: {0}" -f (($probabilities.Values | Measure-Object -Sum).Sum))
