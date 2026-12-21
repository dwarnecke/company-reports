$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement, snapshot at December 18, 2026 close.
# Years run from December 19. Amounts and quarterly estimates are USD billions.
$fiscalRevenue = @(34.526,35.896,37.503)
$fiscalNetIncome = @(4.438,4.601,4.607)
$holidayRevenue = @(8.909,9.319,(37.503-9.017-9.428-9.391))
$holidayNetIncome = @(1.139,1.126,(4.607-1.128-1.121-1.130))
$daysInStub = 12
$daysInQuarter = 92
$shares = 0.839658298
$terminalGrowth = 0.0275
$excessAssets = 8.4052347
$precision = [Globalization.CultureInfo]::InvariantCulture

function Number($Value, $Format='0.00') {
    ([double]$Value).ToString($Format,$precision)
}

function Read-Table($Name) {
    Import-Csv -LiteralPath (Join-Path $PSScriptRoot $Name)
}

function Write-Table($Name, $Lines) {
    $Lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot $Name)
}

$final = @(Read-Table '03-refute-final-values.csv')
$annual = @(Read-Table '03-refute-changed-annual.csv')
$prior = @(Read-Table '02-model-results.csv')
$originalRebuild = @(Read-Table '03-refute-recomputed.csv')
$changes = @(Read-Table '03-refute-change-log.csv')
$media = $final | Where-Object ID -eq 'H'
$a = $final | Sort-Object {[decimal]$_.Probability} -Descending | Select-Object -First 1
$operating = @($final | Where-Object { $_.P1Revenue })
$operatingWeight = ($operating | ForEach-Object { [decimal]$_.Probability } | Measure-Object -Sum).Sum
$stub = $daysInStub/$daysInQuarter

$consensus = foreach ($n in 0,1) {
    $period = $n+1
    $revenue = $fiscalRevenue[$n+1]+$stub*($holidayRevenue[$n]-$holidayRevenue[$n+1])
    $ni = $fiscalNetIncome[$n+1]+$stub*($holidayNetIncome[$n]-$holidayNetIncome[$n+1])
    [pscustomobject]@{Period=$period; Series='Consensus'; Revenue=$revenue; NI=$ni; EPS=$ni/$shares}
    $revenue = ($operating | ForEach-Object { [decimal]$_.Probability*[double]$_."P${period}Revenue" } | Measure-Object -Sum).Sum/$operatingWeight
    $ni = ($operating | ForEach-Object { [decimal]$_.Probability*[double]$_."P${period}NI" } | Measure-Object -Sum).Sum/$operatingWeight
    [pscustomobject]@{Period=$period; Series='Weighted operating model'; Revenue=$revenue; NI=$ni; EPS=$ni/$shares}
    $revenue = [double]$a."P${period}Revenue"
    $ni = [double]$a."P${period}NI"
    [pscustomobject]@{Period=$period; Series="Most likely ($($a.ID))"; Revenue=$revenue; NI=$ni; EPS=$ni/$shares}
}
$consensus | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$diagnostic = @(
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    foreach ($line in $consensus) {
        "| P$($line.Period) | $($line.Series) | $(Number $line.Revenue) | $(Number $line.NI) | $(Number $line.EPS) |"
    }
)
Write-Table '03-refute-consensus.md' $diagnostic

$work = @(
    '| Outcome | Modeled value | Independently recomputed value |'
    '|---|---:|---:|'
    foreach ($case in $originalRebuild) {
        $p = $prior | Where-Object ID -eq $case.ID
        "| $($case.ID) | $(Number $p.PerShare) | $(Number $case.Value) |"
    }
)
Write-Table '03-refute-workings.md' $work

$schedules = @(
    foreach ($outcome in ($final | Where-Object { $_.ID -in 'B','C','D','E','F','H' })) {
        "#### $($outcome.ID). $($outcome.Name)"
        ''
        '| P | Checkout | PSP | Consumer | Ads | Sales | EBIT / margin | NI | Net investment | Borrowing | Owner CF | PV |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in ($annual | Where-Object ID -eq $outcome.ID)) {
            $ads = if ([double]$row.Ads) { Number $row.Ads } else { '—' }
            "| $($row.Period) | $(Number $row.Checkout) | $(Number $row.PSP) | $(Number $row.Consumer) | $ads | $(Number $row.Revenue) | $(Number $row.EBIT)/$(Number ([double]$row.Margin*100) '0.0')% | $(Number $row.NetIncome) | $(Number $row.NetInvestment) | $(Number $row.Borrow) | $(Number $row.OwnerCF) | $(Number $row.PV) |"
        }
        ''
    }
)
Write-Table '03-refute-schedules.md' $schedules

$terminal = @(
    '| ID | R | NOPAT reinvested | P11 NOPAT | P11 NI | P11 investment | P11 borrowing | P11 owner CF | P1–10 PV | Terminal PV | Equity per share |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in ($final | Where-Object { $_.ID -in 'B','C','D','E','F','H' })) {
        $investmentRate = Number (100*$terminalGrowth/[double]$row.R)
        $reconstructed = ([double]$row.ExplicitPV+[double]$row.TerminalPV+$excessAssets)/$shares
        if ([math]::Abs([double]$row.Value-$reconstructed) -gt .00001) { throw "Terminal and annual schedules fail to reconcile for $($row.ID)." }
        "| $($row.ID) | $(Number ([double]$row.R*100))% | $investmentRate% | $(Number $row.TerminalNOPAT) | $(Number $row.TerminalNI) | $(Number $row.TerminalInvestment) | $(Number $row.TerminalBorrow) | $(Number $row.TerminalOCF) | $(Number $row.ExplicitPV) | $(Number $row.TerminalPV) | $(Number $row.Value) |"
    }
)
Write-Table '03-refute-terminal.md' $terminal

$sensitivity = @(
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in ($final | Where-Object ID -ne 'G')) {
        "| $($row.ID) | $(Number $row.Lower) | $(Number $row.Higher) | $(Number $row.NoBorrow) | $(Number $row.Peak) |"
    }
)
Write-Table '03-refute-sensitivities.md' $sensitivity

$log = @(
    '| Finding | ID | Probability before → after | Value before → after |'
    '|---|---|---|---|'
    foreach ($row in $changes) {
        $priorValue = if ($row.PriorValue) { Number $row.PriorValue } else { '—' }
        $priorProbability = if ($row.PriorProbability) { Number $row.PriorProbability } else { '0.00' }
        "| $($row.Finding) | $($row.ID) | $priorProbability → $(Number $row.NewProbability) | $priorValue → $(Number $row.NewValue) |"
    }
)
Write-Table '03-refute-change-log.md' $log

$weighted = [decimal]0
$outcomes = @(
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($row in $final) {
        $value = [math]::Round([decimal]$row.Value,2,[MidpointRounding]::AwayFromZero)
        $weighted += [decimal]$row.Probability*$value
        "| $($row.ID) | $($row.Name) | $(Number $row.Probability) | $(Number $value) |"
    }
)
Write-Table '03-refute-outcome-table.md' $outcomes
if ([math]::Abs([double]$media.P5-47.5)/47.5 -gt 0.25 -or [math]::Abs([double]$media.P10-62.3)/62.3 -gt 0.25) { throw 'H is outside its size anchors.' }
foreach ($part in @($diagnostic,$work,$schedules,$terminal,$sensitivity,$log,$outcomes)) {
    $part
    ''
}
"Weighted fair value $(Number $weighted) (before final rounding: $weighted)"
