# KLAR review-stage calculation. USD millions except per-share values.
# Rebuilds every outcome from the model driver arrays after the refute changes.
# All valuation arithmetic is decimal; discount factors use repeated multiplication.

$null = . .\model.ps1 O1

function RDec([string]$x) { [decimal]$x }
function RF2([decimal]$x) { $x.ToString('N2') }
function RF6([decimal]$x) { $x.ToString('N6') }

[decimal]$reviewRate = RDec '0.0918'
[decimal]$reviewShares = RDec '379.360221'
[decimal]$q4Part = (RDec '63') / (RDec '92')
[decimal]$fy27Part = (RDec '302') / (RDec '365')
[decimal]$reviewExcess = (RDec '1583') - (((RDec '0.086') + (RDec '0.050')) * (RDec '10062'))
[decimal]$reviewExcessIncomePV = ($reviewExcess * (RDec '0.0498') * (RDec '0.75')) / $reviewRate

# Recheck the touched TTM baseline directly from filing inputs.
$baseline = @{
  Revenue = (RDec '3509') + (RDec '2054') - (RDec '1524')
  CommonNI = (RDec '-294') + (RDec '-1') - (RDec '-153')
  DA = (RDec '125') + (RDec '44') - (RDec '77')
  Capex = (RDec '30') + (RDec '16') - (RDec '14')
  WC = (RDec '1602') + (RDec '666') - (RDec '-1835')
  Other = RDec '279'
}
$baseline.OwnerCash = $baseline.CommonNI + $baseline.DA - $baseline.Capex - $baseline.WC - $baseline.Other

