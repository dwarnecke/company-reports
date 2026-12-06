# PayPal research-stage baseline calculations.
# Source inputs: PayPal FY2025 Form 10-K and Q3 2026 Form 10-Q.
# Units are USD millions except shares, transaction counts, TPV, and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs ----------

$fy = [ordered]@{
    '2025' = [ordered]@{
        Revenue = [decimal]33172; TransactionRevenue = [decimal]29798; OtherValueAddedRevenue = [decimal]3374
        OperatingIncome = [decimal]6065; NetIncome = [decimal]5233; DA = [decimal]963; Capex = [decimal]852; SBC = [decimal]1002
        CFO = [decimal]6416; AcquisitionCash = [decimal]19
        ARCashEffect = [decimal]144; OtherAssetsCashEffect = [decimal]-493; APCashEffect = [decimal]4; OtherLiabilitiesCashEffect = [decimal]599
        HFSOriginations = [decimal]36730; HFSProceeds = [decimal]35414; HFIOriginations = [decimal]20190; HFIProceeds = [decimal]19688
        TransactionExpense = [decimal]15987; TransactionAndCreditLosses = [decimal]1720
        TPV = [decimal]1790000; PaymentTransactions = [decimal]25400; ActiveAccounts = [decimal]439
    }
    '2024' = [ordered]@{
        Revenue = [decimal]31797; TransactionRevenue = [decimal]28842; OtherValueAddedRevenue = [decimal]2955
        OperatingIncome = [decimal]5325; NetIncome = [decimal]4147; DA = [decimal]1032; Capex = [decimal]683; SBC = [decimal]1230
        CFO = [decimal]7450; AcquisitionCash = [decimal]0
        ARCashEffect = [decimal]85; OtherAssetsCashEffect = [decimal]-393; APCashEffect = [decimal]83; OtherLiabilitiesCashEffect = [decimal]798
        HFSOriginations = [decimal]24498; HFSProceeds = [decimal]24352; HFIOriginations = [decimal]21807; HFIProceeds = [decimal]20272
        TransactionExpense = [decimal]15697; TransactionAndCreditLosses = [decimal]1442
        TPV = [decimal]1680000; PaymentTransactions = [decimal]26300; ActiveAccounts = [decimal]434
    }
    '2023' = [ordered]@{
        Revenue = [decimal]29771; TransactionRevenue = [decimal]26857; OtherValueAddedRevenue = [decimal]2914
        OperatingIncome = [decimal]5028; NetIncome = [decimal]4246; DA = [decimal]1072; Capex = [decimal]623; SBC = [decimal]1475
        CFO = [decimal]4843; AcquisitionCash = [decimal]0
        ARCashEffect = [decimal]-114; OtherAssetsCashEffect = [decimal]-116; APCashEffect = [decimal]7; OtherLiabilitiesCashEffect = [decimal]97
        HFSOriginations = [decimal]11470; HFSProceeds = [decimal]10795; HFIOriginations = [decimal]25198; HFIProceeds = [decimal]26660
        TransactionExpense = [decimal]14385; TransactionAndCreditLosses = [decimal]1682
        TPV = [decimal]1530000; PaymentTransactions = [decimal]25000; ActiveAccounts = [decimal]426
    }
}

$nineMonth2026 = [ordered]@{
    Revenue = [decimal]25619; TransactionRevenue = [decimal]23044; OtherValueAddedRevenue = [decimal]2575
    OperatingIncome = [decimal]4317; NetIncome = [decimal]3290; DA = [decimal]735; Capex = [decimal]600; SBC = [decimal]767
    CFO = [decimal]4709; AcquisitionCash = [decimal]122
    ARCashEffect = [decimal]124; OtherAssetsCashEffect = [decimal]178; APCashEffect = [decimal]-53; OtherLiabilitiesCashEffect = [decimal]-37
    HFSOriginations = [decimal]36426; HFSProceeds = [decimal]35558; HFIOriginations = [decimal]12322; HFIProceeds = [decimal]11662
    TransactionExpense = [decimal]12798; TransactionAndCreditLosses = [decimal]1161
    TPV = [decimal]1437541; PaymentTransactions = [decimal]20021
}

$nineMonth2025 = [ordered]@{
    Revenue = [decimal]24496; TransactionRevenue = [decimal]21979; OtherValueAddedRevenue = [decimal]2517
    OperatingIncome = [decimal]4554; NetIncome = [decimal]3796; DA = [decimal]729; Capex = [decimal]658; SBC = [decimal]792
    # The Q2 2025 $19m cash acquisition is not separately captioned in the interim cash-flow
    # statement, but is included here so the TTM roll-forward excludes this pre-TTM transaction.
    CFO = [decimal]4032; AcquisitionCash = [decimal]19
    ARCashEffect = [decimal]11; OtherAssetsCashEffect = [decimal]-371; APCashEffect = [decimal]-6; OtherLiabilitiesCashEffect = [decimal]-119
    HFSOriginations = [decimal]24040; HFSProceeds = [decimal]23160; HFIOriginations = [decimal]15904; HFIProceeds = [decimal]15945
    TransactionExpense = [decimal]11735; TransactionAndCreditLosses = [decimal]1330
    TPV = [decimal]1318843; PaymentTransactions = [decimal]18602
}

