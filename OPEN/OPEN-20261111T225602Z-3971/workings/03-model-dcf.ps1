# Opendoor Technologies Inc. (OPEN) model-stage calculations
# All financial statement amounts are USD millions except per-share amounts and home counts.
# Period 1 ends 2027-11-11; Period 10 ends 2036-11-11.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return [decimal]100 * $Numerator / $Denominator
}

function Discount-Factor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $factor *= ([decimal]1 + $Rate) }
    }
    return $factor
}

function New-DecimalArray([string]$Values) {
    $result = @()
    foreach ($value in $Values.Split(',')) { $result += (Dec $value.Trim()) }
    return $result
}

Write-Output 'Arithmetic test'
$testRate = (Dec '0.0498') + (Dec '0.0441')
$testFactor = Discount-Factor $testRate 2
Write-Output ("0.0498 + 0.0441 = {0}; expected 0.0939; pass={1}" -f $testRate, ($testRate -eq (Dec '0.0939')))
Write-Output ("Two-period factor at 9.39% = {0}; expected 1.19661721; pass={1}" -f $testFactor, ($testFactor -eq (Dec '1.19661721')))

# Common constants.
$valuationDate = [datetime]'2026-11-11'
$treasury10Year = Dec '0.0498'
$impliedErp = Dec '0.0441'
$r = $treasury10Year + $impliedErp
$terminalGrowth = Dec '0.025'
$dilutedShares = Dec '961.776919'
$excessAssets = Dec '483'
$minimumOperatingCash = Dec '500'

# September 30, 2026 reported operating balance sheet.
$reportedDebt = Dec '3062'
$reportedEquity = Dec '592'
$reportedInvestedCapital = $reportedDebt + $reportedEquity - $excessAssets
$L = $reportedDebt / $reportedInvestedCapital
$reportedNetFixedAssets = Dec '46' # PP&E 25 + ROU 9 + goodwill 7 + intangibles 5.
$reportedOperatingWorkingCapital = $reportedInvestedCapital - $reportedNetFixedAssets

# October 1-November 11 valuation-date roll-forward. Q4 guidance applies to the full quarter;
# 41/92 is treated as already elapsed and is never discounted as a future receipt.
$elapsedQ4Fraction = (Dec '41') / (Dec '92')
$remainingQ4Fraction = [decimal]1 - $elapsedQ4Fraction
$q4GuidedRevenueFloor = (Dec '736') * (Dec '1.40')
$q4GuidedAdjEbitdaMidpoint = (Dec '-77.5')
$q4GuidedSbc = Dec '90'
$q4EstimatedDandA = Dec '8'
$q4EstimatedCapex = Dec '4'
$q4EstimatedWorkingCapitalInvestment = Dec '800'
$q4EstimatedInterest = Dec '45'
$q4EstimatedTax = Dec '1'
$q4EstimatedNetIncome = $q4GuidedAdjEbitdaMidpoint - $q4GuidedSbc - $q4EstimatedDandA - $q4EstimatedInterest - $q4EstimatedTax
$q4EstimatedNetInvestment = $q4EstimatedCapex - $q4EstimatedDandA + $q4EstimatedWorkingCapitalInvestment
$q4EstimatedNetBorrowing = $L * $q4EstimatedNetInvestment
$q4EstimatedOwnerCash = $q4EstimatedNetIncome + $q4EstimatedDandA - $q4EstimatedCapex - $q4EstimatedWorkingCapitalInvestment + $q4EstimatedNetBorrowing
$postBalanceSheetOwnerCashAdjustment = $elapsedQ4Fraction * $q4EstimatedOwnerCash
$openingInvestedCapital = $reportedInvestedCapital + ($elapsedQ4Fraction * $q4EstimatedNetInvestment)
$openingDebt = $reportedDebt + ($elapsedQ4Fraction * $q4EstimatedNetBorrowing)
$openingNetFixedAssets = $reportedNetFixedAssets + ($elapsedQ4Fraction * ($q4EstimatedCapex - $q4EstimatedDandA))
$openingOperatingWorkingCapital = $openingInvestedCapital - $openingNetFixedAssets

# Federal NOL from the 2025 10-K. The explicit forecast applies the 80% limitation to
# positive taxable income while NOL remains. Terminal cash tax is normalized to 25%.
$openingFederalNol = Dec '3000'
$statutoryTaxRate = Dec '0.25'
$nolTaxableShare = Dec '0.20'

