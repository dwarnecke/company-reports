$ErrorActionPreference = 'Stop'

# USD billions unless indicated; filing values in original currency.
$calendarSales23 = 34.124
$calendarSales24 = 45.043
$calendarSales25 = 65.179
$lilly9m25 = 45.887
$lilly9m26 = 67.170
$tirzepatide25 = @(22.965,13.542)
$tirzepatide9m25 = @(15.556,9.281)
$tirzepatide9m26 = @(29.328,14.440)
$lillyCardiometabolicFY25 = 48.221
$lillyCardiometabolic9m25 = 33.729
$lillyCardiometabolic9m26 = 53.877
$jardianceMilestone = 0.410
$nonMarketAndOverlapAllowance = 3.0    # Judgment: non-diabetes and duplicate alliance receipts
$novoQ425DKKBn = 73.795
$novo9m26DiabetesDKKBn = 142.910
$novo9m26ObesityDKKBn = 70.210
$fxUSDPerEUR = 1.0704
$fxDKKPerEUR = 7.4756
$otherMedicines0 = 22.0    # Other manufacturers, including older treatment
$surgeryAndServices0 = 7.0

# Scenario middle cases. Patient equivalents are millions of paid full-year courses, price is
# thousand USD per equivalent. The last two dollar columns reconcile consolidated revenue.
$cases = @(
    @{ID='A'; Probability=0.40; Y5=142; Core10=127; Other10=40; Courses=85; NetPrice=2.40; Older=31; Services=10; Basis='Foundayo and successor sales offset routine price concessions and loss of exclusivity.'}
    @{ID='B'; Probability=0.15; Y5=180; Core10=185; Other10=50; Courses=100; NetPrice=2.70; Older=32; Services=13; Basis='Clinical outcomes support broader use and a better treatment mix.'}
    @{ID='C'; Probability=0.20; Y5=112; Core10=82; Other10=38; Courses=70; NetPrice=1.95; Older=33.5; Services=10; Basis='Lower paid duration and net price restrict Lilly dollars despite access gains.'}
    @{ID='D'; Probability=0.10; Y5=122; Core10=76; Other10=37; Courses=85; NetPrice=2.40; Older=31; Services=10; Basis='Competitors take volume in a market the same size as A.'}
    @{ID='E'; Probability=0.10; Y5=102; Core10=65; Other10=38; Courses=80; NetPrice=2.00; Older=34; Services=11; Basis='Early same-molecule entry cuts net price and shifts volume outside Lilly.'}
    @{ID='F'; Probability=0.04; Y5=76; Core10=55; Other10=35; Courses=45; NetPrice=1.70; Older=34.5; Services=14; Basis='Class restrictions reduce eligibility and shift treatment toward substitutes.'}
    @{ID='G'; Probability=0.01; Y5=$null}
)

function Get-Cagr($start, $end, $years) { [Math]::Pow($end / $start, 1.0 / $years) - 1 }
function Get-Sum($entries) { ($entries | Measure-Object -Sum).Sum }

$ttm = $calendarSales25 + $lilly9m26 - $lilly9m25
$lillyMarketSubset = [Math]::Round($lillyCardiometabolicFY25 + $lillyCardiometabolic9m26 - $lillyCardiometabolic9m25 - $jardianceMilestone - $nonMarketAndOverlapAllowance)
$tirzepatideTTM = (Get-Sum $tirzepatide25) + (Get-Sum $tirzepatide9m26) - (Get-Sum $tirzepatide9m25)
$novoTTM = ($novoQ425DKKBn + $novo9m26DiabetesDKKBn + $novo9m26ObesityDKKBn) * $fxUSDPerEUR / $fxDKKPerEUR
$market0 = [Math]::Round($lillyMarketSubset + $novoTTM + $otherMedicines0 + $surgeryAndServices0)
$share0 = $lillyMarketSubset / $market0
$total = [decimal]0
foreach ($case in $cases) {
    $p = [decimal]$case.Probability
    if ($p -lt 0.01 -or ($p -ge 0.10 -and $p % 0.05 -ne 0)) { throw "Invalid probability for $($case.ID)" }
    $total += $p
}
if ($total -ne 1) { throw 'Probabilities must total exactly one.' }

Write-Output '| ID | Period-5 revenue | Period-10 revenue | Main market today / P10 | Lilly share today / P10 | Basis and annual growth, TTM to P5 / P5 to P10 / TTM to P10 |'
Write-Output '|---|---:|---:|---|---|---|'
foreach ($case in $cases) {
    if ($null -eq $case.Y5) {
        Write-Output '| G | N/A | N/A | Market can continue | Pre-event share as above | Creditors determine the restructuring or sale outcome. |'
        continue
    }
    $market10 = $case.Courses * $case.NetPrice + $case.Older + $case.Services
    $y10 = $case.Core10 + $case.Other10
    $share10 = $case.Core10 / $market10
    $growth = '{0:P1} / {1:P1} / {2:P1}' -f (Get-Cagr $ttm $case.Y5 5),(Get-Cagr $case.Y5 $y10 5),(Get-Cagr $ttm $y10 10)
    Write-Output ('| {0} | ${1}bn | ${2}bn | ${3}bn / ${4}bn | {5:P0} / {6:P0} | {7} P10 Lilly main market ${8}bn, other ${9}bn. {10}. |' -f $case.ID,$case.Y5,$y10,$market0,$market10,$share0,$share10,$case.Basis,$case.Core10,$case.Other10,$growth)
}

Write-Output ''
Write-Output ('TTM tirzepatide: ${0:N3}bn; share of Lilly total: {1:P1}.' -f $tirzepatideTTM,($tirzepatideTTM / $ttm))
Write-Output ('Novo adjusted main market TTM: DKK {0:N3}bn, ${1:N2}bn.' -f ($novoQ425DKKBn + $novo9m26DiabetesDKKBn + $novo9m26ObesityDKKBn),$novoTTM)
Write-Output ('Historical revenue growth 2023-25 CAGR {0:P1}; FY24 {1:P1}; FY25 {2:P1}; FY25 to TTM level change {3:P1}.' -f (Get-Cagr $calendarSales23 $calendarSales25 2),($calendarSales24/$calendarSales23-1),($calendarSales25/$calendarSales24-1),($ttm/$calendarSales25-1))
Write-Output ('Probability sum {0:N2}.' -f $total)
