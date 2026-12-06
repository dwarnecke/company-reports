param([switch]$Export)
$ErrorActionPreference = 'Stop'
# Import only published forecast assumptions, never the previous calculation module or schedules.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
function Dec($x) { [decimal]$x }
function SumD($xs) { $v=[decimal]0; foreach($x in $xs){$v += [decimal]$x}; $v }
function M2($x) { [decimal]::Round([decimal]$x,2) }
if ((Dec 100)/((1+(Dec .1))*(1+(Dec .1))) -ne ((Dec 10000)/(Dec 121))) { throw 'Known PV failed' }

# Primary-source reconstruction, USD bn. Q3 10-Q cover, balance sheet, notes 3,4,8,9,11;
# FY25 10-K and Q3 FY25 cash statements; December 1 8-K guidance; Treasury and NYU.
$controlRate = (Dec .0508)+(Dec .0462)
$rate = (Dec .0501)+(Dec .0462)
$shareBase = (Dec 2.407310266)+(Dec 2.4486)-(Dec 2.4096)
$reportedDebt = (Dec 8.852)+(Dec 35.799)
$marketCash = (Dec 16.910)+(Dec .318)
$opCash = Dec 3.276
$opCapital = (Dec 81.529)+$reportedDebt-($marketCash-$opCash)+(Dec 9)+(Dec .9)
$loanFraction = $reportedDebt/$opCapital
$forecastDate = [datetime]'2026-12-04'
$fiscal26End = [datetime]'2027-01-03'
$fiscal27End = [datetime]'2028-01-02'
$lastQuarterEnd = [datetime]'2026-09-27'
$closeDate = [datetime]'2027-07-04'
$stub = (Dec ($fiscal26End-$forecastDate).Days)/(Dec ($fiscal26End-$lastQuarterEnd).Days)
$yearFraction = (Dec ($forecastDate.AddYears(1)-$fiscal26End).Days)/(Dec ($fiscal27End-$fiscal26End).Days)
$postClose = (Dec ($forecastDate.AddYears(1)-$closeDate).Days)/(Dec ($forecastDate.AddYears(1)-$forecastDate).Days)
$remainingSales = (Dec 101.2)-(Dec 74.771)
$lastQRevenue = (Dec 94.193)-(Dec 69.629)
$lastQFree = (Dec 24.530)-(Dec 17.221)-((Dec 4.832)-(Dec 2.995))
$cashEarned = $lastQFree*$remainingSales/$lastQRevenue*(1-$stub)
$cashSpent = (Dec 1.709)*(Dec ($forecastDate-$lastQuarterEnd).Days)/(Dec 91)
$extraAsset = $marketCash+$cashEarned-$cashSpent-(Dec 2.407310266)*(Dec 1.34)-$opCash-(Dec .6)
$openingWorking = (Dec 18.987)+(Dec 15.377)+(Dec 4.759)-(Dec 9.317)-((Dec 12.255)-(Dec 4.5))-(Dec 18.936)-(Dec 4.121)+$opCash
[decimal]$openingPpe=24.104
[decimal]$openingRights=46.652
[decimal]$nonMovingCapital=$opCapital-$openingWorking-$openingPpe-$openingRights
[decimal]$terminalRate=.0275
$driver = @{}
foreach ($name in $policy.Keys) { $driver[$name]=Dec $policy[$name].Value }
$quarterSales = @{Pharma=(Dec 17.150); Device=$remainingSales-(Dec 17.150)-(Dec 2.400); Ortho=(Dec 2.400)}
$reportedQ3Group = @{ Pharma=(Dec 16.757); Device=(Dec 6.296); Ortho=(Dec 2.345) }
# Rounding in the issuer's disclosed items: the device group weights use the sum of disclosed franchises.
$reportedQ3Group.Device = SumD (($lines | Where-Object Group -eq 'Device').Q3)

