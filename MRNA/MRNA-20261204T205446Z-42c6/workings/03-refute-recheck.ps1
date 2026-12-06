$ErrorActionPreference = 'Stop'
$directory = $PSScriptRoot
$baseline = Get-Content (Join-Path $directory '03-refute-baseline.json') -Raw | ConvertFrom-Json
$fees = Get-Content (Join-Path $directory '03-refute-fees.json') -Raw | ConvertFrom-Json
$final = Get-Content (Join-Path $directory '03-refute-candidate.json') -Raw | ConvertFrom-Json
$published = Get-Content (Join-Path $directory '02-model-run.json') -Raw | ConvertFrom-Json

# MarketScreener December 4 capture, projected income statement, USD millions.
# 2027 calendar quarters for sales, EBIT, EBT and net income are direct estimates.
$quarter26Q4 = @([decimal]'597.7',[decimal]'-851.7',[decimal]'-769.8',[decimal]'-873.3')
$quarter27 = @(
    @([decimal]'281.4',[decimal]'-811.3',[decimal]'-781.7',[decimal]'-785.1'),
    @([decimal]'176.2',[decimal]'-923.7',[decimal]'-876.7',[decimal]'-881.7'),
    @([decimal]1239,[decimal]'-11.93',[decimal]'156.6',[decimal]'149.9'),
    @([decimal]'974.9',[decimal]'-317',[decimal]'-299.1',[decimal]'-304.1')
)
$fy28 = @([decimal]3740,[decimal]-1234,[decimal]'-912.4',[decimal]-1103)
$stub = [decimal] 27 / 92
$p1Consensus = [decimal[]] @(0,0,0,0)
$p2Consensus = [decimal[]] @(0,0,0,0)
$estimated28Q4 = [decimal[]] @(0,0,0,0)
for ($column = 0; $column -lt 4; $column++) {
    $firstThree = [decimal] $quarter27[0][$column] + $quarter27[1][$column] + $quarter27[2][$column]
    $p1Consensus[$column] = $quarter26Q4[$column] * $stub + $firstThree + $quarter27[3][$column] * (1 - $stub)
    $estimated28Q4[$column] = $fy28[$column] * $quarter27[3][$column] / ($firstThree + $quarter27[3][$column])
    $p2Consensus[$column] = $quarter27[3][$column] * $stub + $fy28[$column] - $estimated28Q4[$column] * $stub
}

