# ExxonMobil Holdings Corporation (XOM) compare-stage calculations
# Valuation date: 2026-11-09
# Units: USD millions except per-share amounts, rates and ratios.
#
# Outside inputs:
# - QDD Research report dated 2026-11-05: FY2026-FY2028 consensus revenue
#   and normalized EPS.
# - Morningstar 2026-10-30: $162 fair value; a secondary reproduction of its
#   company report states a 7.4% WACC.
# - MCH Analysis as of 2026-10-20: 9.0% WACC, five-year explicit period,
#   10.0x final-year FCF terminal and 4.166 billion diluted shares.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]$Value }
function AbsD([decimal]$Value) { if ($Value -lt 0) { return -$Value }; return $Value }

# Required decimal arithmetic test.
$known = (D '10') / (D '4')
if ($known -ne (D '2.5')) { throw 'Decimal arithmetic test failed.' }

# Capture the refute script's printed audit while retaining its independently
# recomputed scenarios and Get-AuditScenario function.
$capturedRefuteOutput = . .\04-refute-recompute.ps1

$valuationDate = [datetime]'2026-11-09'
$p1End = [datetime]'2027-11-09'
$p2End = [datetime]'2028-11-09'
$fy2027Start = [datetime]'2027-01-01'
$fy2028Start = [datetime]'2028-01-01'

$p1FY2026Days = [decimal](($fy2027Start - $valuationDate).Days)
$p1FY2027Days = [decimal](($p1End - $fy2027Start).Days)
$p1Days = [decimal](($p1End - $valuationDate).Days)
$p2FY2027Days = [decimal](($fy2028Start - $p1End).Days)
$p2FY2028Days = [decimal](($p2End - $fy2028Start).Days)
$p2Days = [decimal](($p2End - $p1End).Days)

if (($p1FY2026Days + $p1FY2027Days) -ne $p1Days) { throw 'P1 day-weight audit failed.' }
if (($p2FY2027Days + $p2FY2028Days) -ne $p2Days) { throw 'P2 day-weight audit failed.' }

# QDD consensus inputs, report date 2026-11-05. QDD labels historical EPS as
# normalized, so its forward EPS is treated as normalized rather than GAAP.
$consensus = @{
    FY2026 = [pscustomobject]@{Revenue=D '424977'; EPS=D '13.37'}
    FY2027 = [pscustomobject]@{Revenue=D '415712'; EPS=D '12.51'}
    FY2028 = [pscustomobject]@{Revenue=D '395802'; EPS=D '10.71'}
}

function Blend([decimal]$First, [decimal]$FirstDays, [decimal]$Second, [decimal]$SecondDays, [decimal]$TotalDays) {
    return (($First * $FirstDays) + ($Second * $SecondDays)) / $TotalDays
}

$consensusP1Revenue = Blend $consensus.FY2026.Revenue $p1FY2026Days $consensus.FY2027.Revenue $p1FY2027Days $p1Days
$consensusP1EPS = Blend $consensus.FY2026.EPS $p1FY2026Days $consensus.FY2027.EPS $p1FY2027Days $p1Days
$consensusP1NI = $consensusP1EPS * $shares
$consensusP2Revenue = Blend $consensus.FY2027.Revenue $p2FY2027Days $consensus.FY2028.Revenue $p2FY2028Days $p2Days
$consensusP2EPS = Blend $consensus.FY2027.EPS $p2FY2027Days $consensus.FY2028.EPS $p2FY2028Days $p2Days
$consensusP2NI = $consensusP2EPS * $shares

$correctRate = D '0.0929'
$morningstarRate = D '0.074'
$mchRate = D '0.090'
$mchShares = D '4166'

$audits = @{}
$weighted = [pscustomobject]@{P1Revenue=D '0';P1NI=D '0';P2Revenue=D '0';P2NI=D '0';Value=D '0'}
$weightedMorningstarRate = D '0'
$weightedMCHRate = D '0'
$weightedMCHShares = D '0'
$weightedP5Gordon = D '0'
$weightedP10Multiple = D '0'

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    $factor = D '1'
    for ($i=1; $i -le $Periods; $i++) { $factor = $factor / ((D '1') + $Rate) }
    return $factor
}

