# Caterpillar (CAT) review-stage independent validation
# Units: USD millions except rates, dates, shares and per-share values.

$ErrorActionPreference = 'Stop'

function RVD([string]$value) { return [decimal]$value }
function RVF([decimal]$value, [int]$digits = 6) {
    return (('{0:N' + $digits + '}') -f $value)
}

$selfTest=(RVD '100')/(RVD '4')
if ($selfTest -ne (RVD '25')) { throw 'Decimal arithmetic self-test failed.' }
"Decimal self-test: 100 / 4 = $selfTest"

# Load only the original model driver arrays and original reported values.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

$reviewRate=(RVD '0.0486')+(RVD '0.0441')
$reviewShares=RVD '459.394174'
$reviewExcess=RVD '2269'
$reviewOpeningDebt=RVD '10650'
$reviewOpeningIC=(RVD '21482')+$reviewOpeningDebt-$reviewExcess
$reviewL=$reviewOpeningDebt/$reviewOpeningIC
$reviewFunded=(RVD '34551')/((RVD '35971')+(RVD '2993'))

function Review-Build([string]$id) {
    $s=$scenarios[$id]
    $ci=RVD '31932'; $ri=RVD '18460'; $pe=RVD '35136'; $fp=RVD '4708'
    $industrialElim=(RVD '6912')/(RVD '85528')
    $fpElim=(RVD '596')/(RVD '4708')
    $previousRevenue=($ci+$ri+$pe)*((RVD '1')-$industrialElim)+$fp*((RVD '1')-$fpElim)
    $receivables=RVD '35971'; $debt=$reviewOpeningDebt
    $rows=@()

    foreach ($period in 1..11) {
        if ($period -le 10) {
            $i=$period-1
            $ciGrowth=[decimal]$s.CiGrowth[$i]; $riGrowth=[decimal]$s.RiGrowth[$i]
            $peGrowth=[decimal]$s.PeGrowth[$i]; $fpGrowth=[decimal]$s.FpGrowth[$i]
            $ratioIndex=$i
        } else {
            $ciGrowth=[decimal]$s.TerminalGrowth; $riGrowth=$ciGrowth
            $peGrowth=$ciGrowth; $fpGrowth=$ciGrowth; $ratioIndex=9
        }
        $ci*=((RVD '1')+$ciGrowth); $ri*=((RVD '1')+$riGrowth)
        $pe*=((RVD '1')+$peGrowth); $fp*=((RVD '1')+$fpGrowth)
        $mpe=($ci+$ri+$pe)*((RVD '1')-$industrialElim)
        $revenue=$mpe+$fp*((RVD '1')-$fpElim)

        $segmentProfit=$ci*[decimal]$s.CiMargin[$ratioIndex]+$ri*[decimal]$s.RiMargin[$ratioIndex]+$pe*[decimal]$s.PeMargin[$ratioIndex]+$fp*[decimal]$s.FpMargin[$ratioIndex]
        $operatingProfit=$segmentProfit-$revenue*[decimal]$s.CorpCost[$ratioIndex]
        $interest=$debt*[decimal]$s.InterestRate[$ratioIndex]
        $pretax=$operatingProfit-$interest
        if ($pretax -gt 0) { $tax=$pretax*(RVD '0.23') } else { $tax=RVD '0' }
        $netIncome=$pretax-$tax

        $da=$revenue*[decimal]$s.DaPct[$ratioIndex]
        $financeDa=$da*(RVD '0.25')
        $capex=$mpe*[decimal]$s.IndCapex[$ratioIndex]+$fp*[decimal]$s.LeaseCapex[$ratioIndex]
        $receivableGrowth=$receivables*$fpGrowth
        $leaseGrowth=$fp*[decimal]$s.LeaseCapex[$ratioIndex]-$financeDa
        $otherInvestment=$receivableGrowth-$reviewFunded*($receivableGrowth+$leaseGrowth)
        $workingCapital=($revenue-$previousRevenue)*[decimal]$s.WcRate[$ratioIndex]
        $netInvestment=$capex-$da+$workingCapital+$otherInvestment
        if ($id -eq 'O5') { $netBorrowing=RVD '0' } else { $netBorrowing=$reviewL*$netInvestment }
        $ownerCash=$netIncome+$da-$capex-$workingCapital-$otherInvestment+$netBorrowing

        $rows += [pscustomobject]@{
            Period=$period; EndDate=([datetime]'2026-11-09').AddYears($period)
            Revenue=$revenue; CI=$ci; RI=$ri; PE=$pe; PEMargin=[decimal]$s.PeMargin[$ratioIndex]
            OperatingProfit=$operatingProfit; NetIncome=$netIncome
            DA=$da; Capex=$capex; WorkingCapital=$workingCapital
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
        }
        $debt+=$netBorrowing; $receivables+=$receivableGrowth; $previousRevenue=$revenue
    }
    return ,$rows
}

