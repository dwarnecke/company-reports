# Inputs in USD millions except tonnes, USD per tonne, and shares in millions.
# Annual P&L and cash flow: LAR 2025 Form 20-F and Minera Exar exhibit 99.1.
# Interim P&L, cash flow, and debt: LAR September 2026 Form 6-K exhibits 99.1 and 99.2.
$parent = [ordered]@{
    Revenue            = [decimal[]]@(0, 0, 0, 0, 0)
    NetIncome          = [decimal[]]@(-76.880, -15.240, 1288.369, 21.723, -75.744)
    NetToLAR           = [decimal[]]@(-75.449, -15.234, 1288.369, 23.268, -75.711)
    ProjectEquity      = [decimal[]]@(-39.766, -28.232, 16.211, 51.076, -53.422)
    OtherEquity        = [decimal[]]@(-0.256, -0.176, -1.543, -0.234, -0.127)
    ContinuingExploration = [decimal[]]@(6.689, 10.078, 21.214, 0.661, 1.924)
    ContinuingGA       = [decimal[]]@(15.712, 14.654, 21.401, 14.732, 11.391)
    SBC                = [decimal[]]@(15.055, 7.229, 8.399, 13.183, 11.792)
    PPGExploration     = [decimal[]]@(0, 0, 0, 1.895, 3.367)
    PPGGA              = [decimal[]]@(0, 0, 0, 0.056, 0.043)
    DepreciationPPE    = [decimal[]]@(0.489, 0.758, 1.067, 0.344, 0.369)
    CashPPE            = [decimal[]]@(0, 0.971, 5.291, 0, 0)
    WCReceivables      = [decimal[]]@(-2.938, -16.458, -1.018, -34.751, 0.498)
    WCPayables         = [decimal[]]@(1.668, 20.342, 3.009, 33.919, -5.478)
    WCOfftakePrepay    = [decimal[]]@(0, 4.351, -4.353, 0, 0)
    OperatingCash      = [decimal[]]@(-29.956, -21.810, -28.290, -22.627, -27.760)
    ExplorationAssetAdditions = [decimal[]]@(0.229, 0.702, 2.577, 0.006, 0.229)
    ExarCapitalLoanPurchasesOrAdvances = [decimal[]]@(0, 41.978, 64.680, 26.005, 0)
    PGCoLoanAdvances   = [decimal[]]@(0, 65, 0, 0, 0)
    CauchariEquityCash = [decimal[]]@(0, 1.570, 1.863, 0, 0)
    SDLEquityContributions = [decimal[]]@(0.419, 2.113, 0, 0.306, 0.311)
    ArenaCashChange    = [decimal[]]@(0, 0, 2.887, 0, 0)
    ExarCapitalReceipts = [decimal[]]@(3.920, 26.476, 0, 58.576, 3.920)
}
$exar = [ordered]@{
    Revenue            = [decimal[]]@(271.467, 197.685, 34.521, 526.797, 179.942)
    NetIncome          = [decimal[]]@(-38.761, -32.835, 129.543, 113.061, -69.951)
    Depreciation       = [decimal[]]@(54.252, 20.196, 1.776, 47.7, 38.9)
    NetCashPPE         = [decimal[]]@(10.158, -24.510, 163.793, 6.465, 9.643)
    WCReceivables      = [decimal[]]@(-9.779, -40.459, 0)
    WCOtherReceivables = [decimal[]]@(-27.680, -18.850, 1.929)
    WCInventory        = [decimal[]]@(-1.519, -38.779, -125.858)
    WCPayables         = [decimal[]]@(-5.290, 15.033, 7.064)
    WCCustomerAdvances = [decimal[]]@(0, -9.879, 9.879)
    ExplorationAssetCash = [decimal[]]@(3.027, 16.425, 37.904)
    CapitalizedInterestPaid = [decimal[]]@(14.994, 0, 23.639, 36.146, 0)
    OperatingCash      = [decimal[]]@(10.771, -79.798, -121.981, 272.552, -33.688)
}
$exarAuditedOperatingIncome = [decimal[]]@(1.532, -2.055, -0.369)
$exarGrossProfit = [decimal[]]@(32.954, 19.705, 6.722, 325.081, 5.913)
$exarSellingExpense = [decimal[]]@(20.575, 13.500, 1.773, 40.356, 13.994)
$exarAdminExpense = [decimal[]]@(11.000, 8.329, 5.317, 3.756, 5.596)
$exar2022WorkingCapitalCashFlows = [decimal[]]@(-10.861, -20.046, 21.542)
$parent2022CostAndEquityLoss = [decimal[]]@(4.733, 13.339, 2.602, 83.276, 1.359)
$parent2022WorkingCapitalCashFlows = [decimal[]]@(0.175, 4.356)
$corporateCashSeptember = [decimal]312.332
$octoberNoteRepurchaseCash = [decimal]198.400
$octoberNoteRepurchaseInterest = [decimal]0.943
$laterExarCapitalCollection = [decimal]13.692
$convertiblePrincipalSeptember = [decimal]258.750
$repurchasedPrincipal = [decimal]200
$gflPrincipal = [decimal]180
$gflConversionPrice = [decimal]12.50
$exarThirdPartyDebt = [decimal]357.570
$exarCashAndShortTermInvestments = [decimal]187.061
$exarCapitalReceivable = [decimal]295.995
$basicShares = [decimal]164.181
$rsus = [decimal]7.574
$dsus = [decimal]1.081
$psus = [decimal]0.058
$stockOptions = [decimal]2.470
$issuerDilutedShares = [decimal]173.1
$oldNoteSharesPerThousandDollars = [decimal]52.6019
$q3PricePerTonne = [decimal]17580
$q3C1PerTonne = [decimal]5801
$q3C2PerTonne = [decimal]6734
$annual2025LceTonnes = [decimal]34100
$lceTonnesPerLithiumTonne = [decimal]5.322785
$world2024LithiumTonnes = [decimal]222000
$world2025LithiumTonnes = [decimal]290000

