$ErrorActionPreference = 'Stop'
$priorEquity = [decimal]343.479
$currentEquity = [decimal]442.387
$priorBorrowing = [decimal]2.999 + [decimal]40.152 + [decimal]46.172
$currentBorrowing = [decimal]9.227 + [decimal]31.067 + [decimal]66.594
$priorLiquid = [decimal]94.565
$currentLiquid = [decimal]76.843
$priorOperatingIncome = [decimal]128.528
$currentOperatingIncome = [decimal]155.2
$commonTax = [decimal]0.21
$appleCashTax = [decimal]34.588
$applePretax = [decimal]159.237
$appleRepatriation = [decimal]8.8

if (([decimal]20*([decimal]1-[decimal]0.25)) -ne 15) { throw 'Tax calculation check failed' }
$priorCapital = $priorEquity+$priorBorrowing-$priorLiquid
$currentCapital = $currentEquity+$currentBorrowing-$currentLiquid
$averageReturn = $currentOperatingIncome*(1-$commonTax)/(($priorCapital+$currentCapital)/2)
$incrementalReturn = ($currentOperatingIncome-$priorOperatingIncome)*(1-$commonTax)/($currentCapital-$priorCapital)
'Microsoft capital FY25/FY26 {0:N3} / {1:N3}bn; historical ROIC {2:P2}; incremental proxy {3:P2}' -f $priorCapital,$currentCapital,$averageReturn,$incrementalReturn
'Apple FY26 paid tax ratio {0:P2}; excluding legacy payment {1:P2}' -f ($appleCashTax/$applePretax),(($appleCashTax-$appleRepatriation)/$applePretax)
