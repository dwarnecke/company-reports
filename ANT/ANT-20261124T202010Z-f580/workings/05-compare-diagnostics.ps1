# Compare-stage diagnostics for ANT.
# Valuation date: 2026-11-24. USD millions except per-share values and shares (millions).
# All arithmetic is [decimal]; discount factors are built by the refute-stage function through repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: corrected run constants and FactSet median calendar-year consensus reported on 2026-11-24.
[decimal]$runShares = 18346.796755
[decimal]$runR = 0.0933
[decimal]$runG = 0.04
[decimal]$consensusRevenue2026 = 54953
[decimal]$consensusRevenue2027 = 135875
[decimal]$consensusRevenue2028 = 254801
[decimal]$consensusEps2026 = 0.56
[decimal]$consensusEps2027 = 0.10
[decimal]$consensusEps2028 = 1.38

# Outside-method inputs stated in the cited research.
[decimal]$moneybaseR = 0.10
[decimal]$moneybaseG = 0.03
[decimal]$moneybaseEquity = 1554000
[decimal]$moneybasePerShare = 86.28
[decimal]$moneybaseFullCash = 212700
[decimal]$damodaranInitialR = 0.0974
[decimal]$damodaranTerminalG = 0.049
[decimal]$damodaranOptionValue = 127427.25
[decimal]$damodaranShareDenominator = 15901.84

# Import the independently checked corrected schedules and valuation function without reproducing its printed report.
. .\04-refute-recompute.ps1 | Out-Null

# Required small known calculation.
[decimal]$checkAccumulator = 1
$checkAccumulator *= 1.10
$checkAccumulator *= 1.10
[decimal]$check = 100 / $checkAccumulator
if ($check -lt 82.6446 -or $check -gt 82.6447) { throw 'Known discount check failed.' }

$corrected = $cases.R3
$baseValues = @()
foreach ($outcome in $outcomes) { $baseValues += Value-Outcome $outcome $corrected $runR $true $false }

function Get-ModelRow([int]$period) {
  [decimal]$revenue = 0
  [decimal]$netIncome = 0
  foreach ($value in $baseValues) {
    $row = $value.Rows[$period - 1]
    $revenue += $value.P * $row.Revenue
    $netIncome += $value.P * $row.NI
  }
  [pscustomobject]@{ Revenue = $revenue; NetIncome = $netIncome; Eps = $netIncome / $runShares }
}

function Get-O1Row([int]$period) {
  $value = $baseValues | Where-Object Id -eq 'O1'
  $row = $value.Rows[$period - 1]
  [pscustomobject]@{ Revenue = [decimal]$row.Revenue; NetIncome = [decimal]$row.NI; Eps = [decimal]$row.NI / $runShares }
}

function Get-ConsensusRow([int]$period) {
  if ($period -eq 1) {
    [decimal]$revenue = ($consensusRevenue2026 * 37 / 365) + ($consensusRevenue2027 * 328 / 365)
    [decimal]$eps = ($consensusEps2026 * 37 / 365) + ($consensusEps2027 * 328 / 365)
  } elseif ($period -eq 2) {
    [decimal]$revenue = ($consensusRevenue2027 * 37 / 366) + ($consensusRevenue2028 * 329 / 366)
    [decimal]$eps = ($consensusEps2027 * 37 / 366) + ($consensusEps2028 * 329 / 366)
  } else { throw 'Consensus rebasing is defined only for periods 1 and 2.' }
  [pscustomobject]@{ Revenue = $revenue; NetIncome = $eps * $runShares; Eps = $eps }
}

function Get-WeightedValue([decimal]$discountRate,[decimal]$growth,[decimal]$shareCount) {
  [decimal]$priorGrowth = $script:g
  $script:g = $growth
  try {
    $bridgeCase = [pscustomobject]@{ Shares=$shareCount; Cash=$corrected.Cash; Equity=$corrected.Equity; CorrectTax=$true }
    [decimal]$weighted = 0
    foreach ($outcome in $outcomes) {
      $v = Value-Outcome $outcome $bridgeCase $discountRate $true $false
      $weighted += $outcome.P * $v.PerShare
    }
    # O6 remains zero under the corrected recovery case.
    return $weighted
  } finally { $script:g = $priorGrowth }
}

$model1 = Get-ModelRow 1
$model2 = Get-ModelRow 2
$o1p1 = Get-O1Row 1
$o1p2 = Get-O1Row 2
$cons1 = Get-ConsensusRow 1
$cons2 = Get-ConsensusRow 2

