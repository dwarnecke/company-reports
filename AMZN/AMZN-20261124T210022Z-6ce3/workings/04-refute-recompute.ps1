# Independent refutation recomputation of Amazon outcome values.
# Monetary amounts are USD millions; per-share amounts are USD.
# All arithmetic is [decimal]. Discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: valuation date 2026-11-24.
[decimal]$Treasury10Y = [decimal]0.0492
[decimal]$EquityRiskPremium = [decimal]0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$OriginalTerminalGrowth = [decimal]0.039
[decimal]$CorrectedTerminalGrowth = [decimal]0.03522 # CBO Feb. 2026 projection for 2056
[decimal]$Shares = [decimal]10945.138306
[decimal]$DebtRate = [decimal]0.0525
[decimal]$AccrualTaxRate = [decimal]0.24
[decimal]$OriginalOpeningDebt = [decimal]205108 # face debt + leases + financing obligations
[decimal]$BalanceSheetDebt = [decimal]179952   # 173,125 long-term + 6,827 current
[decimal]$FinanceLeaseDebt = [decimal]14495
[decimal]$FinancingObligations = [decimal]9726
[decimal]$CorrectedOpeningDebt = $BalanceSheetDebt + $FinanceLeaseDebt + $FinancingObligations
[decimal]$OpeningInvestedCapital = [decimal]424902.1
[decimal]$OriginalDebtShare = $OriginalOpeningDebt / $OpeningInvestedCapital
[decimal]$CorrectedDebtShare = $CorrectedOpeningDebt / $OpeningInvestedCapital

# Reported TTM inputs, independently bridged from FY 2025 and nine-month filings.
[decimal]$Fy2025Revenue = [decimal]716924
[decimal]$NineMonth2025Revenue = [decimal]503538
[decimal]$NineMonth2026Revenue = [decimal]584069
[decimal]$Fy2025OperatingIncome = [decimal]79975
[decimal]$NineMonth2025OperatingIncome = [decimal]54998
[decimal]$NineMonth2026OperatingIncome = [decimal]79389
[decimal]$Fy2025NetIncome = [decimal]77670
[decimal]$NineMonth2025NetIncome = [decimal]56478
[decimal]$NineMonth2026NetIncome = [decimal]113587
[decimal]$TtmRevenue = $Fy2025Revenue - $NineMonth2025Revenue + $NineMonth2026Revenue
[decimal]$TtmOperatingIncome = $Fy2025OperatingIncome - $NineMonth2025OperatingIncome + $NineMonth2026OperatingIncome
[decimal]$TtmNetIncome = $Fy2025NetIncome - $NineMonth2025NetIncome + $NineMonth2026NetIncome
[decimal]$TtmDa = [decimal]79353
[decimal]$TtmGrossCapex = [decimal]215192
[decimal]$TtmIncentiveProceeds = [decimal]4535
[decimal]$TtmNetCashCapex = $TtmGrossCapex - $TtmIncentiveProceeds
[decimal]$TtmInventoryCashFlow = [decimal]-1611
[decimal]$TtmReceivablesCashFlow = [decimal]-21559
[decimal]$TtmPayablesCashFlow = [decimal]13272
[decimal]$TtmAccruedCashFlow = [decimal]-7918
[decimal]$TtmUnearnedRevenueCashFlow = [decimal]3164
[decimal]$TtmWorkingCapitalInvestment = -($TtmInventoryCashFlow + $TtmReceivablesCashFlow + $TtmPayablesCashFlow + $TtmAccruedCashFlow + $TtmUnearnedRevenueCashFlow)
[decimal]$TtmSbc = [decimal]19873
[decimal]$TtmOtherReinvestment = [decimal]65156
[decimal]$TtmOtherIncome = [decimal]15229 - [decimal]14052 + [decimal]68359
[decimal]$TtmPretaxIncome = [decimal]97311 - [decimal]70706 + [decimal]147560
[decimal]$TtmTaxProvision = [decimal]19087 - [decimal]14141 + [decimal]33939
[decimal]$TtmEquityMethodAfterTax = [decimal]-554 - ([decimal]-87) + [decimal]-34
[decimal]$TtmEffectiveTaxRate = $TtmTaxProvision / $TtmPretaxIncome
[decimal]$NormalizedTtmOperatingIncome = $TtmOperatingIncome + [decimal]2400
[decimal]$NormalizedTtmPretaxIncome = $TtmPretaxIncome - $TtmOtherIncome + [decimal]2400
[decimal]$NormalizedTtmNetIncome = $NormalizedTtmPretaxIncome * ([decimal]1 - $TtmEffectiveTaxRate) + $TtmEquityMethodAfterTax

