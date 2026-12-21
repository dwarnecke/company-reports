# Rebase published forecast panels to the December 19 valuation anniversary.
$ErrorActionPreference='Stop'
$q4DayFraction=12/92
$shareCount=156.0
$q4RevenueShare=.32
$q4NetIncomeShare=.26
$quarter26=@{Revenue=1040.0; Eps=.57}
$year27=@{Revenue=3430.0; NetIncome=148.42}
$year28=@{Revenue=3590.0; NetIncome=230.19}
$probabilities=@{A=.35; B=.20; C=.20; D=.05; F=.05}
$weightedCoverage=.85
$schedulePath=Join-Path $PSScriptRoot '03-refute-schedules.csv'
$outputPath=Join-Path $PSScriptRoot '03-refute-consensus.csv'

$q4Income26=$quarter26.Eps*$shareCount
$consensus=@{
    1=@{
        Revenue=$year27.Revenue+$q4DayFraction*($quarter26.Revenue-$q4RevenueShare*$year27.Revenue)
        NetIncome=$year27.NetIncome+$q4DayFraction*($q4Income26-$q4NetIncomeShare*$year27.NetIncome)
    }
    2=@{
        Revenue=$year28.Revenue+$q4DayFraction*$q4RevenueShare*($year27.Revenue-$year28.Revenue)
        NetIncome=$year28.NetIncome+$q4DayFraction*$q4NetIncomeShare*($year27.NetIncome-$year28.NetIncome)
    }
}

$schedules=Import-Csv -LiteralPath $schedulePath
$result=foreach($period in 1,2){
    $value=$consensus[$period]
    $cases=$schedules | Where-Object {$_.P -eq $period}
    $weightSales=0.0
    $weightIncome=0.0
    foreach($case in $cases){
        $weightSales+=$probabilities[$case.ID]*[double]$case.Sales
        $weightIncome+=$probabilities[$case.ID]*[double]$case.NetIncome
    }
    $a=$cases | Where-Object {$_.ID -eq 'A'}
    $series=[ordered]@{
        'Consensus rebased'=@($value.Revenue,$value.NetIncome)
        'Weighted model, conditional on continued operations'=@(($weightSales/$weightedCoverage),($weightIncome/$weightedCoverage))
        'Weighted contribution of modeled operations'=@($weightSales,$weightIncome)
        'Most likely outcome A'=@([double]$a.Sales,[double]$a.NetIncome)
    }
    foreach($name in $series.Keys){
        [pscustomobject]@{Period=$period; Series=$name; Revenue=$series[$name][0]; NetIncome=$series[$name][1]; EPS=$series[$name][1]/$shareCount}
    }
}
$result | Export-Csv -LiteralPath $outputPath -NoTypeInformation -Encoding UTF8
$result | ConvertTo-Json -Compress
