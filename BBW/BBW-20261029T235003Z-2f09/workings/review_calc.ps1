$ErrorActionPreference = 'Stop'

# Load the independent driver reconstruction used by refute. Capturing its
# audit output keeps its [decimal] driver arrays and rebuilt schedules in scope.
$refuteAudit = . .\refute_calc.ps1

# Recompute the only changed valuation, O1, from its P10 driver row and terminal
# ratios rather than from the corrected value reported by refute.
$o1Case = $cases | Where-Object Id -eq 'O1'
$o1Result = $results | Where-Object Id -eq 'O1'
$p10 = $o1Result.Rows[9]
$p11Revenue = $p10.Revenue * ([decimal]1 + $o1Case.TerminalGrowth)
$p11Pretax = $p11Revenue * $o1Case.PretaxMargin[9]
$p11Nopat = $p11Pretax * ([decimal]1 - $o1Case.TaxRate[9])
$p11Da = $p11Revenue * $o1Case.DaRate[9]
$p11Capex = $p11Revenue * $o1Case.CapexRate[9]
$p11Nwc = $p11Revenue * $o1Case.NwcRate[9]
$p11WcInvestment = $p11Nwc - $p10.Nwc
$p11Other = $p11Revenue * $o1Case.OtherRate[9]
$p11BaseReinvestment = $p11Capex - $p11Da + $p11WcInvestment + $p11Other
$p11RequiredReinvestment = $p11Nopat * $o1Case.TerminalGrowth / $rate
$p11AdditionalReinvestment = $p11RequiredReinvestment - $p11BaseReinvestment
$p11CorrectedOwnerCash = $p11Nopat - $p11RequiredReinvestment
$o1CorrectedTv = $p11CorrectedOwnerCash / ($rate - $o1Case.TerminalGrowth)
$df10 = DF $rate 10
$o1CorrectedPvTerminal = $o1CorrectedTv / $df10
$o1CorrectedEquity = $o1Result.PvExplicit + $o1CorrectedPvTerminal
$o1CorrectedPerShare = $o1CorrectedEquity / $shares
$o1Effect = $o1CorrectedPerShare - $o1Result.PerShare
$weightedO1Effect = $o1Case.Probability * $o1Effect

# Rebuild the final outcome table with the corrected O1 and unchanged other
# driver-derived values.
$finalRows = @()
foreach ($x in $results) {
    $value = $x.PerShare
    if ($x.Id -eq 'O1') { $value = $o1CorrectedPerShare }
    $finalRows += [pscustomobject]@{ Id=$x.Id; Probability=$x.Probability; Value=$value }
}
$probabilitySum = [decimal]0
$weightedValue = [decimal]0
$roundedWeighted = [decimal]0
$reportedCents = @{O1=[decimal]55.60;O2=[decimal]40.69;O3=[decimal]42.48;O4=[decimal]13.51;O5=[decimal]10.63;O6=[decimal]0.00}
foreach ($row in $finalRows) {
    $probabilitySum += $row.Probability
    $weightedValue += $row.Probability * $row.Value
    $roundedValue = $reportedCents[$row.Id]
    $roundedWeighted += $row.Probability * $roundedValue
    "outcome|$($row.Id)|p=$($row.Probability)|value=$($row.Value)|rounded=$roundedValue"
}

# Exhaustively apply the revised ordered partition to all Boolean states.
function AssignOutcome([bool]$rEvent, [bool]$external, [bool]$core, [bool]$efficient) {
    if ($rEvent) { return 'O6' }
    if ($external -and $core -and $efficient) { return 'O1' }
    if ($external -and (-not $core) -and $efficient) { return 'O2' }
    if ((-not $external) -and $core -and $efficient) { return 'O3' }
    if ((-not $efficient) -and ($external -or $core)) { return 'O4' }
    return 'O5'
}
$partitionCounts = @{}
$assignmentCount = 0
foreach ($rEvent in @($false,$true)) {
    foreach ($external in @($false,$true)) {
        foreach ($core in @($false,$true)) {
            foreach ($efficient in @($false,$true)) {
                $assigned = AssignOutcome $rEvent $external $core $efficient
                if (-not $partitionCounts.ContainsKey($assigned)) { $partitionCounts[$assigned]=0 }
                $partitionCounts[$assigned]++
                $assignmentCount++
                "partition|R=$([int]$rEvent)|E=$([int]$external)|C=$([int]$core)|K=$([int]$efficient)|$assigned"
            }
        }
    }
}

"known-test=$([decimal]2+[decimal]2)"
"O1P10|revenue=$($p10.Revenue)|pretax=$($p10.Pretax)|nopat=$($p10.Nopat)|da=$($p10.Da)|capex=$($p10.Capex)|wcInvestment=$($p10.WcInvestment)|other=$($p10.OtherReinvestment)|ownerCash=$($p10.OwnerCash)"
"O1P11|revenue=$p11Revenue|pretax=$p11Pretax|nopat=$p11Nopat|da=$p11Da|capex=$p11Capex|wcInvestment=$p11WcInvestment|other=$p11Other|baseReinvestment=$p11BaseReinvestment|additionalReinvestment=$p11AdditionalReinvestment|requiredReinvestment=$p11RequiredReinvestment|ownerCash=$p11CorrectedOwnerCash"
"O1valuation|explicitPV=$($o1Result.PvExplicit)|df10=$df10|tv=$o1CorrectedTv|pvTerminal=$o1CorrectedPvTerminal|equity=$o1CorrectedEquity|shares=$shares|perShare=$o1CorrectedPerShare|old=$($o1Result.PerShare)|effect=$o1Effect|weightedEffect=$weightedO1Effect"
"final|probability=$probabilitySum|weightedExact=$weightedValue|weightedFromReportedCents=$roundedWeighted|exactRoundsTo35.20=$(($weightedValue -ge [decimal]35.195)-and($weightedValue -lt [decimal]35.205))|reportedTableRoundsTo35.20=$(($roundedWeighted -ge [decimal]35.195)-and($roundedWeighted -lt [decimal]35.205))"
"partitionSummary|states=$assignmentCount|O1=$($partitionCounts['O1'])|O2=$($partitionCounts['O2'])|O3=$($partitionCounts['O3'])|O4=$($partitionCounts['O4'])|O5=$($partitionCounts['O5'])|O6=$($partitionCounts['O6'])"
