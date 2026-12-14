# Independently check the guidance change by adding just its after-tax cash stub
# to the original present value, and compare the result with a full rerun.
$guidedQuarterMargin = [decimal]0.205
$stubDays = [decimal]20
$quarterDays = [decimal]92
$existingTaxRate = [decimal]0.185
. (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Section schedules | Out-Null
$pre = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Section values -Original
$stubEbit = ($quarterRevenue*$guidedQuarterMargin-$quarterEbitBefore)*$stubDays/$quarterDays
$stubCash = $stubEbit*(1-$existingTaxRate)
$perShare = $stubCash/(1+$r)/$shareCount
$weightedChange = [decimal]0

'| Finding | ID | Probability before -> after | Value before -> after |'
'|---|---|---|---|'
foreach ($id in $pre.Keys) {
    $before = $pre[$id]
    $after = $recomputed[$id]
    if ($id -eq 'E') {
        if ($before.Raw -ne $after.Raw -or $before.V -ne $after.V) { throw 'E was changed by the operating stub.' }
        continue
    }
    if ([math]::Abs($before.V + $perShare - $after.V) -gt [decimal]0.000000001) { throw "$id incremental DCF does not tie." }
    if ($before.PVTerminal -ne $after.PVTerminal -or $before.Probability -ne $after.Probability) { throw "$id changed beyond the stub." }
    for ($period=1; $period -lt 10; $period++) {
        if ($before.Years[$period].CF -ne $after.Years[$period].CF) { throw "$id cash flow changed beyond P1." }
    }
    $weightedChange += $after.Probability*($after.V-$before.V)
    "| F1 | $id | $(Fmt $before.Probability) -> $(Fmt $after.Probability) | $(Fmt $before.V) -> $(Fmt $after.V) |"
}
''
"P1 EBIT increase $(Fmt $stubEbit 6). P1 owner cash flow increase $(Fmt $stubCash 6). Unrounded per-share increase $(Fmt $perShare 6). Weighted increase $(Fmt $weightedChange 6)."
