$ErrorActionPreference = 'Stop'

# AVGO Research-stage calculation file. All monetary inputs are USD millions;
# share inputs are millions. Figures come from the filings identified below.
# FY25: 2025 Form 10-K; YTD26/YTD25: 2026 Q3 Form 10-Q;
# FY21-FY23: 2023 Form 10-K; FY24-FY25: 2025 Form 10-K.

# Decimal arithmetic smoke test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return 'n/a' }
    return ('{0:N2}%' -f (($Numerator / $Denominator) * [decimal]100))
}

function Show-Ttm([string]$Name, [decimal]$Fy, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    $ttm = $Fy + $CurrentYtd - $PriorYtd
    Write-Host ('{0,-30} FY25={1,10:N0}  9M26={2,10:N0}  9M25={3,10:N0}  TTM={4,10:N0}' -f $Name,$Fy,$CurrentYtd,$PriorYtd,$ttm)
    return $ttm
}

# Baseline TTM inputs
$revenue = Show-Ttm 'Revenue' 63887 71089 45872
$netIncomeCommon = Show-Ttm 'Net income to common' 23126 29747 14608
$amortization = Show-Ttm 'Amortization' 8201 6047 6116
$depreciation = Show-Ttm 'Depreciation' 574 484 426
$da = $amortization + $depreciation
$capex = Show-Ttm 'Capital expenditures' 623 1013 386

# Working-capital investment is the negative of the aggregate cash-flow-statement
# changes in A/R, inventory, A/P, employee compensation, and other current assets/liabilities.
$wcFy25CashImpact = [decimal](-2717 - 510 - 118 + 300 - 1837)
$wcYtd26CashImpact = [decimal](-6544 - 2253 + 2313 - 619 - 2893)
$wcYtd25CashImpact = [decimal](-2066 - 420 - 236 - 110 - 1028)
$wcFy25Investment = -$wcFy25CashImpact
$wcYtd26Investment = -$wcYtd26CashImpact
$wcYtd25Investment = -$wcYtd25CashImpact
$wcInvestment = Show-Ttm 'Working-capital investment' $wcFy25Investment $wcYtd26Investment $wcYtd25Investment

$sbc = Show-Ttm 'Stock-based compensation' 7568 6287 5373
$debtProceeds = Show-Ttm 'Debt proceeds' 15666 4474 11183
$debtRepayments = Show-Ttm 'Debt repayments' 18478 10528 14840
$netBorrowing = $debtProceeds - $debtRepayments

$grossProfit = Show-Ttm 'Gross profit' 43294 49028 31045
$operatingIncome = Show-Ttm 'Operating income' 25484 35306 17976

$semiRevenue = Show-Ttm 'Semiconductor revenue' 36858 48363 25786
$semiOperating = Show-Ttm 'Semiconductor segment op inc' 21232 29554 14729
$softwareRevenue = Show-Ttm 'Infrastructure software revenue' 27029 22726 20086
$softwareOperating = Show-Ttm 'Software segment op inc' 20765 18295 15347

$restructuringOther = Show-Ttm 'Restructuring and other' 667 312 513
$acquisitionCosts = Show-Ttm 'Acquisition-related costs' 216 2 204
$debtExtinguishment = Show-Ttm 'Loss on debt extinguishment' 138 161 118
$pretaxIncome = Show-Ttm 'Income before income taxes' 22729 33600 15860
$taxExpense = Show-Ttm 'Income tax expense (benefit)' -397 3853 1252

$otherReinvestment = [decimal]0
$ownerCashFlow = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

''
'TTM checks and owner-cash-flow bridge'
'D&A (amortization + depreciation)                 {0,10:N0}' -f $da
'Net borrowing (proceeds less repayments)           {0,10:N0}' -f $netBorrowing
'Net income attributable to common                  {0,10:N0}' -f $netIncomeCommon
'+ D&A                                               {0,10:N0}' -f $da
'- capex                                             {0,10:N0}' -f $capex
'- working-capital investment                        {0,10:N0}' -f $wcInvestment
'- other identified reinvestment                     {0,10:N0}' -f $otherReinvestment
'+ net borrowing                                     {0,10:N0}' -f $netBorrowing
'= owner cash flow                                   {0,10:N0}' -f $ownerCashFlow
'SBC (expense already inside net income; not added)  {0,10:N0}' -f $sbc
'Gross margin                                         {0,10}' -f (Pct $grossProfit $revenue)
'Operating margin                                     {0,10}' -f (Pct $operatingIncome $revenue)
'Effective income-tax rate                             {0,10}' -f (Pct $taxExpense $pretaxIncome)
'Semiconductor segment margin                         {0,10}' -f (Pct $semiOperating $semiRevenue)
'Software segment margin                              {0,10}' -f (Pct $softwareOperating $softwareRevenue)

