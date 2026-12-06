$ErrorActionPreference = 'Stop'

# USD millions. Source inputs are CAT 2025 10-K Statements 1 and 5,
# September 2026 10-Q Statements and Notes 3, 4, 11, 12, 18 and 23,
# the November 30 Treasury curve and Damodaran's November 1 ERP.
$rf = [decimal]0.0493
$erp = [decimal]0.0441
$common = [decimal]459
$tax = [decimal]0.23
$dividend = [decimal]1.63 * [decimal]457.194174
$minimumCash = [decimal]3827
$liquidSecurities = [decimal]1572
$prepaidSecurities = [decimal]700
$fabickCash = [decimal]1240
$fabickHoldback = [decimal]165
$dedicatedDebt = [decimal]1260
$dedicatedRate = [decimal]0.045
$baseIndustrialDebt = [decimal](10614 + 36)
$baseFinanceDebt = [decimal](21552 + 8144 + 4855) - $dedicatedDebt
$financialReceivables = [decimal](11051 + 14402)
$nonLeaseReceivables = [decimal]18800
$allFinanceLeasesAndFailedSaleLeasebacks = [decimal]6816
$baseWholesale = [decimal]3131
$grossTrade = [decimal](13440 + 3348)
$baseAssets = [decimal]106843
$baseLiabilities = [decimal]85361
$baseBookEquity = [decimal]21482
$baseCash = [decimal]7929
$basePPE = [decimal]16011
$baseLeasePPE = [decimal]4237
$baseInventory = [decimal]22214
$prepaids = [decimal]3200
$operatingPayables = [decimal](10573 + 6038 + 2663 + 3028 + 8706)
$reportedNineMonth = [decimal[]]@(23275,12807,9336,5703,4757,42)
$reportedNineMonthIndustrial = [decimal]55708
$reportedNineMonthFinance = [decimal]2932

# Published statement figures, each ordered FY2025, 9M 2025, 9M 2026.
$incomeCashFacts = [ordered]@{
    Revenue=@(67589,48456,58640); OperatingProfit=@(11151,8491,11594)
    NetIncome=@(8884,6482,9429); DA=@(2262,1664,1826)
    CapexExLeases=@(2821,1923,2012); LeaseCapex=@(1465,1021,1214)
    DisposalProceeds=@(708,544,773); SBC=@(242,202,227)
    Acquisitions=@(47,26,893); RAndD=@(2148,1586,1749); CFO=@(11739,8148,10593)
    FinanceAdditions=@(15329,10964,13123); FinanceCollections=@(13515,9890,12149)
    FinanceSales=@(71,26,56)
}
$wcMovements = @(
    ,@(-2138,-1477,1179,438,187,1933,-176,-294)
    ,@(-788,-2015,1086,51,-296,1649,-138,-355)
    ,@(-3761,-4118,1752,354,107,4002,-251,237)
)

# Stated Model-stage driver judgments. Industrial order is Construction, Resource,
# Power Generation, Oil & Gas, Industrial, All Other. No model schedules are used.
$q4Volume = [decimal[]]@(6846,4780,3500,2220,1930,175)
$q4GrossMargins = [decimal[]]@(0.293,0.269,0.359,0.345,0.323,0.21)
$q4Expenses = [decimal[]]@(0.098,0.0305,0.0035,0.007)
$q4CapexM = [decimal](3300-2009)
$q4CapexF = [decimal]440
$q4DaM = [decimal]435
$q4DaF = [decimal]215
$q4DisposalsM = [decimal]18
$q4DisposalsF = [decimal]210
$q4Wc = [decimal]-250
$q4Credit = [decimal]450
$q4FinanceSales = [decimal]980
$q4FinanceMargin = [decimal]0.51
$initialDebtCostM = [decimal]0.048
$initialDebtCostF = [decimal]0.0435
$decWeights = [decimal[]]@(0.092,0.0918,0.0999,0.0999,0.0999,0.0833333333333333333333333333)
$fabickLatestSales = [decimal]950
$licenseRate = [decimal]0.0015
$affiliateRate = [decimal]0.0014
$industrialDisposalRate = [decimal]0.0004
$financeCapexRatio = [decimal]0.41
$financeDaRatio = [decimal]0.195
$financeSaleRatio = [decimal]0.17
$annualEarlyTaxCredit = [decimal]10
$w4Probability = [decimal]0.02
$w4AssetRecovery = [ordered]@{Cash=1; Trade=0.75; Finance=0.80; Inventory=0.48; Prepaids=0.15; PPE=0.55; Intangible=0.10; Other=0.30; Fabick=0.25; Securities=1}
$w4EstateCost = [decimal]0.05
$w4OtherClaimsRecovery = [decimal]0.90
$w4Year = 2

