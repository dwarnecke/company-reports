$ErrorActionPreference = 'Stop'

# Nominal USD millions of consolidated net revenue after funding costs.
$base = [decimal]471.798
$fy18 = [decimal]250.020
$fy22 = [decimal]484.560
$fy23 = [decimal]418.252
$fy25 = [decimal]439.000

# Judgmental middle-case segment contributions: Banking, Factoring, Payments, Intelligence, Corporate.
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]0.40; P5 = 310,240,150,25,-5; P10 = 390,390,270,55,-5 },
    @{ Id = 'B'; Probability = [decimal]0.55; P5 = 305,135,90,10,-5; P10 = 380,155,105,15,-5 },
    @{ Id = 'C'; Probability = [decimal]0.05 }
)

# Sources: October 2026 shareholder letter, ATA 2035 forecast, and December 11 Fed H.8. Market amounts in USD billions.
$processedQuarters = 15.132596,13.492237,11.014040,10.995478
$processedInvoicesMillions = 9.467000,9.086400,8.220371,9.053274
$brokeredToday = [decimal]145
$brokeredP10 = [decimal]230
$truckToday = [decimal]936.4
$truckP10 = [decimal]1530
$bankLoansToday = [decimal]14311.7
$bankMarketGrowth = [decimal]0.04
$bankLoansTFINToday = [decimal]3.446431
$bankLoansTFINP10 = [decimal]5.8
$paymentsSettledP10 = [decimal]125
$paymentsInvoicesP10 = [decimal]70

function Get-DecSum($values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += [decimal]$value }
    $total
}

function Get-DecimalCagr([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$lower = 0
    [decimal]$upper = 2
    $target = $end / $start
    for ($step = 0; $step -lt 50; $step++) {
        [decimal]$rateFactor = ($lower + $upper) / 2
        [decimal]$accumulated = 1
        for ($year = 0; $year -lt $years; $year++) { $accumulated *= $rateFactor }
        if ($accumulated -lt $target) { $lower = $rateFactor } else { $upper = $rateFactor }
    }
    100 * (($lower + $upper) / 2 - 1)
}

if ([math]::Abs((Get-DecimalCagr 100 121 2) - [decimal]10) -gt [decimal]0.000001) { throw 'CAGR check failed.' }
$totalProbability = Get-DecSum ($outcomes | ForEach-Object { $_.Probability })
if ($totalProbability -ne 1) { throw 'Probabilities must sum to 1.' }

foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.P5) { continue }
    $p5 = Get-DecSum $outcome.P5
    $p10 = Get-DecSum $outcome.P10
    '{0} | P5 {1:N0} | P10 {2:N0} | annual growth P1–5 {3:N2}% | P1–10 {4:N2}% | P6–10 {5:N2}%' -f $outcome.Id,$p5,$p10,(Get-DecimalCagr $base $p5 5),(Get-DecimalCagr $base $p10 10),(Get-DecimalCagr $p5 $p10 5)
}
'Company history: FY18–FY25 {0:N2}% | FY22–FY25 {1:N2}% | FY23–FY25 {2:N2}% | TTM vs FY25 {3:N2}% difference' -f (Get-DecimalCagr $fy18 $fy25 7),(Get-DecimalCagr $fy22 $fy25 3),(Get-DecimalCagr $fy23 $fy25 2),(100 * ($base/$fy25-1))
$processed = Get-DecSum $processedQuarters
$invoices = Get-DecSum $processedInvoicesMillions
[decimal]$bankLoansP10 = $bankLoansToday
1..10 | ForEach-Object { $bankLoansP10 *= 1 + $bankMarketGrowth }
'Payments volume ${0:N3}bn across {1:N2}m invoices; brokered share proxy today {2:N1}%, P10 {3:N1}%; all-truck shares {4:N1}%, {5:N1}%' -f $processed,$invoices,(100*$processed/$brokeredToday),(100*$paymentsSettledP10/$brokeredP10),(100*$processed/$truckToday),(100*$paymentsSettledP10/$truckP10)
'Across broad loan book today ${0:N2}tn, P10 ${1:N2}tn; Banking share proxies {2:N3}%, {3:N3}%' -f ($bankLoansToday/1000),($bankLoansP10/1000),(100*$bankLoansTFINToday/$bankLoansToday),(100*$bankLoansTFINP10/$bankLoansP10)
'P10 average processed invoice ${0:N0}, today ${1:N0}; probability sum {2:N2}' -f (1000*$paymentsSettledP10/$paymentsInvoicesP10),(1000*$processed/$invoices),$totalProbability
