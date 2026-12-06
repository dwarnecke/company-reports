param([switch]$Export)
$ErrorActionPreference = 'Stop'
# Prior input vectors only. This audit never runs the prior valuation script.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Source checks and corrections. Amounts are USD billions.
$treasuryAudit = [decimal]0.0508
$erpAudit = [decimal]0.0462
$reportedCash = [decimal]3.607669
$shortBookDebt = [decimal]1.020247
$longBookDebt = [decimal]9.017113
$totalBookEquity = [decimal]31.151379
$grossJulyDebt = [decimal]10.110449
$asrCash = [decimal]1.000
$principalBeforeDate = [decimal]0.011057
$augustShares = [decimal]0.191636646
$asrShares = [decimal]0.001735
$basicWeightedShares = [decimal]0.191536
$dilutedWeightedShares = [decimal]0.192319
$fy26Guide = [decimal]9.715
$nineMonthYtdSales = [decimal]7.161605
$fy25 = [decimal]7.054178
$nineMonthPriorSales = [decimal]4.799318
$lastQuarterSales = [decimal]2.476822
$historicalCfoYtd = [decimal]2.298603
$historicalCapexYtd = [decimal]0.156089
$annualCfo26 = [decimal]2.800
$annualCapex26 = [decimal]0.225
$annualCfo27 = [decimal]3.600
$annualCapex27 = [decimal]0.500
$sourceWc = [decimal[]](1.318747, 0.479129, 1.238791, 1.480598, 2.715109)
$sourcePpe = [decimal]0.749598
$julyOther = [decimal]2.038899 - [decimal]2.341817
$julyGoodwill = [decimal]26.834774
$julyIntangibles = [decimal]11.458656
$refiRate = [decimal]0.061
$chinaJul = [decimal]0.010923
$lockJul = [decimal]0.099526
$lockCoupon = [decimal]0.0345
$chinaCoupon = [decimal]0.0424
$notes = @(
    @{ Principal = [decimal]1.0; Coupon = [decimal]0.0455; Due = [datetime]'2027-04-01' },
    @{ Principal = [decimal]1.0; Coupon = [decimal]0.0465; Due = [datetime]'2028-04-01' },
    @{ Principal = [decimal]2.0; Coupon = [decimal]0.0485; Due = [datetime]'2030-04-01' },
    @{ Principal = [decimal]1.5; Coupon = [decimal]0.0500; Due = [datetime]'2032-04-01' },
    @{ Principal = [decimal]2.4; Coupon = [decimal]0.0515; Due = [datetime]'2035-04-01' },
    @{ Principal = [decimal]2.1; Coupon = [decimal]0.0570; Due = [datetime]'2055-04-01' }
)
$annualMiscRefi = [decimal]0.024848
# The exact internal split of small principal payments is unreported. Allocate
# the small facility balances and refinancing proportionally to July principal.
$miscCoupon = ($chinaJul * $chinaCoupon + $lockJul * $lockCoupon) / ($chinaJul + $lockJul)

$disc = $treasuryAudit + $erpAudit
$shareCount = $augustShares - $asrShares + $dilutedWeightedShares - $basicWeightedShares
$minCash = $assumptions.Reserve + $assumptions.Trapped
$originFiscalEnd = [datetime]'2026-10-31'
$openingStub = [decimal](($valuationDate - $originFiscalEnd).Days) / ($originFiscalEnd.AddYears(1) - $originFiscalEnd).Days
$q4Capex = $annualCapex26 - $historicalCapexYtd
$q4Cash = $annualCfo26 - $historicalCfoYtd - $q4Capex
$afterOctCash = $openingStub * ($annualCfo27 - $annualCapex27)
$openingCash = $reportedCash + $q4Cash + $afterOctCash - $asrCash - $principalBeforeDate
$excessAssets = $openingCash - $minCash
$openingPrincipal = $grossJulyDebt - $principalBeforeDate
$bookDebt = $shortBookDebt + $longBookDebt
$julyInvested = $totalBookEquity + $bookDebt - ($reportedCash - $minCash)
$funding = $bookDebt / $julyInvested
$ttmRevenue = $fy25 + $nineMonthYtdSales - $nineMonthPriorSales
$openingWorking = ($sourceWc[0] + $sourceWc[1] + $sourceWc[2] - $sourceWc[3] - $sourceWc[4]) * $fy26Guide / $ttmRevenue
$openingPpe = $sourcePpe + $q4Capex + $openingStub * $annualCapex27 -
    [decimal]0.20 * ([decimal](($valuationDate - [datetime]'2026-07-31').Days) / 365)
