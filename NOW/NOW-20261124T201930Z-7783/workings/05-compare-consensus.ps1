# Compare-stage calculations for ServiceNow: dated consensus rebasing and
# period-1/period-2 net-income gap decomposition.
# Units: USD millions except per-share values, shares, and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# --------------------------- Outside inputs --------------------------------
# S&P Global Market Intelligence consensus displayed by Simply Wall St as of
# 2026-11-23. Public display is rounded to one decimal billion and two decimals
# per share; the calculation therefore uses the displayed USD million amounts.
[decimal]$ConsensusFY26Revenue = 16200
[decimal]$ConsensusFY27Revenue = 19300
[decimal]$ConsensusFY28Revenue = 22800
[decimal]$ConsensusFY26NetIncome = 1500
[decimal]$ConsensusFY27NetIncome = 2300
[decimal]$ConsensusFY28NetIncome = 3300
[decimal]$ConsensusFY26PublishedEPS = 1.43
[decimal]$ConsensusFY27PublishedEPS = 2.10
[decimal]$ConsensusFY28PublishedEPS = 3.10

# Periods end on 2027-11-24 and 2028-11-24. With no public quarterly
# consensus, annual consensus is allocated evenly by day. Period 2 includes
# February 29, 2028 and therefore contains 366 days.
[decimal]$StubDays = 37
[decimal]$ForwardDaysP1 = 328
[decimal]$ForwardDaysP2 = 329
[decimal]$OrdinaryYearDays = 365
[decimal]$LeapYearDays = 366

# This source of GAAP consensus includes income earned on financial assets,
# while the run removes income on excess assets and adds those assets to value.
# Estimate only the repeatable cash/securities component at the dated Treasury
# yield; exclude unforecastable strategic-investment gains.
[decimal]$CashIncomeTaxRate = 0.23

# Load the independently corrected outcome schedules and stated model inputs.
# Output is suppressed, but all decimal inputs, functions, outcomes, and rows
# remain in this script's scope for a directly reproducible comparison.
$null = . .\04-refute-recompute.ps1

function Rebase-Annual {
    param(
        [decimal]$StartingYear,
        [decimal]$FollowingYear,
        [decimal]$FollowingDays,
        [decimal]$FollowingYearDays
    )
    return (($StartingYear * $StubDays) / $OrdinaryYearDays) + (($FollowingYear * $FollowingDays) / $FollowingYearDays)
}

function F2C([decimal]$x) { $x.ToString('0.00') }
function F3C([decimal]$x) { $x.ToString('0.000') }

# --------------------------- Known calculation -----------------------------
[decimal]$KnownBlend = Rebase-Annual 365 730 $ForwardDaysP1 $OrdinaryYearDays
if ($KnownBlend -ne [decimal]693) { throw "Known day-weighting check failed: $KnownBlend" }
[decimal]$KnownLeapBlend = Rebase-Annual 365 732 $ForwardDaysP2 $LeapYearDays
if ($KnownLeapBlend -ne [decimal]695) { throw "Known leap-day weighting check failed: $KnownLeapBlend" }

