param([string]$Version='final')
$ErrorActionPreference='Stop'
$here=Split-Path -Parent $PSCommandPath
$plans=Import-Csv (Join-Path $here "02-model-$Version-schedules.csv")
$values=Import-Csv (Join-Path $here "02-model-$Version-valuation.csv")
$variants=Import-Csv (Join-Path $here "02-model-$Version-sensitivity.csv")
if ($plans.Count -ne 100) { throw 'Expected 100 forecast rows.' }
function N($value) { return ([decimal]$value).ToString('0') }
function P($value) { return ([decimal]$value*100).ToString('0.0') }
function Money($value) { return ([decimal]$value).ToString('0.00') }
$md=foreach ($group in ($plans | Group-Object ID)) {
    $v=$values | Where-Object ID -eq $group.Name
    "### $($group.Name) $($v.Name)"
    ''
    '| P | Compute / adjacent / fab | EBIT % | NI | D&A | Capex | WC / other / borrow | Owner CF | PV CF | End IC / debt / equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($a in $group.Group) {
        $check=[decimal]$a.InvestedCapital-[decimal]$a.Debt-[decimal]$a.OwnerEquity
        if ([Math]::Abs($check) -gt [decimal]0.000001) { throw "Operating balance mismatch at $($a.ID) P$($a.Period)" }
        $ocf=[decimal]$a.NetCommon+[decimal]$a.DA-[decimal]$a.Capex-[decimal]$a.WCInvestment-[decimal]$a.OtherInvestment+[decimal]$a.NetBorrowing
        if ([Math]::Abs($ocf-[decimal]$a.OCF) -gt [decimal]0.000001) { throw "Cash flow mismatch at $($a.ID) P$($a.Period)" }
        "| $($a.Period) | $(N $a.Compute) / $(N $a.Adjacent) / $(N $a.Foundry) | $(P $a.Margin) | $(N $a.NetCommon) | $(N $a.DA) | $(N $a.Capex) | $(N $a.WCInvestment) / $(N $a.OtherInvestment) / $(N $a.NetBorrowing) | $(N $a.OCF) | $(N $a.PresentOCF) | $(N $a.InvestedCapital) / $(N $a.Debt) / $(N $a.OwnerEquity) |"
    }
    ''
    "At terminal year, sales $(N $v.TerminalSales), NOPAT $(N $v.TerminalNopat), net to common $(N $v.TerminalNet), net investment $(N $v.TerminalInvest), borrowing $(N $v.TerminalBorrow), owner cash flow $(N $v.TerminalCf), and terminal value $(N $v.TerminalValue). PV of explicit years $(N $v.PvPeriods), PV of terminal $(N $v.PvTerminal), unfloored equity $(N $v.UnflooredEq), and per share $(Money $v.UnflooredPerShare) before floor, $(Money $v.Value) after floor."
    ''
}
$md | Set-Content (Join-Path $here "02-model-$Version-tables.md") -Encoding UTF8
$weighted=[decimal]0
foreach ($v in $values) { $weighted += [decimal]$v.Probability*[decimal]$v.Value }
$weighted
$values | Select-Object ID,Name,Probability,@{n='Value';e={ Money $_.Value }},@{n='Raw';e={ Money $_.UnflooredPerShare }},@{n='Margin';e={ P $_.LastMargin }} | Format-Table -AutoSize
$variants | Select-Object ID,@{n='LowRate';e={ Money $_.LowRate }},@{n='HighRate';e={ Money $_.HighRate }},@{n='NoBorrow';e={ Money $_.NoBorrow }},@{n='PreFade';e={ Money $_.PreFade }} | Format-Table -AutoSize
