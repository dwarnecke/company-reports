$ErrorActionPreference = 'Stop'

# Shift4 FY2024 and FY2025 Forms 10-K and Q3 2026 Form 10-Q. All USD millions.
# Debt carrying amount, total equity incl. separate redeemable minorities, TRA, cash.
$historical = @(
    @{ Year='FY2023'; Debt=1750.2; Equity=868.4; Tra=5.1; Cash=455.0; Ebit=115 }
    @{ Year='FY2024'; Debt=2841.0; Equity=1017.7; Tra=365.5; Cash=1211.9; Ebit=251 }
    @{ Year='FY2025'; Debt=4546; Equity=1957; Tra=369; Cash=964; Ebit=337 }
    @{ Year='LTM Sep 2026'; Debt=5483; Equity=1580; Tra=227; Cash=1242; Ebit=395 }
)
[decimal]$cashFloor = 300
[decimal]$tax = 0.25
[decimal]$lastCapital = 0
foreach ($p in $historical) {
    [decimal]$capital = [decimal]$p.Debt + [decimal]$p.Equity + [decimal]$p.Tra - ([decimal]$p.Cash - $cashFloor)
    [decimal]$nopat = [decimal]$p.Ebit * (1 - $tax)
    if ($lastCapital -gt 0 -and $p.Year -ne 'LTM Sep 2026') {
        [decimal]$return = $nopat / (($capital + $lastCapital) / 2)
    } else {
        [decimal]$return = $nopat / $capital
    }
    '{0} | NOPAT {1:F2} | ending operating capital {2:F2} | book return {3:P2}' -f $p.Year,$nopat,$capital,$return
    $lastCapital = $capital
}
'LTM share of gross revenue consumed by reported cash capex: {0:P2}' -f ([decimal]271 / 4924)
'LTM share of economic net revenue consumed by cash capex and capitalized customer acquisition: {0:P2}' -f ([decimal](271 + 76) / 2431)
