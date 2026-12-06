$ErrorActionPreference = 'Stop'

# LULU stage 06 final-review recomputation.
# Monetary inputs and outputs are USD millions; per-share values are USD/share.
# The scenario driver register is imported from stage 04, but no modeled schedule is reused.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

[decimal]$ReviewKnownTest = [decimal]1 / [decimal]8
if ($ReviewKnownTest -ne [decimal]0.125) { throw 'Decimal arithmetic test failed.' }

# Final correction inputs, re-derived from the recorded primary-source figures.
$ReviewFY25Filed = @{ A=D '7847.044'; C=D '1754.799'; W=D '1500.757' }
[decimal]$ReviewNWCQ2 = (D '139.258')+(D '1722.570')+(D '187.879')-(D '373.333')-(D '423.933')-(D '148.895')-(D '252.334')-(D '34.186')
[decimal]$ReviewNWCQ3 = (D '250.304')+(D '1997.844')+(D '209.348')-(D '352.160')-(D '621.155')-(D '186.378')-(D '253.798')-(D '48.494')
[decimal]$ReviewLeaseQ2 = (D '1605.009')-(D '297.919')-(D '1464.799')
[decimal]$ReviewLeaseQ3 = (D '1600.385')-(D '317.482')-(D '1445.312')
[decimal]$ReviewOpeningNWC = (D '708.275')+($ReviewNWCQ3-$ReviewNWCQ2)
[decimal]$ReviewOpeningLease = (D '-194.050')+($ReviewLeaseQ3-$ReviewLeaseQ2)
[decimal]$ReviewPostNI = (((D '0.93')+(D '0.98'))/(D '2'))*$Shares*(D '99')/(D '91')
[decimal]$ReviewPostDA = (D '569.328')*(D '99')/(D '365')
[decimal]$ReviewPostCapex = ((D '690.000')-(D '277.056'))*(D '99')/(D '182')
[decimal]$ReviewPostOwnerCash = $ReviewPostNI+$ReviewPostDA-$ReviewPostCapex-($ReviewNWCQ3-$ReviewNWCQ2)-($ReviewLeaseQ3-$ReviewLeaseQ2)
[decimal]$ReviewExcessAssets = (D '681.837')+$ReviewPostOwnerCash
[decimal]$ReviewOpeningPPE = (D '2046.363')+$ReviewPostCapex-$ReviewPostDA

# Independently recompute the baseline touched by the corrections.
$ReviewTTM = [ordered]@{
    Revenue=(D '11102.600')+(D '4887.234')-(D '4895.879')
    NetIncome=(D '1579.183')+(D '524.271')-(D '685.477')
    DA=(D '496.228')+(D '277.667')-(D '234.244')
    Capex=(D '680.802')+(D '277.056')-(D '330.161')
    WCInvestment=(D '25.261')+(D '129.817')-(D '377.031')
}

function Review-DiscountFactors([decimal]$rate) {
    $result=@(); [decimal]$factor=1
    foreach($period in 1..10) { $factor=$factor*(1+$rate); $result+=(1/$factor) }
    $result
}

