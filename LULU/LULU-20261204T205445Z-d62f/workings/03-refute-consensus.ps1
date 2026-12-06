$ErrorActionPreference='Stop'

# MarketScreener "Fiscal Period: February" columns 2027 through 2029. USD billions.
$annualSales=@(10.459d,10.311d,10.620d)
$annualIncome=@(1.095d,0.9296d,1.019d)
$annualEbit=@(1.502d,1.261d,1.323d)
$annualEbt=@(1.551d,1.330d,1.423d)
$annualPublisherEPS=@(9.71d,8.459d,9.204d)
$holidaySales=@(3.249d,3.219d)
$holidayIncome=@(0.449d,0.4119d)
$holidayEbit=@(0.6309d,0.5656d)
$holidayEbt=@(0.6418d,0.5870d)
$publisherShares=0.110710d
$fixedShares=0.110731025d
$basisTax=0.30d
$periodEnds=@([datetime]'2026-12-04',[datetime]'2027-12-04',[datetime]'2028-12-04')
$fiscalEnds=@([datetime]'2027-01-31',[datetime]'2028-01-30',[datetime]'2029-01-28')
$quarterLength=91d

# Vantedge Appendix C. Published August-year firm cash flows, USD billions.
$externalAmount=@(0.763d,0.909d,0.974d,1.011d,1.054d)
$externalG=0.025d
$externalNextCF=1.080d
$externalLastEbit=1.635d
$externalTax=0.30d
$externalDCF=147.95d
$externalShares=0.1117d
$thisRunRate=0.0970d
$thisRunExcess=0.470937d
$columbiaTax=0.228d
$columbiaOperatingProfit=0.207039d
$columbiaEquity=@(1.780039d,1.710143d)
$columbiaLiquidAssets=@((0.531869d+0.283608d),(0.442028d+0.348766d))
$columbiaCashReserve=0.250d

if (100d*(1d+0.1d)*(1d+0.1d) -ne 121d) { throw 'Known decimal calculation failed.' }
function Out-Decimal([decimal]$Number,[int]$Digits=6) {
    [decimal]::Round($Number,$Digits).ToString([Globalization.CultureInfo]::InvariantCulture)
}
$audit=Join-Path $PSScriptRoot '03-refute-recompute.txt'
$results=Get-Content -LiteralPath $audit
$seasonalWeight=@(for ($y=0;$y -lt 3;$y++) { [decimal]($fiscalEnds[$y]-$periodEnds[$y]).Days/$quarterLength })
if ([decimal]::Round($seasonalWeight[0]*91d,10) -ne 58d -or [decimal]::Round($seasonalWeight[1]*91d,10) -ne 57d -or [decimal]::Round($seasonalWeight[2]*91d,10) -ne 55d) {
    throw 'Holiday stub check failed.'
}
$nonop=@(0..2 | ForEach-Object { $annualEbt[$_]-$annualEbit[$_] })
$holidayNonop=@(0..1 | ForEach-Object { $holidayEbt[$_]-$holidayEbit[$_] })
$holidaySales+=($holidaySales[1]/$annualSales[1])*$annualSales[2]
$holidayIncome+=($holidayIncome[1]/$annualIncome[1])*$annualIncome[2]
$holidayNonop+=($holidayNonop[1]/$nonop[1])*$nonop[2]
for ($y=0;$y -lt 2;$y++) {
    $calendarSales=$annualSales[$y+1]+$holidaySales[$y]*$seasonalWeight[$y]-$holidaySales[$y+1]*$seasonalWeight[$y+1]
    $calendarIncome=$annualIncome[$y+1]+$holidayIncome[$y]*$seasonalWeight[$y]-$holidayIncome[$y+1]*$seasonalWeight[$y+1]
    $calendarBelowEbit=$nonop[$y+1]+$holidayNonop[$y]*$seasonalWeight[$y]-$holidayNonop[$y+1]*$seasonalWeight[$y+1]
    $p=$y+1
    $reference=@($results | Where-Object { $_.StartsWith("Early | B | $p | ") })
    if ($reference.Count -ne 1) { throw 'Audited Core Rebuild period was not found.' }
    $referenceValues=$reference[0].Split('|')
    [decimal]$caseSales=$referenceValues[3].Trim()
    [decimal]$caseIncome=$referenceValues[4].Trim()
    $gap=$calendarIncome-$caseIncome
    $basisProxy=$calendarBelowEbit*(1d-$basisTax)
    $scale=($calendarSales-$caseSales)*($caseIncome/$caseSales)
    $marginProxy=$gap-$scale-$basisProxy
    $unknownPlusMargin=$gap-$scale
    if ([math]::Abs($gap-($basisProxy+$scale+$marginProxy)) -gt 0.000000001d) { throw 'Net income bridge does not add.' }
    "P$p consensus | sales $(Out-Decimal $calendarSales) | NI $(Out-Decimal $calendarIncome) | EPS $(Out-Decimal ($calendarIncome/$fixedShares))"
    "P$p gap in USD mm | sum $(Out-Decimal ($gap*1000d)) | aggregate below-EBIT proxy $(Out-Decimal ($basisProxy*1000d)) | scale $(Out-Decimal ($scale*1000d)) | remaining margin and unidentified basis $(Out-Decimal ($marginProxy*1000d)) | total margin plus basis $(Out-Decimal ($unknownPlusMargin*1000d))"
}
"Source projected basic-scale shares (bn) $publisherShares, run diluted equivalent $fixedShares."
"Proxy FY28 Q4 sales, net income and below-EBIT $(Out-Decimal $holidaySales[2]) / $(Out-Decimal $holidayIncome[2]) / $(Out-Decimal $holidayNonop[2])."

