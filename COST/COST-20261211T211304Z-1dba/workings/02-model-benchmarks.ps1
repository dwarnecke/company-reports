$ErrorActionPreference = 'Stop'

# USD billions. PriceSmart FY2026 Form 10-K consolidated statements and Note 12.
$sm2025 = @{ Equity=1.247372d; ShortDebt=0.012286d; CurrentLongDebt=0.038675d; LongDebt=0.147922d
    FinanceLeases=0.0000d; Cash=0.241024d; Investments=0.073186d }
$sm2026 = @{ Equity=1.455350d; ShortDebt=0.001861d; CurrentLongDebt=0.064591d; LongDebt=0.102954d
    FinanceLeases=0.0227d; Cash=0.220788d; Investments=0.111413d }
$smEbit = 0.261017d
$smPretax = 0.227698d
$smTax = 0.061112d
$costPretax = @(9.740d,10.818d,12.251d)
$costBookTaxes = @(2.373d,2.719d,3.025d)
$costCashTaxes = @(2.319d,2.917d,2.839d)
$costDiscreteTaxes = @(0.202d,0.100d,0.155d)
$cboNominal2031 = 38813d
$cboNominal2036 = 46712d
$usdaReal1997 = 738d
$usdaReal2025 = 1100d

function Get-Cagr([decimal]$start,[decimal]$finish,[int]$years) {
    $low = [decimal]-0.90
    $high = [decimal]0.90
    for ($pass=0; $pass -lt 80; $pass++) {
        $middle = ($low+$high)/2d
        $factor = [decimal]1
        for ($year=0; $year -lt $years; $year++) { $factor *= 1d+$middle }
        if ($factor -lt $finish/$start) { $low = $middle } else { $high = $middle }
    }
    ($low+$high)/2d
}

function Get-Capital($s,[bool]$removeCash) {
    $capital = $s.Equity+$s.ShortDebt+$s.CurrentLongDebt+$s.LongDebt+$s.FinanceLeases
    if ($removeCash) { $capital -= $s.Cash+$s.Investments }
    $capital
}

if ([decimal]::Round((Get-Cagr 100d 121d 2),10) -ne 0.1d) { throw 'Known CAGR check failed' }
$smNopat = $smEbit*(1d-$smTax/$smPretax)
$smAvgCapital = ((Get-Capital $sm2025 $true)+(Get-Capital $sm2026 $true))/2d
$smCapitalIncludingCash = ((Get-Capital $sm2025 $false)+(Get-Capital $sm2026 $false))/2d
'PriceSmart NOPAT {0:N5}; average capital {1:N5}; ROIC {2:P2} excluding cash or {3:P2} including cash' -f
    $smNopat,$smAvgCapital,($smNopat/$smAvgCapital),($smNopat/$smCapitalIncludingCash)
for ($i=0; $i -lt 3; $i++) {
    'Costco FY{0}: book {1:P2}; cash {2:P2}; add disclosed tax benefits back {3:P2} before associated income tax on operating adjustments' -f
        (2024+$i),($costBookTaxes[$i]/$costPretax[$i]),($costCashTaxes[$i]/$costPretax[$i]),
        (($costBookTaxes[$i]+$costDiscreteTaxes[$i])/$costPretax[$i])
}
'CBO CY2031-36 nominal GDP CAGR: {0:P2}' -f (Get-Cagr $cboNominal2031 $cboNominal2036 5)
'USDA 1997-2025 real food-at-home dollars CAGR: {0:P2}' -f (Get-Cagr $usdaReal1997 $usdaReal2025 28)
'Illustrative 5.5% baseline fuel spread at the NACS 2025 US average $3.12 pump price: {0:N1} U.S. cents' -f (0.055d*3.12d*100d)