# Opening operating balance sheet and excess assets from the 2026 Q3 filing.
[decimal]$Cash = [decimal]55783
[decimal]$MarketableSecurities = [decimal]58443
[decimal]$MinimumOperatingCash = $TtmRevenue * [decimal]0.02
[decimal]$UnavailableForeignCash = [decimal]16500
[decimal]$NonmarketableInvestments = [decimal]294595
[decimal]$LiquidExcessAssets = $Cash + $MarketableSecurities - $MinimumOperatingCash - $UnavailableForeignCash
[decimal]$OperatingCurrentAssets = [decimal]42632 + [decimal]98242
[decimal]$OperatingCurrentLiabilities = [decimal]257982 - [decimal]6827 - [decimal]1866 - [decimal]426
[decimal]$OpeningNwc = $OperatingCurrentAssets - $OperatingCurrentLiabilities
[decimal]$OpeningLongOperatingAssets = [decimal]508862 + [decimal]96910 + [decimal]23743 + ([decimal]358775 - $NonmarketableInvestments)
[decimal]$OpeningLongOperatingLiabilities = [decimal]86195 + ([decimal]99858 - [decimal]9300)
[decimal]$OperatingCurrentAssetRatio = $OperatingCurrentAssets / $TtmRevenue

# Period-1 dated bridge: 37/92 of Q4 2026 plus 328/365 of FY 2027.
[decimal]$Q42026NorthAmerica = [decimal]137385
[decimal]$Q42026International = [decimal]56304
[decimal]$Q42026Aws = [decimal]49811
[decimal]$NineMonth2026NorthAmerica = [decimal]333172
[decimal]$NineMonth2026International = [decimal]125094
[decimal]$NineMonth2026Aws = [decimal]125803
[decimal]$Q4Weight = [decimal]37 / [decimal]92
[decimal]$Fy2027Weight = [decimal]328 / [decimal]365
[decimal[]]$CashTaxRates = @([decimal]0.15,[decimal]0.17,[decimal]0.19,[decimal]0.21,[decimal]0.22,[decimal]0.23,[decimal]0.24,[decimal]0.24,[decimal]0.24,[decimal]0.24)

function ConvertTo-DecimalArray([string]$Values) {
    return [decimal[]]($Values.Split(',') | ForEach-Object { [decimal]($_.Trim()) })
}

