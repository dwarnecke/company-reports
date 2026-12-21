$ErrorActionPreference = 'Stop'
$periodPath = Join-Path $PSScriptRoot '02-model-periods.csv'
$terminalPath = Join-Path $PSScriptRoot '02-model-terminal.csv'
$schedules = Import-Csv -LiteralPath $periodPath
$terminal = Import-Csv -LiteralPath $terminalPath
$names = [ordered]@{A='Fleet Continuity';B='Rail Conversion';C='Fleet Insourcing';D='Rail Squeeze';E='Autonomous Commoditization'}
$groups = @(
    @('Dedicated','Network','Rail','Logistics','OtherRevenue','Fuel'),
    @('Revenue','Ebit'),
    @('Interest','RegularTax','NetIncome'),
    @('DA','Capex','WCInvest','OtherInvestment'),
    @('NetBorrowing','OwnerCF','PV'),
    @('PPESoftware','OperatingWC','LeaseReceivables','OtherNetOperating'),
    @('EndingDebt','OperatingEquity')
)
$lines = foreach ($id in $names.Keys) {
    ""
    "#### $id. $($names[$id])"
    ""
    '| P | D / N / I / L / Other / fuel sales | Sales / EBIT | EBIT margin | Interest / tax / NI | D&A / capex / delta WC / other investment | Net debt issued / owner CF / PV | Fixed assets / WC / lease / other net assets | Debt / equity |'
    '|---:|---|---|---:|---|---|---|---|---|'
    foreach ($row in $schedules | Where-Object ID -eq $id) {
        $values = foreach ($group in $groups) {
            $read = foreach ($column in $group) { '{0:F0}' -f ([decimal]$row.$column) }
            $read -join '/'
        }
        '| {0} | {1} | {2} | {3:P1} | {4} | {5} | {6} | {7} | {8} |' -f $row.Year,$values[0],$values[1],([decimal]$row.Margin),$values[2],$values[3],$values[4],$values[5],$values[6]
    }
}
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-outcome-schedules.md')
$terminal | ForEach-Object {
    if ($_.Id -eq 'F') { 'F recovery assets {0:F2}, claims {1:F2}' -f [decimal]$_.RecoveryAssets,[decimal]$_.Claims }
    else { '{0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1}' -f $_.id,[decimal]$_.TermRev,[decimal]$_.TermEbit,[decimal]$_.TermNOPAT,[decimal]$_.TermNI,[decimal]$_.TermInvestment,[decimal]$_.TermBorrow,[decimal]$_.TermCF,[decimal]$_.TerminalValue,[decimal]$_.ExplicitPV,[decimal]$_.TVPV }
}

