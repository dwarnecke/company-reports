$ErrorActionPreference = 'Stop'

# Period amounts and market denominators in USD millions.
$revenueLtm = [decimal]29.308
$marketToday = [decimal]80025
$marketP10 = [decimal]180000
$quantumToday = [decimal]2000
$cases = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.20; P5=[decimal]750; P10=[decimal]4000; QuantumP10=[decimal]32000 }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.25; P5=[decimal]350; P10=[decimal]1400; QuantumP10=[decimal]20000 }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.30; P5=[decimal]200; P10=[decimal]375; QuantumP10=[decimal]5000 }
    [pscustomobject]@{ ID='D'; Probability=[decimal]0.20; P5=[decimal]100; P10=[decimal]150; QuantumP10=[decimal]20000 }
    [pscustomobject]@{ ID='E'; Probability=[decimal]0.05; P5=$null; P10=$null; QuantumP10=$null }
)

function Get-CompoundFactor([decimal]$factor, [int]$years) {
    $product = [decimal]1
    for ($year = 0; $year -lt $years; $year++) { $product *= $factor }
    $product
}
function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $target = $end / $start
    $low = [decimal]0
    $high = [decimal]3
    while ((Get-CompoundFactor $high $years) -lt $target) { $high *= 2 }
    for ($iteration = 0; $iteration -lt 65; $iteration++) {
        $mid = ($low + $high) / 2
        if ((Get-CompoundFactor $mid $years) -lt $target) { $low = $mid } else { $high = $mid }
    }
    ($low + $high) / 2 - 1
}
if ((Get-CompoundFactor 1.1 2) -ne [decimal]1.21) { throw 'Known compound factor failed.' }
if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 12) -ne [decimal]0.1) { throw 'Known CAGR failed.' }

$totalProbability = [decimal]0
foreach ($case in $cases) { $totalProbability += $case.Probability }
if ($totalProbability -ne [decimal]1) { throw 'Probabilities must sum to one.' }

$rows = foreach ($case in $cases | Where-Object { $null -ne $_.P5 }) {
    [pscustomobject]@{
        ID=$case.ID
        Probability=('{0:P0}' -f $case.Probability)
        P5=$case.P5
        P10=$case.P10
        CAGRto5=('{0:P1}' -f (Get-AnnualGrowth $revenueLtm $case.P5 5))
        CAGRto10=('{0:P1}' -f (Get-AnnualGrowth $revenueLtm $case.P10 10))
        CAGR5to10=('{0:P1}' -f (Get-AnnualGrowth $case.P5 $case.P10 5))
        BroadToday=('{0:P3}' -f ($revenueLtm / $marketToday))
        BroadP10=('{0:P3}' -f ($case.P10 / $marketP10))
        QuantumToday=('{0:P2}' -f ($revenueLtm / $quantumToday))
        QuantumP10=('{0:P2}' -f ($case.P10 / $case.QuantumP10))
    }
}
$rows | Select-Object ID,Probability,P5,P10,CAGRto5,CAGRto10,CAGR5to10 | Format-Table -AutoSize | Out-String -Width 160
$rows | Select-Object ID,BroadToday,BroadP10,QuantumToday,QuantumP10 | Format-Table -AutoSize | Out-String -Width 160
'Probability total: {0:P0}' -f $totalProbability
'Broad proxy implied CAGR: {0:P2}' -f (Get-AnnualGrowth $marketToday $marketP10 10)
