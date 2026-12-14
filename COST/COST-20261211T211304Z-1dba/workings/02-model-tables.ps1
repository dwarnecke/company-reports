[CmdletBinding()]
param([switch]$Write)
$ErrorActionPreference = 'Stop'
$numberCulture = [System.Globalization.CultureInfo]::InvariantCulture

function Format-Number($value,[int]$decimals=2) {
    if ([string]::IsNullOrEmpty($value)) { return '-' }
    $number = [decimal]::Parse([string]$value,$numberCulture)
    $number.ToString("F$decimals",$numberCulture)
}

function Format-Rate($value) {
    if ([string]::IsNullOrEmpty($value)) { return '-' }
    $number = [decimal]::Parse([string]$value,$numberCulture)
    $number.ToString('P2',$numberCulture).Replace(' ','')
}

if ((Format-Number '1.234') -ne '1.23') { throw 'Known format check failed' }

$markdown = @(
    '# Costco model schedules'
    ''
    'December 11, 2026 valuation. USD billions except warehouses, rates and per-share values.'
    ''
    foreach ($id in @('A','B','C')) {
        $main = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
        $segments = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-segments-$id.csv")
        "## Outcome $id"
        ''
        '| P | Sites | U.S. sales / EBIT | Canada sales / EBIT | Other Intl. sales / EBIT | All sales | Fee / fuel / partner sales | COGS | SG&A | EBIT margin |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $main) {
            $geo = @($segments | Where-Object {$_.Period -eq $row.Period})
            if ($geo.Count -ne 3) { throw "Expected three segments for $id period $($row.Period)" }
            $cells = @(
                $row.Period; $row.Sites
                foreach ($part in $geo) { "$(Format-Number $part.Revenue) / $(Format-Number $part.EBIT)" }
                Format-Number $row.Revenue
                "$(Format-Number $row.Fees) / $(Format-Number $row.Gas) / $(Format-Number $row.Partner)"
                Format-Number $row.Cogs
                Format-Number $row.Sga
                Format-Rate $row.Margin
            )
            '| ' + ($cells -join ' | ') + ' |'
        }
        ''
        '| P | EBIT | Interest | Tax | NI to common | D&A | Capex | WC investment | Other investment | Net borrowing | Owner cash | PV |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $main) {
            $cells = @($row.Period; foreach ($field in @('Ebit','Interest','Tax','NI','Da','Capex','WcInvestment','OtherInvestment','NetBorrowing','Owner','PresentValue')) { Format-Number $row.$field })
            '| ' + ($cells -join ' | ') + ' |'
        }
        ''
        '| P | Operating cash | Net PP&E incl. finance leases | NWC | Other LT net | Operating assets | Operating liabilities | Financing debt | Operating equity | Invested capital |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $main) {
            $opLiab = [decimal]$row.Liab-[decimal]$row.Debt
            $cells = @(
                $row.Period
                foreach ($field in @('MinCash','Ppe','Nwc','LongNet','Assets')) { Format-Number $row.$field }
                Format-Number $opLiab
                foreach ($field in @('Debt','Equity','Invested')) { Format-Number $row.$field }
            )
            '| ' + ($cells -join ' | ') + ' |'
        }
        ''
    }
    '## Terminal and valuation'
    ''
    '| ID | Terminal revenue | Terminal EBIT | Terminal NOPAT | Terminal interest | Terminal NI | Net investment | Borrowing | Owner cash | Terminal value | PV terminal | PV explicit | Excess | Equity | Unfloored/share | Floored/share |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in (Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv'))) {
        $cells = @($row.ID; foreach ($field in @('TerminalRevenue','TerminalEbit','TerminalNopat','TerminalInterest','TerminalNi','TerminalInvestment','TerminalBorrowing','TerminalOwner','TerminalValue','TerminalPv','ExplicitPv','Excess','EquityValue','Unfloored','PerShare')) { Format-Number $row.$field })
        '| ' + ($cells -join ' | ') + ' |'
        if ($row.ID -eq 'D') { $distress = $row }
    }
    ''
    '| ID | Terminal D&A | Terminal WC investment | Terminal other investment | Implied terminal capex |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in (Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv') | Where-Object {$_.ID -ne 'D'})) {
        $cells = @($row.ID; foreach ($field in @('TerminalDa','TerminalWc','TerminalOther','TerminalCapex')) { Format-Number $row.$field })
        '| ' + ($cells -join ' | ') + ' |'
    }
    ''
    'Distress proceeds and claims in USD billions'
    ''
    '| Cash incl. cards | Other current recoveries | Long asset recoveries | Claims | Raw residual |'
    '|---:|---:|---:|---:|---:|'
    $distressCells = foreach ($field in @('RecoveryCash','RecoveryCurrent','RecoveryNoncurrent','RecoveryLiabilities','RawResidual')) {
        Format-Number $distress.$field
    }
    '| ' + ($distressCells -join ' | ') + ' |'
    ''
)
if ($Write) { Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Value $markdown -Encoding UTF8 }
$markdown
