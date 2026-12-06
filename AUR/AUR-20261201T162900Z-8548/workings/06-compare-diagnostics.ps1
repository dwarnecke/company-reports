# All cash flows and share counts are in millions. Outside inputs affect diagnostics only.
$fiscal = @(
    [pscustomobject]@{Year=2026; Revenue=[decimal]9.115; EBIT=[decimal]-1004; EBT=[decimal]-977.3; NI=[decimal]-976.9; EPS=[decimal]-0.4883; FCF=[decimal]-900.9; NetCash=[decimal]924}
    [pscustomobject]@{Year=2027; Revenue=[decimal]150; EBIT=[decimal]-1024; EBT=[decimal]-1018; NI=[decimal]-1018; EPS=[decimal]-0.4825; FCF=[decimal]-843.2; NetCash=[decimal]631}
    [pscustomobject]@{Year=2028; Revenue=[decimal]803.5; EBIT=[decimal]-771.1; EBT=[decimal]-773.1; NI=[decimal]-772.9; EPS=[decimal]-0.3482; FCF=[decimal]-471.3; NetCash=[decimal]212}
)
[decimal[]]$quarterSales26 = @(3.161)
[decimal[]]$quarterSales27 = @(12.29,26.4,47.09,70.6)
[decimal[]]$quarterSales28 = @(100,122,197.9)
[decimal]$aggregatorShares = 2020.448
[decimal]$filedLegalShares = 2020.447857
[decimal]$filedCashAndInvestments = 1034
[decimal]$fullQuarterCashUses = 250 + 23
[decimal]$quarterMonths = 3
[decimal]$yearMonths = 12
[decimal]$narrativeRate = 0.086
[decimal]$historicalSwRate = 0.079
[decimal]$historicalSwGrowth = 0.029
[decimal]$stockAnalysisWacc = 0.1983
[decimal]$morningstarFadeYears = 1
[decimal[]]$competitiveDriverFleet = @(80,950)

$ErrorActionPreference = 'Stop'
function Factor([decimal]$Rate,[int]$Years) {
    [decimal]$value = 1
    for ($n=0; $n -lt $Years; $n++) { $value *= 1+$Rate }
    $value
}
function Sum-Values([decimal[]]$Values) {
    [decimal]$value = 0
    foreach ($item in $Values) { $value += $item }
    $value
}
function Rebase([decimal]$Prior,[decimal]$Next) {
    ($Prior + ($yearMonths-1)*$Next)/$yearMonths
}
if (([decimal]121/(Factor 0.10 2)) -ne 100 -or (Rebase 12 24) -ne 23) {
    throw 'Known discount or calendar test failed.'
}

$audit = & (Join-Path $PSScriptRoot '05-refute-audit.ps1') -Full | ConvertFrom-Json
[decimal]$rate = $audit.Rate
[decimal]$shares = $audit.CorrectedShares
[decimal]$excess = $audit.Excess
[decimal[]]$weights = @(0.20,0.40,0.25,0.15)
$cases = $audit.Corrected.Cases
$mostLikely = $cases[1]
$sales28firstThree = Sum-Values $quarterSales28
$quarterTiming = @(
    $quarterSales26[0]/$quarterMonths+(Sum-Values $quarterSales27[0..2])+($quarterMonths-1)*$quarterSales27[3]/$quarterMonths
    $quarterSales27[3]/$quarterMonths+$sales28firstThree+($quarterMonths-1)*($fiscal[2].Revenue-$sales28firstThree)/$quarterMonths
)

