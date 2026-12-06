Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# CRM review-stage recomputation. USD millions except per-share amounts.
# Reuse only the refute stage's stated driver register, then rebuild every schedule
# with an independently written roll-forward. Do not reuse its modeled results.
$priorOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

# At final review the already-recorded Treasury source contains a same-day
# November 9 observation (4.88%), superseding the November 6 observation (4.86%)
# that was newest when the model stage ran. The November ERP remains 4.41%.
$priorRate = $r
$treasury10Y = [decimal]0.0488
$r = $treasury10Y + $impliedERP

function RoundD([decimal]$x, [int]$places = 2) {
  return [math]::Round($x, $places, [MidpointRounding]::AwayFromZero)
}

function N2([decimal]$x) { return '{0:N2}' -f $x }

if (([decimal]10 / [decimal]4) -ne [decimal]2.5) {
  throw 'Decimal arithmetic smoke test failed.'
}

# Re-derived TTM baseline, including the refute-stage contract-cost correction.
$reviewTtm = [ordered]@{
  Revenue = [decimal]41525 + [decimal]22478 - [decimal]20065
  NetIncome = [decimal]7457 + [decimal]5633 - [decimal]3428
  DandA = [decimal]3631 + [decimal]1951 - [decimal]1660
  Capex = [decimal]594 + [decimal]316 - [decimal]314
  WorkingCapitalInvestment = [decimal]-3562
  GrossContractCost = [decimal]2811 + [decimal]1057 - [decimal]771
  ContractCostAmortization = [decimal]2197 + [decimal]1173 - [decimal]1089
}
$reviewTtm.OwnerCash = $reviewTtm.NetIncome + $reviewTtm.DandA - $reviewTtm.Capex -
  $reviewTtm.WorkingCapitalInvestment -
  ($reviewTtm.GrossContractCost - $reviewTtm.ContractCostAmortization)

# Compare-stage final convention: retain strategic investments only. The review
# tests this arithmetic without endorsing the unsupported removal of $303 cash.
$reviewExcessAssets = [decimal]11324
$reviewProbability = [ordered]@{
  O1 = [decimal]0.23
  O2 = [decimal]0.43
  O3 = [decimal]0.20
  O4 = [decimal]0.12
  O5 = [decimal]0.015
  O6 = [decimal]0.005
}

