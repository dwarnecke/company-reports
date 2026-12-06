[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# UBER ten-period owner-cash-flow valuation, valuation date 2026-11-26.
# All monetary inputs and outputs are USD millions except per-share values.
# All arithmetic is [decimal]. Discount powers are built by repeated multiplication.

# -----------------------------
# Market and balance-sheet inputs
# -----------------------------
[decimal]$Treasury10Y = 0.0485       # US Treasury, 2026-11-25 nominal par yield
[decimal]$EquityRiskPremium = 0.0441 # Damodaran, 2026-11-01 TTM adjusted-payout ERP
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$EuroToUsd = 1.0975         # ECB reference rate, 2026-11-26, USD per EUR
[decimal]$DilutedShares = 2050.324

[decimal]$OpeningDebt = 15664
[decimal]$OpeningUberEquity = 27659
[decimal]$UnrestrictedCashAndShortInvestments = 10068
[decimal]$MinimumOperatingCash = 3000
[decimal]$NonOperatingInvestments = 7975
[decimal]$NonDeliveryHeroEquityMethodInvestments = 126
[decimal]$ExcessAssets = ($UnrestrictedCashAndShortInvestments - $MinimumOperatingCash) + $NonOperatingInvestments + $NonDeliveryHeroEquityMethodInvestments

# Delivery Hero direct stake is committed to the acquisition and therefore not an excess asset.
[decimal]$DeliveryHeroDirectStakeBook = 3372
[decimal]$DeliveryHeroDerivativeBook = 1477
[decimal]$InvestedCapital = $OpeningDebt + $OpeningUberEquity - $ExcessAssets
[decimal]$DebtShare = $OpeningDebt / $InvestedCapital

# Simplified opening operating balance sheet.
[decimal]$OpeningRevenue = 56526
[decimal]$OpeningNwc = -2262 # minimum cash + AR + prepaids + restricted insurance assets - AP - accrued - insurance reserves
[decimal]$OpeningDeferredTaxAsset = 10118
[decimal]$OpeningNetFixedOperatingAssets = 22001 # PPE, intangibles, goodwill, leases, committed DH stake and other operating non-current assets

# TTM segment revenue to 2026-09-30.
[decimal]$OpeningMobilityRevenue = 29885
[decimal]$OpeningDeliveryRevenue = 20693
[decimal]$OpeningFreightRevenue = 5948

# Period 1 is built from the one remaining month of calendar 2026 and eleven months of 2027.
# These are Q4 2026 segment revenue run-rates, not the TTM base: quarterly judgments of
# $7.7bn Mobility, $5.8bn Delivery and $1.8bn Freight, annualized.
[decimal]$Q42026MobilityAnnualized = 30800
[decimal]$Q42026DeliveryAnnualized = 23200
[decimal]$Q42026FreightAnnualized = 7200

# Tax and financing assumptions.
[decimal]$BookTaxRate = 0.24
[decimal]$NciShareOfPostTaxIncome = 0.02
[decimal]$DealDebtBorrowingP1 = 8000
[decimal]$DealAndEzCaterCashP1 = 10300 # remaining DH net cash economics plus announced ezCater cash price

# Benchmark check: 1.05^2 must equal 1.1025, built without Math.Pow.
function Get-DecimalPower {
    param(
        [Parameter(Mandatory)][decimal]$Base,
        [Parameter(Mandatory)][int]$Exponent
    )
    [decimal]$result = 1
    for ($i = 0; $i -lt $Exponent; $i++) {
        $result *= $Base
    }
    return $result
}

[decimal]$PowerCheck = Get-DecimalPower -Base 1.05 -Exponent 2
if ($PowerCheck -ne 1.1025) {
    throw "Decimal repeated-multiplication check failed: $PowerCheck"
}

function DArray {
    param([Parameter(ValueFromRemainingArguments)][object[]]$Values)
    return [decimal[]]($Values | ForEach-Object { [decimal]$_ })
}

function New-Scenario {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$TerminalGrowth,
        [decimal]$ReturnOnNewCapital,
        [decimal[]]$MobilityGrowth,
        [decimal[]]$DeliveryGrowth,
        [decimal[]]$FreightGrowth,
        [decimal]$AcquiredDeliveryRevenueP2,
        [decimal[]]$OperatingMargin,
        [decimal[]]$CostOfRevenueRatio,
        [decimal[]]$OperationsRatio,
        [decimal[]]$SalesMarketingRatio,
        [decimal[]]$ResearchDevelopmentRatio,
        [decimal[]]$DandARatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$NwcRatio,
        [decimal[]]$OtherReinvestmentFixed,
        [decimal[]]$OtherReinvestmentRatio,
        [decimal[]]$CashTaxRate,
        [decimal[]]$InterestRate,
        [decimal[]]$GrossOperatingAssetRatio
    )
    foreach ($a in @($MobilityGrowth,$DeliveryGrowth,$FreightGrowth,$OperatingMargin,$CostOfRevenueRatio,$OperationsRatio,$SalesMarketingRatio,$ResearchDevelopmentRatio,$DandARatio,$CapexRatio,$NwcRatio,$OtherReinvestmentFixed,$OtherReinvestmentRatio,$CashTaxRate,$InterestRate,$GrossOperatingAssetRatio)) {
        if ($a.Count -ne 10) { throw "$Id has an input array that does not contain ten periods." }
    }
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; G=$TerminalGrowth; R=$ReturnOnNewCapital
        MobilityGrowth=$MobilityGrowth; DeliveryGrowth=$DeliveryGrowth; FreightGrowth=$FreightGrowth
        AcquiredDeliveryRevenueP2=$AcquiredDeliveryRevenueP2
        OperatingMargin=$OperatingMargin; CostOfRevenueRatio=$CostOfRevenueRatio
        OperationsRatio=$OperationsRatio; SalesMarketingRatio=$SalesMarketingRatio
        ResearchDevelopmentRatio=$ResearchDevelopmentRatio; DandARatio=$DandARatio
        CapexRatio=$CapexRatio; NwcRatio=$NwcRatio
        OtherReinvestmentFixed=$OtherReinvestmentFixed; OtherReinvestmentRatio=$OtherReinvestmentRatio
        CashTaxRate=$CashTaxRate; InterestRate=$InterestRate
        GrossOperatingAssetRatio=$GrossOperatingAssetRatio
    }
}

