$ErrorActionPreference = 'Stop'

# Only import input declarations (source anchors and case drivers), not the prior engines.
$source = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '04-refute-valuation.ps1')
$driverEnd = $source.IndexOf('function Sum-Decimal', [StringComparison]::Ordinal)
if ($driverEnd -lt 0) { throw 'Refute driver block not found.' }
. ([scriptblock]::Create($source.Substring(0,$driverEnd)))
$previousOutcomePath = Join-Path $PSScriptRoot '..\05-compare.md'
$refuteReportPath = Join-Path $PSScriptRoot '..\04-refute.md'
$modelReportPath = Join-Path $PSScriptRoot '..\03-model.md'
$weighReportPath = Join-Path $PSScriptRoot '..\02-weigh.md'
$printedJson = @'
[
  {"name": "Incumbent Continuity", "probability": 0.55, "fair_value": 267.83},
  {"name": "Integrated Wins", "probability": 0.20, "fair_value": 444.76},
  {"name": "Franchise Erosion", "probability": 0.15, "fair_value": 156.92},
  {"name": "Restricted Access", "probability": 0.09, "fair_value": 183.32},
  {"name": "Financial Distress", "probability": 0.01, "fair_value": 0.00}
]
'@
$eTiming = 2
$eRecovery = @{ Cash=1500d; AR=0.55d; Inventory=0.25d; PPE=0.35d; Other=0.18d; CustomerClaim=0.75d; Administration=650d }

function Sum-Review($entries) {
    $total = 0d
    foreach ($entry in $entries) { $total += [decimal]$entry }
    return $total
}
function Assert-Review([decimal]$actual,[decimal]$expected,[decimal]$tolerance,[string]$label) {
    $difference=$actual-$expected
    if ($difference -gt $tolerance -or $difference -lt -$tolerance) {
        throw ('{0} failed: expected {1}, calculated {2}' -f $label,$expected,$actual)
    }
}
function Discount-Factors([decimal]$rate,[int]$years) {
    $factor=1d
    return @(for ($year=0; $year -le $years; $year++) { $factor; $factor*=1d+$rate })
}
function Parse-DriverRow([string]$record,[decimal]$scale) {
    return @(foreach($part in $record.Split(',')){
        [decimal]::Parse($part,[cultureinfo]::InvariantCulture)*$scale
    })
}
function Format-Review([string]$key,$fields) {
    $items = foreach ($field in $fields) {
        if ($field -is [decimal]) { '{0:F6}' -f $field } else { $field }
    }
    Write-Output ($key + '|' + ($items -join '|'))
}

Assert-Review (121d/(Discount-Factors 0.1d 2)[2]) 100d 0d 'known decimal discount'
Assert-Review $r 0.0934d 0d 'Treasury plus ERP'
Assert-Review (Sum-Review $baselineSegments) $close.Revenue 0d 'trailing sales'
$actualEbit=$close.Gross-$close.RD-$close.Sell-$close.GA-$close.Restructure-$close.Legal
Assert-Review $actualEbit 11087d 0d 'trailing EBIT'

$assetCash=$close.Cash+$close.STInv+$close.LTInv
$fixedAssets=$close.PPE+$close.Goodwill+$close.Technology
$otherAssets=$close.CurrentOther+$close.NoncurrentOther
$otherLiabilities=$close.TaxesPayable+$close.OtherLiab
$bookDebt=$close.DebtShort+$close.DebtLong
$faceDebt=$commercialPaper+(Sum-Review ($originalNotes | ForEach-Object {$_.Face}))
$faceAdjustment=$faceDebt-$bookDebt
$minCashRatio=$close.Required/$close.Revenue
$openingYearExcess=$assetCash-$close.Required-$dividend
$openingYearCapital=$close.BookEquity+$bookDebt-$openingYearExcess
$financingRatio=$bookDebt/$openingYearCapital
$startDays=[decimal]($cutoff-$fiscalYearEnd).Days
$q1Length=[decimal]($fy27Q1End-$fiscalYearEnd).Days
$startQ1=$startDays/$q1Length
$endQ1=[decimal]($cutoff.AddYears(1)-$fy27End).Days/[decimal]($fy28Q1End-$fy27End).Days
$q1Gross=0d
for ($i=0;$i -lt 3;$i++) { $q1Gross += $guide[$i]*$guideGross[$i] }
$q1Operating=$q1Gross-(Sum-Review $guideCosts)

