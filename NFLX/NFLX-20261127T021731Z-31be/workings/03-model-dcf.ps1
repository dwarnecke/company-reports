# Netflix outcome DCF. All monetary inputs and outputs are USD millions unless stated.
# Inputs are deliberately grouped before calculation code.

$valuationDate = '2026-11-26'
$treasuryDate = '2026-11-25'
$treasury10Y = [decimal]'0.0485'
$erpDate = '2026-11-01'
$equityRiskPremium = [decimal]'0.0441'
$baseDiscountRate = $treasury10Y + $equityRiskPremium
$shares = [decimal]'4195.127'

$reportedCash = [decimal]'8194.275'
$shortTermInvestments = [decimal]'28.678'
$reportedDebt = [decimal]'15132.394'
$novemberDebtMaturity = [decimal]'1000.000'
$adjustedCash = $reportedCash - $novemberDebtMaturity
$adjustedDebt = $reportedDebt - $novemberDebtMaturity
$fy2026Revenue = [decimal]'51100.000'
$minimumCashRatio = [decimal]'0.0500'
$openingMinimumCash = $fy2026Revenue * $minimumCashRatio
$excessAssets = $adjustedCash + $shortTermInvestments - $openingMinimumCash

# September 30, 2026 operating balance sheet, with cash and debt adjusted only for
# the known November 15 note maturity. Other balances are held because no later
# balance sheet is available.
$openingOCA = [decimal]'4999.384'
$openingContentAssets = [decimal]'34605.477'
$openingPPE = [decimal]'2560.619'
$openingONCA = [decimal]'8293.521'
$openingContentLiabilities = [decimal]'5608.103'
$openingAP = [decimal]'860.098'
$openingAccrued = [decimal]'3301.264'
$openingDeferredRevenue = [decimal]'1779.633'
$openingONCL = [decimal]'2714.209'
$openingOperatingEquity = $openingMinimumCash + $openingOCA + $openingContentAssets + $openingPPE + $openingONCA - $openingContentLiabilities - $openingAP - $openingAccrued - $openingDeferredRevenue - $openingONCL - $adjustedDebt
$openingInvestedCapital = $adjustedDebt + $openingOperatingEquity
$debtShare = $adjustedDebt / $openingInvestedCapital

# Period 1 contains the 35 days from the valuation date to calendar year-end and
# the first 330 days of 2027. Q4 regional allocation uses reported Q3 regional mix.
$remaining2026Days = [decimal]'35'
$q4Days = [decimal]'92'
$daysFrom2027 = [decimal]'330'
$daysIn2027 = [decimal]'365'
$q4RevenueGuidance = [decimal]'13442.000'
$q3UCAN = [decimal]'5628.215'
$q3EMEA = [decimal]'4106.572'
$q3LATAM = [decimal]'1602.603'
$q3APAC = [decimal]'1536.786'
$q3Total = $q3UCAN + $q3EMEA + $q3LATAM + $q3APAC
$q4UCAN = $q4RevenueGuidance * $q3UCAN / $q3Total
$q4EMEA = $q4RevenueGuidance * $q3EMEA / $q3Total
$q4LATAM = $q4RevenueGuidance * $q3LATAM / $q3Total
$q4APAC = $q4RevenueGuidance * $q3APAC / $q3Total
$nineMonthUCAN = [decimal]'16305.180'
$nineMonthEMEA = [decimal]'12138.506'
$nineMonthLATAM = [decimal]'4683.951'
$nineMonthAPAC = [decimal]'4556.234'
$fy2026UCAN = $nineMonthUCAN + $q4UCAN
$fy2026EMEA = $nineMonthEMEA + $q4EMEA
$fy2026LATAM = $nineMonthLATAM + $q4LATAM
$fy2026APAC = $nineMonthAPAC + $q4APAC

