# Sprouts Farmers Market (SFM) research-stage baseline calculations
# All monetary inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known arithmetic test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw "Decimal arithmetic test failed" }

# TTM inputs: latest fiscal year + current YTD - prior-year YTD.
$fy = [ordered]@{
    Revenue = [decimal]8806.159
    NetIncome = [decimal]523.670
    DandA = [decimal]157.722
    Capex = [decimal]248.267
    WorkingCapitalInvestment = [decimal]-14.600 # cash provided is negative investment
    SBC = [decimal]31.103
    StoreClosureCost = [decimal]5.575
    FinanceLeaseNetBorrowing = [decimal]-1.017
    NoncashFinanceObligationAdditions = [decimal]69.839
}
$currentYtd = [ordered]@{
    Revenue = [decimal]6959.703
    NetIncome = [decimal]406.340
    DandA = [decimal]137.671
    Capex = [decimal]284.210
    WorkingCapitalInvestment = [decimal]39.400
    SBC = [decimal]19.465
    StoreClosureCost = [decimal]1.752
    FinanceLeaseNetBorrowing = [decimal]-0.598
    NoncashFinanceObligationAdditions = [decimal]48.209
}
$priorYtd = [ordered]@{
    Revenue = [decimal]6657.468
    NetIncome = [decimal]433.845
    DandA = [decimal]116.003
    Capex = [decimal]176.081
    WorkingCapitalInvestment = [decimal]-23.200 # cash provided is negative investment
    SBC = [decimal]22.045
    StoreClosureCost = [decimal]4.679
    FinanceLeaseNetBorrowing = [decimal]-0.793
    NoncashFinanceObligationAdditions = [decimal]40.978
}

# Five fiscal years, all USD millions. D&A is the cash-flow-statement measure.
# Working-capital investment is positive when it uses cash and negative when it provides cash.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]6099.869; GrossProfit=[decimal]2209.212; OperatingIncome=[decimal]334.076; NetIncome=[decimal]244.157; DandA=[decimal]125.541; Capex=[decimal]102.378; WorkingCapitalInvestment=[decimal]13.2; SBC=[decimal]15.883; Stores=374; Comps=[decimal]-6.7; Perishables=[decimal]57.7; Buybacks=[decimal]188.343 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]6404.223; GrossProfit=[decimal]2348.564; OperatingIncome=[decimal]358.360; NetIncome=[decimal]261.164; DandA=[decimal]127.067; Capex=[decimal]124.010; WorkingCapitalInvestment=[decimal]28.6; SBC=[decimal]16.603; Stores=386; Comps=[decimal]2.2; Perishables=[decimal]58.0; Buybacks=[decimal]199.980 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]6837.384; GrossProfit=[decimal]2521.841; OperatingIncome=[decimal]350.231; NetIncome=[decimal]258.856; DandA=[decimal]137.811; Capex=[decimal]225.310; WorkingCapitalInvestment=[decimal]-31.4; SBC=[decimal]18.898; Stores=407; Comps=[decimal]3.4; Perishables=[decimal]57.3; Buybacks=[decimal]203.496 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]7719.290; GrossProfit=[decimal]2941.491; OperatingIncome=[decimal]504.497; NetIncome=[decimal]380.601; DandA=[decimal]140.164; Capex=[decimal]230.375; WorkingCapitalInvestment=[decimal]-112.3; SBC=[decimal]28.417; Stores=440; Comps=[decimal]7.6; Perishables=[decimal]57.3; Buybacks=[decimal]228.472 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]8806.159; GrossProfit=[decimal]3416.389; OperatingIncome=[decimal]686.158; NetIncome=[decimal]523.670; DandA=[decimal]157.722; Capex=[decimal]248.267; WorkingCapitalInvestment=[decimal]-14.6; SBC=[decimal]31.103; Stores=477; Comps=[decimal]7.3; Perishables=[decimal]57.0; Buybacks=[decimal]471.926 }
)

# Balance-sheet and share inputs.
$cash = [decimal]228.664
$restrictedCash = [decimal]2.595
$minimumOperatingCash = [decimal]200.000
$financeObligationsLongTerm = [decimal]129.577
$financeObligationsCurrent = [decimal]3.509
$coverShares = [decimal]92.232635
$recentQuarterDilution = [decimal]0.538
$sharesAtJan2022 = [decimal]111.114374

function Ttm([string]$line) {
    return [decimal]$fy[$line] + [decimal]$currentYtd[$line] - [decimal]$priorYtd[$line]
}
function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

$ttm = [ordered]@{}
foreach ($line in $fy.Keys) { $ttm[$line] = Ttm $line }

$dilutedShares = $coverShares + $recentQuarterDilution
$excessCash = $cash - $minimumOperatingCash
$debtLikeObligations = $financeObligationsLongTerm + $financeObligationsCurrent
$netDebtLike = $debtLikeObligations - $excessCash

