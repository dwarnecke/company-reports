# MSCI review-stage independent recomputation of all Refute-changed outcomes.
# USD millions except per-share values. The final table/JSON values are cents.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load only the recorded driver register and earlier results. The functions below
# independently rebuild schedules, terminal cash and values.
. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

$known = (D '9') / (D '4')
if ($known -ne (D '2.25')) { throw 'Decimal arithmetic test failed.' }

function Rebuild-ReviewSchedule($s, [bool]$spliceP1) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = @{}
    foreach ($segment in $segmentBase.Keys) { $priorRevenue[$segment] = [decimal]$segmentBase[$segment] }
    $openingCapital = $openingIC
    $openingDebtBalance = $openingDebt

    for ($period=0; $period -lt 10; $period++) {
        $segmentRevenue = @{}
        $revenue = D '0'; $ebitda = D '0'; $annualNextRevenue = D '0'
        foreach ($segment in $segmentBase.Keys) {
            $growth = [decimal]$s.Growth[$segment][$period]
            if ($period -eq 0) {
                $annual = [decimal]$segmentBase[$segment] * ((D '1')+$growth)
                $segmentRevenue[$segment] = [decimal]$segmentBase[$segment]*$stubDays/$days + $annual*$nextDays/$days
                $annualNextRevenue += $annual
            } else {
                $segmentRevenue[$segment] = [decimal]$priorRevenue[$segment] * ((D '1')+$growth)
            }
            $revenue += [decimal]$segmentRevenue[$segment]
            $ebitda += [decimal]$segmentRevenue[$segment] * [decimal]$s.Margin[$segment][$period]
        }

        $da = $revenue * [decimal]$s.DA[$period]
        $property = $revenue * [decimal]$s.Property[$period]
        $software = $revenue * [decimal]$s.Software[$period]
        if ($spliceP1 -and $period -eq 0) {
            $da = $stubDA + $annualNextRevenue*[decimal]$s.DA[0]*$nextDays/$days
            $property = $stubCapex*$stubPropertyShare + $annualNextRevenue*[decimal]$s.Property[0]*$nextDays/$days
            $software = $stubCapex*((D '1')-$stubPropertyShare) + $annualNextRevenue*[decimal]$s.Software[0]*$nextDays/$days
        }

        $netInvestment = $property+$software-$da
        $financingShare = if ($s.ID -eq 'O5' -and $period -ge 3) { D '0' } else { $L }
        $netBorrowing = $financingShare*$netInvestment
        $endingDebt = $openingDebtBalance+$netBorrowing
        $interest = $openingDebtBalance*$interestRates[$period]
        $ebit = $ebitda-$da
        $pretax = $ebit-$interest
        $tax = if ($pretax -gt (D '0')) { $pretax*[decimal]$s.Tax[$period] } else { D '0' }
        $netIncome = $pretax-$tax
        $ownerCash = $netIncome+$da-$property-$software+$netBorrowing
        $endingCapital = $openingCapital+$netInvestment

        $rows.Add([pscustomobject]@{
            Period=$period+1; End=$periodEnds[$period]
            IndexRevenue=[decimal]$segmentRevenue.Index; AnalyticsRevenue=[decimal]$segmentRevenue.Analytics
            SCRevenue=[decimal]$segmentRevenue.SC; PrivateRevenue=[decimal]$segmentRevenue.Private
            Revenue=$revenue; EBITDA=$ebitda; DA=$da; EBIT=$ebit; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            Property=$property; Software=$software; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OpeningCapital=$openingCapital; EndingCapital=$endingCapital
            OpeningDebt=$openingDebtBalance; EndingDebt=$endingDebt; OperatingEquity=$endingCapital-$endingDebt
        })
        foreach ($segment in $segmentBase.Keys) { $priorRevenue[$segment] = [decimal]$segmentRevenue[$segment] }
        $openingCapital=$endingCapital; $openingDebtBalance=$endingDebt
    }
    $rows
}

function Rebuild-ReviewTerminal($s, $schedule, [bool]$sustainableO4) {
    if ($s.ID -eq 'O5') { return $null }
    $last = $schedule[9]
    $revenue = [decimal]$last.Revenue*((D '1')+[decimal]$s.G)
    $ebitda = D '0'
    foreach ($segment in $segmentBase.Keys) {
        $ebitda += [decimal]$last.("${segment}Revenue")*((D '1')+[decimal]$s.G)*[decimal]$s.Margin[$segment][9]
    }
    $property=$revenue*[decimal]$s.Property[9]
    $software=$revenue*[decimal]$s.Software[9]
    $da=$revenue*[decimal]$s.DA[9]
    $netInvestment=$property+$software-$da
    if ($sustainableO4 -and $s.ID -eq 'O4') {
        $netInvestment=[decimal]$s.G*[decimal]$last.EndingCapital
        $da=$property+$software-$netInvestment
    }
    $netBorrowing=$L*$netInvestment
    $interest=[decimal]$last.EndingDebt*$terminalInterestRate
    $ebit=$ebitda-$da
    $pretax=$ebit-$interest
    $tax=if($pretax -gt (D '0')){$pretax*[decimal]$s.Tax[9]}else{D '0'}
    $netIncome=$pretax-$tax
    $ownerCash=$netIncome+$da-$property-$software+$netBorrowing
    [pscustomobject]@{Revenue=$revenue;EBITDA=$ebitda;DA=$da;EBIT=$ebit;Interest=$interest;Tax=$tax;NetIncome=$netIncome;Property=$property;Software=$software;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;EndCapital=[decimal]$last.EndingCapital+$netInvestment}
}