function Get-TrailingValue([decimal[]]$values) {
    return $values[0] + $values[3] - $values[4]
}

function Show-Series($name, [decimal[]]$values) {
    if ($values.Count -eq 5) {
        $trailing = Get-TrailingValue $values
        '{0,-40} {1,10:0.000} {2,10:0.000} {3,10:0.000} {4,10:0.000}' -f $name, $trailing, $values[0], $values[1], $values[2]
    } else {
        '{0,-40} {1,10} {2,10:0.000} {3,10:0.000} {4,10:0.000}' -f $name, 'n/d', $values[0], $values[1], $values[2]
    }
}

if ((Get-TrailingValue ([decimal[]]@(10, 8, 6, 9, 7))) -ne [decimal]12) {
    throw 'Trailing twelve-month arithmetic check failed.'
}
if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Decimal arithmetic check failed.'
}
'Known arithmetic checks passed: 10 + 9 - 7 = 12 and 0.1 + 0.2 = 0.3.'

$parentCost = [decimal[]]@(0, 0, 0, 0, 0)
$parentOperatingProxy = [decimal[]]@(0, 0, 0, 0, 0)
$parentWorkingCapital = [decimal[]]@(0, 0, 0, 0, 0)
for ($i = 0; $i -lt $parentCost.Count; $i++) {
    $parentCost[$i] = -($parent.ContinuingExploration[$i] + $parent.PPGExploration[$i] + $parent.ContinuingGA[$i] + $parent.PPGGA[$i] + $parent.SBC[$i])
    $parentOperatingProxy[$i] = $parentCost[$i] + $parent.ProjectEquity[$i] + $parent.OtherEquity[$i]
    $parentWorkingCapital[$i] = -($parent.WCReceivables[$i] + $parent.WCPayables[$i] + $parent.WCOfftakePrepay[$i])
}
$exarWorkingCapital = [decimal[]]@(0, 0, 0)
$exarOperatingProxy = [decimal[]]@(0, 0, 0, 0, 0)
for ($i = 0; $i -lt $exarOperatingProxy.Count; $i++) {
    $exarOperatingProxy[$i] = $exarGrossProfit[$i] - $exarSellingExpense[$i] - $exarAdminExpense[$i]
}
for ($i = 0; $i -lt $exarWorkingCapital.Count; $i++) {
    $exarWorkingCapital[$i] = -($exar.WCReceivables[$i] + $exar.WCOtherReceivables[$i] + $exar.WCInventory[$i] + $exar.WCPayables[$i] + $exar.WCCustomerAdvances[$i])
}

'Parent (USD millions)                       LTM       FY25       FY24       FY23'
foreach ($line in $parent.GetEnumerator()) {
    Show-Series $line.Key $line.Value
}
Show-Series 'Operating costs before equity results' $parentCost
Show-Series 'Operating subtotal including equity' $parentOperatingProxy
Show-Series 'Working capital investment' $parentWorkingCapital

