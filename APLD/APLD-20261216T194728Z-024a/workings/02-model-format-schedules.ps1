param([switch]$NoWrite)
$ErrorActionPreference = 'Stop'
$culture = [System.Globalization.CultureInfo]::InvariantCulture
function F([decimal]$N) { if ($N -lt 0d) { return '(' + (-$N).ToString('0.00',$culture) + ')' }; return $N.ToString('0.00',$culture) }
function M([decimal]$N) { return $N.ToString('0',$culture) }
$text = [System.Collections.Generic.List[string]]::new()
foreach ($id in 'A','B','C','D','F') {
    $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot ("02-model-schedule-" + $id + ".csv"))
    $text.Add("### " + $id)
    $text.Add('')
    $text.Add('| P | IT MW | HPC rent | HPC fit-out and recovery | Legacy | CHRN | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC investment | Other | Net borrowing | Owner CF |')
    $text.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) {
        $values = @($row.P,(M $row.MW),(F $row.HpcRent),(F ([decimal]$row.Fitout+[decimal]$row.Recovery)),(F $row.Legacy),(F $row.Cloud),(F $row.Sales),(F $row.EBIT),(F $row.Interest),(F $row.CashTax),(F $row.NICommon),(F $row.DA),(F $row.Capex),(F $row.WCI),(F $row.OtherInvestment),(F $row.NetBorrow),(F $row.OCF))
        $text.Add('| ' + ($values -join ' | ') + ' |')
    }
    $text.Add('')
    $text.Add('| P | Net property | Cash | Net WC and other | Operating assets net | Senior debt | Preferred and NCI | Common book equity |')
    $text.Add('|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) {
        $values = @($row.P,(F $row.ClosePP),(F $row.ClosingCash),(F ([decimal]$row.ClosingWC+[decimal]$row.CloseOther)),(F $row.Assets),(F $row.Debt),(F ([decimal]$row.Mac+[decimal]$row.OtherPref+[decimal]$row.NCI)),(F $row.Equity))
        $text.Add('| ' + ($values -join ' | ') + ' |')
    }
    $text.Add('')
    $p7=$rows[6]; $p5=$rows[4]; $p10=$rows[9]
    $p5Norm=$p5.NormRevenue; $p10Norm=$p10.NormRevenue; $p10Growth=$p10.NormGrowth
    $text.Add("P5 normalized $p5Norm, P10 normalized $p10Norm, P10 normalized growth $p10Growth")
    $text.Add("P7 ratios EBIT $($p7.Margin), capex $([decimal]$p7.Capex/[decimal]$p7.Sales), DA $([decimal]$p7.DA/[decimal]$p7.Sales), NWC $([decimal]$p7.ClosingWC/[decimal]$p7.Sales)")
    $text.Add("Annual margins " + (($rows | ForEach-Object { F (100*[decimal]$_.Margin) }) -join ', '))
    $text.Add('')
}
if (-not $NoWrite) { $text | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') }
$text

