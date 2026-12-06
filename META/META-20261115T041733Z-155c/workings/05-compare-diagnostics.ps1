$ErrorActionPreference = 'Stop'

# META Stage 05 (Compare). Monetary amounts are USD millions unless stated.
# Valuation date: 2026-11-14. Periods end 2027-11-14 and 2028-11-14.
# Outside consensus: Financial Modeling Prep via Arincen, retrieved 2026-11-14.
$consensus = @{
    FY2026Revenue = [decimal]'256650'
    FY2027Revenue = [decimal]'312740'
    FY2028Revenue = [decimal]'372460'
    FY2026EPS = [decimal]'29.08'
    FY2027EPS = [decimal]'34.19'
    FY2028EPS = [decimal]'40.01'
    Q4FY2026Revenue = [decimal]'75040'
    Q1FY2027Revenue = [decimal]'68430'
    Q2FY2027Revenue = [decimal]'73950'
    Q3FY2027Revenue = [decimal]'78380'
    Q4FY2027Revenue = [decimal]'91150'
    Q1FY2028Revenue = [decimal]'82240'
    Q2FY2028Revenue = [decimal]'88860'
    Q3FY2028Revenue = [decimal]'94250'
    Q4FY2026EPS = [decimal]'8.38'
    Q1FY2027EPS = [decimal]'7.59'
    Q2FY2027EPS = [decimal]'7.81'
    Q3FY2027EPS = [decimal]'8.37'
    Q4FY2027EPS = [decimal]'10.19'
    Q1FY2028EPS = [decimal]'8.76'
    Q2FY2028EPS = [decimal]'8.82'
    Q3FY2028EPS = [decimal]'9.75'
}
$consensus2027CapexMidpoint = [decimal]'199000' # outside range $193bn-$205bn; no company guide
$q3InterestIncome = [decimal]'934'             # Meta Q3 2026 10-Q, USD millions
$newMexicoPrincipal = [decimal]'25000'
$newMexicoAnnualRate = [decimal]'0.15'
$newMexicoAssumedYears = [decimal]'2'          # outside-report diagnostic, not a model fact
$morningstarRate = [decimal]'0.089'
$morningstarShares = [decimal]'2599'
$pierceRate = [decimal]'0.087'
$pierceTerminalGrowth = [decimal]'0.035'
$misstatedRL2027LossMidpoint = [decimal]'18500' # aggregator mislabeled FY2026 guide as FY2027
$companyRL2027Loss = [decimal]'15000'

# Reuse the independently reproduced scenario engine and its sourced inputs.
$null = . .\04-refute-audit.ps1

function N2([decimal]$x) { '{0:N2}' -f $x }
function N3([decimal]$x) { '{0:N3}' -f $x }
function Pct2([decimal]$x) { '{0:N2}%' -f ($x * 100) }

# Required known-answer test.
$known = [decimal]100 / [decimal]4
if ($known -ne [decimal]25) { throw 'Known-answer decimal test failed.' }

# Period rebasing uses the Model's quarter-day convention: 47/92 of the opening
# Q4, three full quarters, and 45/92 of the closing Q4. Q4 FY2028 is implied by
# the annual FMP total less the three published quarterly estimates.
$q4FY2028Revenue = $consensus.FY2028Revenue-$consensus.Q1FY2028Revenue-$consensus.Q2FY2028Revenue-$consensus.Q3FY2028Revenue
$q4FY2028EPS = $consensus.FY2028EPS-$consensus.Q1FY2028EPS-$consensus.Q2FY2028EPS-$consensus.Q3FY2028EPS
$openQ4 = [decimal]47/[decimal]92
$closeQ4 = [decimal]45/[decimal]92
$consP1Revenue = $consensus.Q4FY2026Revenue*$openQ4+$consensus.Q1FY2027Revenue+$consensus.Q2FY2027Revenue+$consensus.Q3FY2027Revenue+$consensus.Q4FY2027Revenue*$closeQ4
$consP2Revenue = $consensus.Q4FY2027Revenue*$openQ4+$consensus.Q1FY2028Revenue+$consensus.Q2FY2028Revenue+$consensus.Q3FY2028Revenue+$q4FY2028Revenue*$closeQ4
$consP1EPS = $consensus.Q4FY2026EPS*$openQ4+$consensus.Q1FY2027EPS+$consensus.Q2FY2027EPS+$consensus.Q3FY2027EPS+$consensus.Q4FY2027EPS*$closeQ4
$consP2EPS = $consensus.Q4FY2027EPS*$openQ4+$consensus.Q1FY2028EPS+$consensus.Q2FY2028EPS+$consensus.Q3FY2028EPS+$q4FY2028EPS*$closeQ4
$consP1NI = $consP1EPS * $shares
$consP2NI = $consP2EPS * $shares