function New-Scenario {
    param(
        [string]$ID,
        [string]$Name,
        [decimal]$Probability,
        [string]$TerminalType,
        [string]$Homes,
        [string]$PriceGrowth,
        [string]$FeeRevenue,
        [string]$HomeContributionMargin,
        [string]$FeeContributionMargin,
        [string]$CashOperatingExpense,
        [string]$Sbc,
        [string]$DandA,
        [string]$Capex,
        [string]$WorkingCapitalRatio,
        [string]$FinancingShare,
        [string]$InterestRate,
        [int]$EventYear = 0
    )
    return [ordered]@{
        ID = $ID
        Name = $Name
        Probability = $Probability
        TerminalType = $TerminalType
        Homes = New-DecimalArray $Homes
        PriceGrowth = New-DecimalArray $PriceGrowth
        FeeRevenue = New-DecimalArray $FeeRevenue
        HomeContributionMargin = New-DecimalArray $HomeContributionMargin
        FeeContributionMargin = New-DecimalArray $FeeContributionMargin
        CashOperatingExpense = New-DecimalArray $CashOperatingExpense
        Sbc = New-DecimalArray $Sbc
        DandA = New-DecimalArray $DandA
        Capex = New-DecimalArray $Capex
        WorkingCapitalRatio = New-DecimalArray $WorkingCapitalRatio
        FinancingShare = New-DecimalArray $FinancingShare
        InterestRate = New-DecimalArray $InterestRate
        EventYear = $EventYear
    }
}

$lText = $L.ToString([Globalization.CultureInfo]::InvariantCulture)

