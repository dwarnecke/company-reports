$ErrorActionPreference = 'Stop'

# MercadoLibre outcome DCF. Monetary amounts are USD millions except per-share
# values; GMV and TPV are also USD millions. Percentages are decimals.
[decimal]$selfTest = [decimal]7 / [decimal]8
if ($selfTest -ne [decimal]0.875) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "Decimal self-test: 7 / 8 = $selfTest"

# Common constants and research-stage balance sheet at September 30, 2026.
[decimal]$treasury10Y = [decimal]0.0486
[decimal]$impliedERP = [decimal]0.0441
[decimal]$equityHurdle = $treasury10Y + $impliedERP
[decimal]$sharesMillions = [decimal]50.696921
[decimal]$excessAssets = [decimal]5126
[decimal]$financialDebt = [decimal]13190
[decimal]$leaseLiabilities = [decimal]2964
[decimal]$assetLinkedFunding = [decimal]7283
[decimal]$coreFinancialDebt = $financialDebt - $assetLinkedFunding
[decimal]$coreDebt = $coreFinancialDebt + $leaseLiabilities
[decimal]$bookEquity = [decimal]8200
[decimal]$investedCapital = $bookEquity + $coreDebt - $excessAssets
[decimal]$lenderShare = $coreDebt / $investedCapital
[decimal]$startingGrossLoans = [decimal]17884
[decimal]$startingAllowance = [decimal]4844
[decimal]$startingNetLoans = $startingGrossLoans - $startingAllowance
[decimal]$startingAllowanceRatio = $startingAllowance / $startingGrossLoans
[decimal]$startingFundingShare = $assetLinkedFunding / $startingNetLoans
[decimal]$startingFixedAssets = [decimal]6113 # PPE + operating ROU assets + goodwill + intangibles
[decimal]$startingOrdinaryCapital = $investedCapital - $startingFixedAssets - $startingNetLoans + $assetLinkedFunding
[decimal]$q3AnnualGMV = [decimal]22818 * [decimal]4
[decimal]$q3AnnualTPV = [decimal]108801 * [decimal]4
[decimal]$q3AnnualRevenue = [decimal]43000
[decimal]$q3AnnualCapex = [decimal]2012
[decimal]$q3AnnualDA = [decimal]1224
[decimal]$q3OperatingMargin = [decimal]676 / [decimal]10750
[decimal]$q3TaxRate = [decimal]153 / [decimal]601
[decimal]$ttmEBIT = [decimal]3201 + [decimal]1970 - [decimal]2312
[decimal]$ttmNOPAT = $ttmEBIT * ([decimal]1 - $q3TaxRate)
[decimal]$ttmNOPATOnEndingIC = $ttmNOPAT / $investedCapital
[decimal]$ttmOrdinaryWCInvestment = [decimal]1524
[decimal]$commonStubLoanGrowth = [decimal]0.50
[decimal]$commonStubWriteoffRate = [decimal]0.23
[decimal]$stubFraction = [decimal]39 / [decimal]365 # Oct. 1 through Nov. 8, after latest balance sheet and before valuation
[decimal]$q4FutureFraction = [decimal]53 / [decimal]365 # Nov. 9 through Dec. 31, 2026
[decimal]$nextYearFraction = [decimal]312 / [decimal]365 # Jan. 1 through Nov. 8, 2027
$valuationDate = [datetime]'2026-11-09'

function DecArray([object[]]$values) {
    $result = @()
    foreach ($value in $values) { $result += [decimal]$value }
    return $result
}

function BoolArray([object[]]$values) {
    $result = @()
    foreach ($value in $values) { $result += [bool]$value }
    return $result
}

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal]$GMVQ4Factor, [decimal]$GMVNextFactor,
        [decimal]$TPVQ4Factor, [decimal]$TPVNextFactor,
        [object[]]$BuyerGrowth, [object[]]$FrequencyGrowth, [object[]]$PriceGrowth,
        [object[]]$MAUGrowth, [object[]]$TPVPerMAUGrowth,
        [object[]]$CommerceMonetization, [object[]]$FintechMonetization,
        [object[]]$OperatingMargin, [object[]]$TaxRate,
        [object[]]$CapexRate, [object[]]$DARate, [object[]]$WCRate,
        [object[]]$LoanGrowth, [object[]]$AllowanceRate, [object[]]$WriteoffRate,
        [object[]]$FundingShare, [object[]]$LenderSharePath, [object[]]$InterestRate,
        [object[]]$CreditRevenueShare, [object[]]$ProvisionRate,
        [object[]]$NIMAL, [object[]]$NPL90, [object[]]$DirectContributionMargin,
        [object[]]$CostShipmentIndex, [object[]]$ShippingRecoveryBps,
        [object[]]$EngagementPositive, [object[]]$ErosionTrigger,
        [decimal]$TerminalGrowth, [int]$EventPeriod
    )
    return [ordered]@{
        Id=$Id; Name=$Name; Probability=$Probability
        GMVQ4Factor=$GMVQ4Factor; GMVNextFactor=$GMVNextFactor
        TPVQ4Factor=$TPVQ4Factor; TPVNextFactor=$TPVNextFactor
        BuyerGrowth=DecArray $BuyerGrowth; FrequencyGrowth=DecArray $FrequencyGrowth; PriceGrowth=DecArray $PriceGrowth
        MAUGrowth=DecArray $MAUGrowth; TPVPerMAUGrowth=DecArray $TPVPerMAUGrowth
        CommerceMonetization=DecArray $CommerceMonetization; FintechMonetization=DecArray $FintechMonetization
        OperatingMargin=DecArray $OperatingMargin; TaxRate=DecArray $TaxRate
        CapexRate=DecArray $CapexRate; DARate=DecArray $DARate; WCRate=DecArray $WCRate
        LoanGrowth=DecArray $LoanGrowth; AllowanceRate=DecArray $AllowanceRate; WriteoffRate=DecArray $WriteoffRate
        FundingShare=DecArray $FundingShare; LenderSharePath=DecArray $LenderSharePath; InterestRate=DecArray $InterestRate
        CreditRevenueShare=DecArray $CreditRevenueShare; ProvisionRate=DecArray $ProvisionRate
        NIMAL=DecArray $NIMAL; NPL90=DecArray $NPL90; DirectContributionMargin=DecArray $DirectContributionMargin
        CostShipmentIndex=DecArray $CostShipmentIndex; ShippingRecoveryBps=DecArray $ShippingRecoveryBps
        EngagementPositive=BoolArray $EngagementPositive; ErosionTrigger=BoolArray $ErosionTrigger
        TerminalGrowth=$TerminalGrowth; EventPeriod=$EventPeriod
    }
}

