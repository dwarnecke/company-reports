Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Re-run the Refute-stage model from its stated drivers. Dot-sourcing preserves
# the period schedules and intermediate variants while suppressing its report.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

function Assert-Close {
    param(
        [Parameter(Mandatory = $true)][string]$Label,
        [Parameter(Mandatory = $true)][decimal]$Actual,
        [Parameter(Mandatory = $true)][decimal]$Expected,
        [decimal]$Tolerance = [decimal]'0.000000001'
    )
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) {
        throw "${Label}: actual=$Actual expected=$Expected tolerance=$Tolerance"
    }
}

function Round-Cents {
    param([Parameter(Mandatory = $true)][decimal]$Value)
    return [decimal]::Round($Value, 2, [System.MidpointRounding]::AwayFromZero)
}

$expectedExact = [ordered]@{
    O1 = [decimal]'20.521053050'
    O2 = [decimal]'14.092254457'
    O3 = [decimal]'2.052339375'
    O4 = [decimal]'0'
    O5 = [decimal]'0'
}

$expectedUnflooredO4 = [decimal]'-3.244821365'
$probabilities = [ordered]@{
    O1 = [decimal]'0.23'
    O2 = [decimal]'0.39'
    O3 = [decimal]'0.24'
    O4 = [decimal]'0.11'
    O5 = [decimal]'0.03'
}
$names = [ordered]@{
    O1 = 'Capital-light network'
    O2 = 'Deposit-bank expansion'
    O3 = 'Checkout commoditization'
    O4 = 'Credit retrenchment'
    O5 = 'Resolution event'
}

Assert-Close 'Equity hurdle r' $r ([decimal]'0.0951') 0
Assert-Close 'Diluted shares' $shares ([decimal]'449.226682') 0
Assert-Close 'Excess assets' $excessAssets ([decimal]'0') 0