# Five-year reported history. Net income is attributable to common. For FY21-22,
# it therefore excludes preferred-stock dividends. D&A combines amortization and depreciation.
$history = @(
    [pscustomobject]@{ FY='2021'; Revenue=[decimal]27450; Gross=[decimal]16844; OpInc=[decimal]8519; NetCommon=[decimal]6437; DA=[decimal]6041; Capex=[decimal]443; WCInvest=[decimal]-168; SBC=[decimal]1704; SemiRev=[decimal]20383; SemiOp=[decimal]10976; SoftRev=[decimal]7067; SoftOp=[decimal]4936 },
    [pscustomobject]@{ FY='2022'; Revenue=[decimal]33203; Gross=[decimal]22095; OpInc=[decimal]14225; NetCommon=[decimal]11223; DA=[decimal]4984; Capex=[decimal]424; WCInvest=[decimal]1218; SBC=[decimal]1533; SemiRev=[decimal]25818; SemiOp=[decimal]15075; SoftRev=[decimal]7385; SoftOp=[decimal]5219 },
    [pscustomobject]@{ FY='2023'; Revenue=[decimal]35819; Gross=[decimal]24690; OpInc=[decimal]16207; NetCommon=[decimal]14082; DA=[decimal]3835; Capex=[decimal]452; WCInvest=[decimal]858; SBC=[decimal]2171; SemiRev=[decimal]28182; SemiOp=[decimal]16486; SoftRev=[decimal]7637; SoftOp=[decimal]5639 },
    [pscustomobject]@{ FY='2024'; Revenue=[decimal]51574; Gross=[decimal]32509; OpInc=[decimal]13463; NetCommon=[decimal]5895; DA=[decimal]10010; Capex=[decimal]548; WCInvest=[decimal]2647; SBC=[decimal]5670; SemiRev=[decimal]30096; SemiOp=[decimal]16759; SoftRev=[decimal]21478; SoftOp=[decimal]13977 },
    [pscustomobject]@{ FY='2025'; Revenue=[decimal]63887; Gross=[decimal]43294; OpInc=[decimal]25484; NetCommon=[decimal]23126; DA=[decimal]8775; Capex=[decimal]623; WCInvest=[decimal]4882; SBC=[decimal]7568; SemiRev=[decimal]36858; SemiOp=[decimal]21232; SoftRev=[decimal]27029; SoftOp=[decimal]20765 }
)

''
'Five-year history (all ratios use revenue except segment margins)'
'FY    Gross%    Op%    Net common%    D&A%    Capex%    WC invest%    SBC%    Semi margin%    Software margin%'
foreach ($h in $history) {
    '{0} {1,9} {2,7} {3,14} {4,8} {5,9} {6,13} {7,8} {8,15} {9,18}' -f $h.FY,(Pct $h.Gross $h.Revenue),(Pct $h.OpInc $h.Revenue),(Pct $h.NetCommon $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.WCInvest $h.Revenue),(Pct $h.SBC $h.Revenue),(Pct $h.SemiOp $h.SemiRev),(Pct $h.SoftOp $h.SoftRev)
}

''
'TTM ratios'
'Net common margin={0}; D&A/revenue={1}; capex/revenue={2}; WC investment/revenue={3}; SBC/revenue={4}' -f (Pct $netIncomeCommon $revenue),(Pct $da $revenue),(Pct $capex $revenue),(Pct $wcInvestment $revenue),(Pct $sbc $revenue)

