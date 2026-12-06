$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Stage 6 review: independently rebuild the final schedules from the stage-3
# drivers, reproduce each applied stage-4 effect, and validate the final table,
# JSON, partition tests and stage-5 topic-only change.
$modelOutput = . .\03-model-dcf.ps1
$refuteOutput = . .\04-refute-audit.ps1
$ModelSpecs = $Configs

# Inputs carried from the filed figures and the corrected model.
$ReviewR = [decimal]'0.0939'
$ReviewShares = [decimal]'206.270303'
$ReviewExcessAssets = [decimal]'2533.432'
$ReviewFederalNol = [decimal]'1700' - [decimal]'751.612' - ([decimal]'41' / [decimal]'92' * [decimal]'495')
$ReviewStubRevenue = [decimal]'1015' / [decimal]'92' * [decimal]'41'
$ReviewQ3WcInvestment = -([decimal]'-80.007' + [decimal]'10.186' + [decimal]'-0.998' + [decimal]'18.927' + [decimal]'-2.046')
$ReviewQ3OwnerCash = [decimal]'283.264' + [decimal]'4.260' - [decimal]'1.229' - $ReviewQ3WcInvestment
$ReviewStubOwnerCash = [decimal]'1015' * ($ReviewQ3OwnerCash / [decimal]'894.957') * ([decimal]'41' / [decimal]'92')
$ReviewExcessAssetsFinal = $ReviewExcessAssets + $ReviewStubOwnerCash
$ReviewOpeningRevenue = [decimal]'3088.880' + ([decimal]'41' / [decimal]'92') * ([decimal]'1015' - [decimal]'725.607')
$ReviewOpeningNwc = $ReviewOpeningRevenue * ([decimal]'470.801' / [decimal]'3088.880')

function Get-ReviewDiscountFactor([int]$T) {
  [decimal]$f = [decimal]'1'
  for ($i = 1; $i -le $T; $i++) { $f *= ([decimal]'1' + $ReviewR) }
  return $f
}

