Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Format the lossless model schedules into compact report tables.
$dataFile = Join-Path $PSScriptRoot '02-model-data.json'
$cases = Get-Content -LiteralPath $dataFile -Raw | ConvertFrom-Json
function Numbers ($values) {
    return (($values | ForEach-Object { '{0:F0}' -f [decimal]$_ }) -join '/')
}
foreach ($case in $cases) {
    if ($case.ID -eq 'E') { continue }
    Write-Output ('### ' + $case.ID)
    Write-Output '| P | AUA bn | Adv/Comm/Sweep/Other | Revenue | Payout/Core/OtherOp | EBIT % | NI | D&A/Capex/WC/OtherInv | New debt | Owner CF | PV |'
    Write-Output '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($row in $case.Rows) {
        $commission = [decimal]$row.Sales + [decimal]$row.Trails
        $otherRevenue = [decimal]$row.Revenue - [decimal]$row.Advisory - $commission - [decimal]$row.Sweep
        $otherExpense = [decimal]$row.Revenue - [decimal]$row.Ebit - [decimal]$row.Payout - [decimal]$row.Core
        $otherInvestment = [decimal]$row.LoanInvestment + [decimal]$row.Acquisition
        $revenue = Numbers @($row.Advisory,$commission,$row.Sweep,$otherRevenue)
        $expenses = Numbers @($row.Payout,$row.Core,$otherExpense)
        $investment = Numbers @($row.DA,$row.Capex,$row.WcInvestment,$otherInvestment)
        Write-Output ('|{0}|{1:F0}|{2}|{3:F0}|{4}|{5:P1}|{6:F0}|{7}|{8:F0}|{9:F0}|{10:F0}|' -f
            $row.Year,([decimal]$row.Assets / 1000),$revenue,[decimal]$row.Revenue,$expenses,[decimal]$row.Margin,
            [decimal]$row.NI,$investment,[decimal]$row.Borrowing,[decimal]$row.Owner,[decimal]$row.PV)
    }
    Write-Output ''
    Write-Output '| P | Operating assets: working/loans/PPE/intangibles | Liabilities and equity: operating/debt/equity | Total |'
    Write-Output '|--:|--:|--:|--:|'
    foreach ($row in $case.Rows) {
        $intangibles = [decimal]$row.Goodwill + [decimal]$row.Intangibles
        $assets = Numbers @($row.WorkingAssets,$row.Loans,$row.Property,$intangibles)
        $claims = Numbers @($row.OpLiabilities,$row.Debt,$row.Equity)
        Write-Output ('|{0}|{1}|{2}|{3:F0}|' -f $row.Year,$assets,$claims,[decimal]$row.BsAssets)
    }
    Write-Output ''
}