$openingPpa = $julyIntangibles - $bridge.AcquiredAmortQ4 - $openingStub * $bridge.AcquiredAmortFY27
$openingIc = $openingWorking + $minCash + $openingPpe + $openingPpa + $julyOther + $julyGoodwill
$openingEquity = $openingIc - $openingPrincipal
$g = $assumptions.TerminalGrowth

function Get-Total($Numbers) {
    $sum = [decimal]0
    foreach ($number in $Numbers) { $sum += [decimal]$number }
    $sum
}

function Convert-Ratios([string]$List) {
    foreach ($token in ($List -split ' ')) { [decimal]$token / 100 }
}

function Get-DebtInterest([decimal]$BeginningDebt, [int]$YearsElapsed) {
    $then = $valuationDate.AddYears($YearsElapsed)
    $interest = $BeginningDebt * $refiRate
    foreach ($note in $notes) {
        if ($note.Due -gt $then) { $interest += $note.Principal * ($note.Coupon - $refiRate) }
    }
    $misc = $openingPrincipal - 10 - $annualMiscRefi * $YearsElapsed
    if ($misc -gt 0) { $interest += $misc * ($miscCoupon - $refiRate) }
    $interest
}

function Get-TerminalInterest([decimal]$BeginningDebt, [int]$YearsElapsed, [decimal]$Rate) {
    # Value legacy coupons only while they are in force. Convert their finite
    # present value to the annual equivalent required by the Gordon formula.
    $valueAtTerminal = [decimal]0
    $factor = [decimal]1
    $lastMaturity = ($notes | ForEach-Object { $_.Due.Year } | Measure-Object -Maximum).Maximum
    $remainingYears = $lastMaturity - $valuationDate.AddYears($YearsElapsed).Year
    foreach ($step in 1..$remainingYears) {
        $factor *= 1 + $Rate
        $assumedRefi = $BeginningDebt * $refiRate
        $valueAtTerminal += ($assumedRefi - (Get-DebtInterest $BeginningDebt ($YearsElapsed + $step - 1))) / $factor
    }
    $BeginningDebt * $refiRate - ($Rate - $g) * $valueAtTerminal
}

function Get-Fiscal($Id) {
    # Store prior-year sales by component and derive the next fiscal year from
    # the applicable volume and realization vector.
    $sales = [decimal[]]$fiscal26Products.Clone()
    $sequence = @($fiscal27Drivers) + $growthPaths[$Id]
    foreach ($index in 0..$years[$Id]) {
        $d = if ($index -lt $years[$Id]) { @(Convert-Ratios $sequence[$index]) } else {
            @($g, 0, $g, $g, 0, $g, 0, $g)
        }
        if ($index -gt 0 -and $index -lt $years[$Id] -and $d[0] -gt 0) {
            $d[0] *= $assumptions.SeatGrowth
        }
        $sales = [decimal[]]@(
            ($sales[0] * (1 + $d[0]) * (1 + $d[1])),
            ($sales[1] * (1 + $d[2])),
            ($sales[2] * (1 + $d[3]) * (1 + $d[4])),
            ($sales[3] * (1 + $d[5]) * (1 + $d[6])),
            ($sales[4] * (1 + $d[7]))
        )
        ,$sales
    }
}

