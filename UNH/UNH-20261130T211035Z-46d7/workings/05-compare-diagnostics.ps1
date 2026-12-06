$ErrorActionPreference = 'Stop'

# USD billions except dollars per share. Forecast inputs are for diagnostics only.
# MarketScreener, November 30, 2026, Annual and Quarterly Income Statement.
$consensusRevenueYear = [decimal[]]@(448.974,463.169,489.563)
$consensusCommonYear = [decimal[]]@(17.498,20.174,22.633)
$consensusRevenueQ4 = [decimal[]]@(112.395,118.036)
$consensusCommonQ4 = [decimal[]]@(1.757,2.380)
$consensusRevenueNine28 = [decimal[]]@(120.655,122.474,122.894)
$consensusCommonNine28 = [decimal[]]@(8.344,7.076,5.223)
$consensusRevenueQ27 = [decimal[]]@(113.791,115.466,116.460,118.036)
$consensusCommonQ27 = [decimal[]]@(7.178,6.056,4.570,2.380)

# C1: independently modeled provider-ownership separation, with the base path
# continuing through period 2. Values below are percentage-point changes.
# Clinical operations' volume, direct cost and overhead, then insurer cost,
# group capex, other investment and funded-debt coupon by affected period.
$providerProbability = [decimal]0.05
$radvProbability = [decimal]0.05
$providerVolume = @{3=[decimal]-5;4=[decimal]-2}
$providerDirect = @{3=[decimal]0.35;4=[decimal]0.35;5=[decimal]0.35;6=[decimal]0.35;7=[decimal]0.30;8=[decimal]0.25;9=[decimal]0.25;10=[decimal]0.25}
$providerOverhead = @{3=[decimal]1.00;4=[decimal]0.50;5=[decimal]0.40;6=[decimal]0.40;7=[decimal]0.40;8=[decimal]0.40;9=[decimal]0.40;10=[decimal]0.40}
$insurerDirect = @{3=[decimal]0.15;4=[decimal]0.15;5=[decimal]0.15;6=[decimal]0.15;7=[decimal]0.15;8=[decimal]0.15;9=[decimal]0.15;10=[decimal]0.15}
$separatedPharmacyVolume = @{3=[decimal]-2}
$separatedPharmacyDirect = @{3=[decimal]0.25;4=[decimal]0.25;5=[decimal]0.15;6=[decimal]0.15;7=[decimal]0.15;8=[decimal]0.15;9=[decimal]0.15;10=[decimal]0.15}
$separationCapex = @{3=[decimal]0.05;4=[decimal]0.04}
$separationOther = @{3=[decimal]0.10;4=[decimal]0.05}
$separationCoupon = @{3=[decimal]0.25;4=[decimal]0.20;5=[decimal]0.10}

# Outside convention inputs. Never used by the retained valuation.
$stockoscopeRate = [decimal]0.0745
$stockoscopePeriod = 5
$stockoscopeGrowth = [decimal]0.0318
$levinShareCount = [decimal]0.882
$levinCashWeight = [decimal]0.60
$levinYield = [decimal]0.06
$levinMultiples = [decimal[]]@(11,12,18,11)
$levinFullyLoadedDebt = [decimal]83.280
$raymondMultiple = [decimal]16
$fpiDcfWeight = [decimal]0.50
$invariantCulture = [Globalization.CultureInfo]::InvariantCulture

# Dot-source the independently audited base to reuse filed inputs and cash-flow logic.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null
Confirm-Near (([decimal]120 * 11 + [decimal]120) / 12) 120 'Known calendar splice'
$yieldDiscount = [decimal]1
1..2 | ForEach-Object { $yieldDiscount *= [decimal]1.10 }
Confirm-Near ([decimal]121 / $yieldDiscount) 100 'Known two-year discount'

function Read-Curves([string]$specification, [int]$year) {
    foreach ($line in ($specification -split '\|')) {
        $points = [decimal[]]($line.Trim() -split '\s+')
        if ($points.Count -eq 10) { $points[$year-1] / 100; continue }
        $upper = 1
        while ($year -gt $quarters[$upper]) { $upper++ }
        $lower = $upper - 1
        $weight = ([decimal]$year - $quarters[$lower]) / ($quarters[$upper] - $quarters[$lower])
        (($points[$lower] * (1 - $weight)) + ($points[$upper] * $weight)) / 100
    }
}

