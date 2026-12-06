$ErrorActionPreference = 'Stop'

# MarketScreener projected income statements, USD millions, retrieved 2026-11-30.
$annualSales = @([decimal]66.89, [decimal]275.70)
$annualNI = @([decimal]-704.5, [decimal]-613.1)
$annualEPS = @([decimal]-2.586, [decimal]-2.143)
$q4Sales = @([decimal]10.58, [decimal]22.87)
$q4NI = @([decimal]-201.7, [decimal]-172.1)
$firstThreeSales27 = @([decimal]11.43, [decimal]13.62, [decimal]17.34)
$firstThreeNI27 = @([decimal]-170.1, [decimal]-171.1, [decimal]-167.9)
$firstThreeSales28 = @([decimal]33.12, [decimal]46.95, [decimal]73)
$firstThreeNI28 = @([decimal]-174.8, [decimal]-172.1, [decimal]-161.8)

# Mirae Asset Securities, 2026-11-03, Tables 21-23.
$mirae2026 = [decimal]0.171
$miraeRates = [decimal[]]@(0.171, 0.171, 0.161, 0.151, 0.141, 0.139, 0.137, 0.135, 0.133, 0.133)
$miraeGrowth = [decimal]0.03
$miraeShares = [decimal]265.3
$miraeP10Rounded = [decimal]3042.6
$miraeP10FactorRounded = [decimal]0.245

# Simply Wall St, QNT Valuation raw DCF, 2026-11-27.
$swsRate = [decimal]0.0923
$swsGrowthProxy = [decimal]0.0391
$swsP10Rounded = [decimal]4500
$swsTerminalRounded = [decimal]88700
# BofA Securities, 2026-11-09, as reported by StreetInsider.
$bofaSalesMultiple = [decimal]4

function Get-MonthlyFactor([decimal]$AnnualRate) {
    $target = 1 + $AnnualRate
    $root = [decimal]1 + $AnnualRate / 12
    for ($iteration = 0; $iteration -lt 10; $iteration++) {
        $product = [decimal]1
        for ($month = 1; $month -lt 12; $month++) { $product *= $root }
        $root = (11 * $root + $target / $product) / 12
    }
    return $root
}

$check = [decimal]100
foreach ($year in 1..2) { $check /= [decimal]1.10 }
if ([math]::Abs($check - [decimal]82.6446280992) -gt [decimal]0.0000000001) {
    throw 'Two-year discount check failed.'
}
$monthlyCheck = Get-MonthlyFactor ([decimal]0.12)
$yearCheck = [decimal]1
foreach ($month in 1..12) { $yearCheck *= $monthlyCheck }
if ([math]::Abs($yearCheck - [decimal]1.12) -gt [decimal]0.000000000000001) {
    throw 'Monthly discount check failed.'
}
'Discount checks passed.'
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

$baseValue = $aggregate[3]
$legalShares = ($novA + $novB) / 1000000
$revenueQ428 = $annualSales[1] - (Decimal-Sum $firstThreeSales28)
$incomeQ428 = $annualNI[1] - (Decimal-Sum $firstThreeNI28)
$periodSales = @(
    $annualSales[0] + ($q4Sales[0] - $q4Sales[1])/3
    $annualSales[1] + ($q4Sales[1] - $revenueQ428)/3
)
$periodNI = @(
    $annualNI[0] + ($q4NI[0] - $q4NI[1])/3
    $annualNI[1] + ($q4NI[1] - $incomeQ428)/3
)
'FY2028 calendar stub: Q4 sales {0:F5}, Q4 NI {1:F5}.' -f $revenueQ428, $incomeQ428
$salesMismatch = $annualSales[0] - $q4Sales[1] - (Decimal-Sum $firstThreeSales27)
$niMismatch = $annualNI[0] - $q4NI[1] - (Decimal-Sum $firstThreeNI27)
'FY2027 annual less sum of quarterly means: sales {0:F5}, NI {1:F5}.' -f $salesMismatch, $niMismatch
'FY27/FY28 diagnostic NI / vendor EPS ratios in millions of shares: {0:F5}, {1:F5}.' -f ($annualNI[0]/$annualEPS[0]), ($annualNI[1]/$annualEPS[1])

$survivalWeight = 1 - $failure.Prob
for ($i = 0; $i -lt 2; $i++) {
    $sales = [decimal]0
    $income = [decimal]0
    foreach ($case in $correctedCases) {
        $sales += $case.Prob * $case.Rows[$i].Revenue
        $income += $case.Prob * $case.Rows[$i].NI
    }
    $w3 = $correctedCases[2].Rows[$i]
    $gap = $periodNI[$i] - $w3.NI
    $scale = ($periodSales[$i] - $w3.Revenue) * $w3.NI / $w3.Revenue
    'P{0}, series: Sales | NI | EPS' -f ($i+1)
    '  Consensus     {0:F5} | {1:F5} | {2:F5}' -f $periodSales[$i], $periodNI[$i], ($periodNI[$i]/$shares)
    '  90% subtotal  {0:F5} | {1:F5} | {2:F5}' -f $sales, $income, ($income/$shares)
    '  Given survival {0:F5} | {1:F5} | {2:F5}' -f ($sales/$survivalWeight), ($income/$survivalWeight), ($income/$survivalWeight/$shares)
    '  W3            {0:F5} | {1:F5} | {2:F5}' -f $w3.Revenue, $w3.NI, ($w3.NI/$shares)
    '  Gap {0:F5}; scale {1:F5}; Basis+Margin {2:F5}; W3 net margin {3:P5}; W3 interest {4:F5}.' -f $gap, $scale, ($gap-$scale), ($w3.NI/$w3.Revenue), $w3.Interest
}