function RebuildDemand($case) {
    $indices=@{}
    foreach($line in $lines){$indices[$line.ID]=@{Unit=[decimal]1; Price=[decimal]1}}
    for($year=0;$year -lt 10;$year++){
        $totalByGroup=@{Pharma=[decimal]0; Device=[decimal]0; Ortho=[decimal]0}
        [decimal]$inlineOrtho=0
        [decimal]$progress=$launchRamp[$year]
        [decimal]$cliff=$legacyLoss[$year]
        foreach($line in $lines){
            $key=$line.ID
            [decimal]$incUnits=$line.Volume[$year]
            if($year -ge 2){
                if($case.ID -eq 'C' -and $key -in @('OtherOncology','Neuro','OtherImmuno')){$incUnits -= Dec .023}
                if($case.ID -eq 'F' -and $key -in @('OtherOncology','Neuro','OtherImmuno')){$incUnits -= Dec .008}
                if($case.ID -eq 'F' -and $line.Group -eq 'Device'){$incUnits -= Dec .006}
            }
            $indices[$key].Unit *= 1+$incUnits
            $indices[$key].Price *= 1+(Dec $line.Price[$year])
            [decimal]$units=$indices[$key].Unit
            [decimal]$realization=$indices[$key].Price
            if($case.ID -eq 'I' -and $key -eq 'Dara'){
                $units *= 1-(Dec .78)*$cliff
                $realization *= 1-(Dec .18)*$cliff
            }
            if($case.ID -eq 'D' -and $line.Group -eq 'Pharma' -and $key -ne 'Stelara'){
                $units *= 1-(Dec .083)*$progress
                $realization *= 1-(Dec .105)*$progress
            }
            if($line.Group -ne 'Pharma'){$units *= Dec $utilizationShock[$year]}
            if($case.ID -eq 'E' -and $key -in @('EP','Surgery')){
                $loss=if($key -eq 'EP'){Dec .41}else{Dec .16}
                $units *= 1-$loss*$progress
                $realization *= 1-(Dec .083)*$progress
            }
            [decimal]$q4 = $quarterSales[$line.Group]*(Dec $line.Q3)/$reportedQ3Group[$line.Group]
            [decimal]$y26Std = (Dec ($fiscal27End-$fiscal26End).Days)/(Dec 371)*((Dec $line.YTD)+$q4)
            [decimal]$run = $y26Std*$units*$realization
            if($year -eq 0){
                if($key -eq 'Ortho'){
                    $inlineOrtho=$q4*$stub+$run*(Dec ($closeDate-$fiscal26End).Days)/(Dec ($fiscal27End-$fiscal26End).Days)
                }
                $run=$q4*$stub+$run*$yearFraction
            }
            $totalByGroup[$line.Group] += $run
        }
        [decimal]$revFromNew=(Dec $renewPatients[$year])*(Dec 40)*(1+(Dec $renewPriceFade[$year]))
        switch($case.ID){
            'B' {$revFromNew += (Dec $expandPatients[$year])*(Dec 48)}
            'C' {$revFromNew *= Dec .37}
            'D' {$revFromNew *= 1-(Dec .13)*$progress}
            'F' {$revFromNew *= 1-(Dec .10)*$progress}
        }
        [pscustomobject]@{Medicine=$totalByGroup.Pharma+$revFromNew; Devices=$totalByGroup.Device; Orthopaedics=$totalByGroup.Ortho; InlineOrtho=$inlineOrtho}
    }
}