$factor=1d; $explicitPV=0d
for ($period=1;$period -le 10;$period++) {
    $factor*=1d+$thisRunRate
    if ($period -le 5) { $cashFlow=$externalAmount[$period-1] }
    elseif ($period -eq 6) { $cashFlow=$externalNextCF }
    else { $cashFlow*=1d+$externalG }
    $explicitPV+=$cashFlow/$factor
}
$terminalPV=$cashFlow*(1d+$externalG)/(($thisRunRate-$externalG)*$factor)
$normalizedVantedge=($explicitPV+$terminalPV+$thisRunExcess)/$fixedShares
$externalP11Nopat=$externalLastEbit*(1d-$externalTax)*(1d+$externalG)
$impliedInvestment=$externalP11Nopat-$externalNextCF
$impliedR=$externalG*$externalP11Nopat/$impliedInvestment
"Vantedge | share-count-only $(Out-Decimal ($externalDCF*$externalShares/$fixedShares) 2) | five August flows mapped to years 1-5, roll through year 10, 9.70%, Gordon-only, model cash/shares $(Out-Decimal $normalizedVantedge 2) | implied Gordon marginal R $(Out-Decimal $impliedR 4)."

$peerCapital=($columbiaEquity[0]-$columbiaLiquidAssets[0]+$columbiaEquity[1]-$columbiaLiquidAssets[1])/2d
$peerOperatingIncomeAfterTax=$columbiaOperatingProfit*(1d-$columbiaTax)
"Columbia benchmark | average operating equity $peerCapital | NOPAT $peerOperatingIncomeAfterTax | return without reserve $(Out-Decimal (100d*$peerOperatingIncomeAfterTax/$peerCapital) 2)% | with reserve $(Out-Decimal (100d*$peerOperatingIncomeAfterTax/($peerCapital+$columbiaCashReserve)) 2)%."
foreach ($caseId in @('A','B','C','D')) {
    $fifth=($results | Where-Object { $_.StartsWith("Ledger | $caseId | 5 | ") }).Split('|')
    $last=($results | Where-Object { $_.StartsWith("Ledger | $caseId | 10 | ") }).Split('|')
    $salesChange=[decimal]$last[3].Trim()-[decimal]$fifth[3].Trim()
    $ebitChange=[decimal]$last[4].Trim()-[decimal]$fifth[4].Trim()
    $p10Investment=[decimal]$last[5].Trim()-[decimal]$last[6].Trim()
    "Economics | $caseId | P5 to P10 incremental or decremental EBIT margin $(Out-Decimal (100d*$ebitChange/$salesChange) 2)% | P10 reinvestment $(Out-Decimal $p10Investment 6)"
}