# All scenario drivers are copied as inputs from the model so the arithmetic can
# be re-derived without calling or modifying the prior-stage script.
$Scenarios = @(
    [pscustomobject]@{
        Id='IC'; Name='Integrated compounding'; Probability=[decimal]0.50; FyGrowth='0.09,0.10,0.35'
        GrowthNA='0.08,0.07,0.065,0.06,0.055,0.05,0.045,0.042,0.040'; GrowthIntl='0.09,0.08,0.07,0.065,0.06,0.055,0.05,0.045,0.040'; GrowthAws='0.28,0.22,0.17,0.13,0.10,0.08,0.065,0.055,0.045'
        MarginNA='0.085,0.088,0.090,0.092,0.093,0.094,0.095,0.095,0.095,0.095'; MarginIntl='0.040,0.043,0.046,0.048,0.050,0.052,0.054,0.055,0.055,0.055'; MarginAws='0.375,0.370,0.360,0.350,0.340,0.330,0.320,0.310,0.305,0.300'
        Capex='0.280,0.270,0.230,0.190,0.160,0.140,0.120,0.110,0.105,0.100'; DA='0.105,0.120,0.130,0.135,0.130,0.120,0.110,0.105,0.100,0.095'; WC='0.010,0.007,0.005,0.0035,0.0025,0.0020,0.0015,0.0010,0.0010,0.0010'; Other='0.010,0.010,0.009,0.008,0.007,0.006,0.005,0.005,0.005,0.005'
        R=[decimal]0.150; PrivateRecovery=[decimal]0.75
    },
    [pscustomobject]@{
        Id='CO'; Name='Cloud overbuild'; Probability=[decimal]0.25; FyGrowth='0.09,0.10,0.18'
        GrowthNA='0.08,0.07,0.06,0.055,0.05,0.047,0.044,0.041,0.039'; GrowthIntl='0.09,0.08,0.07,0.06,0.055,0.05,0.046,0.042,0.039'; GrowthAws='0.10,0.05,0.02,0.025,0.03,0.035,0.038,0.039,0.039'
        MarginNA='0.085,0.087,0.088,0.089,0.090,0.090,0.090,0.090,0.090,0.090'; MarginIntl='0.040,0.042,0.044,0.046,0.048,0.050,0.050,0.050,0.050,0.050'; MarginAws='0.320,0.240,0.180,0.170,0.180,0.190,0.200,0.210,0.220,0.220'
        Capex='0.260,0.180,0.120,0.090,0.085,0.085,0.085,0.085,0.085,0.085'; DA='0.105,0.130,0.140,0.135,0.120,0.105,0.095,0.090,0.085,0.080'; WC='0.010,0.000,-0.003,-0.002,0.000,0.001,0.001,0.001,0.001,0.001'; Other='0.008,0.005,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004'
        R=[decimal]0.110; PrivateRecovery=[decimal]0.35
    },
    [pscustomobject]@{
        Id='CF'; Name='Commerce fragmentation'; Probability=[decimal]0.15; FyGrowth='0.02,0.03,0.35'
        GrowthNA='0.00,-0.01,0.01,0.02,0.025,0.03,0.034,0.037,0.039'; GrowthIntl='0.01,0.00,0.015,0.02,0.025,0.03,0.034,0.037,0.039'; GrowthAws='0.28,0.22,0.17,0.13,0.10,0.08,0.065,0.055,0.045'
        MarginNA='0.070,0.055,0.045,0.040,0.042,0.045,0.048,0.050,0.052,0.052'; MarginIntl='0.025,0.015,0.005,0.000,0.005,0.010,0.015,0.020,0.025,0.025'; MarginAws='0.375,0.370,0.360,0.350,0.340,0.330,0.320,0.310,0.305,0.300'
        Capex='0.270,0.260,0.220,0.180,0.150,0.130,0.115,0.105,0.100,0.095'; DA='0.105,0.120,0.130,0.133,0.128,0.118,0.108,0.102,0.097,0.092'; WC='0.010,0.010,0.008,0.006,0.004,0.003,0.002,0.0015,0.001,0.001'; Other='0.010,0.010,0.009,0.008,0.007,0.006,0.005,0.005,0.005,0.005'
        R=[decimal]0.140; PrivateRecovery=[decimal]0.75
    },
    [pscustomobject]@{
        Id='RU'; Name='Mandated unbundling'; Probability=[decimal]0.10; FyGrowth='0.02,0.03,0.25'
        GrowthNA='-0.02,0.00,0.01,0.02,0.025,0.03,0.034,0.037,0.039'; GrowthIntl='-0.02,-0.01,0.00,0.01,0.02,0.025,0.03,0.035,0.039'; GrowthAws='0.15,0.10,0.07,0.06,0.05,0.045,0.042,0.040,0.039'
        MarginNA='0.065,0.040,0.030,0.035,0.040,0.045,0.050,0.052,0.055,0.055'; MarginIntl='0.020,0.000,-0.010,0.000,0.010,0.015,0.020,0.025,0.030,0.030'; MarginAws='0.340,0.280,0.250,0.240,0.240,0.240,0.240,0.240,0.240,0.240'
        Capex='0.250,0.200,0.160,0.130,0.110,0.100,0.095,0.090,0.085,0.085'; DA='0.105,0.120,0.125,0.120,0.110,0.100,0.095,0.090,0.085,0.080'; WC='0.010,0.012,0.008,0.006,0.004,0.003,0.002,0.0015,0.001,0.001'; Other='0.015,0.020,0.015,0.010,0.008,0.006,0.005,0.005,0.005,0.005'
        R=[decimal]0.105; PrivateRecovery=[decimal]0.75
    }
)

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$Compound = [decimal]1
    for ($i = 1; $i -le $Period; $i++) { $Compound *= ([decimal]1 + $Rate) }
    return ([decimal]1 / $Compound)
}

