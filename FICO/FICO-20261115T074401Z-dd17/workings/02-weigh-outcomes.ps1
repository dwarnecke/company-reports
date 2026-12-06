# FICO Stage 02 (Weigh): reproducible baseline normalization, outcome economics,
# and probability checks. USD amounts are millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic sanity check required by the analytical policy.
$known = [decimal]1 / [decimal]8
if ($known -ne [decimal]0.125) { throw "Decimal arithmetic sanity check failed." }

# FY2026 reported inputs from FICO FY2026 Form 10-K and Q4 earnings call.
$revenue = [decimal]2534.873
$netIncome = [decimal]834.967
$da = [decimal]16.718
$capex = [decimal]37.690
$workingCapitalInvestment = [decimal]-51.216
$otherReinvestment = [decimal]12.810
$netBorrowing = [decimal]2206.550

# The Q4 call says the litigation, restructuring, and equity-sale items were a
# combined $33m after-tax charge. The 10-K shows $65m litigation and a $12.820m
# restructuring-accrual increase inside current liabilities. Reverse those two
# noncash working-capital releases for a scenario-sizing reference.
$afterTaxNetOneOffCharge = [decimal]33.000
$litigationAccrualIncrease = [decimal]65.000
$restructuringAccrualIncrease = [decimal]22.794 - [decimal]9.974

$reportedOwnerCashBeforeFinancing = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment
$reportedOwnerCashAfterFinancing = $reportedOwnerCashBeforeFinancing + $netBorrowing
$normalizedNetIncome = $netIncome + $afterTaxNetOneOffCharge
$normalizedWorkingCapitalInvestment = $workingCapitalInvestment + $litigationAccrualIncrease + $restructuringAccrualIncrease
$normalizedOwnerCashBeforeFinancing = $normalizedNetIncome + $da - $capex - $normalizedWorkingCapitalInvestment - $otherReinvestment
$normalizedOwnerCashMargin = $normalizedOwnerCashBeforeFinancing / $revenue

# Q4 mortgage concentration disclosed on the earnings call.
$q4Revenue = [decimal]657.0
$q4ScoresRevenue = [decimal]413.8
$q4MortgageShareOfScores = [decimal]0.58
$q4MortgageRevenue = $q4ScoresRevenue * $q4MortgageShareOfScores
$q4MortgageShareOfCompany = $q4MortgageRevenue / $q4Revenue

# FY2026 segment bases from the Form 10-K.
$scoresBase = [decimal]1652.222
$softwareBase = [decimal]882.651

# Outcome inputs are explicit judgments, not sourced facts. Growth rates are
# central paths used only to size the mechanisms; the model stage may schedule
# them annually. Margin inputs follow the mandated owner-cash bridge and are
# steady-state percentages of revenue before net borrowing.
$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Standard renewal'; Probability=[decimal]0.26
        ScoresGrowthYears1To5=[decimal]0.08; ScoresGrowthYears6To10=[decimal]0.05
        SoftwareGrowthYears1To5=[decimal]0.11; SoftwareGrowthYears6To10=[decimal]0.08
        NetIncomeMargin=[decimal]0.38; DaMargin=[decimal]0.006; CapexMargin=[decimal]0.015
        WorkingCapitalMargin=[decimal]0.010; OtherReinvestmentMargin=[decimal]0.005
    },
    [pscustomobject]@{
        Id='O2'; Name='Dual standard'; Probability=[decimal]0.47
        ScoresGrowthYears1To5=[decimal]0.02; ScoresGrowthYears6To10=[decimal]0.02
        SoftwareGrowthYears1To5=[decimal]0.10; SoftwareGrowthYears6To10=[decimal]0.07
        NetIncomeMargin=[decimal]0.33; DaMargin=[decimal]0.006; CapexMargin=[decimal]0.015
        WorkingCapitalMargin=[decimal]0.012; OtherReinvestmentMargin=[decimal]0.005
    },
    [pscustomobject]@{
        Id='O3'; Name='Software counterweight'; Probability=[decimal]0.16
        ScoresGrowthYears1To5=[decimal]-0.07; ScoresGrowthYears6To10=[decimal]0.00
        SoftwareGrowthYears1To5=[decimal]0.14; SoftwareGrowthYears6To10=[decimal]0.09
        NetIncomeMargin=[decimal]0.27; DaMargin=[decimal]0.010; CapexMargin=[decimal]0.020
        WorkingCapitalMargin=[decimal]0.015; OtherReinvestmentMargin=[decimal]0.007
    },
    [pscustomobject]@{
        Id='O4'; Name='Bureau displacement'; Probability=[decimal]0.10
        ScoresGrowthYears1To5=[decimal]-0.12; ScoresGrowthYears6To10=[decimal]-0.02
        SoftwareGrowthYears1To5=[decimal]0.04; SoftwareGrowthYears6To10=[decimal]0.03
        NetIncomeMargin=[decimal]0.16; DaMargin=[decimal]0.012; CapexMargin=[decimal]0.020
        WorkingCapitalMargin=[decimal]0.010; OtherReinvestmentMargin=[decimal]0.005
    },
    [pscustomobject]@{
        Id='O5'; Name='Capital restructuring'; Probability=[decimal]0.01
        ScoresGrowthYears1To5=[decimal]-0.25; ScoresGrowthYears6To10=[decimal]0.00
        SoftwareGrowthYears1To5=[decimal]-0.08; SoftwareGrowthYears6To10=[decimal]0.00
        NetIncomeMargin=[decimal]-0.08; DaMargin=[decimal]0.020; CapexMargin=[decimal]0.020
        WorkingCapitalMargin=[decimal]0.000; OtherReinvestmentMargin=[decimal]0.000
    }
)