$latestActiveAccounts = [decimal]440
$currentBasicShares = [decimal]830.658298
$latestQuarterDilutiveAwards = [decimal]9

# Items relevant to a mechanical normalization bridge. Positive values are expenses/losses;
# negative values are gains. Loan-sale/fair-value losses are identified but not automatically
# normalized because portfolio sales have become part of PayPal's credit-funding strategy.
$normalization = [ordered]@{
    FY2025 = [ordered]@{ Restructuring = [decimal]138; LoanSaleAndFairValueLoss = [decimal]193; StrategicInvestmentGainLoss = [decimal]-162 }
    NineMonth2026 = [ordered]@{ Restructuring = [decimal]235; LoanSaleAndFairValueLoss = [decimal]206; StrategicInvestmentGainLoss = [decimal]181 }
    NineMonth2025 = [ordered]@{ Restructuring = [decimal]132; LoanSaleAndFairValueLoss = [decimal]122; StrategicInvestmentGainLoss = [decimal]-69 }
}

# ---------- Functions ----------

function Get-TTM([decimal]$fullYear, [decimal]$currentNineMonths, [decimal]$priorNineMonths) {
    return $fullYear + $currentNineMonths - $priorNineMonths
}

function Get-OperatingWorkingCapitalInvestment($period) {
    # Positive means cash invested; negative means cash released.
    # Excludes customer funds, credit receivables, and transaction-loss cash utilization.
    $cashEffect = $period.ARCashEffect + $period.OtherAssetsCashEffect + $period.APCashEffect + $period.OtherLiabilitiesCashEffect
    return -$cashEffect
}

function Get-CreditInvestment($period) {
    $heldForSale = $period.HFSOriginations - $period.HFSProceeds
    $heldForInvestment = $period.HFIOriginations - $period.HFIProceeds
    return [ordered]@{ HeldForSale = $heldForSale; HeldForInvestment = $heldForInvestment; Total = $heldForSale + $heldForInvestment }
}

# ---------- Known-value check ----------

$known = Get-TTM ([decimal]100) ([decimal]25) ([decimal]20)
if ($known -ne [decimal]105) { throw "Known-value TTM check failed: expected 105, got $known" }
Write-Output "Known-value TTM check: 100 + 25 - 20 = $known (PASS)"

# ---------- TTM calculations ----------

$ttm = [ordered]@{}
foreach ($key in $nineMonth2026.Keys) {
    if ($key -notin @('ActiveAccounts')) {
        $ttm[$key] = Get-TTM $fy['2025'][$key] $nineMonth2026[$key] $nineMonth2025[$key]
    }
}

$ttmOperatingWorkingCapitalInvestment = -(
    $ttm.ARCashEffect + $ttm.OtherAssetsCashEffect + $ttm.APCashEffect + $ttm.OtherLiabilitiesCashEffect
)
$ttmHFSInvestment = $ttm.HFSOriginations - $ttm.HFSProceeds
$ttmHFIInvestment = $ttm.HFIOriginations - $ttm.HFIProceeds
$ttmCreditInvestment = $ttmHFSInvestment + $ttmHFIInvestment
$ttmTransactionMarginDollars = $ttm.Revenue - $ttm.TransactionExpense - $ttm.TransactionAndCreditLosses
$ttmDilutedSharesEstimate = $currentBasicShares + $latestQuarterDilutiveAwards
$ttmRestructuring = Get-TTM $normalization.FY2025.Restructuring $normalization.NineMonth2026.Restructuring $normalization.NineMonth2025.Restructuring
$ttmLoanSaleAndFairValueLoss = Get-TTM $normalization.FY2025.LoanSaleAndFairValueLoss $normalization.NineMonth2026.LoanSaleAndFairValueLoss $normalization.NineMonth2025.LoanSaleAndFairValueLoss
$ttmStrategicInvestmentGainLoss = Get-TTM $normalization.FY2025.StrategicInvestmentGainLoss $normalization.NineMonth2026.StrategicInvestmentGainLoss $normalization.NineMonth2025.StrategicInvestmentGainLoss