# Required small known calculation.
[decimal]$KnownDf = Get-DiscountFactor -Rate ([decimal]0.10) -Period 2
if ([math]::Abs($KnownDf - ([decimal]1 / [decimal]1.21)) -gt [decimal]0.00000000000000000001) { throw 'Known discount-factor check failed.' }

function Invoke-IndependentValue {
    param(
        [pscustomobject]$Scenario,
        [decimal]$Rate,
        [decimal]$TerminalGrowth,
        [decimal]$OpeningDebt,
        [decimal]$DebtShare,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPrefadeRatios = $false
    )
    [decimal[]]$FyGrowth = ConvertTo-DecimalArray $Scenario.FyGrowth
    [decimal[]]$GrowthNA = ConvertTo-DecimalArray $Scenario.GrowthNA
    [decimal[]]$GrowthIntl = ConvertTo-DecimalArray $Scenario.GrowthIntl
    [decimal[]]$GrowthAws = ConvertTo-DecimalArray $Scenario.GrowthAws
    [decimal[]]$MarginNA = ConvertTo-DecimalArray $Scenario.MarginNA
    [decimal[]]$MarginIntl = ConvertTo-DecimalArray $Scenario.MarginIntl
    [decimal[]]$MarginAws = ConvertTo-DecimalArray $Scenario.MarginAws
    [decimal[]]$CapexRatio = ConvertTo-DecimalArray $Scenario.Capex
    [decimal[]]$DaRatio = ConvertTo-DecimalArray $Scenario.DA
    [decimal[]]$WcRatio = ConvertTo-DecimalArray $Scenario.WC
    [decimal[]]$OtherRatio = ConvertTo-DecimalArray $Scenario.Other

    [decimal]$Fy2027NA = ($NineMonth2026NorthAmerica + $Q42026NorthAmerica) * ([decimal]1 + $FyGrowth[0])
    [decimal]$Fy2027Intl = ($NineMonth2026International + $Q42026International) * ([decimal]1 + $FyGrowth[1])
    [decimal]$Fy2027Aws = ($NineMonth2026Aws + $Q42026Aws) * ([decimal]1 + $FyGrowth[2])
    [decimal]$RevenueNA = $Q42026NorthAmerica * $Q4Weight + $Fy2027NA * $Fy2027Weight
    [decimal]$RevenueIntl = $Q42026International * $Q4Weight + $Fy2027Intl * $Fy2027Weight
    [decimal]$RevenueAws = $Q42026Aws * $Q4Weight + $Fy2027Aws * $Fy2027Weight
    [decimal]$Debt = $OpeningDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$LongAssets = $OpeningLongOperatingAssets
    [decimal]$LongLiabilities = $OpeningLongOperatingLiabilities
    [decimal]$PvExplicit = [decimal]0
    $Rows = @()

    for ($Index = 0; $Index -lt 10; $Index++) {
        if ($Index -gt 0) {
            $RevenueNA *= ([decimal]1 + $GrowthNA[$Index - 1])
            $RevenueIntl *= ([decimal]1 + $GrowthIntl[$Index - 1])
            $RevenueAws *= ([decimal]1 + $GrowthAws[$Index - 1])
        }
        [int]$RatioIndex = if ($HoldPrefadeRatios -and $Index -ge 3) { 2 } else { $Index }
        [decimal]$Revenue = $RevenueNA + $RevenueIntl + $RevenueAws
        [decimal]$OperatingIncome = $RevenueNA * $MarginNA[$RatioIndex] + $RevenueIntl * $MarginIntl[$RatioIndex] + $RevenueAws * $MarginAws[$RatioIndex]
        [decimal]$Interest = $Debt * $DebtRate
        [decimal]$PretaxIncome = $OperatingIncome - $Interest
        [decimal]$TaxProvision = $PretaxIncome * $AccrualTaxRate
        [decimal]$TaxDeferral = $TaxProvision - $PretaxIncome * $CashTaxRates[$Index]
        [decimal]$NetIncome = $PretaxIncome - $TaxProvision
        [decimal]$Da = $Revenue * $DaRatio[$RatioIndex]
        [decimal]$Capex = $Revenue * $CapexRatio[$RatioIndex]
        [decimal]$WorkingCapitalInvestment = $Revenue * $WcRatio[$RatioIndex]
        [decimal]$GrossOther = $Revenue * $OtherRatio[$Index]
        [decimal]$NetOther = $GrossOther - $TaxDeferral
        [decimal]$NetInvestment = $Capex - $Da + $WorkingCapitalInvestment + $NetOther
        [decimal]$NetBorrowing = $DebtShare * $NetInvestment
        if ($NoNewBorrowing -and $NetBorrowing -gt [decimal]0) { $NetBorrowing = [decimal]0 }
        [decimal]$OwnerCashFlow = $NetIncome + $Da - $Capex - $WorkingCapitalInvestment - $NetOther + $NetBorrowing
        [decimal]$EndDebt = $Debt + $NetBorrowing
        [decimal]$Pv = $OwnerCashFlow * (Get-DiscountFactor -Rate $Rate -Period ($Index + 1))
        $PvExplicit += $Pv

        # Independently roll and check the operating balance sheet.
        $Nwc += $WorkingCapitalInvestment
        $LongAssets += $Capex + $GrossOther - $Da
        $LongLiabilities += $TaxDeferral
        [decimal]$CurrentOperatingAssets = $Revenue * $OperatingCurrentAssetRatio
        [decimal]$CurrentOperatingLiabilities = $CurrentOperatingAssets - $Nwc
        [decimal]$OperatingAssets = $MinimumOperatingCash + $CurrentOperatingAssets + $LongAssets
        [decimal]$OperatingEquity = $OperatingAssets - $CurrentOperatingLiabilities - $LongLiabilities - $EndDebt
        [decimal]$BalanceCheck = $OperatingAssets - ($CurrentOperatingLiabilities + $LongLiabilities + $EndDebt + $OperatingEquity)
        if ([math]::Abs($BalanceCheck) -gt [decimal]0.000001) { throw "Balance sheet failure: $($Scenario.Id) P$($Index + 1)" }

        $Rows += [pscustomobject]@{ Period=$Index+1; Revenue=$Revenue; OperatingIncome=$OperatingIncome; NetIncome=$NetIncome; DA=$Da; Capex=$Capex; WC=$WorkingCapitalInvestment; Other=$NetOther; NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow; EndDebt=$EndDebt; Pv=$Pv; BalanceCheck=$BalanceCheck }
        $Debt = $EndDebt
    }

    $Last = $Rows[-1]
    [decimal]$RevenueNA11 = $RevenueNA * ([decimal]1 + $TerminalGrowth)
    [decimal]$RevenueIntl11 = $RevenueIntl * ([decimal]1 + $TerminalGrowth)
    [decimal]$RevenueAws11 = $RevenueAws * ([decimal]1 + $TerminalGrowth)
    [int]$TerminalMarginIndex = if ($HoldPrefadeRatios) { 2 } else { 9 }
    [decimal]$OperatingIncome11 = $RevenueNA11 * $MarginNA[$TerminalMarginIndex] + $RevenueIntl11 * $MarginIntl[$TerminalMarginIndex] + $RevenueAws11 * $MarginAws[$TerminalMarginIndex]
    [decimal]$Nopat11 = $OperatingIncome11 * ([decimal]1 - $AccrualTaxRate)
    [decimal]$NetIncome11 = ($OperatingIncome11 - $Last.EndDebt * $DebtRate) * ([decimal]1 - $AccrualTaxRate)
    [decimal]$TerminalReturn = $Scenario.R + ($Rate - $DiscountRate)
    [decimal]$TerminalNetInvestment = ($TerminalGrowth / $TerminalReturn) * $Nopat11
    [decimal]$TerminalNetBorrowing = $DebtShare * $TerminalNetInvestment
    if ($NoNewBorrowing -and $TerminalNetBorrowing -gt [decimal]0) { $TerminalNetBorrowing = [decimal]0 }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $TerminalNetInvestment + $TerminalNetBorrowing
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue * (Get-DiscountFactor -Rate $Rate -Period 10)
    [decimal]$ExcessAssets = $LiquidExcessAssets + $NonmarketableInvestments * $Scenario.PrivateRecovery
    [decimal]$EquityValue = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$PerShare = $EquityValue / $Shares
    if ($PerShare -lt [decimal]0) { $PerShare = [decimal]0 }
    return [pscustomobject]@{ Scenario=$Scenario; Rows=$Rows; PvExplicit=$PvExplicit; Nopat11=$Nopat11; TerminalNetInvestment=$TerminalNetInvestment; OwnerCashFlow11=$OwnerCashFlow11; TerminalValue=$TerminalValue; PvTerminal=$PvTerminal; EquityValue=$EquityValue; PerShare=$PerShare }
}

