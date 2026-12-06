param([switch] $Export)

$ErrorActionPreference = 'Stop'
$Ids = @('R', 'B', 'C', 'G')
$QuarterlyRevenue = [decimal]5.820364
$ResearchRevenue = @{R = @(33.5, 49.5); B = @(30.8, 40.1); C = @(24.5, 26.5); G = @(35.0, 58.6)}
$Audit = Import-Csv (Join-Path $PSScriptRoot '03-refute-audit.csv')

function Format-Amounts([decimal[]] $Amounts) {
    ($Amounts | ForEach-Object { $_.ToString('0.000', [Globalization.CultureInfo]::InvariantCulture) }) -join ' / '
}

$Schedule = @(
    '| ID / period | Revenue / common NI | Capex / D&A | DTA / NWC investment / bills borrowing | Owner cash / PV | Assets / liabilities / equity |',
    '|---|---:|---:|---:|---:|---:|'
)
$Terminal = @(
    '| ID | Terminal NOPAT / common NI | Net investment / bills borrowing | Terminal owner cash / terminal value | Explicit PV / terminal PV |',
    '|---|---:|---:|---:|---:|'
)
foreach ($Id in $Ids) {
    $New = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-$Id.csv"))
    $Old = @(Import-Csv (Join-Path $PSScriptRoot "02-model-$Id.csv"))
    $First = $New[0]
    $Last = $New[-1]
    $LastMargin = [decimal]$Last.Margin
    $LastGrowth = [decimal]$Last.Revenue / [decimal]$New[-2].Revenue - 1
    $MarginalOp = ([decimal]$Last.Op - [decimal]$First.Op) / ([decimal]$Last.Revenue - [decimal]$First.Revenue)
    $AboveRunRate = [decimal]$First.Revenue / (4 * $QuarterlyRevenue) - 1
    $SizeGap5 = [decimal]$New[4].Revenue / [decimal]$ResearchRevenue[$Id][0] - 1
    $SizeGap10 = [decimal]$New[9].Revenue / [decimal]$ResearchRevenue[$Id][1] - 1
    $OtherCoreShare10 = [decimal]$New[9].Global / [decimal]$New[9].Revenue
    '{0}: last margin {1:P2}, last growth {2:P2}, incremental operating profit per gross revenue dollar {3:P2}, P1 vs Q3 annualized {4:P2}, size gaps {5:P2}/{6:P2}, P10 share outside core {7:P2}' -f $Id, $LastMargin, $LastGrowth, $MarginalOp, $AboveRunRate, $SizeGap5, $SizeGap10, $OtherCoreShare10
    if ($Id -eq 'G') {
        'G P12 outside-core {0:N6} / {1:N6} = {2:P4}' -f [decimal]$New[11].Global, [decimal]$New[11].Revenue, ([decimal]$New[11].Global / [decimal]$New[11].Revenue)
    }
    $LargestLaterChange = [decimal]0
    for ($Index = 0; $Index -lt $New.Count; $Index++) {
        $Row = $New[$Index]
        $Prior = $Old[$Index]
        if ($Index -lt 4) {
            $Schedule += ('| {0} / {1} | {2} | {3} | {4} | {5} | {6} |' -f $Id, $Row.Period,
                (Format-Amounts @($Row.Revenue, $Row.NetIncome)), (Format-Amounts @($Row.Capex, $Row.DA)),
                (Format-Amounts @($Row.DTA, $Row.WC, $Row.Borrow)), (Format-Amounts @($Row.CF, $Row.PV)),
                (Format-Amounts @($Row.Assets, $Row.Liabilities, $Row.Equity)))
        } else {
            $Change = [math]::Abs([decimal]$Row.CF - [decimal]$Prior.CashFlow)
            $LargestLaterChange = [math]::Max($LargestLaterChange, $Change)
        }
    }
    'Largest absolute later annual cash change {0:N9}' -f $LargestLaterChange
    $Val = $Audit | Where-Object ID -eq $Id
    $Terminal += ('| {0} | {1} | {2} | {3} | {4} |' -f $Id, (Format-Amounts @($Val.NOPAT, $Val.TerminalNI)),
        (Format-Amounts @($Val.NetInvestment, $Val.TerminalBorrow)), (Format-Amounts @($Val.TerminalCash, $Val.TV)),
        (Format-Amounts @($Val.ExpPV, $Val.TVPV)))
}
if ($Export) {
    @('## Corrected opening years', '') + $Schedule + @('', '## Corrected terminal and present values', '') + $Terminal |
        Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-changed-schedules.md')
}
$Schedule
$Terminal
