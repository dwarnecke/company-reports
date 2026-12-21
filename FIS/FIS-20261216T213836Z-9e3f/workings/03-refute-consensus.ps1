$ErrorActionPreference = 'Stop'

# MarketScreener Finances, Projected Income Statement and quarterly statement,
# retrieved December 16, 2026. USD millions except EPS and share count.
$outside = @{
    FY27Revenue=[decimal]13502; FY27Net=[decimal]1336
    FY28Revenue=[decimal]13867; FY28Net=[decimal]1820
    Q426Revenue=[decimal]3344; Q426Net=[decimal]317
    Q427Revenue=[decimal]3396; Q427Net=[decimal]'361.1'
    Q128Revenue=[decimal]3357; Q228Revenue=[decimal]3449; Q328Revenue=[decimal]3570
    Q128Net=[decimal]'333.3'; Q228Net=[decimal]'373.6'; Q328Net=[decimal]452
    FY26Net=[decimal]3007; ReportedNineMonthNet=[decimal]2954
}
$shares = [decimal]'516.470244'
$weights = [ordered]@{A=[decimal]'.60';B=[decimal]'.20';C=[decimal]'.15';D=[decimal]'.04'}
$quarterStub = [decimal]15 / 92
$quarter28Revenue = $outside.FY28Revenue - $outside.Q128Revenue - $outside.Q228Revenue - $outside.Q328Revenue
$quarter28Net = $outside.FY28Net - $outside.Q128Net - $outside.Q228Net - $outside.Q328Net
$observed = @(
    @{ Revenue=($outside.FY27Revenue + $quarterStub * ($outside.Q426Revenue - $outside.Q427Revenue))
       Net=($outside.FY27Net + $quarterStub * ($outside.Q426Net - $outside.Q427Net)) },
    @{ Revenue=($outside.FY28Revenue + $quarterStub * ($outside.Q427Revenue - $quarter28Revenue))
       Net=($outside.FY28Net + $quarterStub * ($outside.Q427Net - $quarter28Net)) }
)

$coverage = [decimal]0
$schedules = @{}
foreach ($id in $weights.Keys) {
    $schedules[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
    $coverage += $weights[$id]
}
'Expected 99% coverage. E has a recovery schedule only.'
if ($coverage -ne [decimal]'.99') { throw 'Coverage mismatch.' }

'Latest comparable GAAP line: FY26 implied Q4 {0:N2}; separate Q4 consensus {1:N2}; P1 difference from this convention {2:N2}.' -f ($outside.FY26Net-$outside.ReportedNineMonthNet),$outside.Q426Net,($quarterStub * ($outside.Q426Net - ($outside.FY26Net-$outside.ReportedNineMonthNet)))
'Implied FY28 Q4 revenue {0:N2}; net income {1:N2}.' -f $quarter28Revenue,$quarter28Net
'Period | Series | Revenue | Net | EPS'
for ($i=0; $i -lt 2; $i++) {
    $weightedRevenue = [decimal]0
    $weightedNet = [decimal]0
    foreach ($id in $weights.Keys) {
        $period = $schedules[$id][$i]
        $weightedRevenue += [decimal]$period.Revenue * $weights[$id]
        $weightedNet += [decimal]$period.BookNet * $weights[$id]
    }
    $baseRevenue = [decimal]$schedules['A'][$i].Revenue
    $baseNet = [decimal]$schedules['A'][$i].BookNet
    $external = $observed[$i]
    $netGap = $external.Net - $baseNet
    $scale = ($external.Revenue - $baseRevenue) * $baseNet / $baseRevenue
    $unallocated = $netGap - $scale
    '{0} | Consensus | {1:N2} | {2:N2} | {3:N4}' -f ($i+1),$external.Revenue,$external.Net,($external.Net/$shares)
    '{0} | Weighted at 99% coverage | {1:N2} | {2:N2} | {3:N4}' -f ($i+1),($weightedRevenue/$coverage),($weightedNet/$coverage),($weightedNet/$coverage/$shares)
    '{0} | A | {1:N2} | {2:N2} | {3:N4}' -f ($i+1),$baseRevenue,$baseNet,($baseNet/$shares)
    '{0} | Net gap {1:N2} | Scale {2:N2} | Basis and margin combined {3:N2}' -f ($i+1),$netGap,$scale,$unallocated
}
