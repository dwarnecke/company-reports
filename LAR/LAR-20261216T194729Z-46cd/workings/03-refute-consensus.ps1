$ErrorActionPreference='Stop'
[decimal]$shares=173.1
# Undervaluable annual analyst-means table, December 2026 capture.
[decimal[]]$sales=153.50,138.00,93.33
[decimal[]]$earnings=27.06,22.98,18.51
[decimal[]]$calendarDays=365,365,366
[decimal]$priorStub=15
if(([decimal]5*2/10) -ne 1){throw 'Decimal check failed'}
for ($index=0; $index -lt 2; $index++) {
    [decimal]$priorFraction=$priorStub/$calendarDays[$index]
    [decimal]$nextFraction=($calendarDays[$index+1]-$priorStub)/$calendarDays[$index+1]
    [decimal]$revenue=$sales[$index]*$priorFraction+$sales[$index+1]*$nextFraction
    [decimal]$netIncome=$earnings[$index]*$priorFraction+$earnings[$index+1]*$nextFraction
    [decimal]$eps=$netIncome/$shares
    $period=$index+1
    $caseA=(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedule-A.csv'))[$index]
    [decimal]$conditionalGap=$netIncome-[decimal]$caseA.NI
    'P{0} broker feed: revenue {1:F6}; NI {2:F6}; normalized EPS {3:F6}; indicative gap outside minus A {4:F6}; A margin {5:P5}' -f $period,$revenue,$netIncome,$eps,$conditionalGap,([decimal]$caseA.NI/[decimal]$caseA.Revenue)
}
# Same-vendor P1 quarterly illustration. The vendor's FY2027 annual panel separately reports -25.61.
[decimal]$msP1=[decimal]3.852*15/92+[decimal]1.534+[decimal]3.770+[decimal]5.773+[decimal]6.703*77/92
'MarketScreener quarterly panel P1 rebase: NI {0:F6}; normalized EPS {1:F6}' -f $msP1,($msP1/$shares)
'MarketScreener annual panel P1 linear rebase: NI {0:F6}' -f ([decimal]6.559*15/365-[decimal]25.61*350/365)
