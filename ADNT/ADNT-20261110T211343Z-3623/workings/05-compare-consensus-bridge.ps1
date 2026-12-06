# ADNT compare-stage calculations
# Valuation date: 2026-11-10
# Units: USD millions except per-share amounts, ratios, and percentages.
#
# Outside inputs retrieved 2026-11-10:
#   Simply Wall St / analyst aggregation (last updated 2026-11-06):
#     FY2027 revenue 14,901; GAAP earnings 140; 9 analysts
#     FY2028 revenue 15,286; GAAP earnings 237; 10 analysts
#     FY2029 revenue 15,435; GAAP earnings 385; 1 analyst
#   Morningstar:
#     current accessible table fair value 64; narrow moat; very-high uncertainty
#     latest accessible ADNT WACC parameter 9.3% (2026-05-06 note)
#
# The model inputs and independent recomputation functions are loaded from the
# Refute-stage script. Its printed audit is suppressed; its variables remain in
# scope because the script is dot-sourced.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$compareSmoke = [decimal]7 / [decimal]2
if ($compareSmoke -ne [decimal]3.5) { throw 'Decimal arithmetic smoke test failed.' }

. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function D([string]$value) { return [decimal]$value }

# Fiscal consensus inputs. "Earnings" is treated as GAAP net income attributable
# because the aggregator's FY2026 actual is -17, exactly matching Adient's filed
# GAAP net loss attributable. EPS below is derived on the run's 76.1m shares;
# the provider's separate EPS series is adjusted/non-GAAP and is not mixed in.
$consensus = [ordered]@{
    FY2027 = [pscustomobject]@{ Revenue = D '14901'; NetIncome = D '140'; Analysts = 9 }
    FY2028 = [pscustomobject]@{ Revenue = D '15286'; NetIncome = D '237'; Analysts = 10 }
    FY2029 = [pscustomobject]@{ Revenue = D '15435'; NetIncome = D '385'; Analysts = 1 }
}

# Exact calendar alignment from Nov. 10 valuation-date periods to Sep. 30 fiscal years.
$p1Fy27Days = ([datetime]'2027-09-30' - [datetime]'2026-11-10').Days
$p1Fy28Days = ([datetime]'2027-11-10' - [datetime]'2027-09-30').Days
$p2Fy28Days = ([datetime]'2028-09-30' - [datetime]'2027-11-10').Days
$p2Fy29Days = ([datetime]'2028-11-10' - [datetime]'2028-09-30').Days
$p1Days = $p1Fy27Days + $p1Fy28Days
$p2Days = $p2Fy28Days + $p2Fy29Days
if ($p1Days -ne 365 -or $p2Days -ne 366) { throw 'Calendar rebase days failed.' }

function Get-RebasedFiscalValue(
    [decimal]$First,
    [int]$FirstDays,
    [decimal]$Second,
    [int]$SecondDays
) {
    $totalDays = $FirstDays + $SecondDays
    return ($First * [decimal]$FirstDays + $Second * [decimal]$SecondDays) / [decimal]$totalDays
}

$consensusP1 = [pscustomobject]@{
    Period = 1
    Revenue = Get-RebasedFiscalValue $consensus.FY2027.Revenue $p1Fy27Days $consensus.FY2028.Revenue $p1Fy28Days
    NetIncome = Get-RebasedFiscalValue $consensus.FY2027.NetIncome $p1Fy27Days $consensus.FY2028.NetIncome $p1Fy28Days
}
$consensusP1 | Add-Member NoteProperty EPS ($consensusP1.NetIncome / $shares)

$consensusP2 = [pscustomobject]@{
    Period = 2
    Revenue = Get-RebasedFiscalValue $consensus.FY2028.Revenue $p2Fy28Days $consensus.FY2029.Revenue $p2Fy29Days
    NetIncome = Get-RebasedFiscalValue $consensus.FY2028.NetIncome $p2Fy28Days $consensus.FY2029.NetIncome $p2Fy29Days
}
$consensusP2 | Add-Member NoteProperty EPS ($consensusP2.NetIncome / $shares)

function Get-WeightedModelPeriod([int]$Period) {
    $i = $Period - 1
    $revenue =
        $probabilities.W1 * [decimal]$auditW1.Rows[$i].Revenue +
        $probabilities.W2 * [decimal]$auditW2.Rows[$i].Revenue +
        $probabilities.W3 * [decimal]$auditW3.Rows[$i].Revenue +
        $probabilities.W4 * [decimal]$auditW2.Rows[$i].Revenue +
        $probabilities.W5 * [decimal]$auditW5CorrectTiming.Operating.Rows[$i].Revenue
    $netIncome =
        $probabilities.W1 * [decimal]$auditW1.Rows[$i].NetIncomeCommon +
        $probabilities.W2 * [decimal]$auditW2.Rows[$i].NetIncomeCommon +
        $probabilities.W3 * [decimal]$auditW3.Rows[$i].NetIncomeCommon +
        $probabilities.W4 * [decimal]$auditW2.Rows[$i].NetIncomeCommon +
        $probabilities.W5 * [decimal]$auditW5CorrectTiming.Operating.Rows[$i].NetIncomeCommon
    [pscustomobject]@{
        Period = $Period
        Revenue = $revenue
        NetIncome = $netIncome
        EPS = $netIncome / $shares
    }
}

