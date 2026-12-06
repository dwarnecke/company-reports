# AMAT going-concern research sizing. All market and revenue amounts in USD billions.
# Systems proxy: new wafer-fab equipment and separately billed assembly/packaging equipment, excluding test.
# The year labels represent the 12 months ending December 4 of 2029, 2030, 2031, and 2036.
# Fields for each year: market expenditure, Applied Systems proxy share, AGS, Other.
# All path inputs and probabilities are research judgments. Industry forecasts are anchors, not copied through period 10.
$outcomes = @(
    @{ Id='A'; Probability=[decimal]0.40; P3=@(240,0.170,10,1.3); P4=@(222.5,0.170,10,1.25); P5=@(230,0.170,11,1.5); P10=@(300,0.175,16,2) }
    @{ Id='B'; Probability=[decimal]0.25; P3=@(240,0.190,11.5,1.4); P4=@(222.5,0.190,11.5,1.3); P5=@(230,0.190,13,1.5); P10=@(300,0.205,21,2) }
    @{ Id='C'; Probability=[decimal]0.15; P3=@(240,0.153,9.8,1.3); P4=@(222.5,0.147,9.4,1.2); P5=@(230,0.143,9,1.2); P10=@(300,0.120,11,1.5) }
    @{ Id='D'; Probability=[decimal]0.07; P3=@(240,0.140,9.5,1.3); P4=@(222.5,0.133,9,1.2); P5=@(230,0.133,9,1.3); P10=@(300,0.140,14,1.5) }
    @{ Id='E'; Probability=[decimal]0.05; P3=@(185,0.170,9,1.2); P4=@(171.5,0.170,8.8,1.1); P5=@(175,0.170,9,1.2); P10=@(225,0.175,12.5,1.5) }
    @{ Id='F'; Probability=[decimal]0.05; P3=@(240,0.170,10,1.3); P4=@(90,0.150,6,1); P5=@(175,0.155,8,1); P10=@(265,0.168,13,1.5) }
    @{ Id='G'; Probability=[decimal]0.01 }
    @{ Id='H'; Probability=[decimal]0.02; P3=@(240,0.100,6.5,1.2); P4=@(222.5,0.100,6.5,1.1); P5=@(230,0.157,9.5,1.4); P10=@(300,0.167,15,1.8) }
)

[decimal]$check=100/([decimal]1.1*[decimal]1.1)
if ([math]::Round($check,4) -ne [decimal]82.6446) { throw 'Decimal check failed' }

[decimal]$probabilityTotal=0
foreach ($outcome in $outcomes) { $probabilityTotal += $outcome.Probability }
if ($probabilityTotal -ne [decimal]1) { throw "Probability total is $probabilityTotal" }
"Probability total: {0:N2}" -f $probabilityTotal

$rows = foreach ($outcome in $outcomes) {
    if ($outcome.Id -eq 'G') { continue }
    foreach ($period in @('P3','P4','P5','P10')) {
        $market, $share, $service, $other = $outcome[$period]
        [decimal]$system = [decimal]$market*[decimal]$share
        [pscustomobject]@{
            Id=$outcome.Id
            Period=$period
            Market=[decimal]$market
            SystemsShare=('{0:P1}' -f [decimal]$share)
            Systems=[math]::Round($system,2)
            Services=[decimal]$service
            Other=[decimal]$other
            Revenue=[math]::Round($system+[decimal]$service+[decimal]$other,2)
        }
    }
}
$rows | Format-Table -AutoSize