# Recompute every outcome changed in Refute. Compare changed no outcome value.
$reviewResults = [ordered]@{}
foreach ($id in @('O1', 'O2', 'O3', 'O4')) {
    $outcome = $outcomes | Where-Object { $_.Id -eq $id }
    $result = Invoke-RecomputedModel -Outcome $outcome -Leverage $correctL -ExactTerminal $true
    $reviewResults[$id] = $result
    Assert-Close "$id per-share value" ([decimal]$result.PerShare) $expectedExact[$id]
    Assert-Close "$id operating balance" ([decimal]$result.MaxBalanceError) ([decimal]'0') ([decimal]'0.000000000000000001')

    # Independently reconstruct period 1 from the remaining 49/92 of Q4 2026
    # and the elapsed 2027 fractions used at the valuation date.
    [decimal]$reviewFy27Gmv = $fy26GmvGuideMid * ([decimal]1 + [decimal]$outcome.Fy27GmvGrowth)
    [decimal]$reviewFy27Revenue = $reviewFy27Gmv * [decimal]$outcome.Fy27TakeRate
    [decimal]$reviewP1Revenue = $futureQ4Fraction * $q4Revenue + $fy27RevenueElapsedFraction * $reviewFy27Revenue
    Assert-Close "$id period-1 timing and revenue" ([decimal]$result.Rows[0].Revenue) $reviewP1Revenue

    $periodIndex = 0
    foreach ($row in $result.Rows) {
        $periodIndex++
        $bridge = [decimal]$row.CommonNi + [decimal]$row.Da - [decimal]$row.Capex - [decimal]$row.Wc - [decimal]$row.Other + [decimal]$row.NetBorrow
        Assert-Close "$id P$periodIndex owner-cash bridge" $bridge ([decimal]$row.OwnerCash)
        [decimal]$periodDiscountFactor = 1
        1..$periodIndex | ForEach-Object { $periodDiscountFactor *= ([decimal]1 + $r) }
        Assert-Close "$id P$periodIndex present value" ([decimal]$row.Pv) ([decimal]$row.OwnerCash / $periodDiscountFactor)
        $expectedDate = ([datetime]'2026-11-12').AddYears($periodIndex).ToString('yyyy-MM-dd')
        if ($expectedDate -ne ("{0:0000}-11-12" -f (2026 + $periodIndex))) { throw "$id P$periodIndex date failed" }
    }

    $sumExplicit = [decimal]0
    foreach ($row in $result.Rows) { $sumExplicit += [decimal]$row.PV }
    Assert-Close "$id explicit PV total" $sumExplicit ([decimal]$result.PvExplicit)
    Assert-Close "$id total equity PV" ([decimal]$result.PvExplicit + [decimal]$result.PvTerminal) ([decimal]$result.Unfloored)

    # Independently rebuild the first terminal receipt and its value from the
    # terminal ratios, period-10 closing debt, and corrected financing share.
    $last = $result.Rows[-1]
    [decimal]$terminalRevenueCheck = [decimal]$last.Revenue * ([decimal]1 + [decimal]$outcome.TerminalGrowth)
    [decimal]$terminalPreInterest = $terminalRevenueCheck * [decimal]$outcome.PreInterestAdjustedMargin[9]
    [decimal]$terminalInterestCheck = [decimal]$last.Debt * [decimal]$outcome.GeneralDebtRate[9]
    [decimal]$terminalDaCheck = $terminalRevenueCheck * [decimal]$outcome.DaPct[9]
    [decimal]$terminalCapexCheck = $terminalRevenueCheck * [decimal]$outcome.CapexPct[9]
    [decimal]$terminalSbcCheck = $terminalRevenueCheck * [decimal]$outcome.SbcPct[9]
    [decimal]$terminalRestructuringCheck = $terminalRevenueCheck * [decimal]$outcome.RestructuringPct[9]
    [decimal]$terminalOperatingProfitCheck = $terminalPreInterest - $terminalInterestCheck - $terminalDaCheck - $terminalSbcCheck - $terminalRestructuringCheck
    [decimal]$terminalTaxCheck = if ($terminalOperatingProfitCheck -gt 0) { $terminalOperatingProfitCheck * [decimal]$outcome.TaxRate[9] } else { 0 }
    [decimal]$terminalCommonNiCheck = $terminalOperatingProfitCheck - $terminalTaxCheck - $terminalRevenueCheck * [decimal]$outcome.NciPct[9]
    [decimal]$terminalWcCheck = $terminalRevenueCheck * [decimal]$outcome.WcPct[9]
    [decimal]$terminalOtherCheck = $terminalRevenueCheck * [decimal]$outcome.NetOtherPct[9]
    [decimal]$terminalNetInvestmentCheck = $terminalCapexCheck - $terminalDaCheck + $terminalWcCheck + $terminalOtherCheck
    [decimal]$terminalNetBorrowCheck = $correctL * $terminalNetInvestmentCheck
    [decimal]$terminalOwnerCashCheck = $terminalCommonNiCheck + $terminalDaCheck - $terminalCapexCheck - $terminalWcCheck - $terminalOtherCheck + $terminalNetBorrowCheck
    [decimal]$terminalValueCheck = $terminalOwnerCashCheck / ($r - [decimal]$outcome.TerminalGrowth)
    [decimal]$df10Check = 1
    1..10 | ForEach-Object { $df10Check *= ([decimal]1 + $r) }
    Assert-Close "$id terminal revenue" ([decimal]$result.TerminalRevenue) $terminalRevenueCheck
    Assert-Close "$id terminal net investment" ([decimal]$result.TerminalNetInvestment) $terminalNetInvestmentCheck
    Assert-Close "$id terminal net borrowing" ([decimal]$result.TerminalNetBorrow) $terminalNetBorrowCheck
    Assert-Close "$id terminal owner cash" ([decimal]$result.TerminalOwnerCash) $terminalOwnerCashCheck
    Assert-Close "$id terminal present value" ([decimal]$result.PvTerminal) ($terminalValueCheck / $df10Check)
}
Assert-Close 'O4 unfloored value' ([decimal]$reviewResults.O4.Unfloored / $shares) $expectedUnflooredO4