$scenarios = @(
    (New-Scenario -ID 'A' -Name 'Fee Platform' -Probability (Dec '0.18') -TerminalType 'Perpetuity' `
        -Homes '9000,7200,5500,4200,3200,2600,2200,2000,1900,1900' `
        -PriceGrowth '0,0.025,0.025,0.025,0.025,0.025,0.024,0.023,0.022,0.025' `
        -FeeRevenue '100,220,380,560,760,950,1100,1220,1300,1332.5' `
        -HomeContributionMargin '0.030,0.035,0.040,0.042,0.043,0.044,0.045,0.045,0.045,0.045' `
        -FeeContributionMargin '0.15,0.19,0.23,0.26,0.28,0.30,0.31,0.32,0.33,0.33' `
        -CashOperatingExpense '270,250,225,205,190,180,170,165,160,155' `
        -Sbc '250,180,125,90,70,55,45,40,36,35' `
        -DandA '25,24,24,24,25,26,27,28,29,30' `
        -Capex '18,18,19,20,22,24,26,28,30,32' `
        -WorkingCapitalRatio '0.50,0.46,0.42,0.38,0.35,0.33,0.31,0.30,0.30,0.30' `
        -FinancingShare "$lText,$lText,0.90,0.80,0.70,0.60,0.50,0.40,0.30,0.20" `
        -InterestRate '0.055,0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050'),
    (New-Scenario -ID 'B' -Name 'Integrated Hybrid' -Probability (Dec '0.20') -TerminalType 'Perpetuity' `
        -Homes '12000,14500,16500,18000,19500,20500,21500,22000,22300,22500' `
        -PriceGrowth '0,0.025,0.025,0.025,0.025,0.025,0.024,0.023,0.022,0.025' `
        -FeeRevenue '100,150,220,300,400,510,620,720,800,850' `
        -HomeContributionMargin '0.035,0.042,0.048,0.053,0.057,0.060,0.061,0.062,0.062,0.062' `
        -FeeContributionMargin '0.20,0.22,0.24,0.25,0.26,0.27,0.28,0.29,0.30,0.30' `
        -CashOperatingExpense '270,265,265,270,275,280,285,290,295,300' `
        -Sbc '250,190,150,130,120,115,112,110,110,110' `
        -DandA '27,30,34,38,42,46,50,54,58,60' `
        -Capex '20,25,32,40,48,55,62,68,73,78' `
        -WorkingCapitalRatio '0.65,0.55,0.48,0.42,0.38,0.35,0.33,0.31,0.30,0.30' `
        -FinancingShare "$lText,$lText,$lText,$lText,$lText,$lText,$lText,$lText,$lText,$lText" `
        -InterestRate '0.055,0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050'),
    (New-Scenario -ID 'C' -Name 'Underwriting Scale' -Probability (Dec '0.10') -TerminalType 'Perpetuity' `
        -Homes '13000,17500,21500,24500,27500,30000,32000,33500,34200,34500' `
        -PriceGrowth '0,0.025,0.025,0.025,0.025,0.025,0.024,0.023,0.022,0.025' `
        -FeeRevenue '80,100,130,160,200,240,280,320,360,400' `
        -HomeContributionMargin '0.035,0.045,0.052,0.058,0.062,0.065,0.065,0.065,0.065,0.065' `
        -FeeContributionMargin '0.20,0.22,0.24,0.25,0.26,0.27,0.28,0.29,0.30,0.30' `
        -CashOperatingExpense '236,240,245,250,255,260,262,265,268,270' `
        -Sbc '250,190,145,120,105,95,90,90,95,100' `
        -DandA '28,34,42,50,58,65,70,75,78,80' `
        -Capex '22,30,40,50,62,72,80,88,94,100' `
        -WorkingCapitalRatio '0.70,0.58,0.48,0.41,0.36,0.33,0.31,0.29,0.28,0.28' `
        -FinancingShare "$lText,$lText,$lText,$lText,$lText,$lText,$lText,$lText,$lText,$lText" `
        -InterestRate '0.055,0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050'),
    (New-Scenario -ID 'D' -Name 'Marginal Survivor' -Probability (Dec '0.26') -TerminalType 'Perpetuity' `
        -Homes '11000,10500,11000,11200,11000,11200,11500,11700,11800,11850' `
        -PriceGrowth '0,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.025' `
        -FeeRevenue '70,90,120,150,180,210,240,270,300,330' `
        -HomeContributionMargin '0.032,0.030,0.035,0.038,0.040,0.042,0.043,0.044,0.045,0.045' `
        -FeeContributionMargin '0.18,0.19,0.20,0.21,0.22,0.23,0.24,0.25,0.27,0.30' `
        -CashOperatingExpense '313,290,270,250,230,215,200,185,165,143' `
        -Sbc '250,200,165,135,110,90,78,70,60,50' `
        -DandA '27,28,30,32,34,35,36,38,39,40' `
        -Capex '18,28,30,32,34,35,36,38,39,40' `
        -WorkingCapitalRatio '0.60,0.55,0.50,0.46,0.43,0.40,0.38,0.36,0.35,0.35' `
        -FinancingShare "$lText,0.95,0.92,0.90,0.88,0.85,0.82,0.80,0.80,0.80" `
        -InterestRate '0.060,0.060,0.061,0.062,0.063,0.064,0.065,0.065,0.065,0.065'),
    (New-Scenario -ID 'E' -Name 'Controlled Runoff' -Probability (Dec '0.18') -TerminalType 'Liquidation' `
        -Homes '6200,4000,2200,1000,300,0,0,0,0,0' `
        -PriceGrowth '0,0.010,0.010,0.010,0.010,0,0,0,0,0' `
        -FeeRevenue '50,60,70,80,90,100,105,105,100,95' `
        -HomeContributionMargin '0.000,-0.010,0.000,0.010,0.020,0,0,0,0,0' `
        -FeeContributionMargin '0.15,0.16,0.17,0.18,0.19,0.20,0.20,0.20,0.20,0.20' `
        -CashOperatingExpense '250,220,180,140,110,90,80,75,72,70' `
        -Sbc '220,170,120,80,50,30,25,20,20,20' `
        -DandA '25,22,18,8,4,3,3,3,3,3' `
        -Capex '10,8,6,5,4,3,3,3,3,3' `
        -WorkingCapitalRatio '0.35,0.28,0.20,0.15,0.10,0,0,0,0,0' `
        -FinancingShare "$lText,$lText,$lText,$lText,$lText,$lText,$lText,$lText,$lText,$lText" `
        -InterestRate '0.065,0.067,0.070,0.072,0.075,0.075,0.075,0.075,0.075,0.075'),
    (New-Scenario -ID 'F' -Name 'Restructuring' -Probability (Dec '0.08') -TerminalType 'Restructuring' `
        -Homes '4600,1200,0,0,0,0,0,0,0,0' `
        -PriceGrowth '0,0.025,0,0,0,0,0,0,0,0' `
        -FeeRevenue '50,20,0,0,0,0,0,0,0,0' `
        -HomeContributionMargin '-0.020,-0.040,0,0,0,0,0,0,0,0' `
        -FeeContributionMargin '0.10,0.10,0,0,0,0,0,0,0,0' `
        -CashOperatingExpense '250,100,0,0,0,0,0,0,0,0' `
        -Sbc '200,60,0,0,0,0,0,0,0,0' `
        -DandA '20,10,0,0,0,0,0,0,0,0' `
        -Capex '5,2,0,0,0,0,0,0,0,0' `
        -WorkingCapitalRatio '0.58,0.20,0,0,0,0,0,0,0,0' `
        -FinancingShare "$lText,$lText,0,0,0,0,0,0,0,0" `
        -InterestRate '0.070,0.080,0,0,0,0,0,0,0,0' -EventYear 2)
)

