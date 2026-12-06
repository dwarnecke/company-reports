param([string]$RefuteScript = (Join-Path $PSScriptRoot '04-refute-recompute.ps1'))
$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement, retrieved 2026-11-30. USDm.
$fiscal = @{
    2027 = @{ Revenue=[decimal]4765; Income=[decimal]180.5 }
    2028 = @{ Revenue=[decimal]5486; Income=[decimal]355.4 }
}
$q4 = @{
    2026 = @{ Revenue=[decimal]1098; Income=[decimal]34.90 }
    2027 = @{ Revenue=[decimal]1345; Income=[decimal]83.12 }
}
$firstNine = @{
    2027 = @{ Revenue=[decimal](1073+1148+1157); Income=[decimal]24.43+[decimal]46.8+[decimal]7.441 }
    2028 = @{ Revenue=[decimal](1231+1300+1303); Income=[decimal]67.23+[decimal]89.93+[decimal]48.80 }
}
$listedShares = [decimal]380.350154 # Q3 2026 interim, Note 14. MarketScreener rounds to thousands.
$filed2024Revenue = [decimal]2811
$filed2024LikeForLike = [decimal]2749
$aggregator2024Revenue = [decimal]2668
$filedFY25Borrowings = [decimal]1359
$filedFY25Cash = [decimal]3803
$filedFY25CFO = [decimal]-1032
$filedFY25Capex = [decimal]30
$newConstructsHorizon = 6 # P6 ends November 2032. No outside earnings assumptions are loaded.
$defaultGrowthExitHorizon = 5
$valueInvestingRate = [decimal]0.1322
$valueInvestingShares = [decimal]378.11
$alphaSpreadRate = [decimal]0.0914
$alphaSpreadShares = [decimal]377.5
$factorsTodayRate = [decimal]0.12
$factorsTodayShares = [decimal]402
$factorsTodayHorizon = 2
$factorsTodayMultiple = [decimal]20
$factorsTodayLowMultiple = [decimal]16

function Get-NovemberYear([decimal]$CalendarFull, [decimal]$PriorQ4, [decimal]$CalendarQ4) {
    $CalendarFull + ($PriorQ4-$CalendarQ4)/3
}

if ((Get-NovemberYear 120 33 30) -ne [decimal]121) { throw 'November rebase known-answer check failed.' }
. $RefuteScript | Out-Null

$recast = @{}
$recast[2027] = $q4[2027]
$recast[2028] = @{
    Revenue=$fiscal[2028].Revenue-$firstNine[2028].Revenue
    Income=$fiscal[2028].Income-$firstNine[2028].Income
}
$baseScenarios = @{}
$totalBase = [decimal]0
foreach ($valuationCase in $scenarios) {
    $baseScenarios[$valuationCase.ID] = Get-Value $valuationCase $r $false $false $ftcCash
    $totalBase += $valuationCase.Weight*$baseScenarios[$valuationCase.ID].Value
}
$defaultValue = (Get-Estate $r).Value
$totalBase += $defaultValue*$defaultWeight
Assert-Close $totalBase ([decimal]14.141781) 'Refuted weighted starting value'

for ($periodIndex=0; $periodIndex -lt 2; ++$periodIndex) {
    $year = 2027+$periodIndex
    $conRevenue = Get-NovemberYear $fiscal[$year].Revenue $q4[$year-1].Revenue $recast[$year].Revenue
    $conNet = Get-NovemberYear $fiscal[$year].Income $q4[$year-1].Income $recast[$year].Income
    $goingRevenue = [decimal]0
    $goingNet = [decimal]0
    foreach ($valuationCase in $scenarios) {
        $incomeRow = $baseScenarios[$valuationCase.ID].Rows[$periodIndex]
        $goingRevenue += $valuationCase.Weight*$incomeRow.Revenue
        $goingNet += $valuationCase.Weight*$incomeRow.NI
    }
    $central = $baseScenarios.C.Rows[$periodIndex]
    $gap = $conNet-$central.NI
    $scale = ($conRevenue-$central.Revenue)*$central.NI/$central.Revenue
    $unattributed = $gap-$scale
    Write-Output ('P{0} consensus rev/net/EPS {1:F4}/{2:F4}/{3:F6}; share-count effect on EPS {4:F6}.' -f ($periodIndex+1),$conRevenue,$conNet,($conNet/$shares),($conNet/$shares-$conNet/$listedShares))
    Write-Output ('   95% weighted contribution rev/net/EPS {0:F4}/{1:F4}/{2:F6}; conditional for continuing operation {3:F4}/{4:F4}/{5:F6}.' -f $goingRevenue,$goingNet,($goingNet/$shares),($goingRevenue/(1-$defaultWeight)),($goingNet/(1-$defaultWeight)),($goingNet/(1-$defaultWeight)/$shares))
    Write-Output ('   Selective Credit rev/net/EPS {0:F4}/{1:F4}/{2:F6}; consensus less C net gap {3:F4}; scale {4:F4}; unallocated basis and margin combined {5:F4}.' -f $central.Revenue,$central.NI,($central.NI/$shares),$gap,$scale,$unattributed)
}
$q4Residual = $recast[2028]
$quarterOnlyRevenue = $firstNine[2027].Revenue+(2*$q4[2027].Revenue+$q4[2026].Revenue)/3
$quarterOnlyNet = $firstNine[2027].Income+(2*$q4[2027].Income+$q4[2026].Income)/3
Write-Output ('P1 quarter-only rev/net/EPS {0:F4}/{1:F4}/{2:F6}; P2 implied December quarter rev/net {3:F2}/{4:F2}.' -f $quarterOnlyRevenue,$quarterOnlyNet,($quarterOnlyNet/$shares),$q4Residual.Revenue,$q4Residual.Income)
Write-Output ('FY2024 aggregator less IFRS {0} and less filed like-for-like {1}; FY25 provider net debt and FCF identities {2}/{3}.' -f ($aggregator2024Revenue-$filed2024Revenue),($aggregator2024Revenue-$filed2024LikeForLike),($filedFY25Borrowings-$filedFY25Cash),($filedFY25CFO-$filedFY25Capex))