# Balance-sheet and per-share checks
$cash = [decimal]23975
$minimumOperatingCashJudgment = [decimal]10000
$excessCash = $cash - $minimumOperatingCashJudgment
$debtPrincipal = [decimal]61079
$debtCarrying = [decimal](2252 + 57167)
$coverShares = [decimal]4773.629865
$incrementalDilutionQ3 = [decimal]121
$supportedDilutedShares = $coverShares + $incrementalDilutionQ3

''
'Balance-sheet/share checks'
'Cash={0:N0}; operating-cash judgment={1:N0}; excess cash={2:N0}' -f $cash,$minimumOperatingCashJudgment,$excessCash
'Debt principal={0:N0}; debt carrying amount={1:N0}' -f $debtPrincipal,$debtCarrying
'Cover shares={0:N3}; Q3 incremental dilution={1:N0}; supported diluted count={2:N3}' -f $coverShares,$incrementalDilutionQ3,$supportedDilutedShares

# Debt principal maturities must add to the disclosed principal balance.
$maturities = [decimal](2252 + 0 + 5127 + 2405 + 6406 + 44889)
if ($maturities -ne $debtPrincipal) { throw 'Debt maturity total does not reconcile.' }
'Debt maturities reconcile to principal: {0:N0}' -f $maturities

# Endpoint capital and operating-scale proxies. These are not normalized ROICs:
# invested capital uses the August 2, 2026 endpoint and operating income is pre-tax.
$equity = [decimal]99690
$endpointInvestedCapital = $equity + $debtCarrying - $cash
$employeesThousands = [decimal]33
$revenuePerEmployeeMillions = [decimal]63887 / ($employeesThousands * [decimal]1000)
$opIncomePerEmployeeMillions = [decimal]25484 / ($employeesThousands * [decimal]1000)

''
'Capital/unit proxies'
'Endpoint invested capital (equity + carrying debt - cash)={0:N0}' -f $endpointInvestedCapital
'TTM operating income / endpoint invested capital={0}' -f (Pct $operatingIncome $endpointInvestedCapital)
'TTM owner cash flow / endpoint invested capital={0}' -f (Pct $ownerCashFlow $endpointInvestedCapital)
'FY25 revenue per employee=${0:N3}m; operating income per employee=${1:N3}m' -f $revenuePerEmployeeMillions,$opIncomePerEmployeeMillions

# Capital allocation, FY21-FY25 and the subsequent nine months.
$fiveYearDividends = [decimal](6212 + 7032 + 7645 + 9814 + 11142)
$fiveYearProgramRepurchases = [decimal](0 + 7000 + 5824 + 7176 + 2450)
$fiveYearTaxWithholdingRepurchases = [decimal](1299 + 1455 + 1861 + 5216 + 3860)
$throughYtd26Dividends = $fiveYearDividends + [decimal]9281
$throughYtd26ProgramRepurchases = $fiveYearProgramRepurchases + [decimal]8450

''
'Capital-allocation totals'
'FY21-FY25 dividends={0:N0}; program repurchases={1:N0}; tax-withholding repurchases={2:N0}' -f $fiveYearDividends,$fiveYearProgramRepurchases,$fiveYearTaxWithholdingRepurchases
'FY21-9M26 dividends={0:N0}; program repurchases={1:N0}' -f $throughYtd26Dividends,$throughYtd26ProgramRepurchases

# Competitor economics from latest filed annual statements, for industry context.
$nvidiaRevenue = [decimal]215938
$nvidiaGrossProfit = [decimal]153566
$nvidiaOperatingIncome = [decimal]130367
$marvellRevenue = [decimal]8194.6
$marvellGrossProfit = [decimal]4180.7
$nutanixRevenue = [decimal]2853.545
$nutanixGrossProfit = [decimal]2476.796
$nutanixOperatingIncome = [decimal]273.970

''
'Comparable annual economics (different product mixes; not market shares)'
'NVIDIA FY26 gross margin={0}; operating margin={1}' -f (Pct $nvidiaGrossProfit $nvidiaRevenue),(Pct $nvidiaOperatingIncome $nvidiaRevenue)
'Marvell FY26 gross margin={0}; data-center revenue share=74.00%' -f (Pct $marvellGrossProfit $marvellRevenue)
'Nutanix FY26 gross margin={0}; operating margin={1}' -f (Pct $nutanixGrossProfit $nutanixRevenue),(Pct $nutanixOperatingIncome $nutanixRevenue)