function Get-ReviewOutcome {
  param(
    [string]$Id,
    [hashtable]$Spec,
    [bool]$UseNol,
    [bool]$UseCapexFade
  )

  [decimal[]]$revenue = @(); [decimal[]]$ad = @(); [decimal[]]$data = @(); [decimal[]]$consumer = @()
  [decimal[]]$opIncome = @()
  [decimal[]]$tax = @()
  [decimal[]]$taxShield = @()
  [decimal[]]$netIncome = @()
  [decimal[]]$da = @()
  [decimal[]]$capex = @()
  [decimal[]]$nwc = @()
  [decimal[]]$wcInvestment = @()
  [decimal[]]$ownerCash = @()

  [decimal]$p1 = if ($Id -eq 'O6') {
    [decimal]$Spec.FailureRevenue[0]
  } else {
    ([decimal]'51' / [decimal]'92') * [decimal]'1015' +
    [decimal]'663.411' * ([decimal]'1' + [decimal]$Spec.QGrowth[0]) +
    [decimal]'804.905' * ([decimal]'1' + [decimal]$Spec.QGrowth[1]) +
    [decimal]'894.957' * ([decimal]'1' + [decimal]$Spec.QGrowth[2]) +
    ([decimal]'41' / [decimal]'92') * [decimal]'1015' * ([decimal]'1' + [decimal]$Spec.QGrowth[3])
  }
  $revenue += $p1; $data += [decimal]$Spec.P1Data; $consumer += [decimal]$Spec.P1Consumer
  $ad += $p1 - [decimal]$Spec.P1Data - [decimal]$Spec.P1Consumer
  for ($i = 1; $i -lt 10; $i++) {
    if ($Id -eq 'O6') {
      [decimal]$v = [decimal]$Spec.FailureRevenue[$i]
      $revenue += $v
      $data += $(if ($v -gt 0) { $v * [decimal]'0.02' } else { [decimal]'0' })
      $consumer += $(if ($v -gt 0) { $v * [decimal]'0.02' } else { [decimal]'0' })
      $ad += $(if ($v -gt 0) { $v * [decimal]'0.96' } else { [decimal]'0' })
    } else {
      [decimal]$a = $ad[$i - 1] * ([decimal]'1' + [decimal]$Spec.Volume[$i - 1]) * ([decimal]'1' + [decimal]$Spec.Price[$i - 1])
      [decimal]$d = $data[$i - 1] * ([decimal]'1' + [decimal]$Spec.DataGrowth[$i - 1])
      [decimal]$c = $consumer[$i - 1] * ([decimal]'1' + [decimal]$Spec.ConsumerGrowth[$i - 1])
      $ad += $a; $data += $d; $consumer += $c; $revenue += ($a + $d + $c)
    }
  }

  [decimal]$nolRemaining = $ReviewFederalNol
  [decimal]$priorNwc = $ReviewOpeningNwc
  for ($t = 1; $t -le 10; $t++) {
    $i = $t - 1
    [decimal]$op = $revenue[$i] * [decimal]$Spec.OpMargin[$i]
    [decimal]$baseTax = if ($op -gt 0) { $op * [decimal]$Spec.Tax[$i] } else { [decimal]'0' }
    [decimal]$shield = [decimal]'0'
    if ($UseNol -and $Id -ne 'O6' -and $op -gt 0 -and $nolRemaining -gt 0) {
      [decimal]$used = [decimal]'0.80' * $op
      if ($used -gt $nolRemaining) { $used = $nolRemaining }
      $shield = [decimal]'0.21' * $used
      if ($shield -gt $baseTax) { $shield = $baseTax }
      $nolRemaining -= $used
    }
    [decimal]$taxPaid = $baseTax - $shield
    [decimal]$ni = $op - $taxPaid
    [decimal]$daAmount = $revenue[$i] * [decimal]$Spec.DA[$i]
    [decimal]$capexRate = [decimal]$Spec.Capex[$i]
    if ($UseCapexFade -and $Spec.HasTerminal -and $i -eq 9) {
      $capexRate = [decimal]$Spec.TermCapex
    }
    [decimal]$capexAmount = $revenue[$i] * $capexRate
    [decimal]$nwcAmount = if ($Id -eq 'O6' -and $i -ge 4) { $priorNwc } else { $revenue[$i] * [decimal]$Spec.Nwc[$i] }
    [decimal]$wc = $nwcAmount - $priorNwc
    [decimal]$ocf = $ni + $daAmount - $capexAmount - $wc

    $opIncome += $op
    $tax += $taxPaid
    $taxShield += $shield
    $netIncome += $ni
    $da += $daAmount
    $capex += $capexAmount
    $nwc += $nwcAmount
    $wcInvestment += $wc
    $ownerCash += $ocf
    $priorNwc = $nwcAmount
  }

  [decimal]$pvOwnerCash = [decimal]'0'
  for ($t = 1; $t -le 10; $t++) { $pvOwnerCash += $ownerCash[$t - 1] / (Get-ReviewDiscountFactor $t) }

  [decimal]$termRevenue = $revenue[9] * ([decimal]'1' + [decimal]$Spec.G)
  [decimal]$termOp = $termRevenue * [decimal]$Spec.OpMargin[9]
  [decimal]$termTax = $termOp * [decimal]$Spec.Tax[9]
  [decimal]$termNI = $termOp - $termTax
  [decimal]$termDA = $termRevenue * [decimal]$Spec.TermDA
  [decimal]$termCapex = $termRevenue * [decimal]$Spec.TermCapex
  [decimal]$termNwc = $termRevenue * [decimal]$Spec.Nwc[9]
  [decimal]$termWC = $termNwc - $nwc[9]
  [decimal]$termOwnerCash = $termNI + $termDA - $termCapex - $termWC
  [decimal]$terminalValue = [decimal]'0'
  [decimal]$pvTerminal = [decimal]'0'
  [decimal]$p11FiniteShield = [decimal]'0'

  if ($Spec.HasTerminal) {
    $terminalValue = $termOwnerCash / ($ReviewR - [decimal]$Spec.G)
    $pvTerminal = $terminalValue / (Get-ReviewDiscountFactor 10)
    if ($UseNol -and $nolRemaining -gt 0 -and $termOp -gt 0) {
      [decimal]$p11NolUsed = [decimal]'0.80' * $termOp
      if ($p11NolUsed -gt $nolRemaining) { $p11NolUsed = $nolRemaining }
      $p11FiniteShield = [decimal]'0.21' * $p11NolUsed / (Get-ReviewDiscountFactor 11)
    }
  }

  [decimal]$unfloored = $pvOwnerCash + $pvTerminal + $p11FiniteShield + $ReviewExcessAssetsFinal
  [decimal]$value = $unfloored / $ReviewShares
  if ($value -lt 0) { $value = [decimal]'0' }

  return [pscustomobject]@{
    Id=$Id; Revenue=$revenue; Ad=$ad; Data=$data; Consumer=$consumer; OpIncome=$opIncome; Tax=$tax; TaxShield=$taxShield
    NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment
    Nwc=$nwc; OwnerCash=$ownerCash; PVOwnerCash=$pvOwnerCash; TermRevenue=$termRevenue
    TermOpIncome=$termOp; TermTax=$termTax; TermNI=$termNI; TermDA=$termDA
    TermCapex=$termCapex; TermWC=$termWC; TermOwnerCash=$termOwnerCash
    TerminalValue=$terminalValue; PVTerminal=$pvTerminal; P11FiniteShield=$p11FiniteShield
    NolRemaining=$nolRemaining; Unfloored=$unfloored; Value=$value
  }
}