function Get-OperatingSeries($Case, [bool]$Unlevered) {
    $ukPool = $initialUKLoss
    $usPool = [decimal]0
    $ukWeight = [decimal]$path[$Case.ID].uk
    foreach ($row in $Case.Rows) {
        $income = $row.EBIT - $row.Interest
        $flow = $row.FCFE
        if ($Unlevered) {
            $income = $row.EBIT
            $cashTax = Measure-Tax $income $ukWeight $ukPool $usPool $allowanceUSD
            $ukPool = $cashTax.UK
            $usPool = $cashTax.US
            $flow = $income - $cashTax.Tax - $row.Invest
        } else {
            $ukPool = $row.UKLoss
            $usPool = $row.USLoss
        }
        [pscustomobject]@{ EBIT=$row.EBIT; Flow=$flow; Debt=$row.Debt; UK=$ukPool; US=$usPool }
    }
}

function Get-WeightedDcf {
    param(
        [decimal[]]$Rates, [decimal]$Denominator = $shares, [decimal]$Growth = -1,
        [decimal]$ExcessAssets = $excess, [decimal]$EnterpriseDebt = $financingDebt,
        [switch]$Unlevered, [switch]$Calendar2035, [switch]$DirectTerminal
    )
    $weighted = $failure.Prob * $failure.Value * $shares / $Denominator
    foreach ($case in $correctedCases) {
        $series = @(Get-OperatingSeries $case $Unlevered.IsPresent)
        $factor = [decimal]1
        $pv = [decimal]0
        $ending = $series[9]
        $terminalRate = $Rates[9]
        if ($Calendar2035) {
            $factor = Get-MonthlyFactor $mirae2026
            $pv = $series[0].Flow / 12 / $factor
            for ($i = 0; $i -lt 9; $i++) {
                $factor *= 1 + $Rates[$i]
                $pv += (11 * $series[$i].Flow + $series[$i+1].Flow) / 12 / $factor
            }
            $ending = [pscustomobject]@{
                EBIT=(11 * $series[8].EBIT + $series[9].EBIT)/12
                Flow=(11 * $series[8].Flow + $series[9].Flow)/12
                UK=(11 * $series[8].UK + $series[9].UK)/12
                US=(11 * $series[8].US + $series[9].US)/12
            }
            $terminalRate = $Rates[8]
        } else {
            for ($i = 0; $i -lt 10; $i++) {
                $factor *= 1 + $Rates[$i]
                $pv += $series[$i].Flow / $factor
            }
        }

        $g = $Growth
        if ($g -lt 0) { $g = $case.g }
        if ($terminalRate -le $g) { throw 'Terminal discount rate must exceed growth.' }
        $tail = [decimal]0
        if ($DirectTerminal) {
            $next = $ending.Flow * (1 + $g)
        } else {
            $ukWeight = [decimal]$path[$case.ID].uk
            $taxRate = $taxUS + $ukWeight * ($taxUK - $taxUS)
            $ebit = $ending.EBIT * (1 + $g)
            $pretax = $ebit
            if (-not $Unlevered) { $pretax -= $ending.Debt * $loanRate }
            $net = $pretax - [math]::Max($lossTaxFloor, [math]::Max([decimal]0, $pretax) * $taxRate)
            $investment = $g / $rate * $ebit * (1 - $taxRate)
            $next = $net - $investment
            if (-not $Unlevered) { $next += [math]::Max(-$ending.Debt, $debtShare * $investment) }
            $lossFactor = $factor
            $ukPool = $ending.UK
            $usPool = $ending.US
            while ($pretax -gt 0 -and ($ukPool -gt 0 -or $usPool -gt 0)) {
                $lossFactor *= 1 + $terminalRate
                $deductions = Measure-Tax $pretax $ukWeight $ukPool $usPool $allowanceUSD
                $tail += ([math]::Max($lossTaxFloor, $pretax * $taxRate) - $deductions.Tax) / $lossFactor
                $ukPool = $deductions.UK
                $usPool = $deductions.US
                $pretax *= 1 + $g
            }
        }
        $equity = $pv + $next / ($terminalRate - $g) / $factor + $tail + $ExcessAssets
        if ($Unlevered) { $equity -= $EnterpriseDebt }
        $weighted += $case.Prob * [math]::Max([decimal]0, $equity) / $Denominator
    }
    return $weighted
}

function Write-Bridge([string]$Step, [decimal]$Prior, [decimal]$Result) {
    '{0,-43} effect {1:+0.000000;-0.000000;0.000000} | level {2:F6}' -f $Step, ($Result-$Prior), $Result
}

