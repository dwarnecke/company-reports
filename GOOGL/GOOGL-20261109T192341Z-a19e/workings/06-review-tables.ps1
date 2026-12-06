$ErrorActionPreference = 'Stop'

# Presentation-only formatter for the independently recomputed Review schedules.
# Calculation inputs and formulas remain at the top of 06-review-recompute.ps1.
$lines = & "$PSScriptRoot\06-review-recompute.ps1"

function Parse-Line([string]$line) {
    $result = [ordered]@{}
    foreach ($part in ($line -split '\|')) {
        if ($part -match '=') {
            $pair = $part -split '=', 2
            $result[$pair[0]] = $pair[1]
        }
    }
    return $result
}

function Bn([string]$value) {
    return ([decimal]$value / [decimal]1000).ToString('0.000')
}

foreach ($id in 'O1','O2','O3','O4','O5') {
    "### $id"
    '| Period end | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($line in $lines | Where-Object { $_ -like "SCHEDULE|$id|*" }) {
        $p = Parse-Line $line
        $period = ($line -split '\|')[2]
        "| $period ($($p.End)) | $(Bn $p.Revenue) | $(Bn $p.NI) | $(Bn $p.DA) | $(Bn $p.Capex) | $(Bn $p.WC) | $(Bn $p.Other) | $(Bn $p.Borrow) | $(Bn $p.OwnerCash) | $(Bn $p.PV) |"
    }
    ''
}

'### Terminal and valuation reconciliation'
'| ID | P11 revenue | P11 NI | P11 D&A | P11 capex | P11 WC | P11 other | P11 borrowing | P11 owner cash | Terminal value | PV terminal | PV P1-P10 | Excess assets | NCI | Equity value | Per share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in 'O1','O2','O3','O4','O5') {
    $check = Parse-Line (@($lines | Where-Object { $_ -like "CHECK|$id|*" })[0])
    $term = Parse-Line (@($lines | Where-Object { $_ -like "TERMINAL|$id|*" })[0])
    "| $id | $(Bn $term.Revenue) | $(Bn $term.NI) | $(Bn $term.DA) | $(Bn $term.Capex) | $(Bn $term.WC) | $(Bn $term.Other) | $(Bn $term.Borrow) | $(Bn $term.OwnerCash) | $(Bn $term.TV) | $(Bn $check.PvTerminal) | $(Bn $check.PvExplicit) | 291.242 | (6.900) | $(Bn $check.UnflooredEquity) | $(([decimal]$check.Recomputed).ToString('0.000000')) |"
}
