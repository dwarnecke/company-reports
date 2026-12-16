$ErrorActionPreference='Stop'
# Inputs in USD millions. Undervaluable historical fiscal consensus, 2027/28 columns.
# TickerBase Dec 13 (Yahoo Finance/LSEG) Q4 2026 revenue and EPS for the opening stub.
$shares=[decimal]24.154951
$annualRevenue=@([decimal]529.66,[decimal]562.66)
$annualNI=@([decimal]85.07,[decimal]99.56)
$quarterRevenue=[decimal]128.60
$quarterEPS=[decimal]0.77
$decemberDays=[decimal]15
$quarterDays=92
$yearDays=@(365,366)
$pA=[decimal]0.40
$pB=[decimal]0.55
$a=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-a.csv')
$b=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-b.csv')
$basisOmitted=$null

if ((10*[decimal]3.5/7) -ne 5) { throw 'Known decimal calculation failed' }
$prevRevenue=$quarterRevenue
$prevNI=$quarterEPS*$shares
$prevDays=$quarterDays
for ($i=0; $i -lt 2; $i++) {
    $kept=1-$decemberDays/$yearDays[$i]
    $revenue=$annualRevenue[$i]*$kept+$prevRevenue*$decemberDays/$prevDays
    $income=$annualNI[$i]*$kept+$prevNI*$decemberDays/$prevDays
    $bRevenue=[decimal]$b[$i].NetRevenue
    $bIncome=[decimal]$b[$i].CommonNI
    $aRevenue=[decimal]$a[$i].NetRevenue
    $aIncome=[decimal]$a[$i].CommonNI
    $twoCaseRevenue=$pA*$aRevenue+$pB*$bRevenue
    $twoCaseIncome=$pA*$aIncome+$pB*$bIncome
    $gap=$income-$bIncome
    $scale=($revenue-$bRevenue)*$bIncome/$bRevenue
    $residual=$gap-$scale
    if ([math]::Abs(($scale+$residual)-$gap) -gt [decimal]0.000000001) { throw 'Gap arithmetic failed' }
    'P{0} | Consensus reported-NI proxy | {1:F6} | {2:F6} | {3:F6}' -f ($i+1),$revenue,$income,($income/$shares)
    'P{0} | A/B partial weighted | {1:F6} | {2:F6} | {3:F6}' -f ($i+1),$twoCaseRevenue,$twoCaseIncome,($twoCaseIncome/$shares)
    'P{0} | A/B conditional weighted | {1:F6} | {2:F6} | {3:F6}' -f ($i+1),($twoCaseRevenue/($pA+$pB)),($twoCaseIncome/($pA+$pB)),($twoCaseIncome/($pA+$pB)/$shares)
    'P{0} | Outcome B | {1:F6} | {2:F6} | {3:F6}' -f ($i+1),$bRevenue,$bIncome,($bIncome/$shares)
    'P{0} | Income gap {1:F6} | scale {2:F6} | margin plus unidentified basis {3:F6}' -f ($i+1),$gap,$scale,$residual
    $prevRevenue=$annualRevenue[$i]
    $prevNI=$annualNI[$i]
    $prevDays=$yearDays[$i]
}