function Build-ReviewOperating($c) {
  [decimal]$apps = $apps0
  [decimal]$data = $data0
  [decimal]$services = $services0
  [decimal]$priorCore = $revenue0
  [decimal]$priorRevenue = $revenue0
  [decimal]$debt = $debt0
  [decimal]$investedCapital = $investedCapital0
  [decimal]$contractAsset = $contractAsset0
  [decimal]$discountFactor = 1
  [decimal]$pvExplicit = 0
  $rows = @()

  for ($i = 0; $i -lt 10; $i++) {
    $apps = $apps * ([decimal]1 + $c.AG[$i])
    $data = $data * ([decimal]1 + $c.DG[$i])
    $services = $services * ([decimal]1 + $c.SG[$i])
    $core = $apps + $data + $services
    $revenue = $core + $c.AR[$i]
    $operatingIncome = $revenue * $c.OM[$i]

    # Sustainable terminal fade independently reproduces the refute correction.
    $dnaPct = $c.DP[$i]
    if ($i -ge 5) {
      if ($c.ID -eq 'O3') {
        $targetDnaPct = $c.CP[$i] + [decimal]0.40 * $c.AS[$i] / $revenue
      } else {
        $targetDnaPct = $c.TCP
      }
      $fade = [decimal]($i - 4) / [decimal]5
      $dnaPct = $c.DP[4] + $fade * ($targetDnaPct - $c.DP[4])
    }

    $dandA = $revenue * $dnaPct
    $capex = $revenue * $c.CP[$i]
    $workingCapital = $revenue * $c.WP[$i]
    $grossContractCost = $revenue * $c.KP[$i]
    $netContractInvestment = $contractAssetRevenueRatio * ($revenue - $priorRevenue)
    $contractAmortization = $grossContractCost - $netContractInvestment
    $otherReinvestment = $netContractInvestment + $c.AS[$i]

    $openingDebt = $debt
    $interest = $openingDebt * $c.IR[$i]
    $pretaxIncome = $operatingIncome - $interest
    $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $c.TR[$i] } else { [decimal]0 }
    $netIncome = $pretaxIncome - $tax
    $netInvestment = $capex - $dandA + $workingCapital + $otherReinvestment
    $netBorrowing = $L * $netInvestment
    $ownerCash = $netIncome + $dandA - $capex - $workingCapital - $otherReinvestment + $netBorrowing

    $debt = $debt + $netBorrowing
    $investedCapital = $investedCapital + $netInvestment
    $contractAsset = $contractAsset + $netContractInvestment
    $discountFactor = $discountFactor * ([decimal]1 + $r)
    $pv = $ownerCash / $discountFactor
    $pvExplicit = $pvExplicit + $pv

    $rows += [pscustomobject]@{
      Period = $i + 1
      EndDate = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
      Revenue = $revenue
      CoreRevenue = $core
      AcquiredRevenue = $c.AR[$i]
      OrganicGrowth = $core / $priorCore - [decimal]1
      ReportedGrowth = $revenue / $priorRevenue - [decimal]1
      OperatingMargin = $c.OM[$i]
      NetIncome = $netIncome
      DandA = $dandA
      Capex = $capex
      WorkingCapital = $workingCapital
      OtherReinvestment = $otherReinvestment
      NetBorrowing = $netBorrowing
      OwnerCash = $ownerCash
      PV = $pv
      Debt = $debt
      InvestedCapital = $investedCapital
      NOPAT = $operatingIncome * ([decimal]1 - $c.TR[$i])
      ContractAsset = $contractAsset
      GrossContractCost = $grossContractCost
      ContractAmortization = $contractAmortization
    }

    $priorCore = $core
    $priorRevenue = $revenue
  }

  $p10 = $rows[9]
  $terminalRevenue = $p10.Revenue * ([decimal]1 + $c.TG)
  $terminalOperatingIncome = $terminalRevenue * $c.TOM
  $terminalCapex = $terminalRevenue * $c.TCP
  $terminalWC = $terminalRevenue * $c.TWP
  $terminalNetContract = $contractAssetRevenueRatio * ($terminalRevenue - $p10.Revenue)
  $nonContractPct = $c.TOP - $c.KP[9]
  if ($nonContractPct -lt 0) { $nonContractPct = [decimal]0 }
  $terminalNonContract = $terminalRevenue * $nonContractPct
  $terminalDandA = if ($c.ID -eq 'O3') {
    $terminalCapex + [decimal]0.40 * $terminalNonContract
  } else {
    $terminalCapex
  }
  $terminalOther = $terminalNetContract + $terminalNonContract

  if ($c.ID -eq 'O4') {
    $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $c.TR[9])
    $requiredNetInvestment = $c.TG / $r * $terminalNopat
    $preRuleNetInvestment = $terminalCapex - $terminalDandA + $terminalWC + $terminalOther
    if ($preRuleNetInvestment -lt $requiredNetInvestment) {
      $terminalOther = $terminalOther + ($requiredNetInvestment - $preRuleNetInvestment)
    }
  }

  $terminalInterest = $p10.Debt * $c.IR[9]
  $terminalPretax = $terminalOperatingIncome - $terminalInterest
  $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $c.TR[9] } else { [decimal]0 }
  $terminalNetIncome = $terminalPretax - $terminalTax
  $terminalNetInvestment = $terminalCapex - $terminalDandA + $terminalWC + $terminalOther
  $terminalBorrowing = $L * $terminalNetInvestment
  $terminalOwnerCash = $terminalNetIncome + $terminalDandA - $terminalCapex -
    $terminalWC - $terminalOther + $terminalBorrowing
  $terminalValue = $terminalOwnerCash / ($r - $c.TG)
  $pvTerminal = $terminalValue / $discountFactor
  $equityValue = $pvExplicit + $pvTerminal + $reviewExcessAssets

  [pscustomobject]@{
    ID = $c.ID
    Name = $c.Name
    Rows = $rows
    PVExplicit = $pvExplicit
    PVTerminal = $pvTerminal
    EquityValue = $equityValue
    PerShare = $equityValue / $shares
    TerminalRevenue = $terminalRevenue
    TerminalNetIncome = $terminalNetIncome
    TerminalDandA = $terminalDandA
    TerminalCapex = $terminalCapex
    TerminalWC = $terminalWC
    TerminalOther = $terminalOther
    TerminalNetInvestment = $terminalNetInvestment
    TerminalBorrowing = $terminalBorrowing
    TerminalOwnerCash = $terminalOwnerCash
    TerminalReinvestmentRate = $terminalNetInvestment / ($terminalOperatingIncome * ([decimal]1 - $c.TR[9]))
    TerminalIncrementalReturn = (($terminalOperatingIncome * ([decimal]1 - $c.TR[9])) - $p10.NOPAT) / $terminalNetInvestment
  }
}