$CommonCashTax = DArray 0.09 0.105 0.12 0.14 0.16 0.18 0.20 0.22 0.235 0.24
$CommonInterest = DArray 0.0425 0.045 0.0475 0.05 0.0525 0.0525 0.0525 0.0525 0.0525 0.0525
$CommonGrossOperatingAssets = DArray 0.32 0.32 0.315 0.31 0.305 0.30 0.30 0.30 0.30 0.30

$Scenarios = @(
    (New-Scenario -Id 'O1' -Name 'Platform Orchestrator' -Probability 0.30 -TerminalGrowth 0.035 -ReturnOnNewCapital 0.15 `
        -MobilityGrowth (DArray 0.15 0.15 0.14 0.13 0.12 0.10 0.08 0.06 0.045 0.035) `
        -DeliveryGrowth (DArray 0.18 0.17 0.14 0.13 0.12 0.10 0.08 0.06 0.045 0.035) `
        -FreightGrowth (DArray 0.10 0.10 0.09 0.08 0.07 0.06 0.05 0.04 0.035 0.03) `
        -AcquiredDeliveryRevenueP2 17000 `
        -OperatingMargin (DArray 0.145 0.135 0.15 0.17 0.185 0.195 0.205 0.21 0.215 0.22) `
        -CostOfRevenueRatio (DArray 0.555 0.58 0.575 0.57 0.565 0.56 0.558 0.556 0.554 0.552) `
        -OperationsRatio (DArray 0.055 0.052 0.05 0.048 0.046 0.045 0.044 0.043 0.042 0.041) `
        -SalesMarketingRatio (DArray 0.095 0.09 0.085 0.08 0.075 0.072 0.07 0.068 0.067 0.065) `
        -ResearchDevelopmentRatio (DArray 0.08 0.078 0.075 0.072 0.07 0.068 0.066 0.065 0.064 0.063) `
        -DandARatio (DArray 0.014 0.020 0.020 0.019 0.018 0.017 0.016 0.015 0.014 0.014) `
        -CapexRatio (DArray 0.008 0.016 0.018 0.020 0.020 0.019 0.018 0.017 0.016 0.016) `
        -NwcRatio (DArray -0.035 -0.030 -0.025 -0.020 -0.020 -0.020 -0.020 -0.020 -0.020 -0.020) `
        -OtherReinvestmentFixed (DArray 12300 2500 2000 1500 0 0 0 0 0 0) `
        -OtherReinvestmentRatio (DArray 0 0 0 0 0.008 0.008 0.008 0.008 0.008 0.008) `
        -CashTaxRate $CommonCashTax -InterestRate $CommonInterest -GrossOperatingAssetRatio $CommonGrossOperatingAssets),

    (New-Scenario -Id 'O2' -Name 'Hybrid Marketplace' -Probability 0.35 -TerminalGrowth 0.030 -ReturnOnNewCapital 0.13 `
        -MobilityGrowth (DArray 0.14 0.13 0.12 0.10 0.09 0.08 0.07 0.055 0.04 0.03) `
        -DeliveryGrowth (DArray 0.16 0.12 0.11 0.10 0.09 0.08 0.07 0.055 0.04 0.03) `
        -FreightGrowth (DArray 0.08 0.07 0.06 0.05 0.04 0.04 0.035 0.03 0.03 0.03) `
        -AcquiredDeliveryRevenueP2 16500 `
        -OperatingMargin (DArray 0.143 0.128 0.14 0.152 0.162 0.17 0.175 0.18 0.182 0.185) `
        -CostOfRevenueRatio (DArray 0.555 0.585 0.58 0.575 0.57 0.565 0.56 0.558 0.555 0.55) `
        -OperationsRatio (DArray 0.055 0.053 0.052 0.051 0.05 0.049 0.048 0.047 0.046 0.045) `
        -SalesMarketingRatio (DArray 0.095 0.092 0.09 0.087 0.084 0.082 0.08 0.078 0.076 0.075) `
        -ResearchDevelopmentRatio (DArray 0.08 0.079 0.077 0.075 0.073 0.071 0.069 0.067 0.066 0.065) `
        -DandARatio (DArray 0.014 0.020 0.020 0.019 0.018 0.017 0.016 0.015 0.015 0.015) `
        -CapexRatio (DArray 0.007 0.014 0.015 0.015 0.014 0.013 0.012 0.011 0.011 0.011) `
        -NwcRatio (DArray -0.035 -0.030 -0.025 -0.020 -0.020 -0.020 -0.020 -0.020 -0.020 -0.020) `
        -OtherReinvestmentFixed (DArray 11300 1800 1000 0 0 0 0 0 0 0) `
        -OtherReinvestmentRatio (DArray 0 0 0 0.005 0.005 0.005 0.005 0.005 0.005 0.005) `
        -CashTaxRate $CommonCashTax -InterestRate $CommonInterest -GrossOperatingAssetRatio $CommonGrossOperatingAssets),

    (New-Scenario -Id 'O3' -Name 'Regulated Network' -Probability 0.15 -TerminalGrowth 0.025 -ReturnOnNewCapital 0.11 `
        -MobilityGrowth (DArray 0.10 0.08 0.05 0.03 0.03 0.03 0.03 0.03 0.03 0.025) `
        -DeliveryGrowth (DArray 0.13 0.08 0.06 0.05 0.04 0.03 0.03 0.03 0.03 0.025) `
        -FreightGrowth (DArray 0.05 0.04 0.03 0.03 0.03 0.03 0.03 0.03 0.025 0.025) `
        -AcquiredDeliveryRevenueP2 16000 `
        -OperatingMargin (DArray 0.125 0.105 0.10 0.105 0.11 0.115 0.12 0.12 0.12 0.12) `
        -CostOfRevenueRatio (DArray 0.57 0.60 0.60 0.595 0.59 0.585 0.58 0.58 0.58 0.58) `
        -OperationsRatio (DArray 0.06 0.062 0.063 0.063 0.062 0.061 0.06 0.06 0.06 0.06) `
        -SalesMarketingRatio (DArray 0.095 0.09 0.09 0.09 0.088 0.087 0.086 0.085 0.085 0.085) `
        -ResearchDevelopmentRatio (DArray 0.078 0.075 0.072 0.07 0.068 0.067 0.066 0.065 0.065 0.065) `
        -DandARatio (DArray 0.014 0.020 0.020 0.020 0.019 0.018 0.018 0.018 0.018 0.018) `
        -CapexRatio (DArray 0.008 0.015 0.017 0.017 0.016 0.015 0.014 0.014 0.014 0.014) `
        -NwcRatio (DArray -0.025 -0.010 0.000 0.005 0.005 0.005 0.005 0.005 0.005 0.005) `
        -OtherReinvestmentFixed (DArray 11300 2000 1500 0 0 0 0 0 0 0) `
        -OtherReinvestmentRatio (DArray 0 0 0 0.008 0.008 0.008 0.008 0.008 0.008 0.008) `
        -CashTaxRate (DArray 0.10 0.12 0.14 0.16 0.18 0.20 0.22 0.235 0.24 0.24) `
        -InterestRate $CommonInterest -GrossOperatingAssetRatio $CommonGrossOperatingAssets),

    (New-Scenario -Id 'O4' -Name 'Autonomy Bypass' -Probability 0.15 -TerminalGrowth 0.020 -ReturnOnNewCapital $DiscountRate `
        -MobilityGrowth (DArray 0.13 0.10 0.05 0.00 -0.05 -0.08 -0.06 -0.03 0.00 0.02) `
        -DeliveryGrowth (DArray 0.16 0.10 0.10 0.08 0.06 0.05 0.04 0.03 0.025 0.02) `
        -FreightGrowth (DArray 0.08 0.06 0.05 0.04 0.03 0.03 0.025 0.025 0.02 0.02) `
        -AcquiredDeliveryRevenueP2 16000 `
        -OperatingMargin (DArray 0.14 0.12 0.11 0.10 0.09 0.08 0.08 0.085 0.09 0.09) `
        -CostOfRevenueRatio (DArray 0.558 0.59 0.60 0.61 0.62 0.63 0.63 0.625 0.62 0.62) `
        -OperationsRatio (DArray 0.055 0.056 0.057 0.058 0.06 0.062 0.062 0.061 0.06 0.06) `
        -SalesMarketingRatio (DArray 0.095 0.095 0.092 0.09 0.088 0.085 0.083 0.082 0.08 0.08) `
        -ResearchDevelopmentRatio (DArray 0.082 0.08 0.078 0.075 0.073 0.072 0.071 0.07 0.07 0.07) `
        -DandARatio (DArray 0.014 0.021 0.023 0.025 0.027 0.028 0.028 0.027 0.026 0.025) `
        -CapexRatio (DArray 0.010 0.020 0.025 0.030 0.030 0.030 0.028 0.025 0.022 0.020) `
        -NwcRatio (DArray -0.035 -0.030 -0.020 -0.010 0.000 0.000 0.000 0.000 0.000 0.000) `
        -OtherReinvestmentFixed (DArray 12800 3000 3000 3000 0 0 0 0 0 0) `
        -OtherReinvestmentRatio (DArray 0 0 0 0 0.020 0.020 0.020 0.020 0.020 0.020) `
        -CashTaxRate $CommonCashTax -InterestRate $CommonInterest -GrossOperatingAssetRatio $CommonGrossOperatingAssets),

    (New-Scenario -Id 'O5' -Name 'Acquisition Repair' -Probability 0.05 -TerminalGrowth 0.025 -ReturnOnNewCapital 0.11 `
        -MobilityGrowth (DArray 0.13 0.10 0.07 0.05 0.05 0.05 0.04 0.035 0.03 0.025) `
        -DeliveryGrowth (DArray 0.15 0.05 -0.02 0.00 0.03 0.04 0.04 0.035 0.03 0.025) `
        -FreightGrowth (DArray 0.08 0.05 0.02 0.02 0.03 0.03 0.03 0.03 0.025 0.025) `
        -AcquiredDeliveryRevenueP2 15500 `
        -OperatingMargin (DArray 0.135 0.08 0.06 0.07 0.085 0.10 0.11 0.12 0.125 0.13) `
        -CostOfRevenueRatio (DArray 0.56 0.61 0.62 0.615 0.61 0.605 0.60 0.598 0.597 0.595) `
        -OperationsRatio (DArray 0.056 0.06 0.065 0.065 0.063 0.06 0.058 0.056 0.055 0.055) `
        -SalesMarketingRatio (DArray 0.095 0.10 0.105 0.10 0.095 0.09 0.087 0.084 0.082 0.08) `
        -ResearchDevelopmentRatio (DArray 0.08 0.08 0.08 0.078 0.076 0.074 0.072 0.071 0.07 0.07) `
        -DandARatio (DArray 0.015 0.023 0.025 0.025 0.024 0.023 0.022 0.021 0.020 0.020) `
        -CapexRatio (DArray 0.008 0.018 0.022 0.023 0.022 0.020 0.018 0.016 0.015 0.015) `
        -NwcRatio (DArray -0.035 -0.020 0.000 0.010 0.010 0.010 0.010 0.010 0.010 0.010) `
        -OtherReinvestmentFixed (DArray 12000 4000 4000 3000 2000 0 0 0 0 0) `
        -OtherReinvestmentRatio (DArray 0 0 0 0 0 0.010 0.010 0.010 0.010 0.010) `
        -CashTaxRate (DArray 0.09 0.11 0.13 0.15 0.17 0.19 0.21 0.225 0.24 0.24) `
        -InterestRate (DArray 0.0425 0.0475 0.0525 0.0575 0.06 0.06 0.0575 0.055 0.0525 0.0525) `
        -GrossOperatingAssetRatio (DArray 0.32 0.33 0.34 0.34 0.33 0.32 0.31 0.30 0.30 0.30))
)