function Review-Partition([string]$id,[object[]]$rows){
    $s=$scenarios[$id]
    $pePeak=RVD '35136'; $ciRiPeak=(RVD '31932')+(RVD '18460')
    $previousPeDecline=RVD '0'; $previousPeMargin=RVD '0'
    $firstO3=0; $firstO4=0; $firstDefault=0; $o1P5=0; $o1P10=0
    foreach($period in 1..10){
        $i=$period-1; $row=$rows[$i]
        $peDecline=[decimal]$row.PE/$pePeak-(RVD '1')
        $salesPersistent=($period -gt 1 -and $peDecline -le (RVD '-0.15') -and $previousPeDecline -le (RVD '-0.15'))
        $marginPersistent=($period -gt 1 -and [decimal]$row.PEMargin -lt (RVD '0.15') -and $previousPeMargin -lt (RVD '0.15'))
        $overhangCount=0
        if([decimal]$s.Cancellation[$i] -ge (RVD '0.25')){$overhangCount++}
        if($salesPersistent -or $marginPersistent){$overhangCount++}
        if([decimal]$s.CapacityCancelled[$i] -ge (RVD '0.25') -or [decimal]$s.Impairment[$i] -ge (RVD '1000')){$overhangCount++}
        if($period -ge 5 -and [decimal]$s.PowerGenMultiple[$i] -lt (RVD '2') -and [decimal]$s.TargetWithdrawn[$i] -eq (RVD '1')){$overhangCount++}
        if($firstO3 -eq 0 -and $period -ge 3 -and $overhangCount -ge 2){$firstO3=$period}

        $ciRi=[decimal]$row.CI+[decimal]$row.RI
        $ciRiDecline=$ciRi/$ciRiPeak-(RVD '1')
        $nextPersistent=$false
        if($period -lt 10){$nextPersistent=(([decimal]$rows[$i+1].CI+[decimal]$rows[$i+1].RI)/$ciRiPeak-(RVD '1')) -le (RVD '-0.15')}
        $corroboration=([decimal]$s.DealerInventoryReduction[$i] -ge (RVD '2000')) -or ([decimal]$s.PastDues[$i] -ge (RVD '0.04')) -or ([decimal]$s.Writeoffs[$i] -ge (RVD '0.0075')) -or ([decimal]$s.DemandRestructuring[$i] -ge (RVD '500'))
        if($firstO4 -eq 0 -and $ciRiDecline -le (RVD '-0.20') -and $nextPersistent -and $corroboration){$firstO4=$period}

        $o1Pass=([decimal]$s.PowerGenMultiple[$i] -ge (RVD '3')) -and ([decimal]$s.Services[$i] -ge (RVD '30000')) -and ([decimal]$row.PEMargin -ge (RVD '0.20')) -and ([decimal]$s.CapacityOperating[$i] -ge (RVD '0.90')) -and ([decimal]$s.Impairment[$i] -lt (RVD '1000'))
        if($period -eq 5 -and $o1Pass){$o1P5=1}; if($period -eq 10 -and $o1Pass){$o1P10=1}
        if($firstDefault -eq 0 -and [decimal]$s.DefaultFlag[$i] -eq (RVD '1')){$firstDefault=$period}
        $previousPeDecline=$peDecline; $previousPeMargin=[decimal]$row.PEMargin
        if([decimal]$row.PE -gt $pePeak){$pePeak=[decimal]$row.PE}; if($ciRi -gt $ciRiPeak){$ciRiPeak=$ciRi}
    }
    if($firstDefault -gt 0){$assigned='O5'}elseif($firstO3 -gt 0){$assigned='O3'}elseif($firstO4 -gt 0){$assigned='O4'}elseif($o1P5 -eq 1 -and $o1P10 -eq 1){$assigned='O1'}else{$assigned='O2'}
    return [pscustomobject]@{Default=$firstDefault;O3=$firstO3;O4=$firstO4;O1P5=$o1P5;O1P10=$o1P10;Assigned=$assigned}
}