$baseRates = [decimal[]](@($rate) * 10)
$swsRates = [decimal[]](@($swsRate) * 10)
$baseCheck = Get-WeightedDcf -Rates $baseRates
if ([math]::Abs($baseCheck - $baseValue) -gt [decimal]0.00000001) { throw 'Bridge base does not reconcile.' }
'Base weighted value {0:F8}.' -f $baseValue

$miraeEV = Get-WeightedDcf -Rates $baseRates -Unlevered
$miraeWacc = Get-WeightedDcf -Rates $miraeRates -Unlevered
$miraeFiscal = Get-WeightedDcf -Rates $miraeRates -Unlevered -Calendar2035
$miraeG = Get-WeightedDcf -Rates $miraeRates -Unlevered -Calendar2035 -Growth $miraeGrowth
$miraeTerminal = Get-WeightedDcf -Rates $miraeRates -Unlevered -Calendar2035 -Growth $miraeGrowth -DirectTerminal
$miraeShareStep = Get-WeightedDcf -Rates $miraeRates -Unlevered -Calendar2035 -Growth $miraeGrowth -DirectTerminal -Denominator $miraeShares
$miraeDebtStep = Get-WeightedDcf -Rates $miraeRates -Unlevered -Calendar2035 -Growth $miraeGrowth -DirectTerminal -Denominator $miraeShares -EnterpriseDebt 0
Write-Bridge 'Mirae | Unlevered FCFF' $baseValue $miraeEV
Write-Bridge 'Mirae | WACC path' $miraeEV $miraeWacc
Write-Bridge 'Mirae | End at December 2035' $miraeWacc $miraeFiscal
Write-Bridge 'Mirae | 3.0% terminal growth' $miraeFiscal $miraeG
Write-Bridge 'Mirae | Direct FCFF perpetuity' $miraeG $miraeTerminal
Write-Bridge 'Mirae | 265.3m shares' $miraeTerminal $miraeShareStep
Write-Bridge 'Mirae | Zero separate debt' $miraeShareStep $miraeDebtStep
$miraeOutsidePv = $miraeP10Rounded * (1 + $miraeGrowth) / ($miraeRates[8] - $miraeGrowth) * $miraeP10FactorRounded
'Mirae | Terminal PV calculated from its rounded final year FCFF and discount factor {0:F5}.' -f $miraeOutsidePv

$swsDiscount = Get-WeightedDcf -Rates $swsRates
$swsG = Get-WeightedDcf -Rates $swsRates -Growth $swsGrowthProxy
$swsTerminal = Get-WeightedDcf -Rates $swsRates -Growth $swsGrowthProxy -DirectTerminal
$swsShares = Get-WeightedDcf -Rates $swsRates -Growth $swsGrowthProxy -DirectTerminal -Denominator $legalShares
$swsCash = Get-WeightedDcf -Rates $swsRates -Growth $swsGrowthProxy -DirectTerminal -Denominator $legalShares -ExcessAssets 0
Write-Bridge 'Simply Wall St | 9.23% cost of equity' $baseValue $swsDiscount
Write-Bridge 'Simply Wall St | 3.91% growth proxy' $swsDiscount $swsG
Write-Bridge 'Simply Wall St | Direct FCFE perpetuity' $swsG $swsTerminal
Write-Bridge 'Simply Wall St | Legal shares proxy' $swsTerminal $swsShares
Write-Bridge 'Simply Wall St | No separate excess cash' $swsShares $swsCash
$swsImpliedG = ($swsTerminalRounded * $swsRate - $swsP10Rounded) / ($swsTerminalRounded + $swsP10Rounded)
$swsImpliedFlow = $swsTerminalRounded * ($swsRate - $swsGrowthProxy) / (1 + $swsGrowthProxy)
'Simply Wall St | Terminal growth from rounded inputs {0:P4}; implied P10 FCFE if g=3.91% {1:F5}.' -f $swsImpliedG, $swsImpliedFlow

$bofaValue = $failure.Prob * $failure.Value
foreach ($case in $correctedCases) {
    $fy2030 = (11 * $case.Rows[3].Revenue + $case.Rows[4].Revenue)/12
    $ev = $bofaSalesMultiple * $fy2030
    $analog = ($ev + $excess - $financingDebt) / $shares
    $bofaValue += $case.Prob * [math]::Max([decimal]0, $analog)
    'BofA proxy {0}: December FY2030 revenue {1:F5}; EV {2:F5}.' -f $case.ID, $fy2030, $ev
}
Write-Bridge 'BofA | Unlevered enterprise DCF' $baseValue $miraeEV
Write-Bridge 'BofA | 4x FY2030 sales at valuation' $miraeEV $bofaValue

'Corrected probabilities sum to {0:F2}; excess assets {1:F5}; financing debt {2:F5}.' -f $probTotal, $excess, $financingDebt
$correctedCases + $failure | ForEach-Object { '{0} | p={1:F2} | value {2:F8}' -f $_.ID, $_.Prob, $_.Value }