function Get-AuditCase($Id, [decimal]$RDiscount, [bool]$FixDebt, [bool]$FixDays, [string]$Mode = 'Base') {
    if ($Id -eq 'D') {
        $gap = $distress.Sale + $distress.Cash - $distress.Debt - $distress.Priority
        $factor = [decimal]1
        foreach ($year in 1..$distress.Year) { $factor *= 1 + $RDiscount }
        $preFloor = $gap / $factor / $shareCount
        return [pscustomobject]@{ ID = $Id; Unfloored = $preFloor; Value = [Math]::Max([decimal]0, $preFloor) }
    }

    $fiscal = @(Get-Fiscal $Id)
    $n = $years[$Id]
    $financialDebt = $openingPrincipal
    $equity = $openingEquity
    $workingBalance = $openingWorking
    $cash = $minCash
    $ppe = $openingPpe
    $remainingPpa = $openingPpa
    $otherBalance = $julyOther
    $lastSales = $fy26Guide
    $discountFactor = [decimal]1
    $pvAnnual = [decimal]0
    $fund = if ($Mode -eq 'NoDebt') { [decimal]0 } else { $funding }
    $baseWcRates = @(Convert-Ratios $nwcEarly)
    $matureWcRates = @(Convert-Ratios $nwcMature[$Id])
    $baseCosts = foreach ($line in $startCost) { ,@(Convert-Ratios $line) }
    $matureCosts = foreach ($line in $endCost[$Id]) { ,@(Convert-Ratios $line) }
    $preFade = if ($Id -eq 'P') { 10 } else { 5 }
    $schedules = foreach ($period in 1..$n) {
        $end = $valuationDate.AddYears($period)
        $start = $valuationDate.AddYears($period - 1)
        $fiscalCutoff = [datetime]::new($end.Year, 10, 31)
        $nextLength = ($fiscalCutoff.AddYears(1) - $fiscalCutoff).Days
        $weightNext = [decimal](($end - $fiscalCutoff).Days) / $nextLength
        $weightCurrent = if ($FixDays) {
            [decimal](($fiscalCutoff - $start).Days) / ($fiscalCutoff - $fiscalCutoff.AddYears(-1)).Days
        } else { 1 - $weightNext }
        $products = foreach ($k in 0..4) {
            $fiscal[$period - 1][$k] * $weightCurrent + $fiscal[$period][$k] * $weightNext
        }
        $eda = $products[0] + $products[1]
        $sa = $products[2]
        $ip = $products[3] + $products[4]
        $segment = $eda, $sa, $ip
        $sales = Get-Total $segment
        $maturity = if ($period -le 5) {
            if ($n -eq 20) { [decimal]0.175 * ($period - 1) } else { [decimal]0.20 * ($period - 1) }
        } else {
            if ($n -eq 20) { [decimal]0.70 + [decimal]0.02 * ($period - 5) }
            else { [decimal]0.80 + [decimal]0.04 * ($period - 5) }
        }
        $cost = [decimal[]](0,0,0,0)
        foreach ($i in 0..2) {
            foreach ($j in 0..3) {
                $cost[$j] += $segment[$i] * ((1 - $maturity) * $baseCosts[$i][$j] + $maturity * $matureCosts[$i][$j])
            }
        }
        $cost[0] += [decimal]0.30 * ($products[1] - [decimal]0.138 * $eda)
        $extraCost = [decimal]0
        if ($period -eq 1) { $extraCost += $assumptions.RestructuringCash }
        if ($period -le $cyclicalCost.Count) { $extraCost += $sales * $cyclicalCost[$period - 1] }
        if ($period -le $displacementCost[$Id].Count) { $extraCost += $sales * $displacementCost[$Id][$period - 1] }
        $sbc = $sales * ([decimal]0.087 * (1 - $maturity) + [decimal]$endSbc[$Id] * $maturity)
        $capexRatio = [decimal]0.0448 * (1 - $maturity) + [decimal]$endCapex[$Id] * $maturity
        $daRatio = [decimal]0.0165 * (1 - $maturity) + [decimal]$endDa[$Id] * $maturity
        $wcRates = foreach ($j in 0..4) {
            (1 - $maturity) * $baseWcRates[$j] + $maturity * $matureWcRates[$j]
        }
        $margin = 1 - ((Get-Total $cost) + $sbc + $extraCost) / $sales - $daRatio
        if ($period -eq $preFade) {
            $held = @{ Margin = $margin; Capex = $capexRatio; DA = $daRatio; WC = $wcRates }
        }
        if ($period -gt $preFade -and $Mode -eq 'Frozen') {
            $margin = $held.Margin
            $capexRatio = $held.Capex
            $daRatio = $held.DA
            $wcRates = $held.WC
        }
        $interest = if ($FixDebt) {
            Get-DebtInterest $financialDebt ($period - 1)
        } else {
            $maturitiesScalar = [Math]::Min([decimal]1, [decimal]($period - 1) / 8)
            $financialDebt * ([decimal]0.0516 * (1 - $maturitiesScalar) + $refiRate * $maturitiesScalar)
        }
        $ppa = if ($period -le $ppaSchedule.Count) { $ppaSchedule[$period - 1] } else { $ppaTail }
        $ppa = [Math]::Min($ppa, $remainingPpa)
        $capex = $capexRatio * $sales
        $da = $daRatio * $sales
        $economicEbit = $margin * $sales
        $taxRate = $assumptions.CashTax - [decimal]0.008 * (1 - $maturity)
        $credit = if ($period -le $annualTaxCredits.Count) { $annualTaxCredits[$period - 1] } else { [decimal]0 }
        $tax = [Math]::Max([decimal]0, ($economicEbit - $interest - $ppa * $assumptions.PpaTaxShare) * $taxRate - $credit)
        $normalizedIncome = $economicEbit - $interest - $tax
        $bookIncome = $normalizedIncome - $ppa
        $working = $sales * ($wcRates[0] + $wcRates[1] + $wcRates[2] - $wcRates[3] - $wcRates[4])
        $workingIncrease = $working - $workingBalance
        $salesIncrease = $sales - $lastSales
        $cashReinvestment = [decimal]0.055 * $salesIncrease
        $otherReinvestment = [decimal]0.025 * $salesIncrease
        $investment = $capex - $da + $workingIncrease + $cashReinvestment + $otherReinvestment
        $newLoan = $fund * $investment
        $cashForCommon = $normalizedIncome + $da - $capex - $workingIncrease - $cashReinvestment - $otherReinvestment + $newLoan

        $financialDebt += $newLoan
        $equity += $bookIncome - $cashForCommon
        $cash += $cashReinvestment
        $ppe += $capex - $da
        $remainingPpa -= $ppa
        $otherBalance += $otherReinvestment
        $ic = $cash + $working + $ppe + $remainingPpa + $julyGoodwill + $otherBalance
        $balancing = $ic - $financialDebt - $equity
        if ([Math]::Abs($balancing) -gt [decimal]0.000000001) { throw "$Id year $period balance $balancing" }
        $growth = $sales / $lastSales - 1
        $lastSales = $sales
        $workingBalance = $working
        $discountFactor *= 1 + $RDiscount
        $pvAnnual += $cashForCommon / $discountFactor
        [pscustomobject][ordered]@{
            ID = $Id; Year = $period; End = $end.ToString('yyyy-MM-dd'); Sales = $sales
            EDA = $eda; SA = $sa; IP = $ip; Margin = $margin; EBIT = $economicEbit
            Interest = $interest; Tax = $tax; NI = $normalizedIncome; BookNI = $bookIncome
            Ppa = $ppa; DA = $da; Capex = $capex; WC = $workingIncrease
            Other = $cashReinvestment + $otherReinvestment; Investment = $investment
            Borrow = $newLoan; Owner = $cashForCommon; IC = $ic; Debt = $financialDebt
            Equity = $equity; BalanceError = $balancing; Growth = $growth
        }
    }
    $last = $schedules[-1]
    $terminalReturn = [Math]::Max([decimal]$moatReturns[$Id], $RDiscount)
    $terminalEbit = $last.Sales * (1 + $g) * $last.Margin
    $terminalInterest = if ($FixDebt) { Get-TerminalInterest $last.Debt $n $RDiscount } else { $refiRate * $last.Debt }
    $nopat = $terminalEbit * (1 - $assumptions.CashTax)
    $terminalIncome = $nopat - $terminalInterest * (1 - $assumptions.CashTax)
    $terminalInvestment = ($g / $terminalReturn) * $nopat
    $terminalBorrowing = $fund * $terminalInvestment
    $terminalCash = $terminalIncome - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalCash / ($RDiscount - $g)
    $terminalPv = $terminalValue / $discountFactor
    $unfloored = ($pvAnnual + $terminalPv + $excessAssets) / $shareCount
    [pscustomobject]@{
        ID = $Id; Rows = $schedules; TV = $terminalValue; PV = $pvAnnual; PVTV = $terminalPv
        R = $terminalReturn; NOPAT = $nopat; TNI = $terminalIncome; TInterest = $terminalInterest
        TInvest = $terminalInvestment; TBorrow = $terminalBorrowing; TOwner = $terminalCash
        Unfloored = $unfloored; Value = [Math]::Max([decimal]0, $unfloored)
    }
}