function Build-Reviewed([string]$id, [bool]$carryCorrectedTiming, [bool]$correctExplicitP10) {
  $o = $outcomes[$id]
  $rows = @()
  [decimal]$carryQ4Part = $q4Part
  if (-not $carryCorrectedTiming) { $carryQ4Part = $q4Fraction }
  [decimal]$gmv = ($q4Gmv * $carryQ4Part * $o.Q4Factor) + ($o.FY27GMV * $fy27Part)
  [decimal]$priorGmv = RDec '150000'
  [decimal]$priorTmd = RDec '1635'
  [decimal]$priorConsumers = RDec '121'
  [decimal]$priorMerchants = RDec '1.30'
  [bool]$priorFinancial = $false
  [bool]$everO5 = $false
  [bool]$everO4 = $false
  [bool]$everO3 = $false
  [bool]$everO1 = $false
  [decimal]$compound = RDec '1'
  [decimal]$pvFlows = RDec '0'

  for ($i=0; $i -lt 10; $i++) {
    if ($i -gt 0) { $gmv = $gmv * ((RDec '1') + $o.Growth[$i]) }
    if ($o.Resolution -and $i -ge 3) { $gmv = RDec '0' }

    [decimal]$revenue = RDec '0'
    [decimal]$tmd = RDec '0'
    [decimal]$aoi = RDec '0'
    [decimal]$da = RDec '0'
    [decimal]$sbc = RDec '0'
    [decimal]$restruct = RDec '0'
    [decimal]$opIncome = RDec '0'
    [decimal]$tax = RDec '0'
    [decimal]$nopat = RDec '0'
    [decimal]$common = RDec '0'
    [decimal]$capex = RDec '0'
    [decimal]$wc = RDec '0'
    [decimal]$other = RDec '0'
    [decimal]$owner = RDec '0'

    if ($i -eq 0) {
      [decimal]$fyRevenue = $o.FY27GMV * ($o.TxTake[0] + $o.InterestTake[0] + $o.GainTake[0])
      [decimal]$fyTmd = $fyRevenue - ($o.FY27GMV * ($o.ProcRate[0] + $o.PclRate[0] + $o.FundRate[0]))
      [decimal]$fyAoi = $fyTmd - ($fyRevenue * $o.AdjOpexPct[0])
      $revenue = ($q4Revenue * $q4Part * $o.Q4Factor) + ($fyRevenue * $fy27Part)
      $tmd = ($q4Tmd * $q4Part * $o.Q4Factor) + ($fyTmd * $fy27Part)
      $aoi = ($q4Aoi * $q4Part * $o.Q4Factor) + ($fyAoi * $fy27Part)
      $da = ((RDec '23') * $q4Part * $o.Q4Factor) + (($fyRevenue * $o.DAPct[0]) * $fy27Part)
      $sbc = ((RDec '37') * $q4Part * $o.Q4Factor) + (($fyRevenue * $o.SbcPct[0]) * $fy27Part)
      $restruct = ((RDec '4') * $q4Part * $o.Q4Factor) + (($fyRevenue * $o.RestructPct[0]) * $fy27Part)
      $capex = ((RDec '8') * $q4Part * $o.Q4Factor) + (($fyRevenue * $o.CapexPct[0]) * $fy27Part)
      $opIncome = $aoi - $da - $sbc - $restruct
      $tax = $revenue * (RDec '0.004')
      if (($opIncome * (RDec '0.25')) -gt $tax) { $tax = $opIncome * (RDec '0.25') }
      $nopat = $opIncome - $tax
      $common = $nopat - (RDec '21')
      $wc = $revenue * $o.WcPct[0]
      $other = $revenue * $o.OtherPct[0]
      $owner = $common + $da - $capex - $wc - $other
    } elseif ($gmv -ne (RDec '0')) {
      [decimal]$tx = $gmv * $o.TxTake[$i]
      [decimal]$interest = $gmv * $o.InterestTake[$i]
      [decimal]$gain = $gmv * $o.GainTake[$i]
      $revenue = $tx + $interest + $gain
      $tmd = $revenue - ($gmv * ($o.ProcRate[$i] + $o.PclRate[$i] + $o.FundRate[$i]))
      $aoi = $tmd - ($revenue * $o.AdjOpexPct[$i])
      $da = $revenue * $o.DAPct[$i]
      $sbc = $revenue * $o.SbcPct[$i]
      $restruct = $revenue * $o.RestructPct[$i]
      $opIncome = $aoi - $da - $sbc - $restruct
      $tax = $revenue * (RDec '0.004')
      if (($opIncome * (RDec '0.25')) -gt $tax) { $tax = $opIncome * (RDec '0.25') }
      $nopat = $opIncome - $tax
      $common = $nopat - (RDec '21')
      $capex = $revenue * $o.CapexPct[$i]
      $wc = $revenue * $o.WcPct[$i]
      $other = $revenue * $o.OtherPct[$i]
      if ($i -eq 9 -and $id -ne 'O4') {
        # Applied refute correction: terminal reinvestment is NOPAT*g/RONIC,
        # with RONIC equal to the hurdle where no structural moat remains.
        [decimal]$targetNetInvestment = $nopat * $o.TerminalG / $reviewRate
        if (-not $correctExplicitP10) {
          # Reproduce the pre-review inconsistency: the corrected formula was
          # used for TV but not the explicit P10 cash flow.
          [decimal]$oldNci = $revenue * (RDec '0.002')
          $targetNetInvestment = ($nopat-$oldNci) * $o.TerminalG / $o.TerminalRonic
        }
        $other = $targetNetInvestment - $capex + $da - $wc
      }
      $owner = $common + $da - $capex - $wc - $other
    }

    [decimal]$gmvGrowth = RDec '-1'
    if ($priorGmv -ne (RDec '0')) { $gmvGrowth = ($gmv / $priorGmv) - (RDec '1') }
    [decimal]$tmdGrowth = RDec '-1'
    if ($priorTmd -ne (RDec '0')) { $tmdGrowth = ($tmd / $priorTmd) - (RDec '1') }
    [decimal]$tmdMargin = RDec '0'; [decimal]$ownerMargin = RDec '0'
    if ($revenue -ne (RDec '0')) { $tmdMargin = $tmd/$revenue; $ownerMargin = $owner/$revenue }
    [bool]$financial = ($tmdGrowth -gt $gmvGrowth -and $tmdMargin -ge (RDec '0.45') -and $ownerMargin -ge (RDec '0.08'))
    [int]$financialTwo = 0; if ($financial -and $priorFinancial) { $financialTwo = 1 }
    [decimal]$consumerGrowth = RDec '-1'; [decimal]$merchantGrowth = RDec '-1'
    if ($priorConsumers -ne (RDec '0')) { $consumerGrowth = ($o.ActiveConsumers[$i]/$priorConsumers)-(RDec '1') }
    if ($priorMerchants -ne (RDec '0')) { $merchantGrowth = ($o.Merchants[$i]/$priorMerchants)-(RDec '1') }

    [bool]$rawO5 = ($o.ResolutionFlag[$i] -eq 1)
    # Refute F7: simultaneous >10% consumer and merchant contraction is valid in P1.
    [bool]$rawO4 = ($o.TrustCause[$i] -eq 1 -and ($o.Restriction[$i] -eq 1 -or $o.PartnerTerms[$i] -ge 2 -or ($consumerGrowth -le (RDec '-0.10') -and $merchantGrowth -le (RDec '-0.10'))))
    [bool]$rawO3 = ($o.Retrench[$i] -eq 1 -and ($o.PclRate[$i] -gt (RDec '0.015') -or $o.FundingFailure[$i] -eq 1))
    [bool]$rawO1 = ($i -ge 4 -and $o.PspCount[$i] -ge 3 -and $o.MaterialContribution[$i] -eq 1 -and $o.EngagementAttribution[$i] -eq 1 -and $financialTwo -eq 1)
    if ($rawO5) { $everO5 = $true }
    if ($rawO4 -and -not $everO5) { $everO4 = $true }
    if ($rawO3 -and -not $everO5 -and -not $everO4) { $everO3 = $true }
    if ($rawO1 -and -not $everO5 -and -not $everO4 -and -not $everO3) { $everO1 = $true }
    [int]$o5Pass=0; if ($everO5) {$o5Pass=1}
    [int]$o4Pass=0; if ($everO4 -and -not $everO5) {$o4Pass=1}
    [int]$o3Pass=0; if ($everO3 -and -not $everO5 -and -not $everO4) {$o3Pass=1}
    [int]$o1Pass=0; if ($everO1 -and -not $everO5 -and -not $everO4 -and -not $everO3) {$o1Pass=1}
    [int]$o2Pass=0; if ($o5Pass+$o4Pass+$o3Pass+$o1Pass -eq 0) {$o2Pass=1}

    $compound = $compound * ((RDec '1')+$reviewRate)
    [decimal]$pv = $owner/$compound
    $pvFlows += $pv
    $rows += ,@{Period=$i+1;Date=$dates[$i];GMV=$gmv;Revenue=$revenue;NOPAT=$nopat;CommonNI=$common;DA=$da;Capex=$capex;WC=$wc;Other=$other;OwnerCash=$owner;PV=$pv;Compound=$compound;O5=$o5Pass;O4=$o4Pass;O3=$o3Pass;O1=$o1Pass;O2=$o2Pass}
    $priorGmv=$gmv; $priorTmd=$tmd; $priorConsumers=$o.ActiveConsumers[$i]; $priorMerchants=$o.Merchants[$i]; $priorFinancial=$financial
  }

  [decimal]$tv = RDec '0'; [decimal]$pvTv = RDec '0'
  if (-not $o.Resolution) {
    [decimal]$terminalOwner = $rows[9].OwnerCash
    if ($id -ne 'O4') {
      $terminalOwner = $rows[9].CommonNI - ($rows[9].NOPAT*$o.TerminalG/$reviewRate)
    }
    $tv = $terminalOwner * ((RDec '1')+$o.TerminalG) / ($reviewRate-$o.TerminalG)
    $pvTv = $tv/$rows[9].Compound
  }
  [decimal]$asset = RDec '0'; [decimal]$assetIncomePV = RDec '0'
  if (-not $o.Resolution) { $asset=$reviewExcess; $assetIncomePV=$reviewExcessIncomePV }
  [decimal]$equity = $pvFlows+$pvTv+$asset-$assetIncomePV
  [decimal]$unfloored = $equity/$reviewShares
  [decimal]$reported = $unfloored; if ($reported -lt (RDec '0')) {$reported=RDec '0'}
  @{ID=$id;Name=$o.Name;Probability=$o.Probability;Rows=$rows;PVFlows=$pvFlows;TV=$tv;PVTV=$pvTv;Asset=$asset;AssetIncomePV=$assetIncomePV;Equity=$equity;Unfloored=$unfloored;PerShare=$reported}
}

