# DraftKings weigh-stage outcome checks.
# Probabilities are subjective judgments based only on the primary evidence described in
# the weigh-stage report. Owner-cash margins use the required policy bridge and assume
# zero net borrowing in the steady-state comparison; financing differences are reported
# separately in the document.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$value) {
    return [math]::Round($value * [decimal]100, 2)
}

# Known arithmetic test.
$test = [decimal]0.23 + [decimal]0.34 + [decimal]0.27 + [decimal]0.13 + [decimal]0.03
if ($test -ne [decimal]1.00) { throw "Arithmetic test failed: $test" }
Write-Output "Arithmetic test probability sum: $test"

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Exchange Flywheel'; Probability=[decimal]0.23;
        P1To2OCFMarginMin=[decimal]-0.02; P1To2OCFMarginMax=[decimal]0.05;
        P3To5OCFMarginMin=[decimal]0.08; P3To5OCFMarginMax=[decimal]0.15;
        P10OCFMarginMin=[decimal]0.15; P10OCFMarginMax=[decimal]0.20
    },
    [pscustomobject]@{
        ID='O2'; Name='Core Harvest'; Probability=[decimal]0.34;
        P1To2OCFMarginMin=[decimal]0.00; P1To2OCFMarginMax=[decimal]0.06;
        P3To5OCFMarginMin=[decimal]0.08; P3To5OCFMarginMax=[decimal]0.13;
        P10OCFMarginMin=[decimal]0.10; P10OCFMarginMax=[decimal]0.15
    },
    [pscustomobject]@{
        ID='O3'; Name='Costly Coexistence'; Probability=[decimal]0.27;
        P1To2OCFMarginMin=[decimal]-0.02; P1To2OCFMarginMax=[decimal]0.04;
        P3To5OCFMarginMin=[decimal]0.03; P3To5OCFMarginMax=[decimal]0.08;
        P10OCFMarginMin=[decimal]0.04; P10OCFMarginMax=[decimal]0.09
    },
    [pscustomobject]@{
        ID='O4'; Name='Platform Erosion'; Probability=[decimal]0.13;
        P1To2OCFMarginMin=[decimal]-0.05; P1To2OCFMarginMax=[decimal]0.02;
        P3To5OCFMarginMin=[decimal]-0.03; P3To5OCFMarginMax=[decimal]0.03;
        P10OCFMarginMin=[decimal]-0.05; P10OCFMarginMax=[decimal]0.03
    },
    [pscustomobject]@{
        ID='O5'; Name='Financial Restructuring'; Probability=[decimal]0.03;
        P1To2OCFMarginMin=[decimal]-1.00; P1To2OCFMarginMax=[decimal]-0.05;
        P3To5OCFMarginMin=[decimal]-1.00; P3To5OCFMarginMax=[decimal]-0.05;
        P10OCFMarginMin=$null; P10OCFMarginMax=$null
    }
)

$sum = [decimal]0
foreach ($outcome in $outcomes) {
    $sum += $outcome.Probability
    if ($outcome.Probability -le 0) { throw "Non-positive probability: $($outcome.ID)" }
    if ($outcome.P1To2OCFMarginMin -gt $outcome.P1To2OCFMarginMax) {
        throw "Invalid period 1-2 margin range: $($outcome.ID)"
    }
    if ($null -ne $outcome.P10OCFMarginMin -and $outcome.P10OCFMarginMin -gt $outcome.P10OCFMarginMax) {
        throw "Invalid period 10 margin range: $($outcome.ID)"
    }
}

$tolerance = [decimal]0.000000001
if ([math]::Abs([double]($sum - [decimal]1)) -gt [double]$tolerance) {
    throw "Probability sum outside tolerance: $sum"
}

Write-Output "`nOutcome probabilities and normalized policy owner-cash margins"
$outcomes | ForEach-Object {
    [pscustomobject]@{
        ID = $_.ID
        Name = $_.Name
        ProbabilityPct = Pct $_.Probability
        P1To2MarginPct = "$(Pct $_.P1To2OCFMarginMin) to $(Pct $_.P1To2OCFMarginMax)"
        P3To5MarginPct = "$(Pct $_.P3To5OCFMarginMin) to $(Pct $_.P3To5OCFMarginMax)"
        P10MarginPct = if ($null -eq $_.P10OCFMarginMin) { 'N/A after restructuring' } else { "$(Pct $_.P10OCFMarginMin) to $(Pct $_.P10OCFMarginMax)" }
    }
} | Format-Table -AutoSize

Write-Output "Probability sum: $sum"
Write-Output "Difference from 1.0: $($sum - [decimal]1)"

# Reproduce the research-stage baseline against which these economics are sized.
$ttmRevenue = [decimal]6407567
$ttmOwnerCashReported = [decimal]258946
$ttmOwnerCashBeforeNetBorrowingAndWCRelease = [decimal]-291699
$fy2025OwnerCashBeforeNetBorrowing = [decimal]3710 + [decimal]275488 - [decimal]146506 - [decimal]-58064 - [decimal]7956
Write-Output "`nBaseline margin checks"
Write-Output "Reported TTM owner-cash margin: $(Pct ($ttmOwnerCashReported / $ttmRevenue))%"
Write-Output "TTM owner-cash margin before net borrowing and WC release: $(Pct ($ttmOwnerCashBeforeNetBorrowingAndWCRelease / $ttmRevenue))%"
Write-Output "FY2025 owner cash before net borrowing: $fy2025OwnerCashBeforeNetBorrowing"
Write-Output "FY2025 owner-cash margin before net borrowing: $(Pct ($fy2025OwnerCashBeforeNetBorrowing / [decimal]6054525))%"
