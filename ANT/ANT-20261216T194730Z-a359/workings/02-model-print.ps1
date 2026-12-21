[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$summary = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -ReturnModel
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$lines = [System.Collections.Generic.List[string]]::new()
function F([decimal]$n) { '{0:F1}' -f $n }
function T([decimal]$n) { '{0:F2}' -f $n }
function Seq($args2) { ($args2 | ForEach-Object { F $_ }) -join '/' }
$lines.Add('# Anthropic model schedules')
$lines.Add('')
$lines.Add('USD billions, except prices per share and operating margins. Grouped values follow column order.')
$lines.Add('')
$lines.Add('| ID | Last period | Revenue at P5/P10 | Last growth | Last EBIT margin | Terminal sales/NOPAT/NI | Reinvestment/borrow | Terminal FCFE/TV | PV explicit/PV terminal | Equity/unfloored per share |')
$lines.Add('|---|---:|---|---:|---:|---|---|---|---|---|')
foreach ($c in $summary.Cases | Where-Object ID -ne X) {
    $final = $c.Rows[$c.Last-1]
    $lines.Add("| $($c.ID) | $($c.Last) | $(Seq @($c.Rev5,$c.Rev10)) | $('{0:P1}' -f $final.Growth) | $('{0:P1}' -f $final.Margin) | $(Seq @($c.TermRevenue,$c.TermNOPAT,$c.TermNI)) | $(Seq @($c.TermInvestment,$c.TermBorrow)) | $(Seq @($c.TermFCFE,$c.TV)) | $(Seq @($c.PvFCFE,$c.PvTV)) | $(F $c.EquityRaw)/$(T $c.Raw) |")
}
$lines.Add('')
$lines.Add('| ID | Base less 100 bp | Base plus 100 bp | No new borrowing | Pre-fade ratios | P | Base |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|')
foreach ($c in $values) {
    $lines.Add("| $($c.ID) | $(T $c.Minus100) | $(T $c.Plus100) | $(T $c.NoBorrow) | $(T $c.PreFade) | $(T $c.P) | $(T $c.Value) |")
}
$lines.Add('')
foreach ($c in $summary.Cases | Where-Object ID -ne X) {
    $cash = [decimal]0
    $minCash = [decimal]0
    foreach ($row in $c.Rows) { $cash += $row.FCFE; $minCash = [math]::Min($minCash,$cash) }
    $annual = ($c.Rows[0].Revenue-[decimal]7.70*15/31)*365/350
    $lines.Add("## $($c.ID) $($c.Name)")
    $lines.Add('')
    $lines.Add("2027 calendar forecast $(F $annual). Peak cumulative FCFE shortfall $(F (-$minCash)).")
    $lines.Add('')
    $lines.Add('| P | Usage/subs | Rev | Compute/pay/SBC/sales/admin | EBIT % | Interest/tax/NI | D&A/capex/ΔWC/other | Borrow/owner CF | NWC/PP&E/other assets | Debt/equity |')
    $lines.Add('|---:|---|---:|---|---:|---|---|---|---|---|')
    foreach ($x in $c.Rows) {
        $m = '{0:F1}' -f ($x.Margin*100)
        $lines.Add("| $($x.P) | $(Seq @($x.Consumption,$x.Subscription)) | $(F $x.Revenue) | $(Seq @($x.Compute,$x.Labour,$x.SBC,$x.Sales,$x.Admin)) | $m | $(Seq @($x.Interest,$x.Tax,$x.NetIncome)) | $(Seq @($x.DA,$x.Capex,$x.WCChange,$x.OtherInvest)) | $(Seq @($x.NetBorrow,$x.FCFE)) | $(Seq @($x.NWC,$x.PPE,$x.OtherAssets)) | $(Seq @($x.Debt,$x.BookEquity)) |")
    }
    $lines.Add('')
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-tables.md') -Encoding utf8
$lines