$runs = @{}
$weightedP1Revenue=[decimal]0; $weightedP1NI=[decimal]0
$weightedP2Revenue=[decimal]0; $weightedP2NI=[decimal]0
$weightedBase=[decimal]0
foreach ($s in $scenarios) {
    $c = Audit-Scenario $s $true $false
    $runs[$s.Id] = $c
    $weightedBase += $s.Prob*$c.PerShare
    $weightedP1Revenue += $s.Prob*$c.Rows[0].Revenue
    $weightedP1NI += $s.Prob*$c.Rows[0].NI
    $weightedP2Revenue += $s.Prob*$c.Rows[1].Revenue
    $weightedP2NI += $s.Prob*$c.Rows[1].NI
}
$weightedP1EPS=$weightedP1NI/$shares
$weightedP2EPS=$weightedP2NI/$shares
$o2=$runs['O2']; $o2P1=$o2.Rows[0]; $o2P2=$o2.Rows[1]

# Gap decomposition: consensus minus O2. The identifiable basis item is interest
# income earned on cash/investments, which GAAP consensus includes but the DCF
# removes with excess assets. Q3 annualized is an estimate; volatile FX and equity
# gains are not separately forecast and therefore remain in the margin remainder.
$basisP1=$q3InterestIncome*[decimal]4*(1-$scenarios[1].Tax[0])
$basisP2=$q3InterestIncome*[decimal]4*(1-$scenarios[1].Tax[1])
$gapP1=$consP1NI-$o2P1.NI
$gapP2=$consP2NI-$o2P2.NI
$scaleP1=($consP1Revenue-$o2P1.Revenue)*($o2P1.NI/$o2P1.Revenue)
$scaleP2=($consP2Revenue-$o2P2.Revenue)*($o2P2.NI/$o2P2.Revenue)
$marginP1=$gapP1-$basisP1-$scaleP1
$marginP2=$gapP2-$basisP2-$scaleP2

# Outside-method rate bridges. Interest-rate paths are held fixed; only the
# discount convention changes.
$runRate = $r
function Rate-Bridge([decimal]$newRate) {
    $script:r=$newRate
    $w=[decimal]0; $rows=@()
    foreach($s in $scenarios){
        $x=Audit-Scenario $s $true $false
        $w+=$s.Prob*$x.PerShare
        $rows += [pscustomobject]@{Id=$s.Id;Value=$x.PerShare;Effect=$x.PerShare-$runs[$s.Id].PerShare}
    }
    $script:r=$runRate
    [pscustomobject]@{Weighted=$w;Effect=$w-$weightedBase;Rows=$rows}
}
$msRateBridge=Rate-Bridge $morningstarRate
$pierceRateBridge=Rate-Bridge $pierceRate

# Morningstar projected diluted-share convention, numerator unchanged.
$msShareWeighted=[decimal]0; $msShareRows=@()
foreach($s in $scenarios){
    $v=$runs[$s.Id].Value/$morningstarShares
    $effect=$v-$runs[$s.Id].PerShare
    $msShareWeighted+=$s.Prob*$v
    $msShareRows += [pscustomobject]@{Id=$s.Id;Value=$v;Effect=$effect}
}