function Get-BridgeValue(
    [int]$Horizon=10,
    [decimal]$DiscountRate=$r,
    [switch]$EnterpriseCash,
    [switch]$CompetitiveTerminal,
    [switch]$FlatOperatingCapital,
    [decimal]$PerShareDenominator=$shares,
    [decimal]$ExitEarningsMultiple=-1,
    [switch]$NoInterimCash,
    [switch]$NoLitigation
) {
    $discount = @(Get-DiscountVector $DiscountRate)
    $estateValue = (Get-Estate $DiscountRate).Value
    $weighted = $defaultWeight*$estateValue*$shares/$PerShareDenominator
    $litigation = $legalChance*$legalNet*$discount[$legalPeriod-1]
    if ($NoLitigation) { $litigation = [decimal]0 }
    foreach ($valuationCase in $scenarios) {
        $base = $baseScenarios[$valuationCase.ID]
        $debt = $financingDebt
        $unusedTaxBenefit = $valuationCase.TaxShield
        $presentCash = $litigation
        for ($yearIndex=0; $yearIndex -lt $Horizon; ++$yearIndex) {
            $line = $base.Rows[$yearIndex]
            $investment = $line.Capex-$line.DandA+$line.ChangeWC
            if ($FlatOperatingCapital) {
                # Preserve the non-growth FTC payment in every going concern.
                $investment = if ($yearIndex -eq 0) { $ftcCash } else { [decimal]0 }
            }
            $interest = if ($EnterpriseCash) { [decimal]0 } else { $debt*$valuationCase.Interest }
            $pretax = $line.EBIT-$interest
            $floor = $line.Revenue*$cashTaxFloor
            $taxBeforeCarry = [math]::Max($pretax*$cashTaxRate,$floor)
            $use = [math]::Min($unusedTaxBenefit,[math]::Min([decimal]12,[decimal]0.35*($taxBeforeCarry-$floor)))
            $unusedTaxBenefit -= $use
            $cash = $pretax-$taxBeforeCarry+$use-$investment
            if (-not $EnterpriseCash) {
                $debtChange = $fractionDebt*$investment
                $debt += $debtChange
                $cash += $debtChange-$minorityProfit
            }
            if (-not $NoInterimCash) { $presentCash += $cash*$discount[$yearIndex] }
        }
        $terminal = $base.Rows[$Horizon-1]
        $growth = $valuationCase.G
        if ($growth -ge $DiscountRate) { throw 'Terminal growth must be below the discount rate.' }
        $terminalReturn = if ($CompetitiveTerminal) { $DiscountRate } else { $valuationCase.R }
        $nextEbit = $terminal.EBIT*(1+$growth)
        $nextRevenue = $terminal.Revenue*(1+$growth)
        $nextInvestment = if ($FlatOperatingCapital) { [decimal]0 } else { $nextEbit*(1-$cashTaxRate)*$growth/$terminalReturn }
        $nextInterest = if ($EnterpriseCash) { [decimal]0 } else { $debt*$valuationCase.Interest }
        $nextPretax = $nextEbit-$nextInterest
        $nextCash = $nextPretax-[math]::Max($nextRevenue*$cashTaxFloor,$nextPretax*$cashTaxRate)-$nextInvestment
        if ($EnterpriseCash) {
            $presentCash -= $financingDebt+$book.Minority
        } else {
            $nextCash += $fractionDebt*$nextInvestment-$minorityProfit
        }
        $exitValue = if ($ExitEarningsMultiple -ge 0) { $ExitEarningsMultiple*$terminal.NI } else { $nextCash/($DiscountRate-$growth) }
        $presentCash += $exitValue*$discount[$Horizon-1]
        $weighted += $valuationCase.Weight*[math]::Max([decimal]0,$presentCash)/$PerShareDenominator
    }
    $weighted
}

