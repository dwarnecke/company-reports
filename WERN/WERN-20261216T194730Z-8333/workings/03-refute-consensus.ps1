$ErrorActionPreference='Stop'

# MarketScreener, December 16, 2026, Annual and Quarterly Projected Income Statement.
# USD millions. A quoted EPS is not used to calculate net income.
[decimal]$q4Fy26Revenue=963.8
[decimal]$q4Fy26NI=12.01
[decimal]$fy27Revenue=3966
[decimal]$fy27NI=112.8
[decimal]$q4Fy27Revenue=1007
[decimal]$q4Fy27NI=38.95
[decimal]$fy28Revenue=4181
[decimal]$fy28NI=167.8
[decimal]$shares=60.305156
[decimal]$exitStub=[decimal]15/92
[decimal]$fy28Inside=[decimal]351/366
$prob=[ordered]@{A=[decimal]0.55;B=[decimal]0.20;C=[decimal]0.15;D=[decimal]0.07;E=[decimal]0.03}

# December 17, 2026 to December 16, 2027 is 365 days;
# December 17, 2027 to December 16, 2028 is 366 days.
$outside=@{
  1=@{Revenue=$fy27Revenue+$exitStub*($q4Fy26Revenue-$q4Fy27Revenue);NI=$fy27NI+$exitStub*($q4Fy26NI-$q4Fy27NI)}
  2=@{Revenue=$fy28Revenue*$fy28Inside+$q4Fy27Revenue*$exitStub;NI=$fy28NI*$fy28Inside+$q4Fy27NI*$exitStub}
}
$rows=Import-Csv .\03-refute-corrected-check.txt -Delimiter '|' -Header Entry,ID,P,Revenue,EBIT,NI
if([decimal]60.3*[decimal]2 -ne [decimal]120.6){throw 'Known multiplication failed'}
foreach($period in 1,2){
    $a=$rows | Where-Object { $_.Entry -eq 'YEAR' -and $_.ID -eq 'A' -and $_.P -eq "$period" }
    [decimal]$weightedRevenue=0
    [decimal]$weightedEarnings=0
    foreach($id in 'A','B','C','D'){
        $line=$rows | Where-Object { $_.Entry -eq 'YEAR' -and $_.ID -eq $id -and $_.P -eq "$period" }
        $weightedRevenue+=[decimal]$line.Revenue*$prob[$id]
        $weightedEarnings+=[decimal]$line.NI*$prob[$id]
    }
    $consensus=$outside[$period]
    [decimal]$gap=$consensus.NI-[decimal]$a.NI
    [decimal]$scale=($consensus.Revenue-[decimal]$a.Revenue)*[decimal]$a.NI/[decimal]$a.Revenue
    [decimal]$unresolved=$gap-$scale
    "P$period"
    'CONSENSUS|{0:F2}|{1:F2}|{2:F3}' -f $consensus.Revenue,$consensus.NI,($consensus.NI/$shares)
    'WEIGHTED|{0:F2}|{1:F2}|{2:F3}' -f $weightedRevenue,$weightedEarnings,($weightedEarnings/$shares)
    'A|{0:F2}|{1:F2}|{2:F3}' -f [decimal]$a.Revenue,[decimal]$a.NI,([decimal]$a.NI/$shares)
    'GAP|{0:F4}|Basis unavailable|{1:F4}|Margin plus basis {2:F4}' -f $gap,$scale,$unresolved
}


