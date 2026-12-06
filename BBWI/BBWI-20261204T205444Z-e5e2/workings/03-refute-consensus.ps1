$ErrorActionPreference = 'Stop'
# MarketScreener NYSE company finances, annual and quarterly projected income statements.
# Snapshot retrieved Dec 4, 2026. None of these inputs enters the valuation.
$shares = [decimal]198.824759
$earlyQuarter = [decimal]0.32
$lateQuarter = 1-$earlyQuarter
$quarterEnds = @{
    Jan2027=@{Sales=[decimal]2655; NI=[decimal]312}
    Jan2028=@{Sales=[decimal]2701; NI=[decimal]341.4}
}
$heads = @{
    Jan2028=@{Sales=([decimal]1375+1521+1598); NI=([decimal]64.4+60.28+46.63)}
    Jan2029=@{Sales=([decimal]1387+1553+1643); NI=([decimal]84.25+71.65+57.4)}
}
$annualLate = @{Sales=[decimal]7370; NI=[decimal]594.3}
$annualVendorEPS = @([decimal]2.981,[decimal]2.702,[decimal]3.141)
$annualVendorNetIncome = @([decimal]607.7,[decimal]526.6,[decimal]594.3)
$quarterEnds['Jan2029'] = @{
    Sales=$annualLate.Sales-$heads['Jan2029'].Sales
    NI=$annualLate.NI-$heads['Jan2029'].NI
}
$forecasts = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected.csv')
$weights = @{A=[decimal]0.50; B=[decimal]0.20; C=[decimal]0.25}
$explicitBasis = [decimal]0 # Identified FY26 one-offs predate P1; EPS uses the common denominator.
$consensusRows = @()
$gapRows = @()
$headKeys = @('Jan2028','Jan2029')
$openingKeys = @('Jan2027','Jan2028')
for($p=1;$p -le 2;$p++){
    $start = $quarterEnds[$openingKeys[$p-1]]
    $head = $heads[$headKeys[$p-1]]
    $finish = $quarterEnds[$headKeys[$p-1]]
    $sales = $start.Sales*$lateQuarter + $head.Sales + $finish.Sales*$earlyQuarter
    $ni = $start.NI*$lateQuarter + $head.NI + $finish.NI*$earlyQuarter
    $baseA = @($forecasts|Where-Object {$_.ID -eq 'A' -and [int]$_.P -eq $p})[0]
    $mostSales = [decimal]$baseA.Sales
    $mostNI = [decimal]$baseA.NI
    $mass = [decimal]0
    $modelSales = [decimal]0
    $modelNI = [decimal]0
    foreach($f in $forecasts|Where-Object {[int]$_.P -eq $p}){
        $prob = $weights[$f.ID]
        $mass += $prob
        $modelSales += $prob*[decimal]$f.Sales
        $modelNI += $prob*[decimal]$f.NI
    }
    $modelSales /= $mass
    $modelNI /= $mass
    $consensusRows += @(
        [pscustomobject]@{P=$p; Series='Quarterly calendarized consensus'; Revenue=$sales; NI=$ni; EPS=$ni/$shares},
        [pscustomobject]@{P=$p; Series='Most likely outcome A'; Revenue=$mostSales; NI=$mostNI; EPS=$mostNI/$shares},
        [pscustomobject]@{P=$p; Series='Probability-weighted conditional on going concern'; Revenue=$modelSales; NI=$modelNI; EPS=$modelNI/$shares}
    )
    $gap = $ni-$mostNI
    $scale = ($sales-$mostSales)*($mostNI/$mostSales)
    $residual = $gap-$scale-$explicitBasis
    if([math]::Abs($gap-$scale-$explicitBasis-$residual) -gt [decimal]0.000000001){throw 'Gap does not reconcile.'}
    $gapRows += [pscustomobject]@{P=$p; NIgap=$gap; IdentifiedBasis=$explicitBasis; Scale=$scale; ResidualIncludingUnidentifiedBasis=$residual}
}
$consensusRows|Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -Encoding UTF8 -NoTypeInformation
$gapRows|Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -Encoding UTF8 -NoTypeInformation
$consensusRows|Format-Table P,Series,@{n='Revenue';e={'{0:F3}'-f $_.Revenue}},@{n='Net income';e={'{0:F3}'-f $_.NI}},@{n='EPS';e={'{0:F3}'-f $_.EPS}} -AutoSize
$gapRows|Format-Table P,@{n='NI gap';e={'{0:F3}'-f $_.NIgap}},IdentifiedBasis,@{n='Scale';e={'{0:F3}'-f $_.Scale}},@{n='Residual';e={'{0:F3}'-f $_.ResidualIncludingUnidentifiedBasis}} -AutoSize
'FY Jan 2029 implied fourth quarter sales {0}, net income {1}' -f $quarterEnds['Jan2029'].Sales,$quarterEnds['Jan2029'].NI
for($i=0;$i -lt 3;$i++){'FY Jan {0}: implied EPS denominator {1:F3}, not a verified share count' -f (2027+$i),($annualVendorNetIncome[$i]/$annualVendorEPS[$i])}
$baseP2=@($forecasts|Where-Object {$_.ID -eq 'A' -and [int]$_.P -eq 2})[0]
$uncycledSales=[decimal]$baseP2.Sales/[decimal]0.95
$unshockedDelta=$uncycledSales-[decimal]$baseP2.Sales
$unshockedDirectDelta=[decimal]$baseP2.Direct/[decimal]0.95-[decimal]$baseP2.Direct
$noCycleEBIT=[decimal]$baseP2.EBIT+$unshockedDelta*(1-[decimal]0.407-[decimal]0.045-[decimal]0.074-[decimal]0.043-[decimal]0.028)+[decimal]$baseP2.Sales*[decimal]0.0185-[decimal]0.025*$unshockedDirectDelta
'Unshocked P2 A diagnostic: sales {0:F3}, EBIT {1:F3}, NI {2:F3}' -f $uncycledSales,$noCycleEBIT,(($noCycleEBIT-[decimal]$baseP2.Interest)*[decimal]0.745)