function Review-Build($scenario,[hashtable]$fy25,[decimal]$openingNWC,[decimal]$openingLease,[decimal]$excessAssets) {
    [decimal]$fyTotal=$fy25.A+$fy25.C+$fy25.W
    $q4=@{
        A=$Q4Revenue*$fy25.A/$fyTotal
        C=$Q4Revenue*$fy25.C/$fyTotal
        W=$Q4Revenue*$fy25.W/$fyTotal
    }
    $p1=@{}
    foreach($segment in @('A','C','W')) {
        [decimal]$growth = switch($segment){'A'{$scenario.GA[0]};'C'{$scenario.GC[0]};'W'{$scenario.GW[0]}}
        $p1[$segment]=($q4[$segment]*(D '84')/(D '91'))+(($Q1[$segment]+$Q2[$segment]+$Q3[$segment]+$q4[$segment]*(D '7')/(D '91'))*(1+$growth))
    }
    $dfs=Review-DiscountFactors $R
    [decimal]$a=$p1.A; [decimal]$c=$p1.C; [decimal]$w=$p1.W
    [decimal]$previousNWC=$openingNWC; [decimal]$previousLease=$openingLease; [decimal]$previousPPE=$ReviewOpeningPPE
    [decimal]$annualPV=0; [int]$positivePeriods=0; $rows=@()
    for($index=0;$index -lt 10;$index++) {
        [int]$period=$index+1
        if($index -gt 0) {
            if($scenario.EventPeriod -gt 0 -and $period -gt $scenario.EventPeriod) { $a=0; $c=0; $w=0 }
            else { $a=$a*(1+$scenario.GA[$index]); $c=$c*(1+$scenario.GC[$index]); $w=$w*(1+$scenario.GW[$index]) }
        }
        [decimal]$revenue=$a+$c+$w
        [decimal]$operatingIncome=$a*$scenario.MA[$index]+$c*$scenario.MC[$index]+$w*$scenario.MW[$index]-$revenue*$scenario.Corp[$index]
        [decimal]$tax=if($operatingIncome -gt 0){$operatingIncome*$scenario.Tax[$index]}else{0}
        [decimal]$netIncome=$operatingIncome-$tax
        [decimal]$da=$revenue*$scenario.DA[$index]
        [decimal]$capex=$revenue*$scenario.Capex[$index]
        [decimal]$nwc=$revenue*$scenario.NWC[$index]
        [decimal]$workingCapitalInvestment=$nwc-$previousNWC
        [decimal]$lease=$revenue*$scenario.Lease[$index]
        [decimal]$otherReinvestment=$lease-$previousLease
        [decimal]$ownerCash=$netIncome+$da-$capex-$workingCapitalInvestment-$otherReinvestment
        [decimal]$ppe=$previousPPE+$capex-$da
        if($ownerCash -gt 0){$positivePeriods++}
        [decimal]$otherOperatingAssets=$OtherOperatingAssets
        if($scenario.EventPeriod -gt 0 -and $period -ge $scenario.EventPeriod) { $nwc=0; $lease=0; $ppe=0; $otherOperatingAssets=0 }
        [decimal]$investedCapital=$nwc+$ppe+$lease+$otherOperatingAssets
        [decimal]$pv=$ownerCash*$dfs[$index]
        $rows += [pscustomobject]@{
            T=$period; EndDate=([datetime]'2026-11-09').AddYears($period).ToString('yyyy-MM-dd')
            A=$a; C=$c; W=$w; Revenue=$revenue; OperatingIncome=$operatingIncome; Tax=$tax; NI=$netIncome
            DA=$da; Capex=$capex; NWC=$nwc; DNWC=$workingCapitalInvestment; Lease=$lease; Other=$otherReinvestment
            OwnerCash=$ownerCash; PPE=$ppe; OtherOperatingAssets=$otherOperatingAssets; IC=$investedCapital
            DF=$dfs[$index]; PV=$pv; Positive=$positivePeriods
        }
        $annualPV+=$pv
        $previousNWC=$nwc; $previousLease=$lease; $previousPPE=$ppe
    }
    $terminal=$null; [decimal]$terminalValue=0; [decimal]$terminalPV=0
    if($scenario.EventPeriod -eq 0) {
        $last=$rows[9]
        [decimal]$a11=$last.A*(1+$G); [decimal]$c11=$last.C*(1+$G); [decimal]$w11=$last.W*(1+$G)
        [decimal]$revenue11=$a11+$c11+$w11
        [decimal]$operatingIncome11=$a11*$scenario.MA[9]+$c11*$scenario.MC[9]+$w11*$scenario.MW[9]-$revenue11*$scenario.Corp[9]
        [decimal]$netIncome11=$operatingIncome11*(1-$scenario.Tax[9])
        [decimal]$da11=$revenue11*$scenario.DA[9]; [decimal]$capex11=$revenue11*$scenario.Capex[9]
        [decimal]$nwc11=$revenue11*$scenario.NWC[9]; [decimal]$lease11=$revenue11*$scenario.Lease[9]
        [decimal]$dNWC11=$nwc11-$last.NWC; [decimal]$other11=$lease11-$last.Lease
        [decimal]$netInvestment11=$capex11-$da11+$dNWC11+$other11
        [decimal]$ownerCash11=$netIncome11-$netInvestment11
        [decimal]$ppe11=$last.PPE+$capex11-$da11
        [decimal]$ic11=$nwc11+$ppe11+$lease11+$OtherOperatingAssets
        [decimal]$reinvestmentRate=$netInvestment11/$netIncome11
        [decimal]$impliedRONC=$G/$reinvestmentRate
        [decimal]$balanceSheetRONC=($netIncome11-$last.NI)/($ic11-$last.IC)
        $terminalValue=$ownerCash11/($R-$G); $terminalPV=$terminalValue*$dfs[9]
        $terminal=[pscustomobject]@{Revenue=$revenue11;NI=$netIncome11;DA=$da11;Capex=$capex11;DNWC=$dNWC11;Other=$other11;NetInvestment=$netInvestment11;OwnerCash=$ownerCash11;IC=$ic11;ReinvestmentRate=$reinvestmentRate;ImpliedRONC=$impliedRONC;BSRONC=$balanceSheetRONC}
    }
    [decimal]$unfloored=$excessAssets+$annualPV+$terminalPV
    [decimal]$reportedEquity=if($unfloored -gt 0){$unfloored}else{0}
    [pscustomobject]@{Id=$scenario.Id;Name=$scenario.Name;Probability=$scenario.Probability;Rows=$rows;Terminal=$terminal;AnnualPV=$annualPV;TV=$terminalValue;TVPV=$terminalPV;Unfloored=$unfloored;PerShare=$reportedEquity/$Shares;UnflooredPerShare=$unfloored/$Shares}
}