$consensus = @(for ($i=0; $i -lt 2; $i++) {
    $left=$fiscal[$i]
    $right=$fiscal[$i+1]
    $outsideRevenue = Rebase $left.Revenue $right.Revenue
    $outsideEbit = Rebase $left.EBIT $right.EBIT
    $outsideEbt = Rebase $left.EBT $right.EBT
    $outsideIncome = Rebase $left.NI $right.NI
    $outsideFcf = Rebase $left.FCF $right.FCF
    $nativeEps = Rebase $left.EPS $right.EPS
    $b = $mostLikely.Periods[$i]
    $weightedRevenue = Sum-Values @(for ($j=0; $j -lt 3; $j++) { $weights[$j]*[decimal]$cases[$j].Periods[$i].Revenue })
    $weightedIncome = Sum-Values @(for ($j=0; $j -lt 3; $j++) { $weights[$j]*[decimal]$cases[$j].Periods[$i].NormalizedNI })

    $gap = $outsideIncome-[decimal]$b.NormalizedNI
    $outsideBelowEbit = $outsideEbt-$outsideEbit
    $outsideBelowEbt = $outsideIncome-$outsideEbt
    $bookBasis = -[decimal]$b.LegacyAmort
    $basis = $bookBasis+$outsideBelowEbit+$outsideBelowEbt
    $scale = ($outsideRevenue-[decimal]$b.Revenue)*[decimal]$b.NormalizedNI/[decimal]$b.Revenue
    $margin = $gap-$basis-$scale
    if ([math]::Abs($basis+$scale+$margin-$gap) -gt [decimal]0.000001) { throw 'Income gap does not reconcile.' }

    [pscustomobject]@{
        Period=$i+1; End=$b.End
        ConsensusRevenue=$outsideRevenue; ConsensusIncome=$outsideIncome; ConsensusEpsAtRunShares=$outsideIncome/$shares
        ConsensusNativeEpsCalendarOnly=$nativeEps
        NativeEpsTimesDisplayedSharesLessNetIncome=$nativeEps*$aggregatorShares-$outsideIncome
        QuarterShapedRevenue=$quarterTiming[$i]
        ModelWeightedRevenue=$weightedRevenue; ModelWeightedIncome=$weightedIncome; ModelWeightedEps=$weightedIncome/$shares
        ModelSurvivingWeightedRevenue=$weightedRevenue/(1-$weights[3]); ModelSurvivingWeightedIncome=$weightedIncome/(1-$weights[3])
        ModelBRevenue=$b.Revenue; ModelBIncome=$b.NormalizedNI; ModelBEps=[decimal]$b.NormalizedNI/$shares
        DriverTrucksAtConsensusSales=($outsideRevenue-[decimal]$b.HaulRevenue)/([decimal]$b.DriverRevenue/$competitiveDriverFleet[$i])
        ModelDriverTrucks=$competitiveDriverFleet[$i]
        Gap=$gap; Basis=$basis; ModelBookAmortBasis=$bookBasis; ConsensusEbtLessEbit=$outsideBelowEbit; ConsensusNiLessEbt=$outsideBelowEbt
        Scale=$scale; Residual=$margin; ModelBNetMargin=[decimal]$b.NormalizedNI/[decimal]$b.Revenue
        ConsensusFcf=$outsideFcf; ModelOwnerFcf=$b.Flow; ModelFcfIncludingSbcAddback=[decimal]$b.Flow+[decimal]$b.SBC
    }
})

# The input schedules remain fixed. Each step changes only the convention identified.
function Diagnostic-Value(
    [decimal]$Discount, [decimal]$GrowthOverride=-1, [bool]$RollLastFlow=$false, [int]$Extend=0,
    [bool]$FirmCashFlow=$false, [decimal]$AssetAdjustment=$excess, [decimal]$ShareCount=$shares
) {
    [decimal]$weighted = 0
    for ($j=0; $j -lt 3; $j++) {
        $case=$cases[$j]
        $periods=$case.Periods
        [decimal]$pv = 0
        for ($i=0; $i -lt $periods.Count; $i++) {
            $row = $periods[$i]
            $flow = [decimal]$row.Flow
            if ($FirmCashFlow) {
                $flow = [decimal]$row.Ebit-[decimal]$row.Tax-[decimal]$row.NetInvestment
            }
            $pv += $flow/(Factor $Discount ($i+1))
        }
        $growth = if ($GrowthOverride -ge 0) { $GrowthOverride } else { [decimal]$case.G }
        if ($Discount -le $growth) { throw 'Nonpositive terminal discount spread.' }
        $nextNopat = ([decimal]$case.P11Nopat/(1+[decimal]$case.G))*(1+$growth)
        $ownerFlow = $nextNopat*(1-$growth/[decimal]$case.R)
        if ($RollLastFlow) { $ownerFlow = [decimal]$periods[-1].Flow*(1+$growth) }
        for ($i=0; $i -lt $Extend; $i++) {
            $pv += $ownerFlow/(Factor $Discount ($periods.Count+$i+1))
            $ownerFlow *= 1+$growth
        }
        $pv += $ownerFlow/(($Discount-$growth)*(Factor $Discount ($periods.Count+$Extend)))
        $weighted += $weights[$j]*[math]::Max([decimal]0,($pv+$AssetAdjustment)/$ShareCount)
    }
    # The inherited distress claims exceed recoveries, so its floored equity remains zero.
    $weighted
}

