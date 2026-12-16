# USD billions. Scenario sales and market sizes are research judgments.
# FY2025 + 9M26 - 9M25 gives filed LTM. The full-perimeter growth reference is
# annualized unaudited nine-month pro forma FY2026, excluding Elisity.
$ltm = [decimal]0.380439
$pfNineMonths = [decimal]0.653453
$pfReference = $pfNineMonths * 4 / 3
$cycleFactor = [decimal]0.864
$today = @{
    Compute = @{ Revenue = [decimal]0.18; Broad = [decimal]65; Vendor = [decimal]2.5 }
    Foundry = @{ Revenue = [decimal]0.50; Broad = [decimal]80 }
    Security = @{ Revenue = [decimal]0.05; Broad = [decimal]8 }
}
# Components are quantum compute, other platform, and external foundry revenue.
$cases = @(
    @{ ID='A1'; P=[decimal]0.15; Five=1.50,0.55,0.65; Ten=6.00,0.90,1.10; Market='Compute'; Addressable10=140; Vendor10=35; Sales10=6.00 },
    @{ ID='A2'; P=[decimal]0.05; Five=1.50,0.55,0.20; Ten=6.00,0.90,0.35; Market='Compute'; Addressable10=140; Vendor10=35; Sales10=6.00 },
    @{ ID='B1'; P=[decimal]0.25; Five=0.72,0.38,0.55; Ten=1.70,0.65,0.85; Market='Compute'; Addressable10=115; Vendor10=16; Sales10=1.70 },
    @{ ID='B2'; P=[decimal]0.05; Five=0.72,0.38,0.20; Ten=1.70,0.65,0.30; Market='Compute'; Addressable10=115; Vendor10=16; Sales10=1.70 },
    @{ ID='C1'; P=[decimal]0.35; Five=0.24,0.31,0.55; Ten=0.25,0.45,0.80; Market='Foundry'; Addressable10=120; Sales10=0.80 },
    @{ ID='C2'; P=[decimal]0.10; Five=0.15,0.45,0.15; Ten=0.15,0.75,0.15; Market='Security'; Addressable10=18; Sales10=0.60 },
    @{ ID='D'; P=[decimal]0.05 }
)
function Get-Total([decimal[]]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += $value }
    return $total
}
function Get-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    $low = [decimal]0
    $high = [decimal]10
    for ($iteration=0; $iteration -lt 65; $iteration++) {
        $mid = ($low + $high) / 2
        $compounded = $start
        for ($year=0; $year -lt $years; $year++) { $compounded *= $mid }
        if ($compounded -gt $end) { $high = $mid } else { $low = $mid }
    }
    return [decimal]::Round((($low + $high) / 2 - 1) * 100, 1)
}
if ((Get-Cagr 100 121 2) -ne 10) { throw 'Known CAGR check failed.' }
$totalProbability = [decimal]0
foreach ($case in $cases) { $totalProbability += $case.P }
if ($totalProbability -ne 1) { throw 'Probabilities must sum to 1.' }
$rows = foreach ($case in $cases) {
    if (-not $case.ContainsKey('Five')) { continue }
    $p5 = Get-Total $case.Five
    $p10 = Get-Total $case.Ten
    $market = $today[$case.Market]
    $vendorShare10 = $null
    if ($case.ContainsKey('Vendor10')) {
        $vendorShare10 = [decimal]::Round([decimal]$case.Sales10 / [decimal]$case.Vendor10 * 100, 2)
    }
    [pscustomobject]@{
        ID=$case.ID; P=$case.P; P5=$p5; P10=$p10
        LTMto5=(Get-Cagr $ltm $p5 5); LTMto10=(Get-Cagr $ltm $p10 10)
        PFto5=(Get-Cagr $pfReference $p5 5); PFto10=(Get-Cagr $pfReference $p10 10)
        P5to10=(Get-Cagr $p5 $p10 5)
        Foundry5BeforeCycle=[decimal]::Round([decimal]$case.Five[2] / $cycleFactor, 3)
        BroadShareNow=[decimal]::Round($market.Revenue / $market.Broad * 100, 2)
        BroadShare10=[decimal]::Round([decimal]$case.Sales10 / [decimal]$case.Addressable10 * 100, 2)
        VendorShare10=$vendorShare10
    }
}
$rows | Select-Object ID,P,P5,P10,LTMto5,LTMto10,PFto5,PFto10,P5to10,Foundry5BeforeCycle | Format-Table -AutoSize
$rows | Select-Object ID,BroadShareNow,BroadShare10,VendorShare10 | Format-Table -AutoSize
'Annualized pro forma revenue, USD bn = ' + [decimal]::Round($pfReference, 3)
'Total probability = ' + $totalProbability
'Current quantum vendor share, percent = ' + [decimal]::Round($today.Compute.Revenue / $today.Compute.Vendor * 100, 2)
'Historical SkyWater trough and recovery margins, percent'
[pscustomobject]@{
    FY2019=[decimal]::Round([decimal]-8971/136725*100,2); FY2020=[decimal]::Round([decimal]-8642/140438*100,2)
    FY19to20ObservedSimpleAverage=[decimal]::Round(([decimal]-8971/136725+[decimal]-8642/140438)*100/2,2)
    FY2022=[decimal]::Round([decimal]-29767/212941*100,2); FY2023=[decimal]::Round([decimal]-14788/286682*100,2)
    FY2024=[decimal]::Round([decimal]6560/342269*100,2)
    FY22to24SimpleAverage=[decimal]::Round(([decimal]-29767/212941+[decimal]-14788/286682+[decimal]6560/342269)*100/3,2)
    FY2025=[decimal]::Round([decimal]-2576/442139*100,2)
} | Format-List