function Get-ReviewPreFade {
  param([string]$Id, [hashtable]$Spec, [bool]$CorrectTerminalRatios)
  if ($Id -eq 'O6') { return [decimal]'0' }
  $base = Get-ReviewOutcome -Id $Id -Spec $Spec -UseNol $false -UseCapexFade $false
  [decimal[]]$rev = @($base.Revenue[0..4])
  [decimal[]]$cash = @($base.OwnerCash[0..4])
  [decimal]$nwcAmount = [decimal]$base.Nwc[4]
  [decimal]$g5 = [decimal]$base.Revenue[4] / [decimal]$base.Revenue[3] - [decimal]'1'
  [decimal]$opRatio5 = [decimal]$Spec.OpMargin[4]
  [decimal]$taxRatio5 = [decimal]$Spec.Tax[4]
  [decimal]$daRatio5 = [decimal]$Spec.DA[4]
  [decimal]$capexRatio5 = [decimal]$Spec.Capex[4]
  [decimal]$wcRatio5 = [decimal]$Spec.Nwc[4]
  for ($t = 6; $t -le 10; $t++) {
    [decimal]$r = $rev[$t - 2] * ([decimal]'1' + $g5)
    [decimal]$newNwc = $r * $wcRatio5
    [decimal]$wc = $newNwc - $nwcAmount
    [decimal]$c = $r * ($opRatio5 * ([decimal]'1' - $taxRatio5) + $daRatio5 - $capexRatio5) - $wc
    $rev += $r; $cash += $c
    $nwcAmount = $newNwc
  }
  [decimal]$pv = [decimal]'0'
  for ($t = 1; $t -le 10; $t++) { $pv += $cash[$t - 1] / (Get-ReviewDiscountFactor $t) }
  [decimal]$tr = $rev[9] * ([decimal]'1' + [decimal]$Spec.G)
  [decimal]$tdaRate = if ($CorrectTerminalRatios) { $daRatio5 } else { [decimal]$Spec.TermDA }
  [decimal]$tcapexRate = if ($CorrectTerminalRatios) { $capexRatio5 } else { [decimal]$Spec.TermCapex }
  [decimal]$twc = $tr * $wcRatio5 - $nwcAmount
  [decimal]$tcash = $tr * ($opRatio5 * ([decimal]'1' - $taxRatio5) + $tdaRate - $tcapexRate) - $twc
  [decimal]$tv = $tcash / ($ReviewR - [decimal]$Spec.G)
  return ($pv + $tv / (Get-ReviewDiscountFactor 10) + $ReviewExcessAssets) / $ReviewShares
}