[decimal[]]$normalL = 1..10 | ForEach-Object { $lenderShare }
[decimal[]]$zeroL = 1..10 | ForEach-Object { [decimal]0 }

$outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Financial distress' -Probability 0.02 `
        -GMVQ4Factor 0.98 -GMVNextFactor 1.00 -TPVQ4Factor 0.95 -TPVNextFactor 0.96 `
        -BuyerGrowth @(-0.10,-0.15,0,0,0,0,0,0,0) -FrequencyGrowth @(-0.10,-0.15,0,0,0,0,0,0,0) -PriceGrowth @(0.05,0.03,0,0,0,0,0,0,0) `
        -MAUGrowth @(-0.10,-0.20,0,0,0,0,0,0,0) -TPVPerMAUGrowth @(-0.10,-0.20,0,0,0,0,0,0,0) `
        -CommerceMonetization @(0.250,0.230,0,0,0,0,0,0,0,0) -FintechMonetization @(0.037,0.033,0,0,0,0,0,0,0,0) `
        -OperatingMargin @(0.000,-0.100,0,0,0,0,0,0,0,0) -TaxRate @(0.255,0,0,0,0,0,0,0,0,0) `
        -CapexRate @(0.045,0.030,0,0,0,0,0,0,0,0) -DARate @(0.028,0.030,0,0,0,0,0,0,0,0) -WCRate @(0.15,0.10,0,0,0,0,0,0,0,0) `
        -LoanGrowth @(0.05,-0.20,0,0,0,0,0,0,0,0) -AllowanceRate @(0.35,0.45,0,0,0,0,0,0,0,0) -WriteoffRate @(0.40,0.50,0,0,0,0,0,0,0,0) `
        -FundingShare @(0.40,0.20,0,0,0,0,0,0,0,0) -LenderSharePath $zeroL -InterestRate @(0.10,0.14,0,0,0,0,0,0,0,0) `
        -CreditRevenueShare @(0.55,0.55,0,0,0,0,0,0,0,0) -ProvisionRate @(0.75,0.95,0,0,0,0,0,0,0,0) `
        -NIMAL @(0.08,0.03,0,0,0,0,0,0,0,0) -NPL90 @(0.28,0.40,0,0,0,0,0,0,0,0) -DirectContributionMargin @(0.10,0.06,0,0,0,0,0,0,0,0) `
        -CostShipmentIndex @(90,95,0,0,0,0,0,0,0,0) -ShippingRecoveryBps @(0,0,0,0,0,0,0,0,0,0) `
        -EngagementPositive @($false,$false,$false,$false,$false,$false,$false,$false,$false,$false) `
        -ErosionTrigger @($false,$true,$false,$false,$false,$false,$false,$false,$false,$false) -TerminalGrowth 0 -EventPeriod 3),

    (New-Outcome -Id 'O2' -Name 'Credit fracture' -Probability 0.14 `
        -GMVQ4Factor 1.03 -GMVNextFactor 1.16 -TPVQ4Factor 1.02 -TPVNextFactor 1.08 `
        -BuyerGrowth @(0.08,0.07,0.05,0.04,0.04,0.03,0.03,0.02,0.02) -FrequencyGrowth @(0.07,0.06,0.05,0.04,0.03,0.03,0.02,0.02,0.01) -PriceGrowth @(0.02,0.02,0.02,0.02,0.02,0.015,0.015,0.01,0.01) `
        -MAUGrowth @(0.03,0.00,-0.03,0.00,0.02,0.03,0.03,0.02,0.02) -TPVPerMAUGrowth @(0.03,-0.02,-0.03,0.01,0.03,0.03,0.03,0.02,0.02) `
        -CommerceMonetization @(0.255,0.255,0.250,0.245,0.240,0.238,0.235,0.233,0.232,0.230) -FintechMonetization @(0.038,0.032,0.028,0.027,0.029,0.031,0.033,0.034,0.035,0.035) `
        -OperatingMargin @(0.025,-0.020,-0.040,0.030,0.030,0.060,0.080,0.090,0.100,0.105) -TaxRate @(0.26,0.26,0.26,0.26,0.26,0.26,0.26,0.26,0.26,0.26) `
        -CapexRate @(0.045,0.035,0.025,0.025,0.028,0.030,0.030,0.030,0.030,0.030) -DARate @(0.028,0.029,0.030,0.030,0.029,0.028,0.028,0.028,0.028,0.028) -WCRate @(0.12,0.10,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08) `
        -LoanGrowth @(0.10,-0.30,-0.30,-0.20,-0.10,0.00,0.03,0.04,0.04,0.03) -AllowanceRate @(0.33,0.38,0.42,0.45,0.42,0.40,0.38,0.36,0.35,0.34) -WriteoffRate @(0.35,0.45,0.50,0.45,0.35,0.30,0.25,0.22,0.20,0.20) `
        -FundingShare @(0.45,0.35,0.30,0.30,0.32,0.34,0.36,0.38,0.40,0.40) -LenderSharePath $normalL -InterestRate @(0.075,0.090,0.100,0.100,0.090,0.080,0.070,0.065,0.060,0.0585) `
        -CreditRevenueShare @(0.55,0.55,0.53,0.50,0.48,0.47,0.46,0.45,0.45,0.45) -ProvisionRate @(0.72,0.82,0.90,0.86,0.75,0.68,0.62,0.58,0.55,0.53) `
        -NIMAL @(0.09,0.06,0.05,0.07,0.09,0.11,0.13,0.14,0.15,0.16) -NPL90 @(0.27,0.33,0.38,0.39,0.36,0.33,0.30,0.28,0.26,0.25) -DirectContributionMargin @(0.12,0.10,0.09,0.10,0.12,0.14,0.15,0.16,0.17,0.18) `
        -CostShipmentIndex @(88,87,86,85,84,83,82,82,82,82) -ShippingRecoveryBps @(0,0,0,0,25,50,75,75,75,75) `
        -EngagementPositive @($true,$true,$true,$true,$true,$true,$true,$true,$true,$true) `
        -ErosionTrigger @($false,$false,$false,$false,$false,$false,$false,$false,$false,$false) -TerminalGrowth 0.030 -EventPeriod 0),

    (New-Outcome -Id 'O3' -Name 'Ecosystem erosion' -Probability 0.17 `
        -GMVQ4Factor 1.00 -GMVNextFactor 1.05 -TPVQ4Factor 1.00 -TPVNextFactor 1.05 `
        -BuyerGrowth @(-0.01,0.00,0.00,0.00,0.01,0.01,0.01,0.01,0.01) -FrequencyGrowth @(-0.01,0.00,0.00,0.00,0.01,0.01,0.01,0.01,0.01) -PriceGrowth @(0.07,0.04,0.03,0.025,0.02,0.02,0.02,0.015,0.015) `
        -MAUGrowth @(0.05,0.04,0.03,0.02,0.02,0.02,0.02,0.02,0.02) -TPVPerMAUGrowth @(0.04,0.03,0.02,0.02,0.02,0.02,0.02,0.015,0.015) `
        -CommerceMonetization @(0.250,0.245,0.240,0.235,0.230,0.225,0.220,0.218,0.216,0.215) -FintechMonetization @(0.040,0.039,0.038,0.037,0.036,0.0355,0.035,0.035,0.035,0.035) `
        -OperatingMargin @(0.050,0.045,0.040,0.045,0.050,0.055,0.080,0.085,0.090,0.095) -TaxRate @(0.27,0.27,0.27,0.27,0.27,0.27,0.27,0.27,0.27,0.27) `
        -CapexRate @(0.042,0.040,0.038,0.035,0.033,0.032,0.032,0.032,0.032,0.032) -DARate @(0.028,0.030,0.032,0.032,0.031,0.031,0.031,0.031,0.031,0.031) -WCRate @(0.15,0.14,0.13,0.12,0.11,0.10,0.10,0.10,0.10,0.10) `
        -LoanGrowth @(0.10,0.06,0.03,0.00,0.00,0.02,0.03,0.03,0.03,0.025) -AllowanceRate @(0.28,0.29,0.30,0.30,0.29,0.28,0.27,0.27,0.27,0.27) -WriteoffRate @(0.25,0.26,0.26,0.25,0.24,0.22,0.20,0.19,0.18,0.18) `
        -FundingShare @(0.53,0.52,0.50,0.48,0.48,0.48,0.48,0.48,0.48,0.48) -LenderSharePath $normalL -InterestRate @(0.065,0.070,0.070,0.065,0.0625,0.060,0.0585,0.0585,0.0585,0.0585) `
        -CreditRevenueShare @(0.52,0.52,0.51,0.50,0.49,0.48,0.47,0.46,0.45,0.45) -ProvisionRate @(0.65,0.70,0.72,0.70,0.68,0.65,0.62,0.60,0.58,0.57) `
        -NIMAL @(0.15,0.14,0.13,0.12,0.12,0.13,0.13,0.14,0.14,0.14) -NPL90 @(0.21,0.23,0.25,0.26,0.26,0.25,0.24,0.24,0.23,0.23) -DirectContributionMargin @(0.08,0.08,0.085,0.09,0.095,0.10,0.105,0.11,0.115,0.12) `
        -CostShipmentIndex @(90,91,91,90,89,88,87,86,85,85) -ShippingRecoveryBps @(0,0,0,0,0,25,25,50,50,50) `
        -EngagementPositive @($false,$false,$false,$false,$false,$false,$false,$false,$false,$false) `
        -ErosionTrigger @($true,$true,$true,$true,$true,$true,$true,$true,$true,$true) -TerminalGrowth 0.025 -EventPeriod 0),

    (New-Outcome -Id 'O4' -Name 'Adaptive platform' -Probability 0.43 `
        -GMVQ4Factor 1.04 -GMVNextFactor 1.12 -TPVQ4Factor 1.04 -TPVNextFactor 1.15 `
        -BuyerGrowth @(0.09,0.08,0.07,0.06,0.05,0.04,0.03,0.03,0.02) -FrequencyGrowth @(0.07,0.07,0.06,0.05,0.04,0.04,0.03,0.02,0.02) -PriceGrowth @(0.02,0.015,0.01,0.01,0.01,0.005,0.005,0.00,0.00) `
        -MAUGrowth @(0.12,0.11,0.10,0.08,0.07,0.06,0.05,0.04,0.03) -TPVPerMAUGrowth @(0.09,0.08,0.07,0.06,0.05,0.05,0.04,0.03,0.02) `
        -CommerceMonetization @(0.260,0.260,0.258,0.255,0.252,0.250,0.248,0.246,0.245,0.245) -FintechMonetization @(0.041,0.041,0.040,0.0395,0.039,0.0388,0.0385,0.0383,0.038,0.038) `
        -OperatingMargin @(0.065,0.077,0.078,0.110,0.120,0.130,0.146,0.145,0.150,0.150) -TaxRate @(0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255) `
        -CapexRate @(0.048,0.046,0.044,0.042,0.040,0.038,0.037,0.036,0.036,0.036) -DARate @(0.028,0.030,0.032,0.034,0.035,0.035,0.035,0.035,0.035,0.035) -WCRate @(0.12,0.12,0.11,0.10,0.09,0.09,0.08,0.08,0.08,0.08) `
        -LoanGrowth @(0.28,0.24,0.20,0.16,0.12,0.10,0.08,0.07,0.06,0.05) -AllowanceRate @(0.275,0.280,0.275,0.270,0.260,0.255,0.250,0.245,0.240,0.240) -WriteoffRate @(0.23,0.22,0.21,0.20,0.19,0.18,0.17,0.16,0.15,0.15) `
        -FundingShare @(0.58,0.60,0.62,0.63,0.64,0.65,0.65,0.65,0.65,0.65) -LenderSharePath $normalL -InterestRate @(0.0585,0.0585,0.0585,0.0585,0.0585,0.0585,0.0585,0.0585,0.0585,0.0585) `
        -CreditRevenueShare @(0.52,0.52,0.51,0.50,0.49,0.48,0.47,0.46,0.45,0.45) -ProvisionRate @(0.60,0.62,0.60,0.58,0.56,0.54,0.52,0.50,0.48,0.47) `
        -NIMAL @(0.18,0.17,0.17,0.18,0.18,0.18,0.18,0.19,0.19,0.19) -NPL90 @(0.20,0.21,0.205,0.20,0.195,0.19,0.185,0.18,0.18,0.18) -DirectContributionMargin @(0.15,0.16,0.17,0.18,0.19,0.20,0.20,0.20,0.20,0.20) `
        -CostShipmentIndex @(85,84,84,83,83,82,82,82,82,82) -ShippingRecoveryBps @(25,50,50,75,75,75,75,75,75,75) `
        -EngagementPositive @($true,$true,$true,$true,$false,$false,$false,$false,$false,$false) `
        -ErosionTrigger @($false,$false,$false,$false,$false,$false,$false,$false,$false,$false) -TerminalGrowth 0.040 -EventPeriod 0),

    (New-Outcome -Id 'O5' -Name 'Flywheel compounding' -Probability 0.24 `
        -GMVQ4Factor 1.06 -GMVNextFactor 1.22 -TPVQ4Factor 1.06 -TPVNextFactor 1.27 `
        -BuyerGrowth @(0.11,0.10,0.09,0.08,0.07,0.06,0.045,0.035,0.025) -FrequencyGrowth @(0.09,0.09,0.08,0.07,0.06,0.05,0.035,0.025,0.020) -PriceGrowth @(0.02,0.02,0.015,0.015,0.01,0.01,0.005,0.005,0.00) `
        -MAUGrowth @(0.14,0.13,0.12,0.10,0.09,0.08,0.055,0.045,0.035) -TPVPerMAUGrowth @(0.11,0.10,0.09,0.08,0.07,0.06,0.045,0.035,0.025) `
        -CommerceMonetization @(0.262,0.265,0.266,0.265,0.263,0.260,0.258,0.255,0.253,0.252) -FintechMonetization @(0.0415,0.042,0.042,0.0418,0.0415,0.0412,0.041,0.0405,0.040,0.040) `
        -OperatingMargin @(0.065,0.080,0.080,0.140,0.192,0.190,0.190,0.195,0.195,0.195) -TaxRate @(0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255) `
        -CapexRate @(0.053,0.050,0.048,0.045,0.043,0.041,0.040,0.039,0.038,0.038) -DARate @(0.028,0.031,0.034,0.037,0.038,0.038,0.038,0.037,0.037,0.037) -WCRate @(0.12,0.12,0.11,0.10,0.09,0.08,0.08,0.07,0.07,0.07) `
        -LoanGrowth @(0.42,0.35,0.28,0.22,0.18,0.15,0.12,0.10,0.08,0.06) -AllowanceRate @(0.270,0.255,0.240,0.230,0.220,0.215,0.210,0.205,0.200,0.200) -WriteoffRate @(0.23,0.21,0.19,0.17,0.14,0.12,0.10,0.09,0.08,0.08) `
        -FundingShare @(0.58,0.62,0.65,0.68,0.70,0.72,0.73,0.74,0.75,0.75) -LenderSharePath $normalL -InterestRate @(0.0585,0.0585,0.0585,0.0585,0.0585,0.0585,0.0585,0.0585,0.0585,0.0585) `
        -CreditRevenueShare @(0.52,0.52,0.51,0.50,0.49,0.48,0.47,0.46,0.45,0.45) -ProvisionRate @(0.58,0.55,0.52,0.50,0.48,0.46,0.45,0.44,0.43,0.42) `
        -NIMAL @(0.20,0.20,0.20,0.205,0.21,0.21,0.21,0.21,0.21,0.21) -NPL90 @(0.19,0.185,0.18,0.175,0.17,0.165,0.16,0.16,0.155,0.155) -DirectContributionMargin @(0.16,0.18,0.20,0.22,0.23,0.24,0.25,0.25,0.25,0.25) `
        -CostShipmentIndex @(84,82,80,79,78,77,76,75,75,75) -ShippingRecoveryBps @(25,50,100,125,150,175,200,200,200,200) `
        -EngagementPositive @($true,$true,$true,$true,$true,$true,$true,$true,$true,$true) `
        -ErosionTrigger @($false,$false,$false,$false,$false,$false,$false,$false,$false,$false) -TerminalGrowth 0.045 -EventPeriod 0)
)

