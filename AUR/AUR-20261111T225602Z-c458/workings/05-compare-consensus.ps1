# Aurora Innovation (AUR) - Stage 05 Compare
# Consensus rebasing, gap decomposition and outside-method diagnostics.
# Currency: USD millions except EPS and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: the Stage 04 corrected scenario schedules, fixed share convention,
# MarketScreener consensus (retrieved 2026-11-11), and outside method rates.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

[decimal]$shares = D '2211.447857'
[decimal]$q4Days = D '92'
[decimal]$firstQ4Days = D '42'       # Oct. 1 through Nov. 11
[decimal]$remainingQ4Days = D '50'   # Nov. 12 through Dec. 31

# MarketScreener projected income statement, USD millions.  The page supplies
# quarterly data through Q3 2028 and annual 2028; Q4 2028 is the annual residual.
$consensus = [ordered]@{
    Q426 = [pscustomobject]@{ Revenue=D '3.161'; NetIncome=D '-253.8'; EBIT=D '-251.5' }
    Q127 = [pscustomobject]@{ Revenue=D '12.29'; NetIncome=D '-237.4'; EBIT=D '-255.9' }
    Q227 = [pscustomobject]@{ Revenue=D '26.4'; NetIncome=D '-265.8'; EBIT=D '-261' }
    Q327 = [pscustomobject]@{ Revenue=D '47.09'; NetIncome=D '-268.6'; EBIT=D '-262.4' }
    Q427 = [pscustomobject]@{ Revenue=D '70.6'; NetIncome=D '-272.2'; EBIT=D '-276.2' }
    Q128 = [pscustomobject]@{ Revenue=D '100'; NetIncome=D '-217'; EBIT=D '-232' }
    Q228 = [pscustomobject]@{ Revenue=D '122'; NetIncome=D '-200'; EBIT=D '-215' }
    Q328 = [pscustomobject]@{ Revenue=D '197.9'; NetIncome=D '-155'; EBIT=D '-170' }
}
[decimal]$annual2028Revenue = D '803.5'
[decimal]$annual2028NetIncome = D '-772.9'
[decimal]$annual2028EBIT = D '-771.1'
$consensus.Q428 = [pscustomobject]@{
    Revenue = $annual2028Revenue - $consensus.Q128.Revenue - $consensus.Q228.Revenue - $consensus.Q328.Revenue
    NetIncome = $annual2028NetIncome - $consensus.Q128.NetIncome - $consensus.Q228.NetIncome - $consensus.Q328.NetIncome
    EBIT = $annual2028EBIT - $consensus.Q128.EBIT - $consensus.Q228.EBIT - $consensus.Q328.EBIT
}

# Required arithmetic test.
[decimal]$test = (D '2.5') * (D '4') + (D '1.25')
if ($test -ne (D '11.25')) { throw "Decimal arithmetic test failed: $test" }

function Add-WeightedQuarter {
    param([pscustomobject]$Quarter,[decimal]$Weight)
    [pscustomobject]@{
        Revenue = $Quarter.Revenue * $Weight
        NetIncome = $Quarter.NetIncome * $Weight
        EBIT = $Quarter.EBIT * $Weight
    }
}

function Sum-Parts {
    param([object[]]$Parts)
    [decimal]$revenue=0; [decimal]$netIncome=0; [decimal]$ebit=0
    foreach ($part in $Parts) {
        $revenue += $part.Revenue
        $netIncome += $part.NetIncome
        $ebit += $part.EBIT
    }
    [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome; EBIT=$ebit; EPS=$netIncome/$shares }
}

$p1Consensus = Sum-Parts @(
    (Add-WeightedQuarter $consensus.Q426 ($remainingQ4Days/$q4Days)),
    (Add-WeightedQuarter $consensus.Q127 (D '1')),
    (Add-WeightedQuarter $consensus.Q227 (D '1')),
    (Add-WeightedQuarter $consensus.Q327 (D '1')),
    (Add-WeightedQuarter $consensus.Q427 ($firstQ4Days/$q4Days))
)
$p2Consensus = Sum-Parts @(
    (Add-WeightedQuarter $consensus.Q427 ($remainingQ4Days/$q4Days)),
    (Add-WeightedQuarter $consensus.Q128 (D '1')),
    (Add-WeightedQuarter $consensus.Q228 (D '1')),
    (Add-WeightedQuarter $consensus.Q328 (D '1')),
    (Add-WeightedQuarter $consensus.Q428 ($firstQ4Days/$q4Days))
)