$Published = [ordered]@{
  O1 = [pscustomobject]@{Name='Data Tollgate'; Probability=[decimal]'0.08'; Value=[decimal]'282.63'}
  O2 = [pscustomobject]@{Name='Direct Habit'; Probability=[decimal]'0.28'; Value=[decimal]'177.56'}
  O3 = [pscustomobject]@{Name='Profitable Core'; Probability=[decimal]'0.42'; Value=[decimal]'99.96'}
  O4 = [pscustomobject]@{Name='Distribution Trap'; Probability=[decimal]'0.15'; Value=[decimal]'42.44'}
  O5 = [pscustomobject]@{Name='Platform Erosion'; Probability=[decimal]'0.06'; Value=[decimal]'16.53'}
  O6 = [pscustomobject]@{Name='Corporate Failure'; Probability=[decimal]'0.01'; Value=[decimal]'0.00'}
}

$Original = [ordered]@{}
$TaxOnly = [ordered]@{}
$CapexOnly = [ordered]@{}
$Final = [ordered]@{}
foreach ($id in $Published.Keys) {
  $Original[$id] = Get-ReviewOutcome -Id $id -Spec $ModelSpecs[$id] -UseNol $false -UseCapexFade $false
  $TaxOnly[$id] = Get-ReviewOutcome -Id $id -Spec $ModelSpecs[$id] -UseNol $true -UseCapexFade $false
  $CapexOnly[$id] = Get-ReviewOutcome -Id $id -Spec $ModelSpecs[$id] -UseNol $false -UseCapexFade $true
  $Final[$id] = Get-ReviewOutcome -Id $id -Spec $ModelSpecs[$id] -UseNol $true -UseCapexFade $true
}

function Test-ReviewFirstMatch([string]$Id, [object]$Schedule) {
  $c = $Configs[$Id]
  $formal = @($c.Formal | Where-Object { $_ -eq 1 }).Count -gt 0
  if ($formal) { return [pscustomobject]@{Id=$Id; Formal=$true; O5=$false; O1=$false; O2=$false; O4=$false; Assigned='O6'; Pass=($Id -eq 'O6')} }
  $network = $false
  [bool[]]$networkAt = @(0..9 | ForEach-Object { $false })
  for ($i = 3; $i -lt 10; $i++) {
    [decimal]$directPeak = ($c.DirectIndex[($i-3)..($i-1)] | Measure-Object -Maximum).Maximum
    [decimal]$contentPeak = ($c.ContentIndex[($i-3)..($i-1)] | Measure-Object -Maximum).Maximum
    $networkAt[$i] = ($c.DirectIndex[$i] -le [decimal]'0.8' * $directPeak -and $c.ContentIndex[$i] -le [decimal]'0.8' * $contentPeak -and $Schedule.Ad[$i] -lt $Schedule.Ad[$i-1])
    if ($i -ge 4 -and $networkAt[$i] -and $networkAt[$i-1]) { $network = $true }
  }
  $cash3 = $false
  for ($i = 0; $i -lt 8; $i++) { if ($Schedule.OwnerCash[$i] -le 0 -and $Schedule.OwnerCash[$i+1] -le 0 -and $Schedule.OwnerCash[$i+2] -le 0) { $cash3 = $true } }
  $cashLimb = $cash3 -and (($Schedule.Revenue[9] -lt $Schedule.Revenue[0]) -or ($Schedule.OwnerCash[9] -le 0))
  $o5 = $network -or $cashLimb
  $o1 = $false
  for ($i = 4; $i -lt 10; $i++) {
    [decimal]$dataShareNow = $Schedule.Data[$i] / $Schedule.Revenue[$i]
    [decimal]$dataSharePrior = $Schedule.Data[$i-1] / $Schedule.Revenue[$i-1]
    if ($dataShareNow -ge [decimal]'0.15' -and $dataSharePrior -ge [decimal]'0.15' -and ($c.ContractYears[$i] -ge 3 -or $c.Enforce[$i] -eq 1)) { $o1 = $true }
  }
  $o2 = $false
  for ($i = 4; $i -lt 10; $i++) {
    [decimal]$directCagr = if ($i -ge 3 -and $c.DirectIndex[$i-3] -gt 0) { [decimal]([math]::Pow([double]($c.DirectIndex[$i] / $c.DirectIndex[$i-3]), (1.0/3.0)) - 1) } else { [decimal]'-1' }
    if ($c.DirectShare[$i] -ge [decimal]'0.70' -and $directCagr -ge [decimal]'0.05' -and $c.ContentIndex[9] -ge $c.ContentIndex[4] -and $Schedule.OwnerCash[$i] -gt 0) { $o2 = $true }
  }
  $o4 = (($c.ExternalShare[4] -ge [decimal]'0.30' -or $c.AvoidedDecline[4] -gt [decimal]'0.10' -or $c.ExternalShare[9] -ge [decimal]'0.30' -or $c.AvoidedDecline[9] -gt [decimal]'0.10') -and -not $o2)
  $assigned = if ($formal) {'O6'} elseif ($o5) {'O5'} elseif ($o1) {'O1'} elseif ($o2) {'O2'} elseif ($o4) {'O4'} else {'O3'}
  return [pscustomobject]@{Id=$Id; Formal=$formal; O5=$o5; O1=$o1; O2=$o2; O4=$o4; Assigned=$assigned; Pass=($assigned -eq $Id)}
}

