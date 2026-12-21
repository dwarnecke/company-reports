$ErrorActionPreference = 'Stop'
$directory = $PSScriptRoot
$values = @(Import-Csv (Join-Path $directory '03-refute-values.csv'))
$schedules = @(Import-Csv (Join-Path $directory '03-refute-annual.csv'))
$block = Get-Content -LiteralPath (Join-Path $directory '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$log = Get-Content -LiteralPath (Join-Path $directory '03-refute-findings.md') -Raw -Encoding UTF8

$weighted = [decimal]0
$prob = [decimal]0
$diag = 0
for ($i=0; $i -lt $values.Count; $i++) {
    $row = $values[$i]
    if ($block[$i].name -ne $row.Name -or [decimal]$block[$i].probability -ne [decimal]$row.Probability -or
        [decimal]$block[$i].fair_value -ne [decimal]$row.FairValue) { throw 'JSON disagrees with the decimal table.' }
    $prob += [decimal]$row.Probability
    $weighted += [decimal]$row.Probability*[decimal]$row.FairValue
    if ($row.ID -eq 'F') { continue }
    $diag += [double]$row.Probability*[double]$row.TerminalDebtDiagnostic
    $tag = $row.ID
    $labels = @('Modeled','SharesOnly','FairValue')
    for ($j=0; $j -lt 2; $j++) {
        $line = ('| F{0} | {1} | {2:F2} -> {2:F2} | {3:F2} -> {4:F2} |' -f (
            ($j+1),$tag,([decimal]$row.Probability),([decimal]$row.($labels[$j])),([decimal]$row.($labels[$j+1]))))
        if (-not $log.Contains($line)) { throw "Change log mismatch $line" }
    }
}
$maxResidual = 0
foreach ($row in $schedules) {
    $bs = [math]::Abs([double]$row.OpAssets-[double]$row.OpLiab-[double]$row.Debt-[double]$row.Equity)
    $cash = [math]::Abs([double]$row.NetIncome-[double]$row.Investment+[double]$row.NetBorrow-[double]$row.OwnerCF)
    $maxResidual = [math]::Max($maxResidual,[math]::Max($bs,$cash))
}
if ($prob -ne 1 -or $schedules.Count -ne 50 -or $maxResidual -gt 1e-8) { throw 'Model release checks failed.' }
'JSON matches change log and {0} rows; probability {1:F2}; unrounded printed weighted value {2:F4}; fair value {2:F2}; max residual {3:E3}bn. Terminal debt diagnostic {4:F4} per share.' -f (
    $schedules.Count,$prob,$weighted,$maxResidual,$diag)