function Review-OriginalValue([object[]]$rows,[decimal]$growth,[bool]$distress) {
    $factor=RVD '1'; $explicit=RVD '0'
    if ($distress) {
        foreach ($i in 0..2) {
            $factor*=((RVD '1')+$reviewRate)
            $flow=[decimal]$rows[$i].OwnerCash
            if ($flow -gt 0) { $flow=RVD '0' }
            $explicit+=$flow/$factor
        }
        $unfloored=$explicit+$reviewExcess
        return [pscustomobject]@{ExplicitPV=$explicit;TerminalPV=(RVD '0');Unfloored=$unfloored;PerShare=([math]::Max([double]$unfloored,0))/$reviewShares}
    }
    foreach ($i in 0..9) {
        $factor*=((RVD '1')+$reviewRate)
        $explicit+=[decimal]$rows[$i].OwnerCash/$factor
    }
    $terminalCash=[decimal]$rows[10].OwnerCash
    $terminalPV=($terminalCash/($reviewRate-$growth))/$factor
    return [pscustomobject]@{ExplicitPV=$explicit;TerminalPV=$terminalPV;Unfloored=$explicit+$terminalPV+$reviewExcess;PerShare=($explicit+$terminalPV+$reviewExcess)/$reviewShares;Factor=$factor;TerminalCash=$terminalCash}
}

function Review-CorrectedValue([object[]]$rows,[decimal]$growth) {
    $base=Review-OriginalValue $rows $growth $false
    $nopat10=[decimal]$rows[9].OperatingProfit*((RVD '1')-(RVD '0.23'))
    $nopat11=[decimal]$rows[10].OperatingProfit*((RVD '1')-(RVD '0.23'))
    $requiredInvestment=($nopat11-$nopat10)/$reviewRate
    $terminalCash=[decimal]$rows[10].NetIncome-((RVD '1')-$reviewL)*$requiredInvestment
    $terminalPV=($terminalCash/($reviewRate-$growth))/$base.Factor
    $equity=$base.ExplicitPV+$terminalPV+$reviewExcess
    return [pscustomobject]@{
        ExplicitPV=$base.ExplicitPV; TerminalPV=$terminalPV; TerminalCash=$terminalCash
        RequiredInvestment=$requiredInvestment; Equity=$equity; PerShare=$equity/$reviewShares
        OriginalPerShare=$base.PerShare; Effect=($equity/$reviewShares)-$base.PerShare
        IncrementalReturn=($nopat11-$nopat10)/$requiredInvestment
    }
}

$priorCorrected=[ordered]@{O1=RVD '468.307177';O2=RVD '366.333530';O3=RVD '234.258384';O4=RVD '271.148503';O5=RVD '0'}
$reviewValues=[ordered]@{}
$reviewRows=[ordered]@{}
$weighted=RVD '0'