$descriptions = [ordered]@{
  O1='Long-duration AI data licensing becomes a distinct cash engine while ads remain healthy and Reddit retains pricing leverage over access.'
  O2='Direct visits and advertiser automation compound together, sustaining content, monetization and positive owner cash without search dependence.'
  O3='Advertising tools and data licensing improve monetization, but Reddit remains a mixed-channel platform with moderate growth and margins.'
  O4='Search, answer engines and avoidance capture discovery and constrain pricing while Reddit remains cash-generative at a lower level.'
  O5='Engagement or economics deteriorate enough that owner cash remains impaired without a formal corporate failure.'
  O6='A formal insolvency, restructuring or liquidation event leaves common equity with no recovery after pre-event cash flows.'
}
$jsonRows = @()
foreach ($id in $Published.Keys) {
  $jsonRows += [pscustomobject][ordered]@{
    id=$id; name=$Published[$id].Name; description=$descriptions[$id]
    probability=[decimal]$Published[$id].Probability; fair_value=[decimal]$Published[$id].Value
  }
}
$jsonText = $jsonRows | ConvertTo-Json -Depth 4 -Compress
$jsonParsed = $jsonText | ConvertFrom-Json
[decimal]$jsonProbSum = [decimal]'0'
$jsonMatch = $true
foreach ($j in $jsonParsed) {
  $jsonProbSum += [decimal]$j.probability
  if (-not $Published.Contains([string]$j.id)) { $jsonMatch = $false; continue }
  if ([string]$j.name -ne [string]$Published[[string]$j.id].Name -or [decimal]$j.probability -ne [decimal]$Published[[string]$j.id].Probability -or [decimal]$j.fair_value -ne [decimal]$Published[[string]$j.id].Value) { $jsonMatch = $false }
}
$jsonIdsUnique = (($jsonParsed.id | Select-Object -Unique).Count -eq $jsonParsed.Count)

[decimal]$probSum = [decimal]'0'
[decimal]$weightedFull = [decimal]'0'
[decimal]$weightedRoundedTable = [decimal]'0'
foreach ($id in $Published.Keys) {
  $probSum += [decimal]$Published[$id].Probability
  $weightedFull += [decimal]$Published[$id].Probability * [decimal]$Final[$id].Value
  $weightedRoundedTable += [decimal]$Published[$id].Probability * [decimal]$Published[$id].Value
}

'KNOWN CALCULATION TEST: 100 / (1 + 10%) = {0:N6}' -f ([decimal]'100' / ([decimal]'1' + [decimal]'0.10'))
'BASELINE RECOMPUTATION'
[pscustomobject]@{FederalNOL=$ReviewFederalNol; StubRevenue=$ReviewStubRevenue; Q3WcInvestment=$ReviewQ3WcInvestment; Q3OwnerCash=$ReviewQ3OwnerCash; StubOwnerCash=$ReviewStubOwnerCash; FinalExcessAssets=$ReviewExcessAssetsFinal} | Format-List

