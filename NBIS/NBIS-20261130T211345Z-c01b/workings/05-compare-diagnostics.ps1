# NBIS outside comparisons as of 2026-11-30. Amounts are USD billions, shares are millions.
param([switch]$KeepRefuteProbabilities)

# MarketScreener, Projected Income Statement, annual and quarterly estimates.
# Annual entries are FY26 through FY28. Quarter entries are Q4 FY26 through Q3 FY28.
$annualSales = @(3.163d,12.332d,26.216d)
$annualIncome = @(-0.0104d,-1.180d,0.7647d)
$quarterSales = @(1.178d,1.765d,2.541d,3.448d,4.469d,5.276d,6.210d,7.380d)
$quarterIncome = @(-0.3262d,-0.3081d,-0.2866d,-0.1666d,-0.1361d,-0.0305d,0.121d,0.4248d)
$nineMonthSales = 1.9621d
$nineMonthIncome = 0.3933d

# C1. NVIDIA's November 30 disclosure adds supplier confirmation of an Israeli route to capacity.
$probabilityTransfer = 0.05d

# Published outside conventions. These values affect only the diagnostics below.
$sondeWacc = 0.105d
$sondeReturn = 0.12d
$sondeGrowth = 0.03d
$sondeShares = 317.4d
$sondeYears = 14
$communityRate = 0.0871d
$exitMultiple = 6.5d
$exitRate = 0.12d
$exitShares = 350d

. (Join-Path $PSScriptRoot '04-refute-valuation.ps1') | Out-Null

$fromRefute = [ordered]@{}
foreach ($id in $weights.Keys) { $fromRefute[$id] = $weights[$id] }
if (-not $KeepRefuteProbabilities) {
  $weights.C += $probabilityTransfer
  $weights.D -= $probabilityTransfer
}
if ((Add-Decimal $weights.Values) -ne 1d) { throw 'Outcome probabilities do not sum to one.' }
if ((100d*(2d/3d+1d/3d)) -ne 100d) { throw 'Quarter-stub convention check failed.' }

function Get-CalendarSeries($annual, $quarter, [decimal]$nineMonths) {
  $q4 = $annual[2] - (Add-Decimal $quarter[5..7])
  $usingQuarter = @(
    ($quarter[0]/3d+(Add-Decimal $quarter[1..3])+$quarter[4]*2d/3d),
    ($quarter[4]/3d+(Add-Decimal $quarter[5..7])+$q4*2d/3d)
  )
  $usingAnnual = @(
    (($annual[0]-$nineMonths)/3d+$annual[1]*11d/12d),
    ($annual[1]/12d+$annual[2]*11d/12d)
  )
  @{ Quarter=$usingQuarter; Annual=$usingAnnual; Q4=$q4 }
}

$salesSeries = Get-CalendarSeries $annualSales $quarterSales $nineMonthSales
$incomeSeries = Get-CalendarSeries $annualIncome $quarterIncome $nineMonthIncome
$operatingIds = @('A','B','C','D')
$paths = @{}
$values = @{}
foreach ($id in $operatingIds) {
  $paths[$id] = Get-Reconstruction $id $discount $false $false $true $true $true
  $values[$id] = [math]::Max(0d,$paths[$id].Raw+$bridgeValuePerShare)
}
$values.E = [math]::Max(0d,$revisedRawE)

function Get-Weighted($scenarioValues, $scenarioWeights) {
  Add-Decimal ($scenarioWeights.Keys | ForEach-Object { $scenarioWeights[$_] * $scenarioValues[$_] })
}

$baseline = Get-Weighted $values $weights
"BASE refute, compared, difference " + (Format-Amounts @((Get-Weighted $values $fromRefute),$baseline,($baseline-(Get-Weighted $values $fromRefute))))
"OUTCOMES A through E " + (Format-Amounts ($weights.Keys | ForEach-Object { @($weights[$_],$values[$_]) }))
"Q4 FY28 residual sales, net income " + (Format-Amounts @($salesSeries.Q4,$incomeSeries.Q4))