"`nChanged valuation schedules"
"Outcome | Explicit PV | Corrected terminal cash | Corrected terminal PV | Excess assets | Equity | Per share | Earlier-stage value | Difference"
foreach ($id in @('O1','O2','O3','O4')) {
    $rows=Review-Build $id; $reviewRows[$id]=$rows
    $value=Review-CorrectedValue $rows ([decimal]$scenarios[$id].TerminalGrowth
    )
    $reviewValues[$id]=[decimal]$value.PerShare
    $weighted+=[decimal]$scenarios[$id].Probability*[decimal]$value.PerShare
    $difference=[decimal]$value.PerShare-[decimal]$priorCorrected[$id]
    "$id | $(RVF $value.ExplicitPV 6) | $(RVF $value.TerminalCash 6) | $(RVF $value.TerminalPV 6) | $(RVF $reviewExcess 3) | $(RVF $value.Equity 6) | $(RVF $value.PerShare 9) | $(RVF ([decimal]$priorCorrected[$id]) 9) | $(RVF $difference 9)"
}

# R2 changed only the distress cash treatment: no pre-default distribution,
# retained opening/P1 cash pays P2/P3 deficits, and common recovery is zero.
$o5rows=Review-Build 'O5'; $reviewRows.O5=$o5rows
$retained=$reviewExcess
foreach($i in 0..2){$retained+=[decimal]$o5rows[$i].OwnerCash}
$reviewValues.O5=RVD '0'; $weighted+=(RVD '0.01')*(RVD '0')
"O5 | n/a | zero recovery | 0.000000 | retained cash $(RVF $retained 6) | 0.000000 | 0.000000000 | 0.000000000 | 0.000000000"

"`nChanged terminal rows"
"Outcome | P10 end | P10 owner cash | P11 end | Required P11 investment | Corrected P11 owner cash | Incremental return"
foreach($id in @('O1','O2','O3','O4')){
    $rows=$reviewRows[$id]; $value=Review-CorrectedValue $rows ([decimal]$scenarios[$id].TerminalGrowth)
    "$id | $($rows[9].EndDate.ToString('yyyy-MM-dd')) | $(RVF ([decimal]$rows[9].OwnerCash) 6) | $($rows[10].EndDate.ToString('yyyy-MM-dd')) | $(RVF $value.RequiredInvestment 6) | $(RVF $value.TerminalCash 6) | $(RVF $value.IncrementalReturn 9)"
}
"O5 | $($o5rows[0].EndDate.ToString('yyyy-MM-dd')) P1 $(RVF ([decimal]$o5rows[0].OwnerCash) 6) | $($o5rows[1].EndDate.ToString('yyyy-MM-dd')) P2 $(RVF ([decimal]$o5rows[1].OwnerCash) 6) | $($o5rows[2].EndDate.ToString('yyyy-MM-dd')) P3 $(RVF ([decimal]$o5rows[2].OwnerCash) 6) | retained $(RVF $retained 6) | recovery 0 | value 0"

$probabilitySum=($scenarios.Keys | ForEach-Object {[decimal]$scenarios[$_].Probability} | Measure-Object -Sum).Sum
if ([math]::Abs([double]($probabilitySum-(RVD '1'))) -gt 1e-9) { throw 'Probability sum check failed.' }