function Expand-Curve([string]$source, [array]$adjustments) {
    $sourceParts = $source.Split('|')
    $newCurve = for ($line=0; $line -lt $sourceParts.Count; $line++) {
        $numbers = for ($year=1; $year -le 10; $year++) {
            $basePoint = Read-Curves $sourceParts[$line] $year
            $increment = [decimal]0
            if ($adjustments[$line] -and $adjustments[$line].ContainsKey($year)) {
                $increment = $adjustments[$line][$year]
            }
            ($basePoint * 100 + $increment).ToString('0.##################',$invariantCulture)
        }
        $numbers -join ' '
    }
    $newCurve -join ' | '
}

function Get-WeightedEquity($evaluations, $weights, [decimal]$distress) {
    $total = $distress * $weights.F
    foreach ($key in $evaluations.Keys) { $total += $weights[$key] * $evaluations[$key].Value }
    return $total
}

function Get-EquityAtHorizon($case, [decimal]$discountRate, [int]$horizon,
    [decimal]$growth, [decimal]$newReturn) {
    $factor = [decimal]1
    $pv = [decimal]0
    for ($year=1; $year -le $horizon; $year++) {
        $factor *= 1 + $discountRate
        $pv += $case.Rows[$year-1].Cash / $factor
    }
    $end = $case.Rows[$horizon-1]
    $nopat = $end.EBIT * (1 + $growth) * (1 - $cashTax)
    $common = $nopat - $end.Debt * $end.Coupon * (1 - $cashTax) -
        $end.Revenue * (1 + $growth) * $minorityRevenueRate
    $investment = $growth * $nopat / $newReturn
    $cash = $common - $investment + $leverage * $investment
    return [math]::Max([decimal]0,($pv + $cash / ($discountRate - $growth) / $factor + $excessCash) / $shareCount)
}

function Get-CapitalProviderValue($case, [decimal]$discountRate, [decimal]$growth, [decimal]$newReturn) {
    $openingLoan = $fundedDebt
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $case.Rows) {
        $tax = $cashTax
        if ($row.Year -le 2) { $tax = $initialTax }
        $creditorInterestAfterTax = $openingLoan * $row.Coupon * (1 - $tax)
        $cashBeforeFinancing = $row.Cash - $row.NetBorrow + $creditorInterestAfterTax
        $factor *= 1 + $discountRate
        $pv += $cashBeforeFinancing / $factor
        $openingLoan = $row.Debt
    }
    $end = $case.P10
    $terminalNopat = $case.TerminalNOPAT
    $terminalCash = $terminalNopat - $end.Revenue * (1 + $growth) * $minorityRevenueRate -
        $growth * $terminalNopat / $newReturn
    $continuing = $terminalCash / ($discountRate - $growth)
    return [math]::Max([decimal]0,($pv + $continuing / $factor + $excessCash - $fundedDebt - $seller) / $shareCount)
}

function Measure-Calendar27([string]$id) {
    $affiliates = @(Read-Curves $affiliateCurves[$id] 1)
    $segmentEbit = [decimal[]]@(0,0,0,0)
    $sales = [decimal]0
    for ($i=0; $i -lt 4; $i++) {
        $volume,$price,$direct,$overhead = Read-Curves $segmentCurves[$id][$i] 1
        $gross = $fiscal26Segment[$i] * (1 + $volume) * (1 + $price)
        $segmentEbit[$i] = $gross * (1 - $direct - $overhead)
        $sales += $gross * (1 - $affiliates[$i])
    }
    $workingRatio,$capexRatio,$daRatio,$otherRatio,$coupon = Read-Curves $corporateCurves[$id] 1
    $workMove = $sales * $workingRatio - ($workingAssets - $workingLiabilities + $q4Working)
    $da = $sales * $daRatio
    $capex = $sales * $capexRatio
    $other = $sales * $otherRatio
    $minorityIncome = $sales * $minorityRevenueRate
    $common = ((Get-Sum $segmentEbit) - $fundedDebt * $coupon) * (1 - $initialTax) - $minorityIncome
    $netInvestment = $capex - $da + $workMove + $other
    $ownerFlow = $common - $netInvestment + $leverage * $netInvestment - $seller
    $cfoLessCapex = $common + $minorityIncome + $sales * $sbcRevenueRate + $da - $capex - $workMove
    $partEnterprise = [decimal]0
    for ($i=0; $i -lt 4; $i++) { $partEnterprise += $segmentEbit[$i] * $levinMultiples[$i] }
    [pscustomobject]@{
        OwnerFlow=$ownerFlow; NormalOperatingCashLessCapex=$cfoLessCapex; PartEnterprise=$partEnterprise
    }
}

