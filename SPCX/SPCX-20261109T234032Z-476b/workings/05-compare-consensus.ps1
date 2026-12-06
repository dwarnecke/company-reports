Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# SPCX compare-stage calculations. Monetary amounts are USD millions unless
# stated otherwise. The refute-stage script is dot-sourced so its independently
# rebuilt outcome schedules, functions, and source-entered constants can be
# reused without retyping them.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')
$baseCorrected = @($corrected)
$baseRate = [decimal]$r
# The refute script's print loop uses `$l` as a local label; PowerShell variable
# names are case-insensitive, so restore the leverage constant before invoking
# its model function again.
$L = [decimal]$openingDebt / [decimal]$openingInvestedCapital

# Required decimal-arithmetic sanity test.
$sanity = [decimal]10 / [decimal]4
if ($sanity -ne [decimal]'2.5') { throw 'Decimal arithmetic sanity test failed.' }

function New-ConsensusQuarter {
    param(
        [decimal]$Revenue,
        [decimal]$Ebit,
        [decimal]$Interest,
        [decimal]$Ebt,
        [decimal]$NetIncome
    )
    [pscustomobject]@{
        Revenue=$Revenue; Ebit=$Ebit; Interest=$Interest
        Ebt=$Ebt; NetIncome=$NetIncome
    }
}

function Add-ScaledQuarter {
    param([pscustomobject]$Total,[pscustomobject]$Quarter,[decimal]$Weight)
    $Total.Revenue += $Quarter.Revenue * $Weight
    $Total.Ebit += $Quarter.Ebit * $Weight
    $Total.Interest += $Quarter.Interest * $Weight
    $Total.Ebt += $Quarter.Ebt * $Weight
    $Total.NetIncome += $Quarter.NetIncome * $Weight
}

function New-ZeroConsensus {
    New-ConsensusQuarter 0 0 0 0 0
}

# MarketScreener consensus as retrieved 2026-11-09. Quarterly values are used
# because the run's periods end on November 9, not on SpaceX's fiscal year-end.
$q426 = New-ConsensusQuarter 22920 4725 ([decimal]'660.7') 4651 4697
$q127 = New-ConsensusQuarter 33302 10209 ([decimal]'871.2') 10792 10295
$q227 = New-ConsensusQuarter 40945 13321 1115 13753 13260
$q327 = New-ConsensusQuarter 50115 17217 1733 17444 16927
$q427 = New-ConsensusQuarter 57869 21233 1829 23390 22828
$q128 = New-ConsensusQuarter 55367 17024 3073 20740 22961
$q228 = New-ConsensusQuarter 70609 22072 3073 28095 31474
$q328 = New-ConsensusQuarter 84980 27934 3073 38458 43304