function Invoke-Set([decimal]$Growth, [decimal]$Debt, [decimal]$DebtShare) {
    $Set = @()
    foreach ($Scenario in $Scenarios) {
        $Set += Invoke-IndependentValue -Scenario $Scenario -Rate $DiscountRate -TerminalGrowth $Growth -OpeningDebt $Debt -DebtShare $DebtShare
    }
    return $Set
}

$Original = Invoke-Set -Growth $OriginalTerminalGrowth -Debt $OriginalOpeningDebt -DebtShare $OriginalDebtShare
$GrowthCorrected = Invoke-Set -Growth $CorrectedTerminalGrowth -Debt $OriginalOpeningDebt -DebtShare $OriginalDebtShare
$Final = Invoke-Set -Growth $CorrectedTerminalGrowth -Debt $CorrectedOpeningDebt -DebtShare $CorrectedDebtShare

[decimal[]]$Published = @([decimal]216.37,[decimal]124.04,[decimal]172.70,[decimal]98.28)
for ($i = 0; $i -lt 4; $i++) {
    if ([math]::Abs($Original[$i].PerShare - $Published[$i]) -gt [decimal]0.01) { throw "Failed to reproduce published $($Scenarios[$i].Id) value." }
}
[decimal]$ProbabilitySum = [decimal]0
[decimal]$OriginalWeighted = [decimal]0
[decimal]$GrowthCorrectedWeighted = [decimal]0
[decimal]$FinalWeighted = [decimal]0
for ($i = 0; $i -lt 4; $i++) {
    $ProbabilitySum += $Scenarios[$i].Probability
    $OriginalWeighted += $Scenarios[$i].Probability * $Original[$i].PerShare
    $GrowthCorrectedWeighted += $Scenarios[$i].Probability * $GrowthCorrected[$i].PerShare
    $FinalWeighted += $Scenarios[$i].Probability * $Final[$i].PerShare
}
if ($ProbabilitySum -ne [decimal]1) { throw "Probability sum is $ProbabilitySum." }