function Rebuild-ReviewValue($s, $schedule, $terminal) {
    $factor=D '1';$pvCash=D '0'
    $periodCount=if($s.ID -eq 'O5'){3}else{10}
    for($period=0;$period -lt $periodCount;$period++){
        $factor*=((D '1')+$r)
        $pvCash+=[decimal]$schedule[$period].OwnerCash/$factor
    }
    $terminalValue=D '0';$pvTerminal=D '0'
    if($s.ID -ne 'O5'){
        $terminalValue=[decimal]$terminal.OwnerCash/($r-[decimal]$s.G)
        $pvTerminal=$terminalValue/$factor
    }
    $perShare=($pvCash+$pvTerminal+$excessAssets)/$shares
    if($perShare -lt (D '0')){$perShare=D '0'}
    [pscustomobject]@{PVCash=$pvCash;TerminalValue=$terminalValue;PVTerminal=$pvTerminal;PerShare=$perShare}
}

function Run-ReviewCase($s,[bool]$spliceP1,[bool]$sustainableO4){
    $schedule=Rebuild-ReviewSchedule $s $spliceP1
    $terminal=Rebuild-ReviewTerminal $s $schedule $sustainableO4
    $value=Rebuild-ReviewValue $s $schedule $terminal
    [pscustomobject]@{Schedule=$schedule;Terminal=$terminal;Value=$value}
}

$review=@{};$probabilitySum=D '0';$weightedUnrounded=D '0';$weightedOriginal=D '0';$weightedP1Only=D '0'
$maxValueDifference=D '0';$maxScheduleIdentityError=D '0'
foreach($s in $scenarios){
    $original=Run-ReviewCase $s $false $false
    $p1Only=Run-ReviewCase $s $true $false
    $corrected=Run-ReviewCase $s $true $true
    $review[$s.ID]=[pscustomobject]@{Original=$original;P1Only=$p1Only;Corrected=$corrected}
    $probabilitySum+=[decimal]$s.Probability
    $weightedOriginal+=[decimal]$s.Probability*[decimal]$original.Value.PerShare
    $weightedP1Only+=[decimal]$s.Probability*[decimal]$p1Only.Value.PerShare
    $weightedUnrounded+=[decimal]$s.Probability*[decimal]$corrected.Value.PerShare
    $difference=[math]::Abs([decimal]($corrected.Value.PerShare-$audit[$s.ID].Corrected.Value.PerShare))
    if($difference -gt $maxValueDifference){$maxValueDifference=$difference}
    foreach($row in $corrected.Schedule){
        $segmentError=[math]::Abs([decimal]($row.Revenue-($row.IndexRevenue+$row.AnalyticsRevenue+$row.SCRevenue+$row.PrivateRevenue)))
        $bridgeError=[math]::Abs([decimal]($row.OwnerCash-($row.NetIncome+$row.DA-$row.Property-$row.Software+$row.NetBorrowing)))
        $capitalError=[math]::Abs([decimal]($row.EndingCapital-($row.OpeningCapital+$row.NetInvestment)))
        $balanceError=[math]::Abs([decimal]($row.EndingCapital-($row.EndingDebt+$row.OperatingEquity)))
        foreach($error in @($segmentError,$bridgeError,$capitalError,$balanceError)){if($error -gt $maxScheduleIdentityError){$maxScheduleIdentityError=$error}}
    }
}
if([math]::Abs([decimal]($probabilitySum-(D '1'))) -gt (D '0.000000001')){throw "Probability sum failed: $probabilitySum"}

$finalCents=[ordered]@{O1=D '487.49';O2=D '358.44';O3=D '214.73';O4=D '135.60';O5=D '55.11'}
$weightedFromFinalCents=D '0'
foreach($s in $scenarios){$weightedFromFinalCents+=[decimal]$s.Probability*[decimal]$finalCents[$s.ID]}

