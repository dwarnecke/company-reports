$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META stage-6 final review. USD billions except shares (billions) and
# per-share values. Inputs are the final printed table and the two applied
# refute findings; all arithmetic is System.Decimal.
[decimal]$ReviewRate = 0.0932
[decimal]$ReviewShares = 2.642
[decimal]$FailureProbability = 0.01
[decimal]$FailureValue = 0.00
$FinalTable = @(
    [pscustomobject]@{Id='O1';Name='AI Reinforcement';Probability=[decimal]'0.35';FairValue=[decimal]'698.03'},
    [pscustomobject]@{Id='O2';Name='Capacity Glut';Probability=[decimal]'0.30';FairValue=[decimal]'342.32'},
    [pscustomobject]@{Id='O3';Name='Regulated Utility';Probability=[decimal]'0.20';FairValue=[decimal]'285.12'},
    [pscustomobject]@{Id='O4';Name='Platform Displacement';Probability=[decimal]'0.10';FairValue=[decimal]'100.80'},
    [pscustomobject]@{Id='O5';Name='Capital Reset';Probability=[decimal]'0.04';FairValue=[decimal]'346.77'},
    [pscustomobject]@{Id='O6';Name='Funding Failure';Probability=[decimal]'0.01';FairValue=[decimal]'0.00'}
)

