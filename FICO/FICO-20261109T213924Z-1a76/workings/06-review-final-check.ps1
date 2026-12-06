$ErrorActionPreference = 'Stop'

# Final review-stage independent recomputation. USD millions except per-share data.
# Driver arrays and primary-source constants are loaded from the refute work, but the
# cash-flow, terminal-value, discounting and JSON checks below are independently coded.
$priorOutput = . .\04-refute-recompute.ps1

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic control failed' }

$valuationDate = [datetime]'2026-11-09'
$ids = @('O1','O2','O3','O4','O5')
$names = [ordered]@{
  O1='Direct expansion'; O2='Contracted durability'; O3='Software pivot';
  O4='Core erosion'; O5='Financing distress'
}
$descriptions = [ordered]@{
  O1='FICO 10T and direct or reseller pricing become operational, preserving broad score use while Platform growth adds a second expansion engine.'
  O2='Bespoke contracts and installed workflows preserve majority FICO use while Scores grow modestly and Platform growth offsets legacy runoff.'
  O3='Mortgage score share or price falls materially, but Platform growth and margin scaling make Software the principal profit engine and preserve most owner cash.'
  O4='Score economics erode and Platform profit fails to compensate, resetting revenue and margins while the company remains solvent.'
  O5='Operating impairment or another severe loss prevents ordinary refinancing or covenant cure, so restructuring, rescue financing, default or liquidation determines common recovery.'
}

