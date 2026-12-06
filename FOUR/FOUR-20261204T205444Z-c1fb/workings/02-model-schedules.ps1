$ErrorActionPreference = 'Stop'

# Present the unrounded DCF outputs. Rerun 02-model-dcf.ps1 -WriteSchedules first.
$output = [System.Collections.Generic.List[string]]::new()
$terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-final-terminal.csv')
$summary = Import-Csv (Join-Path $PSScriptRoot '02-model-final-values.csv')
foreach ($id in 'A','B','C','D') {
    $output.Add("### $id")
    $output.Add('')
    $schedule = Import-Csv (Join-Path $PSScriptRoot "02-model-final-$id.csv")
    $output.Add('| P | Core / expansion volume bn | Pay net / TFS / sub | Network | Gross | Net | Direct costs | OH / SBC | D&A | EBIT | Gross % | Net % |')
    $output.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $schedule) {
        $direct = [decimal]$row.DirectPay + [decimal]$row.DirectTFS + [decimal]$row.DirectSub
        $output.Add(('| {0} | {1:N0} / {2:N0} | {3:N0} / {4:N0} / {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:N0} | {10:N0} / {11:N0} | {12:N0} | {13:N0} | {14:N1} | {15:N1} |' -f $row.Period,[decimal]$row.VolumeCore,[decimal]$row.VolumeIntl,[decimal]$row.PayNet,[decimal]$row.TFS,[decimal]$row.Subs,[decimal]$row.Network,[decimal]$row.Gross,[decimal]$row.Net,$direct,[decimal]$row.Overhead,[decimal]$row.SBC,[decimal]$row.DA,[decimal]$row.EBIT,([decimal]$row.MarginGross*100),([decimal]$row.MarginNet*100)))
    }
    $output.Add('')
    $output.Add('| P | Interest / tax | Pref. / minority | NI common | Hard / software capex | WC | Other | Net debt change | FCFE | PV | Operating IC | Debt / operating equity |')
    $output.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $schedule) {
        $output.Add(('| {0} | {1:N0} / {2:N0} | {3:N0} / {4:N0} | {5:N0} | {6:N0} / {7:N0} | {8:N0} | {9:N0} | {10:N0} | {11:N0} | {12:N0} | {13:N0} | {14:N0} / {15:N0} |' -f $row.Period,[decimal]$row.Interest,[decimal]$row.Tax,[decimal]$row.Preferred,[decimal]$row.Minority,[decimal]$row.Common,[decimal]$row.Tangible,[decimal]$row.SoftwareCapex,[decimal]$row.WCInvestment,[decimal]$row.Other,[decimal]$row.NetBorrow,[decimal]$row.FCFE,[decimal]$row.PV,[decimal]$row.Capital,[decimal]$row.Debt,[decimal]$row.OperatingEquity))
    }
    $output.Add('')
    $output.Add('| P | Operating cash | Trade WC | Net equipment | Net software | Customer assets | Acq. intangibles / goodwill | Other net operating assets |')
    $output.Add('|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $schedule) {
        $output.Add(('| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} / {7:N0} | {8:N0} |' -f $row.Period,[decimal]$row.OperatingCash,[decimal]$row.TradeWC,[decimal]$row.Equipment,[decimal]$row.Software,[decimal]$row.CustomerAssets,[decimal]$row.Purchased,[decimal]$row.Goodwill,[decimal]$row.OtherNetAssets))
    }
    $output.Add('')
    $term = $terminal | Where-Object Id -eq $id
    $last = $schedule[9]
    $fifth = $schedule[4]
    $output.Add(('P5/P10 gross: {0:N0}/{1:N0}. P10 growth {2:P2}. P10 ROIC-basis incremental net investment {3:N0}, including mature distribution addition {4:N0}. P11 NOPAT {5:N1}, common income {6:N1}, net investment {7:N1}, borrowing {8:N1}, FCFE {9:N1}. Explicit PV {10:N1}, terminal PV {11:N1}, net excess {12:N1}. Value per share {13:N2}.' -f [decimal]$fifth.Gross,[decimal]$last.Gross,[decimal]$last.GrossGrowth,[decimal]$last.NetInvestment,[decimal]$last.MatureDistribution,[decimal]$term.TerminalNopat,[decimal]$term.TerminalCommon,[decimal]$term.TerminalInvestment,[decimal]$term.TerminalBorrow,[decimal]$term.TerminalFCFE,[decimal]$term.PresentExplicit,[decimal]$term.PresentTerminal,[decimal]$term.Excess,[decimal]$term.Value))
    $output.Add('')
}
$output.Add('| ID | Prob. | Value | Unfloored | -100 bp | +100 bp | No new borrowing | P7 ratios |')
$output.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $summary) {
    $output.Add(('| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} |' -f $row.Id,[decimal]$row.Probability,[decimal]$row.Value,[decimal]$row.Unfloored,[decimal]$row.Less100,[decimal]$row.Plus100,[decimal]$row.NoDebt,[decimal]$row.Held))
}
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$output

