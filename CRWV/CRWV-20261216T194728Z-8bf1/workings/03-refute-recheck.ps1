$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$values = @(Import-Csv '03-refute-values.csv')
$changes = @(Import-Csv '03-refute-changes.csv')
$initial = @(Import-Csv '03-refute-rebuilt-baseline.csv')
$market = @{
    FY27Revenue=[decimal]27.236; FY27Income=[decimal]-1.865
    FY28Revenue=[decimal]45.433; FY28Income=[decimal]-0.05612
    Q426Revenue=[decimal]4.845; Q426Income=[decimal]-0.5106
    Q427Revenue=[decimal]8.440; Q427Income=[decimal]-0.2224
    Q128Revenue=[decimal]9.495; Q128Income=[decimal]-0.2269
    Q228Revenue=[decimal]10.533; Q228Income=[decimal]-0.1137
    Q328Revenue=[decimal]11.819; Q328Income=[decimal]0.07887
}
$quarterSlice=[decimal]15/92
$derivedQ428Revenue=$market.FY28Revenue-$market.Q128Revenue-$market.Q228Revenue-$market.Q328Revenue
$derivedQ428Income=$market.FY28Income-$market.Q128Income-$market.Q228Income-$market.Q328Income
$consensus=@(
    @{Revenue=$market.FY27Revenue+$quarterSlice*($market.Q426Revenue-$market.Q427Revenue);
      NI=$market.FY27Income+$quarterSlice*($market.Q426Income-$market.Q427Income)},
    @{Revenue=$market.FY28Revenue+$quarterSlice*($market.Q427Revenue-$derivedQ428Revenue);
      NI=$market.FY28Income+$quarterSlice*($market.Q427Income-$derivedQ428Income)}
)

function Join-Figures($Row,[string[]]$Names) {
    ($Names | ForEach-Object { '{0:0.0}' -f [decimal]$Row.$_ }) -join '/'
}