function Invoke-Scenario {
    param(
        $Scenario,
        [decimal]$DiscountRate,
        [bool]$ZeroNetBorrowing = $false
    )

    $rows = @()
    [decimal]$price = Dec '0.375'
    [decimal]$priorWc = $openingOperatingWorkingCapital
    [decimal]$priorNfa = $openingNetFixedAssets
    [decimal]$priorIc = $openingInvestedCapital
    [decimal]$priorDebt = $openingDebt
    [decimal]$nol = $openingFederalNol
    [decimal]$pvExplicit = 0
    [decimal]$discountFactor = 1

    for ($index = 0; $index -lt 10; $index++) {
        $period = $index + 1
        if ($index -gt 0) { $price *= ([decimal]1 + $Scenario.PriceGrowth[$index]) }

        if (($Scenario.TerminalType -eq 'Restructuring') -and ($period -gt $Scenario.EventYear)) {
            $row = [pscustomobject]@{
                Period=$period; EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd'); Homes=0; Price=0; HomeRevenue=0; FeeRevenue=0; Revenue=0;
                ContributionProfit=0; CashOperatingExpense=0; AdjustedEbitda=0; Sbc=0; DandA=0; Ebit=0; Interest=0; PretaxIncome=0; Tax=0; NetIncome=0;
                Capex=0; WorkingCapital=0; WorkingCapitalInvestment=0; OtherReinvestment=0; NetInvestment=0; FinancingShare=0; NetBorrowing=0; OwnerCash=0;
                NetFixedAssets=0; InvestedCapital=0; Debt=0; OperatingEquity=0; Nopat=0; DiscountFactor=(Discount-Factor $DiscountRate $period); PvOwnerCash=0
            }
            $rows += $row
            continue
        }

        $homeRevenue = $Scenario.Homes[$index] * $price
        $feeRevenue = $Scenario.FeeRevenue[$index]
        $revenue = $homeRevenue + $feeRevenue
        $contributionProfit = ($homeRevenue * $Scenario.HomeContributionMargin[$index]) + ($feeRevenue * $Scenario.FeeContributionMargin[$index])
        $cashOperatingExpense = $Scenario.CashOperatingExpense[$index]
        $adjustedEbitda = $contributionProfit - $cashOperatingExpense
        $sbc = $Scenario.Sbc[$index]
        $dandA = $Scenario.DandA[$index]
        $ebit = $adjustedEbitda - $sbc - $dandA
        $nopat = if ($ebit -gt 0) { $ebit * ([decimal]1 - $statutoryTaxRate) } else { $ebit }
        $interest = $priorDebt * $Scenario.InterestRate[$index]
        $pretaxIncome = $ebit - $interest

        [decimal]$tax = 0
        if ($pretaxIncome -gt 0) {
            $shieldable = $pretaxIncome * ([decimal]1 - $nolTaxableShare)
            if ($nol -gt 0) {
                $nolUsed = if ($shieldable -lt $nol) { $shieldable } else { $nol }
                $nol -= $nolUsed
                $taxableIncome = $pretaxIncome - $nolUsed
            } else {
                $taxableIncome = $pretaxIncome
            }
            $tax = $taxableIncome * $statutoryTaxRate
        } else {
            $nol += -$pretaxIncome
        }
        $netIncome = $pretaxIncome - $tax

        $workingCapital = $minimumOperatingCash + ($homeRevenue * $Scenario.WorkingCapitalRatio[$index]) + ($feeRevenue * (Dec '0.05'))
        $workingCapitalInvestment = $workingCapital - $priorWc
        $capex = $Scenario.Capex[$index]

        # Period 10 is fully faded: capex is solved so reinvestment supports g at RONIC=r.
        if (($period -eq 10) -and ($Scenario.TerminalType -eq 'Perpetuity') -and ($nopat -gt 0)) {
            $targetReinvestment = $nopat * $terminalGrowth / $r
            $capex = $dandA + $targetReinvestment - $workingCapitalInvestment
            if ($capex -lt $dandA) { $capex = $dandA }
        }

        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $dandA + $workingCapitalInvestment + $otherReinvestment
        $financingShare = if ($ZeroNetBorrowing) { [decimal]0 } else { $Scenario.FinancingShare[$index] }
        $netBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $financingShare * $netInvestment }
        $ownerCash = $netIncome + $dandA - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $netFixedAssets = $priorNfa + $capex - $dandA
        if ($netFixedAssets -lt 0) { $netFixedAssets = 0 }
        $investedCapital = $workingCapital + $netFixedAssets
        $debt = if ($ZeroNetBorrowing) { $priorDebt } else { $priorDebt + $netBorrowing }
        if ($debt -lt 0) { $debt = 0 }
        $operatingEquity = $investedCapital - $debt

        $discountFactor *= ([decimal]1 + $DiscountRate)
        $pvOwnerCash = $ownerCash / $discountFactor
        $pvExplicit += $pvOwnerCash

        $row = [pscustomobject]@{
            Period=$period; EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd'); Homes=$Scenario.Homes[$index]; Price=$price; HomeRevenue=$homeRevenue; FeeRevenue=$feeRevenue; Revenue=$revenue;
            ContributionProfit=$contributionProfit; CashOperatingExpense=$cashOperatingExpense; AdjustedEbitda=$adjustedEbitda; Sbc=$sbc; DandA=$dandA; Ebit=$ebit; Interest=$interest; PretaxIncome=$pretaxIncome; Tax=$tax; NetIncome=$netIncome;
            Capex=$capex; WorkingCapital=$workingCapital; WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; FinancingShare=$financingShare; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash;
            NetFixedAssets=$netFixedAssets; InvestedCapital=$investedCapital; Debt=$debt; OperatingEquity=$operatingEquity; Nopat=$nopat; DiscountFactor=$discountFactor; PvOwnerCash=$pvOwnerCash
        }
        $rows += $row
        $priorWc = $workingCapital
        $priorNfa = $netFixedAssets
        $priorIc = $investedCapital
        $priorDebt = $debt
    }

    [decimal]$terminalReceipt = 0
    [decimal]$terminalValueAtPeriod10 = 0
    [decimal]$terminalRevenue = 0
    [decimal]$terminalEbit = 0
    [decimal]$terminalNopat = 0
    [decimal]$terminalDandA = 0
    [decimal]$terminalCapex = 0
    [decimal]$terminalWc = 0
    [decimal]$terminalWcInvestment = 0
    [decimal]$terminalReinvestment = 0
    [decimal]$terminalNetBorrowing = 0
    [decimal]$terminalOwnerCash = 0
    [decimal]$terminalReinvestmentRate = 0
    [decimal]$terminalImpliedRonic = 0
    [decimal]$terminalBalanceSheetRonic = 0

    $last = $rows[-1]
    if ($Scenario.TerminalType -eq 'Perpetuity') {
        $terminalRevenue = $last.Revenue * ([decimal]1 + $terminalGrowth)
        $homeShare = if ($last.Revenue -ne 0) { $last.HomeRevenue / $last.Revenue } else { [decimal]0 }
        $feeShare = [decimal]1 - $homeShare
        $terminalContributionMargin = ($homeShare * $Scenario.HomeContributionMargin[9]) + ($feeShare * $Scenario.FeeContributionMargin[9])
        $cashOpexRatio = $last.CashOperatingExpense / $last.Revenue
        $sbcRatio = $last.Sbc / $last.Revenue
        $dandARatio = $last.DandA / $last.Revenue
        $terminalDandA = $terminalRevenue * $dandARatio
        $terminalEbit = ($terminalRevenue * $terminalContributionMargin) - ($terminalRevenue * $cashOpexRatio) - ($terminalRevenue * $sbcRatio) - $terminalDandA
        $terminalNopat = if ($terminalEbit -gt 0) { $terminalEbit * ([decimal]1 - $statutoryTaxRate) } else { $terminalEbit }
        $terminalWc = $last.WorkingCapital * ([decimal]1 + $terminalGrowth)
        $terminalWcInvestment = $terminalWc - $last.WorkingCapital
        $terminalReinvestment = if ($terminalNopat -gt 0) { $terminalNopat * $terminalGrowth / $r } else { [decimal]0 }
        $terminalCapex = $terminalDandA + $terminalReinvestment - $terminalWcInvestment
        if ($terminalCapex -lt $terminalDandA) { $terminalCapex = $terminalDandA }
        $terminalReinvestment = $terminalCapex - $terminalDandA + $terminalWcInvestment
        $terminalShare = if ($ZeroNetBorrowing) { [decimal]0 } else { $Scenario.FinancingShare[9] }
        $terminalNetBorrowing = $terminalShare * $terminalReinvestment
        $terminalInterest = $last.Debt * $Scenario.InterestRate[9]
        $terminalPretax = $terminalEbit - $terminalInterest
        $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $statutoryTaxRate } else { [decimal]0 }
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalOwnerCash = $terminalNetIncome + $terminalDandA - $terminalCapex - $terminalWcInvestment + $terminalNetBorrowing
        if ($terminalOwnerCash -gt 0) {
            $terminalValueAtPeriod10 = $terminalOwnerCash / ($DiscountRate - $terminalGrowth)
        }
        if ($terminalNopat -ne 0) { $terminalReinvestmentRate = $terminalReinvestment / $terminalNopat }
        if ($terminalReinvestmentRate -ne 0) { $terminalImpliedRonic = $terminalGrowth / $terminalReinvestmentRate }
        $terminalIc = $last.InvestedCapital + $terminalReinvestment
        if (($terminalIc - $last.InvestedCapital) -ne 0) { $terminalBalanceSheetRonic = ($terminalNopat - $last.Nopat) / ($terminalIc - $last.InvestedCapital) }
    } elseif ($Scenario.TerminalType -eq 'Liquidation') {
        $terminalReceipt = $last.InvestedCapital - $last.Debt
        if ($terminalReceipt -lt 0) { $terminalReceipt = 0 }
        $terminalValueAtPeriod10 = $terminalReceipt
    } else {
        $terminalReceipt = 0
        $terminalValueAtPeriod10 = 0
    }

    $terminalDiscountFactor = Discount-Factor $DiscountRate 10
    $pvTerminal = $terminalValueAtPeriod10 / $terminalDiscountFactor
    $unflooredEquityValue = $pvExplicit + $pvTerminal + $excessAssets + $postBalanceSheetOwnerCashAdjustment
    $equityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { [decimal]0 }
    $perShare = $equityValue / $dilutedShares
    $unflooredPerShare = $unflooredEquityValue / $dilutedShares

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; DiscountRate=$DiscountRate; PvExplicit=$pvExplicit; TerminalType=$Scenario.TerminalType;
        TerminalReceipt=$terminalReceipt; TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalDandA=$terminalDandA;
        TerminalCapex=$terminalCapex; TerminalWorkingCapital=$terminalWc; TerminalWorkingCapitalInvestment=$terminalWcInvestment; TerminalReinvestment=$terminalReinvestment;
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash; TerminalValueAtPeriod10=$terminalValueAtPeriod10; PvTerminal=$pvTerminal;
        TerminalReinvestmentRate=$terminalReinvestmentRate; TerminalImpliedRonic=$terminalImpliedRonic; TerminalBalanceSheetRonic=$terminalBalanceSheetRonic;
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue; PerShare=$perShare; UnflooredPerShare=$unflooredPerShare
    }
}