$base = Diagnostic-Value $rate
if ([math]::Abs($base-[decimal]$audit.Corrected.Weighted) -gt [decimal]0.000001) {
    throw 'Diagnostic starting value differs from Refute.'
}
$msFirm = Diagnostic-Value $rate -FirmCashFlow $true
$msFade = Diagnostic-Value $rate -FirmCashFlow $true -Extend $morningstarFadeYears
$swCurrentTerminal = Diagnostic-Value $rate -RollLastFlow $true
$swCurrentCash = Diagnostic-Value $rate -RollLastFlow $true -AssetAdjustment 0
$swCurrentShares = Diagnostic-Value $rate -RollLastFlow $true -AssetAdjustment 0 -ShareCount $filedLegalShares
$swNarrative = Diagnostic-Value $narrativeRate
$swOldRate = Diagnostic-Value $historicalSwRate
$swOldGrowth = Diagnostic-Value $historicalSwRate $historicalSwGrowth
$swOldTerminal = Diagnostic-Value $historicalSwRate $historicalSwGrowth $true
$swOldCash = Diagnostic-Value $historicalSwRate $historicalSwGrowth $true -AssetAdjustment 0
$swOldShares = Diagnostic-Value $historicalSwRate $historicalSwGrowth $true -AssetAdjustment 0 -ShareCount $filedLegalShares
$saWacc = Diagnostic-Value $stockAnalysisWacc

[pscustomobject][ordered]@{
    Basis=[pscustomobject]@{R=$rate; Shares=$shares; ExcessAssets=$excess; Weighted=$audit.Corrected.Weighted}
    Consensus=$consensus
    UnmatchedCashBridge=@(
        ($fiscal[0].NetCash-($filedCashAndInvestments-$fullQuarterCashUses))
        ($fiscal[1].NetCash-$fiscal[0].NetCash-$fiscal[1].FCF)
        ($fiscal[2].NetCash-$fiscal[1].NetCash-$fiscal[2].FCF)
    )
    Bridge=[pscustomobject][ordered]@{
        MorningstarFirm=$msFirm; MorningstarFirmEffect=$msFirm-$base
        MorningstarFade=$msFade; MorningstarFadeEffect=$msFade-$msFirm
        SwCurrentTerminal=$swCurrentTerminal; SwCurrentTerminalEffect=$swCurrentTerminal-$base
        SwCurrentCash=$swCurrentCash; SwCurrentCashEffect=$swCurrentCash-$swCurrentTerminal
        SwCurrentShares=$swCurrentShares; SwCurrentSharesEffect=$swCurrentShares-$swCurrentCash
        SwNarrativeRate=$swNarrative; SwNarrativeRateEffect=$swNarrative-$base
        SwHistoricalRate=$swOldRate; SwHistoricalRateEffect=$swOldRate-$base
        SwHistoricalGrowth=$swOldGrowth; SwHistoricalGrowthEffect=$swOldGrowth-$swOldRate
        SwHistoricalTerminal=$swOldTerminal; SwHistoricalTerminalEffect=$swOldTerminal-$swOldGrowth
        SwHistoricalCash=$swOldCash; SwHistoricalCashEffect=$swOldCash-$swOldTerminal
        SwHistoricalShares=$swOldShares; SwHistoricalSharesEffect=$swOldShares-$swOldCash
        StockAnalysisWacc=$saWacc; StockAnalysisWaccEffect=$saWacc-$base
    }
    Sensitivities=$audit.Sensitivity
    OutcomeValues=@($cases | ForEach-Object { [pscustomobject]@{Id=$_.Id; Value=$_.Value; Unfloored=$_.Unfloored} })
} | ConvertTo-Json -Depth 6