$opening = @{
    AR=$close.AR+$startQ1*$guideMoves[0]
    Stock=$close.Stock+$startQ1*$guideMoves[1]
    AP=$close.AP-$dividend+$startQ1*$guideMoves[2]
    Contracts=$close.Advances+$startQ1*$guideMoves[3]
    Cash=$close.Required+$startQ1*$guideMoves[4]
    Fixed=$fixedAssets+$startQ1*($guideCapex-$guideDA+$guideAcq)
}
$openingWorking=$opening.AR+$opening.Stock-$opening.AP-$opening.Contracts
$capitalAtCutoff=$opening.Fixed+$opening.Cash+$openingWorking+$otherAssets-$otherLiabilities
function Contractual-Interest([decimal]$principal,[decimal]$fundingRate,[datetime]$start,[datetime]$finish,[decimal]$yearLength) {
    $days=[decimal]($finish-$start).Days
    $proratedCouponPrincipal=0d
    $couponInterest=0d
    foreach($note in $originalNotes){
        if ($note.Maturity -le $start) { continue }
        $daysAtCoupon=$days
        if ($note.Maturity -lt $finish) { $daysAtCoupon=[decimal]($note.Maturity-$start).Days }
        $averageFace=$note.Face*$daysAtCoupon/$days
        $proratedCouponPrincipal+=$averageFace
        $couponInterest+=$averageFace*$note.Coupon
    }
    return ($couponInterest+($principal-$proratedCouponPrincipal)*$fundingRate)*$days/$yearLength
}
$correctedStubInterest=Contractual-Interest $faceDebt $stubCostOfDebt $fiscalYearEnd $cutoff 365d
$oldStubInterest=$bookDebt*$stubCostOfDebt*$startDays/365d
$oldExcess=$openingYearExcess+($q1Operating*$startQ1-$oldStubInterest)*(1d-$guideTax)-($capitalAtCutoff-$openingYearCapital)
$updatedExcess=$openingYearExcess+($q1Operating*$startQ1-$correctedStubInterest)*(1d-$guideTax)-($capitalAtCutoff-$openingYearCapital)
Assert-Review $openingYearCapital 20463.29d 0d 'opening invested capital'
Assert-Review $updatedExcess 12882.326231d 0.000001d 'excess asset bridge'
Format-Review 'OpeningInputs' @($r,$financingRatio,$faceDebt,$openingYearCapital,$oldStubInterest,$correctedStubInterest,$updatedExcess)