function Get-DecimalCompoundFactor {
    param([decimal]$Rate, [int]$Years)
    $factor = [decimal]1
    1..$Years | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    return $factor
}

$probabilitySum = [decimal]0
$results = foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $scoresYear10 = $scoresBase * (Get-DecimalCompoundFactor $o.ScoresGrowthYears1To5 5) * (Get-DecimalCompoundFactor $o.ScoresGrowthYears6To10 5)
    $softwareYear10 = $softwareBase * (Get-DecimalCompoundFactor $o.SoftwareGrowthYears1To5 5) * (Get-DecimalCompoundFactor $o.SoftwareGrowthYears6To10 5)
    $totalYear10 = $scoresYear10 + $softwareYear10
    $ownerCashMarginBeforeFinancing = $o.NetIncomeMargin + $o.DaMargin - $o.CapexMargin - $o.WorkingCapitalMargin - $o.OtherReinvestmentMargin
    [pscustomobject]@{
        Id = $o.Id
        Name = $o.Name
        Probability = $o.Probability
        ScoresYear10 = $scoresYear10
        SoftwareYear10 = $softwareYear10
        TotalYear10 = $totalYear10
        SoftwareMixYear10 = $softwareYear10 / $totalYear10
        OwnerCashMarginBeforeFinancing = $ownerCashMarginBeforeFinancing
    }
}

if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

"Decimal test: 1 / 8 = {0}" -f $known
"FY2026 reported owner cash before financing: {0:N3}; margin: {1:P3}" -f $reportedOwnerCashBeforeFinancing, ($reportedOwnerCashBeforeFinancing / $revenue)
"FY2026 reported owner cash after financing:  {0:N3}; margin: {1:P3}" -f $reportedOwnerCashAfterFinancing, ($reportedOwnerCashAfterFinancing / $revenue)
"Scenario-sizing normalized NI:               {0:N3}" -f $normalizedNetIncome
"Scenario-sizing normalized WC investment:    {0:N3}" -f $normalizedWorkingCapitalInvestment
"Scenario-sizing owner cash before financing: {0:N3}; margin: {1:P3}" -f $normalizedOwnerCashBeforeFinancing, $normalizedOwnerCashMargin
"Q4 mortgage revenue derived:                 {0:N3}; share of company revenue: {1:P3}" -f $q4MortgageRevenue, $q4MortgageShareOfCompany
"Outcome probability sum:                     {0:N9}" -f $probabilitySum
foreach ($row in $results) {
    "{0} {1}: p={2:P1}; year-10 Scores={3:N3}; Software={4:N3}; total={5:N3}; Software mix={6:P2}; owner-cash margin before financing={7:P2}" -f `
        $row.Id, $row.Name, $row.Probability, $row.ScoresYear10, $row.SoftwareYear10, $row.TotalYear10, $row.SoftwareMixYear10, $row.OwnerCashMarginBeforeFinancing
}
