# Broadcom comparison diagnostics, 30 November 2026. USD billions unless per share.
# Outside assumptions apply only inside diagnostics; the Refute valuation is imported intact.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '04-refute-audit.ps1') | Out-Null

[decimal[]]$tenetSales = @(174.2,280.2,370.9)   # FY27-FY29, 27 November snapshot, Tenet analyst table
[decimal[]]$tenetNI = @(95.0,148.6,201.8)
[decimal[]]$tenetNativeEPS = @(19.30,30.47,41.58)
[decimal[]]$marketScreenerSales = @(174.534,275.205)   # FY27 and FY28, 30 November retrieval
[decimal[]]$marketScreenerNI = @(78.542,135.376)
[decimal]$dilikogluWacc = 0.11
[decimal]$dilikogluGrowth = 0.03
[decimal]$dilikogluReturn = 0.30
[decimal]$dilikogluShares = 4.939
[decimal]$dilikogluOperatingCash = 5
[decimal]$vertexRate = 0.05
[decimal]$vertexMultiple = 25
[decimal]$vertexShares = 4.887
[decimal]$vertexHistoricalInterestAdjustment = 2.168 # VertexUno Appendix D, TTM after-tax net interest.
[decimal]$vertexHistoricalFCFF = $trail.CFO-$trail.PPEPurchases-$trail.SBC+$vertexHistoricalInterestAdjustment
[decimal]$diliPublishedValue = 440.10  # Used only to display the residual after the method bridge.
[decimal]$vertexPublishedValue = 315.02
[decimal]$morningstarPublishedValue = 650
[decimal[]]$filedAwardExpense = @(7.265,5.178,2.927,0.822,0,0,0,0,0,0,0) # August 10-Q Note 7, FY2027 onward.
[int]$morningstarIllustrativeFade = 10   # Low end of the published 10-15+ wide-moat range.
[int]$filedToValuationDays = ([datetime]'2026-11-30'-[datetime]'2026-08-02').Days
[int]$filedToFY26Days = ([datetime]'2026-11-01'-[datetime]'2026-08-02').Days
[decimal]$benchmark = $weighted

function Blend-Year([decimal]$Fiscal,[decimal]$FollowingFiscal) {
    ($Fiscal*11+$FollowingFiscal)/12
}
Assert-Near (Blend-Year 120 240) 130 $tight 'Known fiscal blend'
[decimal]$testDiscount = 1
foreach ($dummy in 1..2) { $testDiscount *= 1/(1+[decimal]0.10) }
Assert-Near ([decimal]121*$testDiscount) 100 $tight 'Known discount check'
$conditionalWeight = 1-[decimal]$restructuring.Probability

function Show-Consensus {
    param([int]$Index,[string]$Name,[decimal]$ConsensusSales,[decimal]$ConsensusNI,[decimal]$NativeEPS=-1)
    $aPeriod = $audit.A.Base.Schedule[$Index-1]
    [decimal]$gap = $ConsensusNI-$aPeriod.NI
    [decimal]$scaleEffect = ($ConsensusSales-$aPeriod.Sales)*$aPeriod.NI/$aPeriod.Sales
    [decimal]$basisAndMargin = $gap-$scaleEffect
    'CONSENSUS P{0} {1} | sales {2:F6} NI {3:F6} rebased EPS {4:F6} native EPS timing-only {5:F6} | gap {6:F6} scale {7:F6} combined basis/margin {8:F6}' -f $Index,$Name,$ConsensusSales,$ConsensusNI,($ConsensusNI/$commonDenominator),$NativeEPS,$gap,$scaleEffect,$basisAndMargin
}

