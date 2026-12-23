$ErrorActionPreference = 'Stop'

# Independent driver rebuild. No imported model schedules. RMB and USD in billions.
$date = [datetime]'2026-12-21'
$fx = 7.1782 / 1.0707
$discount = .0498 + .0462
$perpetualGrowth = .03
$ads = (19.367598362 + 19.916161114 - 19.901959514 + .119 + .532) / 8
$tax = .25
$minority = .035
$operatingCash = 8.0
$fund = (35.965 + .346) / $fx
$currentAssets = 350.307 / $fx
$currentLiabilities = (412.610 + 90.805 + .231 + 17.738 + 2.991) / $fx - $fund
$capital = $operatingCash + $currentAssets - $currentLiabilities + (125.900 + 338.907 + 15.873 + 242.415 - 69.242 - 11.033 - 29.502 + 38) / $fx
$debt = (23.250 + 66.241 + 114.577 + 54.298 + 8.843 - 2.991) / $fx
$borrowingShare = $debt / $capital
$openingDebt = $debt - 54.298 / $fx
$stub = ($date - [datetime]'2026-09-30').Days / 92
$treasury = (487.929 + (23.0 - 56.0) * $stub) / $fx
$availableCash = $treasury - $operatingCash - 20
$portfolioBalances = @((170.246 - 1.146),154.667,11.444,192.558)
$portfolio = (169.100*.85 + 154.667*.50 + 11.444*.65 + 192.558*.65) / $fx
$mezzanine = 7.643 / $fx

# CMR, domestic direct, quick, international retail, wholesale, external cloud, AI Labs, other net.
$segments = @('Marketplace','Direct','Quick','International','Wholesale','Cloud','Labs','Other')
$sep = @(75.033,23.464,58.757,25.723,14.260,47.000,4.435,22.847)
$scale = @(
    @(1.22,1.18,1.06,1.10,1.08,1.13,1.15,1.14),
    @(1.00,1.00,1.08,1.06,1.06,1.22,1.23,1.01),
    @(1.12,1.05,1.15,1.10,1.10,1.32,1.30,1.03),
    @(1.04,1.00,1.18,1.08,1.08,1.42,1.40,1.04),
    @(1.27,1.19,1.26,1.20,1.16,1.57,1.60,1.20)
)
$pieces = @((1 - $stub),1,1,1,$stub)
$cashCostsStart = @(.46,.91,.995,.985,.73,.59,1.90,.95)
$researchStart = @(.03,.025,.02,.025,.025,.085,.46,.04)
$researchEnd = @(.03,.018,.02,.02,.024,.065,.26,.035)
$shopLoss = @(.93,.97,.95,.96,.96,.96,.96,.96)
$borrowRates = @(.044,.044,.049,.048,.047,.044)
$p1Capex = (56*$pieces[0] + 60 + 64 + 67 + 70*$pieces[4])/$fx

