$ErrorActionPreference = 'Stop'

# USD millions. Boeing Forms 10-K for 2020 and 2022, cash-flow and income statements.
# For FY2022 operating income, use the comparative presentation in the 2024 Form 10-K.
$years = @(2018, 2019, 2020, 2021, 2022)
$filed = [ordered]@{
    Revenue                  = [decimal[]](101127, 76559, 58158, 62286, 66608)
    OperatingIncome          = [decimal[]](11987, -1975, -12767, -2902, -3519)
    NetIncome                = [decimal[]](10460, -636, -11941, -4290, -5053)
    DepreciationAmortization = [decimal[]](2114, 2271, 2246, 2144, 1979)
    GrossCapex               = [decimal[]](1722, 1834, 1303, 980, 1222)
    ShareBasedPlansExpense   = [decimal[]](202, 212, 250, 833, 725)
    StockFunded401k          = [decimal[]](0, 0, 195, 1233, 1215)
    AccountsReceivable       = [decimal[]](-795, 603, 909, -713, 142)
    UnbilledReceivables      = [decimal[]](-1826, 982, 919, -586, 6)
    CustomerAdvances         = [decimal[]](2636, 737, -1060, 2505, 108)
    Inventories              = [decimal[]](568, -12391, -11002, -1127, 420)
    OtherCurrentAssets       = [decimal[]](98, -682, 372, 345, -591)
    AccountsPayable          = [decimal[]](2, 1600, -5363, -3783, 838)
    AccruedLiabilities       = [decimal[]](1117, 7781, 1074, -3687, 2956)
    ResearchDevelopment      = [decimal[]](3269, 3219, 2476, 2249, 2852)
    CashAcquisitionsNet      = [decimal[]](3230, 455, 0, 6, 0)
    DistributionRights       = [decimal[]](69, 127, 0, 0, 0)
    OperatingCashFlow        = [decimal[]](15322, -2446, -18410, -3416, 3512)
}
$workingCapitalLines = @(
    'AccountsReceivable', 'UnbilledReceivables', 'CustomerAdvances', 'Inventories',
    'OtherCurrentAssets', 'AccountsPayable', 'AccruedLiabilities'
)

$known = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($known, 4) -ne [decimal]82.6446) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output ('Decimal check: {0:N4}' -f $known)

$results = for ($i = 0; $i -lt $years.Count; $i++) {
    $row = [ordered]@{ Year = $years[$i] }
    foreach ($line in $filed.Keys) {
        if ($line -notin $workingCapitalLines) {
            $row[$line] = $filed[$line][$i]
        }
    }
    $operatingCash = [decimal]0
    foreach ($line in $workingCapitalLines) {
        $operatingCash += $filed[$line][$i]
    }
    $row['OperatingWorkingCapitalInvestment'] = -$operatingCash
    $row['OperatingCashFlowLessCapex'] = $row.OperatingCashFlow - $row.GrossCapex
    [pscustomobject]$row
}
$results | Format-List