$original = [ordered]@{}
foreach ($id in @('A','B','C','D','E')) {
    $original[$id] = Measure-Case $id $rate $leverage @()
}
$distressOriginal = [math]::Max([decimal]0,(Measure-Distress $rate))
$comparableStart = Get-WeightedEquity $original $probability $distressOriginal
Confirm-Near $comparableStart ([decimal]326.92191553940488003712217473) 'Refute starting valuation'
$oldProbability = [ordered]@{}
foreach ($id in $probability.Keys) { $oldProbability[$id] = $probability[$id] }

$segmentCurves.G = @(
    (Expand-Curve $segmentCurves.A[0] @($null,$null,$insurerDirect,$null))
    (Expand-Curve $segmentCurves.A[1] @($providerVolume,$null,$providerDirect,$providerOverhead))
    $segmentCurves.A[2]
    (Expand-Curve $segmentCurves.A[3] @($separatedPharmacyVolume,$null,$separatedPharmacyDirect,$null))
)
$corporateCurves.G = Expand-Curve $corporateCurves.A @($null,$separationCapex,$null,$separationOther,$separationCoupon)
$affiliateCurves.G = $affiliateCurves.A
$terminalGrowth.G = $terminalGrowth.A
$probability.A -= $providerProbability
$probability.G = $providerProbability
$intermediateProbability = [ordered]@{}
foreach ($id in $probability.Keys) { $intermediateProbability[$id] = $probability[$id] }
$probability.A -= $radvProbability
$probability.C += $radvProbability
Confirm-Near (Get-Sum ([decimal[]]@($probability.Values))) 1 'Revised probabilities'
$revised = [ordered]@{}
foreach ($id in $original.Keys) { $revised[$id] = $original[$id] }
$revised.G = Measure-Case 'G' $rate $leverage @()
foreach ($period in 0..1) {
    Confirm-Near $revised.G.Rows[$period].Common $original.A.Rows[$period].Common "G income before separation, period $period"
    Confirm-Near $revised.G.Rows[$period].Revenue $original.A.Rows[$period].Revenue "G sales before separation, period $period"
}

# An annual aggregate and Q4 estimates can come from separate analyst panels.
# Take each published annual line as control and use the Q4 legs for the splice.
$q4Sales = @($consensusRevenueQ4[0],$consensusRevenueQ4[1],
    ($consensusRevenueYear[2] - (Get-Sum $consensusRevenueNine28)))
$q4Income = @($consensusCommonQ4[0],$consensusCommonQ4[1],
    ($consensusCommonYear[2] - (Get-Sum $consensusCommonNine28)))
$performingWeight = 1 - $probability.F

