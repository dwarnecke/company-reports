$ErrorActionPreference = 'Stop'
$ValuationDate = Get-Date -Format yyyy-MM-dd
$KnownRate = [decimal]0.10
$KnownPeriods = 2
$KnownDiscounted = [decimal]100
for ($period = 1; $period -le $KnownPeriods; $period++) {
    $KnownDiscounted /= (1 + $KnownRate)
}
if ([decimal]::Round($KnownDiscounted, 2) -ne [decimal]82.64) {
    throw 'Known calculation failed.'
}
"Valuation date $ValuationDate"
"Known calculation: 100 discounted for two periods at 10% = $([decimal]::Round($KnownDiscounted, 2))"