$baseTaxRates = [decimal[]]@('0.170','0.175','0.180','0.185','0.190','0.190','0.190','0.190','0.190','0.190')
$sbcRatios = [decimal[]]@('0.011','0.011','0.011','0.011','0.011','0.011','0.011','0.011','0.011','0.011')

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Core Compounds'; Probability=[decimal]'0.45'; G=[decimal]'0.035'; R=[decimal]'0.1800'; HasMoat=$true; InterestRate=[decimal]'0.0525'
        FY27Growth=[decimal[]]@('0.080','0.100','0.120','0.130')
        UCANGrowth=[decimal[]]@('0','0.075','0.070','0.065','0.060','0.055','0.050','0.045','0.040','0.035')
        EMEAGrowth=[decimal[]]@('0','0.090','0.085','0.080','0.070','0.065','0.060','0.055','0.050','0.045')
        LATAMGrowth=[decimal[]]@('0','0.100','0.095','0.090','0.080','0.075','0.070','0.065','0.060','0.050')
        APACGrowth=[decimal[]]@('0','0.110','0.105','0.100','0.090','0.085','0.080','0.075','0.070','0.060')
        ContentAmort=[decimal[]]@('0.340','0.337','0.334','0.331','0.328','0.326','0.324','0.322','0.321','0.320')
        OtherCOR=[decimal[]]@('0.140','0.139','0.138','0.137','0.136','0.136','0.136','0.137','0.138','0.138')
        Marketing=[decimal[]]@('0.071','0.069','0.068','0.067','0.066','0.065','0.065','0.065','0.065','0.065')
        Tech=[decimal[]]@('0.080','0.079','0.078','0.077','0.076','0.075','0.074','0.073','0.072','0.070')
        GA=[decimal[]]@('0.041','0.040','0.039','0.038','0.037','0.036','0.035','0.035','0.035','0.035')
        # Periods 6-10 include a linear convergence of cash content/product
        # reinvestment to the terminal g/R reinvestment requirement.
        CashContent=[decimal[]]@('0.370','0.360','0.355','0.350','0.345','0.348310','0.354620','0.359931','0.366241','0.371551')
        Capex=[decimal[]]@('0.0190','0.0185','0.0180','0.0175','0.0170','0.0165','0.0160','0.0155','0.0150','0.0150')
        OtherDA=[decimal[]]@('0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080')
        CashRatio=[decimal[]]@('0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050')
        OCARatio=[decimal[]]@('0.095','0.092','0.090','0.088','0.086','0.085','0.084','0.083','0.082','0.080')
        ContentLiabRatio=[decimal[]]@('0.110','0.108','0.106','0.104','0.103','0.102','0.101','0.100','0.100','0.100')
        APRatio=[decimal[]]@('0.0173','0.0172','0.0171','0.0170','0.0170','0.0170','0.0170','0.0170','0.0170','0.0170')
        AccruedRatio=[decimal[]]@('0.065','0.064','0.063','0.062','0.061','0.061','0.060','0.060','0.060','0.060')
        DeferredRatio=[decimal[]]@('0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035')
        ONCARatio=[decimal[]]@('0.165','0.162','0.160','0.158','0.156','0.154','0.153','0.152','0.151','0.150')
        ONCLRatio=[decimal[]]@('0.054','0.053','0.052','0.052','0.051','0.051','0.050','0.050','0.050','0.050')
    },
    [pscustomobject]@{
        Id='O2'; Name='Ad Flywheel'; Probability=[decimal]'0.15'; G=[decimal]'0.040'; R=[decimal]'0.1800'; HasMoat=$true; InterestRate=[decimal]'0.0525'
        FY27Growth=[decimal[]]@('0.100','0.130','0.150','0.160')
        UCANGrowth=[decimal[]]@('0','0.110','0.100','0.090','0.080','0.070','0.060','0.055','0.050','0.045')
        EMEAGrowth=[decimal[]]@('0','0.130','0.120','0.110','0.100','0.090','0.080','0.070','0.060','0.050')
        LATAMGrowth=[decimal[]]@('0','0.140','0.130','0.120','0.110','0.100','0.090','0.080','0.070','0.055')
        APACGrowth=[decimal[]]@('0','0.150','0.140','0.130','0.120','0.110','0.100','0.090','0.075','0.060')
        ContentAmort=[decimal[]]@('0.335','0.330','0.325','0.320','0.315','0.310','0.305','0.301','0.298','0.295')
        OtherCOR=[decimal[]]@('0.142','0.142','0.141','0.141','0.140','0.140','0.140','0.140','0.140','0.140')
        Marketing=[decimal[]]@('0.075','0.073','0.070','0.068','0.066','0.064','0.063','0.062','0.061','0.060')
        Tech=[decimal[]]@('0.085','0.083','0.081','0.079','0.077','0.075','0.074','0.073','0.071','0.070')
        GA=[decimal[]]@('0.041','0.040','0.039','0.038','0.037','0.036','0.035','0.035','0.035','0.035')
        CashContent=[decimal[]]@('0.380','0.375','0.370','0.365','0.360','0.358835','0.357670','0.358504','0.358339','0.359174')
        Capex=[decimal[]]@('0.0210','0.0210','0.0205','0.0200','0.0195','0.0190','0.0185','0.0180','0.0170','0.0160')
        OtherDA=[decimal[]]@('0.0085','0.0085','0.0085','0.0085','0.0085','0.0085','0.0085','0.0085','0.0085','0.0085')
        CashRatio=[decimal[]]@('0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050')
        OCARatio=[decimal[]]@('0.098','0.097','0.096','0.095','0.094','0.093','0.092','0.091','0.090','0.090')
        ContentLiabRatio=[decimal[]]@('0.110','0.109','0.108','0.107','0.106','0.105','0.104','0.103','0.102','0.102')
        APRatio=[decimal[]]@('0.0173','0.0173','0.0173','0.0173','0.0173','0.0173','0.0173','0.0173','0.0173','0.0173')
        AccruedRatio=[decimal[]]@('0.065','0.065','0.064','0.064','0.063','0.063','0.062','0.062','0.061','0.061')
        DeferredRatio=[decimal[]]@('0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035')
        ONCARatio=[decimal[]]@('0.170','0.168','0.166','0.164','0.162','0.160','0.158','0.156','0.153','0.150')
        ONCLRatio=[decimal[]]@('0.054','0.054','0.053','0.053','0.052','0.052','0.051','0.051','0.050','0.050')
    },
    [pscustomobject]@{
        Id='O3'; Name='Attention Ceiling'; Probability=[decimal]'0.25'; G=[decimal]'0.025'; R=[decimal]'0.1400'; HasMoat=$true; InterestRate=[decimal]'0.0525'
        FY27Growth=[decimal[]]@('0.040','0.060','0.070','0.080')
        UCANGrowth=[decimal[]]@('0','0.040','0.035','0.032','0.030','0.028','0.025','0.023','0.021','0.020')
        EMEAGrowth=[decimal[]]@('0','0.055','0.050','0.045','0.040','0.036','0.033','0.030','0.027','0.025')
        LATAMGrowth=[decimal[]]@('0','0.060','0.055','0.050','0.045','0.040','0.037','0.034','0.032','0.030')
        APACGrowth=[decimal[]]@('0','0.070','0.065','0.060','0.055','0.050','0.045','0.042','0.038','0.035')
        ContentAmort=[decimal[]]@('0.350','0.348','0.347','0.346','0.345','0.345','0.346','0.347','0.349','0.350')
        OtherCOR=[decimal[]]@('0.140','0.139','0.139','0.139','0.139','0.139','0.139','0.140','0.140','0.140')
        Marketing=[decimal[]]@('0.071','0.070','0.069','0.068','0.068','0.068','0.069','0.069','0.070','0.070')
        Tech=[decimal[]]@('0.080','0.079','0.078','0.078','0.078','0.078','0.079','0.079','0.080','0.080')
        GA=[decimal[]]@('0.044','0.043','0.042','0.041','0.041','0.041','0.042','0.043','0.044','0.045')
        CashContent=[decimal[]]@('0.375','0.370','0.365','0.362','0.360','0.364746','0.370492','0.376237','0.381983','0.388729')
        Capex=[decimal[]]@('0.0180','0.0175','0.0170','0.0165','0.0160','0.0155','0.0150','0.0145','0.0140','0.0140')
        OtherDA=[decimal[]]@('0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080')
        CashRatio=[decimal[]]@('0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050')
        OCARatio=[decimal[]]@('0.095','0.093','0.091','0.090','0.089','0.088','0.087','0.086','0.085','0.085')
        ContentLiabRatio=[decimal[]]@('0.110','0.109','0.108','0.107','0.106','0.105','0.104','0.103','0.102','0.102')
        APRatio=[decimal[]]@('0.0173','0.0173','0.0173','0.0173','0.0173','0.0173','0.0173','0.0173','0.0173','0.0173')
        AccruedRatio=[decimal[]]@('0.065','0.064','0.063','0.063','0.062','0.062','0.062','0.062','0.062','0.062')
        DeferredRatio=[decimal[]]@('0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035')
        ONCARatio=[decimal[]]@('0.165','0.162','0.160','0.158','0.157','0.156','0.155','0.154','0.153','0.152')
        ONCLRatio=[decimal[]]@('0.054','0.053','0.052','0.052','0.052','0.052','0.052','0.052','0.052','0.052')
    },
    [pscustomobject]@{
        Id='O4'; Name='Moat Erosion'; Probability=[decimal]'0.10'; G=[decimal]'0.015'; R=$baseDiscountRate; HasMoat=$false; InterestRate=[decimal]'0.0650'
        FY27Growth=[decimal[]]@('-0.020','0.000','0.010','0.020')
        UCANGrowth=[decimal[]]@('0','-0.030','-0.020','-0.010','0.000','0.005','0.008','0.010','0.010','0.010')
        EMEAGrowth=[decimal[]]@('0','-0.020','-0.010','0.000','0.005','0.010','0.012','0.014','0.015','0.015')
        LATAMGrowth=[decimal[]]@('0','-0.010','0.000','0.005','0.010','0.015','0.017','0.018','0.020','0.020')
        APACGrowth=[decimal[]]@('0','0.000','0.005','0.010','0.015','0.018','0.020','0.022','0.025','0.025')
        ContentAmort=[decimal[]]@('0.360','0.370','0.380','0.390','0.400','0.405','0.405','0.400','0.400','0.400')
        OtherCOR=[decimal[]]@('0.145','0.150','0.152','0.153','0.154','0.155','0.155','0.154','0.153','0.152')
        Marketing=[decimal[]]@('0.075','0.080','0.085','0.090','0.090','0.090','0.090','0.090','0.088','0.087')
        Tech=[decimal[]]@('0.080','0.085','0.087','0.087','0.086','0.085','0.085','0.084','0.083','0.082')
        GA=[decimal[]]@('0.040','0.045','0.050','0.055','0.055','0.055','0.055','0.052','0.050','0.049')
        CashContent=[decimal[]]@('0.360','0.320','0.300','0.300','0.320','0.343754','0.367509','0.391263','0.410017','0.423772')
        Capex=[decimal[]]@('0.0150','0.0140','0.0130','0.0120','0.0110','0.0110','0.0110','0.0115','0.0120','0.0120')
        OtherDA=[decimal[]]@('0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080')
        CashRatio=[decimal[]]@('0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055')
        OCARatio=[decimal[]]@('0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100')
        ContentLiabRatio=[decimal[]]@('0.120','0.125','0.130','0.130','0.125','0.120','0.115','0.110','0.108','0.105')
        APRatio=[decimal[]]@('0.018','0.019','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020')
        AccruedRatio=[decimal[]]@('0.070','0.072','0.074','0.075','0.075','0.075','0.074','0.073','0.072','0.070')
        DeferredRatio=[decimal[]]@('0.035','0.034','0.033','0.032','0.031','0.030','0.030','0.030','0.030','0.030')
        ONCARatio=[decimal[]]@('0.170','0.170','0.168','0.165','0.162','0.160','0.158','0.156','0.154','0.152')
        ONCLRatio=[decimal[]]@('0.060','0.062','0.064','0.065','0.065','0.064','0.063','0.062','0.061','0.060')
    }
)

