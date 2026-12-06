$ErrorActionPreference = 'Stop'

# Load the independent refute-stage rebuild; suppress its reporting and use only its
# independently derived audit schedules and driver configuration.
$null = . .\refute_calc.ps1

$ids = @('H','S','G','E','P','F')
$names = @{H='Hygiene Platform';S='Core Stability';G='GOJO Drag';E='Brand Erosion';P='Portfolio Reset';F='Financial Restructuring'}
$reported = @{H=[decimal]'102.23';S=[decimal]'81.15';G=[decimal]'66.49';E=[decimal]'48.50';P=[decimal]'64.46';F=[decimal]'1.99'}

$probability = [decimal]0
$weightedFull = [decimal]0
$weightedDisplayed = [decimal]0
foreach ($id in $ids) {
  $probability += $cfg[$id].Prob
  $weightedFull += $cfg[$id].Prob * $audit[$id].Value
  $weightedDisplayed += $cfg[$id].Prob * $reported[$id]
  "OUTCOME|$id|name=$($names[$id])|prob=$($cfg[$id].Prob)|reported=$($reported[$id])|recomputed=$($audit[$id].Value)|difference="+($audit[$id].Value-$results[$id].PS)
}

"CHECK|count=$($ids.Count)|unique=$(($ids | Select-Object -Unique).Count)|probability=$probability"
"CHECK|weightedFull=$weightedFull|weightedDisplayed=$weightedDisplayed"

# The only quantified unsupported applied assumption retained after Refute.
$pProceeds = [decimal]'961.45'
$df3 = ([decimal]1+[decimal]'0.0918')*([decimal]1+[decimal]'0.0918')*([decimal]1+[decimal]'0.0918')
$pEffect = ($pProceeds/$df3)/[decimal]'121.288005'
$pWithout = $audit.P.Value-$pEffect
$weightedWithout = $weightedFull-$cfg.P.Prob*$pEffect
"LEFT_AS_IS|P_proceeds|P_effect="+(-$pEffect)+"|P_value_without=$pWithout|weighted_effect="+(-$cfg.P.Prob*$pEffect)+"|weighted_without=$weightedWithout"

# Previously disclosed joint sensitivity: FY-average shares, no excess-cash add-on,
# and no Portfolio Reset transaction proceeds.
$altShares = [decimal]'122.132'
$joint = [decimal]0
foreach ($id in $ids) {
  $equity = $audit[$id].PV
  if ($id -ne 'F') { $equity -= [decimal]'18' }
  if ($id -eq 'P') { $equity -= $pProceeds/$df3 }
  $jointValue = $equity/$altShares
  if ($jointValue -lt 0) { $jointValue = [decimal]0 }
  $joint += $cfg[$id].Prob*$jointValue
}
"SENSITIVITY|joint=$joint|effect="+($joint-$weightedFull)