$auditChecks = @(
    foreach ($i in 0..4) {
        $derived = $baseline.Results[$i]
        $original = $published.Base[$i]
        if ($derived.ID -ne $original.ID -or [Math]::Abs([decimal] $derived.Raw - [decimal] $original.Unfloored) -gt [decimal] '.000000001') {
            throw "Original DCF does not reproduce for $($derived.ID)"
        }
        if ($derived.ID -eq 'E') { continue }
        foreach ($year in 0..9) {
            $d = $derived.ExpenseAndBalance[$year]
            $o = $original.Rows[$year]
            foreach ($key in @('Revenue','EBIT','Tax','NI','DA','Capex','DeltaWC','Borrow','FCFE','WC','Debt','Equity')) {
                if ([Math]::Abs([decimal] $d.$key - [decimal] $o.$key) -gt [decimal] '.000000001') { throw "Original schedule difference $($derived.ID) P$($year+1) $key" }
            }
        }
        $sourceNopat = [decimal] $original.TermNOPAT
        $termError = [decimal] $original.TermReinvestment - ([decimal] $baseline.Growth / [decimal] $baseline.r * $sourceNopat)
        if ([Math]::Abs($termError) -gt [decimal] '.000000001') { throw "Terminal investment failure $($derived.ID)" }
        [pscustomobject] @{ ID = $derived.ID; TerminalNOPAT = $sourceNopat; TerminalInvestment = $original.TermReinvestment }
    }
)
$mostLikely = $final.Results | Sort-Object Probability -Descending | Select-Object -First 1
$consensusRows = @(foreach ($i in 0..1) {
    $p = $i + 1
    $series = if ($p -eq 1) { $p1Consensus } else { $p2Consensus }
    $a = $mostLikely.ExpenseAndBalance[$i]
    $revenue = [decimal] 0
    $netIncome = [decimal] 0
    $solvent = [decimal] 0
    foreach ($case in $final.Results | Where-Object ID -ne 'E') {
        $revenue += [decimal] $case.Probability * [decimal] $case.ExpenseAndBalance[$i].Revenue
        $netIncome += [decimal] $case.Probability * [decimal] $case.ExpenseAndBalance[$i].NI
        $solvent += [decimal] $case.Probability
    }
    $revenue /= $solvent
    $netIncome /= $solvent
    $netGap = $series[3] - [decimal] $a.NI
    $scale = ($series[0] - [decimal] $a.Revenue) * [decimal] $a.NI / [decimal] $a.Revenue
    $nonop = $series[2] - $series[1] + [decimal] $a.Interest
    $belowPretax = $series[3] - $series[2] + [decimal] $a.Tax
    $belowOperating = $nonop + $belowPretax
    $marginProxy = $netGap - $scale - $belowOperating
    if ([Math]::Abs($belowOperating + $scale + $marginProxy - $netGap) -gt [decimal] '.000000001') { throw 'Gap bridge does not reconcile' }
    [pscustomobject] @{ Period = $p; ConsensusRevenue = $series[0]; ConsensusEBIT = $series[1]; ConsensusEBT = $series[2]
        ConsensusNI = $series[3]; ConsensusEPS = $series[3] / [decimal] $final.Shares
        WeightedRevenue = $revenue; WeightedNI = $netIncome; WeightedEPS = $netIncome / [decimal] $final.Shares
        MostLikelyRevenue = $a.Revenue; MostLikelyNI = $a.NI; MostLikelyEPS = [decimal] $a.NI / [decimal] $final.Shares
        Gap = $netGap; Scale = $scale; BasisPlusMargin = $netGap - $scale; BelowOperating = $belowOperating
        NonOperating = $nonop; BelowPretax = $belowPretax; MarginProxy = $marginProxy }
})
$output = @(foreach ($row in $final.Results) {
    [ordered] @{ name = $row.Name; probability = [decimal] $row.Probability; fair_value = [decimal]::Round([decimal] $row.Value, 2) }
})
$outcomeJson = $output | ConvertTo-Json -Depth 3
$readBack = ConvertFrom-Json -InputObject $outcomeJson
if ($readBack.Count -ne 5) { throw 'Wrong outcome count' }
$weighted = [decimal] 0
$total = [decimal] 0
foreach ($row in $readBack) {
    if (($row.PSObject.Properties.Name -join '|') -ne 'name|probability|fair_value') { throw 'Wrong JSON fields' }
    $p = [decimal] $row.probability
    if ($p -lt 0 -or ($p -ge [decimal] '.1' -and $p % [decimal] '.05' -ne 0) -or $p % [decimal] '.01' -ne 0) {
        throw "Invalid probability $p"
    }
    $total += $p
    $weighted += $p * [decimal] $row.fair_value
}
if ([Math]::Abs($total - 1) -gt [decimal] '.000000001' -or $weighted -ne [decimal] $final.WeightedPrinted) { throw 'Final weighted check failed' }
foreach ($case in $final.Results | Where-Object ID -ne 'E') {
    $lastGrowth = [decimal] $case.ExpenseAndBalance[9].Revenue / [decimal] $case.ExpenseAndBalance[8].Revenue - 1
    if ([Math]::Abs($lastGrowth - [decimal] $final.Growth) -gt [decimal] '.02') { throw "Fade failure $($case.ID)" }
}
$outcomeJson | Set-Content -Encoding UTF8 (Join-Path $directory '03-refute-final-outcomes.json')

$auditChecks | Format-Table -AutoSize
$consensusRows | Format-List
$final.Sensitivities | Format-List
'Fee-only weighted effect from printed outcomes: {0:F4}' -f ([decimal] $fees.WeightedPrinted - [decimal] $baseline.WeightedPrinted)
'Registry-ramp weighted effect from printed outcomes: {0:F4}' -f ([decimal] $final.WeightedPrinted - [decimal] $fees.WeightedPrinted)
'Weighted fair value: {0:F2} from unrounded weighted sum of printed outcome prices {0:F4}' -f $weighted
$outcomeJson