function Get-PeriodOneRegionRevenue {
    param([decimal]$FY26Region, [decimal]$Q4Region, [decimal]$FY27Growth)
    $fy27 = $FY26Region * ([decimal]1 + $FY27Growth)
    return ($Q4Region * $remaining2026Days / $q4Days) + ($fy27 * $daysFrom2027 / $daysIn2027)
}

function Get-ArrayValue {
    param($Outcome, [string]$Property, [int]$Index, [bool]$HoldPreFade)
    $useIndex = $Index
    if ($HoldPreFade -and $Index -ge 5 -and $Property -in @('ContentAmort','OtherCOR','Marketing','Tech','GA','Capex','OtherDA','CashRatio','OCARatio','APRatio','AccruedRatio','DeferredRatio')) {
        $useIndex = 4
    }
    return [decimal]$Outcome.$Property[$useIndex]
}

function Invoke-OutcomeModel {
    param(
        $Outcome,
        [decimal]$DiscountRate,
        [bool]$AllowNewBorrowing = $true,
        [bool]$HoldPreFade = $false
    )

    $ucan = Get-PeriodOneRegionRevenue $fy2026UCAN $q4UCAN $Outcome.FY27Growth[0]
    $emea = Get-PeriodOneRegionRevenue $fy2026EMEA $q4EMEA $Outcome.FY27Growth[1]
    $latam = Get-PeriodOneRegionRevenue $fy2026LATAM $q4LATAM $Outcome.FY27Growth[2]
    $apac = Get-PeriodOneRegionRevenue $fy2026APAC $q4APAC $Outcome.FY27Growth[3]

    $openCash = $openingMinimumCash
    $openOCA = $openingOCA
    $openContentAssets = $openingContentAssets
    $openPPE = $openingPPE
    $openONCA = $openingONCA
    $openContentLiab = $openingContentLiabilities
    $openAP = $openingAP
    $openAccrued = $openingAccrued
    $openDeferred = $openingDeferredRevenue
    $openONCL = $openingONCL
    $openDebt = $adjustedDebt

    $rows = @()
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $ucan = $ucan * ([decimal]1 + [decimal]$Outcome.UCANGrowth[$i])
            $emea = $emea * ([decimal]1 + [decimal]$Outcome.EMEAGrowth[$i])
            $latam = $latam * ([decimal]1 + [decimal]$Outcome.LATAMGrowth[$i])
            $apac = $apac * ([decimal]1 + [decimal]$Outcome.APACGrowth[$i])
        }
        $revenue = $ucan + $emea + $latam + $apac
        $contentAmortRatio = Get-ArrayValue $Outcome 'ContentAmort' $i $HoldPreFade
        $otherCORRatio = Get-ArrayValue $Outcome 'OtherCOR' $i $HoldPreFade
        $marketingRatio = Get-ArrayValue $Outcome 'Marketing' $i $HoldPreFade
        $techRatio = Get-ArrayValue $Outcome 'Tech' $i $HoldPreFade
        $gaRatio = Get-ArrayValue $Outcome 'GA' $i $HoldPreFade
        $operatingMargin = [decimal]1 - $contentAmortRatio - $otherCORRatio - $marketingRatio - $techRatio - $gaRatio
        $ebit = $revenue * $operatingMargin
        $contentAmort = $revenue * $contentAmortRatio
        $otherDA = $revenue * (Get-ArrayValue $Outcome 'OtherDA' $i $HoldPreFade)
        $totalDA = $contentAmort + $otherDA
        $capex = $revenue * (Get-ArrayValue $Outcome 'Capex' $i $HoldPreFade)
        $cashContent = $revenue * [decimal]$Outcome.CashContent[$i]
        $sbc = $revenue * $sbcRatios[$i]

        $endCash = $revenue * (Get-ArrayValue $Outcome 'CashRatio' $i $HoldPreFade)
        $endOCA = $revenue * (Get-ArrayValue $Outcome 'OCARatio' $i $HoldPreFade)
        $endContentLiab = $revenue * [decimal]$Outcome.ContentLiabRatio[$i]
        $contentAdditions = $cashContent + ($endContentLiab - $openContentLiab)
        $endContentAssets = $openContentAssets + $contentAdditions - $contentAmort
        $endPPE = $openPPE + $capex - $otherDA
        $endAP = $revenue * (Get-ArrayValue $Outcome 'APRatio' $i $HoldPreFade)
        $endAccrued = $revenue * (Get-ArrayValue $Outcome 'AccruedRatio' $i $HoldPreFade)
        $endDeferred = $revenue * (Get-ArrayValue $Outcome 'DeferredRatio' $i $HoldPreFade)
        $endONCA = $revenue * [decimal]$Outcome.ONCARatio[$i]
        $endONCL = $revenue * [decimal]$Outcome.ONCLRatio[$i]

        $workingCapitalInvestment = ($endCash + $endOCA - $endAP - $endAccrued - $endDeferred) - ($openCash + $openOCA - $openAP - $openAccrued - $openDeferred)
        $otherNoncurrentInvestment = ($endONCA - $endONCL) - ($openONCA - $openONCL)
        $otherReinvestment = $cashContent + $otherNoncurrentInvestment
        $netInvestment = $capex - $totalDA + $workingCapitalInvestment + $otherReinvestment
        $proposedNetBorrowing = $debtShare * $netInvestment
        # The sensitivity forbids new borrowing, not contractual repayment.
        # Preserve debt paydown when net investment is negative.
        $netBorrowing = [decimal]0
        if ($AllowNewBorrowing -or $proposedNetBorrowing -lt [decimal]0) {
            $netBorrowing = $proposedNetBorrowing
        }
        $endDebt = $openDebt + $netBorrowing

        $interestExpense = $openDebt * [decimal]$Outcome.InterestRate
        $pretaxIncome = $ebit - $interestExpense
        $taxRate = $baseTaxRates[$i]
        $taxExpense = [decimal]0
        if ($pretaxIncome -gt 0) { $taxExpense = $pretaxIncome * $taxRate }
        $netIncome = $pretaxIncome - $taxExpense
        $ownerCashFlow = $netIncome + $totalDA - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $endOperatingAssets = $endCash + $endOCA + $endContentAssets + $endPPE + $endONCA
        $endOperatingLiabilities = $endContentLiab + $endAP + $endAccrued + $endDeferred + $endONCL
        $endEquity = $endOperatingAssets - $endOperatingLiabilities - $endDebt
        $balanceCheck = $endOperatingAssets - $endOperatingLiabilities - $endDebt - $endEquity
        $investedCapital = $endDebt + $endEquity

        $discountFactor = $discountFactor * ([decimal]1 + $DiscountRate)
        $pvOwnerCashFlow = $ownerCashFlow / $discountFactor
        $pvExplicit += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period=$i+1; UCAN=$ucan; EMEA=$emea; LATAM=$latam; APAC=$apac; Revenue=$revenue
            OperatingMargin=$operatingMargin; EBIT=$ebit; Interest=$interestExpense; Tax=$taxExpense; NetIncome=$netIncome
            SBC=$sbc; DandA=$totalDA; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; Debt=$endDebt; OperatingAssets=$endOperatingAssets
            OperatingLiabilities=$endOperatingLiabilities; Equity=$endEquity; InvestedCapital=$investedCapital
            MinimumCash=$endCash; OCA=$endOCA; ContentAssets=$endContentAssets; PPE=$endPPE; ONCA=$endONCA
            ContentLiabilities=$endContentLiab; AP=$endAP; Accrued=$endAccrued; DeferredRevenue=$endDeferred; ONCL=$endONCL
            BalanceCheck=$balanceCheck; DiscountFactor=$discountFactor; PVOwnerCashFlow=$pvOwnerCashFlow
        }

        $openCash = $endCash; $openOCA = $endOCA; $openContentAssets = $endContentAssets; $openPPE = $endPPE
        $openONCA = $endONCA; $openContentLiab = $endContentLiab; $openAP = $endAP; $openAccrued = $endAccrued
        $openDeferred = $endDeferred; $openONCL = $endONCL; $openDebt = $endDebt
    }

    $last = $rows[-1]
    $period11Revenue = [decimal]$last.Revenue * ([decimal]1 + [decimal]$Outcome.G)
    $period10Margin = [decimal]$last.OperatingMargin
    $period11EBIT = $period11Revenue * $period10Margin
    $period11TaxRate = $baseTaxRates[9]
    $period11NOPAT = $period11EBIT * ([decimal]1 - $period11TaxRate)
    $terminalR = [decimal]$Outcome.R
    if (-not $Outcome.HasMoat) { $terminalR = $DiscountRate }
    $period11NetInvestment = ([decimal]$Outcome.G / $terminalR) * $period11NOPAT
    $period11NetBorrowing = [decimal]0
    $terminalDebtShare = [decimal]0
    if ($AllowNewBorrowing) { $terminalDebtShare = $debtShare; $period11NetBorrowing = $debtShare * $period11NetInvestment }
    $period11Interest = [decimal]$last.Debt * [decimal]$Outcome.InterestRate
    $period11Pretax = $period11EBIT - $period11Interest
    $period11Tax = [decimal]0
    if ($period11Pretax -gt 0) { $period11Tax = $period11Pretax * $period11TaxRate }
    $period11NetIncome = $period11Pretax - $period11Tax
    $period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    $terminalValue = $period11OwnerCashFlow / ($DiscountRate - [decimal]$Outcome.G)
    $pvTerminal = $terminalValue / [decimal]$last.DiscountFactor
    $equityValue = $pvExplicit + $pvTerminal + $excessAssets
    $unflooredPerShare = $equityValue / $shares
    $perShare = $unflooredPerShare
    if ($perShare -lt 0) { $perShare = [decimal]0 }

    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$rows; DiscountRate=$DiscountRate
        G=$Outcome.G; R=$terminalR; Period11NOPAT=$period11NOPAT; Period11NetInvestment=$period11NetInvestment
        TerminalReinvestmentShare=($period11NetInvestment / $period11NOPAT); PVExplicit=$pvExplicit
        PVTerminal=$pvTerminal; ExcessAssets=$excessAssets; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

