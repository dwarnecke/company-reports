# Source amounts in reporting USD billion for Boeing and filed EUR billion for Airbus.
# ROIC uses the stated operating floor and a common 24% normalization rate for comparability.
[decimal]$minimumCash = 12d
[decimal]$tax = .24d
[decimal]$eurusd = 1.0733d
# Year, EBIT, stripped sale gain, debt, equity, pensions, gross liquid amounts, restricted.
$boeing = @(
    ,@(2017,10.344,.021,11.117,1.713,22.016,9.992,0)
    ,@(2018,11.987,.075,13.847,.410,19.907,8.564,0)
    ,@(2022,-3.547,.006,57.001,-15.848,8.644,17.220,.033)
    ,@(2023,-.773,.002,52.307,-17.228,8.749,15.965,.022)
    ,@(2024,-10.707,.046,53.864,-3.914,8.173,26.282,.021)
    ,@(2025,4.281,9.672,54.098,5.457,6.378,29.400,.742)
)
# Airbus gross financing benchmark, years 2024 and 2025, before cash netting.
$airbus = @(
    ,@(2024,5.304,19.696,10.355,3.924)
    ,@(2025,6.082,26.184,9.063,5.186)
)
$prior = 0d
$priorYear = 0
$results = foreach ($row in $boeing) {
    $year,$ebit,$gain,$debt,$equity,$retire,$cash,$restricted = $row
    $excess = [decimal][math]::Max(0d,[decimal]$cash - $restricted - $minimumCash)
    $capital = [decimal]$debt + $equity + $retire - $excess
    $avg = 0d
    if ($priorYear -eq ($year - 1)) { $avg = ($capital+$prior)/2d }
    $reportedNOPAT = [decimal]$ebit * (1d - $tax)
    $normalizedNOPAT = ([decimal]$ebit - $gain) * (1d - $tax)
    $prior = $capital
    $priorYear = $year
    if ($avg -gt 0d) {
        [pscustomobject]@{
            Year=$year; ClosingCapital=$capital; AverageCapital=$avg
            ReportedROICPct=[decimal]::Round(100d*$reportedNOPAT/$avg,2)
            ExDispositionROICPct=[decimal]::Round(100d*$normalizedNOPAT/$avg,2)
        }
    }
}
$results | Format-Table | Out-String -Width 140
[decimal]$total = 0d
foreach ($row in $airbus) {
    $year,$ebit,$equity,$debtLT,$debtST = $row
    $grossCapital = ([decimal]$equity + $debtLT + $debtST) * $eurusd
    $total += $grossCapital
    'Airbus {0} EBIT USD {1:F3} and gross funding capital USD {2:F3}' -f $year,([decimal]$ebit*$eurusd),$grossCapital
}
$ebit2025 = [decimal]$airbus[1][1] * $eurusd
'Airbus FY25 NOPAT / average gross funding capital = {0:P2}' -f ($ebit2025*(1d-$tax)/($total/2d))