foreach ($s in $scenarios) {
    $base = Get-AuditScenario $s $correctRate
    $msRate = Get-AuditScenario $s $morningstarRate
    $mRate = Get-AuditScenario $s $mchRate
    $audits[$s.ID] = $base
    $weighted.P1Revenue += $s.Probability * $base.Rows[0].Revenue
    $weighted.P1NI += $s.Probability * $base.Rows[0].NI
    $weighted.P2Revenue += $s.Probability * $base.Rows[1].Revenue
    $weighted.P2NI += $s.Probability * $base.Rows[1].NI
    $weighted.Value += $s.Probability * $base.PerShare
    $weightedMorningstarRate += $s.Probability * $msRate.PerShare
    $weightedMCHRate += $s.Probability * $mRate.PerShare

    # Share-count convention only: retain the model's equity value and floor.
    $mchShareValue = $base.Equity / $mchShares
    if ($mchShareValue -lt 0) { $mchShareValue = D '0' }
    $weightedMCHShares += $s.Probability * $mchShareValue

    # Explicit-horizon-only diagnostic: truncate after P5 but retain the model's
    # Gordon terminal form and each outcome's g. This is not the MCH full model.
    $pv5 = D '0'
    for ($i=0; $i -lt 5; $i++) { $pv5 += $base.Rows[$i].PV }
    $df5 = Get-DiscountFactor $correctRate 5
    $p5Terminal = D '0'
    if ($s.ActivePeriods -ge 5) {
        $p5TerminalCash = $base.Rows[4].OwnerCash * ((D '1') + $s.TerminalGrowth)
        $p5Terminal = $p5TerminalCash / ($correctRate - $s.TerminalGrowth)
    }
    $p5Equity = $pv5 + ($p5Terminal * $df5) + $excessAssets
    $p5Value = $p5Equity / $shares
    if ($p5Value -lt 0) { $p5Value = D '0' }
    $weightedP5Gordon += $s.Probability * $p5Value

    # Terminal-form-only diagnostic: keep the ten-year horizon and r, replacing
    # the Gordon terminal with 10x P10 owner cash.
    $df10 = Get-DiscountFactor $correctRate 10
    $p10MultipleTV = if ($s.ActivePeriods -eq 10) { (D '10') * $base.Rows[9].OwnerCash } else { D '0' }
    $p10MultipleEquity = $base.ExplicitPV + ($p10MultipleTV * $df10) + $excessAssets
    $p10MultipleValue = $p10MultipleEquity / $shares
    if ($p10MultipleValue -lt 0) { $p10MultipleValue = D '0' }
    $weightedP10Multiple += $s.Probability * $p10MultipleValue
}

$weightedP1EPS = $weighted.P1NI / $shares
$weightedP2EPS = $weighted.P2NI / $shares
$o2p1 = $audits['O2'].Rows[0]
$o2p2 = $audits['O2'].Rows[1]
$o2p1EPS = $o2p1.NI / $shares
$o2p2EPS = $o2p2.NI / $shares

# Gap decomposition. Share count is rebased, so the quantified basis item is
# zero. QDD publishes no reconciliation of normalized EPS to GAAP net income or
# investment income; any such unquantifiable basis difference remains inside the
# residual labelled margin/definition.
$p1Gap = $consensusP1NI - $o2p1.NI
$p1Basis = D '0'
$p1Scale = ($consensusP1Revenue - $o2p1.Revenue) * ($o2p1.NI / $o2p1.Revenue)
$p1Margin = $p1Gap - $p1Basis - $p1Scale
$p2Gap = $consensusP2NI - $o2p2.NI
$p2Basis = D '0'
$p2Scale = ($consensusP2Revenue - $o2p2.Revenue) * ($o2p2.NI / $o2p2.Revenue)
$p2Margin = $p2Gap - $p2Basis - $p2Scale

