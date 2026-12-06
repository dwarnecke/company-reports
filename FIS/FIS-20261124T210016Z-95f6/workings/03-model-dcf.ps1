$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# FIS outcome DCF. All dollars are USD millions except per-share values.
# Inputs are intentionally grouped here so later stages can change and rerun them.

[decimal]$Treasury10Y = 0.0491d       # U.S. Treasury daily par curve, 2026-11-24
[decimal]$EquityRiskPremium = 0.0441d # Damodaran monthly implied ERP, 2026-11-01
[decimal]$BaseDiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$Shares = 517d

# Latest balance sheet and TTM operating inputs (2026-09-30 unless noted).
[decimal]$StartRevenue = 12938d
[decimal]$StartAdjustedEbitda = 5392d
[decimal]$StartCash = 740d
[decimal]$NetPrepaidSaleCash = 85d # $100d disclosed gross floor less 15% judgmental leakage
[decimal]$MinimumCash = ($StartRevenue - $StartAdjustedEbitda) / 12d
[decimal]$EquityInvestments = 196d
[decimal]$WorldpayCvr = 378d
[decimal]$AcquisitionContingentConsideration = 125d
[decimal]$GrossExcessAssets = ($StartCash + $NetPrepaidSaleCash - $MinimumCash) + $EquityInvestments
[decimal]$NetExcessAssets = $GrossExcessAssets - $WorldpayCvr - $AcquisitionContingentConsideration

[decimal]$StartDebt = 20769d
[decimal]$StartBookEquity = 16231d
[decimal]$StartInvestedCapital = $StartDebt + $StartBookEquity - $StartCash
[decimal]$DebtShare = $StartDebt / $StartInvestedCapital

# Opening operating balance sheet, net of cash and financing items.
[decimal]$StartNwc = 547d
[decimal]$StartDeferredContract = 1306d
[decimal]$StartFixedAndIntangible = 10349d # PP&E + software + identifiable intangibles
[decimal]$StartGoodwill = 25002d
[decimal]$StartOtherNetOperatingAssets = $StartInvestedCapital - $StartNwc - $StartDeferredContract - $StartFixedAndIntangible - $StartGoodwill
[decimal]$OtherNetOperatingAssetRatio = $StartOtherNetOperatingAssets / $StartRevenue

# Past ROIC cross-checks and peer benchmark inputs.
[decimal]$TtmOperatingIncome = 2119d
[decimal]$TtmChargesAndImpairments = 836d
[decimal]$TaxForRoic = 0.21d
[decimal]$Dec2025InvestedCapital = 26385d
[decimal]$AverageFISInvestedCapital = ($Dec2025InvestedCapital + $StartInvestedCapital) / 2d
[decimal]$FISReportedRoic = ($TtmOperatingIncome * (1d - $TaxForRoic)) / $AverageFISInvestedCapital
[decimal]$FISPreChargeRoic = (($TtmOperatingIncome + $TtmChargesAndImpairments) * (1d - $TaxForRoic)) / $AverageFISInvestedCapital

[decimal]$JkhyOperatingIncome = 635.033d
[decimal]$JkhyTaxRate = 0.23d
[decimal]$JkhyIc2026 = 40d + 2051.949d - 12.056d
[decimal]$JkhyIc2025 = 0d + 2130.832d - 101.953d
[decimal]$JkhyRoic = ($JkhyOperatingIncome * (1d - $JkhyTaxRate)) / (($JkhyIc2026 + $JkhyIc2025) / 2d)

# FY2026 guidance midpoint and segment bridge. Capital uses the midpoint of its
# stated growth range; Corporate is the 9d actual plus a $60d Q4 run-rate judgment.
[decimal]$Fy2026Revenue = 13475d
[decimal]$Fy2025CapitalRevenue = 3196d
[decimal]$Fy2026CapitalRevenue = $Fy2025CapitalRevenue * 1.0225d
[decimal]$Fy2026CorporateRevenue = 325d
[decimal]$Fy2026BankRevenue = $Fy2026Revenue - $Fy2026CapitalRevenue - $Fy2026CorporateRevenue

