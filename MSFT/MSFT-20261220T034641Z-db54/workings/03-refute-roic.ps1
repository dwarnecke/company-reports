$ErrorActionPreference='Stop'

# Billions, with September dividend amounts from the following year's comparative table where available.
# The investment and tax conventions match the research benchmark except for the excluded dividend payable.
$history=@(
    @{Year=2023; Equity=206.223d; Debt=47.237d; FinanceLease=17.067d; Liquid=111.262d; Restricted=0d; Dividends=5.051d; EBIT=88.523d; Tax=.190d},
    @{Year=2024; Equity=268.477d; Debt=51.630d; FinanceLease=27.145d; Liquid=75.543d; Restricted=0d; Dividends=5.574d; EBIT=109.433d; Tax=19.651d/107.787d},
    @{Year=2025; Equity=343.479d; Debt=43.151d; FinanceLease=46.172d; Liquid=94.565d; Restricted=0d; Dividends=6.168d; EBIT=128.528d; Tax=21.795d/123.627d},
    @{Year=2026; Equity=442.387d; Debt=40.294d; FinanceLease=66.594d; Liquid=76.843d; Restricted=3.8d; Dividends=6.759d; EBIT=155.237d; Tax=32.185d/165.934d}
)
foreach($observed in $history){
    $observed.Original=$observed.Equity+$observed.Debt+$observed.FinanceLease-$observed.Liquid+$observed.Restricted
    $observed.Corrected=$observed.Original+$observed.Dividends
}
'Fiscal year | Year-end dividends payable | NOPAT | Average adjusted capital | Original ROIC | Corrected ROIC'
for($i=1;$i -lt $history.Count;$i++){
    $year=$history[$i]; $prior=$history[$i-1]
    $nopat=$year.EBIT*(1-$year.Tax)
    $original=($year.Original+$prior.Original)/2
    $corrected=($year.Corrected+$prior.Corrected)/2
    '{0} | {1:F3} | {2:F3} | {3:F3} | {4:P2} | {5:P2}' -f $year.Year,$year.Dividends,$nopat,$corrected,($nopat/$original),($nopat/$corrected)
}
