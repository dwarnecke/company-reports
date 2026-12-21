Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Report inputs. Market return judgments recorded before obtaining the quote.
$normalizedReturnOnOperatingCapital = 0.080d
$corporateRefinancingCost = 0.064d
$financingDebt = 5.907d
$investedCapital = 9.581d
$outcomes = @(
    @{ Name='Ecosystem Compounds'; Probability=0.50d; Value=1721.95d },
    @{ Name='Primary Banking'; Probability=0.15d; Value=2570.86d },
    @{ Name='Marketplace Parity'; Probability=0.25d; Value=425.08d },
    @{ Name='Credit Retrenchment'; Probability=0.08d; Value=1198.14d },
    @{ Name='Creditor Restructuring'; Probability=0.02d; Value=0.00d }
)

if (121d / (1.10d * 1.10d) -ne 100d) { throw 'Decimal arithmetic failed' }
$debtShare = $financingDebt / $investedCapital
$rawMarketReturn = ($normalizedReturnOnOperatingCapital - $corporateRefinancingCost * $debtShare) / (1d - $debtShare)
$marketReturn = [decimal]::Round($rawMarketReturn / 0.005d,0) * 0.005d
$weighted = 0d
$probability = 0d
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.Value
    $probability += $outcome.Probability
}
if ($probability -ne 1d) { throw 'Probability sum differs from one' }
'Required equity return before rounding {0:P5}; rounded market rate {1:P1}' -f $rawMarketReturn,$marketReturn
'Weighted fair value {0:F5}; report figure {1:F0}; probability sum {2:F9}' -f $weighted,$weighted,$probability
$outcomes | ForEach-Object { '{0}: {1:F2}, {2:F2}' -f $_.Name,$_.Probability,$_.Value }