function Get-RevenueSeries($outcome) {
    [decimal]$gmv = $q3AnnualGMV * ($q4FutureFraction * $outcome.GMVQ4Factor + $nextYearFraction * $outcome.GMVNextFactor)
    [decimal]$tpv = $q3AnnualTPV * ($q4FutureFraction * $outcome.TPVQ4Factor + $nextYearFraction * $outcome.TPVNextFactor)
    $series = @()
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $gmv = $gmv * ([decimal]1 + $outcome.BuyerGrowth[$i-1]) * ([decimal]1 + $outcome.FrequencyGrowth[$i-1]) * ([decimal]1 + $outcome.PriceGrowth[$i-1])
            $tpv = $tpv * ([decimal]1 + $outcome.MAUGrowth[$i-1]) * ([decimal]1 + $outcome.TPVPerMAUGrowth[$i-1])
        }
        [decimal]$commerceRevenue = $gmv * $outcome.CommerceMonetization[$i]
        [decimal]$fintechRevenue = $tpv * $outcome.FintechMonetization[$i]
        $series += [pscustomobject]@{ GMV=$gmv; TPV=$tpv; CommerceRevenue=$commerceRevenue; FintechRevenue=$fintechRevenue; Revenue=($commerceRevenue+$fintechRevenue) }
    }
    return $series
}

