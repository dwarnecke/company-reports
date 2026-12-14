Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# FY26, Q1 FY27, Q1 FY26. In USD millions. Positive outlays use cash.
$inputs = [ordered]@{
    Sales = @(9744, 2643, 2677)
    ReportedEBIT = @(852, 230, 336)
    NetIncome = @(405, 106, 194)
    ParentNetIncome = @(403, 99, 194)
    DA = @(413, 100, 99)
    SBC = @(56, 14, 13)
    Capex = @(361, 107, 127)
    ReceivablesCF = @(21, -234, -191)
    InventoryCF = @(-89, -23, -83)
    OtherCurrentAssetsCF = @(-3, -1, -11)
    PayablesAndAccrualsCF = @(-90, 160, 145)
    OperatingCash = @(1039, 162, 224)
    RoutesPurchased = @(56, 0, 56)
    RoutesSold = @(53, 4, 41)
    AcquisitionsNetOutflow = @(-1, 0, 0)
    DivestitureProceeds = @(5, 0, 5)
    InterestExpense = @(331, 88, 81)
    RepurchaseCash = @(26, 0, 24)
}
$pointBasicShares = [decimal]'298.971614'
$awards = [decimal]1
$deferredConsiderationShares = [decimal]6
$shortDebt = [decimal]648
$longDebt = [decimal]6432
$cash = [decimal]283
$vieDebt = [decimal](121 + 16)
$vieCash = [decimal]103
$revolver = [decimal]1850
$revolverLetters = [decimal]1

$discount = [decimal]1
for ($i = 0; $i -lt 2; $i++) { $discount *= [decimal]'1.10' }
if ([decimal]121 / $discount -ne [decimal]100) { throw 'Decimal check failed' }
'Known calculation: 121 / (1.10 x 1.10) = 100'

$ttm = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $v = $inputs[$line]
    $ttm[$line] = [decimal]$v[0] + [decimal]$v[1] - [decimal]$v[2]
}
$ttm['WorkingCapitalInvestment'] = -($ttm.ReceivablesCF + $ttm.InventoryCF + $ttm.OtherCurrentAssetsCF + $ttm.PayablesAndAccrualsCF)
$ttm['ReportedEBITInterestCoverage'] = $ttm.ReportedEBIT / $ttm.InterestExpense
$ttm['CashFlowLessCapex'] = $ttm.OperatingCash - $ttm.Capex
[pscustomobject]$ttm | Format-List

[pscustomobject]@{
    Debt = $shortDebt + $longDebt
    NetDebt = $shortDebt + $longDebt - $cash
    ParentAccessibleCash = $cash - $vieCash
    NetDebtExVIE = $shortDebt + $longDebt - $vieDebt - ($cash - $vieCash)
    AvailableRevolver = $revolver - $revolverLetters
    DilutedIncludingIfConverted = $pointBasicShares + $awards + $deferredConsiderationShares
    DilutedWithCashSettlement = $pointBasicShares + $awards
} | Format-List

