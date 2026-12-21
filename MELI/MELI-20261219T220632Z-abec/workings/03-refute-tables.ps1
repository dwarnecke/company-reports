Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$schedules=Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$terminal=Import-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv')
$values=Import-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv')
$consensus=Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$targets=@{A=76d,120d; B=91d,157d; C=54d,69d; D=63d,92d}
function F([string]$n) { '{0:F2}' -f [decimal]$n }

$output=@(
    '### Revised income and owner cash flow, USD billions'
    ''
    '| ID–P | Revenue | EBIT | Interest / FX / tax | NI | D&A / capex | WC / other investment | Borrowing | Owner cash / PV |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($a in $schedules) {
        '| {0}–{1} | {2} | {3} | {4} / {5} / {6} | {7} | {8} / {9} | {10} / {11} | {12} | {13} / {14} |' -f $a.ID,$a.Period,(F $a.Revenue),(F $a.EBIT),(F $a.Interest),(F $a.FX),(F $a.Tax),(F $a.NI),(F $a.DA),(F $a.Capex),(F $a.WCInvestment),(F $a.OtherInvestment),(F $a.Borrow),(F $a.Owner),(F $a.PV)
    }
    ''
    '### Revised operating balance sheet, USD billions'
    ''
    '| ID–P | Plant | Commerce WC / payments WC / cash reserve | Gross loans / allowance / operating loan funding | Net loans | Other net assets | Capital | Debt / equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($a in $schedules) {
        '| {0}–{1} | {2} | {3} / {4} / {5} | {6} / {7} / {8} | {9} | {10} | {11} | {12} / {13} |' -f $a.ID,$a.Period,(F $a.Plant),(F $a.CommerceWC),(F $a.Payment),(F $a.Reserve),(F $a.Gross),(F $a.Allowance),(F $a.Fund),(F $a.Loans),(F $a.Other),(F $a.Capital),(F $a.Debt),(F $a.Equity)
    }
    ''
    '### Terminal bridge, USD billions'
    ''
    '| ID | R | P11 NOPAT / NI | P11 investment / borrowing | P11 owner cash | Terminal value / PV | Explicit PV | Excess assets |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($a in $terminal) {
        '| {0} | {1:P2} | {2} / {3} | {4} / {5} | {6} | {7} / {8} | {9} | {10} |' -f $a.ID,[decimal]$a.R,(F $a.NOPAT),(F $a.NI),(F $a.Investment),(F $a.Borrow),(F $a.Owner),(F $a.TV),(F $a.PVTV),(F $a.PVExplicit),(F $a.Excess)
    }
    ''
    '### Workings'
    ''
    '| Outcome | Modeled value | Recomputed before findings | Recomputed after findings |'
    '|---|---:|---:|---:|'
    foreach ($a in $values) { '| {0} | ${1} | ${1} | ${2} |' -f $a.ID,(F $a.Legacy),(F $a.Final) }
    ''
    '### Consensus'
    ''
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    foreach ($a in $consensus) {
        '| {0} | Consensus rebased | {1:F3} | {2:F3} | ${3} |' -f $a.Period,[decimal]$a.ConsensusRevenue,[decimal]$a.ConsensusNI,(F $a.ConsensusEPS)
        '| {0} | Probability-weighted | {1:F3} | {2:F3} | ${3} |' -f $a.Period,[decimal]$a.WeightedRevenue,[decimal]$a.WeightedNI,(F $a.WeightedEPS)
        '| {0} | A, Ecosystem Compounds | {1:F3} | {2:F3} | ${3} |' -f $a.Period,[decimal]$a.ARevenue,[decimal]$a.ANI,(F $a.AEPS)
    }
    ''
    '### Sensitivities, USD per share'
    ''
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |'
    '|---|---:|---:|---:|---:|'
    foreach ($a in $values | Where-Object ID -NE 'E') { '| {0} | ${1} | ${2} | ${3} | ${4} |' -f $a.ID,(F $a.RMinus),(F $a.RPlus),(F $a.NoBorrow),(F $a.Held) }
    ''
    '### Outcome table'
    ''
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($a in $values) { '| {0} | {1} | {2:F2} | ${3} |' -f $a.ID,$a.Name,[decimal]$a.Probability,(F $a.Final) }
    ''
    '### Change log'
    ''
    '| Finding | ID | Probability before → after | Value before → after |'
    '|---|---|---:|---:|'
    $before='Legacy','AfterF1','AfterF2','AfterF3'
    $after='AfterF1','AfterF2','AfterF3','Final'
    foreach ($i in 0..3) {
        foreach ($a in $values | Where-Object ID -NE 'E') {
            $from=$before[$i]; $to=$after[$i]
            if ((F $a.$from) -ne (F $a.$to)) {
                '| F{0} | {1} | {2:F2} → {2:F2} | ${3} → ${4} |' -f ($i+1),$a.ID,[decimal]$a.OriginalProbability,(F $a.$from),(F $a.$to)
            }
        }
    }
    foreach ($a in $values | Where-Object { [decimal]$_.Probability -ne [decimal]$_.OriginalProbability }) {
        '| F5 | {0} | {1:F2} → {2:F2} | ${3} → ${3} |' -f $a.ID,[decimal]$a.OriginalProbability,[decimal]$a.Probability,(F $a.Final)
    }
)
$output | Set-Content (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
$output