[decimal]$BlendFy2026 = 37d / 365d
[decimal]$BlendFy2027 = 328d / 365d
[decimal]$BaseTaxRate = 0.23d
[decimal]$TerminalTaxRate = 0.24d
[decimal]$CapitalSaleLeakage = 0.15d
[decimal]$CapitalSaleTerminalGrowth = 0.03d
[decimal]$CapitalSaleReturnOnCapital = 0.15d
[decimal]$CapitalSaleOperatingMargin = 0.39d
[decimal]$CapitalGoodwillSold = 5065d
[decimal]$CapitalFixedAssetShare = 0.23d
[decimal]$TargetGrossLeverage = 2.8d

function Decimals([object[]]$Items) {
    [decimal[]]$result = @()
    foreach ($item in $Items) { $result += [decimal]$item }
    return $result
}

function Max-Decimal([decimal]$Left, [decimal]$Right) {
    if ($Left -ge $Right) { return $Left }
    return $Right
}

function New-Config {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal]$Fy27BankGrowth, [decimal]$Fy27CapitalGrowth, [decimal]$Fy27CorporateGrowth,
        [decimal[]]$BankGrowth, [decimal[]]$CapitalGrowth, [decimal[]]$CorporateGrowth,
        [decimal[]]$BankEbitdaMargin, [decimal[]]$CapitalEbitdaMargin,
        [decimal[]]$CorporateOverheadRatio, [decimal[]]$SbcRatio, [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio, [decimal[]]$NwcRatio, [decimal[]]$DeferredContractRatio,
        [decimal[]]$CashTransformation, [decimal[]]$InterestRate,
        [decimal]$TerminalGrowth, [decimal]$ReturnOnNewCapital,
        [bool]$CapitalSale, [decimal]$GoodwillImpairment
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        Fy27BankGrowth=$Fy27BankGrowth; Fy27CapitalGrowth=$Fy27CapitalGrowth; Fy27CorporateGrowth=$Fy27CorporateGrowth
        BankGrowth=$BankGrowth; CapitalGrowth=$CapitalGrowth; CorporateGrowth=$CorporateGrowth
        BankEbitdaMargin=$BankEbitdaMargin; CapitalEbitdaMargin=$CapitalEbitdaMargin
        CorporateOverheadRatio=$CorporateOverheadRatio; SbcRatio=$SbcRatio; DaRatio=$DaRatio
        CapexRatio=$CapexRatio; NwcRatio=$NwcRatio; DeferredContractRatio=$DeferredContractRatio
        CashTransformation=$CashTransformation; InterestRate=$InterestRate
        TerminalGrowth=$TerminalGrowth; ReturnOnNewCapital=$ReturnOnNewCapital
        CapitalSale=$CapitalSale; GoodwillImpairment=$GoodwillImpairment
    }
}