function Get-ModelSeries {
    param([int]$Index)
    [decimal]$weightedRevenue=0; [decimal]$weightedNetIncome=0
    $rows = @()
    foreach ($item in $audit) {
        $row = $item.Corrected.Rows[$Index]
        $weightedRevenue += $row.Revenue * $item.Scenario.Probability
        $weightedNetIncome += $row.NetIncome * $item.Scenario.Probability
        $rows += [pscustomobject]@{
            Id=$item.Scenario.Id; Name=$item.Scenario.Name; Probability=$item.Scenario.Probability
            Revenue=$row.Revenue; NetIncome=$row.NetIncome; EPS=$row.NetIncome/$shares
        }
    }
    [pscustomobject]@{
        Weighted=[pscustomobject]@{Revenue=$weightedRevenue;NetIncome=$weightedNetIncome;EPS=$weightedNetIncome/$shares}
        Outcomes=$rows
    }
}

$p1Model = Get-ModelSeries 0
$p2Model = Get-ModelSeries 1

function Get-Gap {
    param([pscustomobject]$Consensus,[pscustomobject]$Outcome)
    [decimal]$gap = $Consensus.NetIncome - $Outcome.NetIncome
    # The model has no interest/other income or tax in periods 1-2.  Consensus
    # basis is therefore its period-aligned Net income less EBIT.
    [decimal]$basis = $Consensus.NetIncome - $Consensus.EBIT
    [decimal]$outcomeNetMargin = $Outcome.NetIncome / $Outcome.Revenue
    [decimal]$scale = ($Consensus.Revenue - $Outcome.Revenue) * $outcomeNetMargin
    [decimal]$margin = $gap - $basis - $scale
    [decimal]$check = $basis + $scale + $margin - $gap
    if ($check -ne 0) { throw "Gap decomposition failed: $check" }
    [pscustomobject]@{ Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; NetMargin=$outcomeNetMargin }
}

$o1p1 = $p1Model.Outcomes | Where-Object Id -eq 'O1'
$o3p1 = $p1Model.Outcomes | Where-Object Id -eq 'O3'
$o1p2 = $p2Model.Outcomes | Where-Object Id -eq 'O1'
$o3p2 = $p2Model.Outcomes | Where-Object Id -eq 'O3'
$gaps = [ordered]@{
    P1O1 = Get-Gap $p1Consensus $o1p1
    P1O3 = Get-Gap $p1Consensus $o3p1
    P2O1 = Get-Gap $p2Consensus $o1p2
    P2O3 = Get-Gap $p2Consensus $o3p2
}

function Get-WeightedValueAtRate {
    param([decimal]$Rate)
    [decimal]$value=0
    foreach ($scenario in $scenarios) {
        $result = Invoke-IndependentAudit $scenario $Rate $shares 0 $true
        $value += $result.PerShare * $scenario.Probability
    }
    $value
}

[decimal]$correctedWeighted = $weightedCorrected
[decimal]$morningstarRate = D '0.125'
[decimal]$fundamentalyticsRate = D '0.119'
[decimal]$atMorningstarRate = Get-WeightedValueAtRate $morningstarRate
[decimal]$atFundamentalyticsRate = Get-WeightedValueAtRate $fundamentalyticsRate
[decimal]$kerrisdaleCurrentShareCeiling = (D '1000') / $shares

[decimal]$probabilityCheck=0
foreach ($scenario in $scenarios) { $probabilityCheck += $scenario.Probability }
if ($probabilityCheck -ne (D '1')) { throw "Probabilities do not sum to one: $probabilityCheck" }