$allSchedules=@{}
$schedules=[Collections.Generic.List[string]]::new()
$printed=[Collections.Generic.List[object]]::new()
$printedWeight=[decimal]0
$probabilitySum=[decimal]0
$goingConcernProb=[decimal]0
foreach($value in $values) {
    if (!$value.ID -or !$value.Name -or !$value.Prob -or $value.Value -eq '') { throw 'Incomplete outcome' }
    $prob=[decimal]$value.Prob
    if ($prob -ge [decimal]0.10 -and $prob % [decimal]0.05 -ne 0) { throw 'Probability increment' }
    if ($prob % [decimal]0.01 -ne 0) { throw 'Probability increment' }
    $probabilitySum+=$prob
    $rounded=[decimal]::Round([decimal]$value.Value,2,[MidpointRounding]::AwayFromZero)
    $printedWeight+=$prob*$rounded
    $printed.Add([ordered]@{name=$value.Name; probability=$prob; fair_value=$rounded})
    $source=$initial | Where-Object ID -eq $value.ID
    $pathLog=@($changes | Where-Object ID -eq $value.ID)
    $prior=[decimal]$source.Value
    foreach($step in $pathLog) {
        if ([decimal]$step.ValueBefore -ne $prior -or [decimal]$step.ProbBefore -ne $prob) { throw 'Broken change log chain' }
        $prior=[decimal]$step.ValueAfter
    }
    if ($prior -ne [decimal]$value.Value) { throw 'Change log does not reach final value' }
    if ($value.ID -eq 'E') { continue }
    $goingConcernProb+=$prob
    $path=@(Import-Csv "03-refute-path-$($value.ID).csv")
    $allSchedules[$value.ID]=$path
    $incomePresent=[decimal]0
    $df=[decimal]1
    foreach ($row in $path) {
        $df/=1+$treasuryYield+$equityRiskPremium
        $fcfe=[decimal]$row.NI+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WC-[decimal]$row.Other+[decimal]$row.Borrow
        $assetSide=[decimal]$row.PPE+[decimal]$row.Trade-[decimal]$row.Advances+[decimal]$row.OtherCapital
        $fundedSide=[decimal]$row.Debt+[decimal]$row.Equity
        if ([math]::Abs($assetSide-$fundedSide) -gt [decimal]0.000000001) { throw 'Exported balance fails' }
        if ([math]::Abs($fcfe-[decimal]$row.Owner) -gt [decimal]0.000000001) { throw 'Exported cash flow fails' }
        $incomePresent+=$df*$fcfe
    }
    if ([math]::Abs($incomePresent-[decimal]$value.PVAnnual) -gt [decimal]0.000000001) { throw 'Exported present value fails' }
    $checkInvestment = $growthInPerpetuity/[decimal]$value.TermR*[decimal]$value.TermNOPAT
    if ([math]::Abs($checkInvestment-[decimal]$value.TermInvestment) -gt [decimal]0.000000001) { throw 'Terminal investment fails' }
    $schedules.Add("**$($value.ID) $($value.Name)**")
    $schedules.Add('')
    $schedules.Add('| P | Sales [signed/new/spot/software] | EBIT/interest/tax/NI | D&A/capex/WC/other | Borrowing/owner cash/PV | Net operating capital/debt/equity |')
    $schedules.Add('|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $path) {
        $schedules.Add(('| {0} | {1:0.0} [{2}] | {3} | {4} | {5} | {6} |' -f $row.P,[decimal]$row.Revenue,
            (Join-Figures $row 'Legacy','New','Spot','Software'),(Join-Figures $row 'EBIT','Interest','Tax','NI'),
            (Join-Figures $row 'DA','Capex','WC','Other'),(Join-Figures $row 'Borrow','Owner','PV'),
            (Join-Figures $row 'Invested','Debt','Equity')))
    }
    $schedules.Add('')
}
if ([math]::Abs($probabilitySum-1) -gt [decimal]0.000000001) { throw 'Probability sum' }
$json=ConvertTo-Json -InputObject $printed.ToArray()
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $values.Count) { throw 'JSON length' }
for($i=0;$i -lt $parsed.Count;$i++) {
    $item=$parsed[$i]
    if (($item.PSObject.Properties.Name -join '|') -ne 'name|probability|fair_value') { throw 'JSON fields' }
    if ($item.name -cne $printed[$i].name -or [decimal]$item.probability -ne $printed[$i].probability -or
        [decimal]$item.fair_value -ne $printed[$i].fair_value) { throw 'JSON/table mismatch' }
}
$json | Set-Content '03-refute-verified-outcomes.json' -Encoding utf8
$schedules | Set-Content '03-refute-changed-schedules.md' -Encoding utf8
'Weighted from the printed outcome table: {0:F4} -> {0:F2}' -f $printedWeight
'FY28Q4 inferred sales/NI: {0:F5}/{1:F5}' -f $derivedQ428Revenue,$derivedQ428Income
for ($n=0;$n -lt 2;$n++) {
    $major=$allSchedules.A[$n]
    $weightedRevenue=[decimal]0
    $weightedIncome=[decimal]0
    foreach($item in $values) {
        if ($item.ID -eq 'E') { continue }
        $row=$allSchedules[$item.ID][$n]
        $weightedRevenue+=[decimal]$item.Prob*[decimal]$row.Revenue
        $weightedIncome+=[decimal]$item.Prob*[decimal]$row.NI
    }
    $majorRevenue=[decimal]$major.Revenue
    $majorNI=[decimal]$major.NI
    $gap=$consensus[$n].NI-$majorNI
    $scale=($consensus[$n].Revenue-$majorRevenue)*($majorNI/$majorRevenue)
    'P{0} consensus {1:F6} {2:F6} {3:F4} | A {4:F6} {5:F6} {6:F4} | conditional {7:F6} {8:F6} {9:F4} | gap {10:F6} scale {11:F6} joint basis and margin {12:F6}' -f
        ($n+1),$consensus[$n].Revenue,$consensus[$n].NI,($consensus[$n].NI/$shares),$majorRevenue,$majorNI,($majorNI/$shares),
        ($weightedRevenue/$goingConcernProb),($weightedIncome/$goingConcernProb),($weightedIncome/$goingConcernProb/$shares),
        $gap,$scale,($gap-$scale)
}
'Penmark denominator-only reference: {0:F4}' -f ([decimal]42.17*[decimal]0.6461/$shares)
$json
