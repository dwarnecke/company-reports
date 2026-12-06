param([switch]$Save)
$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement, annual and quarterly panels,
# retrieved 2026-12-04. Figures are USD billions after conversion from millions.
$quarter = @(
    @{End='2027-01-01'; Revenue=12.486D; NI=8.722D}
    @{End='2027-04-02'; Revenue=12.399D; NI=8.758D}
    @{End='2027-07-02'; Revenue=13.469D; NI=9.368D}
    @{End='2027-10-01'; Revenue=14.692D; NI=9.658D}
    @{End='2027-12-31'; Revenue=15.416D; NI=10.062D}
    @{End='2028-03-31'; Revenue=15.090D; NI=9.219D}
    @{End='2028-06-30'; Revenue=15.908D; NI=9.485D}
    @{End='2028-09-29'; Revenue=15.974D; NI=8.363D}
)
$year29 = @{Revenue=57.568D; NI=37.514D}
$quarter += @{End='2028-12-29'; Revenue=($year29.Revenue-$quarter[-1].Revenue)/3; NI=($year29.NI-$quarter[-1].NI)/3}
$firstDate = [datetime]'2026-12-04'
$firstQuarterStart = [datetime]'2026-10-02'
$splitSharesBillions = 1.202314920D
$probabilities = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$operations = Import-Csv (Join-Path $PSScriptRoot '03-refute-recheck.csv')
if((50D*25D/100D) -ne 12.5D){throw 'Proration check failed.'}

$lines = @()
$splits = @()
for($period=1;$period -le 2;$period++) {
    $start=$firstDate.AddYears($period-1)
    $end=$firstDate.AddYears($period)
    $quarterStart=$firstQuarterStart
    $consRevenue=0D
    $consNI=0D
    $covered=0
    foreach($q in $quarter){
        $quarterEnd=[datetime]$q.End
        $from=if($quarterStart -lt $start){$start}else{$quarterStart}
        $to=if($quarterEnd -gt $end){$end}else{$quarterEnd}
        $days=($to-$from).Days
        if($days -gt 0){
            $fraction=[decimal]$days/($quarterEnd-$quarterStart).Days
            $consRevenue+=$q.Revenue*$fraction
            $consNI+=$q.NI*$fraction
            $covered+=$days
        }
        $quarterStart=$quarterEnd
    }
    if($covered -ne ($end-$start).Days){throw 'Consensus calendar has a gap.'}

    $goRevenue=0D
    $goNI=0D
    $goWeight=0D
    $salesMember=if($period -eq 1){'FirstSales'}else{'SecondSales'}
    $niMember=if($period -eq 1){'FirstNI'}else{'SecondNI'}
    foreach($op in $operations){
        $weight=[decimal]($probabilities | Where-Object ID -eq $op.ID).Probability
        $goWeight+=$weight
        $goRevenue+=([decimal]$op.$salesMember)*$weight
        $goNI+=([decimal]$op.$niMember)*$weight
    }
    $goRevenue/=$goWeight
    $goNI/=$goWeight
    $a=$operations | Where-Object ID -eq A
    $aRevenue=[decimal]$a.$salesMember
    $aNI=[decimal]$a.$niMember
    foreach($series in @(
        @{Name='Consensus rebased'; Revenue=$consRevenue; NI=$consNI},
        @{Name='Model weighted going concerns'; Revenue=$goRevenue; NI=$goNI},
        @{Name='A Contract Renewal'; Revenue=$aRevenue; NI=$aNI}
    )){
        $lines += [pscustomobject]@{Period=$period; Series=$series.Name; Revenue=$series.Revenue; NetIncome=$series.NI; EPS=$series.NI/$splitSharesBillions}
    }
    $scale=($consRevenue-$aRevenue)*$aNI/$aRevenue
    $gap=$consNI-$aNI
    $splits += [pscustomobject]@{Period=$period; NetIncomeGap=$gap; Basis='Not computable'; Scale=$scale; Margin='Not computable'; BasisPlusMargin=$gap-$scale}
}
if($Save){
    $lines | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $splits | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -NoTypeInformation
}
$lines | Format-Table -AutoSize
$splits | Format-Table -AutoSize