function Get-Weighted($Cases, [bool]$Round) {
    Get-Total @(foreach ($case in $Cases) {
        $value = if ($Round) { [Math]::Round($case.Value, 2, [MidpointRounding]::AwayFromZero) } else { $case.Value }
        [decimal]$probability[$case.ID] * $value
    })
}

if ([decimal]121 / ((1 + [decimal]0.1) * (1 + [decimal]0.1)) -ne 100) { throw 'Decimal PV audit test failed.' }
if ([Math]::Abs((Get-Total $probability.Values) - 1) -gt [decimal]0.000000001) { throw 'Probability total.' }
foreach ($id in $probability.Keys) {
    [decimal]$p = $probability[$id]
    $step = if ($p -lt [decimal]0.1) { [decimal]0.01 } else { [decimal]0.05 }
    if ($p % $step -ne 0 -or !$names[$id]) { throw "Probability step or outcome name: $id" }
}

$prior = @(foreach ($id in $probability.Keys) { Get-AuditCase $id $disc $false $false })
$debtCorrected = @(foreach ($id in $probability.Keys) { Get-AuditCase $id $disc $true $false })
$final = @(foreach ($id in $probability.Keys) { Get-AuditCase $id $disc $true $true })
$senLow = @(foreach ($id in $probability.Keys) { Get-AuditCase $id ($disc - [decimal]0.01) $true $true })
$senHigh = @(foreach ($id in $probability.Keys) { Get-AuditCase $id ($disc + [decimal]0.01) $true $true })
$senDebt = @(foreach ($id in $probability.Keys) { Get-AuditCase $id $disc $true $true 'NoDebt' })
$senRatio = @(foreach ($id in $probability.Keys) { Get-AuditCase $id $disc $true $true 'Frozen' })
$summary = foreach ($i in 0..($final.Count - 1)) {
    $result = $final[$i]
    $id = $result.ID
    [pscustomobject][ordered]@{
        ID = $id; Name = $names[$id]; Probability = [decimal]$probability[$id]
        Prior = $prior[$i].Value; F1 = $debtCorrected[$i].Value; Final = $result.Value
        Unfloored = $result.Unfloored; Low = $senLow[$i].Value; High = $senHigh[$i].Value
        NoDebt = $senDebt[$i].Value; Frozen = $senRatio[$i].Value
        TerminalR = $result.R; TInterest = $result.TInterest; NOPAT = $result.NOPAT
        TerminalNI = $result.TNI; TerminalInvestment = $result.TInvest; TerminalBorrow = $result.TBorrow
        TerminalOwner = $result.TOwner; PV = $result.PV; PVTV = $result.PVTV; TV = $result.TV
    }
}
'Rate {0:P2}; shares {1:F9}bn; L {2:P8}; excess {3:F9}; starting debt {4:F9}; TTM sales {5:F6}; Q4 FY26 implied {6:F6}; latest Q annualized {7:F6}' -f
    $disc, $shareCount, $funding, $excessAssets, $openingPrincipal, $ttmRevenue, ($fy26Guide - $nineMonthYtdSales), ($lastQuarterSales * 4)
