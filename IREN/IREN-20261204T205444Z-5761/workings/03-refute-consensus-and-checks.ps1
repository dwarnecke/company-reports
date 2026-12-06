param([switch]$Export)
$ErrorActionPreference='Stop'
# MarketScreener Dec 4 June fiscal year panel, USD millions. Quarter panel used only for a timing check.
$fiscal = @(
    @{Year=2027; Days=365; Revenue=[decimal]2346; NI=[decimal]'-881.1'},
    @{Year=2028; Days=366; Revenue=[decimal]7164; NI=[decimal]'-458.5'},
    @{Year=2029; Days=365; Revenue=[decimal]13859; NI=[decimal]'1145'}
)
$overlaps = @(@(208,157),@(209,157))
$qRevenue = @([decimal]'288.7',[decimal]'715.8',[decimal]'1071',[decimal]'1315',[decimal]'1507')
$qNI = @([decimal]'-298.5',[decimal]'-136.6',[decimal]'-105.8',[decimal]'-146.3',[decimal]'-118.5')
$qWeights = @(([decimal]27/92),1,1,1,([decimal]65/92))
$shares = ([decimal]424357381+[decimal]5050763+[decimal]31720097)/1000000
$weights = [ordered]@{A=[decimal]'.30';B=[decimal]'.35';C=[decimal]'.20';D=[decimal]'.10';E=[decimal]'.05'}
$names = [ordered]@{A='Power Led Cloud';B='Competitive Cloud';C='Powered Hosting';D='Contract Reset';E='Financial Restructuring'}
$sched=@{}
foreach($id in @('A','B','C','D')){
    $sched[$id]=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-cash-flow-$id.csv")
}
$quarterSales=[decimal]0
$quarterNI=[decimal]0
foreach($i in 0..4){
    $quarterSales+=$qWeights[$i]*$qRevenue[$i]
    $quarterNI+=$qWeights[$i]*$qNI[$i]
}
"Quarter-source P1 alternative: sales=$quarterSales NI=$quarterNI EPS=$($quarterNI/$shares)"
$consensus = foreach($i in 0..1){
    $weightFirst=([decimal]$overlaps[$i][0])/$fiscal[$i].Days
    $weightSecond=([decimal]$overlaps[$i][1])/$fiscal[$i+1].Days
    $sales=$weightFirst*$fiscal[$i].Revenue+$weightSecond*$fiscal[$i+1].Revenue
    $ni=$weightFirst*$fiscal[$i].NI+$weightSecond*$fiscal[$i+1].NI
    $wtSales=[decimal]0
    $wtNI=[decimal]0
    foreach($id in @('A','B','C','D')){
        $wtSales+=$weights[$id]*[decimal]$sched[$id][$i].Revenue*1000
        $wtNI+=$weights[$id]*[decimal]$sched[$id][$i].NI*1000
    }
    $bsales=[decimal]$sched.B[$i].Revenue*1000
    $bni=[decimal]$sched.B[$i].NI*1000
    $gap=$ni-$bni
    $scale=($sales-$bsales)*($bni/$bsales)
    [pscustomobject]@{
        Period=$i+1;ConsensusRevenue=$sales;ConsensusNI=$ni;ConsensusEPS=$ni/$shares
        WeightedRevenue=$wtSales;WeightedNI=$wtNI;WeightedEPS=$wtNI/$shares
        BRevenue=$bsales;BNI=$bni;BEPS=$bni/$shares;Gap=$gap;Scale=$scale;BasisPlusMargin=$gap-$scale
    }
}
$consensus | Format-List
if($Export){$consensus | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')}

# Independently apply recovery haircuts to the disclosed categories as bridged in the model.
$projectShell=[decimal]'7.200'
$equipmentAndCIP=[decimal]'15.114'-$projectShell
$unrestricted=[decimal]'3.685'
$projectCash=[decimal]'2.256'-.525
$grossRecovery=$unrestricted+$projectCash+$projectShell*[decimal]'.62'+$equipmentAndCIP*[decimal]'.40'+[decimal]'.630'
$claims=[decimal]'11.640'+[decimal]'3.344'+[decimal]'2.493'+[decimal]'.210'+[decimal]'.450'
$recovery=$grossRecovery-$claims
$discount2=([decimal]1+[decimal]'.097')*([decimal]1+[decimal]'.097')
"Default E recovered assets=$grossRecovery claims=$claims shortfall=$recovery raw PV/share=$($recovery*1000/$shares/$discount2)"

$audit=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-independent-summary.csv')
$original=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary.csv')
$printed=[ordered]@{}
foreach($id in $names.Keys){
    if($id -eq 'E'){
        if($recovery -gt 0){throw 'E must use positive recoveries'}
        $printed[$id]=[decimal]0
        continue
    }
    $a=$audit | Where-Object ID -eq $id
    $b=$original | Where-Object ID -eq $id
    if([math]::Abs([decimal]$a.OriginalRaw-[decimal]$b.Unfloored) -gt [decimal]'.000000001'){throw "rebuild mismatch $id"}
    if([math]::Abs([decimal]$a.Invest-([decimal]'.0325'/[decimal]$a.R)*[decimal]$a.NOPAT) -gt [decimal]'.000000001'){throw "terminal investment mismatch $id"}
    $printed[$id]=[decimal]::Round([decimal]$a.Corrected,2)
}
$sum=[decimal]0
$weighted=[decimal]0
$rows=foreach($id in $names.Keys){
    $sum+=$weights[$id]
    $weighted+=$weights[$id]*$printed[$id]
    if($weights[$id] -ge [decimal]'.10' -and $weights[$id]%[decimal]'.05' -ne 0){throw "Bad probability step $id"}
    [pscustomobject]@{name=$names[$id];probability=$weights[$id];fair_value=$printed[$id]}
}
if([math]::Abs($sum-1) -gt [decimal]'.000000001'){throw 'probability failure'}
$json=ConvertTo-Json -InputObject @($rows)
$parsed=ConvertFrom-Json -InputObject $json
if($parsed.Count -ne 5){throw 'shape failure'}
for($i=0;$i -lt $parsed.Count;$i++){
    if(@($parsed[$i].PSObject.Properties).Count -ne 3 -or $parsed[$i].name -ne $rows[$i].name -or [decimal]$parsed[$i].probability -ne $rows[$i].probability -or [decimal]$parsed[$i].fair_value -ne $rows[$i].fair_value){throw 'JSON value mismatch'}
}
"Probability=$sum from printed values exact weighted=$weighted to cents=$([decimal]::Round($weighted,2))"
$json
if($Export){$json | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-verified-outcomes.json')}