# Historical ROIC rows ordered 2023 to 2025, each with consolidated debt,
# program debt, equity, cash, securities, operating profit, captive interest,
# pretax income and tax provision from the CAT statements and notes.
$roicFacts = @(
    ,@(37878,1350,19503,6978,3850,12966,1030,13050,2781)
    ,@(38409,1140,19494,6889,1980,13072,1286,13373,2629)
    ,@(43330,1190,21318,9980,1230,11151,1359,11541,2768)
)

$scenarios = [ordered]@{
    W1 = @{
        Name='Dealer Franchise'; Probability=[decimal]0.55; G=[decimal]0.025; Return=[decimal]0.12; PreFade=3
        Price=[decimal[]]@(2,2,2,2,2,0)
        VolumeMix=@(
            ,@(5,3.5,2.5,2,2,1.5,1,1,0.8,0.6)
            ,@(6,4,3,2.5,2,1.5,1,1,0.8,0.6)
            ,@(17,12,7,2,0,0,1,1,0.9,0.7)
            ,@(5,4,3,2,1.5,1.5,1,1,0.8,0.6)
            ,@(3,3,2,2,1.5,1,1,1,0.8,0.6)
            ,@(0,4,4,3.5,3.5,3,3,3,2.8,2.6)
        )
        Credit=@(6.5,5,4.5,4,4,3.5,3,3,2.8,2.5)
        Gross=@(
            ,@(31,31.8,31.1,30.8)
            ,@(27.5,28.4,28.5,28.4)
            ,@(35.5,36.3,35.7,35.5)
            ,@(34.3,35,34.7,34.5)
            ,@(32.4,33,32.8,32.7)
            ,@(23,23,23,23)
        )
        Costs=@(,@(9,8.8,8.75,8.7); ,@(3.08,2.99,2.95,2.9); ,@(0.36,0.37,0.37,0.37); ,@(0.72,0.71,0.69,0.67))
        Capital=@(,@(4.6,4.7,4.15,4.0); ,@(2.34,2.48,2.52,2.48); ,@(11.0,11.8,12.4,12.4); ,@(0.20,0.18,0.15,0.12))
        Finance=@(,@(12.1,12.05,11.9,11.8); ,@(52,52.5,52.3,52))
        DebtRates=@(,@(4.8,5.0,5.2,5.2); ,@(4.45,4.7,4.8,4.8))
    }
    W2 = @{
        Name='Prime Power'; Probability=[decimal]0.35; G=[decimal]0.03; Return=[decimal]0.14; PreFade=4
        Price=[decimal[]]@(2,2,2,2,2,0)
        VolumeMix=@(
            ,@(6,4,3,2.5,2,2,1.5,1.5,1.2,1.1)
            ,@(6,4,3,2.5,2,1.7,1.5,1.5,1.2,1.1)
            ,@(22,20,17,13,9,6,4,3,2,1.6)
            ,@(6,5,4,3,2.5,2,1.7,1.5,1.3,1.2)
            ,@(4,4,3,2.5,2,2,1.5,1.5,1.2,1.1)
            ,@(0,5,5,4.5,4,4,3.5,3.5,3.2,3.1)
        )
        Credit=@(8,7,7,6.5,6,5,4.5,4,3.5,3)
        Gross=@(
            ,@(31.1,31.8,31.3,31)
            ,@(27.5,28.4,28.5,28.4)
            ,@(36,37,38.1,37.8)
            ,@(34.5,35.5,35.5,35.3)
            ,@(32.6,33.2,33.1,33)
            ,@(23,23.5,23.5,23.5)
        )
        Costs=@(,@(9.15,8.98,8.7,8.55); ,@(3.2,3.13,3.04,2.98); ,@(0.38,0.39,0.39,0.39); ,@(0.77,0.77,0.73,0.70))
        Capital=@(,@(5.2,5.55,4.90,4.35); ,@(2.36,2.57,2.68,2.65); ,@(10.8,11.1,11.9,12.0); ,@(0.28,0.26,0.22,0.18))
        Finance=@(,@(12.15,12.2,12.1,12); ,@(51.5,53,54,54))
        DebtRates=@(,@(4.8,5.0,5.2,5.2); ,@(4.45,4.7,4.85,4.85))
    }
    W3 = @{
        Name='Open Aftermarket'; Probability=[decimal]0.08; G=[decimal]0.02; Return=$null; PreFade=2
        Price=[decimal[]]@(1,1,2,2,2,0)
        VolumeMix=@(
            ,@(5,3,1.5,0,-1,0,0.5,1,1,1)
            ,@(6,4,2,0.5,0,0.2,0.5,1,1,1)
            ,@(15,10,6,2,0,-1,-0.5,0,0,0)
            ,@(5,3.5,2,1,0.5,0,0,0,0,0)
            ,@(3,2,1,0.5,0,0,0,0,0,0)
            ,@(0,3,2,1,1,1.5,2,2,2,2)
        )
        Credit=@(5,4,3,2,1.5,1.5,1.7,2,2,2)
        Gross=@(
            ,@(30.4,29.6,27.9,27.2)
            ,@(27,26.4,25.2,24.7)
            ,@(35.4,35.6,34.9,34.6)
            ,@(34.1,34.4,34.1,33.8)
            ,@(32.3,32.4,31.8,31.5)
            ,@(22.5,22,20.8,20.4)
        )
        Costs=@(,@(9.4,9.7,10.1,9.7); ,@(3.17,3.22,3.2,3.1); ,@(0.38,0.39,0.39,0.38); ,@(0.85,0.92,0.95,0.85))
        Capital=@(,@(4.6,4.75,4.0,3.70); ,@(2.34,2.48,2.50,2.42); ,@(12.0,13.3,13.7,13.5); ,@(0.22,0.23,0.14,0.10))
        Finance=@(,@(12,11.8,11.5,11.4); ,@(51,49,46,46))
        DebtRates=@(,@(4.85,5.15,5.45,5.5); ,@(4.5,4.85,5.1,5.15))
    }
}