Write-Output ("DECIMAL TEST: {0}" -f $test)
Write-Output ("Q4 2028 RESIDUAL: revenue={0:N3}; net income={1:N3}; EBIT={2:N3}" -f $consensus.Q428.Revenue,$consensus.Q428.NetIncome,$consensus.Q428.EBIT)
Write-Output ''
Write-Output 'CONSENSUS REBASE'
Write-Output ("P1: revenue={0:N6}; net income={1:N6}; EBIT={2:N6}; EPS={3:N6}" -f $p1Consensus.Revenue,$p1Consensus.NetIncome,$p1Consensus.EBIT,$p1Consensus.EPS)
Write-Output ("P2: revenue={0:N6}; net income={1:N6}; EBIT={2:N6}; EPS={3:N6}" -f $p2Consensus.Revenue,$p2Consensus.NetIncome,$p2Consensus.EBIT,$p2Consensus.EPS)
Write-Output ''
Write-Output 'MODEL PERIODS'
foreach ($pair in @(@('P1',$p1Model),@('P2',$p2Model))) {
    $label=$pair[0]; $model=$pair[1]
    Write-Output ("{0} weighted: revenue={1:N6}; net income={2:N6}; EPS={3:N6}" -f $label,$model.Weighted.Revenue,$model.Weighted.NetIncome,$model.Weighted.EPS)
    foreach ($outcome in $model.Outcomes | Where-Object { $_.Id -in @('O1','O3') }) {
        Write-Output ("{0} {1}: revenue={2:N6}; net income={3:N6}; EPS={4:N6}" -f $label,$outcome.Id,$outcome.Revenue,$outcome.NetIncome,$outcome.EPS)
    }
}
Write-Output ''
Write-Output 'GAP DECOMPOSITION: consensus NI less outcome NI = basis + scale + margin'
foreach ($name in $gaps.Keys) {
    $gap=$gaps[$name]
    Write-Output ("{0}: gap={1:N6}; basis={2:N6}; scale={3:N6}; margin={4:N6}; outcome net margin={5:P4}; check={6}" -f $name,$gap.Gap,$gap.Basis,$gap.Scale,$gap.Margin,$gap.NetMargin,($gap.Basis+$gap.Scale+$gap.Margin-$gap.Gap))
}
Write-Output ''
Write-Output 'OUTSIDE METHOD DIAGNOSTICS'
Write-Output ("Corrected weighted={0:N8}" -f $correctedWeighted)
Write-Output ("Morningstar rate only: rate={0:P2}; value={1:N8}; effect={2:N8}" -f $morningstarRate,$atMorningstarRate,($atMorningstarRate-$correctedWeighted))
Write-Output ("Fundamentalytics rate only: rate={0:P2}; value={1:N8}; effect={2:N8}" -f $fundamentalyticsRate,$atFundamentalyticsRate,($atFundamentalyticsRate-$correctedWeighted))
foreach ($item in $audit) {
    $ms = Invoke-IndependentAudit $item.Scenario $morningstarRate $shares 0 $true
    $fund = Invoke-IndependentAudit $item.Scenario $fundamentalyticsRate $shares 0 $true
    Write-Output ("{0} rate effects: Morningstar={1:N8}; Fundamentalytics={2:N8}" -f $item.Scenario.Id,($ms.PerShare-$item.Corrected.PerShare),($fund.PerShare-$item.Corrected.PerShare))
}
Write-Output ('Kerrisdale sub-$1bn ceiling rebased to current shares: per share <{0:N8}; effect vs weighted <{1:N8}' -f $kerrisdaleCurrentShareCeiling,($kerrisdaleCurrentShareCeiling-$correctedWeighted))
Write-Output ('Morningstar June $12 difference={0:N8}; reported post-Q3 $15 difference={1:N8}' -f ((D '12')-$correctedWeighted),((D '15')-$correctedWeighted))
Write-Output ('Simply Wall St Aug-2025 $8.10 difference={0:N8}' -f ((D '8.10')-$correctedWeighted))
Write-Output ("Probability total={0}" -f $probabilityCheck)