'Weighted old {0:F9}; F1 {1:F9}; final {2:F9}; weighted from printed {3:F9}' -f
    (Get-Weighted $prior $false), (Get-Weighted $debtCorrected $false), (Get-Weighted $final $false), (Get-Weighted $final $true)
foreach ($row in $summary) {
    '{0} | {1:F4} | {2:F4} | {3:F4} | {4:F2} | {5:F2} | {6:F2} | {7:F2}' -f
        $row.ID,$row.Prior,$row.F1,$row.Final,$row.Low,$row.High,$row.NoDebt,$row.Frozen
}
'Weighted sensitivity {0:F4}, {1:F4}, {2:F4}, {3:F4}' -f
    (Get-Weighted $senLow $false),(Get-Weighted $senHigh $false),
    (Get-Weighted $senDebt $false),(Get-Weighted $senRatio $false)

if ($Export) {
    $summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv') -NoTypeInformation
    $final | Where-Object { $_.ID -ne 'D' } | ForEach-Object { $_.Rows } |
        Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $prior | Where-Object { $_.ID -ne 'D' } | ForEach-Object { $_.Rows } |
        Export-Csv (Join-Path $PSScriptRoot '03-refute-legacy-audit.csv') -NoTypeInformation
    $payload = @(foreach ($row in $summary) {
        [ordered]@{
            name = $row.Name
            probability = $row.Probability
            fair_value = [Math]::Round($row.Final, 2, [MidpointRounding]::AwayFromZero)
        }
    })
    $json = ConvertTo-Json -InputObject $payload
    $decoded = ConvertFrom-Json -InputObject $json
    if ($decoded.Count -ne $summary.Count) { throw 'JSON outcome count' }
    foreach ($i in 0..($summary.Count - 1)) {
        $item = $decoded[$i]
        if ((@($item.PSObject.Properties.Name) -join ',') -ne 'name,probability,fair_value' -or
            ($item.name -ne $payload[$i].name) -or ([decimal]$item.probability -ne $payload[$i].probability) -or
            ([decimal]$item.fair_value -ne $payload[$i].fair_value)) { throw 'JSON schema or value mismatch.' }
    }
    $json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-verified-outcomes.json')
}