function Write-BridgeStep([string]$Label,[decimal]$From,[decimal]$To) {
    Write-Output ('{0}: {1:F6} -> {2:F6}; effect {3:F6}' -f $Label,$From,$To,($To-$From))
}

$recomputedBase = Get-BridgeValue
Assert-Close $recomputedBase $totalBase 'Bridge base on same owner cash convention'
$enterprise = Get-BridgeValue -EnterpriseCash
$morningCompetitive = Get-BridgeValue -CompetitiveTerminal
Write-BridgeStep 'Morningstar financial-company method, terminal incremental return equals run cost of equity' $totalBase $morningCompetitive
$ncHorizon = Get-BridgeValue -EnterpriseCash -Horizon $newConstructsHorizon
$ncCapital = Get-BridgeValue -EnterpriseCash -Horizon $newConstructsHorizon -FlatOperatingCapital
Write-BridgeStep 'New Constructs 1, unlevered economic cash flow' $totalBase $enterprise
Write-BridgeStep 'New Constructs 2, run through 2032' $enterprise $ncHorizon
Write-BridgeStep 'New Constructs 3, zero growth investment' $ncHorizon $ncCapital
$providerShareCount = Get-BridgeValue -PerShareDenominator $listedShares
Write-BridgeStep 'MarketScreener listed-share denominator only' $totalBase $providerShareCount

$enterpriseFive = Get-BridgeValue -EnterpriseCash -Horizon $defaultGrowthExitHorizon
$viRateOnly = Get-BridgeValue -EnterpriseCash -Horizon $defaultGrowthExitHorizon -DiscountRate $valueInvestingRate
$viDenominator = Get-BridgeValue -EnterpriseCash -Horizon $defaultGrowthExitHorizon -DiscountRate $valueInvestingRate -PerShareDenominator $valueInvestingShares
$viTenHorizon = Get-BridgeValue -EnterpriseCash -DiscountRate $valueInvestingRate -PerShareDenominator $valueInvestingShares
Write-BridgeStep 'ValueInvesting and Alpha Spread 1, switch to firm cash flow and deduct finance debt and NCI' $totalBase $enterprise
Write-BridgeStep 'ValueInvesting and Alpha Spread 2, five-year growth exit' $enterprise $enterpriseFive
Write-BridgeStep 'ValueInvesting 3, 13.22 percent WACC' $enterpriseFive $viRateOnly
Write-BridgeStep 'ValueInvesting 4, 378.11 million shares' $viRateOnly $viDenominator
Write-BridgeStep 'ValueInvesting alternate 10-year growth exit, restore ten years after steps 1-4' $viDenominator $viTenHorizon
$asRateOnly = Get-BridgeValue -EnterpriseCash -Horizon $defaultGrowthExitHorizon -DiscountRate $alphaSpreadRate
$asDenominator = Get-BridgeValue -EnterpriseCash -Horizon $defaultGrowthExitHorizon -DiscountRate $alphaSpreadRate -PerShareDenominator $alphaSpreadShares
Write-BridgeStep 'Alpha Spread 3, separate published 9.14 percent WACC' $enterpriseFive $asRateOnly
Write-BridgeStep 'Alpha Spread 4, 377.5 million shares' $asRateOnly $asDenominator

$ftInputs = @{ DiscountRate=$factorsTodayRate }
$ftRate = Get-BridgeValue @ftInputs
$ftInputs.Horizon = $factorsTodayHorizon
$ftHorizon = Get-BridgeValue @ftInputs
$ftInputs.ExitEarningsMultiple = $factorsTodayMultiple
$ftMultiple = Get-BridgeValue @ftInputs
$ftInputs.NoInterimCash = $true
$ftNoInterim = Get-BridgeValue @ftInputs
$ftInputs.PerShareDenominator = $factorsTodayShares
$ftShares = Get-BridgeValue @ftInputs
$ftInputs.NoLitigation = $true
$ftNoLegal = Get-BridgeValue @ftInputs
$ftInputs.ExitEarningsMultiple = $factorsTodayLowMultiple
$ftLow = Get-BridgeValue @ftInputs
Write-BridgeStep 'FactorsToday 1, 12 percent equity discount' $totalBase $ftRate
Write-BridgeStep 'FactorsToday 2, two-year cutoff' $ftRate $ftHorizon
Write-BridgeStep 'FactorsToday 3, 20 times P2 normalized common net income as terminal proceeds' $ftHorizon $ftMultiple
Write-BridgeStep 'FactorsToday 4, no interim owner cash' $ftMultiple $ftNoInterim
Write-BridgeStep 'FactorsToday 5, 402 million shares' $ftNoInterim $ftShares
Write-BridgeStep 'FactorsToday 6, no PriceRunner recovery' $ftShares $ftNoLegal
Write-BridgeStep 'FactorsToday alternate 16 times earnings' $ftNoLegal $ftLow
