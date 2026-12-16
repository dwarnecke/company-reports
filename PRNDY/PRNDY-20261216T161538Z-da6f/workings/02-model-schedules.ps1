[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$Culture = [Globalization.CultureInfo]::InvariantCulture
$Forecast = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-forecast.csv')
$Segments = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv')
$Fiscal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-stub.csv')
$Terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
$Assets = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-recovery.csv')
$Pools = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-pools.csv')

function Amount($Value, [string]$Format = '0') {
    ([decimal]$Value).ToString($Format,$Culture)
}

function Percent($Value, [string]$Format = '0.0') {
    (Amount ([decimal]$Value*100d) $Format) + '%'
}

function Total($Rows, [string]$Column) {
    $result = 0d
    foreach ($row in $Rows) { $result += [decimal]$row.$Column }
    $result
}

function MarkdownRow($Values) {
    '| ' + ($Values -join ' | ') + ' |'
}

$report = @(
    '# Final operating, cash flow and valuation schedules'
    ''
    'USD millions, except as indicated. Figures are rounded for display.'
    ''
    '## Fiscal bridge'
    ''
    '| ID | Region | FY27 Q1 actual | FY27 Q2 | FY27 H2 | FY27 full | FY28 Q1 | FY28 Q2 | P1 |'
    '|---|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($id in @('A','B','C')) {
        $f = @($Fiscal | Where-Object ID -eq $id)
        foreach ($row in $f) {
            MarkdownRow @($id,$row.Region,(Amount $row.Q1FY27),(Amount $row.Q2FY27),(Amount $row.H2FY27),
                (Amount $row.FY27),(Amount $row.Q1FY28),(Amount $row.Q2FY28),(Amount $row.P1))
        }
        MarkdownRow @($id,'Total',(Amount (Total $f 'Q1FY27')),(Amount (Total $f 'Q2FY27')),(Amount (Total $f 'H2FY27')),
            (Amount (Total $f 'FY27')),(Amount (Total $f 'Q1FY28')),(Amount (Total $f 'Q2FY28')),(Amount (Total $f 'P1')))
    }
    ''
    '## Revenue and operating costs'
    ''
    '| ID / P | Americas | Asia/ROW | Europe | Revenue | Volume / price | Gross % | A&P % | Structure % | SBC + reorg | EBIT | EBIT % |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $Forecast) {
        $s = @($Segments | Where-Object { $_.ID -eq $row.ID -and $_.Period -eq $row.Period })
        $rev = [decimal]$row.Revenue
        $split = if ($row.Period -eq '1') { 'stub' } else { "$(Percent $row.VolumeGrowth) / $(Percent $row.PriceGrowth)" }
        MarkdownRow @("$($row.ID)$($row.Period)", (Amount $s[0].Sales),(Amount $s[1].Sales),(Amount $s[2].Sales),
            (Amount $rev),$split,(Percent ([decimal]$row.Gross/$rev)),(Percent ([decimal]$row.Promo/$rev)),
            (Percent ([decimal]$row.Structure/$rev)),(Amount ([decimal]$row.SBC+[decimal]$row.Restructure)),
            (Amount $row.EBIT),(Percent $row.Margin '0.00'))
    }
    ''
    '## Normalized net income and owner cash flow'
    ''
    '| ID / P | Interest | Cash tax | NCI | Hybrid | NI common | D&A | Capex | Trade WC | Ageing | Other | Net borrowing | Owner CF | PV |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $Forecast) {
        MarkdownRow @("$($row.ID)$($row.Period)",(Amount $row.Interest),(Amount $row.CashTax),(Amount $row.Minority),
            (Amount $row.HybridCoupon),(Amount $row.NI),(Amount $row.DA),(Amount $row.Capex),(Amount $row.TradeInvestment),
            (Amount $row.AgingInvestment),(Amount $row.OtherReinvestment),(Amount $row.NewBorrow),(Amount $row.OwnerCF),(Amount $row.PV))
    }
    ''
    '## Operating balance sheet'
    ''
    '| ID / P | Trade WC | Ageing stock | Fixed capital | Other net capital | Invested capital | Senior + lease debt | Operating equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $Forecast) {
        MarkdownRow @("$($row.ID)$($row.Period)",(Amount $row.TradeClosing),(Amount $row.AgingClosing),
            (Amount $row.FixedClosing),(Amount $row.OtherClosing),(Amount $row.InvestedCapital),
            (Amount $row.DebtClosing),(Amount $row.OperatingEquity))
    }
    ''
    '## Terminal and value bridge'
    ''
    '| ID | Revenue | EBIT | NOPAT | Interest | Common NI | Capex | D&A | WC | Other | Net reinvestment | Borrowing | Owner CF | TV | PV of TV | PV of annual CF | Net excess assets |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $Terminal) {
        $valueColumns = @('TerminalSales','TerminalEbit','TerminalNOPAT','TerminalInterest','TerminalNI',
            'TerminalCapex','TerminalDA','TerminalWC','TerminalOther','TerminalInvestment','TerminalBorrow',
            'TerminalCF','TerminalValue','TerminalPV','ExplicitPV','NetBridge')
        MarkdownRow (@($row.ID) + @(foreach ($column in $valueColumns) { Amount $row.$column }))
    }
    ''
    '## Distress recovery inputs'
    ''
    '| Item | Base | Recovery | Recovery amount |'
    '|---|---:|---:|---:|'
    foreach ($row in $Assets) {
        MarkdownRow @($row.Item,(Amount $row.Base),(Percent $row.Recovery),(Amount $row.RecoveryAmount))
    }
    ''
    '## Product and market revenue checks'
    ''
    '| ID / P | US bottled | India | China | Travel retail | RTD |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($id in @('A','B','C')) {
        foreach ($period in @('1','5','7','8','9','10')) {
            $m = @($Pools | Where-Object { $_.ID -eq $id -and $_.Period -eq $period })
            MarkdownRow @("$id$period",(Amount (Total @($m | Where-Object Pool -eq 'US Bottled') 'Revenue')),
                (Amount (Total @($m | Where-Object Pool -eq 'India') 'Revenue')),
                (Amount (Total @($m | Where-Object Pool -eq 'China') 'Revenue')),
                (Amount (Total @($m | Where-Object Pool -like '*Travel') 'Revenue')),
                (Amount (Total @($m | Where-Object Pool -like '*RTD') 'Revenue')))
        }
    }
)
$report | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding utf8
$report