"KNOWN_TEST="+((RDec '1')+(RDec '2'))
"BASELINE|Revenue=$($baseline.Revenue)|CommonNI=$($baseline.CommonNI)|DA=$($baseline.DA)|Capex=$($baseline.Capex)|WC=$($baseline.WC)|Other=$($baseline.Other)|OwnerCash=$($baseline.OwnerCash)"
"EXCESS|Amount="+(RF6 $reviewExcess)+"|IncomePV="+(RF6 $reviewExcessIncomePV)

$reviewed=@{}; [decimal]$probSum=RDec '0'; [decimal]$weighted=RDec '0'
$prior=@{O1=RDec '21.91';O2=RDec '8.20';O3=RDec '0';O4=RDec '0';O5=RDec '0'}
foreach($id in @('O1','O2','O3','O4','O5')) {
  $priorLike=Build-Reviewed $id $false $false
  $timingOnly=Build-Reviewed $id $true $false
  $x=Build-Reviewed $id $true $true; $reviewed[$id]=$x; $probSum += $x.Probability; $weighted += $x.Probability*$x.PerShare
  "VALUE|$id|PVFlows="+(RF6 $x.PVFlows)+"|TV="+(RF6 $x.TV)+"|PVTV="+(RF6 $x.PVTV)+"|Equity="+(RF6 $x.Equity)+"|Unfloored="+(RF6 $x.Unfloored)+"|Reported="+(RF6 $x.PerShare)+"|Prior="+(RF2 $prior[$id])+"|Delta="+(RF6 ($x.PerShare-$prior[$id]))
  "EFFECT|$id|PriorLike="+(RF6 $priorLike.Unfloored)+"|Timing="+(RF6 ($timingOnly.Unfloored-$priorLike.Unfloored))+"|P10="+(RF6 ($x.Unfloored-$timingOnly.Unfloored))+"|Final="+(RF6 $x.Unfloored)
  foreach($row in $x.Rows) {
    "ROW|$id|$($row.Period)|$($row.Date)|Revenue="+(RF6 $row.Revenue)+"|CommonNI="+(RF6 $row.CommonNI)+"|OwnerCash="+(RF6 $row.OwnerCash)+"|PV="+(RF6 $row.PV)+"|Flags=$($row.O5)$($row.O4)$($row.O3)$($row.O1)$($row.O2)"
  }
}
"TOTAL|Probability="+(RF6 $probSum)+"|Weighted="+(RF6 $weighted)+"|Rounded="+(RF2 $weighted)

