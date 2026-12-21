$ErrorActionPreference = 'Stop'

# Revenue in USD billions and years measured from the valuation date.
$anchors = @{
    A=@(45,58); B=@(52,75); C=@(48,64); D=@(34,37)
    E=@(44,54); F=@(39,46); H=@(47.5,62.3)
}
$agreementTolerance = 0.25
$annual2026 = 34.469
$prior = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv')
$final = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-values.csv')
$invariant = [Globalization.CultureInfo]::InvariantCulture

function Display($Value, $Format='0.00') {
    ([double]$Value).ToString($Format,$invariant)
}

function Validate-Size($Case) {
    $anchor = $anchors[$Case.ID]
    for ($i=0; $i -lt $anchor.Count; $i++) {
        $field = @('P5','P10')[$i]
        if ([math]::Abs([double]$Case.$field-$anchor[$i])/$anchor[$i] -gt $agreementTolerance) {
            throw "Research size threshold exceeded in $($Case.ID) $field."
        }
    }
}

foreach ($version in @($prior,$final)) {
    foreach ($case in $version) {
        if ($case.ID -ne 'G') { Validate-Size $case }
    }
}
$table = @(
    '| ID | Size anchor P5 / P10 | Audited P5 / P10 | Difference P5 / P10 |'
    '|---|---:|---:|---:|'
    foreach ($case in ($final | Where-Object ID -ne 'G')) {
        $size = $anchors[$case.ID]
        $delta5 = 100*([double]$case.P5/$size[0]-1)
        $delta10 = 100*([double]$case.P10/$size[1]-1)
        "| $($case.ID) | $(Display $size[0] '0.#') / $(Display $size[1] '0.#') | $(Display $case.P5) / $(Display $case.P10) | $(Display $delta5 '+0.0;-0.0;0.0')% / $(Display $delta10 '+0.0;-0.0;0.0')% |"
    }
)
$table | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-size-check.md')
$table
$h = $final | Where-Object ID -eq 'H'
"H revenue CAGR to P5 $(Display (([math]::Pow(([double]$h.P5/$annual2026),0.2)-1)*100))%; P5–P10 $(Display (([math]::Pow(([double]$h.P10/[double]$h.P5),0.2)-1)*100))%."
