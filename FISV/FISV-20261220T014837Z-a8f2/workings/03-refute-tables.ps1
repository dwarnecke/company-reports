function Str($n,$places=2) { ([decimal]$n).ToString("F$places",[CultureInfo]::InvariantCulture) }
function Percent($n) { (Str (100*$n) 2)+'%' }
$out=[System.Collections.Generic.List[string]]::new()
$out.Add('## Workings')
$out.Add('')
$out.Add('| Outcome | Modeled value | Independently rebuilt before fixes | Corrected value |')
$out.Add('|---|---:|---:|---:|')
$published = @{ A=91.72; B=126.24; C=54.92; D=51.85; E=61.92; F=60.34; X=0.0 }
foreach ($row in $table) {
    if ($published.ContainsKey($row.ID)) {
        $out.Add("| $($row.ID) | $(Str $published[$row.ID]) | $(Str $original[$row.ID].Value) | $(Str $row.FairValue) |")
        if ((Round-Price $original[$row.ID].Value) -ne [decimal]$published[$row.ID]) { throw "Baseline reproduction failed for $($row.ID)." }
    } else { $out.Add("| $($row.ID) | - | - | $(Str $row.FairValue) |") }
}
$out.Add('')
$out.Add('| ID | Revenue P5 | Gap | Revenue P10 | Gap | Max covenant proxy |')
$out.Add('|---|---:|---:|---:|---:|---:|')
foreach ($row in $p5p10) {
    $maxCovenant=($audit[$row.ID].Rows | Measure-Object -Property Covenant -Maximum).Maximum
    $out.Add("| $($row.ID) | $(Str $row.P5) | $(Percent $row.Gap5) | $(Str $row.P10) | $(Percent $row.Gap10) | $(Str $maxCovenant) |")
}
$out | Set-Content .\03-refute-workings.md -Encoding UTF8

$forecastDiagnostic=[System.Collections.Generic.List[string]]::new()
$forecastDiagnostic.Add('| Period | Series | Revenue excluding postage | Net income to common | EPS |')
$forecastDiagnostic.Add('|---|---|---:|---:|---:|')
for ($y=1;$y -le 2;$y++) {
    $consFirstRevenue=$ConsensusQ4Sales*$priorQ4
    $consFirstEPS=$ConsensusQ4Eps*$priorQ4
    if ($y -eq 2) {
        $consFirstRevenue=$ConsensusAdjustedSales[1]*$newQ4
        $consFirstEPS=$ConsensusAdjustedEps[1]*$newQ4
    }
    $adjRevenue=$ConsensusAdjustedSales[$y]*(1-$newQ4)+$consFirstRevenue
    $adjEps=$ConsensusAdjustedEps[$y]*(1-$newQ4)+$consFirstEPS
    $adjNI=$adjEps*$DilutedShares/1000
    $gaapStub=($ConsensusGAAPIncome[0]-$ReportedGAAPIncomeNineMonths26)*$priorQ4
    if ($y -eq 2) { $gaapStub=$ConsensusGAAPIncome[1]*$newQ4 }
    $gaapNI=$ConsensusGAAPIncome[$y]*(1-$newQ4)+$gaapStub
    $forecastDiagnostic.Add("| P$y | Rebased consensus, adjusted | $(Str $adjRevenue) | $(Str $adjNI) | $(Str $adjEps) |")
    $forecastDiagnostic.Add("| P$y | Rebased consensus, reported earnings series | $(Str $adjRevenue) | $(Str $gaapNI) | $(Str (1000*$gaapNI/$DilutedShares)) |")
    $weightedSales=Sum @(foreach ($id in $Scenario.Keys) { $audit[$id].Rows[$y-1].AdjustedRevenue*$audit[$id].Probability })
    $weightedNI=Sum @(foreach ($id in $Scenario.Keys) { $audit[$id].Rows[$y-1].NetIncome*$audit[$id].Probability })
    $forecastDiagnostic.Add("| P$y | Probability-weighted, conditional on going concern | $(Str ($weightedSales/.98)) | $(Str ($weightedNI/.98)) | $(Str (1000*$weightedNI/.98/$DilutedShares)) |")
    $likely=$audit.A.Rows[$y-1]
    $forecastDiagnostic.Add("| P$y | A, Installed Base Stabilizes | $(Str $likely.AdjustedRevenue) | $(Str $likely.NetIncome) | $(Str (1000*$likely.NetIncome/$DilutedShares)) |")
}
$forecastDiagnostic | Set-Content .\03-refute-consensus.md -Encoding UTF8