# Pierce 3.5% terminal growth, one convention at a time, with r restored to 9.56%.
$pierceGrowthWeighted=[decimal]0; $pierceGrowthRows=@()
foreach($s in $scenarios){
    if($s.Event -eq 10){
        $oldG=$s.G; $s.G=$pierceTerminalGrowth
        $x=Audit-Scenario $s $true $false
        $s.G=$oldG
    } else { $x=$runs[$s.Id] }
    $pierceGrowthWeighted+=$s.Prob*$x.PerShare
    $pierceGrowthRows += [pscustomobject]@{Id=$s.Id;Value=$x.PerShare;Effect=$x.PerShare-$runs[$s.Id].PerShare}
}

# Morningstar Stage III diagnostic: force P11 marginal NOPAT return to r rather
# than the scenario's terminal return. This does not reproduce its year-20 fade.
$ronicWeightedEffect=[decimal]0; $ronicRows=@()
foreach($s in $scenarios){
    $effect=[decimal]0
    if($s.Event -eq 10){
        $x=$runs[$s.Id]; $t=$x.Terminal
        $targetNetInvestment=$t.NOPAT*$s.G/$runRate
        $deltaNetInvestment=$targetNetInvestment-$t.NetInv
        $deltaOwnerCash=-(1-$L)*$deltaNetInvestment
        $effect=$deltaOwnerCash/($runRate-$s.G)/$x.Rows[-1].DF/$shares
    }
    $ronicWeightedEffect+=$s.Prob*$effect
    $ronicRows += [pscustomobject]@{Id=$s.Id;Effect=$effect;Value=$runs[$s.Id].PerShare+$effect}
}

# Outside 2027 capex range midpoint: first-period owner-cash effect only. This is
# a lower-bound diagnostic because later interest/depreciation consequences are omitted.
$capexWeighted=[decimal]0; $capexRows=@()
foreach($s in $scenarios){
    $p1=$runs[$s.Id].Rows[0]
    if($s.Id -eq 'O5'){$effect=[decimal]0}
    else{
        $delta=$consensus2027CapexMidpoint-$p1.Capex
        $effect=-(1-$L)*$delta/(1+$runRate)/$shares
    }
    $capexWeighted+=$s.Prob*$effect
    $capexRows += [pscustomobject]@{Id=$s.Id;Effect=$effect}
}

# New Mexico outside-report upper diagnostic: principal plus two years' simple
# post-judgment interest, assumed immediate and incremental to booked accruals.
$legalCash=$newMexicoPrincipal*(1+$newMexicoAnnualRate*$newMexicoAssumedYears)
$legalEffect=-$legalCash/$shares
$legalWeightedEffect=($scenarios | Where-Object {$_.Id -ne 'O5'} | ForEach-Object {$_.Prob} | Measure-Object -Sum).Sum*$legalEffect

# Factual outside-source error: if the mislabeled $18-$19bn amount replaced the
# company's approximately $15bn 2027 guide in P1, after-tax P1 NI would fall.
$rlExtraLoss=$misstatedRL2027LossMidpoint-$companyRL2027Loss
$rlEffect=-$rlExtraLoss*(1-$scenarios[1].Tax[0])/(1+$runRate)/$shares
$rlWeightedEffect=($scenarios | Where-Object {$_.Id -ne 'O5'} | ForEach-Object {$_.Prob} | Measure-Object -Sum).Sum*$rlEffect