''
'Minera Exar, 100% (USD millions)             LTM       FY25       FY24       FY23'
foreach ($line in $exar.GetEnumerator()) {
    Show-Series $line.Key $line.Value
}
Show-Series 'Working capital investment' $exarWorkingCapital
Show-Series 'Audited operating income' $exarAuditedOperatingIncome
Show-Series 'Comparable operating income proxy' $exarOperatingProxy
''
$exar2022WorkingCapital = [decimal]0
foreach ($movement in $exar2022WorkingCapitalCashFlows) { $exar2022WorkingCapital -= $movement }
$parent2022WorkingCapital = [decimal]0
foreach ($movement in $parent2022WorkingCapitalCashFlows) { $parent2022WorkingCapital -= $movement }
$parent2022OperatingProxy = [decimal]0
foreach ($expense in $parent2022CostAndEquityLoss) { $parent2022OperatingProxy -= $expense }
'Preproduction FY22 Exar working capital investment: {0:0.000}' -f $exar2022WorkingCapital
'FY22 parent operating subtotal including equity: {0:0.000}' -f $parent2022OperatingProxy
'FY22 parent working capital investment: {0:0.000}' -f $parent2022WorkingCapital

''
$equityAwardShares = $basicShares + $rsus + $dsus + $psus
$firstNoteRemaining = $convertiblePrincipalSeptember - $repurchasedPrincipal
'Parent cash after note purchase and disclosed subsequent receipt: {0:0.000}' -f ($corporateCashSeptember - $octoberNoteRepurchaseCash - $octoberNoteRepurchaseInterest + $laterExarCapitalCollection)
'Parent cash after note purchase before subsequent receipt: {0:0.000}' -f ($corporateCashSeptember - $octoberNoteRepurchaseCash - $octoberNoteRepurchaseInterest)
'Parent cash after retiring remaining notes, before further interest or cash movements: {0:0.000}' -f ($corporateCashSeptember - $octoberNoteRepurchaseCash - $octoberNoteRepurchaseInterest + $laterExarCapitalCollection - $firstNoteRemaining)
'Parent principal after note purchase: {0:0.000} plus {1:0.000} = {2:0.000}' -f $firstNoteRemaining, $gflPrincipal, ($firstNoteRemaining + $gflPrincipal)
'Exar external net debt (100%): {0:0.000}' -f ($exarThirdPartyDebt - $exarCashAndShortTermInvestments)
'Exar Capital receivable after disclosed collection, before new accruals: {0:0.000}' -f ($exarCapitalReceivable - $laterExarCapitalCollection)
'Basic shares plus RSUs, DSUs and PSUs: {0:0.000}' -f $equityAwardShares
'Gross award dilution including all options: {0:0.000}' -f ($equityAwardShares + $stockOptions)
'Issuer-reported November 10 diluted shares: {0:0.000}' -f $issuerDilutedShares
'Conditional GFL shares: {0:0.000}' -f ($gflPrincipal / $gflConversionPrice)
'Issuer diluted shares and GFL if fully converted: {0:0.000}' -f ($issuerDilutedShares + $gflPrincipal / $gflConversionPrice)
'Remaining old notes if fully share settled: {0:0.000} million shares at implied conversion price {1:0.00}' -f ($firstNoteRemaining * $oldNoteSharesPerThousandDollars / 1000), ([decimal]1000 / $oldNoteSharesPerThousandDollars)
'Gross award dilution and GFL if fully converted: {0:0.000}' -f ($equityAwardShares + $stockOptions + $gflPrincipal / $gflConversionPrice)
'Q3 price less C1: {0:0.00} per tonne ({1:P2})' -f ($q3PricePerTonne - $q3C1PerTonne), (($q3PricePerTonne - $q3C1PerTonne) / $q3PricePerTonne)
'Q3 price less C2: {0:0.00} per tonne ({1:P2})' -f ($q3PricePerTonne - $q3C2PerTonne), (($q3PricePerTonne - $q3C2PerTonne) / $q3PricePerTonne)
'World mine production growth (USGS excluding US): {0:P2}' -f (($world2025LithiumTonnes - $world2024LithiumTonnes) / $world2024LithiumTonnes)
'Exar share of 2025 world mine production, unit-adjusted: {0:P2}' -f ($annual2025LceTonnes / $lceTonnesPerLithiumTonne / $world2025LithiumTonnes)
