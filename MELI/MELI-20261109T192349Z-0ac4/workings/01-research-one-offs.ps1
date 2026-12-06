$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions. Each TTM line is FY2025 + 9M2026 -
# 9M2025, matching the period bridge used in the research document.
[decimal]$known = [decimal]9 / [decimal]3
if ($known -ne [decimal]3) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "Decimal self-test: 9 / 3 = $known"

$items = @(
    [pscustomobject]@{ Item = 'Digital-asset fair-value result'; FY2025 = [decimal]10; YTD2026 = [decimal]0; YTD2025 = [decimal]13 },
    [pscustomobject]@{ Item = 'Loan-sale gains'; FY2025 = [decimal]2; YTD2026 = [decimal]28; YTD2025 = [decimal]1 },
    [pscustomobject]@{ Item = 'Aggregate provision for contingencies'; FY2025 = [decimal]106; YTD2026 = [decimal]126; YTD2025 = [decimal]71 },
    [pscustomobject]@{ Item = 'Company adjusted free cash flow'; FY2025 = [decimal]1481; YTD2026 = [decimal]443; YTD2025 = [decimal]718 }
)

Write-Output "`nTTM checks:"
foreach ($row in $items) {
    [decimal]$ttm = $row.FY2025 + $row.YTD2026 - $row.YTD2025
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $row.Item, $row.FY2025, $row.YTD2026, $row.YTD2025, $ttm)
}

# A positive digital-asset result is a gain. The TTM result below is therefore
# a loss of 3, entirely arising in Q4 2025. Equity-at-cost impairment of 19 and
# the ICMS-DIFAL provision reversal of 33 both occurred in FY2025 and remain in
# the TTM period because neither occurred in 9M2025.
[decimal]$equityAtCostImpairmentTTM = [decimal]19
[decimal]$icmsDifalReversalTTM = [decimal]33
Write-Output "Equity-at-cost impairment retained in TTM: $equityAtCostImpairmentTTM"
Write-Output "ICMS-DIFAL provision reversal retained in TTM: $icmsDifalReversalTTM"
