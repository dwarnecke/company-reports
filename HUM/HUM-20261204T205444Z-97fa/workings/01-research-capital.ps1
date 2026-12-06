# Humana September 2026 Form 10-Q Note 12 and November 17 Form 8-K Exhibit 99.2.
# Outstanding and accepted principal are in USD millions. Price is per $1,000 face.
$tenders = @(
    [pscustomobject]@{ Year=2032; Outstanding='487.850'; Accepted='248.416'; Price='852.68' }
    [pscustomobject]@{ Year=2029; Outstanding='339.623'; Accepted='172.052'; Price='945.78' }
    [pscustomobject]@{ Year=2029; Outstanding='528.559'; Accepted='388.310'; Price='965.64' }
    [pscustomobject]@{ Year=2030; Outstanding='500.000'; Accepted='210.634'; Price='982.91' }
    [pscustomobject]@{ Year=2027; Outstanding='520.488'; Accepted='238.532'; Price='993.93' }
    [pscustomobject]@{ Year=2027; Outstanding='429.283'; Accepted='109.877'; Price='998.45' }
    [pscustomobject]@{ Year=2031; Outstanding='1500.000'; Accepted='198.661'; Price='989.92' }
    [pscustomobject]@{ Year=2028; Outstanding='493.420'; Accepted='0'; Price='1005.77' }
)
$other2028Face = [decimal]500
$attributableFY25 = [decimal]1188
$attributableFY24 = [decimal]1207
$commonEquityFY25 = [decimal]17657
$commonEquityFY24 = [decimal]16375
$sharesFY25 = 198719321 - 78128009
$sharesFY24 = 198718810 - 78077195
$sbcFY25 = [decimal]241

$ErrorActionPreference = 'Stop'
$principal = [decimal]0
$cash = [decimal]0
$remainingByYear = @{}
foreach ($series in $tenders) {
    $accepted = [decimal]$series.Accepted
    $principal += $accepted
    $cash += $accepted * [decimal]$series.Price / [decimal]1000
    $remainingByYear[$series.Year] = [decimal]$remainingByYear[$series.Year] + ([decimal]$series.Outstanding - $accepted)
}
$remainingByYear[2028] += $other2028Face
foreach ($year in (2027..2032)) {
    '{0} post-tender face, $m: {1:N3}' -f $year, $remainingByYear[$year]
}
'Tendered principal, $m: {0:N3}' -f $principal
'Consideration excluding accrued interest, $m: {0:N3}' -f $cash
'FY25 common ROE on average equity: {0:P2}' -f ($attributableFY25 / (($commonEquityFY25 + $commonEquityFY24) / [decimal]2))
'Common outstanding Dec 2024: {0:N0}; Dec 2025: {1:N0}' -f $sharesFY24, $sharesFY25