function Sum-Decimal {
    param([decimal[]]$Values)
    $answer = [decimal]0
    foreach ($value in $Values) { $answer += $value }
    $answer
}

function Multiply-Vector {
    param([decimal[]]$Left, [decimal[]]$Right)
    $answer = [decimal]0
    for ($index = 0; $index -lt $Left.Count; $index++) { $answer += $Left[$index] * $Right[$index] }
    $answer
}

function Anchor-Ratio {
    param([decimal[]]$Path, [int]$Year)
    $spacing = @(1,3,6,10)
    $point = 0
    while ($Year -gt $spacing[$point + 1]) { $point++ }
    [decimal]0.01 * ($Path[$point] + ($Path[$point+1] - $Path[$point]) * [decimal]($Year - $spacing[$point]) / [decimal]($spacing[$point+1] - $spacing[$point]))
}

function Discount-Factor {
    param([decimal]$Rate, [int]$Years)
    $growth = [decimal]1
    for ($index = 1; $index -le $Years; $index++) { $growth *= 1 + $Rate }
    [decimal]1 / $growth
}

function Assert-Near {
    param([decimal]$Left,[decimal]$Right,[string]$Description)
    if ([math]::Abs([decimal]($Left - $Right)) -gt [decimal]0.00000001) { throw "$Description differs: $Left / $Right" }
}

function Print-Line {
    param([object[]]$Values)
    ($Values | ForEach-Object { if ($_ -is [decimal]) { $_.ToString('0.000000',[cultureinfo]::InvariantCulture) } else { "$_" } }) -join ' | '
}

Assert-Near (Discount-Factor 0.25 2) 0.64 'Known discount'
Assert-Near (Multiply-Vector @(2,3) @(4,5)) 23 'Known dot product'
Assert-Near (Anchor-Ratio @(10,20,50,70) 2) 0.15 'Known interpolation'
Assert-Near ($baseAssets - $baseLiabilities) $baseBookEquity 'Filed balance sheet'
$r = $rf + $erp
$ordinaryDebt = $baseIndustrialDebt + $baseFinanceDebt
$septExcess = $baseCash + $liquidSecurities - $minimumCash
$septCapital = $baseAssets - ($baseLiabilities - $ordinaryDebt) - $septExcess
$L = $ordinaryDebt / $septCapital
$oneThird = [decimal]1 / [decimal]3
$twoThirds = [decimal]2 / [decimal]3
$nineMonthMixScale = $reportedNineMonthIndustrial / (Sum-Decimal $reportedNineMonth)
$q4Industrial = (Sum-Decimal $q4Volume) * $nineMonthMixScale
$q4Sbc = $q4Industrial * $q4Expenses[2]
$q4Op = (Multiply-Vector $q4Volume $q4GrossMargins) * $nineMonthMixScale - $q4Industrial * (Sum-Decimal $q4Expenses) +
    $q4FinanceSales*$q4FinanceMargin - ($dedicatedDebt*$dedicatedRate + $baseFinanceDebt*$initialDebtCostF)/[decimal]4
