$ErrorActionPreference='Stop'
# MarketScreener DraftKings Financial Data Forecasts, retrieved December 15, 2026.
# Annual and quarterly projected income statements. Each number entered in USD millions.
$annualSales = @{2027=[decimal]7552; 2028=[decimal]8466}
$annualNetIncome = @{2027=[decimal]199.0; 2028=[decimal]571.2}
$annualEbit = @{2027=[decimal]237.7; 2028=[decimal]692.7}
$q4Sales = @{2026=[decimal]2035; 2027=[decimal]2420}
$q4Income = @{2026=[decimal]49.1; 2027=[decimal]352.3}
$q4Ebit = @{2026=[decimal]71.28; 2027=[decimal]354.6}
$q4Sales[2028] = $annualSales[2028]-([decimal]2007+1873+1931)
$q4Income[2028] = $annualNetIncome[2028]-([decimal]127.7+[decimal]130.9+[decimal]3.312)
$q4Ebit[2028] = $annualEbit[2028]-([decimal]159.6+[decimal]169.5+[decimal]23.97)
$daysAfterCutoff = [decimal]16
$q4Days = [decimal]92
$shareCount = [decimal]545.378090
$recomputed = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-detail.json') -Raw | ConvertFrom-Json
$going = @($recomputed | Where-Object {$_.ID -ne 'E'})
$coverage = [decimal]0
foreach($case in $going){$coverage += [decimal]$case.P}
$likely=$going | Where-Object {$_.ID -eq 'A'}
$proration=$daysAfterCutoff/$q4Days
function Get-DatedValue($Annual,$Q4,[int]$Year){
    $Annual[$Year]+$proration*($Q4[$Year-1]-$Q4[$Year])
}
function Show-Series([string]$Series,[decimal]$Revenue,[decimal]$Income) {
    '{0} | Revenue {1:F6} | NI {2:F6} | EPS {3:F6}' -f $Series,$Revenue,$Income,($Income/$shareCount)
}
for($period=1;$period -le 2;$period++){
    $year=2026+$period; $index=$period-1
    $sales=Get-DatedValue $annualSales $q4Sales $year
    $income=Get-DatedValue $annualNetIncome $q4Income $year
    $ebit=Get-DatedValue $annualEbit $q4Ebit $year
    $aRevenue=[decimal]$likely.Rows[$index].Revenue*1000
    $aIncome=[decimal]$likely.Rows[$index].NI*1000
    $aEbit=[decimal]$likely.Rows[$index].EBIT*1000
    [decimal]$pSales=0
    [decimal]$pIncome=0
    foreach($case in $going){
        $pSales += [decimal]$case.P*[decimal]$case.Rows[$index].Revenue*1000
        $pIncome += [decimal]$case.P*[decimal]$case.Rows[$index].NI*1000
    }
    'Period '+$period
    Show-Series 'Consensus' $sales $income
    Show-Series 'Weighted modeled contribution' $pSales $pIncome
    Show-Series 'Weighted conditional on going concern' ($pSales/$coverage) ($pIncome/$coverage)
    Show-Series 'Most likely outcome A' $aRevenue $aIncome
    $scale=($sales-$aRevenue)*$aIncome/$aRevenue
    $gap=$income-$aIncome
    'NI gap {0:F6}; scale {1:F6}; basis plus margin {2:F6}; outside EBIT {3:F6}; A EBIT {4:F6}' -f $gap,$scale,($gap-$scale),$ebit,$aEbit
}
'Implied Q4 2028 sales {0:F3}, NI {1:F3}; 2027 annual NI minus sum of Q1–4 reports {2:F3}' -f $q4Sales[2028],$q4Income[2028],($annualNetIncome[2027]-([decimal]5.569+[decimal]65.06-[decimal]183.3+$q4Income[2027]))

# Nine annual periods from the formal FY2026 guidance midpoint to the end of 2035.
$fy26CompanyMidpoint=[decimal]6.45
function Get-Cagr([decimal]$Multiple,[int]$Years) {
    [decimal]$lo=1
    [decimal]$hi=2
    for($i=0;$i -lt 50;$i++){
        $x=($lo+$hi)/2
        [decimal]$power=1
        for($j=0;$j -lt $Years;$j++){$power*=$x}
        if($power -lt $Multiple){$lo=$x}else{$hi=$x}
    }
    ($lo+$hi)/2-1
}
[decimal]$expectedNinth=0
foreach($case in $going){
    $ending=[decimal]$case.Rows[8].Revenue
    $expectedNinth += [decimal]$case.P*$ending
    '2035 horizon CAGR {0}: {1:P3}' -f $case.ID,(Get-Cagr ($ending/$fy26CompanyMidpoint) 9)
}
'2035 horizon conditional model CAGR: {0:P3}' -f (Get-Cagr ($expectedNinth/$coverage/$fy26CompanyMidpoint) 9)
'Historical FY25 MarketScreener capex/cash-flow basis (USDm): {0:F3}' -f ([decimal]662.855-[decimal]15.352)
'Historical FY25 GAAP net carrying debt / gross face net debt (USDm): {0:F3} / {1:F3}' -f ([decimal]1259.096+[decimal]576.544-[decimal]1127.545),([decimal]1265+[decimal]595.5-[decimal]1127.545)