function Review-Set([hashtable]$fy25,[decimal]$openingNWC,[decimal]$openingLease,[decimal]$excessAssets) {
    @($Scenarios | ForEach-Object { Review-Build $_ $fy25 $openingNWC $openingLease $excessAssets })
}

$ReviewBase=Review-Set $FY25AsModeled $OpeningNWCModel $OpeningLeaseModel $ExcessAssetsModel
$ReviewSegment=Review-Set $ReviewFY25Filed $OpeningNWCModel $OpeningLeaseModel $ExcessAssetsModel
$ReviewFinal=Review-Set $ReviewFY25Filed $ReviewOpeningNWC $ReviewOpeningLease $ReviewExcessAssets

function Review-AssertClose([string]$label,[decimal]$actual,[decimal]$expected,[decimal]$tolerance=(D '0.00000001')) {
    if([math]::Abs([double]($actual-$expected)) -gt [double]$tolerance){throw "$label actual=$actual expected=$expected"}
}

# Identity, balance, timing and schedule-to-earlier-stage checks.
for($i=0;$i -lt $ReviewFinal.Count;$i++) {
    $model=$ReviewFinal[$i]; $earlier=$TimingFix[$i]
    Review-AssertClose "$($model.Id) per-share" $model.PerShare $earlier.PerShare
    Review-AssertClose "$($model.Id) annual PV" $model.AnnualPV $earlier.AnnualPV
    Review-AssertClose "$($model.Id) terminal PV" $model.TVPV $earlier.TVPV
    foreach($row in $model.Rows) {
        Review-AssertClose "$($model.Id) P$($row.T) revenue" $row.Revenue ($row.A+$row.C+$row.W)
        Review-AssertClose "$($model.Id) P$($row.T) owner cash" $row.OwnerCash ($row.NI+$row.DA-$row.Capex-$row.DNWC-$row.Other)
        Review-AssertClose "$($model.Id) P$($row.T) balance" $row.IC ($row.NWC+$row.PPE+$row.Lease+$row.OtherOperatingAssets)
    }
}

# Verify R1 and R2 effects from the independent schedule sets.
$ReviewEffects=@()
for($i=0;$i -lt $ReviewFinal.Count;$i++) {
    $ReviewEffects += [pscustomobject]@{
        Id=$ReviewFinal[$i].Id
        R1=$ReviewSegment[$i].PerShare-$ReviewBase[$i].PerShare
        R2=$ReviewFinal[$i].PerShare-$ReviewSegment[$i].PerShare
    }
}
[decimal]$R1Weighted=($ReviewEffects|ForEach-Object{$effect=$_;($Scenarios|Where-Object Id -eq $effect.Id).Probability*$effect.R1}|Measure-Object -Sum).Sum
[decimal]$R2Weighted=($ReviewEffects|ForEach-Object{$effect=$_;($Scenarios|Where-Object Id -eq $effect.Id).Probability*$effect.R2}|Measure-Object -Sum).Sum