$Configs = @(
    (New-Config -Id 'O1' -Name 'Integrated Platform' -Probability 0.30d `
        -Fy27BankGrowth 0.015d -Fy27CapitalGrowth 0.005d -Fy27CorporateGrowth (-0.30d) `
        -BankGrowth (Decimals @(0,0.045,0.050,0.050,0.048,0.045,0.042,0.040,0.038,0.036)) `
        -CapitalGrowth (Decimals @(0,0.050,0.055,0.055,0.050,0.047,0.044,0.041,0.038,0.036)) `
        -CorporateGrowth (Decimals @(0,-0.50,-0.50,-0.50,-0.50,-0.25,0,0,0,0)) `
        -BankEbitdaMargin (Decimals @(0.470,0.480,0.485,0.485,0.480,0.475,0.470,0.468,0.466,0.465)) `
        -CapitalEbitdaMargin (Decimals @(0.530,0.540,0.545,0.545,0.540,0.535,0.530,0.525,0.515,0.510)) `
        -CorporateOverheadRatio (Decimals @(0.065,0.060,0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055)) `
        -SbcRatio (Decimals @(0.015,0.015,0.0145,0.014,0.0135,0.013,0.0125,0.012,0.012,0.012)) `
        -DaRatio (Decimals @(0.185,0.175,0.160,0.145,0.130,0.118,0.108,0.100,0.092,0.086)) `
        -CapexRatio (Decimals @(0.090,0.090,0.090,0.087,0.084,0.082,0.080,0.078,0.076,0.075)) `
        -NwcRatio (Decimals @(0.042,0.041,0.040,0.039,0.038,0.038,0.038,0.038,0.038,0.038)) `
        -DeferredContractRatio (Decimals @(0.100,0.100,0.098,0.096,0.094,0.092,0.090,0.090,0.090,0.090)) `
        -CashTransformation (Decimals @(550,350,200,100,50,50,50,50,50,50)) `
        -InterestRate (Decimals @(0.039,0.040,0.041,0.042,0.043,0.044,0.045,0.045,0.045,0.045)) `
        -TerminalGrowth 0.035d -ReturnOnNewCapital 0.18d -CapitalSale $false -GoodwillImpairment 0d),

    (New-Config -Id 'O2' -Name 'Captive Repair' -Probability 0.40d `
        -Fy27BankGrowth 0.0075d -Fy27CapitalGrowth (-0.005d) -Fy27CorporateGrowth (-0.30d) `
        -BankGrowth (Decimals @(0,0.030,0.038,0.040,0.038,0.036,0.035,0.034,0.032,0.031)) `
        -CapitalGrowth (Decimals @(0,0.035,0.045,0.045,0.042,0.040,0.038,0.036,0.034,0.032)) `
        -CorporateGrowth (Decimals @(0,-0.50,-0.50,-0.50,-0.50,-0.25,0,0,0,0)) `
        -BankEbitdaMargin (Decimals @(0.460,0.455,0.460,0.462,0.460,0.455,0.450,0.448,0.446,0.445)) `
        -CapitalEbitdaMargin (Decimals @(0.520,0.515,0.520,0.520,0.515,0.510,0.505,0.500,0.498,0.495)) `
        -CorporateOverheadRatio (Decimals @(0.070,0.070,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)) `
        -SbcRatio (Decimals @(0.015,0.015,0.0145,0.014,0.0135,0.013,0.0125,0.012,0.012,0.012)) `
        -DaRatio (Decimals @(0.185,0.175,0.160,0.145,0.132,0.120,0.110,0.102,0.094,0.088)) `
        -CapexRatio (Decimals @(0.090,0.090,0.090,0.088,0.086,0.083,0.081,0.079,0.077,0.075)) `
        -NwcRatio (Decimals @(0.042,0.042,0.042,0.041,0.040,0.040,0.040,0.040,0.040,0.040)) `
        -DeferredContractRatio (Decimals @(0.100,0.100,0.100,0.098,0.096,0.094,0.092,0.091,0.090,0.090)) `
        -CashTransformation (Decimals @(600,450,350,250,150,100,75,50,50,50)) `
        -InterestRate (Decimals @(0.039,0.041,0.042,0.043,0.044,0.045,0.046,0.046,0.046,0.046)) `
        -TerminalGrowth 0.030d -ReturnOnNewCapital 0.15d -CapitalSale $false -GoodwillImpairment 0d),

    (New-Config -Id 'O3' -Name 'Modular Erosion' -Probability 0.15d `
        -Fy27BankGrowth (-0.010d) -Fy27CapitalGrowth (-0.020d) -Fy27CorporateGrowth (-0.30d) `
        -BankGrowth (Decimals @(0,-0.015,-0.010,0,0.005,0.010,0.012,0.013,0.014,0.015)) `
        -CapitalGrowth (Decimals @(0,-0.010,-0.005,0.005,0.010,0.012,0.013,0.014,0.015,0.015)) `
        -CorporateGrowth (Decimals @(0,-0.50,-0.50,-0.50,-0.50,-0.25,0,0,0,0)) `
        -BankEbitdaMargin (Decimals @(0.440,0.410,0.380,0.350,0.330,0.320,0.320,0.320,0.320,0.320)) `
        -CapitalEbitdaMargin (Decimals @(0.500,0.470,0.440,0.420,0.410,0.400,0.400,0.400,0.400,0.400)) `
        -CorporateOverheadRatio (Decimals @(0.080,0.085,0.090,0.095,0.095,0.095,0.092,0.090,0.090,0.090)) `
        -SbcRatio (Decimals @(0.015,0.015,0.015,0.015,0.0145,0.014,0.0135,0.013,0.0125,0.012)) `
        -DaRatio (Decimals @(0.185,0.175,0.165,0.150,0.135,0.120,0.110,0.102,0.095,0.090)) `
        -CapexRatio (Decimals @(0.105,0.105,0.105,0.103,0.100,0.098,0.095,0.093,0.091,0.090)) `
        -NwcRatio (Decimals @(0.045,0.048,0.052,0.055,0.058,0.060,0.060,0.060,0.060,0.060)) `
        -DeferredContractRatio (Decimals @(0.102,0.105,0.108,0.110,0.110,0.108,0.105,0.102,0.100,0.100)) `
        -CashTransformation (Decimals @(750,700,650,600,550,500,450,400,350,300)) `
        -InterestRate (Decimals @(0.044,0.048,0.052,0.056,0.060,0.062,0.064,0.065,0.065,0.065)) `
        -TerminalGrowth 0.015d -ReturnOnNewCapital $BaseDiscountRate -CapitalSale $false -GoodwillImpairment 5000d),

    (New-Config -Id 'O4' -Name 'Strategic Separation' -Probability 0.10d `
        -Fy27BankGrowth 0.0075d -Fy27CapitalGrowth (-0.005d) -Fy27CorporateGrowth (-0.30d) `
        -BankGrowth (Decimals @(0,0.035,0.040,0.040,0.038,0.036,0.035,0.034,0.032,0.031)) `
        -CapitalGrowth (Decimals @(0,0,0,0,0,0,0,0,0,0)) `
        -CorporateGrowth (Decimals @(0,-0.50,-0.50,-0.50,-0.50,-0.25,0,0,0,0)) `
        -BankEbitdaMargin (Decimals @(0.460,0.450,0.455,0.457,0.455,0.452,0.450,0.448,0.446,0.445)) `
        -CapitalEbitdaMargin (Decimals @(0.520,0,0,0,0,0,0,0,0,0)) `
        -CorporateOverheadRatio (Decimals @(0.070,0.090,0.085,0.080,0.075,0.072,0.070,0.068,0.066,0.065)) `
        -SbcRatio (Decimals @(0.015,0.015,0.0145,0.014,0.0135,0.013,0.0125,0.012,0.012,0.012)) `
        -DaRatio (Decimals @(0.185,0.170,0.155,0.142,0.130,0.119,0.109,0.101,0.094,0.088)) `
        -CapexRatio (Decimals @(0.090,0.085,0.085,0.083,0.081,0.080,0.079,0.078,0.076,0.075)) `
        -NwcRatio (Decimals @(0.042,0.045,0.044,0.043,0.042,0.041,0.040,0.040,0.040,0.040)) `
        -DeferredContractRatio (Decimals @(0.100,0.100,0.098,0.096,0.094,0.092,0.090,0.090,0.090,0.090)) `
        -CashTransformation (Decimals @(500,350,200,125,100,75,50,50,50,50)) `
        -InterestRate (Decimals @(0.039,0.041,0.042,0.043,0.044,0.045,0.046,0.046,0.046,0.046)) `
        -TerminalGrowth 0.030d -ReturnOnNewCapital 0.15d -CapitalSale $true -GoodwillImpairment 0d)
)