$consensusResults = for ($year=1; $year -le 2; $year++) {
    $sales = $consensusRevenueYear[$year] + ($q4Sales[$year-1] - $q4Sales[$year]) / 3
    $income = $consensusCommonYear[$year] + ($q4Income[$year-1] - $q4Income[$year]) / 3
    $weightSales = $weightIncome = $refuteSales = $refuteIncome = [decimal]0
    foreach ($id in $revised.Keys) {
        $row = $revised[$id].Rows[$year-1]
        $weightSales += $probability[$id] * $row.Revenue
        $weightIncome += $probability[$id] * $row.Common
        if ($oldProbability.Contains($id)) {
            $refuteSales += $oldProbability[$id] * $original[$id].Rows[$year-1].Revenue
            $refuteIncome += $oldProbability[$id] * $original[$id].Rows[$year-1].Common
        }
    }
    $base = $original.A.Rows[$year-1]
    $gap = $income - $base.Common
    $scale = ($sales - $base.Revenue) * ($base.Common / $base.Revenue)
    [pscustomobject]@{
        Period=$year; ConsensusRevenue=$sales; ConsensusNetIncome=$income; ConsensusEPS=$income/$shareCount
        GoingConcernWeightedRevenue=$weightSales/$performingWeight
        GoingConcernWeightedIncome=$weightIncome/$performingWeight
        GoingConcernWeightedEPS=$weightIncome/$performingWeight/$shareCount
        RefuteWeightedRevenue=$refuteSales/$performingWeight
        RefuteWeightedIncome=$refuteIncome/$performingWeight
        RefuteWeightedEPS=$refuteIncome/$performingWeight/$shareCount
        UnconditionalGoingConcernSalesContribution=$weightSales
        UnconditionalGoingConcernIncomeContribution=$weightIncome
        UnconditionalGoingConcernEPSContribution=$weightIncome/$shareCount
        CaseARevenue=$base.Revenue; CaseANetIncome=$base.Common; CaseAEPS=$base.Common/$shareCount
        Gap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale
    }
}

$changedValue = Get-WeightedEquity $revised $probability $distressOriginal
$providerReweighting = Get-WeightedEquity $revised $intermediateProbability $distressOriginal
$provider = $revised.G
$providerResults = [pscustomobject]@{
    ID='G'; Probability=$probability.G; Value=$provider.Value; Unfloored=$provider.Unfloored
    Low=(Measure-Case 'G' ($rate-[decimal]0.01) $leverage @()).Value
    High=(Measure-Case 'G' ($rate+[decimal]0.01) $leverage @()).Value
    NoNewBorrowing=(Measure-Case 'G' $rate 0 @()).Value
    Frozen=(Measure-Case 'G' $rate $leverage $provider.Rows).Value
    TerminalIncome=$provider.TerminalCommon; TerminalInvestment=$provider.TerminalI
    TerminalCash=$provider.TerminalFCFE; TerminalPV=$provider.TVPV; PV10=$provider.PV10
    P10Margin=$provider.P10.Margin; P10Revenue=$provider.P10.Revenue
    P10Growth=$provider.P10.Revenue/$provider.Rows[8].Revenue-1
    RevisedWeighted=$changedValue; C1SignedEffect=$providerReweighting-$comparableStart
    C2SignedEffect=$changedValue-$providerReweighting
}

# Convention bridge starts from the refuted, unadjusted valuation each time.
# Morningstar's endpoint removes perpetual excess return, holding explicit rows
# and discount rate fixed. This does not estimate the proprietary fade.
$msEnd = $msCapitalProvider = $fpiCapitalProvider = $stockRate = $stockHorizon = $stockGrowth = $raymondProxy = [decimal]0
$levinCapitalizedOwners = $levinCapitalizedCFO = $levinSOTP = $levinLoadedSOTP = [decimal]0
foreach ($id in $original.Keys) {
    $w = $oldProbability[$id]
    $base = $original[$id]
    $g = $terminalGrowth[$id]
    $msEnd += $w * (Get-EquityAtHorizon $base $rate 10 $g $rate)
    $msCapitalProvider += $w * (Get-CapitalProviderValue $base $rate $g $rate)
    $fpiCapitalProvider += $w * (Get-CapitalProviderValue $base $rate $g $terminalReturn)
    $stockRate += $w * (Get-EquityAtHorizon $base $stockoscopeRate 10 $g $terminalReturn)
    $stockHorizon += $w * (Get-EquityAtHorizon $base $stockoscopeRate $stockoscopePeriod $g $terminalReturn)
    $stockGrowth += $w * (Get-EquityAtHorizon $base $stockoscopeRate $stockoscopePeriod $stockoscopeGrowth $terminalReturn)
    $raymondProxy += $w * $base.Rows[1].Common * $raymondMultiple / $shareCount
    $calendar27 = Measure-Calendar27 $id
    $levinCapitalizedOwners += $w * [math]::Max([decimal]0,($calendar27.OwnerFlow / $levinYield / $levinShareCount))
    $levinCapitalizedCFO += $w * [math]::Max([decimal]0,($calendar27.NormalOperatingCashLessCapex / $levinYield / $levinShareCount))
    $levinSOTP += $w * [math]::Max([decimal]0,(($calendar27.PartEnterprise - $fundedDebt - $seller) / $levinShareCount))
    $levinLoadedSOTP += $w * [math]::Max([decimal]0,(($calendar27.PartEnterprise - $levinFullyLoadedDebt) / $levinShareCount))
}
$stockRate += $oldProbability.F * [math]::Max([decimal]0,(Measure-Distress $stockoscopeRate))
$stockHorizon += $oldProbability.F * [math]::Max([decimal]0,(Measure-Distress $stockoscopeRate))
$stockGrowth += $oldProbability.F * [math]::Max([decimal]0,(Measure-Distress $stockoscopeRate))
$levinDenominator = $comparableStart * $shareCount / $levinShareCount
$levinCap = $levinDenominator * (1 - $levinCashWeight) + $levinCapitalizedOwners * $levinCashWeight
$levinCFO = $levinDenominator * (1 - $levinCashWeight) + $levinCapitalizedCFO * $levinCashWeight
$levinBlend = $levinSOTP * (1 - $levinCashWeight) + $levinCapitalizedCFO * $levinCashWeight
$levinLoaded = $levinLoadedSOTP * (1 - $levinCashWeight) + $levinCapitalizedCFO * $levinCashWeight
$fpiCapitalBasis = $fpiCapitalProvider * $fpiDcfWeight + $comparableStart * (1 - $fpiDcfWeight)