# Past normalized return on invested capital benchmark.
$revenue2024 = [decimal]'39000.966'
$revenue2025 = [decimal]'45183.036'
$debt2024 = [decimal]'15582.804'
$debt2025 = [decimal]'14462.836'
$equity2024 = [decimal]'24743.567'
$equity2025 = [decimal]'26615.488'
$cashAndInvestments2024 = [decimal]'9583.739'
$cashAndInvestments2025 = [decimal]'9062.359'
$investedCapital2024 = $debt2024 + $equity2024 - ($cashAndInvestments2024 - $minimumCashRatio * $revenue2024)
$investedCapital2025 = $debt2025 + $equity2025 - ($cashAndInvestments2025 - $minimumCashRatio * $revenue2025)
$averageInvestedCapital2025 = ($investedCapital2024 + $investedCapital2025) / [decimal]2
$normalizedEBIT2025 = [decimal]'13326.603' + [decimal]'619.000'
$normalizedTaxRate = [decimal]'0.190'
$normalizedNOPAT2025 = $normalizedEBIT2025 * ([decimal]1 - $normalizedTaxRate)
$normalizedROIC2025 = $normalizedNOPAT2025 / $averageInvestedCapital2025

$baseResults = @()
$sensitivityResults = @()
foreach ($outcome in $outcomes) {
    $base = Invoke-OutcomeModel $outcome $baseDiscountRate $true $false
    $minus = Invoke-OutcomeModel $outcome ($baseDiscountRate - [decimal]'0.0100') $true $false
    $plus = Invoke-OutcomeModel $outcome ($baseDiscountRate + [decimal]'0.0100') $true $false
    $noBorrow = Invoke-OutcomeModel $outcome $baseDiscountRate $false $false
    $preFade = Invoke-OutcomeModel $outcome $baseDiscountRate $true $true
    $baseResults += $base
    $sensitivityResults += [pscustomobject]@{Id=$outcome.Id; Minus100bp=$minus.PerShare; Plus100bp=$plus.PerShare; NoNewBorrowing=$noBorrow.PerShare; PreFadeRatios=$preFade.PerShare}
}