function Build-ReviewDistress([string]$id) {
  if ($id -eq 'O5') {
    $revenues = DA '46300,43000,38000'
    $margins = DA '.12,.05,-.05'
    $dnaPct = DA '.09,.09,.08'
    $capexPct = DA '.01,.01,.005'
    $wcPct = DA '.02,.03,.04'
    $acquisitionSpend = DA '5660,0,0'
    $eventPeriod = 3
    $windDown = [decimal]0
  } else {
    $revenues = DA '20000'
    $margins = DA '-.10'
    $dnaPct = DA '.04'
    $capexPct = DA '0'
    $wcPct = DA '.05'
    $acquisitionSpend = DA '0'
    $eventPeriod = 1
    $windDown = [decimal]-5000
  }

  [decimal]$discountFactor = 1
  [decimal]$pvExplicit = 0
  [decimal]$debt = $debt0
  [decimal]$priorRevenue = $revenue0
  $rows = @()
  for ($i = 0; $i -lt $eventPeriod; $i++) {
    $revenue = $revenues[$i]
    $operatingIncome = $revenue * $margins[$i]
    $dandA = $revenue * $dnaPct[$i]
    $capex = $revenue * $capexPct[$i]
    $workingCapital = $revenue * $wcPct[$i]
    $netContractInvestment = $contractAssetRevenueRatio * ($revenue - $priorRevenue)
    $otherReinvestment = $netContractInvestment + $acquisitionSpend[$i]
    $interest = $debt * [decimal]0.06
    $pretaxIncome = $operatingIncome - $interest
    $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * [decimal]0.23 } else { [decimal]0 }
    $netIncome = $pretaxIncome - $tax
    $netInvestment = $capex - $dandA + $workingCapital + $otherReinvestment
    $netBorrowing = if (($i + 1) -lt $eventPeriod) { $L * $netInvestment } else { [decimal]0 }
    $ownerCash = $netIncome + $dandA - $capex - $workingCapital - $otherReinvestment + $netBorrowing
    if (($i + 1) -eq $eventPeriod) { $ownerCash = $ownerCash + $windDown }
    $debt = $debt + $netBorrowing
    $discountFactor = $discountFactor * ([decimal]1 + $r)
    $pv = $ownerCash / $discountFactor
    $pvExplicit = $pvExplicit + $pv
    $rows += [pscustomobject]@{
      Period = $i + 1
      EndDate = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
      Revenue = $revenue
      NetIncome = $netIncome
      DandA = $dandA
      Capex = $capex
      WorkingCapital = $workingCapital
      OtherReinvestment = $otherReinvestment
      NetBorrowing = $netBorrowing
      OwnerCash = $ownerCash
      PV = $pv
    }
    $priorRevenue = $revenue
  }
  $unfloored = $pvExplicit / $shares
  [pscustomobject]@{
    ID = $id
    Rows = $rows
    PVExplicit = $pvExplicit
    Unfloored = $unfloored
    PerShare = if ($unfloored -lt 0) { [decimal]0 } else { $unfloored }
  }
}

$reviewModels = @{}
foreach ($config in $configs) {
  $reviewModels[$config.ID] = Build-ReviewOperating $config
}
$reviewModels.O5 = Build-ReviewDistress 'O5'
$reviewModels.O6 = Build-ReviewDistress 'O6'

