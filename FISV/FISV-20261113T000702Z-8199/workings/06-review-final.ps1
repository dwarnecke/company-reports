$ErrorActionPreference = 'Stop'

# Fiserv review-stage independent recomputation of the post-refute/post-compare
# outcome set. USD millions except per-share values; period-end cash timing.
# Driver inputs are loaded from the refute script, but the schedules, terminal
# values, sequential effects, probability weighting and JSON checks below are
# recomputed independently.

function D6([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function DF6([decimal]$rate,[int]$period) {
    $factor = D6 '1'
    foreach ($n in 1..$period) { $factor *= ((D6 '1') + $rate) }
    $factor
}
function AD6([decimal]$x) { if ($x -lt (D6 '0')) { -$x } else { $x } }

$smoke = (D6 '0.1') + (D6 '0.2')
if ($smoke -ne (D6 '0.3')) { throw 'Decimal smoke test failed' }

# Import stated drivers and the values being reviewed without their output.
. "$PSScriptRoot\04-refute-recompute.ps1" *> $null

# Recheck the two changed opening balances from filed inputs.
$reviewOwnerAdvance = (D6 '350') + (D6 '1004') - (D6 '641')
$reviewPriorOwnerAdvance = (D6 '564') + (D6 '1223') - (D6 '762')
$reviewAdvanceRatio = $reviewOwnerAdvance / $fy26M
$reviewExcess = if ((D6 '193') -gt (D6 '500')) { (D6 '193')-(D6 '500') } else { D6 '0' }
$reviewDebt0 = (D6 '27063') - (D6 '641')
$reviewIC0 = $reviewDebt0 + (D6 '21084') - $reviewExcess
$reviewL = $reviewDebt0 / $reviewIC0
if ($reviewOwnerAdvance -ne (D6 '713')) { throw 'Owner-funded advance check failed' }
if ($reviewPriorOwnerAdvance -ne (D6 '1025')) { throw 'Prior advance check failed' }
if ($reviewExcess -ne (D6 '0')) { throw 'Excess cash check failed' }
if ($reviewDebt0 -ne (D6 '26422') -or $reviewIC0 -ne (D6 '47506')) { throw 'Opening financing check failed' }

function Review-OperatingOutcome(
    [pscustomobject]$o,
    [decimal]$excess,
    [bool]$balanceAdvance,
    [decimal]$g,
    [bool]$zeroBorrowing = $false
) {
    $openingIC = $reviewDebt0 + (D6 '21084') - $excess
    $leverage = $reviewDebt0 / $openingIC
    $merchant = ($q426M*$stub) + (($fy26M*((D6 '1')+$o.MG[0]))*$nextYear)
    $financial = ($q426F*$stub) + (($fy26F*((D6 '1')+$o.FG[0]))*$nextYear)
    $postage = ($q426Postage*$stub) + (($fy26Postage*((D6 '1')+$o.PG[0]))*$nextYear)
    $debt = $reviewDebt0
    $investedCapital = $openingIC
    $previousAdvance = $reviewOwnerAdvance
    $pvExplicit = D6 '0'
    $rows = @()
    $maxBalanceError = D6 '0'

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $merchant *= ((D6 '1')+$o.MG[$i])
            $financial *= ((D6 '1')+$o.FG[$i])
            $postage *= ((D6 '1')+$o.PG[$i])
        }
        $adjustedRevenue = $merchant + $financial
        $revenue = $adjustedRevenue + $postage
        $fundingCost = ((D6 '641')*($merchant/$fy26M))*(D6 '0.16548')
        $policyOperatingIncome = ($adjustedRevenue*$o.Margin[$i])-($revenue*$acqAmort[$i])-$fundingCost
        $interest = $debt*$interestRate[$i]
        $pretax = $policyOperatingIncome-$interest
        $taxExpense = if ($pretax -gt (D6 '0')) { $pretax*$tax[$i] } else { D6 '0' }
        $nci = if ($pretax -gt (D6 '0')) { $revenue*(D6 '0.0005') } else { D6 '0' }
        $netIncome = $pretax-$taxExpense-$nci
        $da = $revenue*$o.DA[$i]
        $capex = $revenue*$o.Capex[$i]
        $workingCapital = $revenue*$o.WC[$i]
        if ($balanceAdvance) {
            $advance = $merchant*$reviewAdvanceRatio
            $other = ($advance-$previousAdvance)+$o.Elevate[$i]
            $previousAdvance = $advance
        } else {
            $advance = D6 '0'
            $other = ($revenue*$o.Other[$i])+$o.Elevate[$i]
        }
        $netInvestment = $capex-$da+$workingCapital+$other
        $netBorrowing = if ($zeroBorrowing) { D6 '0' } else { $leverage*$netInvestment }
        $ownerCash = $netIncome+$da-$capex-$workingCapital-$other+$netBorrowing
        $debt += $netBorrowing
        $investedCapital += $netInvestment
        $equity = $investedCapital-$debt
        $balanceError = AD6 ($investedCapital-($debt+$equity))
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError=$balanceError }
        $period = $i+1
        $pv = $ownerCash/(DF6 $r $period)
        $pvExplicit += $pv
        $nopat = $policyOperatingIncome*((D6 '1')-$tax[$i])
        $rows += [pscustomobject]@{
            Period=$period
            End=(Get-Date '2026-11-12').AddYears($period).ToString('yyyy-MM-dd')
            Revenue=$revenue
            NetIncome=$netIncome
            OwnerCash=$ownerCash
            EndingDebt=$debt
            EndingIC=$investedCapital
            NOPAT=$nopat
        }
    }

    $last = $rows[-1]
    $terminalMerchant = $merchant*((D6 '1')+$g)
    $terminalFinancial = $financial*((D6 '1')+$g)
    $terminalPostage = $postage*((D6 '1')+$g)
    $terminalAdjustedRevenue = $terminalMerchant+$terminalFinancial
    $terminalRevenue = $terminalAdjustedRevenue+$terminalPostage
    $terminalFundingCost = ((D6 '641')*($terminalMerchant/$fy26M))*(D6 '0.16548')
    $terminalOperatingIncome = ($terminalAdjustedRevenue*$o.Margin[9])-($terminalRevenue*$acqAmort[9])-$terminalFundingCost
    $terminalPretax = $terminalOperatingIncome-($debt*$interestRate[9])
    $terminalTax = if ($terminalPretax -gt (D6 '0')) { $terminalPretax*$tax[9] } else { D6 '0' }
    $terminalNci = if ($terminalPretax -gt (D6 '0')) { $terminalRevenue*(D6 '0.0005') } else { D6 '0' }
    $terminalNI = $terminalPretax-$terminalTax-$terminalNci
    $terminalDA = $terminalRevenue*$o.DA[9]
    $terminalCapex = $terminalRevenue*$o.Capex[9]
    $terminalWC = $terminalRevenue*$o.WC[9]
    if ($balanceAdvance) {
        $terminalOther = ($terminalMerchant*$reviewAdvanceRatio)-$previousAdvance
    } else {
        $terminalOther = $terminalRevenue*$o.Other[9]
    }
    $terminalNetInvestment = $terminalCapex-$terminalDA+$terminalWC+$terminalOther
    $terminalNetBorrowing = if ($zeroBorrowing) { D6 '0' } else { $leverage*$terminalNetInvestment }
    $terminalOwnerCash = $terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalNetBorrowing
    $terminalValue = $terminalOwnerCash/($r-$g)
    $pvTerminal = $terminalValue/(DF6 $r 10)
    $equityValue = $pvExplicit+$pvTerminal+$excess
    $perShare = $equityValue/$shares
    $terminalNOPAT = $terminalOperatingIncome*((D6 '1')-$tax[9])
    $reinvestmentRate = $terminalNetInvestment/$terminalNOPAT
    $flowRONC = $g/$reinvestmentRate
    $incrementalRONC = ($terminalNOPAT-$last.NOPAT)/$terminalNetInvestment

    [pscustomobject]@{
        ID=$o.ID; Name=$o.Name; P=$o.P; G=$g; Rows=$rows
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; EquityValue=$equityValue
        PerShare=$perShare; TerminalOwnerCash=$terminalOwnerCash
        FlowRONC=$flowRONC; IncrementalRONC=$incrementalRONC
        MaxBalanceError=$maxBalanceError; L=$leverage
    }
}

