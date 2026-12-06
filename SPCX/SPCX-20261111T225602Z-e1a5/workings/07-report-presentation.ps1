$ErrorActionPreference = 'Stop'

# SPCX report-stage presentation arithmetic.
# Inputs below are copied from the final review and refute records.
# Units are USD billions except per-share values and ratios.

$control = [decimal]10 / [decimal]4
if ($control -ne [decimal]2.5) { throw 'Decimal arithmetic control failed.' }

$shares = [decimal]14.114063709
$excessAssets = [decimal]49.101
$r = [decimal]0.0939
$g = [decimal]0.035

$outcomes = @(
    [pscustomobject]@{ Name='Integrated flywheel'; Probability=[decimal]0.28; PvFlows=[decimal]429.09012082; PvTerminal=[decimal]715.56361137; FairValue=[decimal]84.57909478; TerminalOperatingIncome=[decimal]169.533; TerminalNetInvestment=[decimal]34.036 },
    [pscustomobject]@{ Name='Compute pivot'; Probability=[decimal]0.17; PvFlows=[decimal]263.58131134; PvTerminal=[decimal]382.13363767; FairValue=[decimal]49.22862496; TerminalOperatingIncome=[decimal]97.497; TerminalNetInvestment=[decimal]23.214 },
    [pscustomobject]@{ Name='Connectivity anchor'; Probability=[decimal]0.30; PvFlows=[decimal]82.53437371; PvTerminal=[decimal]156.65420424; FairValue=[decimal]20.42569623; TerminalOperatingIncome=[decimal]38.7504; TerminalNetInvestment=[decimal]6.9138 },
    [pscustomobject]@{ Name='Capital overbuild'; Probability=[decimal]0.20; PvFlows=[decimal]-88.27656756; PvTerminal=[decimal]-17.53259136; FairValue=[decimal]0; TerminalOperatingIncome=[decimal]11.592; TerminalNetInvestment=[decimal]9.2115 },
    [pscustomobject]@{ Name='Balance-sheet break'; Probability=[decimal]0.05; PvFlows=[decimal]-138.55424662; PvTerminal=[decimal]0; FairValue=[decimal]0; TerminalOperatingIncome=[decimal]0; TerminalNetInvestment=[decimal]0 }
)

$probabilitySum = [decimal]0
$weightedValue = [decimal]0
Write-Output 'VALUATION BRIDGE'
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.FairValue
    $unflooredEquity = $outcome.PvFlows + $outcome.PvTerminal + $excessAssets
    $unflooredPerShare = $unflooredEquity / $shares
    Write-Output ('{0}|equity={1:N8}|unfloored/share={2:N8}|value={3:N8}' -f $outcome.Name,$unflooredEquity,$unflooredPerShare,$outcome.FairValue)
}
Write-Output ('CHECK|probability={0}|weighted={1:N8}' -f $probabilitySum,$weightedValue)

Write-Output 'TERMINAL ECONOMICS'
foreach ($outcome in $outcomes | Select-Object -First 4) {
    $nopat = $outcome.TerminalOperatingIncome * ([decimal]1 - [decimal]0.21)
    $reinvestmentRate = $outcome.TerminalNetInvestment / $nopat
    $returnOnNewCapital = $g / $reinvestmentRate
    Write-Output ('{0}|NOPAT={1:N8}|net investment={2:N8}|reinvestment={3:P8}|return={4:P8}|spread to r={5:P8}' -f $outcome.Name,$nopat,$outcome.TerminalNetInvestment,$reinvestmentRate,$returnOnNewCapital,($returnOnNewCapital-$r))
}

$quote = [decimal]139.75
$topOutcome = [decimal]84.58
Write-Output ('QUOTE|close={0:N2}|above top outcome={1:N2}|premium to top={2:P2}' -f $quote,($quote-$topOutcome),($quote/$topOutcome-[decimal]1))

