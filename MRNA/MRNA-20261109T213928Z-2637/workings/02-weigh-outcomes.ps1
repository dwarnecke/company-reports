# Moderna weigh-stage outcome checks
# All money is USD billions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Valuation date and twelve-month period ends.
$valuationDate = [datetime]'2026-11-09'

# Research-stage baseline, USD billions.
$ttmRevenue = [decimal]2.525
$ttmNetIncome = [decimal]-2.789
$ttmDA = [decimal]0.257
$ttmCapex = [decimal]0.185
$ttmWorkingCapitalInvestment = [decimal]-0.280

# Subjective unconditional probabilities. These are judgments, not frequencies.
$probabilities = [ordered]@{
    O1_BroadOncology       = [decimal]0.30
    O2_MelanomaFranchise   = [decimal]0.36
    O3_AlternativeTherapy  = [decimal]0.06
    O4_SeasonalSelfFunding = [decimal]0.13
    O5_ControlledRunoff    = [decimal]0.12
    O6_FinancialDistress   = [decimal]0.03
}

# Operating ranges selected for the later model to turn into yearly schedules.
# Revenue ranges are Moderna-recognized revenue or collaboration-accounting
# equivalents; owner-cash margins follow NI + D&A - capex - WC investment -
# other reinvestment + net borrowing. P10 assumes zero net borrowing for O1-O5.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Broad oncology';       P3Low=5.0; P3High=7.0; P6Low=8.0; P6High=12.0; P10Low=10.0; P10High=16.0; OCFMarginLow=0.18; OCFMarginHigh=0.25 },
    [pscustomobject]@{ ID='O2'; Name='Melanoma franchise';   P3Low=4.0; P3High=5.5; P6Low=4.5; P6High=7.0;  P10Low=4.0;  P10High=7.0;  OCFMarginLow=0.08; OCFMarginHigh=0.15 },
    [pscustomobject]@{ ID='O3'; Name='Alternative therapy';  P3Low=3.0; P3High=4.5; P6Low=4.0; P6High=7.0;  P10Low=5.0;  P10High=9.0;  OCFMarginLow=0.10; OCFMarginHigh=0.18 },
    [pscustomobject]@{ ID='O4'; Name='Seasonal self-funding';P3Low=3.5; P3High=5.0; P6Low=4.0; P6High=6.0;  P10Low=3.5;  P10High=5.5;  OCFMarginLow=0.04; OCFMarginHigh=0.10 },
    [pscustomobject]@{ ID='O5'; Name='Controlled runoff';    P3Low=2.0; P3High=3.5; P6Low=1.5; P6High=3.0;  P10Low=1.0;  P10High=2.5;  OCFMarginLow=-0.05; OCFMarginHigh=0.02 }
)

# Known financial obligations, USD billions.
$cashInvestmentsSep2026 = [decimal]7.976
$termLoanFace = [decimal]0.600
$convertFace = [decimal]3.000
$totalDebtFace = $termLoanFace + $convertFace
$termLoanDue = [datetime]'2030-11-24'
$convertDue = [datetime]'2032-03-01'

# Decimal arithmetic self-test.
$test = ([decimal]1.25 + [decimal]2.75) / [decimal]2
if ($test -ne [decimal]2) { throw 'Decimal arithmetic self-test failed.' }

$probabilityTotal = [decimal]0
foreach ($p in $probabilities.Values) { $probabilityTotal += $p }
if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -gt 1e-9) {
    throw "Probabilities do not sum to one: $probabilityTotal"
}

Write-Output 'Arithmetic test: PASS'
Write-Output "Probability total: $($probabilityTotal.ToString('0.000000000'))"
Write-Output ''
Write-Output 'Period ends:'
1..10 | ForEach-Object {
    $end = $valuationDate.AddYears($_)
    Write-Output ("P{0}: {1:yyyy-MM-dd}" -f $_, $end)
}

Write-Output ''
Write-Output 'Research-stage baseline (USD billions):'
Write-Output ("Revenue={0:N3}; Net income={1:N3}; D&A={2:N3}; Capex={3:N3}; WC investment={4:N3}" -f $ttmRevenue,$ttmNetIncome,$ttmDA,$ttmCapex,$ttmWorkingCapitalInvestment)

Write-Output ''
Write-Output 'Outcome operating ranges (USD billions except margins):'
foreach ($o in $outcomes) {
    $p10OwnerCashLow = [decimal]$o.P10Low * [decimal]$o.OCFMarginLow
    $p10OwnerCashHigh = [decimal]$o.P10High * [decimal]$o.OCFMarginHigh
    Write-Output ("{0} {1}: P3 {2:N1}-{3:N1}; P6 {4:N1}-{5:N1}; P10 {6:N1}-{7:N1}; P10 OCF margin {8:P0}-{9:P0}; P10 OCF {10:N2}-{11:N2}" -f $o.ID,$o.Name,$o.P3Low,$o.P3High,$o.P6Low,$o.P6High,$o.P10Low,$o.P10High,$o.OCFMarginLow,$o.OCFMarginHigh,$p10OwnerCashLow,$p10OwnerCashHigh)
}

Write-Output ''
Write-Output 'Liquidity reference (USD billions):'
Write-Output ("Sep-2026 cash/investments={0:N3}; term loan face={1:N3} due {2:yyyy-MM-dd}; converts face={3:N3} due {4:yyyy-MM-dd}; total face debt={5:N3}" -f $cashInvestmentsSep2026,$termLoanFace,$termLoanDue,$convertFace,$convertDue,$totalDebtFace)

Write-Output ''
Write-Output 'Probabilities:'
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}={1:P1}" -f $entry.Key,$entry.Value)
}