[decimal]$gap1 = $cons1.NetIncome - $o1p1.NetIncome
[decimal]$gap2 = $cons2.NetIncome - $o1p2.NetIncome
[decimal]$scale1 = ($cons1.Revenue - $o1p1.Revenue) * ($o1p1.NetIncome / $o1p1.Revenue)
[decimal]$scale2 = ($cons2.Revenue - $o1p2.Revenue) * ($o1p2.NetIncome / $o1p2.Revenue)
[decimal]$unresolved1 = $gap1 - $scale1
[decimal]$unresolved2 = $gap2 - $scale2

[decimal]$baseWeighted = Get-WeightedValue $runR $runG $runShares
[decimal]$moneybaseRateOnly = Get-WeightedValue $moneybaseR $runG $runShares
[decimal]$moneybaseGrowthOnly = Get-WeightedValue $runR $moneybaseG $runShares
[decimal]$moneybaseShares = $moneybaseEquity / $moneybasePerShare
[decimal]$moneybaseShareOnly = Get-WeightedValue $runR $runG $moneybaseShares
[decimal]$moneybaseCashEffect = ($moneybaseFullCash - [decimal]($corrected.Cash - $minimumOperatingCash)) / $runShares
[decimal]$damodaranRateOnly = Get-WeightedValue $damodaranInitialR $runG $runShares
[decimal]$damodaranGrowthOnly = Get-WeightedValue $runR $damodaranTerminalG $runShares
[decimal]$baseAggregateEquity = $baseWeighted * $runShares
[decimal]$damodaranOptionConvention = ($baseAggregateEquity - $damodaranOptionValue) / $damodaranShareDenominator

Write-Output ('CHECK|100/(1.10*1.10)|{0:N8}' -f $check)
Write-Output ('CONSENSUS_INPUT|FY2026|Revenue={0}|EPS={1}' -f $consensusRevenue2026,$consensusEps2026)
Write-Output ('CONSENSUS_INPUT|FY2027|Revenue={0}|EPS={1}' -f $consensusRevenue2027,$consensusEps2027)
Write-Output ('CONSENSUS_INPUT|FY2028|Revenue={0}|EPS={1}' -f $consensusRevenue2028,$consensusEps2028)
foreach ($p in 1,2) {
  $c = if ($p -eq 1) { $cons1 } else { $cons2 }
  $m = if ($p -eq 1) { $model1 } else { $model2 }
  $o = if ($p -eq 1) { $o1p1 } else { $o1p2 }
  Write-Output ('CONSENSUS|P{0}|Revenue={1:N3}|NI={2:N3}|EPS={3:N6}' -f $p,$c.Revenue,$c.NetIncome,$c.Eps)
  Write-Output ('MODEL_WEIGHTED|P{0}|Revenue={1:N3}|NI={2:N3}|EPS={3:N6}' -f $p,$m.Revenue,$m.NetIncome,$m.Eps)
  Write-Output ('MODEL_O1|P{0}|Revenue={1:N3}|NI={2:N3}|EPS={3:N6}' -f $p,$o.Revenue,$o.NetIncome,$o.Eps)
}
Write-Output ('GAP|P1|Gap={0:N3}|Scale={1:N3}|BasisPlusMargin={2:N3}' -f $gap1,$scale1,$unresolved1)
Write-Output ('GAP|P2|Gap={0:N3}|Scale={1:N3}|BasisPlusMargin={2:N3}' -f $gap2,$scale2,$unresolved2)
Write-Output ('BRIDGE|BaseWeighted|{0:N6}' -f $baseWeighted)
Write-Output ('BRIDGE|MoneybaseRate10|Value={0:N6}|Effect={1:N6}' -f $moneybaseRateOnly,($moneybaseRateOnly-$baseWeighted))
Write-Output ('BRIDGE|MoneybaseGrowth3|Value={0:N6}|Effect={1:N6}' -f $moneybaseGrowthOnly,($moneybaseGrowthOnly-$baseWeighted))
Write-Output ('BRIDGE|MoneybaseShares|Shares={0:N6}|Value={1:N6}|Effect={2:N6}' -f $moneybaseShares,$moneybaseShareOnly,($moneybaseShareOnly-$baseWeighted))
Write-Output ('BRIDGE|MoneybaseFullCash|Effect={0:N6}' -f $moneybaseCashEffect)
Write-Output ('BRIDGE|DamodaranInitialRate9.74|Value={0:N6}|Effect={1:N6}' -f $damodaranRateOnly,($damodaranRateOnly-$baseWeighted))
Write-Output ('BRIDGE|DamodaranTerminalGrowth4.9|Value={0:N6}|Effect={1:N6}' -f $damodaranGrowthOnly,($damodaranGrowthOnly-$baseWeighted))
Write-Output ('BRIDGE|DamodaranOptionConvention|Value={0:N6}|Effect={1:N6}' -f $damodaranOptionConvention,($damodaranOptionConvention-$baseWeighted))