[pscustomobject]@{
    Start=$comparableStart; Q4Revenue=$q4Sales; Q4NetIncome=$q4Income
    FY27QuarterRevenueLessAnnual=(Get-Sum $consensusRevenueQ27)-$consensusRevenueYear[1]
    FY27QuarterIncomeLessAnnual=(Get-Sum $consensusCommonQ27)-$consensusCommonYear[1]
    FY26ConsensusNetIncomeMinusOctoberFloor=$consensusCommonYear[0]-$guidanceCommonFloor
    Consensus=$consensusResults; Provider=$providerResults
    Bridge=[ordered]@{
        MorningstarTerminalAtR=$msEnd; MorningstarTerminalChange=$msEnd-$comparableStart
        MorningstarCapitalProviderProxy=$msCapitalProvider
        MorningstarCapitalProviderChange=$msCapitalProvider-$msEnd
        StockoscopeRate=$stockRate; StockoscopeRateChange=$stockRate-$comparableStart
        StockoscopeFiveYears=$stockHorizon; StockoscopeHorizonChange=$stockHorizon-$stockRate
        StockoscopeCommonGrowth=$stockGrowth; StockoscopeGrowthChange=$stockGrowth-$stockHorizon
        LevinShareCount=$levinDenominator; LevinSharesChange=$levinDenominator-$comparableStart
        LevinCapitalization=$levinCap; LevinCapitalizationChange=$levinCap-$levinDenominator
        LevinCFO=$levinCFO; LevinCFOChange=$levinCFO-$levinCap
        LevinSOTP=$levinBlend; LevinSOTPChange=$levinBlend-$levinCFO
        LevinLoadedDebt=$levinLoaded; LevinLoadedDebtChange=$levinLoaded-$levinBlend
        RaymondPeriod2EarningsMultiple=$raymondProxy; RaymondMultipleChange=$raymondProxy-$comparableStart
        FpiCapitalBasis=$fpiCapitalBasis; FpiCapitalBasisChange=$fpiCapitalBasis-$comparableStart
    }
} | ConvertTo-Json -Depth 6

$provider.Rows | Format-Table Year,@{e={'{0:F2}' -f $_.Revenue};l='Revenue'},
    @{e={'{0:F2}' -f $_.EBIT};l='EBIT'},@{e={'{0:F2}' -f $_.Common};l='Common'},
    @{e={'{0:F2}' -f $_.NetI};l='NetI'},@{e={'{0:F2}' -f $_.NetBorrow};l='NetBorrow'},
    @{e={'{0:F2}' -f $_.Cash};l='Owner Cash'},@{e={'{0:F2}' -f $_.Assets};l='Assets'},
    @{e={'{0:F2}' -f $_.Debt};l='Debt'},@{e={'{0:F2}' -f $_.Equity};l='Equity'} | Out-String -Width 130
