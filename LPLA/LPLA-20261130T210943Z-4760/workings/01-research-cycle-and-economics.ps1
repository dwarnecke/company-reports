$ErrorActionPreference = 'Stop'

# USD thousands, except where noted. FY2023 10-K, consolidated income and cash flow statements.
$older = @(
    [pscustomobject]@{
        Period = 'FY2022'; Revenue = [decimal]8600825; Pretax = [decimal]1111653; BorrowingInterest = [decimal]126234
        NetIncome = [decimal]845702; PPEAmortization = [decimal]199817; IntangibleAmortization = [decimal]87560
        SBC = [decimal]52608; Capex = [decimal]306596; Acquisitions = [decimal]56458; ContingentCash = [decimal]0
        OperatingCashFlow = [decimal]1945577; LoanForgiveness = [decimal]179529; ClientCashRevenue = [decimal]953624
        OperatingCashMovements = [decimal[]](17254, 46227, -341872, -107588, -73, -148263, 982705, -22367, -19087, 50664, 183381, -2574)
    }
    [pscustomobject]@{
        Period = 'FY2021'; Revenue = [decimal]7720830; Pretax = [decimal]601329; BorrowingInterest = [decimal]104414
        NetIncome = [decimal]459866; PPEAmortization = [decimal]151428; IntangibleAmortization = [decimal]79260
        SBC = [decimal]44175; Capex = [decimal]215987; Acquisitions = [decimal]245913; ContingentCash = [decimal]8941
        OperatingCashFlow = [decimal]453134; LoanForgiveness = [decimal]151427; ClientCashRevenue = [decimal]360847
        OperatingCashMovements = [decimal[]](-174236, -4764, -526677, -140021, -8732, -136182, 177703, 80376, 29771, 12390, 211819, -2227)
    }
)

# FY2025 Form 10-K and Q3 2026 Form 10-Q MD&A and income statements. USD millions.
$unitInputs = @(
    [pscustomobject]@{ Period = 'FY2024'; Revenue = [decimal]12385.107; GrossProfit = [decimal]4501.3; AdvisorPayout = [decimal]7751.006; Advisors = [decimal]28888; Advisory = [decimal]5461.858; Commission = [decimal]3305.487; PeriodsPerYear = [decimal]1 }
    [pscustomobject]@{ Period = 'FY2025'; Revenue = [decimal]16989.479; GrossProfit = [decimal]5597.9; AdvisorPayout = [decimal]11204.046; Advisors = [decimal]32178; Advisory = [decimal]8161.238; Commission = [decimal]4505.072; PeriodsPerYear = [decimal]1 }
    [pscustomobject]@{ Period = 'Q3 2026'; Revenue = [decimal]5344.030; GrossProfit = [decimal]1661.896; AdvisorPayout = [decimal]3632.732; Advisors = [decimal]32597; Advisory = [decimal]2872.928; Commission = [decimal]1250.756; PeriodsPerYear = [decimal]4 }
)

# Q3 2026 Form 10-Q cover, Notes 9 and 13, and November 2026 Form 424B5, p. S-24. USD millions for debt.
$filedBasicShares = [decimal]77868413
$quarterlyDilutiveEquivalents = [decimal]310000
$septemberGrossDebt = [decimal]7836.0
$subsequentRevolverBorrowing = [decimal]411.0
$newNotePrincipal = [decimal]750.0
$intendedRevolverPaydown = [decimal]743.6
$corporateCash = [decimal]562.8
$consolidatedUnsegregatedCash = [decimal]1059.019
$debtMaturities = [ordered]@{
    '2027' = [decimal]900; '2028' = [decimal]2270; '2029' = [decimal]900
    '2030' = [decimal]1250; '2031' = [decimal]400; '2034' = [decimal]500; '2035' = [decimal]1000
}
$septemberRevolver = [decimal]616.0

# Commonwealth scenario inputs are management's October 27 estimates. USD millions.
$commonwealthBaselineEbitda = [decimal]90
$commonwealthFullRunRateEbitda = [decimal]415

# FY2025 10-K and Q3 2026 10-Q key performance metrics. Client assets in USD billions.
$assetBridgeInputs = @(
    [pscustomobject]@{ Period = 'FY2025'; OpeningAssets = [decimal]1740.7; ClosingAssets = [decimal]2370.5; TotalNetNewAssets = [decimal]431.5; OrganicNetNewAssets = [decimal]146.5 }
    [pscustomobject]@{ Period = 'Q3 2026'; OpeningAssets = [decimal]2562.7; ClosingAssets = [decimal]2564.6; TotalNetNewAssets = [decimal]29.1; OrganicNetNewAssets = [decimal]29.1 }
)
# FY2025 8-K Exhibit 99.1 and Q3 2026 10-Q Core G&A reconciliation, in USD millions.
$q4_2025AcquisitionCostsExInterest = [decimal]78.815
$nineMonth2026AcquisitionCostsExInterest = [decimal]193.3

