$ErrorActionPreference = 'Stop'

# Compare-stage calculations. Monetary values are USD billions unless stated.
# Consensus inputs: Simply Wall St/S&P Global table updated 2026-11-09.
# Reported inputs: Moderna Q3 2026 Form 10-Q.

$known = [decimal]1.10 * [decimal]1.10
if ($known -ne [decimal]1.21) { throw 'Decimal arithmetic test failed' }

# Load the refute-stage corrected model without reusing its printed output.
$auditOutput = . "$PSScriptRoot\04-refute-recompute.ps1"
Remove-Variable auditOutput

$shares = [decimal]428.620975

# Fiscal-year consensus, updated after the Q3 release.
$fy2026Revenue = [decimal]2.444
$fy2026NetIncome = [decimal]-3.146
$fy2027Revenue = [decimal]2.597
$fy2027NetIncome = [decimal]-1.717
$fy2028Revenue = [decimal]3.585
$fy2028NetIncome = [decimal]-0.984

# Reported nine months through 2026-09-30.
$nineMonthRevenue = [decimal]1.847
$nineMonthNetIncome = [decimal]-1.963
$q4Revenue = $fy2026Revenue - $nineMonthRevenue
$q4NetIncome = $fy2026NetIncome - $nineMonthNetIncome

# Period 1 starts 2026-11-09. The unreported Q4 stub is allocated evenly over
# the 92-day quarter: 52 days from 2026-11-10 through 2026-12-31 remain.
$q4FutureDays = [decimal]52
$q4Days = [decimal]92
$fy2027P1Days = [decimal]313
$fy2027Days = [decimal]365
$fy2027P2Days = [decimal]52
$fy2028P2Days = [decimal]314
$fy2028Days = [decimal]366

$consensusP1Revenue = $q4Revenue*$q4FutureDays/$q4Days + $fy2027Revenue*$fy2027P1Days/$fy2027Days
$consensusP1NetIncome = $q4NetIncome*$q4FutureDays/$q4Days + $fy2027NetIncome*$fy2027P1Days/$fy2027Days
$consensusP2Revenue = $fy2027Revenue*$fy2027P2Days/$fy2027Days + $fy2028Revenue*$fy2028P2Days/$fy2028Days
$consensusP2NetIncome = $fy2027NetIncome*$fy2027P2Days/$fy2027Days + $fy2028NetIncome*$fy2028P2Days/$fy2028Days

function Get-WeightedRow([int]$Index) {
    [decimal]$revenue = 0
    [decimal]$netIncome = 0
    foreach ($driver in $DriverInputs) {
        $row = $fullyCorrected.Results[$driver.Id].Rows[$Index]
        $revenue += $driver.Probability*$row.Revenue
        $netIncome += $driver.Probability*$row.NetIncome
    }
    [pscustomobject]@{Revenue=$revenue;NetIncome=$netIncome;EPS=$netIncome*[decimal]1000/$shares}
}

$weightedP1 = Get-WeightedRow 0
$weightedP2 = Get-WeightedRow 1
$o2p1 = $fullyCorrected.Results['O2'].Rows[0]
$o2p2 = $fullyCorrected.Results['O2'].Rows[1]

# Gap convention: outside consensus minus O2. Consensus GAAP includes interest
# income. The owner-cash model removes investment income because the related
# excess assets are added separately. Q3 interest income of $62m is annualized.
$investmentIncomeBasis = [decimal]0.062 * [decimal]4
function Get-Gap([decimal]$ConsensusRevenue,[decimal]$ConsensusNetIncome,[object]$OutcomeRow) {
    $gap = $ConsensusNetIncome - $OutcomeRow.NetIncome
    $margin = $OutcomeRow.NetIncome/$OutcomeRow.Revenue
    $scale = ($ConsensusRevenue-$OutcomeRow.Revenue)*$margin
    $residualMargin = $gap-$investmentIncomeBasis-$scale
    [pscustomobject]@{Gap=$gap;Basis=$investmentIncomeBasis;Scale=$scale;Margin=$residualMargin}
}
$gap1 = Get-Gap $consensusP1Revenue $consensusP1NetIncome $o2p1
$gap2 = Get-Gap $consensusP2Revenue $consensusP2NetIncome $o2p2