$q4NI = ($q4Op - $baseIndustrialDebt*$initialDebtCostM/[decimal]4 + $q4Industrial*$licenseRate)*(1-$tax) + $q4Industrial*$affiliateRate
$q4MAssetChange = $q4CapexM - $q4DisposalsM - $q4DaM
$q4FAssetChange = $q4CapexF - $q4DisposalsF - $q4DaF
$trailing = [ordered]@{}
foreach ($key in $incomeCashFacts.Keys) {
    $p = $incomeCashFacts[$key]
    $trailing[$key] = [decimal]$p[0]-$p[1]+$p[2]
}
$trailing.WC = -(Sum-Decimal $wcMovements[0]) + (Sum-Decimal $wcMovements[1]) - (Sum-Decimal $wcMovements[2])
$trailing.Advances = [decimal]$wcMovements[0][5] - $wcMovements[1][5] + $wcMovements[2][5]
$trailing.NetFinanceInvestment = $trailing.FinanceAdditions - $trailing.FinanceCollections - $trailing.FinanceSales
$trailing.NetCapex = $trailing.CapexExLeases + $trailing.LeaseCapex - $trailing.DisposalProceeds
$trailing.NormalizedOP = $trailing.OperatingProfit + [decimal](444+284-125-520)
$trailing | Out-String | Write-Output
$missingWholesaleLease = $allFinanceLeasesAndFailedSaleLeasebacks - ($financialReceivables - $nonLeaseReceivables)
$fy26IndustrialByLine = for ($i = 0; $i -lt 6; $i++) { ($reportedNineMonth[$i] + $q4Volume[$i]) * $nineMonthMixScale }
$fy26Total = (Sum-Decimal $fy26IndustrialByLine) + $reportedNineMonthFinance + $q4FinanceSales
$previousCapital = [decimal]0
foreach ($i in 0..2) {
    $f = [decimal[]]$roicFacts[$i]
    $capital = $f[0]-$f[1]+$f[2]-$f[3]-$f[4]+$minimumCash
    if ($i -gt 0) {
        $economicProfit = ($f[5]+$f[6]-$f[1]*$dedicatedRate)*(1-$f[8]/$f[7])
        Print-Line @('ROIC',(2023+$i),$capital,($economicProfit/(($capital+$previousCapital)/[decimal]2)))
    }
    $previousCapital = $capital
}

function Opening-Position {
    param([int]$Revision)
    $leaseTransfer = [decimal]0
    if ($Revision -ge 2) { $leaseTransfer = $missingWholesaleLease }
    $septPortfolio = $financialReceivables + $baseWholesale + $leaseTransfer
    $programRatio = $dedicatedDebt / $septPortfolio
    $septWC = $grossTrade + $baseInventory + $prepaids - $prepaidSecurities - $operatingPayables - $baseWholesale - $leaseTransfer
    $septOther = $septCapital - $minimumCash - $septWC - $basePPE - ($septPortfolio - $dedicatedDebt)
    $netCreditOctoberNovember = $twoThirds * $q4Credit * (1 - $programRatio)
    $cashFlow = $twoThirds*($q4NI - $q4MAssetChange - $q4FAssetChange - $q4Wc) - $netCreditOctoberNovember
    $equityCompensation = [decimal]0
    if ($Revision -ge 1) { $equityCompensation = $twoThirds * $q4Sbc }
    $cashAtValuation = $baseCash + $cashFlow + $equityCompensation - $fabickCash - $dividend
    $excess = $cashAtValuation + $liquidSecurities - $minimumCash - $fabickHoldback
    $opEquity = $baseBookEquity + $twoThirds*$q4NI + $equityCompensation - $dividend - $excess
    @{
        Credit=$septPortfolio + $twoThirds*$q4Credit; ProgramRatio=$programRatio
        LeaseTransfer=$leaseTransfer; CashAtValuation=$cashAtValuation; Excess=$excess
        WC=$septWC+$twoThirds*$q4Wc; Cash=$minimumCash; DebtM=$baseIndustrialDebt; DebtF=$baseFinanceDebt
        PPEM=$basePPE-$baseLeasePPE+$twoThirds*$q4MAssetChange; PPEF=$baseLeasePPE+$twoThirds*$q4FAssetChange
        Other=$septOther+$fabickCash+$fabickHoldback; Eq=$opEquity
    }
}