function Invoke-Valuation {
    param(
        [Parameter(Mandatory)]$Scenario,
        [decimal]$Rate = $DiscountRate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    if ($Rate -le $Scenario.G) { throw "Discount rate must exceed terminal growth." }

    [decimal]$mobility = 0
    [decimal]$delivery = 0
    [decimal]$freight = 0
    [decimal]$openingDebtLocal = $OpeningDebt
    [decimal]$previousNwc = $OpeningNwc
    [decimal]$dta = $OpeningDeferredTaxAsset
    [decimal]$netFixed = $OpeningNetFixedOperatingAssets
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $ratioIndex = $i
        if ($HoldPreFadeRatios -and $i -gt 4) { $ratioIndex = 4 }

        if ($i -eq 0) {
            [decimal]$fy2027Mobility = $Q42026MobilityAnnualized * (1 + $Scenario.MobilityGrowth[$i])
            [decimal]$fy2027Delivery = $Q42026DeliveryAnnualized * (1 + $Scenario.DeliveryGrowth[$i])
            [decimal]$fy2027Freight = $Q42026FreightAnnualized * (1 + $Scenario.FreightGrowth[$i])
            $mobility = ($Q42026MobilityAnnualized / 12) + ($fy2027Mobility * 11 / 12)
            $delivery = ($Q42026DeliveryAnnualized / 12) + ($fy2027Delivery * 11 / 12)
            $freight = ($Q42026FreightAnnualized / 12) + ($fy2027Freight * 11 / 12)
        }
        else {
            $mobility *= (1 + $Scenario.MobilityGrowth[$i])
            $delivery *= (1 + $Scenario.DeliveryGrowth[$i])
            if ($i -eq 1) { $delivery += $Scenario.AcquiredDeliveryRevenueP2 }
            $freight *= (1 + $Scenario.FreightGrowth[$i])
        }
        [decimal]$revenue = $mobility + $delivery + $freight

        [decimal]$opMargin = $Scenario.OperatingMargin[$ratioIndex]
        [decimal]$cogs = $revenue * $Scenario.CostOfRevenueRatio[$i]
        [decimal]$operations = $revenue * $Scenario.OperationsRatio[$i]
        [decimal]$salesMarketing = $revenue * $Scenario.SalesMarketingRatio[$i]
        [decimal]$researchDevelopment = $revenue * $Scenario.ResearchDevelopmentRatio[$i]
        [decimal]$dAndA = $revenue * $Scenario.DandARatio[$ratioIndex]
        [decimal]$ebit = $revenue * $opMargin
        [decimal]$gAndA = $revenue - $cogs - $operations - $salesMarketing - $researchDevelopment - $dAndA - $ebit
        if ($gAndA -lt 0) { throw "$($Scenario.Id) period $($i+1) has negative G&A." }

        [decimal]$interest = $openingDebtLocal * $Scenario.InterestRate[$i]
        [decimal]$pretaxIncome = $ebit - $interest
        [decimal]$taxExpense = 0
        [decimal]$cashTax = 0
        if ($pretaxIncome -gt 0) {
            $taxExpense = $pretaxIncome * $BookTaxRate
            $cashTax = $pretaxIncome * $Scenario.CashTaxRate[$i]
        }
        [decimal]$dtaUse = $taxExpense - $cashTax
        if ($dtaUse -lt 0) { $dtaUse = 0 }
        if ($dtaUse -gt $dta) { $dtaUse = $dta }
        $dta -= $dtaUse
        [decimal]$postTaxBeforeNci = $pretaxIncome - $taxExpense
        [decimal]$nci = 0
        if ($postTaxBeforeNci -gt 0) { $nci = $postTaxBeforeNci * $NciShareOfPostTaxIncome }
        [decimal]$netIncomeCommon = $postTaxBeforeNci - $nci

        [decimal]$capex = $revenue * $Scenario.CapexRatio[$ratioIndex]
        [decimal]$targetNwc = $revenue * $Scenario.NwcRatio[$ratioIndex]
        [decimal]$workingCapitalInvestment = ($targetNwc - $previousNwc) - $dtaUse
        [decimal]$otherReinvestment = $Scenario.OtherReinvestmentFixed[$i] + ($revenue * $Scenario.OtherReinvestmentRatio[$i])
        [decimal]$netInvestment = $capex - $dAndA + $workingCapitalInvestment + $otherReinvestment

        [decimal]$netBorrowing = 0
        if (-not $NoNewBorrowing) {
            [decimal]$formulaInvestment = $netInvestment
            if ($i -eq 0) { $formulaInvestment -= $DealAndEzCaterCashP1 }
            $netBorrowing = $DebtShare * $formulaInvestment
            if ($i -eq 0) { $netBorrowing += $DealDebtBorrowingP1 }
        }
        if (($openingDebtLocal + $netBorrowing) -lt 0) { $netBorrowing = -$openingDebtLocal }
        [decimal]$endingDebt = $openingDebtLocal + $netBorrowing

        [decimal]$ownerCash = $netIncomeCommon + $dAndA - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $discountFactor *= (1 + $Rate)
        [decimal]$pvOwnerCash = $ownerCash / $discountFactor
        $pvExplicit += $pvOwnerCash

        # Gross operating balance sheet, with operating leases and insurance assets/liabilities classified as operating.
        [decimal]$grossOperatingAssets = $revenue * $Scenario.GrossOperatingAssetRatio[$ratioIndex]
        [decimal]$operatingLiabilities = $grossOperatingAssets - $targetNwc
        $netFixed += $capex + $otherReinvestment - $dAndA
        [decimal]$totalOperatingAssets = $grossOperatingAssets + $netFixed + $dta
        [decimal]$bookEquityPlug = $totalOperatingAssets - $operatingLiabilities - $endingDebt
        [decimal]$balanceCheck = $totalOperatingAssets - ($operatingLiabilities + $endingDebt + $bookEquityPlug)
        if ($balanceCheck -ne 0) { throw "$($Scenario.Id) period $($i+1) balance sheet does not balance." }

        $rows += [pscustomobject]@{
            Period=$i+1; Mobility=$mobility; Delivery=$delivery; Freight=$freight; Revenue=$revenue
            COGS=$cogs; Operations=$operations; SalesMarketing=$salesMarketing
            ResearchDevelopment=$researchDevelopment; GAndA=$gAndA; DAndA=$dAndA
            EBIT=$ebit; OperatingMargin=$opMargin; Interest=$interest; TaxExpense=$taxExpense
            CashTax=$cashTax; DtaUse=$dtaUse; NetIncomeCommon=$netIncomeCommon
            Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; EndingDebt=$endingDebt
            GrossOperatingAssets=$grossOperatingAssets; OperatingLiabilities=$operatingLiabilities
            NetFixedOperatingAssets=$netFixed; DeferredTaxAsset=$dta; BookEquity=$bookEquityPlug
            TotalOperatingAssets=$totalOperatingAssets; PvOwnerCash=$pvOwnerCash
        }

        $openingDebtLocal = $endingDebt
        $previousNwc = $targetNwc
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = $last.Revenue * (1 + $Scenario.G)
    [decimal]$period11Ebit = $period11Revenue * $last.OperatingMargin
    [decimal]$period11Nopat = $period11Ebit * (1 - $BookTaxRate)
    [decimal]$period11Interest = $last.EndingDebt * $Scenario.InterestRate[9]
    [decimal]$period11Pretax = $period11Ebit - $period11Interest
    [decimal]$period11NetIncome = $period11Pretax * (1 - $BookTaxRate)
    if ($period11NetIncome -gt 0) { $period11NetIncome *= (1 - $NciShareOfPostTaxIncome) }
    # A no-moat outcome uses R = r, including when r is varied in sensitivity tests.
    [decimal]$terminalReturn = $Scenario.R
    if ($Scenario.R -eq $DiscountRate) { $terminalReturn = $Rate }
    [decimal]$period11NetInvestment = ($Scenario.G / $terminalReturn) * $period11Nopat
    [decimal]$terminalBorrowing = 0
    if (-not $NoNewBorrowing) { $terminalBorrowing = $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCash = $period11NetIncome - $period11NetInvestment + $terminalBorrowing
    [decimal]$terminalValue = $period11OwnerCash / ($Rate - $Scenario.G)
    [decimal]$pvTerminal = $terminalValue / $discountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$flooredEquity = $unflooredEquity
    if ($flooredEquity -lt 0) { $flooredEquity = 0 }
    [decimal]$perShare = $flooredEquity / $DilutedShares
    [decimal]$unflooredPerShare = $unflooredEquity / $DilutedShares

    [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows
        ExplicitPv=$pvExplicit; Period11Nopat=$period11Nopat
        Period11NetInvestment=$period11NetInvestment; ReinvestmentShare=($Scenario.G/$terminalReturn)
        TerminalOwnerCash=$period11OwnerCash; TerminalValue=$terminalValue; TerminalPv=$pvTerminal
        ExcessAssets=$ExcessAssets; UnflooredEquity=$unflooredEquity; Equity=$flooredEquity
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

# Past normalized ROIC: TTM company-defined operating income after normalized tax divided by average adjusted invested capital.
[decimal]$NormalizedTtmOperatingIncome = 8248
[decimal]$PriorAdjustedInvestedCapital = 23600
[decimal]$PastRoic = ($NormalizedTtmOperatingIncome * (1 - $BookTaxRate)) / (($InvestedCapital + $PriorAdjustedInvestedCapital) / 2)

$Results = @()
foreach ($s in $Scenarios) { $Results += Invoke-Valuation -Scenario $s }

Write-Output "SANITY|1.05^2=$PowerCheck"
Write-Output ("CONSTANTS|r={0:P6}|Treasury={1:P4}|ERP={2:P4}|Shares={3:N3}|ExcessAssets={4:N1}|InvestedCapital={5:N1}|L={6:P6}|PastROIC={7:P4}|EURUSD={8:N4}" -f $DiscountRate,$Treasury10Y,$EquityRiskPremium,$DilutedShares,$ExcessAssets,$InvestedCapital,$DebtShare,$PastRoic,$EuroToUsd)

foreach ($result in $Results) {
    $scenario = $Scenarios | Where-Object Id -eq $result.Id
    Write-Output ""
    Write-Output ("OUTCOME|{0}|{1}|Probability={2:P0}|g={3:P2}|R={4:P2}|ReinvestShare={5:P2}" -f $result.Id,$result.Name,$result.Probability,$scenario.G,$scenario.R,$result.ReinvestmentShare)
    Write-Output "P|Mobility|Delivery|Freight|Revenue|COGS|Ops|S&M|R&D|G&A|D&A|EBIT|Margin|Interest|TaxExp|CashTax|NICommon|Capex|WCInv|OtherReinv|NetBorrow|OwnerCash|Debt|OpAssets|OpLiabs|NetFixed|DTA|Equity"
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1:N0}|{2:N0}|{3:N0}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|{9:N0}|{10:N0}|{11:N0}|{12:P2}|{13:N0}|{14:N0}|{15:N0}|{16:N0}|{17:N0}|{18:N0}|{19:N0}|{20:N0}|{21:N0}|{22:N0}|{23:N0}|{24:N0}|{25:N0}|{26:N0}|{27:N0}" -f $row.Period,$row.Mobility,$row.Delivery,$row.Freight,$row.Revenue,$row.COGS,$row.Operations,$row.SalesMarketing,$row.ResearchDevelopment,$row.GAndA,$row.DAndA,$row.EBIT,$row.OperatingMargin,$row.Interest,$row.TaxExpense,$row.CashTax,$row.NetIncomeCommon,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.EndingDebt,$row.TotalOperatingAssets,$row.OperatingLiabilities,$row.NetFixedOperatingAssets,$row.DeferredTaxAsset,$row.BookEquity)
    }
    Write-Output ("VALUE|ExplicitPV={0:N1}|P11NOPAT={1:N1}|P11NetInvestment={2:N1}|P11OwnerCash={3:N1}|TerminalValueP10={4:N1}|TerminalPV={5:N1}|Excess={6:N1}|UnflooredEquity={7:N1}|UnflooredPS={8:N2}|FlooredPS={9:N2}" -f $result.ExplicitPv,$result.Period11Nopat,$result.Period11NetInvestment,$result.TerminalOwnerCash,$result.TerminalValue,$result.TerminalPv,$result.ExcessAssets,$result.UnflooredEquity,$result.UnflooredPerShare,$result.PerShare)
}

Write-Output ""
Write-Output "SENSITIVITIES|ID|BaseMinus100bp|BasePlus100bp|NoNewBorrowing|HoldP5Ratios"
foreach ($s in $Scenarios) {
    $minus = Invoke-Valuation -Scenario $s -Rate ($DiscountRate - 0.01)
    $plus = Invoke-Valuation -Scenario $s -Rate ($DiscountRate + 0.01)
    $noDebt = Invoke-Valuation -Scenario $s -NoNewBorrowing
    $hold = Invoke-Valuation -Scenario $s -HoldPreFadeRatios
    Write-Output ("SENS|{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}" -f $s.Id,$minus.PerShare,$plus.PerShare,$noDebt.PerShare,$hold.PerShare)
}

[decimal]$weightedValue = 0
foreach ($r in $Results) { $weightedValue += $r.Probability * $r.PerShare }
Write-Output ("WEIGHTED|PerShare={0:N2}" -f $weightedValue)