function Review-OperatingOutcome($c) {
  [decimal]$scores = $scoresBase
  [decimal]$platform = $platformFiled
  [decimal]$legacy = $legacyFiled
  [decimal]$services = $servicesBase
  [decimal]$openingDebt = $debt
  [decimal]$priorNWC = $openingNWC
  [decimal]$priorPPE = $openingPPE
  [decimal]$discountFactor = 1
  [decimal]$pvFlows = 0
  $rows = @()

  for ($i=0; $i -lt 10; $i++) {
    $scores *= (1 + $c.ScoreVol[$i]) * (1 + $c.ScorePrice[$i])
    $platform *= 1 + $c.PlatformGrowth[$i]
    $legacy *= 1 + $c.LegacyGrowth[$i]
    $services *= 1 + $c.ServicesGrowth[$i]
    [decimal]$software = $platform + $legacy + $services
    [decimal]$revenue = $scores + $software
    [decimal]$operatingIncome = $scores*$c.ScoreMargin[$i] + $software*$c.SoftwareMargin[$i] - $revenue*$c.CorpRatio[$i]
    [decimal]$interest = $openingDebt * $c.Interest[$i]
    [decimal]$pretax = $operatingIncome - $interest
    [decimal]$tax = if ($pretax -gt 0) { $pretax*$taxRate } else { 0 }
    [decimal]$netIncome = $pretax - $tax
    [decimal]$da = $revenue*$c.DA[$i]
    [decimal]$capex = $revenue*$c.Capex[$i]
    [decimal]$nwc = $revenue*$c.NWC[$i]
    [decimal]$wcInvestment = $nwc - $priorNWC
    [decimal]$netInvestment = $capex - $da + $wcInvestment
    [decimal]$netBorrowing = $correctedL * $netInvestment
    [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
    [decimal]$endingDebt = $openingDebt + $netBorrowing
    [decimal]$ppe = $priorPPE + $capex - $da
    [decimal]$investedCapital = $minimumCash + $nwc + $ppe + $correctedOtherOperatingAssets
    $discountFactor *= 1 + $r
    [decimal]$pv = $ownerCash / $discountFactor
    $pvFlows += $pv

    if ([math]::Abs([double](($scores+$platform+$legacy+$services)-$revenue)) -gt 0.000001) { throw 'Review revenue check failed' }
    if ([math]::Abs([double](($netIncome+$da-$capex-$wcInvestment+$netBorrowing)-$ownerCash)) -gt 0.000001) { throw 'Review owner-cash check failed' }
    if ([math]::Abs([double](($minimumCash+$nwc+$ppe+$correctedOtherOperatingAssets)-$investedCapital)) -gt 0.000001) { throw 'Review balance-sheet check failed' }

    $rows += [pscustomobject]@{
      P=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd'); Revenue=$revenue;
      NI=$netIncome; DA=$da; Capex=$capex; WC=$wcInvestment; Borrow=$netBorrowing;
      OwnerCash=$ownerCash; Debt=$endingDebt; NWC=$nwc; PPE=$ppe; IC=$investedCapital
    }
    $openingDebt=$endingDebt; $priorNWC=$nwc; $priorPPE=$ppe
  }

  $last = $rows[9]
  [decimal]$g = $c.G
  [decimal]$terminalScores = $scores*(1+$g)
  [decimal]$terminalPlatform = $platform*(1+$g)
  [decimal]$terminalLegacy = $legacy*(1+$g)
  [decimal]$terminalServices = $services*(1+$g)
  [decimal]$terminalSoftware = $terminalPlatform+$terminalLegacy+$terminalServices
  [decimal]$terminalRevenue = $terminalScores+$terminalSoftware
  [decimal]$terminalOI = $terminalScores*$c.ScoreMargin[9] + $terminalSoftware*$c.SoftwareMargin[9] - $terminalRevenue*$c.CorpRatio[9]
  [decimal]$terminalPretax = $terminalOI - $last.Debt*$c.Interest[9]
  [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax*$taxRate } else { 0 }
  [decimal]$terminalNI = $terminalPretax-$terminalTax
  [decimal]$terminalDA = $terminalRevenue*$c.DA[9]
  [decimal]$terminalCapex = $terminalRevenue*$c.Capex[9]
  [decimal]$terminalNWC = $terminalRevenue*$c.NWC[9]
  [decimal]$terminalWC = $terminalNWC-$last.NWC
  [decimal]$terminalNetInvestment = $terminalCapex-$terminalDA+$terminalWC
  [decimal]$terminalBorrowing = $correctedL*$terminalNetInvestment
  [decimal]$terminalOwnerCash = $terminalNI+$terminalDA-$terminalCapex-$terminalWC+$terminalBorrowing
  [decimal]$terminalValue = $terminalOwnerCash/($r-$g)
  [decimal]$pvTerminal = $terminalValue/$discountFactor
  [decimal]$unfloored = $pvFlows+$pvTerminal+$correctedExcess
  [decimal]$equity = if ($unfloored -gt 0) { $unfloored } else { 0 }

  return [pscustomobject]@{
    Rows=$rows; PVFlows=$pvFlows; TerminalRevenue=$terminalRevenue; TerminalOwnerCash=$terminalOwnerCash;
    TerminalValue=$terminalValue; PVTerminal=$pvTerminal; Unfloored=$unfloored; PerShare=$equity/$shares
  }
}

function Review-DistressOutcome {
  $revenues=@([decimal]1832,[decimal]1177)
  $margins=@([decimal]0.15,[decimal]-0.065)
  $rates=@([decimal]0.08,[decimal]0.10)
  $nwcRatios=@([decimal]0.118,[decimal]0.15)
  $capexRatios=@([decimal]0.01,[decimal]0.005)
  $daRatios=@([decimal]0.01,[decimal]0.01)
  $repayments=@([decimal]-337.5,[decimal]-847.5)
  [decimal]$openingDebt=$debt; [decimal]$priorNWC=$openingNWC; [decimal]$discountFactor=1; [decimal]$pvFlows=0
  $rows=@()
  for($i=0;$i-lt2;$i++) {
    [decimal]$revenue=$revenues[$i]
    [decimal]$oi=$revenue*$margins[$i]
    [decimal]$ni=$oi-$openingDebt*$rates[$i]
    [decimal]$da=$revenue*$daRatios[$i]
    [decimal]$capex=$revenue*$capexRatios[$i]
    [decimal]$nwc=$revenue*$nwcRatios[$i]
    [decimal]$wc=$nwc-$priorNWC
    [decimal]$owner=$ni+$da-$capex-$wc+$repayments[$i]
    [decimal]$endingDebt=$openingDebt+$repayments[$i]
    $discountFactor*=1+$r
    [decimal]$pv=$owner/$discountFactor
    $pvFlows+=$pv
    if ([math]::Abs([double](($ni+$da-$capex-$wc+$repayments[$i])-$owner)) -gt 0.000001) { throw 'Review distress bridge failed' }
    $rows += [pscustomobject]@{P=$i+1;EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$revenue;NI=$ni;OwnerCash=$owner;Debt=$endingDebt;PV=$pv}
    $openingDebt=$endingDebt;$priorNWC=$nwc
  }
  [decimal]$unfloored=$pvFlows+$correctedExcess
  return [pscustomobject]@{Rows=$rows;PVFlows=$pvFlows;TerminalRevenue=0;TerminalOwnerCash=0;TerminalValue=0;PVTerminal=0;Unfloored=$unfloored;PerShare=([decimal]0)}
}

$review=[ordered]@{}
foreach($id in 'O1','O2','O3','O4') { $review[$id]=Review-OperatingOutcome $cfg[$id] }
$review.O5=Review-DistressOutcome

# Exact recomputation comparison and outcome-table checks.
[decimal]$probabilitySum=0; [decimal]$weightedExact=0; [decimal]$weightedRounded=0
foreach($id in $ids) {
  $probabilitySum += $prob[$id]
  $weightedExact += $prob[$id]*$review[$id].PerShare
  $weightedRounded += $prob[$id]*[decimal]([math]::Round([double]$review[$id].PerShare,2,[MidpointRounding]::AwayFromZero))
  if ([math]::Abs([double]($review[$id].PerShare-$corrected[$id].PerShare)) -gt 0.000001) { throw "Independent value mismatch for $id" }
}
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001) { throw 'Probability sum failed' }
if ([math]::Round([double]$weightedExact,2,[MidpointRounding]::AwayFromZero) -ne 596.65) { throw 'Weighted value failed' }