function Build-OperatingPath([string]$id) {
    $profile = foreach($a in $anchors[$id].Split(';')) { ,(Parse-DriverRow $a 0.01d) }
    $forecastQuarters = foreach($q in $quarters[$id].Split(';')) { ,(Parse-DriverRow $q 1d) }
    $forecastDrivers = foreach($d in $drivers[$id].Split(';')) { ,(Parse-DriverRow $d 0.01d) }
    $segments = [decimal[]]@(0d,0d,0d)
    $postGuidance = [decimal[]]@(0d,0d,0d)
    for($i=0;$i -lt 3;$i++){
        $postGuidance[$i]=$forecastQuarters[0][$i]+$forecastQuarters[1][$i]+$forecastQuarters[2][$i]+$forecastQuarters[3][$i]*$endQ1
        $segments[$i]=$guide[$i]*(1d-$startQ1)+$postGuidance[$i]
    }
    $earlyFraction = @(0d,0.55d,1d)
    $rows=@{}
    for($p=1;$p -le 10;$p++){
        if($p -gt 1){
            $moves=$forecastDrivers[$p-2]
            $segments[0]*=(1d+$moves[0])*(1d+$moves[1])
            $segments[1]*=(1d+$moves[2])*(1d+$moves[3])
            $segments[2]*=1d+$moves[4]
        }
        $ratio = @(for($i=0;$i -lt $profile[0].Count;$i++){
            if($p -le 3){$profile[0][$i]+$earlyFraction[$p-1]*($profile[1][$i]-$profile[0][$i])}
            else {$profile[1][$i]+([decimal]($p-3)/7d)*($profile[2][$i]-$profile[1][$i])}
        })
        $revenue=Sum-Review $segments
        $gross=0d
        for($i=0;$i -lt 3;$i++){$gross+=$segments[$i]*$ratio[$i]}
        $costPct=$ratio[3]+$ratio[4]+$ratio[5]
        $operating=$gross-$revenue*$costPct
        if($p -eq 1){
            $gross=$q1Gross*(1d-$startQ1)
            for($i=0;$i -lt 3;$i++){$gross+=$postGuidance[$i]*$ratio[$i]}
            $operating=$gross-(Sum-Review $guideCosts)*(1d-$startQ1)-(Sum-Review $postGuidance)*$costPct
        }
        $workingPct=$ratio[6]+$ratio[7]-$ratio[8]-$ratio[9]
        $rows[$p]=@{ Sales=$revenue; EBIT=$operating; AR=$ratio[6]; Inventory=$ratio[7]; AP=$ratio[8]; Contracts=$ratio[9]; WC=$workingPct; DA=$ratio[10]; Tax=$ratio[11] }
    }
    return @{ Rows=$rows; FirstPostSales=(Sum-Review $postGuidance) }
}