# Q4 2028 is the derived residual between MarketScreener's annual consensus
# and its first-three-quarter consensus. This is necessary for P2 and exposes
# the provider's mixed-coverage/update-date inconsistency rather than hiding it.
$fy28 = New-ConsensusQuarter 334672 124311 11898 127249 125026
$q428 = New-ConsensusQuarter `
    ($fy28.Revenue-$q128.Revenue-$q228.Revenue-$q328.Revenue) `
    ($fy28.Ebit-$q128.Ebit-$q228.Ebit-$q328.Ebit) `
    ($fy28.Interest-$q128.Interest-$q228.Interest-$q328.Interest) `
    ($fy28.Ebt-$q128.Ebt-$q228.Ebt-$q328.Ebt) `
    ($fy28.NetIncome-$q128.NetIncome-$q228.NetIncome-$q328.NetIncome)

# November 9 splits a 92-day fourth quarter into 52 days after the valuation
# date and 40 days before the next November 9 period end.
$afterNov9 = [decimal]52 / [decimal]92
$beforeNov9 = [decimal]40 / [decimal]92

$consensusP1 = New-ZeroConsensus
Add-ScaledQuarter $consensusP1 $q426 $afterNov9
foreach ($quarter in @($q127,$q227,$q327)) { Add-ScaledQuarter $consensusP1 $quarter 1 }
Add-ScaledQuarter $consensusP1 $q427 $beforeNov9

$consensusP2 = New-ZeroConsensus
Add-ScaledQuarter $consensusP2 $q427 $afterNov9
foreach ($quarter in @($q128,$q228,$q328)) { Add-ScaledQuarter $consensusP2 $quarter 1 }
Add-ScaledQuarter $consensusP2 $q428 $beforeNov9

function Get-WeightedModelPeriod {
    param([int]$Period)
    $revenue = [decimal]0
    $netIncome = [decimal]0
    foreach ($item in $baseCorrected) {
        $row = $item.Rows[$Period-1]
        $revenue += [decimal]$item.Probability * [decimal]$row.Revenue
        $netIncome += [decimal]$item.Probability * [decimal]$row.NetIncome
    }
    [pscustomobject]@{Revenue=$revenue; NetIncome=$netIncome; Eps=$netIncome/[decimal]$shares}
}

$weightedP1 = Get-WeightedModelPeriod 1
$weightedP2 = Get-WeightedModelPeriod 2
$o2 = $baseCorrected | Where-Object Id -eq 'O2'
$o2p1 = $o2.Rows[0]
$o2p2 = $o2.Rows[1]

function Get-GapSplit {
    param([pscustomobject]$Consensus,[pscustomobject]$Model)
    $gap = [decimal]$Consensus.NetIncome - [decimal]$Model.NetIncome
    $modelNetMargin = [decimal]$Model.NetIncome / [decimal]$Model.Revenue
    $scale = ([decimal]$Consensus.Revenue - [decimal]$Model.Revenue) * $modelNetMargin
    $consensusOther = [decimal]$Consensus.Ebt - [decimal]$Consensus.Ebit + [decimal]$Consensus.Interest
    $consensusTax = [decimal]$Consensus.Ebt - [decimal]$Consensus.NetIncome
    # Model has no investment or other income because excess assets are added
    # separately. Its explicit interest and tax are retained in the basis bridge.
    $basis = $consensusOther - ([decimal]$Consensus.Interest - [decimal]$Model.Interest) -
        ($consensusTax - [decimal]$Model.Tax)
    $margin = $gap - $basis - $scale
    [pscustomobject]@{
        Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin
        ConsensusOther=$consensusOther
        InterestDifference=([decimal]$Consensus.Interest-[decimal]$Model.Interest)
        TaxDifference=($consensusTax-[decimal]$Model.Tax)
    }
}

$gapP1 = Get-GapSplit $consensusP1 $o2p1
$gapP2 = Get-GapSplit $consensusP2 $o2p2

# Morningstar's June report disclosed a 9.3% WACC. Change only the run's common
# rate from 9.29% to 9.30%; all operating drivers remain the refute-corrected set.
$r = [decimal]'0.0930'
$rate930 = Invoke-Set (New-Config -TaxAttributes $true -MoatRonic $true -CapacityRamp $true -GpuLease $true -AdverseInterest $true)
$rate930Weighted = Get-Weighted $rate930
$r = $baseRate

# Diagnostic for an explicit forecast ending at P9 (Nov. 9, 2035), matching the
# end year in Morningstar's June report. The run's own terminal conventions are
# otherwise unchanged. This is not a reconstruction of Morningstar's model.
function Get-NinePeriodValue {
    param([pscustomobject]$Item,[pscustomobject]$Outcome)
    $pvExplicit = [decimal]0
    foreach ($row in $Item.Rows | Where-Object { $_.Period -le 9 }) { $pvExplicit += [decimal]$row.Pv }
    $pvTerminal = [decimal]0
    if ([int]$Outcome.EventPeriod -eq 0) {
        $last = $Item.Rows[8]
        $g = [decimal]$Outcome.TerminalGrowth
        $ronic = [decimal]$Outcome.TerminalRonic
        if (($Item.Id -eq 'O1') -or ($Item.Id -eq 'O3')) { $ronic = [decimal]$baseRate }
        $terminalRevenue = [decimal]$last.Revenue * ([decimal]1+$g)
        $terminalMargin = [decimal]$last.Ebit/[decimal]$last.Revenue
        $terminalEbit = $terminalRevenue*$terminalMargin
        $terminalNopat = $terminalEbit*([decimal]1-[decimal]$taxRate)
        $terminalNetInvestment = $terminalNopat*$g/$ronic
        $terminalInterest = [decimal]$last.ClosingDebt*[decimal]$interestRates[8]
        if ($Item.Id -eq 'O4') {
            $newDebt = [decimal]$last.ClosingDebt-[decimal]$openingDebt
            if ($newDebt -lt 0) { $newDebt=[decimal]0 }
            $terminalInterest = [decimal]$openingDebt*[decimal]$interestRates[8]+$newDebt*[decimal]'0.095'
        }
        $terminalPretax = $terminalEbit-$terminalInterest
        $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax*[decimal]$taxRate } else { [decimal]0 }
        $terminalNetIncome = $terminalPretax-$terminalTax
        $terminalNetBorrowing = [decimal]$L*$terminalNetInvestment
        $terminalOwnerCash = $terminalNetIncome-$terminalNetInvestment+$terminalNetBorrowing
        $terminalValue = $terminalOwnerCash/([decimal]$baseRate-$g)
        $pvTerminal = $terminalValue/[decimal]$last.DiscountFactor
    }
    $unfloored = $pvExplicit+$pvTerminal+[decimal]$excessAssets
    if ($unfloored -lt 0) { return [decimal]0 }
    return $unfloored/[decimal]$shares
}

$ninePeriodWeighted = [decimal]0
$ninePeriodValues = @()
foreach ($item in $baseCorrected) {
    $outcome = $inputOutcomes | Where-Object Id -eq $item.Id
    $value = Get-NinePeriodValue $item $outcome
    $ninePeriodWeighted += [decimal]$item.Probability*$value
    $ninePeriodValues += [pscustomobject]@{Id=$item.Id;Value=$value}
}

$baseWeighted = Get-Weighted $baseCorrected
$morningstarCashPerOutcomeEffect = [decimal]7 - ([decimal]$excessAssets/[decimal]$shares)
$morningstarCashWeighted = [decimal]0
$morningstarCashEffects = @()
foreach ($item in $baseCorrected) {
    $newValue = [decimal]$item.UnflooredPerShare+$morningstarCashPerOutcomeEffect
    if ($newValue -lt 0) { $newValue=[decimal]0 }
    $effect = $newValue-[decimal]$item.PerShare
    $morningstarCashWeighted += [decimal]$item.Probability*$newValue
    $morningstarCashEffects += [pscustomobject]@{Id=$item.Id;Effect=$effect;Value=$newValue}
}
$aggregatorShares = [decimal]'13581.064'
$aggregatorShareWeighted = [decimal]0
$aggregatorShareEffects = @()
foreach ($item in $baseCorrected) {
    $reDenominated = [decimal]$item.PerShare * [decimal]$shares / $aggregatorShares
    $effect = $reDenominated-[decimal]$item.PerShare
    $aggregatorShareWeighted += [decimal]$item.Probability*$reDenominated
    $aggregatorShareEffects += [pscustomobject]@{Id=$item.Id;Effect=$effect;Value=$reDenominated}
}

Write-Output ("SANITY|10/4={0}" -f $sanity)
Write-Output ("FRACTIONS|AfterNov9={0:N12}|BeforeNov9={1:N12}|Sum={2:N12}" -f $afterNov9,$beforeNov9,($afterNov9+$beforeNov9))
Write-Output ("Q428RESIDUAL|Revenue={0:N3}|EBIT={1:N3}|Interest={2:N3}|EBT={3:N3}|NI={4:N3}" -f $q428.Revenue,$q428.Ebit,$q428.Interest,$q428.Ebt,$q428.NetIncome)
Write-Output 'CONSENSUS|Period|Revenue|EBIT|Interest|EBT|NetIncome|EPS_rebased'
Write-Output ("C|P1|{0:N6}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N8}" -f $consensusP1.Revenue,$consensusP1.Ebit,$consensusP1.Interest,$consensusP1.Ebt,$consensusP1.NetIncome,($consensusP1.NetIncome/[decimal]$shares))
Write-Output ("C|P2|{0:N6}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N8}" -f $consensusP2.Revenue,$consensusP2.Ebit,$consensusP2.Interest,$consensusP2.Ebt,$consensusP2.NetIncome,($consensusP2.NetIncome/[decimal]$shares))
Write-Output 'MODEL|Period|Series|Revenue|NetIncome|EPS'
Write-Output ("M|P1|Weighted|{0:N6}|{1:N6}|{2:N8}" -f $weightedP1.Revenue,$weightedP1.NetIncome,$weightedP1.Eps)
Write-Output ("M|P1|O2|{0:N6}|{1:N6}|{2:N8}" -f $o2p1.Revenue,$o2p1.NetIncome,($o2p1.NetIncome/[decimal]$shares))
Write-Output ("M|P2|Weighted|{0:N6}|{1:N6}|{2:N8}" -f $weightedP2.Revenue,$weightedP2.NetIncome,$weightedP2.Eps)
Write-Output ("M|P2|O2|{0:N6}|{1:N6}|{2:N8}" -f $o2p2.Revenue,$o2p2.NetIncome,($o2p2.NetIncome/[decimal]$shares))
Write-Output 'GAP|Period|Gap|Basis|Scale|Margin|ConsensusOther|InterestDiff|TaxDiff|Check'
Write-Output ("G|P1|{0:N6}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N12}" -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,$gapP1.ConsensusOther,$gapP1.InterestDifference,$gapP1.TaxDifference,($gapP1.Gap-$gapP1.Basis-$gapP1.Scale-$gapP1.Margin))
Write-Output ("G|P2|{0:N6}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N12}" -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,$gapP2.ConsensusOther,$gapP2.InterestDifference,$gapP2.TaxDifference,($gapP2.Gap-$gapP2.Basis-$gapP2.Scale-$gapP2.Margin))
Write-Output ("BRIDGE|BaseWeighted={0:N8}|Rate930={1:N8}|RateEffect={2:N8}|NinePeriod={3:N8}|HorizonEffect={4:N8}|CashWeighted={5:N8}|CashWeightedEffect={6:N8}|CashPerPositiveOutcomeEffect={7:N8}" -f $baseWeighted,$rate930Weighted,($rate930Weighted-$baseWeighted),$ninePeriodWeighted,($ninePeriodWeighted-$baseWeighted),$morningstarCashWeighted,($morningstarCashWeighted-$baseWeighted),$morningstarCashPerOutcomeEffect)
foreach ($item in $ninePeriodValues) { Write-Output ("NINE|{0}|{1:N8}" -f $item.Id,$item.Value) }
foreach ($item in $baseCorrected) {
    $rateItem=$rate930|Where-Object Id -eq $item.Id
    Write-Output ("RATEEFFECT|{0}|Value={1:N8}|Effect={2:N8}" -f $item.Id,$rateItem.PerShare,($rateItem.PerShare-$item.PerShare))
}
foreach ($item in $morningstarCashEffects) { Write-Output ("CASHEFFECT|{0}|Value={1:N8}|Effect={2:N8}" -f $item.Id,$item.Value,$item.Effect) }
Write-Output ("SHARES|Run={0:N6}|Aggregator={1:N6}|WeightedRedenominated={2:N8}|WeightedEffect={3:N8}" -f $shares,$aggregatorShares,$aggregatorShareWeighted,($aggregatorShareWeighted-$baseWeighted))
foreach ($item in $aggregatorShareEffects) { Write-Output ("SHAREEFFECT|{0}|Value={1:N8}|Effect={2:N8}" -f $item.Id,$item.Value,$item.Effect) }