function New-PreFadeScenario($Scenario) {
    $copy = [ordered]@{}
    foreach ($key in $Scenario.Keys) {
        if ($Scenario[$key] -is [array]) { $copy[$key] = @($Scenario[$key]) } else { $copy[$key] = $Scenario[$key] }
    }
    if ($Scenario.TerminalType -ne 'Perpetuity') { return $copy }

    $homeGrowth = ($copy.Homes[4] / $copy.Homes[3]) - [decimal]1
    $feeGrowth = ($copy.FeeRevenue[4] / $copy.FeeRevenue[3]) - [decimal]1
    $priceGrowth = $copy.PriceGrowth[4]
    $period5Price = Dec '0.375'
    1..4 | ForEach-Object { $period5Price *= ([decimal]1 + $copy.PriceGrowth[$_]) }
    $period5Revenue = ($copy.Homes[4] * $period5Price) + $copy.FeeRevenue[4]
    $opexRatio = $copy.CashOperatingExpense[4] / $period5Revenue
    $sbcRatio = $copy.Sbc[4] / $period5Revenue
    $dandARatio = $copy.DandA[4] / $period5Revenue
    $capexRatio = $copy.Capex[4] / $period5Revenue
    $price = $period5Price
    for ($index = 5; $index -lt 10; $index++) {
        $copy.Homes[$index] = $copy.Homes[$index - 1] * ([decimal]1 + $homeGrowth)
        $copy.FeeRevenue[$index] = $copy.FeeRevenue[$index - 1] * ([decimal]1 + $feeGrowth)
        $copy.PriceGrowth[$index] = $priceGrowth
        $price *= ([decimal]1 + $priceGrowth)
        $revenue = ($copy.Homes[$index] * $price) + $copy.FeeRevenue[$index]
        $copy.HomeContributionMargin[$index] = $copy.HomeContributionMargin[4]
        $copy.FeeContributionMargin[$index] = $copy.FeeContributionMargin[4]
        $copy.CashOperatingExpense[$index] = $revenue * $opexRatio
        $copy.Sbc[$index] = $revenue * $sbcRatio
        $copy.DandA[$index] = $revenue * $dandARatio
        $copy.Capex[$index] = $revenue * $capexRatio
        $copy.WorkingCapitalRatio[$index] = $copy.WorkingCapitalRatio[4]
        $copy.FinancingShare[$index] = $copy.FinancingShare[4]
        $copy.InterestRate[$index] = $copy.InterestRate[4]
    }
    return $copy
}