Write-Output ('Known check: DF(10%,2)={0:N12}; expected={1:N12}' -f $KnownDf,([decimal]1/[decimal]1.21))
Write-Output ('TTM check: revenue={0:N0}; operating income={1:N0}; net income={2:N0}; D&A={3:N0}; gross capex={4:N0}; net cash capex={5:N0}; WC investment={6:N0}; SBC={7:N0}; other reinvestment={8:N0}' -f $TtmRevenue,$TtmOperatingIncome,$TtmNetIncome,$TtmDa,$TtmGrossCapex,$TtmNetCashCapex,$TtmWorkingCapitalInvestment,$TtmSbc,$TtmOtherReinvestment)
Write-Output ('Normalization check: other income removed={0:N0}; pretax={1:N0}; tax={2:N0}; effective rate={3:P6}; normalized operating income={4:N0}; normalized net income={5:N0}' -f $TtmOtherIncome,$TtmPretaxIncome,$TtmTaxProvision,$TtmEffectiveTaxRate,$NormalizedTtmOperatingIncome,$NormalizedTtmNetIncome)
Write-Output ('Debt check: original={0:N0}; corrected={1:N0}; original L={2:P6}; corrected L={3:P6}' -f $OriginalOpeningDebt,$CorrectedOpeningDebt,$OriginalDebtShare,$CorrectedDebtShare)
Write-Output ('Probability sum={0:N2}' -f $ProbabilitySum)
Write-Output 'ID | published | reproduced original | after g correction | final after debt correction | g effect | debt effect'
for ($i = 0; $i -lt 4; $i++) {
    Write-Output ('{0} | {1:N2} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6}' -f $Scenarios[$i].Id,$Published[$i],$Original[$i].PerShare,$GrowthCorrected[$i].PerShare,$Final[$i].PerShare,($GrowthCorrected[$i].PerShare-$Original[$i].PerShare),($Final[$i].PerShare-$GrowthCorrected[$i].PerShare))
    foreach ($Row in $Final[$i].Rows) {
        [decimal]$Identity = $Row.NetIncome + $Row.DA - $Row.Capex - $Row.WC - $Row.Other + $Row.NetBorrowing
        if ([math]::Abs($Identity - $Row.OwnerCashFlow) -gt [decimal]0.000001) { throw "Owner cash-flow identity failure: $($Scenarios[$i].Id) P$($Row.Period)" }
    }
    [decimal]$TerminalIdentity = ($CorrectedTerminalGrowth / $Scenarios[$i].R) * $Final[$i].Nopat11
    if ([math]::Abs($TerminalIdentity - $Final[$i].TerminalNetInvestment) -gt [decimal]0.000001) { throw "Terminal reinvestment failure: $($Scenarios[$i].Id)" }
}
Write-Output ('Weighted | published 174.93 | reproduced={0:N6} | after g={1:N6} | final={2:N6} | g effect={3:N6} | debt effect={4:N6}' -f $OriginalWeighted,$GrowthCorrectedWeighted,$FinalWeighted,($GrowthCorrectedWeighted-$OriginalWeighted),($FinalWeighted-$GrowthCorrectedWeighted))