# O5 liquidation-style recovery. Off-balance-sheet executory content commitments
# are not assigned a recovery claim here; including rejection damages would only
# reduce the common residual further.
$recoveryCash = $adjustedCash + $shortTermInvestments
$recoveryReceivables = [decimal]'2060.374' * [decimal]'0.85'
$recoveryOtherCurrent = ($openingOCA - [decimal]'2060.374') * [decimal]'0.40'
$recoveryContent = $openingContentAssets * [decimal]'0.25'
$recoveryPPE = $openingPPE * [decimal]'0.50'
$recoveryOtherNoncurrent = $openingONCA * [decimal]'0.30'
$grossRecoveryAssets = $recoveryCash + $recoveryReceivables + $recoveryOtherCurrent + $recoveryContent + $recoveryPPE + $recoveryOtherNoncurrent
$restructuringCosts = $grossRecoveryAssets * [decimal]'0.10'
$recognizedOperatingClaims = $openingContentLiabilities + $openingAP + $openingAccrued + $openingDeferredRevenue + $openingONCL
$commonResidual = $grossRecoveryAssets - $restructuringCosts - $adjustedDebt - $recognizedOperatingClaims
$o5UnflooredPerShare = $commonResidual / $shares
$o5PerShare = [decimal]0
if ($o5UnflooredPerShare -gt 0) { $o5PerShare = $o5UnflooredPerShare }