$json=@'
[
  {"name": "Integrated Platform", "probability": 0.24, "fair_value": 487.49},
  {"name": "Index Compounding", "probability": 0.50, "fair_value": 358.44},
  {"name": "Workflow Squeeze", "probability": 0.20, "fair_value": 214.73},
  {"name": "Benchmark Break", "probability": 0.05, "fair_value": 135.60},
  {"name": "Capital Distress", "probability": 0.01, "fair_value": 55.11}
]
'@
$parsed=$json|ConvertFrom-Json
if($parsed.Count -ne 5){throw 'JSON outcome count failed.'}
$expectedKeys=@('fair_value','name','probability')
$jsonProbabilitySum=D '0'
for($i=0;$i -lt $parsed.Count;$i++){
    $keys=@($parsed[$i].PSObject.Properties.Name|Sort-Object)
    if(($keys -join ',') -ne ($expectedKeys -join ',')){throw "JSON keys failed for row $i"}
    $jsonProbabilitySum += [decimal]$parsed[$i].probability
    $s=$scenarios[$i]
    if($parsed[$i].name -ne $s.Name){throw "JSON name failed for $($s.ID)"}
    if([decimal]$parsed[$i].probability -ne [decimal]$s.Probability){throw "JSON probability failed for $($s.ID)"}
    if([decimal]$parsed[$i].fair_value -ne [decimal]$finalCents[$s.ID]){throw "JSON fair value failed for $($s.ID)"}
}
if($jsonProbabilitySum -ne (D '1')){throw 'JSON probability sum failed.'}

"DECIMAL TEST|9/4=$(F $known 2)"
"CHECKS|Probability=$(F $probabilitySum 9)|MaxValueDifference=$(F $maxValueDifference 12)|MaxScheduleIdentityError=$(F $maxScheduleIdentityError 12)|JSONRows=$($parsed.Count)|JSONProbability=$(F $jsonProbabilitySum 9)"
"WEIGHTED|UnroundedDrivers=$(F $weightedUnrounded 9)|Rounded=$(F $weightedUnrounded 2)|FinalCentInputs=$(F $weightedFromFinalCents 4)|Rounded=$(F $weightedFromFinalCents 2)"

"`nINDEPENDENT VALUES"
"ID|EarlierCorrected|ReviewRecomputed|Difference|FinalCents"
foreach($s in $scenarios){$earlier=$audit[$s.ID].Corrected.Value.PerShare;$now=$review[$s.ID].Corrected.Value.PerShare;"$($s.ID)|$(F $earlier 9)|$(F $now 9)|$(F ($now-$earlier) 12)|$(F $finalCents[$s.ID] 2)"}

"`nR1 AND R2 EFFECTS"
"R1 weighted|$(F $weightedOriginal 9)->$(F $weightedP1Only 9)|Effect=$(F ($weightedP1Only-$weightedOriginal) 9)"
"R2 weighted|$(F $weightedP1Only 9)->$(F $weightedUnrounded 9)|Effect=$(F ($weightedUnrounded-$weightedP1Only) 9)"
foreach($s in $scenarios){$r1=$review[$s.ID].P1Only.Value.PerShare-$review[$s.ID].Original.Value.PerShare;"R1 $($s.ID)|$(F $review[$s.ID].Original.Value.PerShare 9)->$(F $review[$s.ID].P1Only.Value.PerShare 9)|Effect=$(F $r1 9)"}
$r2O4=$review.O4.Corrected.Value.PerShare-$review.O4.P1Only.Value.PerShare
"R2 O4|$(F $review.O4.P1Only.Value.PerShare 9)->$(F $review.O4.Corrected.Value.PerShare 9)|Effect=$(F $r2O4 9)"

"`nCHANGED P1 SCHEDULES"
"ID|End|Revenue|OperatingMargin|DA|Property|Software|NetIncome|NetBorrowing|OwnerCash"
foreach($s in $scenarios){$x=$review[$s.ID].Corrected.Schedule[0];"$($s.ID)|$($x.End)|$(F $x.Revenue 6)|$(P (($x.EBITDA-$x.DA)/$x.Revenue) 6)%|$(F $x.DA 6)|$(F $x.Property 6)|$(F $x.Software 6)|$(F $x.NetIncome 6)|$(F $x.NetBorrowing 6)|$(F $x.OwnerCash 6)"}

"`nCHANGED O4 TERMINAL"
$t=$review.O4.Corrected.Terminal
"Revenue|EBITDA|DA|EBIT|Interest|Tax|NetIncome|Property|Software|NetInvestment|NetBorrowing|OwnerCash|TerminalValue|PVTerminal"
"$(F $t.Revenue 6)|$(F $t.EBITDA 6)|$(F $t.DA 6)|$(F $t.EBIT 6)|$(F $t.Interest 6)|$(F $t.Tax 6)|$(F $t.NetIncome 6)|$(F $t.Property 6)|$(F $t.Software 6)|$(F $t.NetInvestment 6)|$(F $t.NetBorrowing 6)|$(F $t.OwnerCash 6)|$(F $review.O4.Corrected.Value.TerminalValue 6)|$(F $review.O4.Corrected.Value.PVTerminal 6)"

"`nVALIDATED JSON"
$json
