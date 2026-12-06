$ErrorActionPreference='Stop'
# MarketScreener projected income statements, retrieved on 2026-12-04. USD billions.
$quarterNames=@('FY27Q1','FY27Q2','FY27Q3','FY27Q4','FY28Q1','FY28Q2','FY28Q3','FY28Q4')
$sales=[decimal[]]@(156.430,124.000,120.214,123.666,169.524,136.651,132.134,138.226)
$ebit=[decimal[]]@(51.020,37.229,35.541,36.982,56.245,43.326,39.928,43.645)
$ebt=[decimal[]]@(50.975,37.165,35.697,37.153,55.952,41.253,38.958,42.731)
$income=[decimal[]]@(42.490,31.131,29.788,31.094,46.641,34.559,32.830,35.782)
$fiscalSales=[decimal[]]@(528.237,571.120,607.418)
$fiscalIncome=[decimal[]]@(136.326,150.501,162.995)
$shares=[decimal]14.592305
$dec26=[datetime]'2026-12-04'; $dec27=[datetime]'2027-12-04'; $dec28=[datetime]'2028-12-04'
$fy27q1End=[datetime]'2026-12-26'; $fy27End=[datetime]'2027-09-25'; $fy28End=[datetime]'2028-09-30'
$weightsP1=[decimal[]]@(([decimal]($fy27q1End-$dec26).Days/91),1,1,1,([decimal]($dec27-$fy27End).Days/98),0,0,0)
$weightsP2Known=[decimal[]]@(0,0,0,0,(1-$weightsP1[4]),1,1,1)
$p2Missing=[decimal]($dec28-$fy28End).Days/91
if(([decimal]10*([decimal]3/5)+18) -ne 24){throw 'Decimal calculation check failed'}
function Weight-Values([decimal[]]$amounts,[decimal[]]$weights){
    $total=[decimal]0
    for($i=0;$i -lt $amounts.Length;$i++){$total+=$amounts[$i]*$weights[$i]}
    $total
}
$schedules=Import-Csv -LiteralPath '03-refute-independent-schedules.csv'
$values=Import-Csv -LiteralPath '03-refute-independent-values.csv'
foreach($period in 1,2){
    $rows=$schedules|Where-Object {$_.Period -eq [string]$period}
    $a=$rows|Where-Object {$_.ID -eq 'A'}
    $weightedSales=[decimal]0; $weightedIncome=[decimal]0
    foreach($row in $rows){
        $p=[decimal](($values|Where-Object {$_.ID -eq $row.ID}).Probability)
        $weightedSales+=$p*[decimal]$row.Sales
        $weightedIncome+=$p*[decimal]$row.NI
    }
    Write-Output "P$period A sales=$($a.Sales) NI=$($a.NI) EPS=$([decimal]$a.NI/$shares) EBIT=$($a.EBIT) interest=$($a.Interest)"
    Write-Output "P$period Weighted sales=$weightedSales NI=$weightedIncome EPS=$($weightedIncome/$shares)"
    if($period -eq 1){
        $rev=Weight-Values $sales $weightsP1
        $ni=Weight-Values $income $weightsP1
        $op=Weight-Values $ebit $weightsP1
        $pre=Weight-Values $ebt $weightsP1
        $gap=$ni-[decimal]$a.NI
        $scale=($rev-[decimal]$a.Sales)*([decimal]$a.NI/[decimal]$a.Sales)
        Write-Output "P1 quarterly consensus sales=$rev NI=$ni EPS=$($ni/$shares) EBIT=$op EBT=$pre net below EBIT=$($pre-$op) tax=$($pre-$ni)"
        Write-Output "P1 total gap=$gap scale=$scale residual basis plus margin=$($gap-$scale)"
        $annualSales=$fiscalSales[0]-$sales[0]*(1-$weightsP1[0])+$sales[4]*$weightsP1[4]
        $annualIncome=$fiscalIncome[0]-$income[0]*(1-$weightsP1[0])+$income[4]*$weightsP1[4]
        Write-Output "P1 annual-series cross-check sales=$annualSales NI=$annualIncome EPS=$($annualIncome/$shares)"
    } else {
        $rev=Weight-Values $sales $weightsP2Known
        $ni=Weight-Values $income $weightsP2Known
        Write-Output "P2 sum of known quarters and stub sales=$rev NI=$ni; missing share of FY29Q1=$p2Missing"
        $revAnnual=$fiscalSales[1]-$sales[4]*$weightsP1[4]
        $niAnnual=$fiscalIncome[1]-$income[4]*$weightsP1[4]
        Write-Output "P2 annual-series known portion sales=$revAnnual NI=$niAnnual"
    }
}
