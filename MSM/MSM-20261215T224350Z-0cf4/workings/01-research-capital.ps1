$ErrorActionPreference = 'Stop'

# MSC FY26 10-K, Notes 4, 5, 11 and 13; FY25 10-K Note 12;
# December 2026 proxy, beneficial ownership and Appendix A; Q4 earnings exhibit.
# Dollars and share counts in millions except where indicated.
[decimal]$currentDebt = 317.191
[decimal]$longTermDebt = 159.756
[decimal]$cash = 65.028
[decimal]$receivablesSold = 350
[decimal]$interest = 21.715
[decimal]$rpaFees = 15.311
[decimal]$ebit = 320.566
[decimal]$cashFlowDA = 101.395
[decimal]$cloudAmort = 1.399
[decimal]$sbc = 19.017
[decimal]$creditCommitment = 600
[decimal]$creditDraw = 60
[decimal]$lettersOfCredit = 9.528
[decimal]$octoberRepayment = 25
[decimal]$novemberBasicShares = 55.825366
[decimal]$lastQuarterBasic = 55.848
[decimal]$lastQuarterDiluted = 56.095
[decimal]$weightedAvg2024 = 56.441
[decimal]$weightedAvg2026 = 55.990
$returnInputs = @(
    @{ Year = 2024; AdjustedNOPAT = 304.072d; AdjustedAverageCapital = 1900.259d; AverageRPA = 300d }
    @{ Year = 2025; AdjustedNOPAT = 237.049d; AdjustedAverageCapital = 1847.327d; AverageRPA = 300d }
    @{ Year = 2026; AdjustedNOPAT = 285.605d; AdjustedAverageCapital = 1860.796d; AverageRPA = 337.5d }
)
$repurchases = @(
    @{ Year = 2024; Cost = 187.695d; Shares = 1.991d }
    @{ Year = 2025; Cost = 39.317d; Shares = 0.496d }
    @{ Year = 2026; Cost = 13.967d; Shares = 0.162d }
)

[decimal]$debt = $currentDebt + $longTermDebt
[decimal]$adjustedNetDebt = $debt + $receivablesSold - $cash
[decimal]$ebitda = $ebit + $cashFlowDA + $cloudAmort
[decimal]$unusedCredit = $creditCommitment - $creditDraw - $lettersOfCredit
'Filed debt {0:F3}; net debt {1:F3}; net debt including receivables financing {2:F3}' -f $debt, ($debt - $cash), $adjustedNetDebt
'Revolver available at year-end {0:F3}; after known repayment assuming same letters of credit {1:F3}' -f $unusedCredit, ($unusedCredit + $octoberRepayment)
'EBIT / interest {0:F2}x; with RPA fees {1:F2}x; EBITDA plus SBC / combined cost {2:F2}x; adjusted net debt / EBITDA {3:F2}x' -f ($ebit / $interest), ($ebit / ($interest + $rpaFees)), (($ebitda + $sbc) / ($interest + $rpaFees)), ($adjustedNetDebt / $ebitda)
'Estimated current diluted Class A shares {0:F6} million; FY24-FY26 change in weighted average diluted shares {1:P2}' -f ($novemberBasicShares + $lastQuarterDiluted - $lastQuarterBasic), ($weightedAvg2026 / $weightedAvg2024 - 1)
foreach ($item in $returnInputs) {
    '{0} ROIC including RPA in invested capital {1:P2}' -f $item.Year, ($item.AdjustedNOPAT / ($item.AdjustedAverageCapital + $item.AverageRPA))
}
foreach ($item in $repurchases) {
    '{0} cash per share repurchased {1:F2}' -f $item.Year, ($item.Cost / $item.Shares)
}