Write-Output "Known decimal check (100 / 4): $([decimal]100 / [decimal]4)"
Write-Output "Valuation date: $valuationDate"
Write-Output "Treasury 10Y ($treasuryDate): $treasury10Y"
Write-Output "ERP ($erpDate): $equityRiskPremium"
Write-Output "Discount rate: $baseDiscountRate"
Write-Output "Adjusted cash: $adjustedCash"
Write-Output "Adjusted debt: $adjustedDebt"
Write-Output "Minimum operating cash: $openingMinimumCash"
Write-Output "Excess assets: $excessAssets"
Write-Output "Opening invested capital: $openingInvestedCapital"
Write-Output "Debt share L: $debtShare"
Write-Output "Normalized 2025 ROIC: $normalizedROIC2025"
foreach ($result in $baseResults) {
    Write-Output "OUTCOME $($result.Id) $($result.Name)"
    $result.Rows | Select-Object Period,UCAN,EMEA,LATAM,APAC,Revenue,OperatingMargin,EBIT,Interest,Tax,NetIncome,SBC,DandA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,Debt,OperatingAssets,OperatingLiabilities,Equity,InvestedCapital,BalanceCheck | Format-Table -AutoSize | Out-String | Write-Output
    Write-Output "PV explicit: $($result.PVExplicit)"
    Write-Output "PV terminal: $($result.PVTerminal)"
    Write-Output "Terminal R: $($result.R)"
    Write-Output "Terminal reinvestment share: $($result.TerminalReinvestmentShare)"
    Write-Output "Unfloored per share: $($result.UnflooredPerShare)"
    Write-Output "Floored per share: $($result.PerShare)"
}
Write-Output 'SENSITIVITIES'
$sensitivityResults | Format-Table -AutoSize | Out-String | Write-Output
Write-Output "O5 gross recovery assets: $grossRecoveryAssets"
Write-Output "O5 restructuring costs: $restructuringCosts"
Write-Output "O5 recognized operating claims: $recognizedOperatingClaims"
Write-Output "O5 common residual: $commonResidual"
Write-Output "O5 unfloored per share: $o5UnflooredPerShare"
Write-Output "O5 floored per share: $o5PerShare"
$probabilityWeightedValue = [decimal]0
foreach ($result in $baseResults) { $probabilityWeightedValue += [decimal]$result.Probability * [decimal]$result.PerShare }
$probabilityWeightedValue += [decimal]'0.05' * $o5PerShare
Write-Output "Probability-weighted per share value: $probabilityWeightedValue"