if (AbsD ($p1Gap - $p1Basis - $p1Scale - $p1Margin) -gt (D '0.000001')) { throw 'P1 gap decomposition failed.' }
if (AbsD ($p2Gap - $p2Basis - $p2Scale - $p2Margin) -gt (D '0.000001')) { throw 'P2 gap decomposition failed.' }

Write-Output "Decimal test: 10 / 4 = $known"
Write-Output ("Date weights: P1={0}/{1} FY2026 + {2}/{1} FY2027; P2={3}/{4} FY2027 + {5}/{4} FY2028" -f $p1FY2026Days,$p1Days,$p1FY2027Days,$p2FY2027Days,$p2Days,$p2FY2028Days)
Write-Output 'Consensus comparison: Period | Series | Revenue | Net income | EPS'
Write-Output ("P1 | QDD rebased | {0:N3} | {1:N3} | {2:N6}" -f $consensusP1Revenue,$consensusP1NI,$consensusP1EPS)
Write-Output ("P1 | Probability-weighted model | {0:N3} | {1:N3} | {2:N6}" -f $weighted.P1Revenue,$weighted.P1NI,$weightedP1EPS)
Write-Output ("P1 | O2 Core asset growth | {0:N3} | {1:N3} | {2:N6}" -f $o2p1.Revenue,$o2p1.NI,$o2p1EPS)
Write-Output ("P2 | QDD rebased | {0:N3} | {1:N3} | {2:N6}" -f $consensusP2Revenue,$consensusP2NI,$consensusP2EPS)
Write-Output ("P2 | Probability-weighted model | {0:N3} | {1:N3} | {2:N6}" -f $weighted.P2Revenue,$weighted.P2NI,$weightedP2EPS)
Write-Output ("P2 | O2 Core asset growth | {0:N3} | {1:N3} | {2:N6}" -f $o2p2.Revenue,$o2p2.NI,$o2p2EPS)
Write-Output 'Gap decomposition: Period | NI gap | quantified basis | scale | margin/definition residual'
Write-Output ("P1 | {0:N3} | {1:N3} | {2:N3} | {3:N3}" -f $p1Gap,$p1Basis,$p1Scale,$p1Margin)
Write-Output ("P2 | {0:N3} | {1:N3} | {2:N3} | {3:N3}" -f $p2Gap,$p2Basis,$p2Scale,$p2Margin)

Write-Output 'Rate bridges: ID | base 9.29% | Morningstar 7.4% | effect | MCH 9.0% | effect | MCH 4.166bn shares | effect'
foreach ($s in $scenarios) {
    $base = $audits[$s.ID]
    $ms = Get-AuditScenario $s $morningstarRate
    $mr = Get-AuditScenario $s $mchRate
    $mchShareValue = $base.Equity / $mchShares
    if ($mchShareValue -lt 0) { $mchShareValue = D '0' }
    Write-Output ("{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} | {7:N6}" -f $s.ID,$base.PerShare,$ms.PerShare,($ms.PerShare-$base.PerShare),$mr.PerShare,($mr.PerShare-$base.PerShare),$mchShareValue,($mchShareValue-$base.PerShare))
}
Write-Output ("Weighted | {0:N6} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6}" -f $weighted.Value,$weightedMorningstarRate,($weightedMorningstarRate-$weighted.Value),$weightedMCHRate,($weightedMCHRate-$weighted.Value),$weightedMCHShares,($weightedMCHShares-$weighted.Value))
Write-Output ("MCH horizon-only: P5 plus Gordon at 9.29% = {0:N6}; effect={1:N6}" -f $weightedP5Gordon,($weightedP5Gordon-$weighted.Value))
Write-Output ("MCH terminal-form-only: P10 owner cash x10 at 9.29% = {0:N6}; effect={1:N6}" -f $weightedP10Multiple,($weightedP10Multiple-$weighted.Value))
Write-Output 'Compare-stage calculations completed.'