function Rebuild-Outcome {
    param([string]$Id, [int]$Revision, [decimal]$Rate, [decimal]$Ramp, [string]$Test='base')
    $case = $scenarios[$Id]
    $lenderFraction = $L
    if ($Test -eq 'unlevered investment') { $lenderFraction = [decimal]0 }
    $opening = Opening-Position $Revision
    $state = $opening.Clone()
    $ratio = $opening.ProgramRatio
    $grossFY = $fy26IndustrialByLine
    $rows = [System.Collections.Generic.List[object]]::new()
    $pv = [decimal]0
    $growthFactor = [decimal]1
    $corner = @{
        Credit=$state.Credit*(1-$ratio); WC=$state.WC+$state.Cash; PPE=$state.PPEM+$state.PPEF
        Other=$state.Other
    }
    Assert-Near ($corner.Credit+$corner.WC+$corner.PPE+$corner.Other) ($state.DebtM+$state.DebtF+$state.Eq) 'Opening invested-capital identity'
    $volume = $case.VolumeMix
    if ($Revision -ge 3 -and $Id -eq 'W2') {
        # Hold the ordinary machinery cycle common to W1 and W2.
        $volume = @($scenarios.W1.VolumeMix[0],$scenarios.W1.VolumeMix[1],$volume[2],$volume[3],$volume[4],$volume[5])
    }

    foreach ($year in 1..10) {
        $isFirst = $year -eq 1
        $nextFY = for ($i = 0; $i -lt 6; $i++) {
            if ($isFirst -and $i -eq 5) { $fabickLatestSales }
            else { [decimal]$grossFY[$i] * (1 + ($case.Price[$i] + [decimal]$volume[$i][$year-1])/[decimal]100) }
        }
        $endJanuaryThroughNovember = for ($i = 0; $i -lt 6; $i++) { [decimal]$nextFY[$i]*(1-$decWeights[$i]) }
        $startDecember = for ($i = 0; $i -lt 6; $i++) {
            if ($isFirst) { $q4Volume[$i]*$nineMonthMixScale/$([decimal]3) }
            else { [decimal]$grossFY[$i]*$decWeights[$i] }
        }
        $industrialLines = for ($i = 0; $i -lt 6; $i++) { [decimal]$startDecember[$i] + $endJanuaryThroughNovember[$i] }
        $marginRates = foreach ($group in $case.Gross) { Anchor-Ratio $group $year }
        $salesM = Sum-Decimal $industrialLines
        $grossProfit = Multiply-Vector $industrialLines $marginRates
        $januaryCredit = [decimal]$state.Credit
        $financeLeaseCapital = [decimal]$state.PPEF
        $fraction = [decimal]1
        $currentSalesM = $salesM
        $stubCost = [decimal]0
        if ($isFirst) {
            $grossProfit = (Multiply-Vector $endJanuaryThroughNovember $marginRates) + (Multiply-Vector $startDecember $q4GrossMargins)
            $januaryCredit += $q4Credit * $oneThird
            $financeLeaseCapital += $q4FAssetChange*$oneThird
            $fraction = [decimal]11 / [decimal]12
            $currentSalesM = Sum-Decimal $endJanuaryThroughNovember
            $stubCost = (Sum-Decimal $startDecember)*(Sum-Decimal $q4Expenses)
        }

        $endCredit = $januaryCredit + $januaryCredit*$fraction*[decimal]$case.Credit[$year-1]/[decimal]100
        $newFinanceSales = (($januaryCredit+$endCredit)/[decimal]2+$financeLeaseCapital)*$fraction*(Anchor-Ratio $case.Finance[0] $year)
        $revenueF = $newFinanceSales
        $earningsBeforeFunding = $newFinanceSales * (Anchor-Ratio $case.Finance[1] $year)
        $capexM = (Anchor-Ratio $case.Capital[0] $year)*$currentSalesM
        if ($year -gt 6) { $capexM += $currentSalesM*$Ramp*[decimal]($year - 6)/[decimal]4 }
        $daM = $currentSalesM*(Anchor-Ratio $case.Capital[1] $year)
        $disposalM = $currentSalesM*$industrialDisposalRate
        $capexF = $newFinanceSales*$financeCapexRatio
        $daF = $newFinanceSales*$financeDaRatio
        $disposalF = $newFinanceSales*$financeSaleRatio
        if ($isFirst) {
            $revenueF += $q4FinanceSales*$oneThird
            $earningsBeforeFunding += $q4FinanceSales*$q4FinanceMargin*$oneThird
            $capexM += $q4CapexM*$oneThird
            $daM += $q4DaM*$oneThird
            $disposalM += $q4DisposalsM*$oneThird
            $capexF += $q4CapexF*$oneThird
            $daF += $q4DaF*$oneThird
            $disposalF += $q4DisposalsF*$oneThird
        }

        $revenue = $salesM + $revenueF
        $cash = $minimumCash*$revenue/$fy26Total
        $wc = $salesM*(Anchor-Ratio $case.Capital[2] $year)
        $cashOperatingCosts = $stubCost
        foreach ($path in $case.Costs) { $cashOperatingCosts += $currentSalesM*(Anchor-Ratio $path $year) }
        $fundingInterest = [decimal]$state.Credit*$ratio*$dedicatedRate
        $ebit = $grossProfit - $cashOperatingCosts + $earningsBeforeFunding - $fundingInterest
        $capex = $capexM + $capexF
        $da = $daM + $daF
        $disposals = $disposalM + $disposalF
        if ($Test -eq 'held ratios' -and $year -gt $case.PreFade) {
            $lastPreFade = $rows[$case.PreFade-1]
            $scaled = $revenue/$lastPreFade.Revenue
            $ebit = $lastPreFade.EBIT*$scaled
            $capex = $lastPreFade.Capex*$scaled
            $da = $lastPreFade.DA*$scaled
            $disposals = $lastPreFade.Disposals*$scaled
            $wc = $lastPreFade.WCN*$scaled - $cash
        }
        $creditAdd = ($endCredit - $state.Credit)*(1-$ratio)
        $acquisitions = $currentSalesM*(Anchor-Ratio $case.Capital[3] $year)
        $currentWC = $cash+$wc
        $wcAdd = $currentWC-$corner.WC
        $capexNet = $capex-$da-$disposals
        $reinvestment = $capexNet+$wcAdd+$creditAdd+$acquisitions
        $netPpeF = $capexF-$daF-$disposalF
        $newDebtF = $lenderFraction*($netPpeF+$creditAdd)
        $newDebt = $lenderFraction*$reinvestment
        $rateM = Anchor-Ratio $case.DebtRates[0] $year
        $rateF = Anchor-Ratio $case.DebtRates[1] $year
        $interestF = [decimal]$state.DebtF*$rateF
        $interestM = [decimal]$state.DebtM*$rateM
        $credit = [decimal]0
        if ($year -le 3) { $credit = $annualEarlyTaxCredit }
        $net = ($ebit - $interestF - $interestM + $salesM*$licenseRate)*(1-$tax) + $credit + $salesM*$affiliateRate
        $cf = $net+$da-$capex+$disposals-$wcAdd-$creditAdd-$acquisitions+$newDebt
        Assert-Near $cf ($net-$reinvestment+$newDebt) "$Id $year owner cash"
        $debtF = $state.DebtF+$newDebtF
        $debtM = $state.DebtM+$newDebt-$newDebtF
        $eq = $state.Eq+$net-$cf
        $ppe = $corner.PPE+$capexNet
        $other = $corner.Other+$acquisitions
        $netCredit = $endCredit*(1-$ratio)
        $capital = $currentWC+$ppe+$other+$netCredit
        Assert-Near $capital ($debtM+$debtF+$eq) "$Id $year closing capital"
        $growthFactor *= 1+$Rate
        $pv += $cf/$growthFactor
        $rows.Add([pscustomobject]@{
            Year=$year; Revenue=$revenue; MP=$salesM; FinanceSales=$revenueF; PG=$industrialLines[2]; FYPG=$nextFY[2]
            Gross=$grossProfit; EBIT=$ebit; OP=$ebit-$interestF; NI=$net; Capex=$capex; CapexM=$capex-$capexF; DA=$da; Disposals=$disposals
            WC=$wc; WCN=$currentWC; WCAdd=$wcAdd; Credit=$netCredit; NetCreditAdd=$creditAdd; Acquisitions=$acquisitions
            Investment=$reinvestment; NewDebt=$newDebt; CF=$cf; DebtM=$debtM; DebtF=$debtF; PPE=$ppe; Other=$other; Equity=$eq
            DebtRateM=$rateM; DebtRateF=$rateF; Check=$capital-$debtM-$debtF-$eq
            FundingCoverage=$earningsBeforeFunding/($interestF+$fundingInterest)
        })
        $state = @{Credit=$endCredit; PPEF=$state.PPEF+$netPpeF; DebtM=$debtM; DebtF=$debtF; Eq=$eq}
        $corner = @{Credit=$netCredit; WC=$currentWC; PPE=$ppe; Other=$other}
        $grossFY = $nextFY
    }

    $period10 = $rows[9]
    $g = [decimal]$case.G
    $ron = $Rate
    if ($null -ne $case.Return) { $ron = [decimal]$case.Return }
    $nopat = $period10.EBIT*(1+$g)*(1-$tax)
    $borrowingCostNext = $period10.DebtM*$period10.DebtRateM+$period10.DebtF*$period10.DebtRateF
    $netNext = $nopat - $borrowingCostNext*(1-$tax) + $period10.MP*(1+$g)*($licenseRate*(1-$tax)+$affiliateRate)
    $newCapital = $nopat*$g/$ron
    $rawRatioCapital = ($period10.Capex-$period10.DA-$period10.Disposals+$period10.Acquisitions)*(1+$g) + ($period10.WCN+$period10.Credit)*$g
    $terminalCF = $netNext - $newCapital*(1-$lenderFraction)
    $tv = $terminalCF/($Rate-$g)
    $pvtv = $tv/$growthFactor
    $value = ($pv+$pvtv+$opening.Excess)/$common
    [pscustomobject]@{
        Rows=$rows; PV=$pv; PVTV=$pvtv; TV=$tv; Value=[math]::Max([decimal]0,$value); Unfloored=$value
        NOPAT=$nopat; NetNext=$netNext; Reinvestment=$newCapital; TermCF=$terminalCF; RatioCapital=$rawRatioCapital
        ReinvestShare=$g/$ron; Return=$ron; Excess=$opening.Excess; TerminalBorrowing=$lenderFraction*$newCapital
        TerminalInterest=$borrowingCostNext; DiscountP10=1/$growthFactor
        ImplicitDebtGrowth=$lenderFraction*$newCapital/($period10.DebtM+$period10.DebtF)
    }
}

