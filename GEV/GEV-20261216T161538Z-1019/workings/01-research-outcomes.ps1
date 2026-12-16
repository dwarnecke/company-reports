$ErrorActionPreference = 'Stop'

# Revenue in USD billions. Annual electricity in PWh, 1 PWh = 1,000 TWh.
$baseRevenue = [decimal]44.040
$baseWorldPower = [decimal]33
$baseLinkedShare = [decimal]0.25
$fiscalRevenue = [decimal[]]@(29.654, 33.239, 34.935, 38.068)
$priorNineMonthsRevenue = [decimal[]]@(24.376, 27.112)
$peerRevenue = [decimal[]]@(31.1,44.2) # Siemens Energy FY23 and FY26, filed EUR billions; same-currency ratio only.
$cases = @(
    @{ ID='A'; Probability=[decimal]0.45; P5=@(36,24,8,-1); P10=@(38,31,10,-1); World=44; LinkedShare=[decimal]0.24; GasPeak=90; GasTrough=48 },
    @{ ID='B'; Probability=[decimal]0.20; P5=@(42,28,9,-1); P10=@(51,40,11,-1); World=47; LinkedShare=[decimal]0.27; GasPeak=125; GasTrough=68 },
    @{ ID='C'; Probability=[decimal]0.15; P5=@(29,25,8,-1); P10=@(27,34,9,-1); World=43; LinkedShare=[decimal]0.21; GasPeak=90; GasTrough=42 },
    @{ ID='D'; Probability=[decimal]0.10; P5=@(36,22,8,-1); P10=@(38,28,10,-1); World=44; LinkedShare=[decimal]0.24; GasPeak=90; GasTrough=48 },
    @{ ID='E'; Probability=[decimal]0.05; P5=@(37,25,8,-1); P10=@(46,34,10,-1); World=45; LinkedShare=[decimal]0.26; GasPeak=90; GasTrough=48 },
    @{ ID='F'; Probability=[decimal]0.04; P5=@(32,24,8,-1); P10=@(28,30,10,-1); World=44; LinkedShare=[decimal]0.23; GasPeak=90; GasTrough=48 },
    @{ ID='G'; Probability=[decimal]0.01 }
)

function Get-Total([array]$items) {
    $total = [decimal]0
    foreach ($item in $items) { $total += [decimal]$item }
    return $total
}

function Get-Growth([decimal]$start, [decimal]$end, [int]$years) {
    $targetMultiple = $end / $start
    $lower = [decimal]0
    $upper = [decimal]2
    foreach ($iteration in 1..60) {
        $middle = ($lower + $upper) / 2
        $multiple = [decimal]1
        foreach ($year in 1..$years) { $multiple *= $middle }
        if ($multiple -lt $targetMultiple) { $lower = $middle } else { $upper = $middle }
    }
    return (($lower + $upper) / 2 - 1)
}

if ((Get-Growth 100 121 2).ToString('P4') -ne ([decimal]0.1).ToString('P4')) { throw 'Growth test failed.' }
$probabilityTotal = Get-Total ($cases | ForEach-Object { $_.Probability })
if ($probabilityTotal -ne 1) { throw 'Outcome probabilities must sum to one without rescaling.' }
'Probability total: {0:N2}; 2026 world electricity PWh {1}, using GE equipment {2:N2}' -f $probabilityTotal,$baseWorldPower,($baseLinkedShare*$baseWorldPower)
'Historical growth FY22-FY25 {0:P1}; FY23-FY25 {1:P1}; FY24-FY25 {2:P1}; TTM relative to FY25 {3:P1}' -f (Get-Growth $fiscalRevenue[0] $fiscalRevenue[3] 3),(Get-Growth $fiscalRevenue[1] $fiscalRevenue[3] 2),(Get-Growth $fiscalRevenue[2] $fiscalRevenue[3] 1),(Get-Growth $fiscalRevenue[3] $baseRevenue 1)
$priorTtmRevenue = $fiscalRevenue[2] + $priorNineMonthsRevenue[1] - $priorNineMonthsRevenue[0]
'Previous September TTM revenue {0:N3}; current September TTM YoY {1:P1}; Siemens Energy FY23-FY26 CAGR {2:P1}' -f $priorTtmRevenue,(Get-Growth $priorTtmRevenue $baseRevenue 1),(Get-Growth $peerRevenue[0] $peerRevenue[1] 3)
foreach ($case in $cases) {
    if ($null -eq $case.P5) { continue }
    $revenue5 = Get-Total $case.P5
    $revenue10 = Get-Total $case.P10
    '{0}: P={1:N2}; P5={2} ({3:P1}); P10={4} ({5:P1}); P5-P10 growth {6:P1}; GE-linked world PWh {7:N1} of {8}; gas order drawdown {9:P0}' -f $case.ID,$case.Probability,$revenue5,(Get-Growth $baseRevenue $revenue5 5),$revenue10,(Get-Growth $baseRevenue $revenue10 10),(Get-Growth $revenue5 $revenue10 5),($case.World*$case.LinkedShare),$case.World,(1-[decimal]$case.GasTrough/[decimal]$case.GasPeak)
}