for ($i=0; $i -lt 2; $i++) {
  $caseSales = $paths.C.Periods[$i].Sales
  $caseIncome = $paths.C.Periods[$i].NI
  $weightedSales = Add-Decimal ($operatingIds | ForEach-Object { $weights[$_] * $paths[$_].Periods[$i].Sales })
  $weightedIncome = Add-Decimal ($operatingIds | ForEach-Object { $weights[$_] * $paths[$_].Periods[$i].NI })
  $refuteSales = Add-Decimal ($operatingIds | ForEach-Object { $fromRefute[$_] * $paths[$_].Periods[$i].Sales })
  $refuteIncome = Add-Decimal ($operatingIds | ForEach-Object { $fromRefute[$_] * $paths[$_].Periods[$i].NI })
  $comparison = [ordered]@{
    Quarterly=@($salesSeries.Quarter[$i],$incomeSeries.Quarter[$i]); Annual=@($salesSeries.Annual[$i],$incomeSeries.Annual[$i]);
    RefuteWeighted=@($refuteSales,$refuteIncome); ComparedWeighted=@($weightedSales,$weightedIncome);
    Commodity=@($caseSales,$caseIncome)
  }
  foreach ($series in $comparison.Keys) {
    $item = $comparison[$series]
    "PERIOD $($i+1) $series sales, income, EPS " + (Format-Amounts ($item+@($item[1]*1000d/$shares)))
  }
  foreach ($series in @('Quarterly','Annual')) {
    $item = $comparison[$series]
    $gap = $item[1]-$caseIncome
    $scaleEffect = ($item[0]-$caseSales)*$caseIncome/$caseSales
    "GAP $($i+1) $series total, scale, unidentified basis plus margin " + (Format-Amounts @($gap,$scaleEffect,($gap-$scaleEffect)))
  }
}

function Get-AssetValue([decimal]$rate, [decimal]$replacementR, [decimal]$replacementGrowth,
  [int]$horizon, [decimal]$shareCount, [decimal]$cashReclassified=0d, [bool]$midPeriod=$false) {
  $cashTiming = 1d
  if ($midPeriod) {
    for ($i=0; $i -lt 8; $i++) { $cashTiming = ($cashTiming+(1d+$rate)/$cashTiming)/2d }
    if ([math]::Abs($cashTiming*$cashTiming-(1d+$rate)) -gt 0.000000000001d) {
      throw 'Mid-period discount factor failed.'
    }
  }
  $result = @{ E=$values.E }
  foreach ($id in $operatingIds) {
    $path = $paths[$id]
    $cashPV = 0d
    $factor = 1d
    $lossPool = $initialNol
    foreach ($year in $path.Periods) {
      # Rerun the same tax convention before interest. SBC remains in operating expenses.
      $operatingIncome = $year.EBIT
      $lossShield = [math]::Min($lossPool,[math]::Max(0d,$operatingIncome)*$annualNolLimit)
      $lossPool = [math]::Min($maxNol,$lossPool-$lossShield+[math]::Max(0d,-$operatingIncome)*$lossNolShare)
      $operatingTax = [math]::Max($leakage*$year.Sales,($operatingIncome-$lossShield)*$taxRate)
      $investment = $year.Capex-$year.DA+$year.WC+$year.Other
      $factor *= 1d+$rate
      $cashPV += ($operatingIncome-$operatingTax-$investment)/$factor
    }
    $steadyR = $path.R
    if ($replacementR -gt 0d) { $steadyR = $replacementR }
    $growth = $path.g
    if ($replacementGrowth -gt 0d) { $growth = $replacementGrowth }
    $firstSteadyNopat = $path.Periods[-1].EBIT*(1d+$growth)*(1d-$taxRate)
    $firmCash = $firstSteadyNopat*(1d-$growth/$steadyR)
    for ($i=10; $i -lt $horizon; $i++) {
      $factor *= 1d+$rate
      $cashPV += $firmCash/$factor
      $firmCash *= 1d+$growth
    }
    $firmValue = $cashPV*$cashTiming+$firmCash/($rate-$growth)/$factor
    $equityValue = $firmValue-$opening.Debt+$excess+$estimatedBridgeSbc+$cashReclassified
    $result[$id] = [math]::Max(0d,$equityValue*1000d/$shareCount)
  }
  Get-Weighted $result $weights
}