for ($p=1; $p -le 2; $p++) {
    [decimal]$salesContrib = 0
    [decimal]$earningsContrib = 0
    foreach ($id in $cases.Keys) {
        $row = $audit[$id].Base.Schedule[$p-1]
        [decimal]$prob = $cases[$id].Probability
        $salesContrib += $row.Sales*$prob
        $earningsContrib += $row.NI*$prob
    }
    $rowA = $audit.A.Base.Schedule[$p-1]
    'MODEL P{0} A | sales {1:F6} NI {2:F6} EPS {3:F6}' -f $p,$rowA.Sales,$rowA.NI,($rowA.NI/$commonDenominator)
    'MODEL P{0} conditional A-E | sales {1:F6} NI {2:F6} EPS {3:F6} | unconditional known contributions {4:F6}/{5:F6}' -f $p,($salesContrib/$conditionalWeight),($earningsContrib/$conditionalWeight),($earningsContrib/$conditionalWeight/$commonDenominator),$salesContrib,$earningsContrib
    Show-Consensus $p 'Tenet' (Blend-Year $tenetSales[$p-1] $tenetSales[$p]) (Blend-Year $tenetNI[$p-1] $tenetNI[$p]) (Blend-Year $tenetNativeEPS[$p-1] $tenetNativeEPS[$p])
    [decimal]$aAdjustedSBC = $rowA.SBC*(1-[decimal]$tax[$p-1])
    [decimal]$aAdjustedAmort = $rowA.Amort*(1-[decimal]$tax[$p-1])
    [decimal]$aAdjustedOther = $rowA.Charges*(1-[decimal]$tax[$p-1])
    'ILLUSTRATIVE ISSUER-STYLE P{0}: A after-tax SBC {1:F6} amortization {2:F6} other {3:F6} | total {4:F6}' -f $p,$aAdjustedSBC,$aAdjustedAmort,$aAdjustedOther,($aAdjustedSBC+$aAdjustedAmort+$aAdjustedOther)
}
Show-Consensus 1 'MarketScreener' (Blend-Year $marketScreenerSales[0] $marketScreenerSales[1]) (Blend-Year $marketScreenerNI[0] $marketScreenerNI[1])

function Get-DayDiscount {
    param([decimal]$Rate,[int]$Days)
    # Solve for the daily discount factor whose 365-fold product is the annual factor.
    [decimal]$wanted = 1/(1+$Rate)
    [decimal]$low = $wanted
    [decimal]$high = 1
    for ($iteration=0; $iteration -lt 72; $iteration++) {
        [decimal]$guess = ($high+$low)/2
        [decimal]$guessAnnual = 1
        for ($d=0; $d -lt 365; $d++) { $guessAnnual *= $guess }
        if ($guessAnnual -lt $wanted) { $low = $guess } else { $high = $guess }
    }
    [decimal]$daily = ($low+$high)/2
    [decimal]$factor = 1
    for ($d=0; $d -lt $Days; $d++) { $factor *= $daily }
    $factor
}