function Review-O5([decimal]$excess) {
    $merchant = ($q426M*$stub)+(($fy26M*(D6 '0.95'))*$nextYear)
    $financial = ($q426F*$stub)+(($fy26F*(D6 '0.95'))*$nextYear)
    $postage = ($q426Postage*$stub)+(($fy26Postage*(D6 '0.95'))*$nextYear)
    $growth = @((D6 '-0.05'),(D6 '-0.07'),(D6 '-0.10'))
    $margin = @((D6 '0.03'),(D6 '0'),(D6 '-0.05'))
    $rates = @((D6 '0.05'),(D6 '0.06'),(D6 '0.08'))
    $pv = D6 '0'; $rows=@()
    for ($i=0; $i -lt 3; $i++) {
        if ($i -gt 0) {
            $merchant *= ((D6 '1')+$growth[$i])
            $financial *= ((D6 '1')+$growth[$i])
            $postage *= ((D6 '1')+$growth[$i])
        }
        $adjustedRevenue=$merchant+$financial; $revenue=$adjustedRevenue+$postage
        $op=($adjustedRevenue*$margin[$i])-($revenue*$acqAmort[$i])-(((D6 '641')*($merchant/$fy26M))*(D6 '0.16548'))
        $ni=$op-($reviewDebt0*$rates[$i])
        $da=$revenue*(D6 '0.16'); $capex=$revenue*(D6 '0.12'); $wc=$revenue*(D6 '0.01'); $other=$revenue*(D6 '0.01')
        $owner=$ni+$da-$capex-$wc-$other
        $cashPV=$owner/(DF6 $r ($i+1)); $pv+=$cashPV
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;NetIncome=$ni;OwnerCash=$owner;PV=$cashPV}
    }
    $unfloored=($pv+$excess)/$shares
    $floored=if($unfloored -gt (D6 '0')){$unfloored}else{D6 '0'}
    [pscustomobject]@{ID='O5';Name='Balance-sheet break';P=D6 '0.02';Rows=$rows;Unfloored=$unfloored;PerShare=$floored}
}

