$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Reddit, Inc. (RDDT) compare-stage calculations.
# Monetary values are USD millions except per-share figures. Percentages are decimals.
# The corrected outcome schedules are imported from the independent refute-stage
# recomputation so this stage can be rerun when an outside input changes.

$refuteOutput = . (Join-Path $PSScriptRoot '04-refute-audit.ps1')

# S&P Global Market Intelligence consensus as displayed by Simply Wall St on
# 2026-11-09/10. "Earnings" is treated as forecast net income. Fiscal years end
# December 31. The period rebasing below is day-weighted because quarterly
# consensus sufficient to construct both November-to-November periods was not public.
[decimal]$ConsensusFy2026Revenue = 3385
[decimal]$ConsensusFy2026NetIncome = 1099
[decimal]$ConsensusFy2027Revenue = 4358
[decimal]$ConsensusFy2027NetIncome = 1424
[decimal]$ConsensusFy2028Revenue = 5391
[decimal]$ConsensusFy2028NetIncome = 1789

# Filing basis item: Q3 2026 other income, net, primarily interest on cash and
# investments. The DCF removes income earned by separately valued excess assets.
[decimal]$Q3OtherIncome = 27.463
[decimal]$AnnualizedOtherIncome = $Q3OtherIncome * 4

# Outside-method conventions used only as diagnostics.
[decimal]$ForumDiscountRate = 0.13
[decimal]$MorningstarFy2026Shares = 202
[decimal]$MorningstarFairValue = 140
[decimal]$MorningstarFy2026Revenue = 2719.553
[decimal]$CompanyNineMonth2026Revenue = 2363.273
[decimal]$CompanyQ4RevenueGuidanceMidpoint = 1015
[decimal]$FaircurveFairValue = 96.61
[decimal]$ForumFairValue = 187
[decimal]$SimplyWallStDcfValue = 288.07

function F([decimal]$Value, [int]$Digits=3) {
    $Value.ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture)
}
function Discount-Factor([int]$Period, [decimal]$Rate) {
    [decimal]$factor = 1
    for ($i=1; $i -le $Period; $i++) { $factor *= (1 + $Rate) }
    $factor
}
function Rebase-Annual {
    param(
        [decimal]$PriorFiscalYear,
        [decimal]$CurrentFiscalYear,
        [int]$PriorDays,
        [int]$CurrentDays
    )
    [decimal]$days = $PriorDays + $CurrentDays
    ($PriorFiscalYear * $PriorDays + $CurrentFiscalYear * $CurrentDays) / $days
}
function Get-FinalPerShare([object]$Model, [decimal]$Denominator=$Shares) {
    [decimal]$equity = $Model.Unfloored + $StubOwnerCash
    if ($equity -lt 0) { $equity = 0 }
    $equity / $Denominator
}
function Get-ValueAtRate([object]$Model, [hashtable]$Spec, [decimal]$Rate) {
    [decimal]$pv = 0
    for ($i=0; $i -lt 10; $i++) {
        $pv += $Model.OwnerCash[$i] / (Discount-Factor ($i+1) $Rate)
    }
    [decimal]$pvTerminal = 0
    if ($Spec.Terminal) {
        [decimal]$terminalCash = $Model.TermNopat - $Model.TermNetInvestment
        $pvTerminal = ($terminalCash / ($Rate - $Spec.G)) / (Discount-Factor 10 $Rate)
    }
    # Recover any finite P11 NOL benefit from its refute-stage PV and rediscount it.
    [decimal]$terminalShieldCash = $Model.FiniteTerminalShieldPV * (Discount-Factor 11 $R)
    [decimal]$pvTerminalShield = $terminalShieldCash / (Discount-Factor 11 $Rate)
    [decimal]$equity = $pv + $pvTerminal + $pvTerminalShield + $ExcessAssets + $StubOwnerCash
    if ($equity -lt 0) { $equity = 0 }
    $equity / $Shares
}
function Get-ValueWithTerminalRonicAtHurdle([object]$Model, [hashtable]$Spec) {
    [decimal]$pvTerminal = 0
    if ($Spec.Terminal) {
        [decimal]$terminalCash = $Model.TermNopat
        if ($Spec.G -gt 0) {
            [decimal]$requiredReinvestment = $Model.TermNopat * $Spec.G / $R
            $terminalCash = $Model.TermNopat - $requiredReinvestment
        }
        $pvTerminal = ($terminalCash / ($R - $Spec.G)) / (Discount-Factor 10 $R)
    }
    [decimal]$equity = $Model.PVFlows + $pvTerminal + $Model.FiniteTerminalShieldPV + $ExcessAssets + $StubOwnerCash
    if ($equity -lt 0) { $equity = 0 }
    $equity / $Shares
}