$results = @()
foreach ($scenario in $scenarios) {
    $base = Invoke-Scenario $scenario $r $false
    $zeroBorrowing = Invoke-Scenario $scenario $r $true
    $lowRate = Invoke-Scenario $scenario ($r - (Dec '0.01')) $false
    $highRate = Invoke-Scenario $scenario ($r + (Dec '0.01')) $false
    $preFadeScenario = New-PreFadeScenario $scenario
    $preFade = Invoke-Scenario $preFadeScenario $r $false
    $results += [pscustomobject]@{ Base=$base; ZeroBorrowing=$zeroBorrowing; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade }
}

Write-Output ''
Write-Output 'Constants and valuation-date roll-forward'
Write-Output ("r={0:P4} = Treasury {1:P4} + ERP {2:P4}; g={3:P2}; shares={4:N6}m; excess assets={5:N1}" -f $r,$treasury10Year,$impliedErp,$terminalGrowth,$dilutedShares,$excessAssets)
Write-Output ("Reported invested capital={0:N3} = debt {1:N3} + equity {2:N3} - excess assets {3:N3}; L={4:P6}" -f $reportedInvestedCapital,$reportedDebt,$reportedEquity,$excessAssets,$L)
Write-Output ("Elapsed Q4 fraction={0:N9}; remaining={1:N9}; guided revenue floor={2:N3}; estimated full-Q4 owner cash={3:N3}; elapsed owner-cash adjustment={4:N3}" -f $elapsedQ4Fraction,$remainingQ4Fraction,$q4GuidedRevenueFloor,$q4EstimatedOwnerCash,$postBalanceSheetOwnerCashAdjustment)
Write-Output ("Valuation-date opening balances: operating WC={0:N3}; net fixed assets={1:N3}; invested capital={2:N3}; debt={3:N3}" -f $openingOperatingWorkingCapital,$openingNetFixedAssets,$openingInvestedCapital,$openingDebt)