function Review-Case([string]$id,$path,[decimal]$discountRate,[bool]$legacyCoupons,[bool]$zeroBorrowing,[bool]$freeze) {
    $capexOne,$capexThree,$acquisitionRate,$loanRate,$perpetualGrowth,$originalRONIC=$caseConstants[$id]
    $terminalRONIC=$originalRONIC
    if($originalRONIC -eq $r){$terminalRONIC=$discountRate}
    $rows=$path.Rows
    $p10=$rows[10]
    $sales11=$p10.Sales*(1d+$perpetualGrowth)
    $baseNOPAT11=$p10.EBIT*(1d+$perpetualGrowth)*(1d-$p10.Tax)
    $baseInv11=$baseNOPAT11*$perpetualGrowth/$originalRONIC
    $baseGrossCapex=$p10.DA+($baseInv11-$acquisitionRate*$sales11-($p10.WC+$minCashRatio)*$p10.Sales*$perpetualGrowth)/$sales11
    $capital=$capitalAtCutoff
    $equity=$capital-$bookDebt
    $recordedDebt=$bookDebt
    $working=$openingWorking
    $operatingCash=$opening.Cash
    $netPlant=$opening.Fixed
    $residualOperating=$otherAssets-$otherLiabilities
    $pvOperating=0d
    $part=if($zeroBorrowing){0d}else{$financingRatio}
    $excess=if($legacyCoupons){$updatedExcess}else{$oldExcess}
    $discounts=Discount-Factors $discountRate 10
    $yearly=@{}
    for($p=1;$p -le 10;$p++){
        $row=$rows[$p]
        $anchor=$row
        $anchorPeriod=$p
        if($freeze -and $p -gt 3){$anchor=$rows[3];$anchorPeriod=3}
        $capexPct=$capexOne
        if($anchorPeriod -eq 2){$capexPct=0.45d*$capexOne+0.55d*$capexThree}
        if($anchorPeriod -ge 3){$capexPct=$capexThree+($baseGrossCapex-$capexThree)*([decimal]($anchorPeriod-3)/7d)}
        $revenue=$row.Sales
        $ebit=$anchor.EBIT/$anchor.Sales*$revenue
        $dep=$anchor.DA*$revenue
        $capex=$capexPct*$revenue
        $acq=$acquisitionRate*$revenue
        if($p -eq 1){
            $dep=$guideDA*(1d-$startQ1)+$anchor.DA*$path.FirstPostSales
            $capex=$guideCapex*(1d-$startQ1)+$capexPct*$path.FirstPostSales
            $acq=$guideAcq*(1d-$startQ1)+$acquisitionRate*$path.FirstPostSales
        }
        $endingWC=$revenue*$anchor.WC
        $endingCash=$revenue*$minCashRatio
        $netPlant+=$capex-$dep+$acq
        $residualOperating-=$refund[$p-1]
        $endingCapital=$netPlant+$residualOperating+$endingWC+$endingCash
        $investment=$endingCapital-$capital
        Assert-Review $investment ($capex-$dep+$endingWC-$working+$endingCash-$operatingCash+$acq-$refund[$p-1]) 0.000001d "$id P$p cash investment"
        $interest=$recordedDebt*$loanRate
        if($legacyCoupons){
            $from=$cutoff.AddYears($p-1)
            $to=$cutoff.AddYears($p)
            $interest=Contractual-Interest ($recordedDebt+$faceAdjustment) $loanRate $from $to ([decimal]($to-$from).Days)
        }
        $ni=($ebit-$interest)*(1d-$row.Tax)
        $borrowing=$investment*$part
        $owner=$ni-$investment+$borrowing
        $pv=$owner/$discounts[$p]
        $pvOperating+=$pv
        $recordedDebt+=$borrowing
        $equity+=$ni-$owner
        Assert-Review $endingCapital ($recordedDebt+$equity) 0.000001d "$id P$p balance sheet"
        $capital=$endingCapital
        $working=$endingWC
        $operatingCash=$endingCash
        $yearly[$p]=@{ Interest=$interest; NI=$ni; Owner=$owner; PV=$pv; EBIT=$ebit; NetInv=$investment; Capex=$capex }
    }
    $p11Operating=$yearly[10].EBIT*(1d+$perpetualGrowth)
    $terminalInvestment=$p11Operating*(1d-$p10.Tax)*$perpetualGrowth/$terminalRONIC
    $terminalPrincipal=$recordedDebt
    if($legacyCoupons){$terminalPrincipal+=$faceAdjustment}
    $terminalNI=($p11Operating-$terminalPrincipal*$loanRate)*(1d-$p10.Tax)
    $terminalOwner=$terminalNI-(1d-$part)*$terminalInvestment
    $pvTerminal=($terminalOwner/($discountRate-$perpetualGrowth))/$discounts[10]
    if($discountRate -eq $r -and -not $freeze) {
        Assert-Review $terminalInvestment $baseInv11 0.000001d "$id P11 investment"
    }
    $raw=($pvOperating+$pvTerminal+$excess)/$shares
    return @{ Value=$raw; Rows=$yearly; ExplicitPV=$pvOperating; TerminalPV=$pvTerminal; TerminalInvestment=$terminalInvestment }
}