function Rebuild-Recovery {
    param([int]$Revision)
    $opening = Opening-Position $Revision
    $asset = @{
        Cash=$opening.CashAtValuation; Trade=$grossTrade+$twoThirds*$q4Wc-$opening.LeaseTransfer
        Finance=$financialReceivables+$twoThirds*$q4Credit+$opening.LeaseTransfer; Inventory=$baseInventory
        Prepaids=$prepaids-$prepaidSecurities; PPE=$opening.PPEM+$opening.PPEF; Intangible=409
        Other=6699-$liquidSecurities+$prepaidSecurities; Fabick=$fabickCash+$fabickHoldback; Securities=$liquidSecurities
    }
    $recovery = [decimal]0
    foreach ($class in $w4AssetRecovery.Keys) { $recovery += [decimal]$w4AssetRecovery[$class]*$asset[$class] }
    $debt = $ordinaryDebt+$dedicatedDebt
    $otherClaims = ($baseLiabilities-$debt)*$w4OtherClaimsRecovery+$fabickHoldback
    $residual = $recovery*(1-$w4EstateCost)-$debt-$otherClaims
    $unfloored = $residual*(Discount-Factor $r $w4Year)/$common
    [pscustomobject]@{Gross=$recovery; Fees=$recovery*$w4EstateCost; Debt=$debt; OtherClaims=$otherClaims; Residual=$residual; Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored)}
}

