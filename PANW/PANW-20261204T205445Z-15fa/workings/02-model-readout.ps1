param([switch]$WriteSchedules)
. (Join-Path $PSScriptRoot '02-model-dcf.ps1') -WriteSchedules:$WriteSchedules

$historyInputs = @(
    @{Year='FY25'; Assets=23576; Liabilities=15752; Liquid=8459; Call=0; Debt=0; Legal=146; QRadar=514}
    @{Year='FY26'; Assets=48460; Liabilities=20968; Liquid=7906; Call=153; Debt=1774; Legal=151; QRadar=206}
)
$historicalCapital = foreach ($item in $historyInputs) {
    $capital = [decimal]$item.Assets - [decimal]$item.Liquid - [decimal]$item.Call + $config.MinimumCash -
        [decimal]$item.Liabilities + [decimal]$item.Debt + [decimal]$item.Legal + [decimal]$item.QRadar
    Write-Host "$($item.Year) operating capital $capital"
    $capital
}
$averageCapital = ($historicalCapital[0] + $historicalCapital[1]) / [decimal]2
$normalizedTax = 1 - $settings.Tax
Write-Host ('FY26 operating return / pre-purchased-amortization return: ' +
    (Format-Row @(([decimal]100*695*$normalizedTax/$averageCapital),([decimal]100*1335*$normalizedTax/$averageCapital))))
Write-Host ('TTM EBIT / pre-purchased-amortization EBIT on opening capital: ' +
    (Format-Row @(([decimal]100*482*$normalizedTax/$open.Capital),([decimal]100*1365*$normalizedTax/$open.Capital))))

function Get-Compact([decimal[]]$Values) {
    ($Values | ForEach-Object { ('{0:0.00}' -f ($_/[decimal]1000)) }) -join '/'
}

$market = [decimal]146979
for ($i=0; $i -lt 10; $i++) { $market *= [decimal]1.07 }
$output = [System.Collections.Generic.List[string]]::new()
$output.Add('# Compact model schedules')
foreach ($result in $base) {
    if (!$result.Terminal) { continue }
    $output.Add('')
    $output.Add("### $($result.Id) $($result.Name)")
    $output.Add('')
    $output.Add('| P | Network/Cortex/Idira/Other/Compute | Revenue | Direct/R&D/Selling/G&A/SBC | EBIT % | EBIT/Interest/Tax/NI | D&A/Capex/∆WC/OtherInv | New debt/FCFE | Op assets/Liab/Debt/Equity |')
    $output.Add('|' + (' ---: |' * 9))
    foreach ($row in $result.Rows) {
        $parts = @(
            $row.Year,
            (Get-Compact @($row.Network,$row.Cortex,$row.Idira,$row.Other,$row.Compute)),
            (Get-Compact @($row.Revenue)),
            (Get-Compact @($row.Direct,$row.RD,$row.SalesCost,$row.Admin,$row.SBC)),
            ('{0:0.0}%' -f (100*$row.Margin)),
            (Get-Compact @($row.EBIT,$row.Interest,$row.Taxes,$row.NI)),
            (Get-Compact @($row.DA,$row.Capex,$row.WCInvestment,$row.OtherInvest)),
            (Get-Compact @($row.Borrow,$row.FCFE)),
            (Get-Compact @($row.OpAssets,$row.OpLiab,$row.Debt,$row.Equity))
        )
        $output.Add('| ' + ($parts -join ' | ') + ' |')
    }
    $t = $result.Terminal
    $last = $result.Rows[-1]
    $p10 = $result.Rows[9]
    $p5 = $result.Rows[4]
    $p5Gap = [decimal]100*($p5.Revenue/[decimal]$cases[$result.Id].Research[0]-1)
    $p10Gap = [decimal]100*($p10.Revenue/[decimal]$cases[$result.Id].Research[1]-1)
    $share = [decimal]100*($p10.Revenue-$p10.Segment[5]-$p10.Segment[7]-$p10.Segment[8])/$market
    $output.Add('')
    $output.Add('Comparison | P5 gap | P10 gap | P10 product share | P10 growth | last growth | last EBIT%')
    $output.Add((Format-Row @($result.Id,$p5Gap,$p10Gap,$share,([decimal]100*$p10.Growth),([decimal]100*$last.Growth),([decimal]100*$last.Margin))))
    $output.Add('Terminal | Revenue | EBIT | NOPAT | Interest | Tax | NI | D&A | Capex | WC investment | Other investment | Net investment | Borrow | FCFE | TV')
    $output.Add((Format-Row @($t.Year,$t.Revenue,$t.EBIT,$t.NOPAT,$t.Interest,$t.Tax,$t.NI,$t.DA,$t.Capex,
        $t.WCInvestment,$t.OtherInvest,$t.Investment,$t.Borrow,$t.FCFE,$t.Value)))
}
$destination = Join-Path $PSScriptRoot '02-model-compact-schedules.md'
$output | Set-Content -LiteralPath $destination -Encoding UTF8
$output