function Read-ReportTable([string]$path) {
    $parsed=[ordered]@{}
    $weightValue=$null
    foreach($line in Get-Content -Encoding UTF8 -LiteralPath $path){
        if($line -match '^\|\s*(?<id>[A-E])\s*\|\s*(?<name>[^|]+?)\s*\|\s*(?<weight>[0-9.]+)\s*\|\s*\$(?<value>[0-9.]+)\s*\|\s*$'){
            $parsed[$Matches.id] = @{ Name=$Matches.name; Probability=[decimal]$Matches.weight; Fair=[decimal]$Matches.value }
        }
        if($line -match 'Probability-weighted fair value.*?\*\*\$(?<value>[0-9.]+)\*\*'){
            $weightValue=[decimal]$Matches.value
        }
    }
    return @{ Rows=$parsed; PrintedWeighted=$weightValue }
}
function Read-ChangeLog([string]$path,[string]$finding) {
    $parsed=@{}
    foreach($line in Get-Content -Encoding UTF8 -LiteralPath $path){
        if($line -match ('^\|\s*'+$finding+'\s*\|\s*(?<id>[A-E])\s*\|\s*(?<wp>[0-9.]+)[^0-9|]+(?<wn>[0-9.]+)\s*\|\s*\$(?<vp>[0-9.]+)[^0-9|]+\$(?<vn>[0-9.]+)[^|]*\|')){
            $parsed[$Matches.id]=@{ BeforeWeight=[decimal]$Matches.wp; AfterWeight=[decimal]$Matches.wn; BeforeValue=[decimal]$Matches.vp; AfterValue=[decimal]$Matches.vn }
        }
    }
    return $parsed
}

$comparison=Read-ReportTable $previousOutcomePath
$refuted=Read-ReportTable $refuteReportPath
$modeled=Read-ReportTable $modelReportPath
$beforeAfter=Read-ChangeLog $refuteReportPath 'R1'
$signpostLog=Read-ChangeLog $previousOutcomePath 'C6'
$printedCases=$comparison.Rows
$caseOrder=@('A','B','C','D','E')
if($printedCases.Count -ne 5 -or $beforeAfter.Count -ne 4 -or $signpostLog.Count -ne 4){throw 'Outcome or change-log count mismatch.'}