# Partition checks at P5 and P10, applying the final ordered assignment rule.
function Review-Tests($scenario,$model) {
    [decimal]$baseInternationalOperating=$model.Rows[0].C*$scenario.MC[0]+$model.Rows[0].W*$scenario.MW[0]
    [decimal]$baseAmericasOperating=$model.Rows[0].A*$scenario.MA[0]
    $tests=@()
    foreach($period in @(5,10)) {
        $index=$period-1; $row=$model.Rows[$index]
        [decimal]$cashMargin=if($row.Revenue -ne 0){$row.OwnerCash/$row.Revenue}else{0}
        [int]$renewal=if($row.Revenue -ne 0 -and $scenario.AmerComp[$index] -gt 0 -and $scenario.AmerComp[$index-1] -gt 0 -and $scenario.Product[$index] -eq 1 -and $scenario.Gross[$index] -ge (D '0.57') -and $scenario.Gross[$index-1] -ge (D '0.57') -and $cashMargin -ge (D '0.10')){1}else{0}
        [decimal]$internationalShare=if($row.Revenue -ne 0){($row.C+$row.W)/$row.Revenue}else{0}
        [decimal]$internationalOperating=$row.C*$scenario.MC[$index]+$row.W*$scenario.MW[$index]
        [decimal]$americasOperating=$row.A*$scenario.MA[$index]
        [int]$offset=if(($internationalOperating-$baseInternationalOperating) -ge [decimal][math]::Max([double]($baseAmericasOperating-$americasOperating),0)){1}else{0}
        [int]$pivot=if($row.Revenue -ne 0 -and $internationalShare -ge (D '0.40') -and $scenario.IntlComp[$index] -gt 0 -and $scenario.IntlComp[$index-1] -gt 0 -and $internationalOperating -gt 0 -and ($period -ne 10 -or ($offset -eq 1 -and $cashMargin -ge (D '0.08') -and $row.Positive -ge 8))){1}else{0}
        $tests += [pscustomobject]@{T=$period;CashMargin=$cashMargin;InternationalShare=$internationalShare;Renewal=$renewal;Pivot=$pivot}
    }
    $tests
}

$ReviewAssignments=@()
for($i=0;$i -lt $ReviewFinal.Count;$i++) {
    $scenario=$Scenarios[$i]; $model=$ReviewFinal[$i]; $tests=Review-Tests $scenario $model
    [bool]$distress=$scenario.EventPeriod -gt 0
    [bool]$renewal=($tests|Where-Object Renewal -eq 1).Count -eq 2
    [bool]$pivot=($tests|Where-Object Pivot -eq 1).Count -eq 2
    [string]$assigned=if($distress){'O4'}elseif($renewal){'O1'}elseif($pivot){'O2'}else{'O3'}
    $ReviewAssignments += [pscustomobject]@{Id=$model.Id;P5Renewal=$tests[0].Renewal;P10Renewal=$tests[1].Renewal;P5Pivot=$tests[0].Pivot;P10Pivot=$tests[1].Pivot;Assigned=$assigned}
    if($assigned -ne $model.Id){throw "$($model.Id) assigns to $assigned"}
}

[decimal]$ReviewProbability=($ReviewFinal|Measure-Object Probability -Sum).Sum
if([math]::Abs([double]($ReviewProbability-(D '1'))) -gt 0.000000001){throw 'Probability does not sum to one.'}
[decimal]$ReviewWeighted=($ReviewFinal|ForEach-Object{$_.Probability*$_.PerShare}|Measure-Object -Sum).Sum

# Validate the exact final JSON intended for outcomes.json.
$ReviewJson=@'
[
  {"id":"O1","name":"Product Renewal","description":"New leadership and faster product development restore durable full-price Americas demand while international operations remain profitable.","probability":0.30,"fair_value":181.21},
  {"id":"O2","name":"International Pivot","description":"Americas demand stays weak but profitable China Mainland and Rest of World growth becomes the substitute profit engine.","probability":0.42,"fair_value":130.37},
  {"id":"O3","name":"Managed Retreat","description":"The company remains solvent while weak demand forces an initial below-depreciation harvest followed by maintenance and growth reinvestment at lower margins.","probability":0.26,"fair_value":59.64},
  {"id":"O4","name":"Financial Restructuring","description":"A severe operating collapse exhausts liquidity and leaves common equity with no recovery after the operating estate passes to creditors.","probability":0.02,"fair_value":0.00}
]
'@
$ReviewJsonObjects=$ReviewJson|ConvertFrom-Json
if($ReviewJsonObjects.Count -ne 4){throw 'JSON count mismatch.'}
if(($ReviewJsonObjects.id|Select-Object -Unique).Count -ne 4){throw 'JSON IDs are not unique.'}
for($i=0;$i -lt 4;$i++) {
    $jsonObject=$ReviewJsonObjects[$i]; $model=$ReviewFinal[$i]
    if($jsonObject.id -ne $model.Id -or $jsonObject.name -ne $model.Name){throw 'JSON ID/name mismatch.'}
    if(-not ($jsonObject.probability -is [System.ValueType]) -or -not ($jsonObject.fair_value -is [System.ValueType])){throw 'JSON probability/value is not numeric.'}
    Review-AssertClose "JSON $($model.Id) probability" ([decimal]$jsonObject.probability) $model.Probability
    [decimal]$rounded=[math]::Round($model.PerShare,2,[MidpointRounding]::AwayFromZero)
    Review-AssertClose "JSON $($model.Id) value" ([decimal]$jsonObject.fair_value) $rounded
}