function Get-FirmCash($Year,[decimal]$TaxRate) {
    [decimal]$operatingAfterTax = $Year.NI+$Year.Interest*(1-$TaxRate)
    $operatingAfterTax-$Year.NetInv
}
function Get-BridgeMark {
    param([decimal]$Rate,[switch]$FirmCash,[int]$Horizon=10,[decimal]$G=-1,[decimal]$R=-1,
          [decimal]$Diluted=$commonDenominator,[decimal]$CashReserve=6,
          [decimal]$Multiple=0,[int]$Fade=0,[switch]$AugustDate,[switch]$PrincipalDebt,
          [switch]$FiledNetDebt,[switch]$ExistingAwardsAddBack,[switch]$StraightLine,
          [switch]$TerminalReturnAtDiscount)

    [decimal]$discountStep = 1/(1+$Rate)
    [decimal]$total = 0
    [decimal]$financialAssetAdjustment = $minimumCash-$CashReserve
    [decimal]$quarterFactor = 1
    [decimal]$stubFactor = 1
    [decimal]$stubPresentValue = 0
    if ($AugustDate) {
        if (!$FirmCash) { throw 'The date bridge is an enterprise cash-flow diagnostic.' }
        $quarterFactor = Get-DayDiscount $Rate $filedToFY26Days
        $stubFactor = Get-DayDiscount $Rate $filedToValuationDays
        [decimal]$augToNovOperatingQ4 = $q4EBIT*(1-$stubTaxRate)+$q4AcquiredAmort+$q4Dep-$q4Capex-$q4WC
        [decimal]$novemberOperating = $novEBIT*(1-$stubTaxRate)+$novAcquiredAmort+$novDep-$novCapex-$novWC
        if ($ExistingAwardsAddBack) {
            $augToNovOperatingQ4 += $q4SBC
            $novemberOperating += [decimal]$filedAwardExpense[0]/12
        }
        $stubPresentValue = $augToNovOperatingQ4*$quarterFactor+$novemberOperating*$stubFactor
    }

    foreach ($id in $cases.Keys) {
        $forecast = $audit[$id].Base
        $last = $forecast.Schedule[$Horizon-1]
        [decimal]$growth = $forecast.Growth
        [decimal]$returnOnNewCapital = $forecast.R
        if ($G -ge 0) { $growth = $G }
        if ($R -ge 0) { $returnOnNewCapital = $R }
        [decimal]$factor = 1
        [decimal]$cashPV = 0
        [decimal]$finalPeriodCash = 0
        [decimal]$endingFirmCash = Get-FirmCash $last ([decimal]$tax[$Horizon-1])
        for ($i=0; $i -lt $Horizon; $i++) {
            $year = $forecast.Schedule[$i]
            $finalPeriodCash = $year.CF
            if ($FirmCash) { $finalPeriodCash = Get-FirmCash $year ([decimal]$tax[$i]) }
            if ($StraightLine) {
                $finalPeriodCash = $vertexHistoricalFCFF+($endingFirmCash-$vertexHistoricalFCFF)*[decimal]($i+1)/$Horizon
            }
            if ($ExistingAwardsAddBack) {
                $finalPeriodCash += Blend-Year $filedAwardExpense[$i] $filedAwardExpense[$i+1]
            }
            $factor *= $discountStep
            $cashPV += $factor*$finalPeriodCash
        }

        [decimal]$terminal = 0
        if ($Multiple -gt 0) {
            $terminal = $finalPeriodCash*$Multiple
        } else {
            [decimal]$lastTax = $tax[$Horizon-1]
            [decimal]$nopat = $last.EBIT*(1-$lastTax)
            if ($Fade -gt 0) {
                if (!$FirmCash) { throw 'The fade diagnostic uses enterprise cash flow.' }
                [int]$fadeYears = $Fade
                if ($returnOnNewCapital -eq $Rate) { $fadeYears = 1 }
                for ($yearNo=1; $yearNo -le $fadeYears; $yearNo++) {
                    $nopat *= 1+$growth
                    [decimal]$fadeROC = $Rate+($returnOnNewCapital-$Rate)*(1-[decimal]$yearNo/$fadeYears)
                    $factor *= $discountStep
                    $cashPV += $factor*$nopat*(1-$growth/$fadeROC)
                }
            }
            if ($TerminalReturnAtDiscount) { $returnOnNewCapital = $Rate }
            $nopat *= 1+$growth
            [decimal]$terminalReinvestment = $growth/$returnOnNewCapital*$nopat
            [decimal]$closingCashFlow = $nopat-$terminalReinvestment
            if (!$FirmCash) {
                $interestRates = $common.Interest
                if ($cases[$id].Overrides.ContainsKey('Interest')) { $interestRates = $cases[$id].Overrides.Interest }
                [decimal]$afterTaxInterest = $last.Debt*[decimal]$interestRates[$Horizon-1]*(1-$lastTax)
                $closingCashFlow += $terminalReinvestment*$incrementalDebtShare-$afterTaxInterest
            }
            $terminal = $closingCashFlow/($Rate-$growth)
        }
        [decimal]$equityPV = $cashPV+$terminal*$factor+$forecast.Excess+$financialAssetAdjustment
        if ($FirmCash) { $equityPV -= $economicOpeningDebt }
        if ($FiledNetDebt) { $equityPV = $cashPV+$terminal*$factor+$filedCash-$CashReserve-$filedDebt }
        if ($AugustDate) {
            [decimal]$stakeChange = $forecast.Excess-$cashAboveFloor-$investmentCost
            [decimal]$startDebt = $filedDebt
            if ($PrincipalDebt) { $startDebt = $filedPrincipal }
            $equityPV = ($cashPV+$terminal*$factor+$stakeChange)*$stubFactor+$stubPresentValue+
                $filedCash-$CashReserve-$startDebt
        }
        if ($equityPV -lt 0) { $equityPV = 0 }
        $total += $equityPV/$Diluted*[decimal]$cases[$id].Probability
    }
    # F remains the audited, floored estate value.
    $total+[decimal]$restructuring.Probability*$correctedEstateFloor
}