function Get-OpeningBalances($outcome, $revenueSeries) {
    # The 39 days before the valuation date are already elapsed and therefore
    # use one common run-rate estimate across outcomes. Their cash is not a
    # future receipt. Scenario-specific paths begin on the valuation date.
    [decimal]$p1Capex = $q3AnnualCapex
    [decimal]$p1DA = $q3AnnualDA
    [decimal]$p1WC = $ttmOrdinaryWCInvestment
    [decimal]$gross = $startingGrossLoans * ([decimal]1 + $commonStubLoanGrowth * $stubFraction)
    [decimal]$allowanceRate = $startingAllowanceRatio
    [decimal]$netLoans = $gross * ([decimal]1 - $allowanceRate)
    [decimal]$fundingShare = $startingFundingShare
    [decimal]$funding = $netLoans * $fundingShare
    [decimal]$writeoffs = $startingGrossLoans * $commonStubWriteoffRate * $stubFraction
    [decimal]$cashLoanInvestment = ($netLoans - $startingNetLoans) + $writeoffs
    [decimal]$ownerLoanInvestment = $cashLoanInvestment - ($funding - $assetLinkedFunding)
    [decimal]$stubNetInvestment = ($p1Capex - $p1DA + $p1WC) * $stubFraction + $ownerLoanInvestment
    [decimal]$stubBorrowing = $lenderShare * $stubNetInvestment
    [decimal]$fixedAssets = $startingFixedAssets + ($p1Capex - $p1DA) * $stubFraction
    [decimal]$ordinaryCapital = $startingOrdinaryCapital + $p1WC * $stubFraction
    [decimal]$operatingIC = $fixedAssets + $ordinaryCapital + $netLoans - $funding
    return [pscustomobject]@{
        GrossLoans=$gross; NetLoans=$netLoans; Funding=$funding; FixedAssets=$fixedAssets
        OrdinaryCapital=$ordinaryCapital; OperatingIC=$operatingIC
        FinancialDebt=($coreFinancialDebt+$stubBorrowing); LeaseLiabilities=$leaseLiabilities
        StubNetInvestment=$stubNetInvestment; StubBorrowing=$stubBorrowing
    }
}

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = [decimal]1
    for ($j=1; $j -le $period; $j++) { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Get-ScenarioModel($outcome, [bool]$zeroNetBorrowing, [decimal]$discountRate) {
    $revenues = Get-RevenueSeries $outcome
    $opening = Get-OpeningBalances $outcome $revenues
    [decimal]$openingGross = $opening.GrossLoans
    [decimal]$openingNetLoans = $opening.NetLoans
    [decimal]$openingFunding = $opening.Funding
    [decimal]$openingFixedAssets = $opening.FixedAssets
    [decimal]$openingOrdinaryCapital = $opening.OrdinaryCapital
    [decimal]$openingFinancialDebt = $opening.FinancialDebt
    [decimal]$priorRevenue = $q3AnnualRevenue
    $rows = @()
    [decimal]$pvFlows = 0
    $maxPeriod = if ($outcome.EventPeriod -gt 0) { $outcome.EventPeriod - 1 } else { 10 }

    for ($i=0; $i -lt $maxPeriod; $i++) {
        [int]$period = $i + 1
        [decimal]$revenue = $revenues[$i].Revenue
        [decimal]$creditRevenue = $revenues[$i].FintechRevenue * $outcome.CreditRevenueShare[$i]
        [decimal]$provision = $creditRevenue * $outcome.ProvisionRate[$i]
        [decimal]$ebit = $revenue * $outcome.OperatingMargin[$i]
        [decimal]$operatingCostsExProvision = $revenue - $ebit - $provision
        [decimal]$interest = $openingFinancialDebt * $outcome.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $outcome.TaxRate[$i] } else { [decimal]0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $outcome.DARate[$i]
        [decimal]$capex = $revenue * $outcome.CapexRate[$i]
        [decimal]$wcInvestment = ($revenue - $priorRevenue) * $outcome.WCRate[$i]
        [decimal]$grossLoans = $openingGross * ([decimal]1 + $outcome.LoanGrowth[$i])
        [decimal]$allowance = $grossLoans * $outcome.AllowanceRate[$i]
        [decimal]$netLoans = $grossLoans - $allowance
        [decimal]$linkedFunding = $netLoans * $outcome.FundingShare[$i]
        [decimal]$writeoffs = $openingGross * $outcome.WriteoffRate[$i]
        [decimal]$cashLoanInvestment = ($netLoans - $openingNetLoans) + $writeoffs
        [decimal]$ownerLoanInvestment = $cashLoanInvestment - ($linkedFunding - $openingFunding)
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $ownerLoanInvestment
        [decimal]$netBorrowing = if ($zeroNetBorrowing) { [decimal]0 } else { $outcome.LenderSharePath[$i] * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $ownerLoanInvestment + $netBorrowing
        [decimal]$fixedAssets = $openingFixedAssets + $capex - $da
        [decimal]$ordinaryCapital = $openingOrdinaryCapital + $wcInvestment
        [decimal]$operatingIC = $fixedAssets + $ordinaryCapital + $netLoans - $linkedFunding
        [decimal]$financialDebtEnd = $openingFinancialDebt + $netBorrowing
        [decimal]$discountFactor = Get-DiscountFactor $discountRate $period
        [decimal]$pv = $ownerCash / $discountFactor
        $pvFlows += $pv
        [decimal]$nopat = $ebit * ([decimal]1 - $outcome.TaxRate[$i])
        [decimal]$revenueGrowth = if ($i -eq 0) { $revenue/$q3AnnualRevenue-[decimal]1 } else { $revenue/$rows[$i-1].Revenue-[decimal]1 }

        $rows += [pscustomobject]@{
            Period=$period; EndDate=$valuationDate.AddYears($period).AddDays(-1).ToString('yyyy-MM-dd')
            GMV=$revenues[$i].GMV; TPV=$revenues[$i].TPV
            CommerceRevenue=$revenues[$i].CommerceRevenue; FintechRevenue=$revenues[$i].FintechRevenue; Revenue=$revenue
            CreditRevenue=$creditRevenue; Provision=$provision; OperatingCostsExProvision=$operatingCostsExProvision
            EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; Writeoffs=$writeoffs
            CashLoanInvestment=$cashLoanInvestment; LinkedFundingChange=($linkedFunding-$openingFunding)
            OwnerLoanInvestment=$ownerLoanInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashMargin=($ownerCash/$revenue); PV=$pv
            OrdinaryCapital=$ordinaryCapital; FixedAssets=$fixedAssets; GrossLoans=$grossLoans; Allowance=$allowance
            NetLoans=$netLoans; LinkedFunding=$linkedFunding; OperatingIC=$operatingIC
            FinancialDebt=$financialDebtEnd; LeaseLiabilities=$leaseLiabilities; NOPAT=$nopat
            RevenueGrowth=$revenueGrowth
        }
        $openingGross = $grossLoans; $openingNetLoans = $netLoans; $openingFunding = $linkedFunding
        $openingFixedAssets = $fixedAssets; $openingOrdinaryCapital = $ordinaryCapital
        $openingFinancialDebt = $financialDebtEnd; $priorRevenue = $revenue
    }

    [decimal]$terminalPV = 0
    $terminal = $null
    if ($outcome.EventPeriod -eq 0) {
        $last = $rows[9]
        [decimal]$g = $outcome.TerminalGrowth
        [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $g)
        [decimal]$terminalCommerceRevenue = $last.CommerceRevenue * ([decimal]1 + $g)
        [decimal]$terminalFintechRevenue = $last.FintechRevenue * ([decimal]1 + $g)
        [decimal]$terminalCreditRevenue = $terminalFintechRevenue * $outcome.CreditRevenueShare[9]
        [decimal]$terminalProvision = $terminalCreditRevenue * $outcome.ProvisionRate[9]
        [decimal]$terminalEBIT = $terminalRevenue * $outcome.OperatingMargin[9]
        [decimal]$terminalInterest = $last.FinancialDebt * $outcome.InterestRate[9]
        [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
        [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $outcome.TaxRate[9] } else { [decimal]0 }
        [decimal]$terminalNI = $terminalPretax - $terminalTax
        [decimal]$terminalDA = $terminalRevenue * $outcome.DARate[9]
        [decimal]$terminalCapex = $terminalRevenue * $outcome.CapexRate[9]
        [decimal]$terminalWC = ($terminalRevenue - $last.Revenue) * $outcome.WCRate[9]
        [decimal]$terminalGrossLoans = $last.GrossLoans * ([decimal]1 + $g)
        [decimal]$terminalAllowance = $terminalGrossLoans * $outcome.AllowanceRate[9]
        [decimal]$terminalNetLoans = $terminalGrossLoans - $terminalAllowance
        [decimal]$terminalFunding = $terminalNetLoans * $outcome.FundingShare[9]
        [decimal]$terminalWriteoffs = $last.GrossLoans * $outcome.WriteoffRate[9]
        [decimal]$terminalCashLoanInvestment = ($terminalNetLoans - $last.NetLoans) + $terminalWriteoffs
        [decimal]$terminalOwnerLoanInvestment = $terminalCashLoanInvestment - ($terminalFunding - $last.LinkedFunding)
        [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOwnerLoanInvestment
        [decimal]$terminalBorrowing = if ($zeroNetBorrowing) { [decimal]0 } else { $outcome.LenderSharePath[9] * $terminalNetInvestment }
        [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOwnerLoanInvestment + $terminalBorrowing
        [decimal]$terminalValue = $terminalOwnerCash / ($discountRate - $g)
        [decimal]$terminalFactor = Get-DiscountFactor $discountRate 10
        $terminalPV = $terminalValue / $terminalFactor
        [decimal]$terminalFixedAssets = $last.FixedAssets + $terminalCapex - $terminalDA
        [decimal]$terminalOrdinaryCapital = $last.OrdinaryCapital + $terminalWC
        [decimal]$terminalIC = $terminalFixedAssets + $terminalOrdinaryCapital + $terminalNetLoans - $terminalFunding
        [decimal]$terminalNOPAT = $terminalEBIT * ([decimal]1 - $outcome.TaxRate[9])
        [decimal]$reinvestmentRate = if ($terminalNOPAT -ne 0) { $terminalNetInvestment / $terminalNOPAT } else { [decimal]0 }
        [decimal]$impliedRONIC = if ($reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { [decimal]0 }
        [decimal]$balanceSheetRONIC = if (($terminalIC - $last.OperatingIC) -ne 0) { ($terminalNOPAT - $last.NOPAT) / ($terminalIC - $last.OperatingIC) } else { [decimal]0 }
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; Growth=$g; OperatingMargin=$outcome.OperatingMargin[9]
            EBIT=$terminalEBIT; Interest=$terminalInterest; Tax=$terminalTax; NetIncome=$terminalNI
            DA=$terminalDA; Capex=$terminalCapex; WCInvestment=$terminalWC
            GrossLoans=$terminalGrossLoans; NetLoans=$terminalNetLoans; Writeoffs=$terminalWriteoffs
            OwnerLoanInvestment=$terminalOwnerLoanInvestment; NetInvestment=$terminalNetInvestment
            NetBorrowing=$terminalBorrowing; OwnerCash=$terminalOwnerCash; OwnerCashMargin=($terminalOwnerCash/$terminalRevenue)
            OperatingIC=$terminalIC; NOPAT=$terminalNOPAT; ReinvestmentRate=$reinvestmentRate
            ImpliedRONIC=$impliedRONIC; BalanceSheetRONIC=$balanceSheetRONIC
            TerminalValue=$terminalValue; PV=$terminalPV
        }
    }

    [decimal]$unflooredEquity = $excessAssets + $pvFlows + $terminalPV
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    [decimal]$perShare = $equity / $sharesMillions
    return [pscustomobject]@{
        Outcome=$outcome; Opening=$opening; Rows=$rows; Terminal=$terminal
        PVFlows=$pvFlows; TerminalPV=$terminalPV; UnflooredEquity=$unflooredEquity
        Equity=$equity; PerShare=$perShare
    }
}

function Get-PreFadeValue($outcome, $baseModel) {
    if ($outcome.EventPeriod -gt 0) { return $null }
    # P8 is the last pre-final-fade year. Hold its growth and operating/reinvestment
    # ratios perpetually; this is intentionally a mechanical sensitivity.
    $p8 = $baseModel.Rows[7]
    $p7 = $baseModel.Rows[6]
    [decimal]$growth = $p8.Revenue / $p7.Revenue - [decimal]1
    if ($growth -ge $equityHurdle) { return [pscustomobject]@{ Valid=$false; Growth=$growth } }
    [decimal]$revenue = $baseModel.Rows[9].Revenue * ([decimal]1 + $growth)
    [decimal]$opMargin = $outcome.OperatingMargin[7]
    [decimal]$daRate = $outcome.DARate[7]
    [decimal]$capexRate = $outcome.CapexRate[7]
    [decimal]$wcRate = $outcome.WCRate[7]
    [decimal]$ebit = $revenue * $opMargin
    [decimal]$interest = $baseModel.Rows[9].FinancialDebt * $outcome.InterestRate[7]
    [decimal]$pretax = $ebit - $interest
    [decimal]$tax = if ($pretax -gt 0) { $pretax * $outcome.TaxRate[7] } else { [decimal]0 }
    [decimal]$ni = $pretax - $tax
    [decimal]$da = $revenue * $daRate
    [decimal]$capex = $revenue * $capexRate
    [decimal]$wc = ($revenue - $baseModel.Rows[9].Revenue) * $wcRate
    [decimal]$grossLoans = $baseModel.Rows[9].GrossLoans * ([decimal]1 + $outcome.LoanGrowth[7])
    [decimal]$netLoans = $grossLoans * ([decimal]1 - $outcome.AllowanceRate[7])
    [decimal]$funding = $netLoans * $outcome.FundingShare[7]
    [decimal]$writeoffs = $baseModel.Rows[9].GrossLoans * $outcome.WriteoffRate[7]
    [decimal]$cashLoanInvestment = ($netLoans - $baseModel.Rows[9].NetLoans) + $writeoffs
    [decimal]$ownerLoanInvestment = $cashLoanInvestment - ($funding - $baseModel.Rows[9].LinkedFunding)
    [decimal]$netInvestment = $capex - $da + $wc + $ownerLoanInvestment
    [decimal]$borrowing = $outcome.LenderSharePath[7] * $netInvestment
    [decimal]$ownerCash = $ni + $da - $capex - $wc - $ownerLoanInvestment + $borrowing
    [decimal]$tv = $ownerCash / ($equityHurdle - $growth)
    [decimal]$pv = $tv / (Get-DiscountFactor $equityHurdle 10)
    [decimal]$equity = $excessAssets + $baseModel.PVFlows + $pv
    return [pscustomobject]@{ Valid=$true; Growth=$growth; OwnerCash=$ownerCash; TerminalPV=$pv; PerShare=($equity/$sharesMillions) }
}

function Get-PartitionRows($outcome, $model) {
    $result = @()
    [int]$creditConsecutive = 0
    [int]$erosionConsecutive = 0
    [int]$flywheelConsecutive = 0
    [bool]$creditEver = $false
    [bool]$erosionEver = $false
    [bool]$flywheelEver = $false
    for ($i=0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [bool]$distress = ($outcome.EventPeriod -gt 0 -and $period -ge $outcome.EventPeriod)
        [int]$creditCriteria = 0
        if ($outcome.NIMAL[$i] -lt [decimal]0.08) { $creditCriteria++ }
        if ($outcome.NPL90[$i] -ge [decimal]0.30 -or $outcome.AllowanceRate[$i] -ge [decimal]0.35) { $creditCriteria++ }
        if ($outcome.ProvisionRate[$i] -ge [decimal]0.75) { $creditCriteria++ }
        if ($outcome.LoanGrowth[$i] -le [decimal]-0.25) { $creditCriteria++ }
        [bool]$creditEndpoint = ($creditCriteria -ge 2)
        if ($creditEndpoint) { $creditConsecutive++ } else { $creditConsecutive=0 }
        if ($creditConsecutive -ge 2) { $creditEver=$true }
        [bool]$creditPass = $creditEver
        [bool]$erosionEndpoint = ($outcome.DirectContributionMargin[$i] -lt [decimal]0.10 -and $outcome.ErosionTrigger[$i])
        if ($erosionEndpoint) { $erosionConsecutive++ } else { $erosionConsecutive=0 }
        if ($erosionConsecutive -ge 2) { $erosionEver=$true }
        [bool]$erosionPass = $erosionEver
        [decimal]$ownerCashMargin = if ($i -lt $model.Rows.Count) { $model.Rows[$i].OwnerCashMargin } else { [decimal]0 }
        [bool]$logistics = ($outcome.CostShipmentIndex[$i] -le [decimal]80 -and $outcome.ShippingRecoveryBps[$i] -ge [decimal]100)
        [bool]$creditHealthy = ($outcome.NIMAL[$i] -ge [decimal]0.18 -and $outcome.NPL90[$i] -le [decimal]0.20 -and $outcome.LoanGrowth[$i] -gt [decimal]0)
        [int]$flywheelCriteria = 0
        if ($outcome.EngagementPositive[$i]) { $flywheelCriteria++ }
        if ($logistics) { $flywheelCriteria++ }
        if ($creditHealthy) { $flywheelCriteria++ }
        [bool]$flywheelEndpoint = ($period -ge 5 -and $ownerCashMargin -ge [decimal]0.10 -and $flywheelCriteria -ge 2)
        if ($flywheelEndpoint) { $flywheelConsecutive++ } else { $flywheelConsecutive=0 }
        if ($flywheelConsecutive -ge 3) { $flywheelEver=$true }
        [bool]$flywheelPass = $flywheelEver
        [string]$assignment = 'open'
        if ($distress) { $assignment='O1' }
        elseif ($creditPass) { $assignment='O2' }
        elseif ($erosionPass) { $assignment='O3' }
        elseif ($period -eq 10 -and $flywheelPass) { $assignment='O5' }
        elseif ($period -eq 10) { $assignment='O4 residual' }
        $result += [pscustomobject]@{
            Period=$period; Distress=$distress; CreditCriteria=$creditCriteria; CreditEndpoint=$creditEndpoint; CreditPass=$creditPass
            NIMAL=$outcome.NIMAL[$i]; NPL90=$outcome.NPL90[$i]; Allowance=$outcome.AllowanceRate[$i]; Provision=$outcome.ProvisionRate[$i]; LoanGrowth=$outcome.LoanGrowth[$i]
            DCMargin=$outcome.DirectContributionMargin[$i]; ErosionTrigger=$outcome.ErosionTrigger[$i]; ErosionEndpoint=$erosionEndpoint; ErosionPass=$erosionPass
            OwnerCashMargin=$ownerCashMargin; Engagement=$outcome.EngagementPositive[$i]; CostIndex=$outcome.CostShipmentIndex[$i]
            ShippingRecovery=$outcome.ShippingRecoveryBps[$i]; CreditHealthy=$creditHealthy; FlywheelCriteria=$flywheelCriteria
            FlywheelEndpoint=$flywheelEndpoint; FlywheelPass=$flywheelPass; Assignment=$assignment
        }
    }
    return $result
}

$models = [ordered]@{}
Write-Output "`nCOMMON CONSTANTS"
Write-Output ("Treasury10Y={0:P4}; ERP={1:P4}; r={2:P4}" -f $treasury10Y,$impliedERP,$equityHurdle)
Write-Output ("Core debt={0:N3}; invested capital={1:N3}; L={2:P6}; shares(m)={3:N6}; excess assets={4:N3}" -f $coreDebt,$investedCapital,$lenderShare,$sharesMillions,$excessAssets)
Write-Output ("Opening IC check: fixed={0}; ordinary={1}; net loans={2}; linked funding={3}; total={4}" -f $startingFixedAssets,$startingOrdinaryCapital,$startingNetLoans,$assetLinkedFunding,($startingFixedAssets+$startingOrdinaryCapital+$startingNetLoans-$assetLinkedFunding))
Write-Output ("TTM EBIT={0}; NOPAT at Q3 tax rate={1:N3}; NOPAT/ending IC snapshot={2:P4}" -f $ttmEBIT,$ttmNOPAT,$ttmNOPATOnEndingIC)

foreach ($outcome in $outcomes) {
    $base = Get-ScenarioModel $outcome $false $equityHurdle
    $zeroBorrow = Get-ScenarioModel $outcome $true $equityHurdle
    $lowRate = Get-ScenarioModel $outcome $false ($equityHurdle - [decimal]0.01)
    $highRate = Get-ScenarioModel $outcome $false ($equityHurdle + [decimal]0.01)
    $preFade = Get-PreFadeValue $outcome $base
    $models[$outcome.Id] = [pscustomobject]@{ Base=$base; ZeroBorrow=$zeroBorrow; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade }
    Write-Output ("`n{0} {1}: probability={2:P2}; per-share={3:N2}; unfloored equity={4:N1}; zero-borrow/share={5:N2}; r-100bp={6:N2}; r+100bp={7:N2}" -f $outcome.Id,$outcome.Name,$outcome.Probability,$base.PerShare,$base.UnflooredEquity,$zeroBorrow.PerShare,$lowRate.PerShare,$highRate.PerShare)
    Write-Output ("Value bridge: PV P1-P10/pre-event={0:N1}; PV terminal={1:N1}; excess assets={2:N1}; equity={3:N1}; per-share={4:N2}" -f $base.PVFlows,$base.TerminalPV,$excessAssets,$base.Equity,$base.PerShare)
    Write-Output ("Valuation-date opening estimate: gross loans={0:N1}; net loans={1:N1}; linked funding={2:N1}; IC={3:N1}; financial debt={4:N1}; stub investment={5:N1}; stub borrowing={6:N1}" -f $base.Opening.GrossLoans,$base.Opening.NetLoans,$base.Opening.Funding,$base.Opening.OperatingIC,$base.Opening.FinancialDebt,$base.Opening.StubNetInvestment,$base.Opening.StubBorrowing)
    Write-Output 'OPERATING AND INCOME SCHEDULE'
    Write-Output 'P|End|GMV|TPV|CommerceRev|FintechRev|Revenue|RevGrowth|OpMargin|Provision|EBIT|Interest|Tax|NetIncome'
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:P2}|{8:P2}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}" -f $row.Period,$row.EndDate,$row.GMV,$row.TPV,$row.CommerceRevenue,$row.FintechRevenue,$row.Revenue,$row.RevenueGrowth,($row.EBIT/$row.Revenue),$row.Provision,$row.EBIT,$row.Interest,$row.Tax,$row.NetIncome)
    }
    Write-Output 'OWNER CASH BRIDGE'
    Write-Output 'P|NI|DA|Capex|WC investment|Owner credit reinvestment|Net borrowing|Owner cash|OCF margin|PV'
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:P2}|{9:N1}" -f $row.Period,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OwnerLoanInvestment,$row.NetBorrowing,$row.OwnerCash,$row.OwnerCashMargin,$row.PV)
    }
    Write-Output 'OPERATING BALANCE SHEET'
    Write-Output 'P|Ordinary capital|Fixed assets|Gross loans|Allowance|Net loans|Linked funding|Operating IC|Financial debt|Leases'
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}" -f $row.Period,$row.OrdinaryCapital,$row.FixedAssets,$row.GrossLoans,$row.Allowance,$row.NetLoans,$row.LinkedFunding,$row.OperatingIC,$row.FinancialDebt,$row.LeaseLiabilities)
    }
    if ($null -ne $base.Terminal) {
        $t=$base.Terminal
        Write-Output ("TERMINAL: revenue={0:N1}; g={1:P2}; op margin={2:P2}; NI={3:N1}; DA={4:N1}; capex={5:N1}; WC={6:N1}; owner credit reinvest={7:N1}; net investment={8:N1}; net borrowing={9:N1}; OCF={10:N1}; OCF margin={11:P2}; TV={12:N1}; PVTV={13:N1}; reinvest rate={14:P2}; implied RONIC={15:P2}; BS incremental RONIC={16:P2}" -f $t.Revenue,$t.Growth,$t.OperatingMargin,$t.NetIncome,$t.DA,$t.Capex,$t.WCInvestment,$t.OwnerLoanInvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,$t.OwnerCashMargin,$t.TerminalValue,$t.PV,$t.ReinvestmentRate,$t.ImpliedRONIC,$t.BalanceSheetRONIC)
        if ($preFade.Valid) { Write-Output ("PRE-FADE P8 RATIOS: growth={0:P2}; owner cash={1:N1}; terminal PV={2:N1}; per-share={3:N2}" -f $preFade.Growth,$preFade.OwnerCash,$preFade.TerminalPV,$preFade.PerShare) }
        else { Write-Output ("PRE-FADE P8 RATIOS: invalid perpetuity because growth={0:P2} >= r" -f $preFade.Growth) }
    } else {
        Write-Output ("DISTRESS: event at P{0}; common recovery=0 judgment; no terminal value" -f $outcome.EventPeriod)
    }
    $partitionRows = Get-PartitionRows $outcome $base
    Write-Output 'PARTITION TESTS'
    Write-Output 'P|Distress|NIMAL|NPL90|Allowance|Provision/CreditRev|LoanGrowth|CreditCriteria|O2Pass|DCMargin|ErosionTrigger|O3Pass|OCFMargin|Engagement|CostIndex|ShipRecoveryBps|CreditHealthy|FlywheelCriteria|O5Pass|Assignment'
    foreach ($row in $partitionRows) {
        Write-Output ("{0}|{1}|{2:P1}|{3:P1}|{4:P1}|{5:P1}|{6:P1}|{7}|{8}|{9:P1}|{10}|{11}|{12:P1}|{13}|{14:N0}|{15:N0}|{16}|{17}|{18}|{19}" -f $row.Period,[int]$row.Distress,$row.NIMAL,$row.NPL90,$row.Allowance,$row.Provision,$row.LoanGrowth,$row.CreditCriteria,[int]$row.CreditPass,$row.DCMargin,[int]$row.ErosionTrigger,[int]$row.ErosionPass,$row.OwnerCashMargin,[int]$row.Engagement,$row.CostIndex,$row.ShippingRecovery,[int]$row.CreditHealthy,$row.FlywheelCriteria,[int]$row.FlywheelPass,$row.Assignment)
    }
}

[decimal]$weightedValue = 0
Write-Output "`nOUTCOME VALUES"
foreach ($outcome in $outcomes) {
    [decimal]$value = $models[$outcome.Id].Base.PerShare
    [decimal]$weighted = $outcome.Probability * $value
    $weightedValue += $weighted
    Write-Output ("{0}|{1}|{2:P2}|{3:N2}|weighted={4:N2}" -f $outcome.Id,$outcome.Name,$outcome.Probability,$value,$weighted)
}
Write-Output ("Weighted scenario value per share={0:N2}" -f $weightedValue)