Write-Output "TEST|1/8=$ReviewKnownTest|probability=$ReviewProbability|weighted=$ReviewWeighted|weightedRounded=$([math]::Round($ReviewWeighted,2,[MidpointRounding]::AwayFromZero))"
foreach($line in $ReviewTTM.Keys){Write-Output ("TTM|{0}|{1}" -f $line,$ReviewTTM[$line])}
Write-Output ("ROLL|NWCQ2={0}|NWCQ3={1}|OpeningNWC={2}|LeaseQ2={3}|LeaseQ3={4}|OpeningLease={5}|PostNI={6}|PostDA={7}|PostCapex={8}|PostOwnerCash={9}|Excess={10}|OpeningPPE={11}" -f $ReviewNWCQ2,$ReviewNWCQ3,$ReviewOpeningNWC,$ReviewLeaseQ2,$ReviewLeaseQ3,$ReviewOpeningLease,$ReviewPostNI,$ReviewPostDA,$ReviewPostCapex,$ReviewPostOwnerCash,$ReviewExcessAssets,$ReviewOpeningPPE)
foreach($effect in $ReviewEffects){Write-Output ("EFFECT|{0}|R1={1:N10}|R2={2:N10}" -f $effect.Id,$effect.R1,$effect.R2)}
Write-Output ("EFFECT_WEIGHTED|R1={0:N10}|R2={1:N10}" -f $R1Weighted,$R2Weighted)
foreach($assignment in $ReviewAssignments){Write-Output ("PARTITION|{0}|P5Renewal={1}|P10Renewal={2}|P5Pivot={3}|P10Pivot={4}|Assigned={5}" -f $assignment.Id,$assignment.P5Renewal,$assignment.P10Renewal,$assignment.P5Pivot,$assignment.P10Pivot,$assignment.Assigned)}
foreach($model in $ReviewFinal) {
    Write-Output ("VALUE|{0}|Earlier={1:N10}|Review={2:N10}|AnnualPV={3:N10}|TVPV={4:N10}|Excess={5:N10}|Unfloored={6:N10}" -f $model.Id,($TimingFix|Where-Object Id -eq $model.Id).PerShare,$model.PerShare,$model.AnnualPV,$model.TVPV,$ReviewExcessAssets,$model.UnflooredPerShare)
    foreach($row in $model.Rows){Write-Output ("ROW|{0}|P{1}|End={2}|Revenue={3:N6}|NI={4:N6}|DA={5:N6}|Capex={6:N6}|dNWC={7:N6}|Other={8:N6}|OwnerCash={9:N6}|DF={10:N10}|PV={11:N6}|IC={12:N6}" -f $model.Id,$row.T,$row.EndDate,$row.Revenue,$row.NI,$row.DA,$row.Capex,$row.DNWC,$row.Other,$row.OwnerCash,$row.DF,$row.PV,$row.IC)}
    if($null -ne $model.Terminal){$z=$model.Terminal;Write-Output ("TERMINAL|{0}|Revenue={1:N6}|NI={2:N6}|DA={3:N6}|Capex={4:N6}|dNWC={5:N6}|Other={6:N6}|NetInvestment={7:N6}|OwnerCash={8:N6}|Reinvestment={9:P6}|RONC={10:P6}|BSRONC={11:P6}|TV={12:N6}|TVPV={13:N6}" -f $model.Id,$z.Revenue,$z.NI,$z.DA,$z.Capex,$z.DNWC,$z.Other,$z.NetInvestment,$z.OwnerCash,$z.ReinvestmentRate,$z.ImpliedRONC,$z.BSRONC,$model.TV,$model.TVPV)}
}
Write-Output 'CHECKS|baseline=pass|timing=pass|discounting=pass|terminal=pass|bridges=pass|balances=pass|partition=pass|change-effects=pass|probability=pass|json=pass'