Assert-Near (Get-BridgeMark -Rate $baseRate) $benchmark $tight 'Bridge matches after Refute'
function Show-BridgeMark([string]$Method,[string]$Step,[decimal]$From,[decimal]$To) {
    'BRIDGE {0} | {1} | {2:F8} -> {3:F8} | effect {4:+0.00000000;-0.00000000;0.00000000}' -f $Method,$Step,$From,$To,($To-$From)
}

$firm = Get-BridgeMark -Rate $baseRate -FirmCash
Show-BridgeMark 'Dilikoglu' 'enterprise cash-flow basis' $benchmark $firm
$di = @{Rate=$dilikogluWacc; FirmCash=$true}
[decimal]$from = $firm
$diSteps = @(
    @{Label='11% discount rate'; Change=@{}},
    @{Label='FY2035 horizon proxy P9'; Change=@{Horizon=9}},
    @{Label='3% terminal growth'; Change=@{G=$dilikogluGrowth}},
    @{Label='30% terminal return'; Change=@{R=$dilikogluReturn}},
    @{Label='4.939bn diluted shares'; Change=@{Diluted=$dilikogluShares}},
    @{Label='5bn operating cash floor'; Change=@{CashReserve=$dilikogluOperatingCash}},
    @{Label='2 August valuation and own intervening cash flows'; Change=@{AugustDate=$true}},
    @{Label='August face principal'; Change=@{PrincipalDebt=$true}},
    @{Label='add back disclosed existing-award expense only'; Change=@{ExistingAwardsAddBack=$true}}
)
foreach ($step in $diSteps) {
    foreach ($key in $step.Change.Keys) { $di[$key] = $step.Change[$key] }
    [decimal]$to = Get-BridgeMark @di
    Show-BridgeMark 'Dilikoglu' $step.Label $from $to
    $from = $to
}
'Dilikoglu residual, published less last diagnostic: {0:F8}' -f ($diliPublishedValue-$from)
Show-BridgeMark 'VertexUno' 'enterprise cash-flow basis' $benchmark $firm
$ve = @{Rate=$vertexRate; FirmCash=$true}
$veSteps = @(
    @{Label='5% house rate'; Change=@{}},
    @{Label='25x final-year modeled pre-interest cash'; Change=@{Multiple=$vertexMultiple}},
    @{Label='4.887bn Q3 weighted diluted shares'; Change=@{Diluted=$vertexShares}},
    @{Label='all cash netted against debt'; Change=@{CashReserve=[decimal]0}},
    @{Label='August reported net carrying debt, without November asset'; Change=@{FiledNetDebt=$true}},
    @{Label='straight line from historical cash to each existing P10 endpoint'; Change=@{StraightLine=$true}}
)
$from = $firm
foreach ($step in $veSteps) {
    foreach ($key in $step.Change.Keys) { $ve[$key] = $step.Change[$key] }
    [decimal]$to = Get-BridgeMark @ve
    Show-BridgeMark 'VertexUno' $step.Label $from $to
    $from = $to
}
'VertexUno residual, published less last diagnostic: {0:F8}' -f ($vertexPublishedValue-$from)
'VertexUno TTM cash anchor {0:F3}' -f $vertexHistoricalFCFF
Show-BridgeMark 'Morningstar' 'enterprise cash-flow basis at placeholder cost of capital' $benchmark $firm
[decimal]$morningstarTerminal = Get-BridgeMark -Rate $baseRate -FirmCash -TerminalReturnAtDiscount
Show-BridgeMark 'Morningstar' 'terminal R equals placeholder cost of capital' $firm $morningstarTerminal
[decimal]$morningstar = Get-BridgeMark -Rate $baseRate -FirmCash -TerminalReturnAtDiscount -Fade $morningstarIllustrativeFade
Show-BridgeMark 'Morningstar' 'illustrative ten-year wide-moat return fade' $morningstarTerminal $morningstar
'Morningstar residual, published less last diagnostic: {0:F8}' -f ($morningstarPublishedValue-$morningstar)
'Date bridge | Aug 2 to FY26 end {0} days | Aug 2 to valuation {1} days' -f $filedToFY26Days,$filedToValuationDays