$weightedP1 = Get-WeightedModelPeriod 1
$weightedP2 = Get-WeightedModelPeriod 2
$w2P1 = [pscustomobject]@{
    Period = 1
    Revenue = [decimal]$auditW2.Rows[0].Revenue
    NetIncome = [decimal]$auditW2.Rows[0].NetIncomeCommon
    EPS = [decimal]$auditW2.Rows[0].NetIncomeCommon / $shares
}
$w2P2 = [pscustomobject]@{
    Period = 2
    Revenue = [decimal]$auditW2.Rows[1].Revenue
    NetIncome = [decimal]$auditW2.Rows[1].NetIncomeCommon
    EPS = [decimal]$auditW2.Rows[1].NetIncomeCommon / $shares
}

# Net-income gap decomposition against highest-probability W2.
# Both series use GAAP net income attributable, so the named basis difference is zero.
# Scale uses W2's modeled net margin on the revenue difference; margin is the exact residual.
function Get-Gap($Outside, $Outcome) {
    $gap = [decimal]$Outside.NetIncome - [decimal]$Outcome.NetIncome
    $basis = [decimal]0
    $outcomeNetMargin = [decimal]$Outcome.NetIncome / [decimal]$Outcome.Revenue
    $scale = ([decimal]$Outside.Revenue - [decimal]$Outcome.Revenue) * $outcomeNetMargin
    $margin = $gap - $basis - $scale
    if (($basis + $scale + $margin) -ne $gap) { throw 'Gap decomposition failed.' }
    [pscustomobject]@{
        Period = $Outside.Period
        Gap = $gap
        Basis = $basis
        Scale = $scale
        Margin = $margin
        OutcomeNetMargin = $outcomeNetMargin
    }
}
$gapP1 = Get-Gap $consensusP1 $w2P1
$gapP2 = Get-Gap $consensusP2 $w2P2

# Corrected Refute-stage probability-weighted central value.
$baseWeighted =
    $probabilities.W1 * [decimal]$auditW1.PerShare +
    $probabilities.W2 * [decimal]$auditW2.PerShare +
    $probabilities.W3 * [decimal]$auditW3.PerShare +
    $probabilities.W4 * [decimal]$auditW4.PerShare +
    $probabilities.W5 * [decimal]$auditW5CorrectTiming.PerShare

# Morningstar discount convention diagnostic. The latest accessible ADNT-specific
# WACC parameter is 9.3%; this is a diagnostic only and is not applied.
$morningstarAccessibleWacc = D '0.093'
$msW1 = Invoke-RefuteDCF -Scenario $W1 -Rate $morningstarAccessibleWacc
$msW2 = Invoke-RefuteDCF -Scenario $W2 -Rate $morningstarAccessibleWacc
$msW3 = Invoke-RefuteDCF -Scenario $W3 -Rate $morningstarAccessibleWacc
$msW4 = Invoke-RefuteW4 -Rate $morningstarAccessibleWacc
$msW5 = Invoke-RefuteW5 -Rate $morningstarAccessibleWacc -IncludeThroughPeriod 5
$morningstarRateWeighted =
    $probabilities.W1 * [decimal]$msW1.PerShare +
    $probabilities.W2 * [decimal]$msW2.PerShare +
    $probabilities.W3 * [decimal]$msW3.PerShare +
    $probabilities.W4 * [decimal]$msW4.PerShare +
    $probabilities.W5 * [decimal]$msW5.PerShare
$morningstarRateEffect = $morningstarRateWeighted - $baseWeighted