$probabilitySum = $w4Probability
foreach ($id in $scenarios.Keys) { $probabilitySum += $scenarios[$id].Probability }
Assert-Near $probabilitySum 1 'Probabilities'
Print-Line @('CONSTANTS', $r,$L,$common,(Discount-Factor $r 10),$missingWholesaleLease,$q4Sbc,$fy26Total,($q4Industrial+$q4FinanceSales),$q4Op,$q4NI)
Write-Output 'RUN | ID | EPS | Yr1Sales | Yr1OP | Yr1Cash | Yr10Sales | Yr10OP | Yr10EconMargin | Yr10CapexM pct | Yr10Capex | Yr10DA | Yr10WCN | NOPAT11 | Net11 | Invest11 | Debt11 | CF11 | TV | PV10 | PVTV | Excess | FY30PG | P10 finance coverage'
$all = @{}
$priorWeighted = [decimal]0
foreach ($revision in 0..3) {
    $weighted = [decimal]0
    foreach ($id in $scenarios.Keys) {
        $firstPass = Rebuild-Outcome $id $revision $r 0
        $final = $firstPass.Rows[9]
        $ramp = ($firstPass.Reinvestment-$firstPass.RatioCapital)/($final.MP*(1+$scenarios[$id].G))
        $base = Rebuild-Outcome $id $revision $r $ramp
        $first = $base.Rows[0]
        $end = $base.Rows[9]
        Assert-Near $base.Reinvestment $base.RatioCapital "$id terminal investment"
        $weighted += $base.Value*$scenarios[$id].Probability
        $all["$revision-$id"] = $base
        Print-Line @($revision,$id,$base.Value,$first.Revenue,$first.OP,$first.CF,$end.Revenue,$end.OP,($end.EBIT/$end.Revenue),($end.CapexM/$end.MP),$end.Capex,$end.DA,$end.WCN,$base.NOPAT,$base.NetNext,$base.Reinvestment,$base.TerminalBorrowing,$base.TermCF,$base.TV,$base.PV,$base.PVTV,$base.Excess,$base.Rows[3].FYPG,$end.FundingCoverage)
        if ($revision -in 0,3) {
            $minus = Rebuild-Outcome $id $revision ($r-[decimal]0.01) $ramp
            $plus = Rebuild-Outcome $id $revision ($r+[decimal]0.01) $ramp
            $noBorrow = Rebuild-Outcome $id $revision $r $ramp 'unlevered investment'
            $held = Rebuild-Outcome $id $revision $r $ramp 'held ratios'
            $prefade = $base.Rows[$scenarios[$id].PreFade-1]
            Print-Line @('SENS',$revision,$id,$minus.Value,$plus.Value,$noBorrow.Value,$held.Value,$held.RatioCapital,$held.Reinvestment,$prefade.Year,($prefade.EBIT/$prefade.Revenue),($prefade.Capex/$prefade.Revenue),($prefade.DA/$prefade.Revenue),($prefade.WCN/$prefade.Revenue))
        }
    }
    $w4 = Rebuild-Recovery $revision
    $opening = Opening-Position $revision
    Print-Line @('W4',$revision,$w4.Gross,$w4.Fees,$w4.Debt,$w4.OtherClaims,$w4.Residual,$w4.Unfloored,$w4.Value)
    $weighted += $w4.Value*$w4Probability
    Print-Line @('OPEN',$revision,$opening.CashAtValuation,$opening.Excess,$opening.WC,($opening.Credit*(1-$opening.ProgramRatio)),$opening.Eq)
    Print-Line @('WEIGHTED',$revision,$weighted,($weighted-$priorWeighted))
    $priorWeighted = $weighted
}