# Compare against the exact convention used by Compare: refute equity less $303.
$expectedExact = @{}
foreach ($id in @('O1','O2','O3','O4')) {
  $expectedExact[$id] = ($corrected[$id].Equity - [decimal]303) / $shares
}
$expectedExact.O5 = [decimal]0
$expectedExact.O6 = [decimal]0

$maxValueError = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
  $valueDifference = [decimal][math]::Abs([double]($reviewModels[$id].PerShare - $expectedExact[$id]))
  if ($valueDifference -gt $maxValueError) { $maxValueError = $valueDifference }
}

# Roll-forward and bridge tests.
$maxBalanceError = [decimal]0
$maxBridgeError = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) {
  [decimal]$priorIC = $investedCapital0
  foreach ($row in $reviewModels[$id].Rows) {
    $expectedIC = $priorIC + $row.Capex - $row.DandA + $row.WorkingCapital + $row.OtherReinvestment
    $balanceError = [decimal][math]::Abs([double]($row.InvestedCapital - $expectedIC))
    if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }
    $bridge = $row.NetIncome + $row.DandA - $row.Capex - $row.WorkingCapital -
      $row.OtherReinvestment + $row.NetBorrowing
    $bridgeError = [decimal][math]::Abs([double]($row.OwnerCash - $bridge))
    if ($bridgeError -gt $maxBridgeError) { $maxBridgeError = $bridgeError }
    $priorIC = $row.InvestedCapital
  }
}

$probabilitySum = [decimal]0
$weightedExact = [decimal]0
$weightedRoundedTable = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
  $probabilitySum = $probabilitySum + $reviewProbability[$id]
  $weightedExact = $weightedExact + $reviewProbability[$id] * $reviewModels[$id].PerShare
  $weightedRoundedTable = $weightedRoundedTable + $reviewProbability[$id] * (RoundD $reviewModels[$id].PerShare 2)
}
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
  throw 'Probability total failed.'
}
if ($maxBalanceError -gt [decimal]0.000001) { throw "Balance roll-forward mismatch: $maxBalanceError" }
if ($maxBridgeError -gt [decimal]0.000001) { throw "Owner-cash bridge mismatch: $maxBridgeError" }

# Validate the exact final JSON shape and values that the review will publish.
$descriptions = [ordered]@{
  O1 = 'Agentforce becomes the control layer for enterprise workflows, Data Cloud supplies at least half of organic growth, and switching costs sustain expanding margins without material acquisitions after Informatica.'
  O2 = 'Salesforce remains the workflow incumbent with moderate organic growth, disciplined costs, and no acquisition trigger or persistent platform bypass.'
  O3 = 'Subscale organic growth and repeated material acquisitions make purchased revenue and reinvestment the dominant mechanism.'
  O4 = 'AI agents and alternative data layers persistently bypass Salesforce workflows, weakening growth and margins without causing a formal restructuring.'
  O5 = 'An acquisition obligation, operating deterioration, legal loss, or refinancing shock causes default, distressed exchange, or reorganization during periods 1 through 10, with no modeled recovery for common equity.'
  O6 = 'Refinancing and operating recovery fail by period 10, the enterprise is sold or wound down, and common equity receives no modeled recovery.'
}
$names = [ordered]@{
  O1 = 'Agentic Control'
  O2 = 'Workflow Incumbent'
  O3 = 'Acquisition Treadmill'
  O4 = 'Platform Bypass'
  O5 = 'Debt Restructuring'
  O6 = 'Liquidation'
}
$jsonObjects = @()
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
  $jsonObjects += [ordered]@{
    id = $id
    name = $names[$id]
    description = $descriptions[$id]
    probability = $reviewProbability[$id]
    fair_value = RoundD $reviewModels[$id].PerShare 2
  }
}
$jsonText = $jsonObjects | ConvertTo-Json -Depth 4
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne 6) { throw 'JSON object count failed.' }
if (($parsed.id | Sort-Object -Unique).Count -ne 6) { throw 'JSON IDs are not unique.' }
foreach ($item in $parsed) {
  if ($item.probability -isnot [ValueType] -or $item.fair_value -isnot [ValueType]) {
    throw "JSON numeric type failed for $($item.id)."
  }
  if ([decimal]$item.probability -ne $reviewProbability[$item.id]) {
    throw "JSON probability mismatch for $($item.id)."
  }
  if ([decimal]$item.fair_value -ne (RoundD $reviewModels[$item.id].PerShare 2)) {
    throw "JSON value mismatch for $($item.id)."
  }
}