# Each column has independent P5/P10 sales in dollars from end-market spend, share and unit pricing.
# Cost lines exclude product development, D&A, central costs and SBC, each modeled separately.
$cases = [ordered]@{
    A1 = @{Y5=@(62,15,55,23,12,58,6,21); Y10=@(75,17,68,29,15,98,10,26); Cost=@(.435,.865,.875,.875,.685,.45,.58,.865); CloudCap=@(.83,.51,.35,.30); Years=20; R=.12; CAGR=.065; CloudYield=-.033; Asset=92.0}
    A2 = @{Y5=@(65,16,65,25,13,86,11,22); Y10=@(82,18,85,35,17,165,23,30); Cost=@(.41,.855,.845,.845,.675,.405,.54,.85); CloudCap=@(.95,.60,.38,.33); Years=20; R=.14; CAGR=.095; CloudYield=-.019; Asset=92.0}
    A3 = @{Y5=@(57,15,48,21,11,40,5,19); Y10=@(65,16,58,24,13,56,6,24); Cost=@(.46,.89,.885,.895,.705,.52,.62,.885); CloudCap=@(.57,.42,.31,.31); Years=10; R=.11; CAGR=0; CloudYield=-.010; Asset=92.0}
    A4 = @{Y5=@(43,13,47,21,11,56,5,18); Y10=@(34,12,55,26,13,94,9,22); Cost=@(.56,.90,.91,.895,.705,.465,.63,.88); CloudCap=@(.80,.49,.34,.34); Years=10; R=.105; CAGR=0; CloudYield=-.034; Asset=92.0}
    A5 = @{Y5=@(61,15,52,22,12,47,5,20); Y10=@(74,17,63,28,15,65,7,25); Cost=@(.44,.88,.885,.88,.69,.54,.62,.87); CloudCap=@(.70,.44,.32,.32); Years=10; R=.11; CAGR=0; CloudYield=-.060; Asset=92.0}
    A6 = @{Y5=@(62,15,55,23,12,58,6,21); Y10=@(75,17,68,29,15,98,10,26); Cost=@(.435,.865,.875,.875,.685,.45,.58,.865); CloudCap=@(.83,.51,.35,.30); Years=20; R=$discount; CAGR=.065; CloudYield=-.033; Asset=42.0}
}

function Sum($items) { ($items | Measure-Object -Sum).Sum }
function Move-Toward($start,$end,$weight) { $start + ($end - $start) * $weight }
function Grow-Toward($start,$end,$periods,$elapsed) { $start * [Math]::Pow($end / $start,$elapsed / $periods) }