# Period 1: 2026-11-11 through 2027-11-10 = 51 days of FY2026 and 314 of FY2027.
# Period 2: 2027-11-11 through 2028-11-10 = 51 days of FY2027 and 315 of leap-year FY2028.
[decimal]$ConsensusP1Revenue = Rebase-Annual $ConsensusFy2026Revenue $ConsensusFy2027Revenue 51 314
[decimal]$ConsensusP1NetIncome = Rebase-Annual $ConsensusFy2026NetIncome $ConsensusFy2027NetIncome 51 314
[decimal]$ConsensusP2Revenue = Rebase-Annual $ConsensusFy2027Revenue $ConsensusFy2028Revenue 51 315
[decimal]$ConsensusP2NetIncome = Rebase-Annual $ConsensusFy2027NetIncome $ConsensusFy2028NetIncome 51 315
[decimal]$ConsensusP1Eps = $ConsensusP1NetIncome / $Shares
[decimal]$ConsensusP2Eps = $ConsensusP2NetIncome / $Shares

[decimal]$probabilitySum = 0
[decimal]$WeightedP1Revenue = 0
[decimal]$WeightedP1NetIncome = 0
[decimal]$WeightedP2Revenue = 0
[decimal]$WeightedP2NetIncome = 0
[decimal]$WeightedCorrectedValue = 0
[decimal]$WeightedForumRateValue = 0
[decimal]$WeightedMorningstarShareValue = 0
[decimal]$WeightedTerminalRonicValue = 0
$BridgeByOutcome = [ordered]@{}
foreach ($id in $Specs.Keys) {
    $s = $Specs[$id]
    $m = $Corrected[$id]
    $probabilitySum += $s.Probability
    $WeightedP1Revenue += $s.Probability * $m.Revenue[0]
    $WeightedP1NetIncome += $s.Probability * $m.NI[0]
    $WeightedP2Revenue += $s.Probability * $m.Revenue[1]
    $WeightedP2NetIncome += $s.Probability * $m.NI[1]
    [decimal]$baseValue = Get-FinalPerShare $m
    [decimal]$forumRateValue = Get-ValueAtRate $m $s $ForumDiscountRate
    [decimal]$morningstarShareValue = Get-FinalPerShare $m $MorningstarFy2026Shares
    [decimal]$terminalRonicValue = Get-ValueWithTerminalRonicAtHurdle $m $s
    $WeightedCorrectedValue += $s.Probability * $baseValue
    $WeightedForumRateValue += $s.Probability * $forumRateValue
    $WeightedMorningstarShareValue += $s.Probability * $morningstarShareValue
    $WeightedTerminalRonicValue += $s.Probability * $terminalRonicValue
    $BridgeByOutcome[$id] = [pscustomobject]@{
        Base=$baseValue
        ForumRate=$forumRateValue
        MorningstarShares=$morningstarShareValue
        TerminalRonic=$terminalRonicValue
    }
}
[decimal]$WeightedP1Eps = $WeightedP1NetIncome / $Shares
[decimal]$WeightedP2Eps = $WeightedP2NetIncome / $Shares

$O3 = $Corrected.O3
[decimal]$O3P1Revenue = $O3.Revenue[0]
[decimal]$O3P1NetIncome = $O3.NI[0]
[decimal]$O3P1Eps = $O3P1NetIncome / $Shares
[decimal]$O3P2Revenue = $O3.Revenue[1]
[decimal]$O3P2NetIncome = $O3.NI[1]
[decimal]$O3P2Eps = $O3P2NetIncome / $Shares

# Gap convention: consensus minus O3. Basis is the filed Q3 other-income run rate
# that consensus GAAP income includes but the DCF removes. Scale values the revenue
# difference at O3's own modeled net margin; margin is the exact residual.
[decimal]$P1Gap = $ConsensusP1NetIncome - $O3P1NetIncome
[decimal]$P1Scale = ($ConsensusP1Revenue - $O3P1Revenue) * ($O3P1NetIncome / $O3P1Revenue)
[decimal]$P1Margin = $P1Gap - $AnnualizedOtherIncome - $P1Scale
[decimal]$P2Gap = $ConsensusP2NetIncome - $O3P2NetIncome
[decimal]$P2Scale = ($ConsensusP2Revenue - $O3P2Revenue) * ($O3P2NetIncome / $O3P2Revenue)
[decimal]$P2Margin = $P2Gap - $AnnualizedOtherIncome - $P2Scale