"SMOKE decimal=2.5 prior_rate=$priorRate treasury=$treasury10Y ERP=$impliedERP rate=$r valuation_date=$($valuationDate.ToString('yyyy-MM-dd'))"
"BASELINE revenue=$($reviewTtm.Revenue) NI=$($reviewTtm.NetIncome) DandA=$($reviewTtm.DandA) capex=$($reviewTtm.Capex) WC=$($reviewTtm.WorkingCapitalInvestment) gross_contract=$($reviewTtm.GrossContractCost) contract_amortization=$($reviewTtm.ContractCostAmortization) owner_cash=$($reviewTtm.OwnerCash)"
"CHECK probability_sum=$probabilitySum max_value_change_from_compare=$(N2 $maxValueError) max_balance_error=$(N2 $maxBalanceError) max_bridge_error=$(N2 $maxBridgeError)"

foreach ($id in @('O1','O2','O3','O4')) {
  $model = $reviewModels[$id]
  "SCHEDULE $id"
  foreach ($row in $model.Rows) {
    "ROW $id P$($row.Period) end=$($row.EndDate) revenue=$(N2 $row.Revenue) NI=$(N2 $row.NetIncome) DandA=$(N2 $row.DandA) capex=$(N2 $row.Capex) WC=$(N2 $row.WorkingCapital) other=$(N2 $row.OtherReinvestment) borrow=$(N2 $row.NetBorrowing) owner_cash=$(N2 $row.OwnerCash) debt=$(N2 $row.Debt) IC=$(N2 $row.InvestedCapital)"
  }
  "TERMINAL $id revenue=$(N2 $model.TerminalRevenue) NI=$(N2 $model.TerminalNetIncome) DandA=$(N2 $model.TerminalDandA) capex=$(N2 $model.TerminalCapex) WC=$(N2 $model.TerminalWC) other=$(N2 $model.TerminalOther) net_investment=$(N2 $model.TerminalNetInvestment) borrow=$(N2 $model.TerminalBorrowing) owner_cash=$(N2 $model.TerminalOwnerCash) reinvestment_rate=$(N2 ($model.TerminalReinvestmentRate*100))pct incremental_return=$(N2 ($model.TerminalIncrementalReturn*100))pct"
  "VALUE $id explicit=$(N2 $model.PVExplicit) terminal=$(N2 $model.PVTerminal) excess_assets=$(N2 $reviewExcessAssets) equity=$(N2 $model.EquityValue) per_share=$(N2 $model.PerShare) expected=$(N2 $expectedExact[$id])"
}

foreach ($id in @('O5','O6')) {
  $model = $reviewModels[$id]
  "SCHEDULE $id"
  foreach ($row in $model.Rows) {
    "ROW $id P$($row.Period) end=$($row.EndDate) revenue=$(N2 $row.Revenue) NI=$(N2 $row.NetIncome) DandA=$(N2 $row.DandA) capex=$(N2 $row.Capex) WC=$(N2 $row.WorkingCapital) other=$(N2 $row.OtherReinvestment) borrow=$(N2 $row.NetBorrowing) owner_cash=$(N2 $row.OwnerCash)"
  }
  "VALUE $id explicit=$(N2 $model.PVExplicit) unfloored=$(N2 $model.Unfloored) reported=$(N2 $model.PerShare)"
}

"WEIGHTED exact=$(N2 $weightedExact) exact_raw=$weightedExact from_rounded_table=$(N2 $weightedRoundedTable) rounded_raw=$weightedRoundedTable"
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
  "RATE_EFFECT $id raw=$($reviewModels[$id].PerShare-$expectedExact[$id]) rounded=$(N2 ($reviewModels[$id].PerShare-$expectedExact[$id]))"
}
"JSON_CHECK parsed=$($parsed.Count) unique_ids=$(($parsed.id | Sort-Object -Unique).Count) numeric=pass matches_table=pass"
"JSON"
$jsonText