$reportedSnapshots=@{}
foreach($line in Get-Content -LiteralPath (Join-Path $PSScriptRoot '04-refute-checks.txt')){
    if($line.StartsWith('REVISEDYEAR|')){
        $fields=$line.Split('|')
        $reportedSnapshots[$fields[1]+'|'+$fields[2]]=$fields
    }
}
$roundedWeighted=0d
$fullWeighted=0d
$originalFullWeighted=0d
$sumProbabilities=0d
$checkedYears=0
foreach($id in $caseOrder){
    $caseRow=$printedCases[$id]
    if(!$caseRow.Name -or $caseRow.Probability -lt 0d -or $caseRow.Probability -gt 1d) {throw "$id is incomplete."}
    Assert-Review $caseRow.Probability $weights[$id] 0d "$id weigh probability"
    if($caseRow.Probability % 0.01d -ne 0d -or ($caseRow.Probability -ge 0.10d -and $caseRow.Probability % 0.05d -ne 0d)){
        throw "$id invalid probability step"
    }
    $sumProbabilities+=$caseRow.Probability
    $roundedWeighted+=$caseRow.Probability*$caseRow.Fair
    if($id -eq 'E'){
        $available=$eRecovery.Cash+$opening.AR*$eRecovery.AR+$opening.Stock*$eRecovery.Inventory+$close.PPE*$eRecovery.PPE+$otherAssets*$eRecovery.Other
        $claims=$faceDebt+$close.AP+$close.Advances*$eRecovery.CustomerClaim+$otherLiabilities+$eRecovery.Administration
        $raw=($available-$claims)/(Discount-Factors $r $eTiming)[$eTiming]/$shares
        if($raw -lt 0d){$floored=0d}else{$floored=$raw}
        Assert-Review ([decimal]::Round($floored,2)) $caseRow.Fair 0d 'E reported floor'
        $fullWeighted+=$caseRow.Probability*$floored
        $originalFullWeighted+=$caseRow.Probability*$floored
        Format-Review 'Recovery' @($id,$available,$claims,$raw,$floored)
        continue
    }
    $path=Build-OperatingPath $id
    $revised=Review-Case $id $path $r $true $false $false
    $before=Review-Case $id $path $r $false $false $false
    $lower=Review-Case $id $path ($r-0.01d) $true $false $false
    $upper=Review-Case $id $path ($r+0.01d) $true $false $false
    $noDebt=Review-Case $id $path $r $true $true $false
    $frozen=Review-Case $id $path $r $true $false $true
    $fullWeighted+=$caseRow.Probability*$revised.Value
    $originalFullWeighted+=$caseRow.Probability*$before.Value
    Assert-Review ([decimal]::Round($revised.Value,2)) $caseRow.Fair 0d "$id compare value"
    Assert-Review $refuted.Rows[$id].Fair $caseRow.Fair 0d "$id compare transfer"
    Assert-Review ([decimal]::Round($before.Value,2)) $modeled.Rows[$id].Fair 0d "$id original model value"
    foreach($log in @($beforeAfter[$id],$signpostLog[$id])){
        Assert-Review $log.BeforeWeight $caseRow.Probability 0d "$id change log before probability"
        Assert-Review $log.AfterWeight $caseRow.Probability 0d "$id change log after probability"
        Assert-Review $log.AfterValue $caseRow.Fair 0d "$id change log after value"
    }
    Assert-Review $beforeAfter[$id].BeforeValue $modeled.Rows[$id].Fair 0d "$id R1 original value"
    Assert-Review $signpostLog[$id].BeforeValue $refuted.Rows[$id].Fair 0d "$id C6 pre-change value"
    foreach($p in 1..10){
        $actual=$revised.Rows[$p]
        $expected=$reportedSnapshots["$id|$p"]
        Assert-Review $actual.Interest ([decimal]$expected[3]) 0.000001d "$id P$p corrected interest"
        Assert-Review $actual.NI ([decimal]$expected[4]) 0.000001d "$id P$p corrected net income"
        Assert-Review $actual.Owner ([decimal]$expected[5]) 0.000001d "$id P$p corrected owner cash"
        Assert-Review $actual.PV ([decimal]$expected[6]) 0.000001d "$id P$p corrected PV"
        $checkedYears++
    }
    Format-Review 'Case' @($id,$before.Value,$revised.Value,$revised.ExplicitPV,$revised.TerminalPV,$revised.TerminalInvestment,$lower.Value,$upper.Value,$noDebt.Value,$frozen.Value)
}
Assert-Review $sumProbabilities 1d 0.000000001d 'probability sum'
Assert-Review ([decimal]::Round(($fullWeighted-$originalFullWeighted),2)) 0.09d 0d 'R1 effect'
Assert-Review $checkedYears 40d 0d 'period checks'
$publishedTotal=[decimal]::Round($roundedWeighted,2)
Format-Review 'Totals' @($sumProbabilities,$originalFullWeighted,$fullWeighted,($fullWeighted-$originalFullWeighted),$roundedWeighted,$comparison.PrintedWeighted,$publishedTotal)

$jsonRows=ConvertFrom-Json -InputObject $printedJson
if(!$printedJson.TrimStart().StartsWith('[') -or !$printedJson.TrimEnd().EndsWith(']') -or $jsonRows.Count -ne $caseOrder.Count){throw 'JSON shape mismatch.'}
for($i=0;$i -lt $caseOrder.Count;$i++){
    $jsonRow=$jsonRows[$i]
    $names=@($jsonRow.PSObject.Properties.Name | Sort-Object)
    if(($names -join ',') -ne 'fair_value,name,probability'){throw 'JSON fields mismatch.'}
    $caseRow=$printedCases[$caseOrder[$i]]
    if($jsonRow.name -cne $caseRow.Name){throw 'JSON names mismatch.'}
    if($jsonRow.probability -is [string] -or $jsonRow.fair_value -is [string]){throw 'JSON numbers must be numeric.'}
    Assert-Review ([decimal]$jsonRow.probability) $caseRow.Probability 0d 'JSON probability'
    Assert-Review ([decimal]$jsonRow.fair_value) $caseRow.Fair 0d 'JSON fair value'
}
Write-Output 'JSON verified against all five printed rows.'
