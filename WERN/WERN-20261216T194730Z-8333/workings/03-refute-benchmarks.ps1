$ErrorActionPreference='Stop'
# USD millions. Reported filings and the annual forecasts independently rebuilt in this stage.
[decimal]$reportEbit=323.076
[decimal]$disposalGain=88.564
[decimal]$funding=([decimal]1327.550+[decimal]427.5-[decimal]54.196+[decimal]1443.635+[decimal]693.75-[decimal]107.240)/2
[decimal]$netOfTax=0.75
[decimal]$acquisitionPrice=282.8
[decimal]$acqEbit=13.096
[decimal]$synergies=18
[decimal]$huntEBIT=377
[decimal]$huntAssets=(2070+2195)/2
[decimal]$quarterSales=950.508
[decimal]$quarterEbit=16.988
[decimal]$quarterAdjustedEbit=21.0
[decimal]$minDebtRate=0.056
[decimal]$lc=375
'.75 x 100 = 75: ' + ($netOfTax*100)
'ROIC base {0:F4}; reported {1:P4}; normalized {2:P4}; Hunt {3:P4}; FirstFleet alone {4:P4}; all synergies {5:P4}' -f $funding,($reportEbit*$netOfTax/$funding),(($reportEbit-$disposalGain)*$netOfTax/$funding),($huntEBIT*$netOfTax/$huntAssets),($acqEbit*$netOfTax/$acquisitionPrice),(($acqEbit+$synergies)*$netOfTax/$acquisitionPrice)
$segments=Import-Csv .\03-refute-corrected-check.txt -Delimiter '|' -Header Entry,ID,Period,Revenue,Operating,NI,DA,Capex,WC,Other,Borrow,FCFE,Equipment,OtherAssets,IC,Debt,Equity,DF
foreach($caseId in 'A','B','C','D'){
    $rows=@($segments | Where-Object { $_.Entry -eq 'YEAR' -and $_.ID -eq $caseId })
    $p10=$rows[9]
    $p1=$rows[0]
    [decimal]$margin=0
    [decimal]$revenue=0
    [decimal]$ebit=0
    foreach($row in $rows){
        if([int]$row.Period -lt 4){continue}
        $margin+=[decimal]$row.Operating/[decimal]$row.Revenue
        $revenue+=[decimal]$row.Revenue
        $ebit+=[decimal]$row.Operating
    }
    $end=$rows[7]
    $beg=$rows[6]
    [decimal]$aro=[decimal]$end.Revenue*49/365*$lc/[decimal]517.080
    [decimal]$interest=[decimal]$beg.Debt*$minDebtRate+$aro*[decimal].049
    [decimal]$addbacks=[decimal]$end.Operating+[decimal]$end.DA+[decimal]12*[decimal]1.1645449548179703+$aro*[decimal].049
    'PATH {0} | P4-P10 simple {1:P4} and weighted {2:P4} | P1-P10 incremental EBIT margin {3:P4} | P8 coverage {4:F3} | P1 sales / Q3 times 4 {5:P3}' -f $caseId,($margin/7),($ebit/$revenue),(([decimal]$p10.Operating-[decimal]$p1.Operating)/([decimal]$p10.Revenue-[decimal]$p1.Revenue)),($addbacks/$interest),([decimal]$p1.Revenue/(4*$quarterSales)-1)
}