Write-Output ("Known-answer test: 100 / 4 = {0}" -f $known)
Write-Output ("Probability-weighted corrected base = {0}; probability sum = {1}" -f (N2 $weightedBase),(($scenarios|ForEach-Object{$_.Prob}|Measure-Object -Sum).Sum))
Write-Output 'Consensus rebasing inputs: FY | revenue | EPS'
Write-Output ("2026 | {0} | {1}" -f $consensus.FY2026Revenue,$consensus.FY2026EPS)
Write-Output ("2027 | {0} | {1}" -f $consensus.FY2027Revenue,$consensus.FY2027EPS)
Write-Output ("2028 | {0} | {1}" -f $consensus.FY2028Revenue,$consensus.FY2028EPS)
Write-Output ("Quarter-day weights: opening Q4 {0}; closing Q4 {1}; implied Q4 FY2028 revenue {2}, EPS {3}" -f (N3 $openQ4),(N3 $closeQ4),$q4FY2028Revenue,$q4FY2028EPS)
Write-Output 'Period | Series | Revenue | Net income | EPS'
Write-Output ("P1 | Consensus rebased | {0:N0} | {1:N0} | {2}" -f $consP1Revenue,$consP1NI,(N2 $consP1EPS))
Write-Output ("P1 | Probability-weighted model | {0:N0} | {1:N0} | {2}" -f $weightedP1Revenue,$weightedP1NI,(N2 $weightedP1EPS))
Write-Output ("P1 | O2 Ad Flywheel | {0:N0} | {1:N0} | {2}" -f $o2P1.Revenue,$o2P1.NI,(N2 ($o2P1.NI/$shares)))
Write-Output ("P2 | Consensus rebased | {0:N0} | {1:N0} | {2}" -f $consP2Revenue,$consP2NI,(N2 $consP2EPS))
Write-Output ("P2 | Probability-weighted model | {0:N0} | {1:N0} | {2}" -f $weightedP2Revenue,$weightedP2NI,(N2 $weightedP2EPS))
Write-Output ("P2 | O2 Ad Flywheel | {0:N0} | {1:N0} | {2}" -f $o2P2.Revenue,$o2P2.NI,(N2 ($o2P2.NI/$shares)))
Write-Output 'Period | consensus minus O2 NI gap | basis | scale | margin remainder | checksum'
Write-Output ("P1 | {0:N0} | {1:N0} | {2:N0} | {3:N0} | {4:N0}" -f $gapP1,$basisP1,$scaleP1,$marginP1,($basisP1+$scaleP1+$marginP1))
Write-Output ("P2 | {0:N0} | {1:N0} | {2:N0} | {3:N0} | {4:N0}" -f $gapP2,$basisP2,$scaleP2,$marginP2,($basisP2+$scaleP2+$marginP2))
Write-Output ("Morningstar rate 8.9% weighted {0}, effect {1}; shares 2,599 weighted {2}, effect {3}; P11 RONIC=r effect {4}" -f (N2 $msRateBridge.Weighted),(N2 $msRateBridge.Effect),(N2 $msShareWeighted),(N2 ($msShareWeighted-$weightedBase)),(N2 $ronicWeightedEffect))
Write-Output ("Pierce rate 8.7% weighted {0}, effect {1}; terminal g=3.5% weighted {2}, effect {3}" -f (N2 $pierceRateBridge.Weighted),(N2 $pierceRateBridge.Effect),(N2 $pierceGrowthWeighted),(N2 ($pierceGrowthWeighted-$weightedBase)))
Write-Output 'Bridge detail: convention | outcome | value | signed effect'
foreach($x in $msRateBridge.Rows){Write-Output ("Morningstar r=8.9% | {0} | {1} | {2}" -f $x.Id,(N2 $x.Value),(N2 $x.Effect))}
foreach($x in $msShareRows){Write-Output ("Morningstar shares=2,599 | {0} | {1} | {2}" -f $x.Id,(N2 $x.Value),(N2 $x.Effect))}
foreach($x in $ronicRows){Write-Output ("P11 RONIC=r | {0} | {1} | {2}" -f $x.Id,(N2 $x.Value),(N2 $x.Effect))}
foreach($x in $pierceRateBridge.Rows){Write-Output ("Pierce r=8.7% | {0} | {1} | {2}" -f $x.Id,(N2 $x.Value),(N2 $x.Effect))}
foreach($x in $pierceGrowthRows){Write-Output ("Pierce g=3.5% | {0} | {1} | {2}" -f $x.Id,(N2 $x.Value),(N2 $x.Effect))}
Write-Output ("Outside capex midpoint first-period lower-bound weighted effect {0}" -f (N2 $capexWeighted))
foreach($x in $capexRows){Write-Output ("Capex 199,000 P1 | {0} | effect {1}" -f $x.Id,(N2 $x.Effect))}
Write-Output ("New Mexico upper diagnostic cash {0:N0}; O1-O4 effect {1}; weighted {2}" -f $legalCash,(N2 $legalEffect),(N2 $legalWeightedEffect))
Write-Output ("Mislabeled RL 2027 guide sensitivity: O1-O4 effect {0}; O5 0.00; weighted {1}" -f (N2 $rlEffect),(N2 $rlWeightedEffect))