function Get-EquityRateValue([decimal]$rate) {
  $result = @{ E=$values.E }
  foreach ($id in $operatingIds) {
    $path = $paths[$id]
    $assumptions = $drivers.cases[$id]
    $lastYear = $path.Periods[-1]
    $factor = 1d
    $cashPV = 0d
    foreach ($year in $path.Periods) {
      $factor *= 1d+$rate
      $cashPV += $year.Cash/$factor
    }
    $terminalPV = (Get-ExactTerminal $rate $path.g $path.Sales11 ($lastYear.EBIT*(1d+$path.g)) `
      $path.NetInvestment11 $path.Advance11 $lastYear.Closing.Debt $assumptions.NewRate)/$factor
    $result[$id] = [math]::Max(0d,($cashPV+$terminalPV)*1000d/$shares+($excess*1000d/$shares)+$bridgeValuePerShare)
  }
  Get-Weighted $result $weights
}

function Get-ExitValue([decimal]$rate, [decimal]$shareCount) {
  $result = @{ E=$values.E }
  foreach ($id in $operatingIds) {
    $first = $paths[$id].Periods[0]
    $second = $paths[$id].Periods[1]
    $adjustedEbitda = $second.EBIT+$second.DA+$second.SBC
    $endEquity = $adjustedEbitda*$exitMultiple-$first.Closing.Debt
    $result[$id] = [math]::Max(0d,($endEquity/(1d+$rate)+$excess+$estimatedBridgeSbc)*1000d/$shareCount)
  }
  Get-Weighted $result $weights
}

function Write-Bridge([string]$name, $stages) {
  $prior = $baseline
  foreach ($stage in $stages.GetEnumerator()) {
    "BRIDGE $name $($stage.Key) delta, level " + (Format-Amounts @(($stage.Value-$prior),$stage.Value))
    $prior = $stage.Value
  }
}

$firmBasis = Get-AssetValue $discount 0d 0d 10 $shares
$sondeBeforeExtension = Get-AssetValue $sondeWacc $sondeReturn $sondeGrowth 10 $shares
$sondeAfterExtension = Get-AssetValue $sondeWacc $sondeReturn $sondeGrowth $sondeYears $shares
if ([math]::Abs($sondeBeforeExtension-$sondeAfterExtension) -gt 0.00000001d) {
  throw 'Extending an already steady series changed its present value.'
}
Write-Bridge 'Morningstar' ([ordered]@{
  FirmBasis=$firmBasis; NoMoatReturn=(Get-AssetValue $discount $discount 0d 10 $shares)
})
Write-Bridge 'Sonde' ([ordered]@{
  FirmBasis=$firmBasis; Rate=(Get-AssetValue $sondeWacc 0d 0d 10 $shares)
  Return=(Get-AssetValue $sondeWacc $sondeReturn 0d 10 $shares); Growth=$sondeBeforeExtension
  Horizon=$sondeAfterExtension; Shares=(Get-AssetValue $sondeWacc $sondeReturn $sondeGrowth $sondeYears $sondeShares)
  RestrictedCash=(Get-AssetValue $sondeWacc $sondeReturn $sondeGrowth $sondeYears $sondeShares $restricted)
  MidPeriodCash=(Get-AssetValue $sondeWacc $sondeReturn $sondeGrowth $sondeYears $sondeShares $restricted $true)
})
Write-Bridge 'Community' ([ordered]@{ RateOnly=(Get-EquityRateValue $communityRate) })
Write-Bridge 'BeatingTheBull' ([ordered]@{
  MultipleBasis=(Get-ExitValue $discount $shares); Rate=(Get-ExitValue $exitRate $shares); Shares=(Get-ExitValue $exitRate $exitShares)
})

foreach ($id in @('C','D')) {
  $sensitivityPaths = @(
    (Get-Reconstruction $id ($discount-0.01d) $false $false $true $true $true),
    (Get-Reconstruction $id ($discount+0.01d) $false $false $true $true $true),
    (Get-Reconstruction $id $discount $true $false $true $true $true),
    (Get-Reconstruction $id $discount $false $true $true $true $true)
  )
  "SENS $id " + (Format-Amounts ($sensitivityPaths | ForEach-Object { [math]::Max(0d,$_.Raw+$bridgeValuePerShare) }))
}