# Recheck the baseline that Refute touched and the corrected leverage ratio.
Assert-Close 'TTM revenue' (Get-Ttm $ttmInputs.Revenue) ([decimal]'4039') 0
Assert-Close 'TTM common net income' (Get-Ttm $ttmInputs.CommonNetIncome) ([decimal]'-142') 0
Assert-Close 'TTM D&A' (Get-Ttm $ttmInputs.DaAndImpairments) ([decimal]'92') 0
Assert-Close 'TTM capex' (Get-Ttm $ttmInputs.Capex) ([decimal]'32') 0
Assert-Close 'TTM working-capital investment' (Get-Ttm $ttmInputs.WorkingCapitalInvestment) ([decimal]'325') 0
Assert-Close 'TTM SBC' (Get-Ttm $ttmInputs.Sbc) ([decimal]'139') 0
$reviewL = [decimal]735 / ([decimal]735 + [decimal]2441 + [decimal]225)
Assert-Close 'Corrected financing share L' ([decimal]$correctL) $reviewL

# Reproduce the two applied Refute effects from the three separately rerun model variants.
$expectedR1 = [ordered]@{
    O1 = [decimal]'-0.088731792'
    O2 = [decimal]'-0.111478791'
    O3 = [decimal]'-0.024687271'
}
$expectedR2 = [ordered]@{
    O1 = [decimal]'-0.020097072'
    O2 = [decimal]'-0.030872811'
    O3 = [decimal]'0.002884812'
}
foreach ($id in @('O1', 'O2', 'O3')) {
    Assert-Close "R1 $id effect" ([decimal]$r1[$id].PerShare - [decimal]$modeled[$id].PerShare) $expectedR1[$id]
    Assert-Close "R2 $id effect" ([decimal]$corrected[$id].PerShare - [decimal]$r1[$id].PerShare) $expectedR2[$id]
}
Assert-Close 'R1 O4 unfloored effect' (([decimal]$r1.O4.Unfloored - [decimal]$modeled.O4.Unfloored) / $shares) ([decimal]'-0.0091474321852762699071783748')
Assert-Close 'R2 O4 unfloored effect' (([decimal]$corrected.O4.Unfloored - [decimal]$r1.O4.Unfloored) / $shares) ([decimal]'-0.0037033923251300128179972729')
Assert-Close 'R1 weighted effect' ([decimal]$weightedR1 - [decimal]$weightedModeled) ([decimal]'-0.069809986')
Assert-Close 'R2 weighted effect' ([decimal]$weightedCorrected - [decimal]$weightedR1) ([decimal]'-0.015970368')

# Reproduce the diagnostic return on new capital after the R3 formula repair.
$expectedRonc = [ordered]@{
    O1 = [decimal]'0.12340909'
    O2 = [decimal]'0.08196429'
    O3 = [decimal]'0.07851563'
    O4 = [decimal]'0.01789773'
}
foreach ($id in @('O1', 'O2', 'O3', 'O4')) {
    Assert-Close "R3 $id return on new capital" ([decimal]$corrected[$id].ImpliedRonc) $expectedRonc[$id] ([decimal]'0.00000001')
}

# Final table, probability and weighted-value checks.
$probabilityTotal = [decimal]0
foreach ($id in $probabilities.Keys) { $probabilityTotal += $probabilities[$id] }
Assert-Close 'Probability total' $probabilityTotal ([decimal]'1') ([decimal]'0.000000001')

$weightedExact = [decimal]0
foreach ($id in $probabilities.Keys) {
    $weightedExact += $probabilities[$id] * $expectedExact[$id]
}
Assert-Close 'Exact weighted fair value' $weightedExact ([decimal]'10.708382890')
Assert-Close 'Rounded weighted fair value' (Round-Cents $weightedExact) ([decimal]'10.71') 0

# Every value-changing outcome is recorded in both applied Refute change-log rows.
$refuteDocument = Get-Content (Join-Path $PSScriptRoot '..\04-refute.md') -Raw
foreach ($finding in @('R1', 'R2')) {
    foreach ($id in @('O1', 'O2', 'O3', 'O4')) {
        if ($refuteDocument -notmatch [regex]::Escape("| $finding | $id |")) {
            throw "Missing change-log entry for $finding/$id"
        }
    }
}
$compareDocument = Get-Content (Join-Path $PSScriptRoot '..\05-compare.md') -Raw
if ($compareDocument -notmatch [regex]::Escape('| C1 |')) {
    throw 'Missing Compare change-log entry for C1'
}