function Get-TaxRate([int]$Period) {
    if ($Period -le 3) { return $BaseTaxRate }
    return $BaseTaxRate + (($TerminalTaxRate - $BaseTaxRate) * [decimal]($Period - 3) / 7d)
}

function Invoke-Dcf {
    param(
        [pscustomobject]$Config,
        [decimal]$DiscountRate = $BaseDiscountRate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$fy27Bank = $Fy2026BankRevenue * (1d + $Config.Fy27BankGrowth)
    [decimal]$fy27Capital = if ($Config.CapitalSale) { $Fy2026CapitalRevenue * (1d + $Config.Fy27CapitalGrowth) } else { $Fy2026CapitalRevenue * (1d + $Config.Fy27CapitalGrowth) }
    [decimal]$fy27Corporate = $Fy2026CorporateRevenue * (1d + $Config.Fy27CorporateGrowth)

    [decimal]$bankRevenue = ($Fy2026BankRevenue * $BlendFy2026) + ($fy27Bank * $BlendFy2027)
    [decimal]$capitalRevenue = ($Fy2026CapitalRevenue * $BlendFy2026) + ($fy27Capital * $BlendFy2027)
    [decimal]$corporateRevenue = ($Fy2026CorporateRevenue * $BlendFy2026) + ($fy27Corporate * $BlendFy2027)

    [decimal]$openingDebt = $StartDebt
    [decimal]$previousNwc = $StartNwc
    [decimal]$previousDeferredContract = $StartDeferredContract
    [decimal]$fixedAssets = $StartFixedAndIntangible
    [decimal]$goodwill = $StartGoodwill
    [decimal]$discountFactor = 1d
    [decimal]$pvOwnerCashFlow = 0d
    [decimal]$saleProceeds = 0d
    [decimal]$saleEnterpriseValue = 0d
    [decimal]$saleDebtRepayment = 0d
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $bankRevenue *= (1d + $Config.BankGrowth[$period - 1])
            if ($Config.CapitalSale) { $capitalRevenue = 0d }
            else { $capitalRevenue *= (1d + $Config.CapitalGrowth[$period - 1]) }
            $corporateRevenue *= (1d + $Config.CorporateGrowth[$period - 1])
        }

        [int]$ratioIndex = $period - 1
        if ($HoldPreFadeRatios -and $period -gt 3) { $ratioIndex = 2 }

        [decimal]$totalRevenue = $bankRevenue + $capitalRevenue + $corporateRevenue
        [decimal]$operatingSegmentRevenue = $bankRevenue + $capitalRevenue
        [decimal]$bankEbitda = $bankRevenue * $Config.BankEbitdaMargin[$ratioIndex]
        [decimal]$capitalEbitda = $capitalRevenue * $Config.CapitalEbitdaMargin[$ratioIndex]
        [decimal]$corporateOverhead = $operatingSegmentRevenue * $Config.CorporateOverheadRatio[$ratioIndex]
        [decimal]$ebitdaAfterSbc = $bankEbitda + $capitalEbitda - $corporateOverhead
        [decimal]$sbc = $totalRevenue * $Config.SbcRatio[$ratioIndex]
        [decimal]$ebitdaBeforeSbc = $ebitdaAfterSbc + $sbc
        [decimal]$da = $totalRevenue * $Config.DaRatio[$ratioIndex]
        [decimal]$ebit = $ebitdaAfterSbc - $da
        [decimal]$interest = $openingDebt * $Config.InterestRate[$period - 1]
        [decimal]$pretax = $ebit - $interest
        [decimal]$taxRate = Get-TaxRate $period
        [decimal]$tax = $pretax * $taxRate
        [decimal]$netIncome = $pretax - $tax

        [decimal]$capex = $totalRevenue * $Config.CapexRatio[$ratioIndex]
        [decimal]$cashFlowNwcEnd = $totalRevenue * $Config.NwcRatio[$ratioIndex]
        [decimal]$cashFlowDeferredEnd = $totalRevenue * $Config.DeferredContractRatio[$period - 1]
        [decimal]$workingCapitalInvestment = $cashFlowNwcEnd - $previousNwc
        [decimal]$deferredContractInvestment = $cashFlowDeferredEnd - $previousDeferredContract
        [decimal]$otherReinvestment = $deferredContractInvestment + $Config.CashTransformation[$period - 1]

        if ($Config.CapitalSale -and $period -eq 1) {
            [decimal]$saleNopatNext = ($capitalRevenue * $CapitalSaleOperatingMargin) * (1d - $TerminalTaxRate) * (1d + $CapitalSaleTerminalGrowth)
            [decimal]$saleNetInvestmentNext = ($CapitalSaleTerminalGrowth / $CapitalSaleReturnOnCapital) * $saleNopatNext
            [decimal]$saleFcffNext = $saleNopatNext - $saleNetInvestmentNext
            $saleEnterpriseValue = $saleFcffNext / ($DiscountRate - $CapitalSaleTerminalGrowth)
            $saleProceeds = $saleEnterpriseValue * (1d - $CapitalSaleLeakage)
            $otherReinvestment -= $saleProceeds
        }

        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $DebtShare * $netInvestment

        if ($Config.CapitalSale -and $period -eq 1) {
            [decimal]$retainedEbitda = ($bankRevenue * $Config.BankEbitdaMargin[$ratioIndex]) - ($bankRevenue * $Config.CorporateOverheadRatio[$ratioIndex])
            [decimal]$targetDebt = $TargetGrossLeverage * $retainedEbitda
            $netBorrowing = $targetDebt - $openingDebt
            $saleDebtRepayment = -$netBorrowing
        }
        if ($NoNewBorrowing -and $netBorrowing -gt 0d) { $netBorrowing = 0d }

        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$endingDebt = Max-Decimal 0d ($openingDebt + $netBorrowing)

        # Roll and balance the operating balance sheet. Equity financing is the
        # residual after debt; cash and non-operating items stay outside it.
        [decimal]$balanceSheetRevenue = $totalRevenue
        [decimal]$balanceSheetNwc = $cashFlowNwcEnd
        [decimal]$balanceSheetDeferred = $cashFlowDeferredEnd
        $fixedAssets = Max-Decimal 0d ($fixedAssets + $capex - $da)
        if ($Config.CapitalSale -and $period -eq 1) {
            [decimal]$retainedRevenue = $bankRevenue + $corporateRevenue
            $balanceSheetRevenue = $retainedRevenue
            $balanceSheetNwc = $retainedRevenue * $Config.NwcRatio[$ratioIndex]
            $balanceSheetDeferred = $retainedRevenue * $Config.DeferredContractRatio[$period - 1]
            $fixedAssets *= (1d - $CapitalFixedAssetShare)
            $goodwill -= $CapitalGoodwillSold
        }
        if ((-not $Config.CapitalSale) -and $period -eq 2 -and $Config.GoodwillImpairment -gt 0d) {
            $goodwill -= $Config.GoodwillImpairment
        }
        [decimal]$otherNetOperatingAssets = $balanceSheetRevenue * $OtherNetOperatingAssetRatio
        [decimal]$investedCapital = $balanceSheetNwc + $balanceSheetDeferred + $fixedAssets + $goodwill + $otherNetOperatingAssets
        [decimal]$equityFinancing = $investedCapital - $endingDebt
        [decimal]$balanceCheck = $investedCapital - $endingDebt - $equityFinancing

        $discountFactor /= (1d + $DiscountRate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvOwnerCashFlow += $pv

        $rows += [pscustomobject]@{
            Period=$period; EndDate=('{0}-11-24' -f (2026 + $period))
            BankRevenue=$bankRevenue; CapitalRevenue=$capitalRevenue; CorporateRevenue=$corporateRevenue; Revenue=$totalRevenue
            EbitdaBeforeSbc=$ebitdaBeforeSbc; Sbc=$sbc; EbitdaAfterSbc=$ebitdaAfterSbc; DA=$da; Ebit=$ebit
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PresentValue=$pv
            Nwc=$balanceSheetNwc; DeferredContract=$balanceSheetDeferred; FixedAssets=$fixedAssets; Goodwill=$goodwill
            OtherNetOperatingAssets=$otherNetOperatingAssets; InvestedCapital=$investedCapital; Debt=$endingDebt
            EquityFinancing=$equityFinancing; BalanceCheck=$balanceCheck
            OperatingMargin=if ($totalRevenue -eq 0d) { 0d } else { $ebit / $totalRevenue }
        }

        $openingDebt = $endingDebt
        $previousNwc = $balanceSheetNwc
        $previousDeferredContract = $balanceSheetDeferred
    }

    $last = $rows[-1]
    [decimal]$terminalR = $Config.ReturnOnNewCapital
    if ($Config.Id -eq 'O3') { $terminalR = $DiscountRate }
    [decimal]$period11Revenue = $last.Revenue * (1d + $Config.TerminalGrowth)
    [decimal]$period11Ebit = $period11Revenue * $last.OperatingMargin
    [decimal]$period11Nopat = $period11Ebit * (1d - $TerminalTaxRate)
    [decimal]$period11Interest = $last.Debt * $Config.InterestRate[9]
    [decimal]$period11Pretax = $period11Ebit - $period11Interest
    [decimal]$period11NetIncome = $period11Pretax * (1d - $TerminalTaxRate)
    [decimal]$period11NetInvestment = ($Config.TerminalGrowth / $terminalR) * $period11Nopat
    [decimal]$period11Borrowing = if ($NoNewBorrowing) { 0d } else { $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $Config.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvOwnerCashFlow + $pvTerminal + $NetExcessAssets
    [decimal]$unflooredPerShare = $unflooredEquityValue / $Shares
    [decimal]$perShare = Max-Decimal 0d $unflooredPerShare

    [pscustomobject]@{
        Config=$Config; Rows=$rows; DiscountRate=$DiscountRate; TerminalR=$terminalR
        Period11Nopat=$period11Nopat; Period11NetInvestment=$period11NetInvestment
        Period11ReinvestmentShare=if ($period11Nopat -eq 0d) { 0d } else { $period11NetInvestment / $period11Nopat }
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue
        PvOwnerCashFlow=$pvOwnerCashFlow; PvTerminal=$pvTerminal
        UnflooredEquityValue=$unflooredEquityValue; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        SaleEnterpriseValue=$saleEnterpriseValue; SaleProceeds=$saleProceeds; SaleDebtRepayment=$saleDebtRepayment
    }
}

# Small known check: at 10%, the two-period factor is 1 / 1.1 / 1.1.
[decimal]$knownDf = 1d
$knownDf /= 1.1d
$knownDf /= 1.1d
[decimal]$knownDifference = $knownDf - 0.8264462809917355371900826446d
if ($knownDifference -lt 0d) { $knownDifference = -$knownDifference }
if ($knownDifference -gt 0.0000000000000000000000000001d) {
    throw "Repeated-multiplication discount-factor check failed: $knownDf"
}

$BaseResults = @{}
$Sensitivity = @{}
foreach ($config in $Configs) {
    $BaseResults[$config.Id] = Invoke-Dcf -Config $config
    $Sensitivity[$config.Id] = [pscustomobject]@{
        Minus100 = Invoke-Dcf -Config $config -DiscountRate ($BaseDiscountRate - 0.01d)
        Plus100 = Invoke-Dcf -Config $config -DiscountRate ($BaseDiscountRate + 0.01d)
        NoBorrow = Invoke-Dcf -Config $config -NoNewBorrowing
        HoldRatios = Invoke-Dcf -Config $config -HoldPreFadeRatios
    }
}

# O5 claimant waterfall: audited balance-sheet amounts with explicit recovery-rate judgments.
[decimal]$O5RecoveredAssets = `
    (($StartCash + $NetPrepaidSaleCash) * 1.00d) + `
    (587d * 1.00d) + (2357d * 0.90d) + (247d * 0.80d) + (1294d * 0.20d) + `
    (1103d * 0.50d) + (25002d * 0.20d) + (4127d * 0.25d) + (5119d * 0.40d) + `
    (1306d * 0.10d) + (1644d * 0.25d) + (196d * 0.50d)
[decimal]$O5OperatingClaims = 2361d + 638d + 939d + 832d + 1462d
[decimal]$O5UnflooredEquity = $O5RecoveredAssets - $O5OperatingClaims - $StartDebt - $WorldpayCvr - $AcquisitionContingentConsideration
[decimal]$O5UnflooredPerShare = $O5UnflooredEquity / $Shares
[decimal]$O5PerShare = Max-Decimal 0d $O5UnflooredPerShare

Write-Output ('KNOWN_CHECK df_10pct_period2={0:N12}' -f $knownDf)
Write-Output ('CONSTANTS r={0:P4}; treasury={1:P2}; erp={2:P2}; shares={3:N3}; gross_excess_assets={4:N3}; net_excess_assets={5:N3}; L={6:P6}' -f $BaseDiscountRate,$Treasury10Y,$EquityRiskPremium,$Shares,$GrossExcessAssets,$NetExcessAssets,$DebtShare)
Write-Output ('ROIC FIS_reported={0:P4}; FIS_precharge_upper={1:P4}; JKHY_FY26={2:P4}' -f $FISReportedRoic,$FISPreChargeRoic,$JkhyRoic)

foreach ($config in $Configs) {
    $result = $BaseResults[$config.Id]
    Write-Output ('OUTCOME {0} {1}; p11_R={2:P2}; p11_reinvestment_share={3:P4}; PV_1_10={4:N3}; PV_TV={5:N3}; unfloored={6:N3}; unfloored_ps={7:N3}; floored_ps={8:N3}' -f `
        $config.Id,$config.Name,$result.TerminalR,$result.Period11ReinvestmentShare,$result.PvOwnerCashFlow,$result.PvTerminal,$result.UnflooredEquityValue,$result.UnflooredPerShare,$result.PerShare)
    if ($config.CapitalSale) {
        Write-Output ('SALE enterprise_value={0:N3}; net_proceeds={1:N3}; debt_repayment={2:N3}' -f $result.SaleEnterpriseValue,$result.SaleProceeds,$result.SaleDebtRepayment)
    }
    $result.Rows | Select-Object Period,EndDate,BankRevenue,CapitalRevenue,CorporateRevenue,Revenue,EbitdaBeforeSbc,Sbc,EbitdaAfterSbc,DA,Ebit,Interest,Pretax,Tax,NetIncome,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,Debt,OperatingMargin,BalanceCheck | Format-Table -AutoSize | Out-String -Width 400 | Write-Output
    $result.Rows | Select-Object Period,Nwc,DeferredContract,FixedAssets,Goodwill,OtherNetOperatingAssets,InvestedCapital,Debt,EquityFinancing,BalanceCheck | Format-Table -AutoSize | Out-String -Width 300 | Write-Output
    $sens = $Sensitivity[$config.Id]
    Write-Output ('SENSITIVITY {0}; minus100={1:N3}; plus100={2:N3}; no_borrow={3:N3}; hold_ratios={4:N3}' -f $config.Id,$sens.Minus100.PerShare,$sens.Plus100.PerShare,$sens.NoBorrow.PerShare,$sens.HoldRatios.PerShare)
}

Write-Output ('OUTCOME O5 Financial Restructuring; recovered_assets={0:N3}; operating_claims={1:N3}; debt_and_nonop_claims={2:N3}; unfloored={3:N3}; unfloored_ps={4:N3}; floored_ps={5:N3}' -f `
    $O5RecoveredAssets,$O5OperatingClaims,($StartDebt+$WorldpayCvr+$AcquisitionContingentConsideration),$O5UnflooredEquity,$O5UnflooredPerShare,$O5PerShare)

[decimal]$ProbabilitySum = 0d
[decimal]$WeightedPerShare = 0d
foreach ($config in $Configs) {
    $ProbabilitySum += $config.Probability
    $WeightedPerShare += $config.Probability * $BaseResults[$config.Id].PerShare
}
$ProbabilitySum += 0.05d
$WeightedPerShare += 0.05d * $O5PerShare
Write-Output ('WEIGHTED probability_sum={0:N2}; weighted_per_share={1:N3}' -f $ProbabilitySum,$WeightedPerShare)