# F1 switch initially restores the prior timing for the control. F2 switch adds the
# tax effect only to the identified $5.5bn ovarian settlement, if consummated.
function Price-Audit($case,$salesForecast,[decimal]$hurdle,[int]$revision,[bool]$borrow,[bool]$freeze){
    if($case.ID -eq 'H'){
        [decimal]$recovery=((Dec 38)+$extraAsset-$reportedDebt-(Dec 9.9)-(Dec 22))/$shareBase
        return [pscustomobject]@{Value=[math]::Max((Dec 0),$recovery); Unfloored=$recovery}
    }
    $separation=$case.ID -ne 'G'
    [decimal]$debtP=$reportedDebt
    [decimal]$debtO=0
    [decimal]$pp=$openingPpe
    [decimal]$intangible=$openingRights
    [decimal]$wcPrevious=$openingWorking
    [decimal]$equity=$opCapital-$reportedDebt
    [decimal]$pvOperating=0
    [decimal]$df=1
    [decimal]$borrowingShare=0
    if($borrow){$borrowingShare=$loanFraction}
    $auditRows=[Collections.Generic.List[object]]::new()
    for($j=0;$j -lt 10;$j++){
        $sales=$salesForecast[$j]
        [decimal]$ph=$sales.Medicine; [decimal]$md=$sales.Devices; [decimal]$ort=$sales.Orthopaedics
        $economicSales=$ph+$md+$ort
        [decimal]$parentSales=$economicSales
        if($separation){
            if($j -eq 0){$parentSales=$ph+$md+$sales.InlineOrtho}
            else{$parentSales=$ph+$md}
        }
        $ratioIdx=$j
        if($freeze -and $j -gt 4){$ratioIdx=4}
        [decimal]$yearProgress=$launchRamp[$j]
        [decimal]$operatingProgress=$launchRamp[$ratioIdx]
        $postYear = [math]::Max(0,$ratioIdx-3)
        [decimal]$costProgress=(Dec $postYear)/(Dec 6)
        [decimal]$pharmaCost=(Dec $cost.PharmaCOGS[$ratioIdx])+((Dec .296)-(Dec .303))*$costProgress
        [decimal]$rxMargin=1-$pharmaCost-(Dec $cost.PharmaSGA[$ratioIdx])-(Dec $cost.PharmaRD[$ratioIdx])+(Dec $case.MarginPh)*$operatingProgress
        [decimal]$deviceMargin=1-(Dec $cost.DeviceCOGS[$ratioIdx])-(Dec $cost.DeviceSGA[$ratioIdx])-(Dec $cost.DeviceRD[$ratioIdx])+(Dec $case.MarginDev)*$operatingProgress
        [decimal]$orthMargin=(Dec .193)-(Dec .025)*(1-$operatingProgress)
        [decimal]$opProfit=$ph*$rxMargin+$md*$deviceMargin+$ort*$orthMargin-$parentSales*(Dec $cost.CoreCorporate[$ratioIdx])
        [decimal]$parentLoanRate=$debtCost[$j]
        if($case.ID -eq 'C'){$parentLoanRate+=(Dec .005)*$yearProgress}
        if($case.ID -eq 'F'){$parentLoanRate+=(Dec .015)*$yearProgress}
        [decimal]$interest=$debtP*$parentLoanRate+$debtO*(Dec .055)
        if($revision -ge 1 -and $separation -and $j -eq 0){
            $interest += (Dec 4)*((Dec .055)-$parentLoanRate)*$postClose
        }
        [decimal]$taxFraction=(Dec .19)+(Dec .01)*$j/(Dec 9)
        [decimal]$pretax=$opProfit-$interest
        [decimal]$tax=$pretax*$taxFraction
        [decimal]$ni=$pretax-$tax
        [decimal]$capex=$ph*(Dec $cost.PharmaCapex[$ratioIdx])+$md*(Dec $cost.DeviceCapex[$ratioIdx])+$ort*(Dec $cost.OrthoCapex[$ratioIdx])
        [decimal]$dep=$economicSales*(Dec $cost.PropertyDA[$ratioIdx])
        [decimal]$amort=$economicSales*(Dec $cost.IntangibleDA[$ratioIdx])
        [decimal]$rights=$ph*((Dec .039)+(Dec .016)*$yearProgress)+($md+$ort)*(Dec .018)
        if($case.ID -eq 'B'){$rights+=$ph*(Dec .003)*$yearProgress}
        if($case.ID -eq 'F'){$rights*=1-(Dec .19)*$yearProgress}
        [decimal]$rebateRatio=(Dec .288)-(Dec .013)*$operatingProgress
        if($case.ID -eq 'D'){$rebateRatio+=(Dec .014)*$operatingProgress}
        [decimal]$wc=$ph*((Dec .205)+(Dec .105)-$rebateRatio)+($md+$ort)*((Dec .162)+(Dec .262))+$economicSales*((Dec .046)-(Dec .212)+(Dec $cost.MinCashRatio[$ratioIdx]))
        [decimal]$wci=$wc-$wcPrevious
        [decimal]$invest=$capex-$dep-$amort+$wci+$rights
        [decimal]$loan=$invest*$borrowingShare
        [decimal]$orthProceeds=0
        if($separation){
            if($j -eq 0){$debtP-=Dec 4;$debtO+=Dec 4}
            else{$orthProceeds=$loan*$ort/$economicSales}
        }
        $debtP+=$loan-$orthProceeds
        $debtO+=$orthProceeds
        $pp+=$capex-$dep
        $intangible+=$rights-$amort
        $wcPrevious=$wc
        [decimal]$capital=$nonMovingCapital+$pp+$intangible+$wc
        [decimal]$recurring=$ni-$invest+$loan
        $equity+=$ni-$recurring
        [decimal]$debtTotal=$debtP+$debtO
        if([math]::Abs($capital-$debtTotal-$equity) -gt (Dec .000000001)){throw "Balance fails $($case.ID) P$($j+1)"}
        [decimal]$legal=$baseLegal[$j]
        if($case.ID -eq 'F'){$legal=Dec $severeLegal[$j]}
        [decimal]$legalTaxCredit=0
        if($revision -ge 2 -and $case.ID -ne 'F' -and $j -lt 3){
            $legiblePayments=@(3,1.5,1)
            $legalTaxCredit=(Dec .22)*(Dec $legiblePayments[$j])
        }
        [decimal]$otherCash=$initialDealExtras[$j]
        if($separation){$otherCash+=Dec $spinCharge[$j]}
        [decimal]$ownerCash=$recurring-$legal-$otherCash+$legalTaxCredit
        $df*=1+$hurdle
        $pvOperating+=$ownerCash/$df
        $auditRows.Add([pscustomobject][ordered]@{
            ID=$case.ID; P=$j+1; Revenue=$parentSales; EconomicSales=$economicSales; Pharma=$ph; Devices=$md; Ortho=$ort;
            EBIT=$opProfit; Margin=$opProfit/$economicSales; Interest=$interest; Tax=$tax; NI=$ni; DA=$dep+$amort;
            Capex=$capex; WCChange=$wci; Rights=$rights; Borrow=$loan; NetInvestment=$invest;
            Legal=$legal; LegalTax=$legalTaxCredit; Other=$otherCash; Owner=$ownerCash; PV=$ownerCash/$df;
            IC=$capital; Debt=$debtTotal; Equity=$equity
        })
    }
    [decimal]$endLoanRate=.048
    if($case.ID -eq 'C'){$endLoanRate+=Dec .005}
    if($case.ID -eq 'F'){$endLoanRate+=Dec .015}
    [decimal]$terminalEBIT=$opProfit*(1+$terminalRate)
    [decimal]$terminalNOPAT=$terminalEBIT*(1-$taxFraction)
    [decimal]$terminalNI=$terminalNOPAT-($debtP*$endLoanRate+$debtO*(Dec .055))*(1-$taxFraction)
    [decimal]$terminalInvestment=$terminalNOPAT*$terminalRate/$hurdle
    [decimal]$terminalCFE=$terminalNI-$terminalInvestment*(1-$borrowingShare)
    [decimal]$terminalPV=$terminalCFE/($hurdle-$terminalRate)/$df
    [decimal]$unfloored=($pvOperating+$terminalPV+$extraAsset)/$shareBase
    [pscustomobject]@{
        Value=[math]::Max((Dec 0),$unfloored); Unfloored=$unfloored; Rows=$auditRows; ExplicitPV=$pvOperating; TerminalPV=$terminalPV;
        TerminalNOPAT=$terminalNOPAT; TerminalInvestment=$terminalInvestment; TerminalNI=$terminalNI; TerminalCFE=$terminalCFE;
        TerminalBorrow=$terminalInvestment*$borrowingShare; TerminalTaxRate=$taxFraction
    }
}