Write-Output ""
Write-Output "TTM through 2026-09-30 (USD millions unless noted)"
foreach ($key in @('Revenue','TransactionRevenue','OtherValueAddedRevenue','OperatingIncome','NetIncome','DA','Capex','SBC','CFO','AcquisitionCash')) {
    Write-Output ("{0,-35} {1,12:N0}" -f $key, $ttm[$key])
}
Write-Output ("{0,-35} {1,12:N0}" -f 'Operating working-capital investment', $ttmOperatingWorkingCapitalInvestment)
Write-Output ("{0,-35} {1,12:N0}" -f 'Credit investment - held for sale', $ttmHFSInvestment)
Write-Output ("{0,-35} {1,12:N0}" -f 'Credit investment - held for investment', $ttmHFIInvestment)
Write-Output ("{0,-35} {1,12:N0}" -f 'Credit investment - total', $ttmCreditInvestment)
Write-Output ("{0,-35} {1,12:N0}" -f 'Free cash flow (CFO less capex)', ($ttm.CFO - $ttm.Capex))
Write-Output ("{0,-35} {1,12:N0}" -f 'Transaction margin dollars', $ttmTransactionMarginDollars)
Write-Output ("{0,-35} {1,12:N3}" -f 'TPV (USD millions)', $ttm.TPV)
Write-Output ("{0,-35} {1,12:N3}" -f 'Payment transactions (millions)', $ttm.PaymentTransactions)
Write-Output ("{0,-35} {1,12:N3}" -f 'Transaction revenue / TPV (%)', (($ttm.TransactionRevenue / $ttm.TPV) * [decimal]100))
Write-Output ("{0,-35} {1,12:N3}" -f 'Transaction expense / TPV (%)', (($ttm.TransactionExpense / $ttm.TPV) * [decimal]100))
Write-Output ("{0,-35} {1,12:N3}" -f 'Transaction+credit losses / TPV (%)', (($ttm.TransactionAndCreditLosses / $ttm.TPV) * [decimal]100))
Write-Output ("{0,-35} {1,12:N3}" -f 'Transaction margin dollars / TPV (%)', (($ttmTransactionMarginDollars / $ttm.TPV) * [decimal]100))
Write-Output ("{0,-35} {1,12:N2}" -f 'Average TPV / transaction ($)', ($ttm.TPV / $ttm.PaymentTransactions))
Write-Output ("{0,-35} {1,12:N3}" -f 'Transaction revenue / transaction ($)', ($ttm.TransactionRevenue / $ttm.PaymentTransactions))
Write-Output ("{0,-35} {1,12:N3}" -f 'Transaction expense / transaction ($)', ($ttm.TransactionExpense / $ttm.PaymentTransactions))
Write-Output ("{0,-35} {1,12:N3}" -f 'Transaction+credit loss / transaction ($)', ($ttm.TransactionAndCreditLosses / $ttm.PaymentTransactions))
Write-Output ("{0,-35} {1,12:N3}" -f 'Transaction margin / transaction ($)', ($ttmTransactionMarginDollars / $ttm.PaymentTransactions))
Write-Output ("{0,-35} {1,12:N2}" -f 'Revenue / ending active account ($)', (($ttm.Revenue * [decimal]1000000) / ($latestActiveAccounts * [decimal]1000000)))
Write-Output ("{0,-35} {1,12:N3}" -f 'Current basic shares (millions)', $currentBasicShares)
Write-Output ("{0,-35} {1,12:N3}" -f 'Est. current diluted shares (millions)', $ttmDilutedSharesEstimate)
Write-Output ("{0,-35} {1,12:N0}" -f 'TTM restructuring charges', $ttmRestructuring)
Write-Output ("{0,-35} {1,12:N0}" -f 'TTM op. income ex-restructuring', ($ttm.OperatingIncome + $ttmRestructuring))
Write-Output ("{0,-35} {1,12:N0}" -f 'TTM loan-sale/fair-value losses', $ttmLoanSaleAndFairValueLoss)
Write-Output ("{0,-35} {1,12:N0}" -f 'TTM strategic inv. gain/(loss)', (-$ttmStrategicInvestmentGainLoss))

Write-Output ""
Write-Output "Fiscal-year operating working-capital and credit investment (USD millions)"
foreach ($year in @('2025','2024','2023')) {
    $wc = Get-OperatingWorkingCapitalInvestment $fy[$year]
    $credit = Get-CreditInvestment $fy[$year]
    Write-Output ("{0}: operating WC investment {1:N0}; HFS credit {2:N0}; HFI credit {3:N0}; total credit {4:N0}" -f $year, $wc, $credit.HeldForSale, $credit.HeldForInvestment, $credit.Total)
}

Write-Output ""
Write-Output "Fiscal-year unit economics"
foreach ($year in @('2025','2024','2023')) {
    $p = $fy[$year]
    $tmd = $p.Revenue - $p.TransactionExpense - $p.TransactionAndCreditLosses
    Write-Output ("{0}: transaction take {1:N3}%; expense rate {2:N3}%; loss rate {3:N3}%; transaction-margin yield {4:N3}%" -f $year,
        (($p.TransactionRevenue / $p.TPV) * [decimal]100),
        (($p.TransactionExpense / $p.TPV) * [decimal]100),
        (($p.TransactionAndCreditLosses / $p.TPV) * [decimal]100),
        (($tmd / $p.TPV) * [decimal]100))
}