# Morningstar generic perpetuity convention sets marginal return on new capital
# to the discount rate. Recompute only each model terminal's reinvestment and cash;
# explicit cash flows, growth, margins, leverage share and r remain unchanged.
function Get-TerminalRonicEffect($Model) {
    $g = [decimal]$Model.Scenario.TerminalGrowth
    if ($g -eq 0) {
        return [pscustomobject]@{ RequiredNetInvestment = [decimal]0; PerShareEffect = [decimal]0 }
    }
    $requiredNetInvestment = [decimal]$Model.TerminalNOPAT * $g / $r
    $changeInNetInvestment = $requiredNetInvestment - [decimal]$Model.TerminalNetInvestment
    $changeInOwnerCash = -([decimal]1 - $L) * $changeInNetInvestment
    $newTerminalOwnerCash = [decimal]$Model.TerminalOwnerCash + $changeInOwnerCash
    $newTerminalValue = $newTerminalOwnerCash / ($r - $g)
    $terminalValueChange = $newTerminalValue - [decimal]$Model.TerminalValue
    $pvChange = $terminalValueChange / [decimal]$Model.Rows[-1].DiscountFactor
    [pscustomobject]@{
        RequiredNetInvestment = $requiredNetInvestment
        PerShareEffect = $pvChange / $shares
    }
}
$ronicW1 = Get-TerminalRonicEffect $models.W1
$ronicW2 = Get-TerminalRonicEffect $models.W2
$ronicW3 = Get-TerminalRonicEffect $models.W3
$ronicWeightedEffect =
    $probabilities.W1 * $ronicW1.PerShareEffect +
    $probabilities.W2 * $ronicW2.PerShareEffect +
    $probabilities.W3 * $ronicW3.PerShareEffect +
    $probabilities.W4 * $ronicW2.PerShareEffect
$ronicWeightedValue = $baseWeighted + $ronicWeightedEffect

Write-Output 'ADNT COMPARE-STAGE CALCULATIONS'
Write-Output ("Smoke test: 7 / 2 = {0}" -f $compareSmoke)
Write-Output ("Calendar: P1={0}+{1}={2} days; P2={3}+{4}={5} days" -f $p1Fy27Days,$p1Fy28Days,$p1Days,$p2Fy28Days,$p2Fy29Days,$p2Days)
Write-Output ''
Write-Output 'CONSENSUS REBASE'
Write-Output ("P1 consensus revenue={0:N6}; NI={1:N6}; EPS={2:N9}" -f $consensusP1.Revenue,$consensusP1.NetIncome,$consensusP1.EPS)
Write-Output ("P1 weighted model revenue={0:N6}; NI={1:N6}; EPS={2:N9}" -f $weightedP1.Revenue,$weightedP1.NetIncome,$weightedP1.EPS)
Write-Output ("P1 W2 revenue={0:N6}; NI={1:N6}; EPS={2:N9}" -f $w2P1.Revenue,$w2P1.NetIncome,$w2P1.EPS)
Write-Output ("P2 consensus revenue={0:N6}; NI={1:N6}; EPS={2:N9}" -f $consensusP2.Revenue,$consensusP2.NetIncome,$consensusP2.EPS)
Write-Output ("P2 weighted model revenue={0:N6}; NI={1:N6}; EPS={2:N9}" -f $weightedP2.Revenue,$weightedP2.NetIncome,$weightedP2.EPS)
Write-Output ("P2 W2 revenue={0:N6}; NI={1:N6}; EPS={2:N9}" -f $w2P2.Revenue,$w2P2.NetIncome,$w2P2.EPS)
Write-Output ''
Write-Output 'GAPS VS W2'
Write-Output ("P1 gap={0:N6}; basis={1:N6}; scale={2:N6}; margin={3:N6}; W2 net margin={4:P6}; check={5:N12}" -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,$gapP1.OutcomeNetMargin,($gapP1.Basis+$gapP1.Scale+$gapP1.Margin-$gapP1.Gap))
Write-Output ("P2 gap={0:N6}; basis={1:N6}; scale={2:N6}; margin={3:N6}; W2 net margin={4:P6}; check={5:N12}" -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,$gapP2.OutcomeNetMargin,($gapP2.Basis+$gapP2.Scale+$gapP2.Margin-$gapP2.Gap))
Write-Output ''
Write-Output 'OUTSIDE-METHOD DIAGNOSTICS'
Write-Output ("Base weighted={0:N9}" -f $baseWeighted)
Write-Output ("Morningstar accessible WACC 9.3% weighted={0:N9}; effect={1:N9}" -f $morningstarRateWeighted,$morningstarRateEffect)
Write-Output ("Terminal RONIC=r: W1 effect={0:N9}; W2 effect={1:N9}; W3 effect={2:N9}; weighted effect={3:N9}; weighted value={4:N9}" -f $ronicW1.PerShareEffect,$ronicW2.PerShareEffect,$ronicW3.PerShareEffect,$ronicWeightedEffect,$ronicWeightedValue)
Write-Output ("Terminal RONIC=r required net investment: W1={0:N6}; W2={1:N6}; W3={2:N6}" -f $ronicW1.RequiredNetInvestment,$ronicW2.RequiredNetInvestment,$ronicW3.RequiredNetInvestment)

if ([math]::Abs([double]($baseWeighted - [decimal]'24.984972751')) -gt 0.000001) { throw 'Base weighted value changed unexpectedly.' }
