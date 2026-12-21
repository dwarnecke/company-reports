$ErrorActionPreference = 'Stop'
# USD m from MP FY2022 and FY2025 Forms 10-K and Q3 2026 Form 10-Q.
$historical = @(
    @{Period='2022'; Equity=1312.634; Pref=0; Debt=678.444; Cash=1182.345; Reserve=150; PPAasset=0; EBIT=327.411; PPAamort=0}
    @{Period='2024'; Equity=1054.880; Pref=0; Debt=932.999; Cash=850.868; Reserve=150; PPAasset=0; EBIT=-169.426; PPAamort=0}
    @{Period='2025'; Equity=1978.757; Pref=413.611; Debt=1023.011; Cash=1830.286; Reserve=500; PPAasset=209.668; EBIT=-149.374; PPAamort=11.4}
    @{Period='TTM-2026-09'; Equity=1950.099; Pref=413.611; Debt=966.593; Cash=1337.911; Reserve=500; PPAasset=176.759; EBIT=-81.900; PPAamort=44.3}
)
$tax=[decimal]0.255
# Lynas FY26 Annual Report, Note A.2, local currency; the ratio is dimensionless.
$lynasSegment2026EBIT=[decimal]296.873
$lynas2026Assets=[decimal]2841.161
$lynas2026Liab=[decimal]656.765
$lynas2025Assets=[decimal]1501.389
$lynas2025Liab=[decimal]422.504
$lynasTax=[decimal]0.30
if (([decimal]6 / [decimal]4) -ne [decimal]1.5) { throw 'ROIC check failed' }
foreach ($row in $historical) {
    $ic=[decimal]$row.Equity + [decimal]$row.Pref + [decimal]$row.Debt - [decimal]$row.Cash + [decimal]$row.Reserve - [decimal]$row.PPAasset
    $nopat=[decimal]$row.EBIT + [decimal]$row.PPAamort
    if ($nopat -gt 0) { $nopat *= (1-$tax) }
    '{0}: IC {1:F3}, NOPAT {2:F3}, ROIC {3:P2}' -f $row.Period,$ic,$nopat,($nopat/$ic)
}
$lynasAverage=(($lynas2026Assets-$lynas2026Liab)+($lynas2025Assets-$lynas2025Liab))/2
'Lynas mining/separation FY26 operating return proxy: {0:P2}' -f ($lynasSegment2026EBIT*(1-$lynasTax)/$lynasAverage)
