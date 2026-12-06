$ErrorActionPreference = 'Stop'
$income = Import-Csv (Join-Path $PSScriptRoot '02-model-income.csv')
$segments = Import-Csv (Join-Path $PSScriptRoot '02-model-segments.csv')
$capital = Import-Csv (Join-Path $PSScriptRoot '02-model-capital.csv')
function Format-Cell($Values) {
    ($Values | ForEach-Object { '{0:F1}' -f [decimal]$_ }) -join '/'
}
foreach ($i in 0..($income.Count-1)) {
    $inc = $income[$i]; $seg = $segments[$i]; $cap = $capital[$i]
    if ($inc.P -eq 1) { "### $($inc.Id)" }
    if ($inc.Id -eq 'G') {
        '{0} | {1} | {2}' -f $inc.P,(Format-Cell $cap.Owner),(Format-Cell $cap.CashPV)
        continue
    }
    $rev1 = Format-Cell @($seg.China,$seg.Quick,$seg.Commerce)
    $rev2 = Format-Cell @($seg.Cloud,$seg.AI,$seg.Other)
    $profit = Format-Cell @($inc.EBIT, ([decimal]$inc.Margin*100), $inc.Interest,$inc.Tax,$inc.NI)
    $reinv = Format-Cell @($cap.DA,$cap.Capex,$cap.WC,$cap.Other)
    $flow = Format-Cell @($cap.Borrow,$cap.Owner)
    $assets = Format-Cell @( ([decimal]$cap.CloudPPE+[decimal]$cap.OtherPPE+[decimal]$cap.Intang),$cap.NWC)
    $capstruct = Format-Cell @($cap.OpCapital,$cap.Debt,$cap.Equity)
    '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |' -f $inc.P,$rev1,$rev2,(Format-Cell $inc.Revenue),$profit,$reinv,$flow,$assets,$capstruct
}
