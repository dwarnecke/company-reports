# PHM model-stage mechanical checks. Monetary tolerance is USD 0.000001 million.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

[decimal]$tol = [decimal]0.000001
function Check([string]$name,[decimal]$actual,[decimal]$expected) {
    if ([math]::Abs([double]($actual-$expected)) -gt [double]$tol) {
        throw "$name failed: actual=$actual expected=$expected"
    }
    Write-Output "$name PASS"
}

Check 'Rate sum' $r ([decimal]0.0956)
Check 'TTM revenue' $ttmRevenue ([decimal]15976.123)
Check 'Opening invested capital' $openingInvestedCapital ([decimal]14534.955)

foreach ($id in $results.Keys) {
    [decimal]$priorIC=$openingInvestedCapital
    [decimal]$priorDebt=$openingHomebuildingDebt
    foreach ($x in $results[$id].Base.Rows) {
        [decimal]$bridge=$x.NetIncome+$x.DA-$x.Capex-$x.WCInvestment-$x.OtherReinvestment+$x.NetBorrowing
        Check "$id P$($x.Period) owner-cash bridge" $x.OwnerCash $bridge
        Check "$id P$($x.Period) invested-capital roll" $x.InvestedCapital ($priorIC+$x.NetInvestment)
        Check "$id P$($x.Period) debt roll" $x.Debt ($priorDebt+$x.NetBorrowing)
        $priorIC=$x.InvestedCapital; $priorDebt=$x.Debt
    }
}

[decimal]$probabilitySum=$o5Probability
foreach ($id in $cases.Keys) { $probabilitySum += $cases[$id].Probability }
Check 'Probability sum' $probabilitySum ([decimal]1)
Write-Output 'All model checks PASS'