# --------------------------- Model comparison ------------------------------
$modelRows = @()
[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1NI = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2NI = 0
foreach ($x in $results) {
    [decimal]$p1Revenue = $x.Base.Rows[0].Revenue
    [decimal]$p1NI = $x.Base.Rows[0].NI
    [decimal]$p2Revenue = $x.Base.Rows[1].Revenue
    [decimal]$p2NI = $x.Base.Rows[1].NI
    $weightedP1Revenue += $x.P * $p1Revenue
    $weightedP1NI += $x.P * $p1NI
    $weightedP2Revenue += $x.P * $p2Revenue
    $weightedP2NI += $x.P * $p2NI
    $modelRows += [pscustomobject]@{
        ID=$x.ID; P=$x.P; P1Revenue=$p1Revenue; P1NI=$p1NI
        P2Revenue=$p2Revenue; P2NI=$p2NI
    }
}
# O5 carries 1% probability and has no going-concern schedule, so its revenue,
# net income, and EPS contributions are zero in probability-weighted figures.

$mostLikely = $modelRows | Where-Object ID -eq 'O2'
if ($null -eq $mostLikely) { throw 'O2 model row missing' }

# --------------------------- Consensus comparison --------------------------
[decimal]$consensusP1Revenue = Rebase-Annual $ConsensusFY26Revenue $ConsensusFY27Revenue $ForwardDaysP1 $OrdinaryYearDays
[decimal]$consensusP1NI = Rebase-Annual $ConsensusFY26NetIncome $ConsensusFY27NetIncome $ForwardDaysP1 $OrdinaryYearDays
[decimal]$consensusP1PublishedEPS = Rebase-Annual $ConsensusFY26PublishedEPS $ConsensusFY27PublishedEPS $ForwardDaysP1 $OrdinaryYearDays
[decimal]$consensusP2Revenue = Rebase-Annual $ConsensusFY27Revenue $ConsensusFY28Revenue $ForwardDaysP2 $LeapYearDays
[decimal]$consensusP2NI = Rebase-Annual $ConsensusFY27NetIncome $ConsensusFY28NetIncome $ForwardDaysP2 $LeapYearDays
[decimal]$consensusP2PublishedEPS = Rebase-Annual $ConsensusFY27PublishedEPS $ConsensusFY28PublishedEPS $ForwardDaysP2 $LeapYearDays
[decimal]$consensusP1RebasedEPS = $consensusP1NI / $Shares
[decimal]$consensusP2RebasedEPS = $consensusP2NI / $Shares

# -------------------------- Gap decomposition ------------------------------
[decimal]$excessCashAndSecurities = $Cash + $CurrentSecurities + $LongSecurities - $MinimumCash
[decimal]$basisIncome = $excessCashAndSecurities * $Treasury10Y * (1 - $CashIncomeTaxRate)

function Get-Gap {
    param(
        [decimal]$ConsensusRevenue,
        [decimal]$ConsensusNI,
        [decimal]$OutcomeRevenue,
        [decimal]$OutcomeNI
    )
    [decimal]$gap = $ConsensusNI - $OutcomeNI
    [decimal]$outcomeNetMargin = $OutcomeNI / $OutcomeRevenue
    [decimal]$scale = ($ConsensusRevenue - $OutcomeRevenue) * $outcomeNetMargin
    [decimal]$margin = $gap - $basisIncome - $scale
    if ([decimal]::Round($basisIncome + $scale + $margin, 8) -ne [decimal]::Round($gap, 8)) {
        throw 'Gap decomposition does not add'
    }
    return [pscustomobject]@{ Gap=$gap; Basis=$basisIncome; Scale=$scale; Margin=$margin; NetMargin=$outcomeNetMargin }
}

$gapP1 = Get-Gap $consensusP1Revenue $consensusP1NI $mostLikely.P1Revenue $mostLikely.P1NI
$gapP2 = Get-Gap $consensusP2Revenue $consensusP2NI $mostLikely.P2Revenue $mostLikely.P2NI

Write-Output "KNOWN|DayBlend=$([decimal]::Round($KnownBlend,2))|LeapBlend=$([decimal]::Round($KnownLeapBlend,2))"
foreach ($m in $modelRows) {
    Write-Output "MODEL|$($m.ID)|P=$(F2C $m.P)|P1Revenue=$(F2C $m.P1Revenue)|P1NI=$(F2C $m.P1NI)|P1EPS=$(F3C ($m.P1NI/$Shares))|P2Revenue=$(F2C $m.P2Revenue)|P2NI=$(F2C $m.P2NI)|P2EPS=$(F3C ($m.P2NI/$Shares))"
}
Write-Output "WEIGHTED|P1Revenue=$(F2C $weightedP1Revenue)|P1NI=$(F2C $weightedP1NI)|P1EPS=$(F3C ($weightedP1NI/$Shares))|P2Revenue=$(F2C $weightedP2Revenue)|P2NI=$(F2C $weightedP2NI)|P2EPS=$(F3C ($weightedP2NI/$Shares))"
Write-Output "CONSENSUS|P1Revenue=$(F2C $consensusP1Revenue)|P1NI=$(F2C $consensusP1NI)|P1RebasedEPS=$(F3C $consensusP1RebasedEPS)|P1PublishedEPSBlend=$(F3C $consensusP1PublishedEPS)|P2Revenue=$(F2C $consensusP2Revenue)|P2NI=$(F2C $consensusP2NI)|P2RebasedEPS=$(F3C $consensusP2RebasedEPS)|P2PublishedEPSBlend=$(F3C $consensusP2PublishedEPS)"
Write-Output "BASIS|ExcessCashAndSecurities=$(F2C $excessCashAndSecurities)|AfterTaxIncome=$(F2C $basisIncome)"
Write-Output "GAP|P1|Gap=$(F2C $gapP1.Gap)|Basis=$(F2C $gapP1.Basis)|Scale=$(F2C $gapP1.Scale)|Margin=$(F2C $gapP1.Margin)|OutcomeNetMargin=$(F3C ($gapP1.NetMargin*100))%"
Write-Output "GAP|P2|Gap=$(F2C $gapP2.Gap)|Basis=$(F2C $gapP2.Basis)|Scale=$(F2C $gapP2.Scale)|Margin=$(F2C $gapP2.Margin)|OutcomeNetMargin=$(F3C ($gapP2.NetMargin*100))%"