Write-Output 'ID | P1 revenue | P1 owner CF | PV explicit | P11 NOPAT | P11 net investment | P11 owner CF | TV | PV TV | equity value | final/share'
foreach ($Result in $Final) {
    $P1 = $Result.Rows[0]
    Write-Output ('{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N3} | {9:N3} | {10:N6}' -f $Result.Scenario.Id,$P1.Revenue,$P1.OwnerCashFlow,$Result.PvExplicit,$Result.Nopat11,$Result.TerminalNetInvestment,$Result.OwnerCashFlow11,$Result.TerminalValue,$Result.PvTerminal,$Result.EquityValue,$Result.PerShare)
}

Write-Output 'FINAL OWNER CASH FLOWS: ID | P1..P10 owner CF'
foreach ($Result in $Final) {
    $Values = ($Result.Rows | ForEach-Object { '{0:N3}' -f $_.OwnerCashFlow }) -join ' | '
    Write-Output ($Result.Scenario.Id + ' | ' + $Values)
}
Write-Output 'FINAL PRESENT VALUES: ID | P1..P10 PV owner CF'
foreach ($Result in $Final) {
    $Values = ($Result.Rows | ForEach-Object { '{0:N3}' -f $_.Pv }) -join ' | '
    Write-Output ($Result.Scenario.Id + ' | ' + $Values)
}

Write-Output 'FINAL SENSITIVITIES: ID | r-100bp | r+100bp | no new borrowing | ratios held at P3'
foreach ($Scenario in $Scenarios) {
    $Minus = Invoke-IndependentValue -Scenario $Scenario -Rate ($DiscountRate-[decimal]0.01) -TerminalGrowth $CorrectedTerminalGrowth -OpeningDebt $CorrectedOpeningDebt -DebtShare $CorrectedDebtShare
    $Plus = Invoke-IndependentValue -Scenario $Scenario -Rate ($DiscountRate+[decimal]0.01) -TerminalGrowth $CorrectedTerminalGrowth -OpeningDebt $CorrectedOpeningDebt -DebtShare $CorrectedDebtShare
    $NoBorrow = Invoke-IndependentValue -Scenario $Scenario -Rate $DiscountRate -TerminalGrowth $CorrectedTerminalGrowth -OpeningDebt $CorrectedOpeningDebt -DebtShare $CorrectedDebtShare -NoNewBorrowing $true
    $Hold = Invoke-IndependentValue -Scenario $Scenario -Rate $DiscountRate -TerminalGrowth $CorrectedTerminalGrowth -OpeningDebt $CorrectedOpeningDebt -DebtShare $CorrectedDebtShare -HoldPrefadeRatios $true
    Write-Output ('{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6}' -f $Scenario.Id,$Minus.PerShare,$Plus.PerShare,$NoBorrow.PerShare,$Hold.PerShare)
}