foreach ($bundle in $results) {
    $result = $bundle.Base
    $s = $result.Scenario
    Write-Output ''
    Write-Output ("OUTCOME {0} | {1} | probability {2:P2}" -f $s.ID,$s.Name,$s.Probability)
    Write-Output 'Operating and income schedule'
    Write-Output 'P | End | Homes | Price $m | Home rev | Fee rev | Revenue | Contribution | Cash opex | Adj EBITDA | SBC | D&A | EBIT | Interest | Tax | Net income'
    foreach ($row in $result.Rows) {
        Write-Output ("{0} | {1} | {2:N0} | {3:N4} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1}" -f `
            $row.Period,$row.EndDate,$row.Homes,$row.Price,$row.HomeRevenue,$row.FeeRevenue,$row.Revenue,$row.ContributionProfit,$row.CashOperatingExpense,$row.AdjustedEbitda,$row.Sbc,$row.DandA,$row.Ebit,$row.Interest,$row.Tax,$row.NetIncome)
    }
    Write-Output 'Owner-cash bridge and operating balance sheet'
    Write-Output 'P | NI | D&A | Capex | WC invest | Other reinvest | Net invest | Finance share | Net borrow | Owner cash | WC | Net fixed | Invested capital | Debt | Op equity | PV owner cash'
    foreach ($row in $result.Rows) {
        Write-Output ("{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:P2} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1}" -f `
            $row.Period,$row.NetIncome,$row.DandA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.FinancingShare,$row.NetBorrowing,$row.OwnerCash,$row.WorkingCapital,$row.NetFixedAssets,$row.InvestedCapital,$row.Debt,$row.OperatingEquity,$row.PvOwnerCash)
    }
    Write-Output ("Terminal: type={0}; revenue={1:N1}; EBIT={2:N1}; NOPAT={3:N1}; D&A={4:N1}; capex={5:N1}; WC={6:N1}; WC invest={7:N1}; reinvestment={8:N1}; net borrowing={9:N1}; owner cash={10:N1}; P10 value/recovery={11:N1}; PV terminal={12:N1}" -f `
        $result.TerminalType,$result.TerminalRevenue,$result.TerminalEbit,$result.TerminalNopat,$result.TerminalDandA,$result.TerminalCapex,$result.TerminalWorkingCapital,$result.TerminalWorkingCapitalInvestment,$result.TerminalReinvestment,$result.TerminalNetBorrowing,$result.TerminalOwnerCash,$result.TerminalValueAtPeriod10,$result.PvTerminal)
    Write-Output ("Terminal checks: reinvestment rate={0:P3}; g/reinvestment rate={1:P3}; balance-sheet incremental return={2:P3}; hurdle={3:P3}" -f `
        $result.TerminalReinvestmentRate,$result.TerminalImpliedRonic,$result.TerminalBalanceSheetRonic,$r)
    Write-Output ("Valuation: PV explicit={0:N1}; PV terminal={1:N1}; excess assets={2:N1}; post-BS adjustment={3:N1}; unfloored equity={4:N1}; unfloored/share=USD {5:N3}; reported/share=USD {6:N3}" -f `
        $result.PvExplicit,$result.PvTerminal,$excessAssets,$postBalanceSheetOwnerCashAdjustment,$result.UnflooredEquityValue,$result.UnflooredPerShare,$result.PerShare)
    Write-Output ("Sensitivities per share: r-100bp=USD {0:N3}; r+100bp=USD {1:N3}; net borrowing zero=USD {2:N3}; pre-fade ratios held=USD {3:N3}" -f `
        $bundle.LowRate.PerShare,$bundle.HighRate.PerShare,$bundle.ZeroBorrowing.PerShare,$bundle.PreFade.PerShare)
}

[decimal]$weightedValue = 0
[decimal]$probabilitySum = 0
Write-Output ''
Write-Output 'Outcome table'
Write-Output 'ID | Name | Probability | Per-share value | Weighted contribution'
foreach ($bundle in $results) {
    $result = $bundle.Base
    $probability = $result.Scenario.Probability
    $weighted = $probability * $result.PerShare
    $weightedValue += $weighted
    $probabilitySum += $probability
    Write-Output ("{0} | {1} | {2:P2} | USD {3:N3} | USD {4:N3}" -f $result.Scenario.ID,$result.Scenario.Name,$probability,$result.PerShare,$weighted)
}
Write-Output ("Probability sum={0}; weighted scenario value=USD {1:N3}" -f $probabilitySum,$weightedValue)