$p1 = @(for ($i=0; $i -lt $segments.Count; $i++) {
    $value = 0.0
    for ($q=0; $q -lt 5; $q++) { $value += $sep[$i] * $scale[$q][$i] * $pieces[$q] / $fx }
    $value
})
$p1QuarterSales = @(for ($q=0; $q -lt 5; $q++) {
    $j = $q
    Sum @(0..7 | ForEach-Object { $sep[$_] * $scale[$j][$_] })
})
$summary = @()
$schedule = @()
$caseNumber = 0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $debtRate = $borrowRates[$caseNumber++]
    $runningDebt = $openingDebt
    $sales = [double[]]$p1.Clone()
    $previousSales = Sum $p1
    $prevWorking = $currentAssets - $currentLiabilities + 1.0
    $ppe = (338.907 + (56.0 - 16.5)*$stub) / $fx
    $intang = 15.873 / $fx + .16
    $cohorts = @()
    $ownerPv = 0.0
    $caseRows = @()
    $otherOperating = $operatingCash + (242.415 + 125.900 - 69.242 - 11.033 - 29.502 + 38) / $fx
    $equity = $otherOperating + $prevWorking + $ppe + $intang - $runningDebt
    for ($year=1; $year -le $case.Years; $year++) {
        if ($year -lt 11) {
            for ($i=0; $i -lt $segments.Count; $i++) {
                if ($year -le 5) { $sales[$i]=Grow-Toward $p1[$i] $case.Y5[$i] 4 ($year-1) }
                if ($year -gt 5) { $sales[$i]=Grow-Toward $case.Y5[$i] $case.Y10[$i] 5 ($year-5) }
                if ($year -in 3,4) { $sales[$i] *= 1 - (1 - $shopLoss[$i]) * $(if ($year -eq 3) {1} else {.42}) }
            }
        } else {
            for ($i=0; $i -lt $segments.Count; $i++) {
                $fast = if ($i -in 5,6) {$case.CAGR + .025} else {.045}
                $sales[$i] *= 1 + (Move-Toward $fast $(if ($i -eq 5) {.046} else {.033}) (($year-11)/9))
            }
        }
        $rev = Sum $sales
        $cashOperating = 0.0
        $research = 0.0
        $weight = [Math]::Min(1.0,($year - 1)/8)
        for ($i=0; $i -lt $segments.Count; $i++) {
            $cashOperating += $sales[$i] * (Move-Toward $cashCostsStart[$i] $case.Cost[$i] $weight)
            $research += $sales[$i] * (Move-Toward $researchStart[$i] $researchEnd[$i] $weight)
        }
        $sbc = .014 * $rev
        $central = .01 * $rev
        $cloudCapex = if ($year -le 5) { Move-Toward $case.CloudCap[0] $case.CloudCap[1] (($year-1)/4) } else { Move-Toward $case.CloudCap[1] $case.CloudCap[2] ([Math]::Min(1.0,($year-5)/5)) }
        if ($year -gt 10) { $cloudCapex = Move-Toward $case.CloudCap[2] $case.CloudCap[3] (($year-10)/10) }
        $capex = $sales[5]*$cloudCapex + $sales[2]*.064 + ($rev - $sales[5] - $sales[2])*.045
        if ($year -eq 1) { $capex = $p1Capex }
        $hardware = $sales[5]*$cloudCapex*.69
        if ($year -eq 1) { $hardware = .64*$capex }
        $building = ($capex - $hardware)*.65
        $otherPpe = $capex - $hardware - $building
        $cohorts += [pscustomobject]@{Year=$year; Hardware=$hardware; Building=$building; Other=$otherPpe}
        $da = 0.0
        if ($year -le 4) { $da += 338.907/$fx*.42/4 }
        if ($year -le 14) { $da += 338.907/$fx*.40/14 }
        if ($year -le 7) { $da += 338.907/$fx*.18/7 }
        if ($year -le 5) { $da += 15.873/$fx/5 }
        foreach ($cohort in $cohorts) {
            $age = $year - $cohort.Year
            $da += $cohort.Hardware/4 * $(if ($age -eq 0 -or $age -eq 4) {.5} elseif ($age -lt 4) {1} else {0})
            $da += $cohort.Building/16 * $(if ($age -eq 0 -or $age -eq 16) {.5} elseif ($age -lt 16) {1} else {0})
            $da += $cohort.Other/7 * $(if ($age -eq 0 -or $age -eq 7) {.5} elseif ($age -lt 7) {1} else {0})
        }
        $intangDa = if ($year -le 5) {15.873/$fx/5} else {0}
        $intangDa += [Math]::Min($year,5)*(.003*$rev)/5
        $da += $intangDa - $(if ($year -le 5){15.873/$fx/5}else{0})
        $ebit = $rev - $cashOperating - $research - $sbc - $central - $da
        if ($year -eq 3) { $ebit -= .025*$rev }
        if ($year -eq 4) { $ebit -= .01*$rev }
        $working = $prevWorking + .085*($rev - $previousSales) - .20*($sales[0] - $(if ($year -eq 1) {$p1[0]/1.05} else {$prevShop}))
        if ($year -eq 3) { $working += .013*$rev }
        if ($year -eq 4) { $working -= .007*$rev }
        if ($year -eq 5) { $working -= .006*$rev }
        $changeWc = $working - $prevWorking
        $other = .003*$rev
        $investment = $capex - $da + $changeWc + $other
        $borrow = $borrowingShare * $investment
        $interest = $runningDebt * $debtRate
        $leakage = [Math]::Max(0.0,($cashCostsStart[6]+$researchStart[6]-1)*$sales[6]*(1-$weight)*.10)
        $cashTax = [Math]::Max(0.0,($ebit-$interest)*$tax+$leakage)
        $netIncome = ($ebit - $interest - $cashTax) * (1-$minority)
        $rights = if ($id -eq 'A6' -and $year -ge 3) {.30} else {1.0}
        $fcfe = $rights * ($netIncome - $investment + $borrow)
        $ownerPv += $fcfe / [Math]::Pow(1+$discount,$year)
        $ppe += $capex - ($da - $intangDa)
        $intang += $other - $intangDa
        $runningDebt += $borrow
        $equity += $investment - $borrow
        $residual = $ppe + $intang + $working + $otherOperating - $runningDebt - $equity
        if ([Math]::Abs($residual) -gt .000001) { throw "Independent operating balance sheet failed for $id P$year" }
        $caseRows += [pscustomobject]@{ID=$id; Year=$year; Revenue=$rev; EBIT=$ebit; CashCost=$cashOperating; RD=$research; SBC=$sbc; DA=$da; Capex=$capex; Working=$working; OtherInvest=$other; NI=$netIncome; Debt=$runningDebt; Borrow=$borrow; FCFE=$fcfe; Cloud=$sales[5]; Margin=$ebit/$rev; Growth=$rev/$previousSales-1; PPE=$ppe; Intangibles=$intang; Equity=$equity}
        $prevWorking = $working
        $previousSales = $rev
        $prevShop = $sales[0]
    }
    $last = $caseRows[-1]
    $terminalEbit = $last.EBIT*(1+$perpetualGrowth)
    $terminalInvestment = $perpetualGrowth / $case.R * $terminalEbit * (1-$tax)
    $terminalBorrow = $borrowingShare * $terminalInvestment
    $terminalNI = ($terminalEbit - $runningDebt*$debtRate)*(1-$tax)*(1-$minority)
    $terminalFirstCF = ($terminalNI-$terminalInvestment+$terminalBorrow)*$rights
    $interestDifference = ($terminalBorrow/$perpetualGrowth - $runningDebt)*$debtRate*(1-$tax)*(1-$minority)*$rights
    $terminalValue = $terminalFirstCF/($discount-$perpetualGrowth) + $interestDifference*(1/$discount - 1/($discount-$perpetualGrowth))
    $termPv = $terminalValue/[Math]::Pow(1+$discount,$case.Years)
    $excess = if ($id -eq 'A6') {.35*$availableCash+.55*$portfolio-$mezzanine} else {$availableCash+$portfolio-$mezzanine}
    $summary += [pscustomobject]@{ID=$id; Value=($ownerPv+$termPv+$excess)/$ads; ExplicitPV=$ownerPv; TerminalPV=$termPv; P1=$caseRows[0].Revenue; P2=$caseRows[1].Revenue; NI1=$caseRows[0].NI; NI2=$caseRows[1].NI; P5=$caseRows[4].Revenue; P10=$caseRows[9].Revenue; LastMargin=$last.Margin; LastGrowth=$last.Growth; P5Cloud=$caseRows[4].Cloud; P10Cloud=$caseRows[9].Cloud; CloudBillableP10=($caseRows[9].Cloud/$caseRows[0].Cloud)/[Math]::Pow(1+$case.CloudYield,9); Last=$case.Years; LastCapexRatio=$last.Capex/$last.Revenue; LastDaRatio=$last.DA/$last.Revenue}
    $schedule += $caseRows
}

$saleRealizations = @(.42,.18,.28,.27)
$recoverablePortfolio = Sum @(0..3 | ForEach-Object { $portfolioBalances[$_] * $saleRealizations[$_]/$fx })
$grossRecovery = .22*$treasury + $recoverablePortfolio + 8.2*4.4 + 4.0
$priorityClaims = 51.0 + 14.0 + 16.5 + 4.2 + 3.8
$distressRaw = ($grossRecovery-$priorityClaims)/[Math]::Pow(1+$discount,4)/$ads
$summary += [pscustomobject]@{ID='A7';Value=[Math]::Max(0.0,$distressRaw);Raw=$distressRaw}
$schedule | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-rebuilt-annual.csv')
$summary | ConvertTo-Json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-rebuilt-values.json')
$p1QuarterSales
"Cash pool: $treasury. Working capital correction: $fund. L: $borrowingShare. P1 capex: $p1Capex. Distress gross/claims/raw: $grossRecovery / $priorityClaims / $distressRaw"
$summary | Format-Table ID,Value,P1,P2,NI1,NI2,P5,P10,LastMargin,LastGrowth -AutoSize