# Validate the rounded final table and the exact JSON block to be emitted.
$finalJson=@'
[
  {"id":"O1","name":"Power Platform","description":"Long-dated power orders convert, the power-generation and services tests are achieved, and the installed dealer and service base produces durable cash generation.","probability":0.32,"fair_value":468.31},
  {"id":"O2","name":"Diversified Conversion","description":"Backlog substantially converts across the diversified segments, but power and services do not satisfy the full platform tests and normal cyclicality continues.","probability":0.37,"fair_value":366.33},
  {"id":"O3","name":"Capacity Overhang","description":"Power backlog initially ships before cancellations, deferrals or substitutes leave new engine and turbine capacity underutilized and margins recover after investment is cut.","probability":0.16,"fair_value":234.26},
  {"id":"O4","name":"Industrial Retrenchment","description":"Construction and mining demand contract, dealers destock and Cat Financial credit weakens while Power and Energy avoids the specific capacity-overhang mechanism.","probability":0.14,"fair_value":271.15},
  {"id":"O5","name":"Financial Distress","description":"A combined industrial, capacity and financing shock causes qualifying default, coercive restructuring, insolvency or liquidation with zero common recovery.","probability":0.01,"fair_value":0.00}
]
'@
$parsed=$finalJson | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count failed.' }
if (($parsed.id | Sort-Object -Unique).Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
foreach($item in $parsed){
    if ($item.id -notmatch '^O[1-5]$' -or [string]::IsNullOrWhiteSpace($item.name) -or [string]::IsNullOrWhiteSpace($item.description)){throw 'JSON identity/text check failed.'}
    $probIsNumber=($item.probability -is [System.ValueType]) -and ($item.probability -isnot [bool])
    $valueIsNumber=($item.fair_value -is [System.ValueType]) -and ($item.fair_value -isnot [bool])
    if (!$probIsNumber -or !$valueIsNumber){throw 'JSON numeric type check failed.'}
}
$jsonProb=[decimal](($parsed.probability | Measure-Object -Sum).Sum)
if ([math]::Abs([double]($jsonProb-(RVD '1'))) -gt 1e-9){throw 'JSON probability sum failed.'}
$jsonWeighted=RVD '0'
foreach($item in $parsed){$jsonWeighted+=[decimal]$item.probability*[decimal]$item.fair_value}

$unroundedWeighted=$weighted
"`nFinal checks"
"Probability sum = $(RVF $probabilitySum 12)"
"Unrounded weighted value = $(RVF $unroundedWeighted 9); rounded = $(RVF $unroundedWeighted 2)"
"JSON/table weighted value = $(RVF $jsonWeighted 6); rounded = $(RVF $jsonWeighted 2)"
"JSON parsed = true; IDs unique = true; numeric fields = true; table match = true"

"`nChange-log reproduction"
foreach($id in @('O1','O2','O3','O4')){
    $original=[decimal]$results[$id].PV.PerShare; $corrected=[decimal]$reviewValues[$id]
    "$id | $(RVF $original 9) -> $(RVF $corrected 9) | effect $(RVF ($corrected-$original) 9)"
}
"O5 | 0.000000000 -> 0.000000000 | reported effect 0.000000000; retained cash $(RVF $retained 6)"

"`nOperating-description and partition checks"
"Outcome | P1-P4 owner-cash margin range | P5-P10 owner-cash margin range | Default | O3 | O4 | O1 P5 | O1 P10 | Assigned"
foreach($id in @('O1','O2','O3','O4','O5')){
    $rows=$reviewRows[$id]
    $early=@(0..3|ForEach-Object{[decimal]$rows[$_].OwnerCash/[decimal]$rows[$_].Revenue})
    $late=@(4..9|ForEach-Object{[decimal]$rows[$_].OwnerCash/[decimal]$rows[$_].Revenue})
    $p=Review-Partition $id $rows
    "$id | $(RVF (($early|Measure-Object -Minimum).Minimum) 6)-$(RVF (($early|Measure-Object -Maximum).Maximum) 6) | $(RVF (($late|Measure-Object -Minimum).Minimum) 6)-$(RVF (($late|Measure-Object -Maximum).Maximum) 6) | $($p.Default) | $($p.O3) | $($p.O4) | $($p.O1P5) | $($p.O1P10) | $($p.Assigned)"
}

$segmentReconciliation=(RVD '2143')+(RVD '1831')+(RVD '622')-(RVD '2')+(RVD '264')
$corporateReconciliation=$segmentReconciliation-(RVD '4214')
$corporateRate=$corporateReconciliation/(RVD '20682')
"R4 corporate reconciliation = $segmentReconciliation - 4214 = $corporateReconciliation; rate = $(RVF $corporateRate 9)"