function Get-AdjustedGrossDebt([decimal]$OpeningDebt, [decimal]$RevolverDraw, [decimal]$NewNotes, [decimal]$Paydown) {
    $OpeningDebt + $RevolverDraw + $NewNotes - $Paydown
}

if ((Get-AdjustedGrossDebt 100 10 20 15) -ne [decimal]115) { throw 'Known debt bridge failed.' }

'Historical cycle, USD thousands. Positive investment figures denote cash use.'
$older | ForEach-Object {
    [decimal]$cashMovement = 0
    foreach ($movement in $_.OperatingCashMovements) { $cashMovement += $movement }
    [decimal]$loanInvestment = -$_.OperatingCashMovements[2]
    [pscustomobject]@{
        Period = $_.Period; Revenue = $_.Revenue; Pretax = $_.Pretax; BorrowingInterest = $_.BorrowingInterest
        OperatingIncomeProxy = $_.Pretax + $_.BorrowingInterest; NetIncome = $_.NetIncome
        PPEAmortization = $_.PPEAmortization; IntangibleAmortization = $_.IntangibleAmortization
        TotalDA = $_.PPEAmortization + $_.IntangibleAmortization; SBC = $_.SBC; Capex = $_.Capex
        OperatingAssetLiabilityInvestment = -$cashMovement; AdvisorLoanInvestment = $loanInvestment
        OperatingAssetLiabilityInvestmentExLoans = -$cashMovement - $loanInvestment
        LoanForgiveness = $_.LoanForgiveness; AdvisorLoanInvestmentAfterForgiveness = $loanInvestment - $_.LoanForgiveness
        OperatingCashFlow = $_.OperatingCashFlow; Acquisitions = $_.Acquisitions; ContingentCash = $_.ContingentCash
        ClientCashRevenue = $_.ClientCashRevenue
    }
} | Format-List

'Per period-end advisor, USD thousands. Quarter annualization is four times actual Q3 amounts.'
$unitInputs | ForEach-Object {
    [decimal]$scale = [decimal]1000 * $_.PeriodsPerYear / $_.Advisors
    [pscustomobject]@{
        Period = $_.Period
        RevenuePerAdvisor = [decimal]::Round($_.Revenue * $scale, 2)
        GrossProfitPerAdvisor = [decimal]::Round($_.GrossProfit * $scale, 2)
        AdvisorPayoutPerAdvisor = [decimal]::Round($_.AdvisorPayout * $scale, 2)
        GAAPAdvisoryAndCommissionRetentionPercent = [decimal]::Round((1 - $_.AdvisorPayout / ($_.Advisory + $_.Commission)) * [decimal]100, 2)
    }
} | Format-Table -AutoSize

'Client assets bridge, USD billions. Residual is mainly market movement and may include rounding.'
$assetBridgeInputs | ForEach-Object {
    [pscustomobject]@{
        Period = $_.Period
        NonOrganicNetNewAssets = $_.TotalNetNewAssets - $_.OrganicNetNewAssets
        MarketAndOtherResidual = $_.ClosingAssets - $_.OpeningAssets - $_.TotalNetNewAssets
    }
} | Format-Table -AutoSize

[decimal]$adjustedGrossDebt = Get-AdjustedGrossDebt $septemberGrossDebt $subsequentRevolverBorrowing $newNotePrincipal $intendedRevolverPaydown
[decimal]$adjustedRevolver = $septemberRevolver + $subsequentRevolverBorrowing - $intendedRevolverPaydown
[decimal]$septemberPrincipalTotal = $septemberRevolver
foreach ($year in $debtMaturities.Keys) { $septemberPrincipalTotal += $debtMaturities[$year] }
if ($septemberPrincipalTotal -ne $septemberGrossDebt) { throw 'September maturity schedule does not reconcile.' }
$debtMaturities['2029'] += $newNotePrincipal + $adjustedRevolver
[decimal]$adjustedPrincipalTotal = 0
foreach ($year in $debtMaturities.Keys) { $adjustedPrincipalTotal += $debtMaturities[$year] }
if ($adjustedPrincipalTotal -ne $adjustedGrossDebt) { throw 'As-adjusted maturity schedule does not reconcile.' }

[pscustomobject]@{
    DilutedShareEstimate = $filedBasicShares + $quarterlyDilutiveEquivalents
    AdjustedGrossDebtMillions = $adjustedGrossDebt
    AdjustedRevolverMillions = $adjustedRevolver
    DebtLessSeptemberCorporateCashMillions = $adjustedGrossDebt - $corporateCash
    DebtLessSeptemberConsolidatedUnsegregatedCashMillions = $adjustedGrossDebt - $consolidatedUnsegregatedCash
    EBITDAUpliftImpliedByManagementMillions = $commonwealthFullRunRateEbitda - $commonwealthBaselineEbitda
    TTMAcquisitionCostsExInterestMillions = [decimal]::Round($q4_2025AcquisitionCostsExInterest + $nineMonth2026AcquisitionCostsExInterest, 1)
} | Format-List

'As-adjusted contractual maturities, USD millions.'
$debtMaturities.GetEnumerator() | Format-Table Name, Value -AutoSize