# One-convention-at-a-time diagnostics. SensitivityBaseRate holds terminal
# return on new capital at the corrected model's 9.29%, isolating discount rate.
$rate105 = Invoke-Case -Name 'Outside rate 10.5%' -Rate ([decimal]0.105) -Shares $CorrectedShares -RefinanceConvertible $false -CashSettleConvertible $true -FadeCapex $true -SensitivityBaseRate $CorrectedRate
$rate110 = Invoke-Case -Name 'Outside rate 11.0%' -Rate ([decimal]0.11) -Shares $CorrectedShares -RefinanceConvertible $false -CashSettleConvertible $true -FadeCapex $true -SensitivityBaseRate $CorrectedRate

function Invoke-TerminalGrowthCase([decimal]$Growth,[string]$Name) {
    $results = [ordered]@{}
    [decimal]$weighted = 0
    foreach ($driver in $DriverInputs) {
        $copy = $driver.PSObject.Copy()
        # Preserve the runoff and distress mechanisms; change only the
        # positive-growth terminal convention used by O1-O4.
        if ($driver.Id -in @('O1','O2','O3','O4')) { $copy.TerminalGrowth = $Growth }
        $result = Invoke-AuditOutcome -InputOutcome $copy -Rate $CorrectedRate -Shares $CorrectedShares -RefinanceConvertible $false -CashSettleConvertible $true -FadeCapex $true -SensitivityBaseRate $CorrectedRate
        $results[$driver.Id] = $result
        $weighted += $driver.Probability*$result.PerShare
    }
    [pscustomobject]@{Name=$Name;Results=$results;Weighted=$weighted}
}

$growth25 = Invoke-TerminalGrowthCase ([decimal]0.025) 'Terminal growth 2.5% O1-O4'
$growth50 = Invoke-TerminalGrowthCase ([decimal]0.05) 'Terminal growth 5.0% O1-O4'

"DECIMAL_TEST=$known"
"Q4_RESIDUAL revenue=$q4Revenue netIncome=$q4NetIncome"
"CONSENSUS P1 revenue=$consensusP1Revenue netIncome=$consensusP1NetIncome EPS=$($consensusP1NetIncome*1000/$shares)"
"CONSENSUS P2 revenue=$consensusP2Revenue netIncome=$consensusP2NetIncome EPS=$($consensusP2NetIncome*1000/$shares)"
"MODEL_WEIGHTED P1 revenue=$($weightedP1.Revenue) netIncome=$($weightedP1.NetIncome) EPS=$($weightedP1.EPS)"
"MODEL_WEIGHTED P2 revenue=$($weightedP2.Revenue) netIncome=$($weightedP2.NetIncome) EPS=$($weightedP2.EPS)"
"O2 P1 revenue=$($o2p1.Revenue) netIncome=$($o2p1.NetIncome) EPS=$($o2p1.NetIncome*1000/$shares)"
"O2 P2 revenue=$($o2p2.Revenue) netIncome=$($o2p2.NetIncome) EPS=$($o2p2.NetIncome*1000/$shares)"
"GAP P1 total=$($gap1.Gap) basis=$($gap1.Basis) scale=$($gap1.Scale) margin=$($gap1.Margin) check=$($gap1.Basis+$gap1.Scale+$gap1.Margin)"
"GAP P2 total=$($gap2.Gap) basis=$($gap2.Basis) scale=$($gap2.Scale) margin=$($gap2.Margin) check=$($gap2.Basis+$gap2.Scale+$gap2.Margin)"
"BRIDGE weightedBase=$($fullyCorrected.Weighted) rate105=$($rate105.Weighted) effect105=$($rate105.Weighted-$fullyCorrected.Weighted) rate110=$($rate110.Weighted) effect110=$($rate110.Weighted-$fullyCorrected.Weighted) growth25=$($growth25.Weighted) effect25=$($growth25.Weighted-$fullyCorrected.Weighted) growth50=$($growth50.Weighted) effect50=$($growth50.Weighted-$fullyCorrected.Weighted)"
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
    [pscustomobject]@{
        ID=$id
        Base=$fullyCorrected.Results[$id].PerShare
        Rate105Effect=$rate105.Results[$id].PerShare-$fullyCorrected.Results[$id].PerShare
        Rate110Effect=$rate110.Results[$id].PerShare-$fullyCorrected.Results[$id].PerShare
        Growth25Effect=$growth25.Results[$id].PerShare-$fullyCorrected.Results[$id].PerShare
        Growth50Effect=$growth50.Results[$id].PerShare-$fullyCorrected.Results[$id].PerShare
    } | ConvertTo-Csv -NoTypeInformation | Select-Object -Skip 1
}
