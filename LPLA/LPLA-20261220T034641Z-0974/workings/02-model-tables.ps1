param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

$annualFile = Join-Path $PSScriptRoot '02-model-annual.csv'
$outcomeFile = Join-Path $PSScriptRoot '02-model-values.csv'
$terminalFile = Join-Path $PSScriptRoot '02-model-terminal.csv'
$annual = Import-Csv -LiteralPath $annualFile
$outcomes = Import-Csv -LiteralPath $outcomeFile
$terminal = Import-Csv -LiteralPath $terminalFile

function Join-Numbers($values) {
    ($values | ForEach-Object { '{0:F2}' -f [double]$_ }) -join ' / '
}
function Write-Schedule {
    foreach ($group in ($annual | Group-Object Id)) {
        "### $($group.Name)"
        ''
        '| P | AUA | Revenue | Payout / core / other op costs | EBIT % | Interest / taxes / NI | Capex / D&A / WC / other inv. | Net inv. / net debt raised | Owner cash | Op. capital / debt / equity |'
        '|---:|---:|---:|---|---:|---|---|---|---:|---|'
        foreach ($a in $group.Group) {
            $otherCost = [double]$a.Revenue - [double]$a.Ebit - [double]$a.Payout - [double]$a.Core
            $costs = Join-Numbers @($a.Payout,$a.Core,$otherCost)
            $ni = Join-Numbers @($a.Interest,$a.Tax,$a.NetIncome)
            $investment = Join-Numbers @($a.Capex,$a.DandA,$a.WC,$a.OtherReinvest)
            $financing = Join-Numbers @($a.NetInvestment,$a.NetBorrow)
            $capital = Join-Numbers @($a.InvestedCapital,$a.Debt,$a.Equity)
            '| {0} | {1:F2} | {2:F2} | {3} | {4:P1} | {5} | {6} | {7} | {8:F2} | {9} |' -f $a.Period,[double]$a.AUA,[double]$a.Revenue,$costs,[double]$a.Margin,$ni,$investment,$financing,[double]$a.OwnerCash,$capital
        }
        ''
    }
}
function Write-Detail {
    '| ID / P | Corp / Ind / Bkg AUA | Advice / sales / trailing | ICA / DCA | Other asset based / remaining | Capex / TA cash / acquisitions | Cash plus NWC / TA asset / PPE / goodwill plus intang. |'
    '|---|---|---|---|---|---|---|'
    foreach ($a in ($annual | Where-Object {$_.Period -in @('1','5','10')})) {
        $aUa = Join-Numbers @($a.CorpAUA,$a.IndAUA,$a.BrokerAUA)
        $comp = Join-Numbers @($a.Advice,$a.Sales,$a.Trails)
        $sweep = Join-Numbers @($a.ICA,$a.DCA)
        $other = Join-Numbers @($a.Sponsor,$a.Remaining)
        $spend = Join-Numbers @($a.Capex,$a.LoanCash,$a.Acquisition)
        $cap = Join-Numbers @(([double]$a.OpCash + [double]$a.NetWorking),$a.AdvisorLoans,$a.PPE,([double]$a.Goodwill + [double]$a.Intang))
        '| {0}/{1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $a.Id,$a.Period,$aUa,$comp,$sweep,$other,$spend,$cap
    }
}
function Write-Values {
    '| ID | P11 revenue | P11 NOPAT | P11 interest / tax / NI | Reinvest / borrow | P11 owner cash | TV | PV years / PV TV | Value/share |'
    '|---|---:|---:|---|---|---:|---:|---|---:|'
    foreach ($v in $terminal) {
        $ni = Join-Numbers @($v.TerminalInterest,$v.TerminalTax,$v.TerminalNI)
        $investment = Join-Numbers @($v.TerminalInvestment,$v.TerminalBorrow)
        $pv = Join-Numbers @($v.PVYears,$v.PVTerminal)
        '| {0} | {1:F2} | {2:F2} | {3} | {4} | {5:F2} | {6:F2} | {7} | {8:F2} |' -f $v.Id,[double]$v.TerminalRevenue,[double]$v.TerminalNopat,$ni,$investment,[double]$v.TerminalCash,[double]$v.TerminalValue,$pv,[double]$v.PerShare
    }
    ''
    '| ID | -100 bp | +100 bp | No borrowing | Peak ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($o in $outcomes) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $o.Id,[double]$o.Minus100,[double]$o.Plus100,[double]$o.NoBorrow,[double]$o.PeakMargin
    }
    ''
    '| ID | Name | Probability | Value/share |'
    '|---|---|---:|---:|'
    foreach ($o in $outcomes) {
        '| {0} | {1} | {2:F2} | {3:F2} |' -f $o.Id,$o.Name,[double]$o.Probability,[double]$o.Value
    }
    $pw = ($outcomes | ForEach-Object {[double]$_.Probability * [double]$_.Value} | Measure-Object -Sum).Sum
    '| | Probability-weighted value | 1.00 | {0:F2} |' -f $pw
}

$schedule = Write-Schedule
$detail = Write-Detail
$values = Write-Values
$schedule
$detail
''
$values
if ($WriteTables) {
    $schedule | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
    $detail | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-driver-tables.md')
    $values | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-value-tables.md')
}