Write-Output ('KNOWN CHECK: 100 / 1.10 = {0}' -f ([decimal]100/[decimal]1.10))
Write-Output ('PROBABILITY SUM: {0}' -f $probabilitySum)
Write-Output ('CONSENSUS REBASE P1: rev={0}; NI={1}; EPS={2}' -f (F $ConsensusP1Revenue),(F $ConsensusP1NetIncome),(F $ConsensusP1Eps))
Write-Output ('CONSENSUS REBASE P2: rev={0}; NI={1}; EPS={2}' -f (F $ConsensusP2Revenue),(F $ConsensusP2NetIncome),(F $ConsensusP2Eps))
Write-Output ('WEIGHTED MODEL P1: rev={0}; NI={1}; EPS={2}' -f (F $WeightedP1Revenue),(F $WeightedP1NetIncome),(F $WeightedP1Eps))
Write-Output ('WEIGHTED MODEL P2: rev={0}; NI={1}; EPS={2}' -f (F $WeightedP2Revenue),(F $WeightedP2NetIncome),(F $WeightedP2Eps))
Write-Output ('O3 MODEL P1: rev={0}; NI={1}; EPS={2}' -f (F $O3P1Revenue),(F $O3P1NetIncome),(F $O3P1Eps))
Write-Output ('O3 MODEL P2: rev={0}; NI={1}; EPS={2}' -f (F $O3P2Revenue),(F $O3P2NetIncome),(F $O3P2Eps))
Write-Output ('P1 GAP: total={0}; basis={1}; scale={2}; margin={3}; check={4}' -f (F $P1Gap),(F $AnnualizedOtherIncome),(F $P1Scale),(F $P1Margin),(F ($AnnualizedOtherIncome+$P1Scale+$P1Margin)))
Write-Output ('P2 GAP: total={0}; basis={1}; scale={2}; margin={3}; check={4}' -f (F $P2Gap),(F $AnnualizedOtherIncome),(F $P2Scale),(F $P2Margin),(F ($AnnualizedOtherIncome+$P2Scale+$P2Margin)))
Write-Output ('BRIDGE WEIGHTED: base={0}; 13pct rate={1} ({2}); 202m shares={3} ({4}); terminal RONIC=r at P10={5} ({6})' -f (F $WeightedCorrectedValue 4),(F $WeightedForumRateValue 4),(F ($WeightedForumRateValue-$WeightedCorrectedValue) 4),(F $WeightedMorningstarShareValue 4),(F ($WeightedMorningstarShareValue-$WeightedCorrectedValue) 4),(F $WeightedTerminalRonicValue 4),(F ($WeightedTerminalRonicValue-$WeightedCorrectedValue) 4))
Write-Output ('OUTSIDE VALUE DIFFERENCES: Morningstar={0}; Faircurve={1}; forum={2}; SimplyWallDCF={3}' -f (F ($MorningstarFairValue-$WeightedCorrectedValue) 4),(F ($FaircurveFairValue-$WeightedCorrectedValue) 4),(F ($ForumFairValue-$WeightedCorrectedValue) 4),(F ($SimplyWallStDcfValue-$WeightedCorrectedValue) 4))
Write-Output ('MORNINGSTAR FY2026 REVENUE STALENESS: company 9M+Q4 midpoint={0}; Morningstar={1}; difference={2} ({3}%)' -f (F ($CompanyNineMonth2026Revenue+$CompanyQ4RevenueGuidanceMidpoint)),(F $MorningstarFy2026Revenue),(F (($CompanyNineMonth2026Revenue+$CompanyQ4RevenueGuidanceMidpoint)-$MorningstarFy2026Revenue)),(F (((($CompanyNineMonth2026Revenue+$CompanyQ4RevenueGuidanceMidpoint)/$MorningstarFy2026Revenue)-1)*100) 2))
Write-Output '|Outcome|Base|13% rate|Effect|202m shares|Effect|Terminal RONIC=r|Effect|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $Specs.Keys) {
    $b = $BridgeByOutcome[$id]
    Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|' -f $id,(F $b.Base 4),(F $b.ForumRate 4),(F ($b.ForumRate-$b.Base) 4),(F $b.MorningstarShares 4),(F ($b.MorningstarShares-$b.Base) 4),(F $b.TerminalRonic 4),(F ($b.TerminalRonic-$b.Base) 4))
}
Write-Output ('|Weighted|{0}|{1}|{2}|{3}|{4}|{5}|{6}|' -f (F $WeightedCorrectedValue 4),(F $WeightedForumRateValue 4),(F ($WeightedForumRateValue-$WeightedCorrectedValue) 4),(F $WeightedMorningstarShareValue 4),(F ($WeightedMorningstarShareValue-$WeightedCorrectedValue) 4),(F $WeightedTerminalRonicValue 4),(F ($WeightedTerminalRonicValue-$WeightedCorrectedValue) 4))