$schedule=[System.Collections.Generic.List[string]]::new()
$schedule.Add('## Changed schedules')
$schedule.Add('')
$schedule.Add('USD billions. Operating assets are WC, net advances and productive operating assets. Liabilities are long operating liabilities of $2.652B and the financing debt shown. NCI is $24M. The model checks each annual balance at full precision.')
foreach ($id in $Scenario.Keys) {
    $v=$audit[$id]
    $schedule.Add('')
    $schedule.Add("### $id - $($v.Name)")
    $schedule.Add('')
    $schedule.Add('| P | M/F sales | EBIT | Interest/tax | Common NI | Capex/D&A/WC investment/other | Net investment | Net debt raised | Owner CF | PV | WC/net advances/productive assets | Debt/common equity |')
    $schedule.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($one in $v.Rows) {
        $schedule.Add("| $($one.Period) | $(Str $one.Merchant)/$(Str $one.Financial) | $(Str $one.EBIT) | $(Str $one.Interest)/$(Str $one.Tax) | $(Str $one.NetIncome) | $(Str $one.Capex)/$(Str $one.Dep)/$(Str $one.WCInvestment)/$(Str $one.Other) | $(Str $one.Investment) | $(Str $one.Borrowing) | $(Str $one.Owner) | $(Str $one.PV) | $(Str $one.Working)/$(Str $one.Advances)/$(Str $one.Productive) | $(Str $one.Debt)/$(Str $one.Common) |")
    }
    $schedule.Add('')
    $schedule.Add("Terminal sales $(Str $v.TerminalRevenue), EBIT $(Str $v.TerminalEbit), interest $(Str $v.TerminalInterest), NOPAT $(Str $v.NOPAT), common NI $(Str $v.TerminalNI), investment $(Str $v.TerminalInvestment), borrowing $(Str $v.TerminalBorrowing), owner cash $(Str $v.TerminalOwner). PV explicit/terminal $(Str $v.ExplicitPV)/$(Str $v.TerminalPV). Equity per share $(Str $v.Value).")
}
$schedule | Set-Content .\03-refute-schedules.md -Encoding UTF8

$ending=[System.Collections.Generic.List[string]]::new()
$ending.Add('### Sensitivities')
$ending.Add('')
$ending.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |')
$ending.Add('|---|---:|---:|---:|---:|')
foreach ($one in $sensitivities) {
    $ending.Add("| $($one.ID) | $(Str $one.Minus100) | $(Str $one.Plus100) | $(Str $one.NoBorrow) | $(Str $one.Peak) |")
}
$ending.Add('')
$ending.Add('### Change log')
$ending.Add('')
$ending.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$ending.Add('|---|---|---|---|')
foreach ($id in $original.Keys) {
    if ($id -ne 'X') {
        $prob=Str $original[$id].Probability
        $ending.Add("| F1 | $id | $prob -> $prob | $(Str $original[$id].Value) -> $(Str $withCoupons[$id].Value) |")
    }
}
$ending.Add("| F3 | A | 0.40 -> 0.35 | $(Str $audit.A.Value) -> $(Str $audit.A.Value) |")
$ending.Add("| F3 | G | 0.00 -> 0.05 | - -> $(Str $audit.G.Value) |")
$ending.Add("| F9 | A | 0.35 -> 0.30 | $(Str $audit.A.Value) -> $(Str $audit.A.Value) |")
$ending.Add("| F9 | H | 0.00 -> 0.05 | - -> $(Str $audit.H.Value) |")
$ending.Add('')
$ending.Add("**Weighted fair value per FISV common share USD $(Str $weighted).**")
$ending.Add('')
$ending.Add('### Outcome table')
$ending.Add('')
$ending.Add('| ID | Name | Probability | Per-share value |')
$ending.Add('|---|---|---:|---:|')
foreach ($one in $table) { $ending.Add("| $($one.ID) | $($one.Name) | $(Str $one.Probability) | $(Str $one.FairValue) |") }
$json=[System.Collections.Generic.List[string]]::new()
$json.Add('[')
for ($n=0;$n -lt $table.Count;$n++) {
    $one=$table[$n]
    $comma=''
    if ($n -lt $table.Count-1) { $comma=',' }
    $json.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}{3}' -f $one.Name,(Str $one.Probability),(Str $one.FairValue),$comma))
}
$json.Add(']')
$checkArray=($json -join [Environment]::NewLine) | ConvertFrom-Json
for ($n=0;$n -lt $table.Count;$n++) {
    if ($checkArray[$n].name -ne $table[$n].Name -or [decimal]$checkArray[$n].probability -ne $table[$n].Probability -or
        [decimal]$checkArray[$n].fair_value -ne $table[$n].FairValue) { throw 'JSON differs from the outcome table.' }
}
$fence=[string][char]96+[char]96+[char]96
$ending.Add('')
$ending.Add($fence+'json')
foreach ($line in $json) { $ending.Add($line) }
$ending.Add($fence)
$ending | Set-Content .\03-refute-tables.md -Encoding UTF8
$ending
