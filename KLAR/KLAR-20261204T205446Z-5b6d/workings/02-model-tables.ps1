param([string]$Source = (Join-Path $PSScriptRoot '02-model-final-results.txt'))

$ErrorActionPreference = 'Stop'
$lines = Get-Content -LiteralPath $Source

function DecimalText([decimal]$value, [int]$places = 0) {
    $value.ToString("F$places", [cultureinfo]::InvariantCulture)
}

function MarkdownRow($values) {
    '| ' + ($values -join ' | ') + ' |'
}

foreach ($id in @('K1','K2','K3')) {
    $opStart = [array]::IndexOf($lines, "$id operating schedule")
    $balanceStart = [array]::IndexOf($lines, "$id cash and balance schedule")
    if ($opStart -lt 0 -or $balanceStart -lt 0) { throw "Missing final schedules for $id." }
    $op = @($lines[($opStart + 1)..($opStart + 11)] | ConvertFrom-Csv)
    $balance = @($lines[($balanceStart + 1)..($balanceStart + 11)] | ConvertFrom-Csv)

    "### $id income and owner cash flow"
    ''
    '| P | GMV | Revenue | Growth % | Processing | Credit | Funding | Cash overhead | SBC | D&A | Operating income | Margin % | Tax | Common earnings | Capex | NWC use | Other investment | FCFE | PV of FCFE |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($i in 0..9) {
        $o = $op[$i]
        $b = $balance[$i]
        $overhead = [decimal]$o.Tech + [decimal]$o.Sales + [decimal]$o.Service + [decimal]$o.Admin
        $values = @($o.Period, $o.GMV, $o.Revenue, ([decimal]$o.Growth * 100), $o.Processing,
            $o.Credit, $o.Funding, $overhead, $o.SBC, $o.DA, $o.Operating, ([decimal]$o.Margin * 100),
            $o.Tax, $o.CommonNI, $b.Capex, $b.WCInv, $b.OtherReinv, $b.FCFE, $b.PV)
        $formatted = for ($j = 0; $j -lt $values.Count; $j++) {
            $places = if ($j -in @(3,11)) { 1 } else { 0 }
            DecimalText $values[$j] $places
        }
        MarkdownRow $formatted
    }
    ''
    "### $id operating balance sheet"
    ''
    '| P | Liquid assets | Loans | Other assets | Assets | Deposits | Bank debt | Other op. liabilities | Non-common equity | Common equity | RWA | Required CET1 |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($b in $balance) {
        $otherAssets = [decimal]$b.Assets - [decimal]$b.Liquidity - [decimal]$b.Loans
        $otherLiab = [decimal]$b.Accrual + [decimal]$b.Merchants + [decimal]$b.OtherLiab
        $values = @($b.Period, $b.Liquidity, $b.Loans, $otherAssets, $b.Assets, $b.Deposits,
            $b.BankDebt, $otherLiab, $b.Noncommon, $b.Common, $b.RWA, $b.RequiredCET1)
        MarkdownRow ($values | ForEach-Object { DecimalText $_ })
    }
    ''
    'Checkpoint diagnostics, USD millions except volume in millions of purchases'
    ''
    'P,Purchases,USGMV,PayLaterGMV,FairFinancingGMV,PayInFullGMV,Merchant,Consumer,Subscription,Advertising,LoanInterest,LiquidityInterest,LoanSales,Tech,Sales,Service,Admin'
    foreach ($i in @(0,4,9)) {
        $o = $op[$i]
        $names = @('Period','Purchases','USGMV','PL','FF','Full','Merchant','Consumer','Subscription','Advertising',
            'LoanInterest','LiquidityInterest','LoanSales','Tech','Sales','Service','Admin')
        ($names | ForEach-Object { DecimalText $o.$_ }) -join ','
    }
    ''
}
$lines | Where-Object { $_ -like 'Opening balance:*' }