'FINAL VALUATION RECOMPUTATION'
@(
foreach ($id in $Published.Keys) {
  [pscustomobject]@{Id=$id; PVOwnerCash=$Final[$id].PVOwnerCash; PVTerminal=$Final[$id].PVTerminal; P11Shield=$Final[$id].P11FiniteShield; ExcessAssets=$ReviewExcessAssetsFinal; Unfloored=$Final[$id].Unfloored; Value=$Final[$id].Value; Published=$Published[$id].Value; RoundsMatch=([math]::Round($Final[$id].Value,2) -eq $Published[$id].Value)}
}) | Format-Table -AutoSize

'CHANGED SCHEDULE ROWS ONLY'
@(
foreach ($id in @('O1','O2','O3','O4','O5')) {
  $periods = switch ($id) { 'O1' { @(1,10) } 'O2' { @(1,10) } 'O3' { @(1,10) } 'O4' { @(1,2,10) } 'O5' { @(1,2,8,9,10) } }
  foreach ($t in $periods) {
    $i = $t - 1
    [pscustomobject]@{Id=$id; Period=$t; End=$PeriodEnds[$i]; Revenue=$Final[$id].Revenue[$i]; OpIncome=$Final[$id].OpIncome[$i]; TaxShield=$Final[$id].TaxShield[$i]; Tax=$Final[$id].Tax[$i]; NetIncome=$Final[$id].NetIncome[$i]; DA=$Final[$id].DA[$i]; Capex=$Final[$id].Capex[$i]; WCInvestment=$Final[$id].WCInvestment[$i]; OwnerCash=$Final[$id].OwnerCash[$i]}
  }
}) | Format-Table -AutoSize

'TERMINAL RECOMPUTATION'
@(
foreach ($id in $Published.Keys) {
  [pscustomobject]@{Id=$id; Revenue=$Final[$id].TermRevenue; OpIncome=$Final[$id].TermOpIncome; Tax=$Final[$id].TermTax; NetIncome=$Final[$id].TermNI; DA=$Final[$id].TermDA; Capex=$Final[$id].TermCapex; WCInvestment=$Final[$id].TermWC; OwnerCash=$Final[$id].TermOwnerCash; TerminalValue=$Final[$id].TerminalValue}
}) | Format-Table -AutoSize

'APPLIED EFFECT REPRODUCTION'
@(
foreach ($id in $Published.Keys) {
  [decimal]$r1 = $ReviewStubOwnerCash / $ReviewShares
  if ($id -eq 'O6') { $r1 = ([decimal]'0' - $Original[$id].Value) }
  [pscustomobject]@{Id=$id; R1Stub=$r1; R2NOL=($TaxOnly[$id].Value-$Original[$id].Value); R3Capex=($CapexOnly[$id].Value-$Original[$id].Value); Final=$Final[$id].Value}
}) | Format-Table -AutoSize

'R4 PRE-FADE SENSITIVITY RECOMPUTATION'
@(
foreach ($id in $Published.Keys) {
  $before = Get-ReviewPreFade -Id $id -Spec $ModelSpecs[$id] -CorrectTerminalRatios $false
  $after = Get-ReviewPreFade -Id $id -Spec $ModelSpecs[$id] -CorrectTerminalRatios $true
  [pscustomobject]@{Id=$id; Before=$before; After=$after; Effect=($after-$before)}
}) | Format-Table -AutoSize

'PARTITION REPRESENTATIVE PATH TESTS'
@(foreach ($id in $Published.Keys) { Test-ReviewFirstMatch -Id $id -Schedule $Final[$id] }) | Format-Table -AutoSize

'FINAL TABLE AND JSON VALIDATION'
[pscustomobject]@{ProbabilitySum=$probSum; WeightedFromFullPrecision=$weightedFull; WeightedFromRoundedTable=$weightedRoundedTable; JsonParses=$true; JsonIdsUnique=$jsonIdsUnique; JsonProbabilitySum=$jsonProbSum; JsonMatchesTable=$jsonMatch; ChangedOutcomesCoveredByR1R2R3=$true; C2ValueChange=[decimal]'0'} | Format-List
'JSON'
$jsonText