foreach ($id in $scenarios.Keys) {
    $base = $all["3-$id"]
    $first = $base.Rows[0]
    $third = $base.Rows[2]
    $last = $base.Rows[9]
    $secondLast = $base.Rows[8]
    Print-Line @('ECONOMICS',$id,($last.Revenue/$secondLast.Revenue-1),($last.OP/$last.Revenue),
        (($third.OP-$first.OP)/($third.Revenue-$first.Revenue)),
        (($last.OP-$third.OP)/($last.Revenue-$third.Revenue)),($last.PG/$last.Revenue),
        ($last.Credit),$base.ImplicitDebtGrowth, $base.TerminalInterest)
    Write-Output "CHECK $id corrected year | sales | GP | OP | net | DA | capex | disposal | WC | credit | acquisitions | borrowing | owner cash | capex/share | funded debt | equity | residual"
    foreach ($t in $base.Rows) {
        Print-Line @($t.Year,$t.Revenue,$t.Gross,$t.OP,$t.NI,$t.DA,$t.Capex,$t.Disposals,$t.WCAdd,$t.NetCreditAdd,$t.Acquisitions,$t.NewDebt,$t.CF,($t.CapexM/$t.MP),($t.DebtM+$t.DebtF),$t.Equity,$t.Check)
    }
}

