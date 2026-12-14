$ErrorActionPreference = 'Stop'

# USD millions. Historical figures from the FY25 10-K, Q3 FY26 10-Q and FY24 10-K.
$ltmRevenue = [decimal]669.388
$ltmMissileMarkets = [decimal]178.563 + [decimal]226.318
$fy22Revenue = [decimal]226.310299
$fy23Revenue = [decimal]280.705
$fy24Revenue = [decimal]345.251
$fy25Revenue = [decimal]471.500
$fy22WorkingCapitalMovements = @(-21.709094,-13.121436,2.167145,-8.773355,8.648060,11.321314)
$fy25OperatingIncome = [decimal]72.942
$ltmOperatingIncome = [decimal]109.097
$nominalTax = [decimal]0.25
$fy25Equity = [decimal]382.691
$fy25Debt = [decimal]506.767
$fy25Cash = [decimal]33.959
$fy25FinanceLeases = [decimal]81.396
$q326Equity = [decimal]441.760
$q326Debt = [decimal]866.223
$q326Cash = [decimal]68.168
$q326FinanceLeases = [decimal]130.771
$acquisitionEnterpriseValue = [decimal]453
$initialAcquisitionEbitda = [decimal]46
$q2AnnualizedAcquisitionEbitda = [decimal]58
$initialTermPrincipal = [decimal]864
$q3TermBalance = [decimal]861.803
$quarterlyTermAmortizationRate = [decimal]0.0025
$installmentsThroughMarch2032 = 22

# FY26 DoD budget request, missiles and munitions aggregate.
$currentMarket = [decimal]35700
# Nominal USD millions. Judgments are midpoint outcomes, inclusive of an interim cycle.
$scenarios = @(
    [pscustomobject]@{ Id='A'; Probability=[decimal]0.40; Period5=1400; Period10=2200; Period10Missile=1450; Period10Market=65000 }
    [pscustomobject]@{ Id='B'; Probability=[decimal]0.20; Period5=2050; Period10=4100; Period10Missile=2750; Period10Market=90000 }
    [pscustomobject]@{ Id='C'; Probability=[decimal]0.20; Period5=950; Period10=1200; Period10Missile=730; Period10Market=65000 }
    [pscustomobject]@{ Id='E'; Probability=[decimal]0.15; Period5=1020; Period10=1350; Period10Missile=800; Period10Market=42000 }
)
$defaultProbability = [decimal]0.05
# Census AIES shipments, BEA space-transportation gross output, and 2002 Census.
$cycles = @(
    [pscustomobject]@{ Period='2020-2022 Census'; Peak=[decimal]23.305028; Trough=[decimal]14.851952; Last=[decimal]23.185369 }
    [pscustomobject]@{ Period='2015-2018 BEA nominal'; Peak=[decimal]19.788; Trough=[decimal]16.970; Last=[decimal]18.224 }
    [pscustomobject]@{ Period='2015-2018 BEA real'; Peak=[decimal]19.722; Trough=[decimal]16.672; Last=[decimal]17.826 }
    [pscustomobject]@{ Period='1998-2001 Census'; Peak=[decimal]16.475701; Trough=[decimal]11.894458; Last=[decimal]12.288627 }
    [pscustomobject]@{ Period='1998-2001 capex'; Peak=[decimal]700.155; Trough=[decimal]271.628; Last=[decimal]359.918 }
    [pscustomobject]@{ Period='1998-2001 production worker hours'; Peak=[decimal]34.839; Trough=[decimal]23.701; Last=[decimal]26.441 }
)

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $target = $End / $Start
    $lower = [decimal]0
    $upper = [decimal]1
    while ($upper -lt $target) {
        $upper *= 2
    }
    for ($attempt = 0; $attempt -lt 75; $attempt++) {
        $candidate = ($lower + $upper) / 2
        $power = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) {
            $power *= $candidate
        }
        if ($power -lt $target) {
            $lower = $candidate
        } else {
            $upper = $candidate
        }
    }
    (($lower + $upper) / 2) - 1
}

$check = Get-AnnualGrowth 100 121 2
if ([decimal]::Round($check, 8) -ne [decimal]0.10) {
    throw 'Decimal growth check failed'
}
Write-Output ('Decimal growth check: {0:P2}' -f $check)

