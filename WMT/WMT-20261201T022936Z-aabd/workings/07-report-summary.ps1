# Review outcome table and Research FY26/FY25 segment figures in USD billions.
$reviewPath = Join-Path (Split-Path -Parent $PSScriptRoot) '06-review.md'
[decimal]$consolidatedRevenue = 713.163d
$reportSegments = @(
    @{ Name='Walmart U.S.'; Current=485.599d; Prior=465.009d; EBIT=25.158d },
    @{ Name='Walmart International'; Current=131.988d; Prior=123.363d; EBIT=5.103d },
    @{ Name="Sam's Club U.S."; Current=95.540d; Prior=92.561d; EBIT=2.442d }
)
[decimal]$normalizedBorrowingCost = .047d
[decimal]$ordinaryEquityAllowance = .038d
[decimal]$closingQuote = 130.03d

[decimal]$knownDiscountFactor = 1d
foreach ($period in 1..2) { $knownDiscountFactor *= 1.10d }
if ((121d/$knownDiscountFactor) -ne 100d) { throw 'Known decimal check failed.' }

$review = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
$outcomes = [regex]::Matches($review, '(?m)^\| [A-F] \| ([^|]+?) \| (0\.\d{2}) \| \$(\d+\.\d{2}) \|\r?$')
if ($outcomes.Count -ne 6) { throw 'Review must contain six outcome rows.' }
[decimal]$weighted = 0d
[decimal]$totalProbability = 0d
foreach ($row in $outcomes) {
    [decimal]$probability = $row.Groups[2].Value
    [decimal]$value = $row.Groups[3].Value
    $totalProbability += $probability
    $weighted += $probability*$value
    '{0}: {1:F2} probability, {2:F2} per share.' -f $row.Groups[1].Value,$probability,$value
}
if ($totalProbability -ne 1d) { throw 'Outcome probabilities do not sum to one.' }
'Weighted per share before display rounding {0:F3}; to nearest dollar {1}.' -f $weighted,[math]::Round($weighted)
foreach ($segment in $reportSegments) {
    '{0}: revenue share {1:P4}, revenue growth {2:P4}, EBIT margin {3:P4}.' -f $segment.Name,
        ($segment.Current/$consolidatedRevenue),($segment.Current/$segment.Prior-1d),($segment.EBIT/$segment.Current)
}
'Market rate {0:P1}; regular close rounded to nearest dollar {1}.' -f
    ([math]::Round(($normalizedBorrowingCost+$ordinaryEquityAllowance)/.005d)*.005d),[math]::Round($closingQuote)