$labels=@{ A='Portfolio Renewal'; B='Indication Expansion'; C='Replacement Failure'; D='Payer Reset'; E='Workflow Displacement'; F='Talc Breakdown'; G='Orthopaedics Retained'; H='Parent Restructuring'; I='Accelerated Copy Entry' }
$oldTable=@{ A=126.27; B=146.71; C=104.62; D=103.80; E=119.56; F=114.17; G=126.38; H=0; I=113.41 }
$resultRows=[Collections.Generic.List[object]]::new()
$changes=[Collections.Generic.List[object]]::new()
$deltaRows=[Collections.Generic.List[object]]::new()
$annual=[Collections.Generic.List[object]]::new()
[decimal]$probCheck=0
[decimal]$oldWeighted=0
[decimal]$firstWeighted=0
[decimal]$secondWeighted=0
[decimal]$finalWeighted=0
[decimal]$finalExact=0
foreach($case in $cases){
    [decimal]$prob=$case.P
    $probCheck+=$prob
    if($prob -lt (Dec .1)){
        if($prob -ne (M2 $prob)){throw "Probability step fails $($case.ID)"}
    }elseif(($prob/(Dec .05)) -ne [decimal]::Truncate($prob/(Dec .05))){
        throw "Probability step fails $($case.ID)"
    }
    $demand=@()
    if($case.ID -ne 'H'){$demand=@(RebuildDemand $case)}
    $control=Price-Audit $case $demand $controlRate 0 $true $false
    $first=Price-Audit $case $demand $controlRate 1 $true $false
    $second=Price-Audit $case $demand $controlRate 2 $true $false
    $updated=Price-Audit $case $demand $rate 2 $true $false
    $minus=Price-Audit $case $demand ($rate-(Dec .01)) 2 $true $false
    $plus=Price-Audit $case $demand ($rate+(Dec .01)) 2 $true $false
    $noLoan=Price-Audit $case $demand $rate 2 $false $false
    $p5Ratios=Price-Audit $case $demand $rate 2 $true $true
    [decimal]$original=M2 $control.Value
    [decimal]$interim=M2 $first.Value
    [decimal]$beforeRate=M2 $second.Value
    [decimal]$final=M2 $updated.Value
    if($original -ne (Dec $oldTable[$case.ID])){throw "Control model mismatch $($case.ID): $original vs $($oldTable[$case.ID])"}
    $oldWeighted+=$prob*$original
    $firstWeighted+=$prob*$interim
    $secondWeighted+=$prob*$beforeRate
    $finalWeighted+=$prob*$final
    $finalExact+=$prob*$updated.Value
    if($case.ID -ne 'H'){
        foreach($period in @(5,10)){
            [decimal]$refVal=$case["Anchor$period"]
            if([math]::Abs($updated.Rows[$period-1].Revenue/$refVal-1) -gt (Dec .25)){throw "Revenue anchor check fails $($case.ID)"}
        }
        if([math]::Abs($updated.TerminalInvestment-$terminalRate/$rate*$updated.TerminalNOPAT) -gt (Dec .000000001)){throw "Terminal investment fails $($case.ID)"}
        foreach($year in $updated.Rows){
            $annual.Add($year)
            $prev=$control.Rows[$year.P-1]
            if([math]::Abs($year.Owner-$prev.Owner) -gt (Dec .000000001)){
                $deltaRows.Add([pscustomobject]@{ID=$case.ID;P=$year.P;OldInterest=$prev.Interest;Interest=$year.Interest;OldNI=$prev.NI;NI=$year.NI;TaxCredit=$year.LegalTax;OldOwner=$prev.Owner;Owner=$year.Owner})
            }
        }
    }
    if($original -ne $interim){$changes.Add([pscustomobject]@{Finding='F1';ID=$case.ID;P=$prob;Before=$original;After=$interim})}
    if($interim -ne $beforeRate){$changes.Add([pscustomobject]@{Finding='F2';ID=$case.ID;P=$prob;Before=$interim;After=$beforeRate})}
    if($beforeRate -ne $final){$changes.Add([pscustomobject]@{Finding='F3';ID=$case.ID;P=$prob;Before=$beforeRate;After=$final})}
    $resultRows.Add([pscustomobject][ordered]@{
        ID=$case.ID;Name=$labels[$case.ID];Probability=$prob;Modeled=$oldTable[$case.ID];Control=$original;F1=$interim;F2=$beforeRate;Final=$final;
        Unfloored=(M2 $updated.Unfloored); Minus=(M2 $minus.Value); Plus=(M2 $plus.Value); NoBorrow=(M2 $noLoan.Value);
        PreFade=(M2 $p5Ratios.Value); P1=if($updated.Rows){$updated.Rows[0].Revenue}; P2=if($updated.Rows){$updated.Rows[1].Revenue};
        NI1=if($updated.Rows){$updated.Rows[0].NI}; NI2=if($updated.Rows){$updated.Rows[1].NI}; P5=if($updated.Rows){$updated.Rows[4].Revenue}; P10=if($updated.Rows){$updated.Rows[9].Revenue};
        NormalInterest1=if($updated.Rows){$updated.Rows[0].Interest}; NormalInterest2=if($updated.Rows){$updated.Rows[1].Interest};
        TerminalNOPAT=$updated.TerminalNOPAT; TerminalInvestment=$updated.TerminalInvestment; TerminalCFE=$updated.TerminalCFE;
        PVExplicit=$updated.ExplicitPV; PVTerminal=$updated.TerminalPV
    })
}
if([math]::Abs($probCheck-(Dec 1)) -gt (Dec .000000001)){throw 'Probability total fails'}
"Control r=$controlRate and final r=$rate, shares=$shareBase, debt=$reportedDebt, IC=$opCapital, L=$loanFraction, Q4=$remainingSales, excess=$extraAsset, 2026 stub=$stub, FY27 fraction=$yearFraction"
"Post-close fraction=$postClose, original exact printed-weight=$oldWeighted, F1=$firstWeighted, F2=$secondWeighted, F3=$finalWeighted, final full-precision=$finalExact"
"Rounded original=$(M2 $oldWeighted), F1=$(M2 $firstWeighted), F2=$(M2 $secondWeighted), F3=$(M2 $finalWeighted). Exact printed-weight deltas=$($firstWeighted-$oldWeighted), $($secondWeighted-$firstWeighted), $($finalWeighted-$secondWeighted)."
$resultRows | Format-Table ID,Control,F1,F2,Final,Unfloored,Minus,Plus,NoBorrow,PreFade
if($Export){
    $resultRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    $changes | Export-Csv (Join-Path $PSScriptRoot '03-refute-change-log.csv') -NoTypeInformation -Encoding UTF8
    $annual | Export-Csv (Join-Path $PSScriptRoot '03-refute-audit-ledger.csv') -NoTypeInformation -Encoding UTF8
    $deltaRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-changed-schedules.csv') -NoTypeInformation -Encoding UTF8
    $entries=foreach($row in $resultRows){
        '  {"name": '+(ConvertTo-Json $row.Name -Compress)+', "probability": '+$row.Probability.ToString('0.00',[cultureinfo]::InvariantCulture)+', "fair_value": '+$row.Final.ToString('0.00',[cultureinfo]::InvariantCulture)+'}'
    }
    $json="[`n"+($entries -join ",`n")+"`n]"
    $parsed=ConvertFrom-Json -InputObject $json
    if($parsed.Count -ne $resultRows.Count){throw 'JSON count fails'}
    [decimal]$jsonValue=0
    for($rowIdx=0;$rowIdx -lt $parsed.Count;$rowIdx++){
        $obj=$parsed[$rowIdx];$val=$resultRows[$rowIdx]
        if(($obj.psobject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $obj.name -ne $val.Name -or (Dec $obj.probability) -ne $val.Probability -or (Dec $obj.fair_value) -ne $val.Final){throw 'JSON schema/value fails'}
        $jsonValue+=(Dec $obj.probability)*(Dec $obj.fair_value)
    }
    if($jsonValue -ne $finalWeighted){throw 'JSON weighted value fails'}
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding Ascii
}