# Independently solve R3's O3 growth cap after R1 and R2.
$o3Driver = $outcomes | Where-Object ID -eq 'O3'
$lo=D6 '0'; $hi=D6 '0.015'
foreach ($n in 1..100) {
    $mid=($lo+$hi)/(D6 '2')
    $trial=Review-OperatingOutcome $o3Driver (D6 '0') $true $mid
    if ($trial.FlowRONC -le $r -and $trial.IncrementalRONC -le $r) { $lo=$mid } else { $hi=$mid }
}
$reviewO3Growth=$lo

function Build-ReviewSet([decimal]$excess,[bool]$balanceAdvance,[decimal]$o3g) {
    $set=@{}
    foreach ($o in $outcomes) {
        $g=if($o.ID -eq 'O3'){$o3g}else{$o.G}
        $set[$o.ID]=Review-OperatingOutcome $o $excess $balanceAdvance $g
    }
    $set['O5']=Review-O5 $excess
    $set
}
function Review-Weighted($set) {
    $v=D6 '0'
    foreach($id in @('O1','O2','O3','O4','O5')){$v += $set[$id].P*$set[$id].PerShare}
    $v
}

$reviewOriginal=Build-ReviewSet (D6 '45') $false (D6 '0.015')
$reviewR1=Build-ReviewSet (D6 '45') $true (D6 '0.015')
$reviewR2=Build-ReviewSet (D6 '0') $true (D6 '0.015')
$reviewFinal=Build-ReviewSet (D6 '0') $true $reviewO3Growth

$wOriginal=Review-Weighted $reviewOriginal
$wR1=Review-Weighted $reviewR1
$wR2=Review-Weighted $reviewR2
$wFinal=Review-Weighted $reviewFinal

# Table and probability checks.
$probabilitySum=D6 '0'
foreach($id in @('O1','O2','O3','O4','O5')){$probabilitySum += $reviewFinal[$id].P}
if((AD6 ($probabilitySum-(D6 '1'))) -gt (D6 '0.000000001')){throw 'Probability sum failed'}

$expected=[ordered]@{O1=D6 '139.568167';O2=D6 '102.074704';O3=D6 '99.879504';O4=D6 '42.430283';O5=D6 '0'}
foreach($id in $expected.Keys){
    Write-Output ("Precheck {0} | expected {1:N9} | review {2:N9} | difference {3:N9}" -f $id,$expected[$id],$reviewFinal[$id].PerShare,($reviewFinal[$id].PerShare-$expected[$id]))
    if((AD6 ($reviewFinal[$id].PerShare-$expected[$id])) -gt (D6 '0.000001')){throw "Final value mismatch $id"}
    if($reviewFinal[$id].Rows.Count -eq 0){throw "Missing schedule $id"}
}
if((AD6 ($wFinal-(D6 '101.272454'))) -gt (D6 '0.000001')){throw 'Weighted value mismatch'}
foreach($id in @('O1','O2','O3','O4')){
    if($reviewFinal[$id].MaxBalanceError -ne (D6 '0')){throw "Balance error $id"}
}

