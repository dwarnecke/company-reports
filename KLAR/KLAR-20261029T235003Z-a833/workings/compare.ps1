# KLAR compare-stage calculations. USD millions except per-share values.
# Loads the model's operating schedules, then applies the refute-stage corrections
# directly so diagnostics begin at the corrected $9.61 scenario value.

$null = . .\model.ps1 O1

function CDec([string]$x) { [decimal]$x }
function CF2([decimal]$x) { $x.ToString('N2') }

[decimal]$compareShares = CDec '379.360221'
[decimal]$compareRate = CDec '0.0918'
[decimal]$supportedExcess = (CDec '1583') - (((CDec '0.086') + (CDec '0.050')) * (CDec '10062'))
[decimal]$excessIncome = $supportedExcess * (CDec '0.0498') * (CDec '0.75')
[decimal]$newQ4Fraction = (CDec '63') / (CDec '92')
[decimal]$newFy27Fraction = (CDec '302') / (CDec '365')

function Corrected-P1-Compare([string]$id) {
  $o = $outcomes[$id]
  [decimal]$fyRevenue = $o.FY27GMV * ($o.TxTake[0] + $o.InterestTake[0] + $o.GainTake[0])
  [decimal]$revenue = ($q4Revenue * $newQ4Fraction * $o.Q4Factor) + ($fyRevenue * $newFy27Fraction)
  [decimal]$fyTmd = $fyRevenue - ($o.FY27GMV * ($o.ProcRate[0] + $o.PclRate[0] + $o.FundRate[0]))
  [decimal]$fyAoi = $fyTmd - ($fyRevenue * $o.AdjOpexPct[0])
  [decimal]$aoi = ($q4Aoi * $newQ4Fraction * $o.Q4Factor) + ($fyAoi * $newFy27Fraction)
  [decimal]$da = ((CDec '23') * $newQ4Fraction * $o.Q4Factor) + (($fyRevenue * $o.DAPct[0]) * $newFy27Fraction)
  [decimal]$sbc = ((CDec '37') * $newQ4Fraction * $o.Q4Factor) + (($fyRevenue * $o.SbcPct[0]) * $newFy27Fraction)
  [decimal]$restruct = ((CDec '4') * $newQ4Fraction * $o.Q4Factor) + (($fyRevenue * $o.RestructPct[0]) * $newFy27Fraction)
  [decimal]$capex = ((CDec '8') * $newQ4Fraction * $o.Q4Factor) + (($fyRevenue * $o.CapexPct[0]) * $newFy27Fraction)
  [decimal]$op = $aoi - $da - $sbc - $restruct
  [decimal]$tax = $revenue * (CDec '0.004')
  if (($op * (CDec '0.25')) -gt $tax) { $tax = $op * (CDec '0.25') }
  [decimal]$common = $op - $tax - (CDec '21')
  [decimal]$owner = $common + $da - $capex - ($revenue * $o.WcPct[0]) - ($revenue * $o.OtherPct[0])
  @{Revenue=$revenue; AOI=$aoi; OperatingIncome=$op; Tax=$tax; CommonNI=$common; OwnerCash=$owner}
}

function Corrected-Value([string]$id, [decimal]$rate, [object]$terminalGOverride) {
  $o = $outcomes[$id]
  $m = Build-Model $id $rate $false
  $p1 = Corrected-P1-Compare $id
  [decimal]$pvFlows = CDec '0'
  [decimal]$compound = CDec '1'
  foreach ($row in $m.Rows) {
    $compound = $compound * ((CDec '1') + $rate)
    [decimal]$owner = $row.OwnerCash
    if ($row.Period -eq 1) {
      $owner = $p1.OwnerCash
    } elseif ($row.Revenue -ne (CDec '0')) {
      # Replace revenue-based NCI with the $21m annual AT1/NCI claim.
      $owner = $owner + $row.NCI - (CDec '21')
    }
    $pvFlows = $pvFlows + ($owner / $compound)
  }

  [decimal]$pvTerminal = CDec '0'
  if (-not $o.Resolution) {
    $last = $m.Rows[9]
    [decimal]$g = $o.TerminalG
    if ($null -ne $terminalGOverride) { $g = [decimal]$terminalGOverride }
    [decimal]$nopat = $last.OperatingIncome - $last.Tax
    [decimal]$common = $nopat - (CDec '21')
    [decimal]$terminalReinvestment = $nopat * $g / $rate
    [decimal]$terminalOwner = $common - $terminalReinvestment
    [decimal]$tv = $terminalOwner * ((CDec '1') + $g) / ($rate - $g)
    $pvTerminal = $tv / $compound
  }

  [decimal]$asset = CDec '0'
  [decimal]$assetIncomePV = CDec '0'
  if (-not $o.Resolution) {
    $asset = $supportedExcess
    $assetIncomePV = $excessIncome / $rate
  }
  [decimal]$equity = $pvFlows + $pvTerminal + $asset - $assetIncomePV
  [decimal]$reported = $equity
  if ($reported -lt (CDec '0')) { $reported = CDec '0' }
  @{ID=$id; Equity=$equity; PerShare=$reported/$compareShares; UnflooredPerShare=$equity/$compareShares; P1=$p1; P2CommonNI=($m.Rows[1].CommonNI+$m.Rows[1].NCI-(CDec '21')); P2Revenue=$m.Rows[1].Revenue}
}