function Review-AssertClose {
    param([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label)
    [decimal]$Difference = $Actual - $Expected
    if ($Difference -lt 0) { $Difference = -$Difference }
    if ($Difference -gt $Tolerance) { throw "$Label actual=$Actual expected=$Expected" }
}
function Review-AssertTrue {
    param([bool]$Condition,[string]$Label)
    if (-not $Condition) { throw $Label }
}

# Known check required by policy: 100 discounted twice at 10%, with the
# discount factor built by repeated division rather than [math]::Pow.
[decimal]$KnownDiscountFactor = 1
$KnownDiscountFactor /= [decimal]'1.10'
$KnownDiscountFactor /= [decimal]'1.10'
[decimal]$KnownPresentValue = 100 * $KnownDiscountFactor
Review-AssertClose $KnownPresentValue ([decimal]'82.64462809917355371900826446') ([decimal]'0.00000000000000000000000001') 'known PV'

# Load the independently rebuilt ten-period schedules and stated drivers from
# stage 4. Its own output is suppressed; all relevant checks print below.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null
Review-AssertClose $r $ReviewRate ([decimal]'0.00000000000000000000000001') 'discount rate copied to final table'
Review-AssertClose $Shares $ReviewShares ([decimal]'0.00000000000000000000000001') 'share count copied to final table'

# Re-derive R1 and R2 directly from the offering terms recorded in stage 4.
[decimal]$ReviewPreferredSharesMillions = [decimal]'287.5' / 20
[decimal]$ReviewFirstDividend = ($ReviewPreferredSharesMillions * [decimal]'19.1389') / 1000
[decimal]$ReviewQuarterDividend = ($ReviewPreferredSharesMillions * [decimal]'16.25') / 1000
[decimal[]]$ReviewDividends = @(
    ($ReviewFirstDividend + (3 * $ReviewQuarterDividend))
    (4 * $ReviewQuarterDividend)
    (3 * $ReviewQuarterDividend)
)
[decimal]$ReviewDividendPv = 0
[decimal]$ReviewDividendDf = 1
foreach ($ReviewDividend in $ReviewDividends) {
    $ReviewDividendDf /= (1 + $ReviewRate)
    $ReviewDividendPv += $ReviewDividend * $ReviewDividendDf
}
[decimal]$ReviewR1PerShare = -$ReviewDividendPv / $ReviewShares
[decimal]$ReviewCorrectProceeds = (([decimal]'287.5' * [decimal]'49.8335') / 1000) - [decimal]'0.004'
[decimal]$ReviewR2PerShare = ($ReviewCorrectProceeds - [decimal]'14.369') / $ReviewShares
[decimal]$ReviewCorrectionPerShare = $ReviewR1PerShare + $ReviewR2PerShare

Review-AssertClose $ReviewCorrectProceeds $CorrectPreferredNetProceeds ([decimal]'0.00000000000000000000000001') 'R2 proceeds'
Review-AssertClose ($ReviewDividends[0]+$ReviewDividends[1]+$ReviewDividends[2]) ([decimal]'2.6110591875') ([decimal]'0.0000000001') 'R1 dividends'

[decimal]$ProbabilitySum = 0
[decimal]$WeightedPrinted = 0
foreach ($Outcome in $FinalTable) {
    Review-AssertTrue (-not [string]::IsNullOrWhiteSpace($Outcome.Id)) 'outcome ID missing'
    Review-AssertTrue (-not [string]::IsNullOrWhiteSpace($Outcome.Name)) 'outcome name missing'
    Review-AssertTrue ($Outcome.Probability -ge 0) ($Outcome.Id + ' negative probability')
    Review-AssertTrue ($Outcome.FairValue -ge 0) ($Outcome.Id + ' negative fair value')
    $ProbabilitySum += $Outcome.Probability
    $WeightedPrinted += $Outcome.Probability * $Outcome.FairValue
    if ($Outcome.Probability -ge [decimal]'0.10') {
        Review-AssertClose (($Outcome.Probability * 100) % 5) 0 ([decimal]'0.000000001') ($Outcome.Id + ' probability step')
    } else {
        Review-AssertClose (($Outcome.Probability * 100) % 1) 0 ([decimal]'0.000000001') ($Outcome.Id + ' probability precision')
    }
}
Review-AssertClose $ProbabilitySum 1 ([decimal]'0.000000001') 'probability sum'

[decimal]$WeightedRecomputed = 0
foreach ($C in $Cases) {
    $TableRow = $FinalTable | Where-Object { $_.Id -eq $C.Id }
    Review-AssertTrue ($null -ne $TableRow) ($C.Id + ' absent from final table')

    $Old = Value-Case $C $ReviewRate $false
    $New = Value-Case $C $ReviewRate $true
    Review-AssertClose ($New.PerShare - $Old.PerShare) $ReviewCorrectionPerShare ([decimal]'0.00000000000000000001') ($C.Id + ' R1+R2 correction')
    Review-AssertClose $New.PerShare $TableRow.FairValue ([decimal]'0.005') ($C.Id + ' rounded final value')

    foreach ($ScheduleRow in $New.Rows) {
        Review-AssertClose $ScheduleRow.Balance 0 ([decimal]'0.00000000000000000000000001') ($C.Id + ' P' + $ScheduleRow.P + ' balance')
    }
    [decimal]$ExpectedTerminalR = if ($C.Moat) { $C.R } else { $ReviewRate }
    [decimal]$ExpectedTerminalInvestment = ([decimal]'0.035' / $ExpectedTerminalR) * $New.P11Nopat
    Review-AssertClose $New.P11NetInvest $ExpectedTerminalInvestment ([decimal]'0.00000000000000000001') ($C.Id + ' terminal reinvestment')

    [decimal]$SchedulePv = 0
    foreach ($ScheduleRow in $New.Rows) { $SchedulePv += $ScheduleRow.Pv }
    Review-AssertClose $New.Pv $SchedulePv ([decimal]'0.00000000000000000001') ($C.Id + ' period PV sum')
    Review-AssertClose $New.Equity ($New.Pv + $New.PvTv + $CorrectExcessAssets) ([decimal]'0.00000000000000000001') ($C.Id + ' equity bridge')
    Review-AssertClose $New.PerShare ($New.Equity / $ReviewShares) ([decimal]'0.00000000000000000001') ($C.Id + ' per-share division')

    $WeightedRecomputed += $C.P * $New.PerShare
    Write-Output ($C.Id + ' recomputed=' + $New.PerShare.ToString('0.000000') + '; printed=' + $TableRow.FairValue.ToString('0.00') + '; old=' + $Old.PerShare.ToString('0.000000') + '; correction=' + ($New.PerShare-$Old.PerShare).ToString('0.000000') + '; PV1-10=' + $New.Pv.ToString('0.000') + '; PVterminal=' + $New.PvTv.ToString('0.000') + '; excess=' + $CorrectExcessAssets.ToString('0.000') + '; equity=' + $New.Equity.ToString('0.000'))
}
$WeightedRecomputed += $FailureProbability * $FailureValue
Review-AssertClose (($FinalTable | Where-Object {$_.Id -eq 'O6'}).Probability) $FailureProbability ([decimal]'0.000000001') 'O6 probability'
Review-AssertClose (($FinalTable | Where-Object {$_.Id -eq 'O6'}).FairValue) $FailureValue ([decimal]'0.000000001') 'O6 value'

# Check that the JSON representation parses, contains exactly the required
# three fields per row, and repeats the printed table values.
$JsonRows = @()
foreach ($Outcome in $FinalTable) {
    $JsonRows += [pscustomobject][ordered]@{name=$Outcome.Name;probability=$Outcome.Probability;fair_value=$Outcome.FairValue}
}
$JsonText = ConvertTo-Json -InputObject $JsonRows -Compress
$ParsedJson = ConvertFrom-Json -InputObject $JsonText
Review-AssertTrue ($ParsedJson.Count -eq $FinalTable.Count) 'JSON row count'
for ($Index=0; $Index -lt $FinalTable.Count; $Index++) {
    $PropertyNames = @($ParsedJson[$Index].PSObject.Properties.Name)
    Review-AssertTrue ($PropertyNames.Count -eq 3) ('JSON field count row ' + $Index)
    Review-AssertTrue (($PropertyNames -join ',') -eq 'name,probability,fair_value') ('JSON fields row ' + $Index)
    Review-AssertTrue ($ParsedJson[$Index].name -eq $FinalTable[$Index].Name) ('JSON name row ' + $Index)
    Review-AssertClose ([decimal]$ParsedJson[$Index].probability) $FinalTable[$Index].Probability ([decimal]'0.000000001') ('JSON probability row ' + $Index)
    Review-AssertClose ([decimal]$ParsedJson[$Index].fair_value) $FinalTable[$Index].FairValue ([decimal]'0.000000001') ('JSON fair value row ' + $Index)
}

Write-Output ('known_PV=' + $KnownPresentValue.ToString('0.000000000000'))
Write-Output ('probability_sum=' + $ProbabilitySum.ToString('0.0000000000') + '; weighted_from_printed=' + $WeightedPrinted.ToString('0.0000') + '; weighted_rounded=' + $WeightedPrinted.ToString('0.00'))
Write-Output ('weighted_from_unrounded_recomputations=' + $WeightedRecomputed.ToString('0.000000'))
Write-Output ('R1 dividend_PV/per_share=' + $ReviewDividendPv.ToString('0.000000') + '/' + $ReviewR1PerShare.ToString('0.000000') + '; R2 proceeds/per_share=' + $ReviewCorrectProceeds.ToString('0.000000') + '/' + $ReviewR2PerShare.ToString('0.000000'))
Write-Output ('json=' + $JsonText)