# Validate the final JSON form, key set, values and two-decimal fair values.
$jsonText = @'
[
  {"name": "Converged renewal", "probability": 0.38, "fair_value": 139.57},
  {"name": "Core-led recovery", "probability": 0.17, "fair_value": 102.07},
  {"name": "Commerce-led recovery", "probability": 0.22, "fair_value": 99.88},
  {"name": "Dual erosion", "probability": 0.21, "fair_value": 42.43},
  {"name": "Balance-sheet break", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsed=$jsonText | ConvertFrom-Json
$parsedCount=@($parsed).Count
if($parsedCount -ne 5){throw "JSON outcome count failed: $parsedCount"}
$jsonProbability=D6 '0'
for($i=0;$i -lt 5;$i++){
    $keys=@($parsed[$i].PSObject.Properties.Name)
    if(($keys -join ',') -ne 'name,probability,fair_value'){throw "JSON key set failed at $i"}
    $jsonProbability += [decimal]$parsed[$i].probability
    $id=@('O1','O2','O3','O4','O5')[$i]
    $rounded=[decimal]::Round($reviewFinal[$id].PerShare,2,[MidpointRounding]::AwayFromZero)
    if([decimal]$parsed[$i].fair_value -ne $rounded){throw "JSON value failed $id"}
    if([decimal]$parsed[$i].probability -ne $reviewFinal[$id].P){throw "JSON probability failed $id"}
    if([string]$parsed[$i].name -ne $reviewFinal[$id].Name){throw "JSON name failed $id"}
}
if((AD6 ($jsonProbability-(D6 '1'))) -gt (D6 '0.000000001')){throw 'JSON probability sum failed'}

Write-Output "Decimal test | 0.1 + 0.2 = $smoke"
Write-Output ("Opening checks | advance {0} | prior advance {1} | ratio {2:P8} | excess {3} | debt {4} | IC {5} | L {6:P8}" -f $reviewOwnerAdvance,$reviewPriorOwnerAdvance,$reviewAdvanceRatio,$reviewExcess,$reviewDebt0,$reviewIC0,$reviewL)
Write-Output ("O3 growth cap | review {0:P10} | prior {1:P10} | flow RONC {2:P8} | incremental RONC {3:P8} | r {4:P4}" -f $reviewO3Growth,$o3GrowthCap,$reviewFinal['O3'].FlowRONC,$reviewFinal['O3'].IncrementalRONC,$r)
Write-Output "`nFinal recomputation"
Write-Output 'Outcome | Prior exact | Review exact | Difference | PV explicit | PV terminal | Balance error'
foreach($id in @('O1','O2','O3','O4')){
    $x=$reviewFinal[$id]
    Write-Output ("{0} | {1:N6} | {2:N6} | {3:N9} | {4:N3} | {5:N3} | {6}" -f $id,$final[$id].PerShare,$x.PerShare,($x.PerShare-$final[$id].PerShare),$x.PVExplicit,$x.PVTerminal,$x.MaxBalanceError)
}
Write-Output ("O5 | {0:N6} | {1:N6} | {2:N9} | unfloored {3:N6}" -f $final['O5'].PerShare,$reviewFinal['O5'].PerShare,($reviewFinal['O5'].PerShare-$final['O5'].PerShare),$reviewFinal['O5'].Unfloored)
Write-Output ("Weighted | prior {0:N6} | review {1:N6} | difference {2:N9}" -f $weighted.Final,$wFinal,($wFinal-$weighted.Final))

Write-Output "`nSequential applied-finding effects"
foreach($id in @('O1','O2','O3','O4','O5')){
    Write-Output ("{0} | R1 {1:N6} | R2 {2:N6} | R3 {3:N6}" -f $id,($reviewR1[$id].PerShare-$reviewOriginal[$id].PerShare),($reviewR2[$id].PerShare-$reviewR1[$id].PerShare),($reviewFinal[$id].PerShare-$reviewR2[$id].PerShare))
}
Write-Output ("Weighted | R1 {0:N6} | R2 {1:N6} | R3 {2:N6}" -f ($wR1-$wOriginal),($wR2-$wR1),($wFinal-$wR2))
Write-Output ("Probability sum | {0}; weighted rounded | {1:N2}; JSON count | {2}; JSON probability | {3}" -f $probabilitySum,$wFinal,$parsedCount,$jsonProbability)
Write-Output "`nValidated JSON"
Write-Output $jsonText