$probabilityTotal = $defaultProbability
Write-Output ('Market capture proxy today: {0:P2}' -f ($ltmMissileMarkets / $currentMarket))
foreach ($scenario in $scenarios) {
    $probabilityTotal += $scenario.Probability
    $first = Get-AnnualGrowth $ltmRevenue $scenario.Period5 5
    $whole = Get-AnnualGrowth $ltmRevenue $scenario.Period10 10
    $back = Get-AnnualGrowth $scenario.Period5 $scenario.Period10 5
    $share = [decimal]$scenario.Period10Missile / [decimal]$scenario.Period10Market
    $marketGrowth = Get-AnnualGrowth $currentMarket $scenario.Period10Market 10
    Write-Output ('{0}: P5 {1}m; P10 {2}m; P0-5 {3:P2}; P0-10 {4:P2}; P5-10 {5:P2}; P10 market capture {6:P2}; market CAGR {7:P2}' -f $scenario.Id, $scenario.Period5, $scenario.Period10, $first, $whole, $back, $share, $marketGrowth)
}
if ($probabilityTotal -ne [decimal]1) {
    throw "Probabilities total $probabilityTotal"
}
Write-Output ('Probability total: {0:F2}' -f $probabilityTotal)

foreach ($cycle in $cycles) {
    Write-Output ('{0}: peak to trough {1:P2}; last versus peak {2:P2}' -f $cycle.Period, ($cycle.Trough / $cycle.Peak - 1), ($cycle.Last / $cycle.Peak - 1))
}
$beaNominal = $cycles[1]
$beaReal = $cycles[2]
$relativeDeflator = ($beaNominal.Trough / $beaNominal.Peak) / ($beaReal.Trough / $beaReal.Peak) - 1
Write-Output ('BEA 2015-2018 implicit price deflator move: {0:P2}' -f $relativeDeflator)
$workingCapitalInvestment = [decimal]0
foreach ($movement in $fy22WorkingCapitalMovements) {
    $workingCapitalInvestment -= [decimal]$movement
}
Write-Output ('FY22 cash working-capital investment: USD {0:F3}m' -f $workingCapitalInvestment)
Write-Output ('FY22-FY25 sales CAGR {0:P2}; FY23 growth {1:P2}; FY24 {2:P2}; FY25 {3:P2}; LTM over FY25 {4:P2} (overlapping periods)' -f (Get-AnnualGrowth $fy22Revenue $fy25Revenue 3), ($fy23Revenue / $fy22Revenue - 1), ($fy24Revenue / $fy23Revenue - 1), ($fy25Revenue / $fy24Revenue - 1), ($ltmRevenue / $fy25Revenue - 1))
$fy25Capital = $fy25Equity + $fy25Debt + $fy25FinanceLeases - $fy25Cash
$q326Capital = $q326Equity + $q326Debt + $q326FinanceLeases - $q326Cash
Write-Output ('Closing book capital inclusive of finance leases: FY25 USD {0:F3}m; Q3 FY26 USD {1:F3}m; FY25 post-tax EBIT/capital {2:P2}; LTM post-tax EBIT/latest capital {3:P2}' -f $fy25Capital, $q326Capital, ($fy25OperatingIncome * (1 - $nominalTax) / $fy25Capital), ($ltmOperatingIncome * (1 - $nominalTax) / $q326Capital))
Write-Output ('Four post-IPO acquisitions, EBITDA/EV at purchase: {0:P2}; Q2 FY26 annualized: {1:P2}' -f ($initialAcquisitionEbitda / $acquisitionEnterpriseValue), ($q2AnnualizedAcquisitionEbitda / $acquisitionEnterpriseValue))
$quarterlyPay = $initialTermPrincipal * $quarterlyTermAmortizationRate
Write-Output ('Indicative term cash amortization: USD {0:F3}m quarterly; USD {1:F3}m annual; USD {2:F3}m remaining at maturity ignoring prepayments' -f $quarterlyPay, ($quarterlyPay * 4), ($q3TermBalance - $quarterlyPay * $installmentsThroughMarch2032))