# Reproduce Compare's disclosed, unapplied one-point probability diagnostic.
$onePointDiagnostic = [decimal]'0.01' * ($expectedExact.O1 - $expectedExact.O3)
Assert-Close 'C1 one-point O3-to-O1 diagnostic' $onePointDiagnostic ([decimal]'0.18468713675')

# Parse and validate the exact final JSON payload before it is emitted by the report.
$jsonText = @'
[
  {"name": "Capital-light network", "probability": 0.23, "fair_value": 20.52},
  {"name": "Deposit-bank expansion", "probability": 0.39, "fair_value": 14.09},
  {"name": "Checkout commoditization", "probability": 0.24, "fair_value": 2.05},
  {"name": "Credit retrenchment", "probability": 0.11, "fair_value": 0.00},
  {"name": "Resolution event", "probability": 0.03, "fair_value": 0.00}
]
'@
$jsonOutcomes = ConvertFrom-Json -InputObject $jsonText
if ($jsonOutcomes.Count -ne 5) { throw "JSON outcome count=$($jsonOutcomes.Count), expected=5" }
for ($i = 0; $i -lt $jsonOutcomes.Count; $i++) {
    $id = @('O1', 'O2', 'O3', 'O4', 'O5')[$i]
    $properties = @($jsonOutcomes[$i].PSObject.Properties.Name)
    if (($properties -join ',') -ne 'name,probability,fair_value') {
        throw "JSON $id fields=$($properties -join ','), expected=name,probability,fair_value"
    }
    if ($jsonOutcomes[$i].name -ne $names[$id]) { throw "JSON $id name mismatch" }
    Assert-Close "JSON $id probability" ([decimal]$jsonOutcomes[$i].probability) $probabilities[$id] 0
    Assert-Close "JSON $id fair value" ([decimal]$jsonOutcomes[$i].fair_value) (Round-Cents $expectedExact[$id]) 0
}

Write-Output 'REVIEW AUDIT: PASS'
Write-Output ("Probability total: {0:N9}" -f $probabilityTotal)
Write-Output ("Weighted value, exact: {0:N9}" -f $weightedExact)
Write-Output ("Weighted value, cents: {0:N2}" -f (Round-Cents $weightedExact))
Write-Output ("Corrected L: {0:N12}" -f $correctL)
Write-Output ("C1 one-point diagnostic: {0:N11}" -f $onePointDiagnostic)
Write-Output ''

foreach ($id in @('O1', 'O2', 'O3', 'O4')) {
    $result = $reviewResults[$id]
    Write-Output ("{0} {1}" -f $id, $names[$id])
    Write-Output 'P|End date|Revenue|Common NI|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Owner cash|PV'
    foreach ($row in $result.Rows) {
        $endDate = ([datetime]'2026-11-12').AddYears([int]$row.Period).ToString('yyyy-MM-dd')
        Write-Output ("{0}|{1}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}|{8:N6}|{9:N6}|{10:N6}" -f $row.Period, $endDate, $row.Revenue, $row.CommonNi, $row.Da, $row.Capex, $row.Wc, $row.Other, $row.NetBorrow, $row.OwnerCash, $row.Pv)
    }
    Write-Output ("Terminal|Revenue {0:N6}|NOPAT {1:N6}|Net investment {2:N6}|Net borrowing {3:N6}|Owner cash {4:N6}" -f $result.TerminalRevenue, $result.TerminalNopat, $result.TerminalNetInvestment, $result.TerminalNetBorrow, $result.TerminalOwnerCash)
    Write-Output ("PV explicit {0:N6}|PV terminal {1:N6}|Unfloored equity {2:N6}|Unfloored/share {3:N9}|Reported/share {4:N9}" -f $result.PvExplicit, $result.PvTerminal, $result.Unfloored, ([decimal]$result.Unfloored / $shares), $result.PerShare)
    Write-Output ''
}
