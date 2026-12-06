Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Report-stage presentation checks. Monetary values are USD per share unless noted.
function D([object]$x) { return [decimal]$x }

[decimal]$known = (D 100) + (D 25) - (D 10)
if ($known -ne (D 115)) { throw 'Decimal arithmetic check failed.' }

[decimal]$totalRevenue = D 28893
$segments = @(
    [pscustomobject]@{Name='Brazil'; Revenue=D 15201; PriorRevenue=D 11406; Profit=D 2075},
    [pscustomobject]@{Name='Mexico'; Revenue=D 6475; PriorRevenue=D 4664; Profit=D 1171},
    [pscustomobject]@{Name='Argentina'; Revenue=D 5962; PriorRevenue=D 3818; Profit=D 2481},
    [pscustomobject]@{Name='Other countries'; Revenue=D 1255; PriorRevenue=D 889; Profit=D 176}
)

$outcomes = @(
    [pscustomobject]@{Name='Ecosystem compounding'; Probability=D '0.27'; Value=D '2627.56'},
    [pscustomobject]@{Name='Financial franchise'; Probability=D '0.14'; Value=D '2614.46'},
    [pscustomobject]@{Name='Reinvestment equilibrium'; Probability=D '0.34'; Value=D '1005.91'},
    [pscustomobject]@{Name='Credit retrenchment'; Probability=D '0.12'; Value=D '827.77'},
    [pscustomobject]@{Name='Ecosystem erosion'; Probability=D '0.10'; Value=D '230.67'},
    [pscustomobject]@{Name='Funding rupture'; Probability=D '0.03'; Value=D '0.00'}
)
[decimal]$weighted = 0
[decimal]$probabilityTotal = 0
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.Value
    $probabilityTotal += $outcome.Probability
}

[decimal]$regularSessionClose = D '1475.09'
[decimal]$quoteGap = $weighted - $regularSessionClose
[decimal]$quoteDiscount = $quoteGap / $weighted

Write-Output "Decimal arithmetic check: $known (PASS)"
Write-Output 'Segment presentation:'
foreach ($segment in $segments) {
    Write-Output ("{0}: share={1:P1}; revenue growth={2:P1}; segment margin={3:P1}" -f $segment.Name,($segment.Revenue/$totalRevenue),(($segment.Revenue/$segment.PriorRevenue)-1),($segment.Profit/$segment.Revenue))
}
Write-Output ("Probability sum={0}; weighted fair value={1:N4}; rounded={2:N0}" -f $probabilityTotal,$weighted,$weighted)
Write-Output ("Regular-session close={0:N2}; rounded={1:N0}; gap={2:N4}; quote below weighted value={3:P2}" -f $regularSessionClose,$regularSessionClose,$quoteGap,$quoteDiscount)