# Check the recorded applied refute effects from the staged models.
$effectChecks=[ordered]@{
  R1=(Weighted $split)-(Weighted $original)
  R2=(Weighted $carrying)-(Weighted $split)
  R3=(Weighted $corrected)-(Weighted $carrying)
  R4=[decimal]0
  R5=[decimal]0
  R6=[decimal]0
  C4=[decimal]0
  C5=[decimal]0
}

# Check the financing-path narrative discrepancy against the already-published zero-borrowing sensitivity.
[decimal]$zeroBorrowingWeighted=Weighted $zero
[decimal]$zeroBorrowingEffect=$zeroBorrowingWeighted-$weightedExact

# Check all IDs, names, probabilities and values through an actual JSON round trip.
$jsonObjects=@()
foreach($id in $ids) {
  $jsonObjects += [ordered]@{
    id=$id
    name=$names[$id]
    description=$descriptions[$id]
    probability=[decimal]$prob[$id]
    fair_value=[decimal]([math]::Round([double]$review[$id].PerShare,2,[MidpointRounding]::AwayFromZero))
  }
}
$jsonText=$jsonObjects | ConvertTo-Json -Depth 4 -Compress
$parsed=$jsonText | ConvertFrom-Json
if($parsed.Count-ne5){throw 'JSON object count failed'}
if(($parsed.id | Sort-Object -Unique).Count-ne5){throw 'JSON IDs are not unique'}
foreach($item in $parsed) {
  if($item.id -notin $ids){throw 'Unknown JSON ID'}
  if($item.name -ne $names[$item.id]){throw 'JSON name mismatch'}
  if($item.probability -is [string] -or $item.fair_value -is [string]){throw 'JSON numeric field serialized as string'}
  if([decimal]$item.probability-ne$prob[$item.id]){throw 'JSON probability mismatch'}
  [decimal]$expected=[decimal]([math]::Round([double]$review[$item.id].PerShare,2,[MidpointRounding]::AwayFromZero))
  if([decimal]$item.fair_value-ne$expected){throw 'JSON value mismatch'}
}

Write-Output 'Arithmetic control: 2 + 3 = 5'
Write-Output ('Baseline review: IC {0:N6}; L {1:N12}; excess {2:N6}; r {3:N6}; shares {4:N6}' -f $correctedIC,$correctedL,$correctedExcess,$r,$shares)
Write-Output 'ID | P1 end | PV P1-P10 | terminal owner cash | terminal value | PV terminal | unfloored | review/share | prior/share | difference'
foreach($id in $ids) {
  $x=$review[$id]
  Write-Output ('{0}|{1}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N9}|{8:N9}|{9:N9}' -f $id,$x.Rows[0].EndDate,$x.PVFlows,$x.TerminalOwnerCash,$x.TerminalValue,$x.PVTerminal,$x.Unfloored,$x.PerShare,$corrected[$id].PerShare,($x.PerShare-$corrected[$id].PerShare))
}
Write-Output ('Probability sum {0:N12}; weighted exact {1:N12}; weighted from rounded outcome values {2:N12}; both round to {3:N2}' -f $probabilitySum,$weightedExact,$weightedRounded,$weightedExact)
Write-Output 'Applied finding weighted effects: finding | recomputed'
foreach($key in $effectChecks.Keys){Write-Output ('{0}|{1:N9}' -f $key,$effectChecks[$key])}
Write-Output ('Zero-net-borrowing weighted value {0:N9}; effect versus corrected {1:N9}' -f $zeroBorrowingWeighted,$zeroBorrowingEffect)
Write-Output 'Corrected period-end labels:'
1..10 | ForEach-Object { Write-Output ('P{0}|{1}' -f $_,$valuationDate.AddYears($_).ToString('yyyy-MM-dd')) }
Write-Output ('JSON round-trip passed: {0}' -f $jsonText)