# Cash-basis owner cash flow. Noncash property financing is shown symmetrically below.
$ownerCashFlowCashBasis = $ttm.NetIncome + $ttm.DandA - $ttm.Capex - $ttm.WorkingCapitalInvestment + $ttm.FinanceLeaseNetBorrowing
$grossCapexIncludingNoncash = $ttm.Capex + $ttm.NoncashFinanceObligationAdditions
$netBorrowingIncludingNoncash = $ttm.NoncashFinanceObligationAdditions + $ttm.FinanceLeaseNetBorrowing
$ownerCashFlowGrossBasis = $ttm.NetIncome + $ttm.DandA - $grossCapexIncludingNoncash - $ttm.WorkingCapitalInvestment + $netBorrowingIncludingNoncash

Write-Output "Decimal test: 2 + 3 = $known"
Write-Output ""
Write-Output "TTM bridge (USD millions)"
foreach ($line in @('Revenue','NetIncome','DandA','Capex','WorkingCapitalInvestment','SBC','StoreClosureCost','FinanceLeaseNetBorrowing','NoncashFinanceObligationAdditions')) {
    '{0,-36} FY {1,10:N3} + current YTD {2,10:N3} - prior YTD {3,10:N3} = TTM {4,10:N3}' -f $line,$fy[$line],$currentYtd[$line],$priorYtd[$line],$ttm[$line]
}

Write-Output ""
Write-Output "TTM ratios"
foreach ($line in @('NetIncome','DandA','Capex','WorkingCapitalInvestment','SBC')) {
    '{0,-28} {1,8:N3}%' -f ($line + '/Revenue'),(Pct $ttm[$line] $ttm.Revenue)
}

Write-Output ""
Write-Output "Five-year history ratios"
$history | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        Revenue_m = $_.Revenue
        GrossMargin_pct = [math]::Round((Pct $_.GrossProfit $_.Revenue),3)
        OperatingMargin_pct = [math]::Round((Pct $_.OperatingIncome $_.Revenue),3)
        NetMargin_pct = [math]::Round((Pct $_.NetIncome $_.Revenue),3)
        DandA_pct = [math]::Round((Pct $_.DandA $_.Revenue),3)
        Capex_pct = [math]::Round((Pct $_.Capex $_.Revenue),3)
        WCInvestment_pct = [math]::Round((Pct $_.WorkingCapitalInvestment $_.Revenue),3)
        SBC_pct = [math]::Round((Pct $_.SBC $_.Revenue),3)
        Stores = $_.Stores
        Comps_pct = $_.Comps
        Perishables_pct = $_.Perishables
    }
} | Format-Table -AutoSize

$fiveYearCapex = ($history | Measure-Object -Property Capex -Sum).Sum
$fiveYearBuybacks = ($history | Measure-Object -Property Buybacks -Sum).Sum
$fiveYearNetIncome = ($history | Measure-Object -Property NetIncome -Sum).Sum
$shareReduction = Pct ($sharesAtJan2022 - $coverShares) $sharesAtJan2022

Write-Output "Capital allocation and balance sheet (USD millions unless noted)"
"Five-year capex: {0:N3}" -f $fiveYearCapex
"Five-year buybacks (cash-flow statement): {0:N3}" -f $fiveYearBuybacks
"Five-year net income: {0:N3}" -f $fiveYearNetIncome
"Cover shares decline, Jan 2 2022 to Oct 26 2026: {0:N3}%" -f $shareReduction
"Unrestricted cash: {0:N3}; restricted cash excluded: {1:N3}; operating minimum: {2:N3}; excess cash: {3:N3}" -f $cash,$restrictedCash,$minimumOperatingCash,$excessCash
"Debt-like finance obligations: {0:N3}; net of excess cash: {1:N3}" -f $debtLikeObligations,$netDebtLike
"Estimated diluted shares: {0:N6} million" -f $dilutedShares

Write-Output ""
Write-Output "Owner cash flow bridge (USD millions; unnormalized)"
"Cash basis: NI {0:N3} + D&A {1:N3} - capex {2:N3} - WC investment {3:N3} + net cash borrowing {4:N3} = {5:N3}" -f $ttm.NetIncome,$ttm.DandA,$ttm.Capex,$ttm.WorkingCapitalInvestment,$ttm.FinanceLeaseNetBorrowing,$ownerCashFlowCashBasis
"Gross-financing basis: NI {0:N3} + D&A {1:N3} - gross capex {2:N3} - WC investment {3:N3} + net borrowing {4:N3} = {5:N3}" -f $ttm.NetIncome,$ttm.DandA,$grossCapexIncludingNoncash,$ttm.WorkingCapitalInvestment,$netBorrowingIncludingNoncash,$ownerCashFlowGrossBasis
"Owner cash flow per estimated diluted share: {0:N3}" -f ($ownerCashFlowCashBasis / $dilutedShares)
if ($ownerCashFlowCashBasis -ne $ownerCashFlowGrossBasis) { throw "Owner cash flow financing symmetry check failed" }