function Scenario-Value([decimal]$rate, [object]$terminalGOverride) {
  [decimal]$weighted = CDec '0'
  $vals=@{}
  foreach($id in @('O1','O2','O3','O4','O5')) {
    $v=Corrected-Value $id $rate $terminalGOverride
    $vals[$id]=$v
    $weighted += $outcomes[$id].Probability * $v.PerShare
  }
  @{Weighted=$weighted; Values=$vals}
}

# Known arithmetic test required by policy.
"KNOWN_TEST=" + ((CDec '1') + (CDec '2'))

$central=Scenario-Value $compareRate $null
$lowerRate=Scenario-Value (CDec '0.082') $null
$hammelRate=Scenario-Value (CDec '0.10') $null
$gTwo=Scenario-Value $compareRate (CDec '0.020')
"CENTRAL="+(CF2 $central.Weighted)+" RATE_8.2="+(CF2 $lowerRate.Weighted)+" RATE_EFFECT="+(CF2 ($lowerRate.Weighted-$central.Weighted))+" RATE_10="+(CF2 $hammelRate.Weighted)+" RATE_10_EFFECT="+(CF2 ($hammelRate.Weighted-$central.Weighted))+" G_2="+(CF2 $gTwo.Weighted)+" G_EFFECT="+(CF2 ($gTwo.Weighted-$central.Weighted))
foreach($id in @('O1','O2','O3','O4','O5')) {
  $x=$central.Values[$id]
  "$id|value="+(CF2 $x.PerShare)+"|unfloored="+(CF2 $x.UnflooredPerShare)+"|P1rev="+(CF2 $x.P1.Revenue)+"|P1NI="+(CF2 $x.P1.CommonNI)+"|P1EPS="+(CF2 ($x.P1.CommonNI/$compareShares))+"|P2rev="+(CF2 $x.P2Revenue)+"|P2NI="+(CF2 $x.P2CommonNI)+"|P2EPS="+(CF2 ($x.P2CommonNI/$compareShares))
}

[decimal]$weightedP1Revenue=CDec '0'; [decimal]$weightedP1NI=CDec '0'; [decimal]$weightedP2Revenue=CDec '0'; [decimal]$weightedP2NI=CDec '0'
foreach($id in @('O1','O2','O3','O4','O5')) {
  $p=$outcomes[$id].Probability; $x=$central.Values[$id]
  $weightedP1Revenue += $p*$x.P1.Revenue; $weightedP1NI += $p*$x.P1.CommonNI
  $weightedP2Revenue += $p*$x.P2Revenue; $weightedP2NI += $p*$x.P2CommonNI
}
"WEIGHTED_P1 revenue="+(CF2 $weightedP1Revenue)+" NI="+(CF2 $weightedP1NI)+" EPS="+(CF2 ($weightedP1NI/$compareShares))
"WEIGHTED_P2 revenue="+(CF2 $weightedP2Revenue)+" NI="+(CF2 $weightedP2NI)+" EPS="+(CF2 ($weightedP2NI/$compareShares))

# S&P consensus (via Simply Wall St) rebased from calendar years to model periods.
[decimal]$consP1Revenue=((CDec '4131')*(CDec '63')/(CDec '365'))+((CDec '4748')*(CDec '302')/(CDec '365'))
[decimal]$consP1NI=((CDec '-14')*(CDec '63')/(CDec '365'))+((CDec '206')*(CDec '302')/(CDec '365'))
[decimal]$consP2Revenue=((CDec '4748')*(CDec '63')/(CDec '365'))+((CDec '5465')*(CDec '303')/(CDec '366'))
[decimal]$consP2NI=((CDec '206')*(CDec '63')/(CDec '365'))+((CDec '385')*(CDec '303')/(CDec '366'))
"CONS_P1 revenue="+(CF2 $consP1Revenue)+" NI="+(CF2 $consP1NI)+" EPS="+(CF2 ($consP1NI/$compareShares))
"CONS_P2 revenue="+(CF2 $consP2Revenue)+" NI="+(CF2 $consP2NI)+" EPS="+(CF2 ($consP2NI/$compareShares))

[decimal]$kthShares=CDec '377.794'
[decimal]$shareConventionValue=$central.Weighted*$compareShares/$kthShares
"KTH_SHARE_EFFECT="+(CF2 ($shareConventionValue-$central.Weighted))+" KTH_SHARE_VALUE="+(CF2 $shareConventionValue)
"PRICERUNNER_GROSS_2.1_PER_SHARE="+(CF2 ((CDec '2100')/$compareShares))+" PRICERUNNER_1.97_PER_SHARE="+(CF2 ((CDec '1970')/$compareShares))
[decimal]$srtMaxRelief=(CDec '518')*((CDec '0.086')+(CDec '0.050'))
"SRT_MAX_RELIEF="+(CF2 $srtMaxRelief)+" SRT_MAX_PS="+(CF2 ($srtMaxRelief/$compareShares))
"FTC_RANGE_PS="+(CF2 ((CDec '100')/$compareShares))+"-"+(CF2 ((CDec '200')/$compareShares))
