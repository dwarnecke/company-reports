# Final independent review of the corrected ANT model.
# Valuation date: 2026-11-24. USD millions except per-share values; shares are millions.
# Uses only [decimal] arithmetic and repeated-multiplication discount factors.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$value) { [decimal]::Parse($value,[Globalization.CultureInfo]::InvariantCulture) }
function DecArray([string]$values) {
  [decimal[]]$result = @()
  foreach ($value in $values.Split(',')) { $result += Dec $value }
  return ,$result
}
function Minimum([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Maximum([decimal]$a,[decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Absolute([decimal]$a) { if ($a -lt 0) { -$a } else { $a } }

# Required small known calculation.
[decimal]$knownFactor = 1
$knownFactor *= Dec '1.10'
$knownFactor *= Dec '1.10'
[decimal]$knownResult = (Dec '100') / $knownFactor
if ($knownResult -lt (Dec '82.6446') -or $knownResult -gt (Dec '82.6447')) { throw 'Known calculation failed.' }

# Constants and corrected post-offering inputs.
[decimal]$riskFree = Dec '0.0492'
[decimal]$equityRiskPremium = Dec '0.0441'
[decimal]$discountRate = $riskFree + $equityRiskPremium
[decimal]$terminalGrowth = Dec '0.04'
[decimal]$taxRate = Dec '0.25'
[decimal]$debtRate = Dec '0.066'
[decimal]$openingDebt = Dec '1674'
[decimal]$openingNol = Dec '8200'
[decimal]$openingCredits = Dec '999'
[decimal]$minimumCash = Dec '35000'

# Re-derive the gross economic share count directly from the final prospectus bridge and closing.
[decimal]$classATotal = Dec '7585256149'
[decimal]$classNTotal = Dec '7766496616'
[decimal]$grossOptions = Dec '1774342693'
[decimal]$rsus = Dec '1073701297'
[decimal]$overAllotment = Dec '147000000'
[decimal]$correctedShares = ($classATotal + $classNTotal + $grossOptions + $rsus + $overAllotment) / (Dec '1000000')
if ($correctedShares -ne (Dec '18346.796755')) { throw "Share bridge failed: $correctedShares" }
[decimal]$correctedCash = (Dec '232351') + ((Dec '147') * (Dec '83'))
[decimal]$correctedEquity = (Dec '128887') + ((Dec '147') * (Dec '83'))
[decimal]$excessAssets = $correctedCash - $minimumCash
[decimal]$debtShare = $openingDebt / ($openingDebt + $correctedEquity)

# Recompute the TTM baseline touched by refute from FY2025 + 9M2026 - 9M2025.
$history = [ordered]@{
  Revenue = @(4585,33242,2545); OperatingIncome = @(-8060,-1260,-5224); NetIncome = @(-41965,-104039,-25107)
  DandA = @(40,250,24); Capex = @(131,925,111); SBC = @(1165,3255,591); CFO = @(-2637,6569,-2024)
  AR = @(-834,-7076,-500); Prepaids = @(1771,1435,779); Payables = @(2079,4377,1867)
  Leases = @(13,-11,24); DeferredRevenue = @(241,1702,194)
}
$baseline = [ordered]@{}
foreach ($key in $history.Keys) {
  $v = $history[$key]
  $baseline[$key] = (Dec "$($v[0])") + (Dec "$($v[1])") - (Dec "$($v[2])")
}
[decimal]$baselineWci = -($baseline.AR + $baseline.Prepaids + $baseline.Payables + $baseline.Leases + $baseline.DeferredRevenue)
if ($baseline.Revenue -ne 35282 -or $baseline.OperatingIncome -ne -4096 -or $baseline.NetIncome -ne -120897 -or
    $baseline.DandA -ne 266 -or $baseline.Capex -ne 945 -or $baseline.SBC -ne 3829 -or $baseline.CFO -ne 5956 -or
    $baselineWci -ne -1333) { throw 'TTM baseline did not reproduce.' }

# Opening operating balance sheet; excess assets stay outside it.
[decimal]$openingCash = Dec '35000'
[decimal]$openingAr = Dec '7892'
[decimal]$openingPrepaids = Dec '1283'
[decimal]$openingCurrentLiabilities = Dec '11322'
[decimal]$openingPpe = Dec '3061'
[decimal]$openingOtherAssets = Dec '7054'
[decimal]$openingWorkingCapital = $openingCash + $openingAr + $openingPrepaids - $openingCurrentLiabilities
[decimal]$openingOperatingEquity = $openingCash + $openingAr + $openingPrepaids + $openingPpe + $openingOtherAssets - $openingCurrentLiabilities - $openingDebt

# Weigh/model drivers, copied as inputs rather than importing either valuation implementation.
$outcomes = @(
  [pscustomobject]@{Id='O1';Name='Frontier compounding';Probability=Dec '.30';Return=Dec '.20';Consumption=Dec '96000';Subscription=Dec '24000';Freeze=5;
    CG=DecArray '0,.55,.40,.30,.23,.18,.14,.10,.08,.06';SG=DecArray '0,.50,.42,.35,.28,.22,.17,.13,.09,.06';Margin=DecArray '.05,.15,.25,.35,.40,.39,.38,.37,.36,.35';
    DandA=DecArray '.03,.04,.05,.06,.07,.075,.08,.08,.08,.08';Capex=DecArray '.12,.15,.16,.16,.14,.12,.10,.09,.08,.08';Other=DecArray '.12,.12,.10,.09,.08,.07,.06,.055,.05,.05';Nwc=DecArray '-.05,-.05,-.05,-.05,-.05,-.05,-.05,-.05,-.05,-.05';Days=Dec '45';Prep=Dec '.02'},
  [pscustomobject]@{Id='O2';Name='Enterprise control';Probability=Dec '.25';Return=Dec '.15';Consumption=Dec '70000';Subscription=Dec '35000';Freeze=5;
    CG=DecArray '0,.35,.25,.20,.16,.13,.10,.08,.06,.055';SG=DecArray '0,.45,.35,.28,.22,.18,.14,.11,.08,.055';Margin=DecArray '.02,.10,.20,.30,.35,.34,.33,.32,.31,.30';
    DandA=DecArray '.03,.04,.05,.06,.065,.07,.07,.07,.07,.07';Capex=DecArray '.10,.13,.14,.13,.11,.10,.09,.08,.07,.07';Other=DecArray '.10,.10,.09,.08,.07,.06,.05,.045,.04,.04';Nwc=DecArray '-.04,-.04,-.04,-.04,-.04,-.04,-.04,-.04,-.04,-.04';Days=Dec '50';Prep=Dec '.02'},
  [pscustomobject]@{Id='O3';Name='Commodity supplier';Probability=Dec '.20';Return=$discountRate;Consumption=Dec '72000';Subscription=Dec '18000';Freeze=5;
    CG=DecArray '0,.25,.20,.16,.13,.10,.08,.07,.06,.05';SG=DecArray '0,.20,.18,.15,.12,.10,.08,.07,.06,.05';Margin=DecArray '-.05,0,.08,.16,.20,.19,.18,.17,.16,.15';
    DandA=DecArray '.03,.04,.05,.06,.065,.065,.06,.06,.06,.06';Capex=DecArray '.08,.10,.11,.11,.09,.08,.07,.065,.06,.06';Other=DecArray '.08,.08,.07,.06,.05,.045,.04,.035,.03,.03';Nwc=DecArray '0,0,0,0,0,0,0,0,0,0';Days=Dec '55';Prep=Dec '.02'},
  [pscustomobject]@{Id='O4';Name='Safety brake';Probability=Dec '.10';Return=$discountRate;Consumption=Dec '52500';Subscription=Dec '22500';Freeze=5;
    CG=DecArray '0,.15,.12,.10,.08,.07,.06,.055,.05,.045';SG=DecArray '0,.18,.14,.11,.09,.08,.07,.06,.05,.045';Margin=DecArray '-.15,-.08,0,.10,.15,.14,.13,.12,.11,.10';
    DandA=DecArray '.03,.04,.05,.06,.07,.07,.07,.07,.07,.07';Capex=DecArray '.10,.13,.14,.13,.11,.09,.08,.075,.07,.07';Other=DecArray '.12,.12,.10,.08,.07,.06,.05,.045,.04,.04';Nwc=DecArray '.02,.02,.02,.02,.02,.02,.02,.02,.02,.02';Days=Dec '60';Prep=Dec '.02'},
  [pscustomobject]@{Id='O5';Name='Capacity retrenchment';Probability=Dec '.10';Return=$discountRate;Consumption=Dec '48000';Subscription=Dec '12000';Freeze=6;
    CG=DecArray '0,-.05,0,.05,.07,.07,.06,.05,.045,.04';SG=DecArray '0,0,.03,.05,.06,.06,.05,.045,.04,.04';Margin=DecArray '-.40,-.30,-.20,-.10,0,.08,.07,.06,.055,.05';
    DandA=DecArray '.04,.06,.08,.10,.10,.09,.08,.07,.06,.06';Capex=DecArray '.15,.20,.22,.20,.15,.10,.08,.07,.06,.06';Other=DecArray '.20,.20,.18,.15,.12,.08,.06,.05,.04,.04';Nwc=DecArray '.03,.03,.03,.03,.03,.03,.03,.03,.03,.03';Days=Dec '65';Prep=Dec '.02'}
)

function Revalue($outcome,[decimal]$shares,[decimal]$cash,[decimal]$equity,[bool]$correctTax,[decimal]$rate,[bool]$borrow,[bool]$freezeRatios) {
  [decimal]$localDebtShare = $openingDebt / ($openingDebt + $equity)
  [decimal]$consumption = $outcome.Consumption
  [decimal]$subscription = $outcome.Subscription
  [decimal]$debt = $openingDebt
  [decimal]$operatingEquity = $openingOperatingEquity
  [decimal]$ppe = $openingPpe
  [decimal]$otherAssets = $openingOtherAssets
  [decimal]$priorWorkingCapital = $openingWorkingCapital
  [decimal]$nol = $openingNol
  [decimal]$credits = $openingCredits
  [decimal]$discountAccumulator = 1
  [decimal]$explicitPv = 0
  $rows = @()

  for ($period=1; $period -le 10; $period++) {
    [int]$i = $period - 1
    if ($period -gt 1) {
      $consumption *= 1 + $outcome.CG[$i]
      $subscription *= 1 + $outcome.SG[$i]
    }
    [decimal]$revenue = $consumption + $subscription
    [int]$ratioIndex = $i
    if ($freezeRatios -and $period -gt $outcome.Freeze) { $ratioIndex = $outcome.Freeze - 1 }
    [decimal]$ebit = $revenue * $outcome.Margin[$ratioIndex]
    [decimal]$interest = $debt * $debtRate
    [decimal]$pretax = $ebit - $interest
    [decimal]$tax = 0
    if ($pretax -lt 0) {
      if ($correctTax) { $nol += -$pretax }
    } elseif ($pretax -gt 0) {
      [decimal]$nolLimit = if ($correctTax) { $pretax * (Dec '.80') } else { $pretax }
      [decimal]$nolUsed = Minimum $nol $nolLimit
      $nol -= $nolUsed
      [decimal]$grossTax = ($pretax - $nolUsed) * $taxRate
      [decimal]$creditUsed = Minimum $credits $grossTax
      $credits -= $creditUsed
      $tax = $grossTax - $creditUsed
    }
    [decimal]$netIncome = $pretax - $tax
    [decimal]$da = $revenue * $outcome.DandA[$ratioIndex]
    [decimal]$capex = $revenue * $outcome.Capex[$ratioIndex]
    [decimal]$other = $revenue * $outcome.Other[$i]
    [decimal]$cashRequired = Maximum $minimumCash ($revenue * (Dec '.03'))
    [decimal]$ar = $revenue * $outcome.Days / (Dec '365')
    [decimal]$prepaids = $revenue * $outcome.Prep
    [decimal]$noncashWorkingCapital = $revenue * $outcome.Nwc[$ratioIndex]
    [decimal]$currentLiabilities = $ar + $prepaids - $noncashWorkingCapital
    [decimal]$workingCapital = $cashRequired + $noncashWorkingCapital
    [decimal]$workingCapitalInvestment = $workingCapital - $priorWorkingCapital
    [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $other
    [decimal]$netBorrowing = if ($borrow) { $localDebtShare * $netInvestment } else { 0 }
    [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $other + $netBorrowing

    $ppe += $capex - $da
    $otherAssets += $other
    $debt += $netBorrowing
    $operatingEquity += $netIncome - $ownerCashFlow
    $priorWorkingCapital = $workingCapital
    [decimal]$balanceCheck = ($cashRequired + $ar + $prepaids + $ppe + $otherAssets) - ($currentLiabilities + $debt + $operatingEquity)
    if ((Absolute $balanceCheck) -gt (Dec '.000001')) { throw "$($outcome.Id) period $period did not balance." }

    $discountAccumulator *= 1 + $rate
    [decimal]$presentValue = $ownerCashFlow / $discountAccumulator
    $explicitPv += $presentValue
    $rows += [pscustomobject]@{Period=$period;Revenue=$revenue;Ebit=$ebit;NetIncome=$netIncome;OwnerCashFlow=$ownerCashFlow;Debt=$debt;Nol=$nol;Balance=$balanceCheck}
  }

  $last = $rows[-1]
  [int]$terminalMarginIndex = if ($freezeRatios) { $outcome.Freeze - 1 } else { 9 }
  [decimal]$period11Revenue = $last.Revenue * (1 + $terminalGrowth)
  [decimal]$period11Ebit = $period11Revenue * $outcome.Margin[$terminalMarginIndex]
  [decimal]$period11Nopat = $period11Ebit * (1 - $taxRate)
  [decimal]$returnOnNewCapital = if ($outcome.Id -in @('O3','O4','O5')) { $rate } else { $outcome.Return }
  [decimal]$period11Investment = ($terminalGrowth / $returnOnNewCapital) * $period11Nopat
  [decimal]$period11NetIncome = ($period11Ebit - ($last.Debt * $debtRate)) * (1 - $taxRate)
  [decimal]$terminalDebtShare = if ($borrow) { $localDebtShare } else { 0 }
  [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11Investment + ($terminalDebtShare * $period11Investment)
  [decimal]$terminalValue = $period11OwnerCashFlow / ($rate - $terminalGrowth)
  [decimal]$terminalPv = $terminalValue / $discountAccumulator
  [decimal]$unflooredEquity = $explicitPv + $terminalPv + ($cash - $minimumCash)
  [decimal]$equityValue = Maximum 0 $unflooredEquity
  [pscustomobject]@{Id=$outcome.Id;Name=$outcome.Name;Probability=$outcome.Probability;Rows=$rows;ExplicitPv=$explicitPv;Period11Nopat=$period11Nopat;Period11Investment=$period11Investment;Period11OwnerCashFlow=$period11OwnerCashFlow;TerminalValue=$terminalValue;TerminalPv=$terminalPv;PerShare=$equityValue/$shares}
}

$cases = [ordered]@{
  Original = [pscustomobject]@{Shares=Dec '17616.773420';Cash=Dec '232351';Equity=Dec '128887';CorrectTax=$false}
  R1 = [pscustomobject]@{Shares=Dec '17763.773420';Cash=$correctedCash;Equity=$correctedEquity;CorrectTax=$false}
  R2 = [pscustomobject]@{Shares=$correctedShares;Cash=$correctedCash;Equity=$correctedEquity;CorrectTax=$false}
  R3 = [pscustomobject]@{Shares=$correctedShares;Cash=$correctedCash;Equity=$correctedEquity;CorrectTax=$true}
}

$caseValues = [ordered]@{}
$caseWeighted = [ordered]@{}
foreach ($caseName in $cases.Keys) {
  $case = $cases[$caseName]
  $values = @()
  [decimal]$weighted = 0
  foreach ($outcome in $outcomes) {
    $value = Revalue $outcome $case.Shares $case.Cash $case.Equity $case.CorrectTax $discountRate $true $false
    $values += $value
    $weighted += $outcome.Probability * $value.PerShare
  }
  # O6 is unchanged at zero recovery and contributes zero.
  $caseValues[$caseName] = $values
  $caseWeighted[$caseName] = $weighted
}

# Recheck O6's corrected recovery even though its floored table value remained zero.
[decimal]$o6NoncashRecovery = (Dec '22449') * (Dec '.25')
[decimal]$o6Liabilities = Dec '125913'
[decimal]$o6CommitmentClaim = ((Dec '900893') - (Dec '186200')) * (Dec '.25')
[decimal]$o6RestructuringCost = ($correctedCash + $o6NoncashRecovery) * (Dec '.05')
[decimal]$o6UnflooredEquity = $correctedCash + $o6NoncashRecovery - $o6Liabilities - $o6CommitmentClaim - $o6RestructuringCost
[decimal]$o6UnflooredPerShare = $o6UnflooredEquity / $correctedShares
[decimal]$o6PerShare = (Maximum 0 $o6UnflooredEquity) / $correctedShares
if ($o6PerShare -ne 0 -or (Absolute ($o6UnflooredEquity - (Dec '-66930.2125'))) -gt (Dec '.0000001')) { throw 'O6 recovery mismatch.' }

$expected = [ordered]@{O1=Dec '97.58281406';O2=Dec '52.29664349';O3=Dec '19.51767361';O4=Dec '11.49494488';O5=Dec '5.73304838'}
foreach ($value in $caseValues.R3) {
  if ((Absolute ($value.PerShare - $expected[$value.Id])) -gt (Dec '.00000001')) { throw "$($value.Id) value mismatch: $($value.PerShare)" }
}
if ((Absolute ($caseWeighted.R3 - (Dec '47.975339139460614810914268258'))) -gt (Dec '.000000000001')) { throw 'Exact weighted value mismatch.' }

[decimal]$r1Effect = $caseWeighted.R1 - $caseWeighted.Original
[decimal]$r2Effect = $caseWeighted.R2 - $caseWeighted.R1
[decimal]$r3Effect = $caseWeighted.R3 - $caseWeighted.R2
if ((Absolute ($r1Effect - (Dec '.232299526817552123257292717'))) -gt (Dec '.00000001')) { throw 'R1 effect mismatch.' }
if ((Absolute ($r2Effect - (Dec '-1.573573984288065678301283368'))) -gt (Dec '.00000001')) { throw 'R2 effect mismatch.' }
if ((Absolute ($r3Effect - (Dec '.031097393973980524788125138'))) -gt (Dec '.00000001')) { throw 'R3 effect mismatch.' }

# Final-table and JSON validation at the precision that will be printed.
$finalRows = @(
  [pscustomobject][ordered]@{name='Frontier compounding';probability=Dec '.30';fair_value=Dec '97.58'},
  [pscustomobject][ordered]@{name='Enterprise control';probability=Dec '.25';fair_value=Dec '52.30'},
  [pscustomobject][ordered]@{name='Commodity supplier';probability=Dec '.20';fair_value=Dec '19.52'},
  [pscustomobject][ordered]@{name='Safety brake';probability=Dec '.10';fair_value=Dec '11.49'},
  [pscustomobject][ordered]@{name='Capacity retrenchment';probability=Dec '.10';fair_value=Dec '5.73'},
  [pscustomobject][ordered]@{name='Insolvent restructuring';probability=Dec '.05';fair_value=Dec '0.00'}
)
[decimal]$probabilitySum = 0
[decimal]$printedWeighted = 0
foreach ($row in $finalRows) {
  $probabilitySum += $row.probability
  $printedWeighted += $row.probability * $row.fair_value
  if ((($row.probability * 20) % 1) -ne 0) { throw "Probability is not in a 0.05 step: $($row.name)" }
  if ($row.PSObject.Properties.Name.Count -ne 3 -or @($row.PSObject.Properties.Name | Where-Object {$_ -notin @('name','probability','fair_value')}).Count -ne 0) { throw 'Final row schema mismatch.' }
}
if ((Absolute ($probabilitySum - 1)) -gt (Dec '.000000001')) { throw 'Probability sum failed.' }
[decimal]$printedWeightedRounded = [decimal]::Round($printedWeighted,2,[MidpointRounding]::AwayFromZero)
if ($printedWeightedRounded -ne (Dec '47.98')) { throw "Printed weighted value failed: $printedWeightedRounded" }
$json = $finalRows | ConvertTo-Json -Compress
$parsed = $json | ConvertFrom-Json
if (@($parsed).Count -ne 6) { throw 'JSON row count failed.' }
for ($i=0;$i -lt 6;$i++) {
  if ($parsed[$i].name -ne $finalRows[$i].name -or (Dec "$($parsed[$i].probability)") -ne $finalRows[$i].probability -or (Dec "$($parsed[$i].fair_value)") -ne $finalRows[$i].fair_value) { throw "JSON mismatch at row $i" }
}

Write-Output ('CHECK|100/(1.10*1.10)|{0:N8}' -f $knownResult)
Write-Output ('BASELINE|Revenue={0}|OperatingIncome={1}|NetIncome={2}|D&A={3}|Capex={4}|WCI={5}|SBC={6}|CFO={7}' -f $baseline.Revenue,$baseline.OperatingIncome,$baseline.NetIncome,$baseline.DandA,$baseline.Capex,$baselineWci,$baseline.SBC,$baseline.CFO)
Write-Output ('CORRECTED_INPUTS|Shares={0}|Cash={1}|Equity={2}|Excess={3}|L={4}' -f $correctedShares,$correctedCash,$correctedEquity,$excessAssets,$debtShare)
foreach ($value in $caseValues.R3) { Write-Output ('RECOMPUTE|{0}|ExplicitPV={1:N3}|P11NOPAT={2:N3}|P11Investment={3:N3}|P11OCF={4:N3}|TV={5:N3}|PVTV={6:N3}|PerShare={7:N8}' -f $value.Id,$value.ExplicitPv,$value.Period11Nopat,$value.Period11Investment,$value.Period11OwnerCashFlow,$value.TerminalValue,$value.TerminalPv,$value.PerShare) }
Write-Output ('RECOMPUTE|O6|UnflooredEquity={0:N4}|UnflooredPerShare={1:N8}|FlooredPerShare={2:N8}' -f $o6UnflooredEquity,$o6UnflooredPerShare,$o6PerShare)
Write-Output ('EFFECT|R1|{0:N8}' -f $r1Effect)
Write-Output ('EFFECT|R2|{0:N8}' -f $r2Effect)
Write-Output ('EFFECT|R3|{0:N8}' -f $r3Effect)
Write-Output ('TABLE_CHECK|ProbabilitySum={0}|PrintedWeightedRaw={1}|PrintedWeightedRounded={2}' -f $probabilitySum,$printedWeighted,$printedWeightedRounded)
Write-Output ('JSON_CHECK|Rows={0}|Parses=True|Matches=True' -f @($parsed).Count)
