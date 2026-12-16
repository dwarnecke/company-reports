$ErrorActionPreference = 'Stop'
$folder = $PSScriptRoot
$history = @{
    Equity = @(19.494,21.318,21.482)
    Debt = @(8.610,10.713,10.650)
    Cash = @(6.165,9.333,7.102)
    Securities = @(1.980,1.230,1.572)
    Claims = @(0,0.377,1.195)
    MinCash = 3
    EBIT = @(11.596,14.338)
    Tax = @(0.241,0.230)
}

function Write-MarkdownRow($cells) {
    $display = foreach ($cell in $cells) {
        if ($cell -is [decimal]) { $cell.ToString('0.00', [cultureinfo]::InvariantCulture) }
        else { $cell }
    }
    '| ' + ($display -join ' | ') + ' |'
}

function Get-Annualized([decimal]$ending, [decimal]$starting, [int]$periods) {
    $target = $ending / $starting
    [decimal]$low = 0
    [decimal]$high = [math]::Max([decimal]1, $target)
    for ($attempt = 0; $attempt -lt 80; $attempt++) {
        $middle = ($low + $high) / 2
        [decimal]$product = 1
        for ($i = 0; $i -lt $periods; $i++) { $product *= $middle }
        if ($product -lt $target) { $low = $middle } else { $high = $middle }
    }
    (($low + $high) / 2 - 1) * 100
}

$rows = Import-Csv -LiteralPath (Join-Path $folder '02-model-schedules.csv')
$values = Import-Csv -LiteralPath (Join-Path $folder '02-model-values.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $folder '02-model-terminal.csv')
$cfg = Import-PowerShellDataFile -LiteralPath (Join-Path $folder '02-model-inputs.psd1')

$sections = foreach ($id in @('A','B','C','D')) {
    $value = $values | Where-Object ID -eq $id
    $subset = @($rows | Where-Object ID -eq $id)
    "### $id. $($value.Name)"
    ''
    '| P | Construction | Resource | Power gen. | Other Power | Finance | Sales | EBIT | EBIT % | Interest | Tax | Net income |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($s in $subset) {
        Write-MarkdownRow @($s.Period,[decimal]$s.Construction,[decimal]$s.Resource,[decimal]$s.PowerGen,
            ([decimal]$s.Oil + [decimal]$s.OtherPower),[decimal]$s.Finance,[decimal]$s.Revenue,[decimal]$s.EBIT,
            ([decimal]$s.Margin * 100),[decimal]$s.Interest,[decimal]$s.Tax,[decimal]$s.NetIncome)
    }
    ''
    '| P | D&A | Capex | WC investment | Other | Net borrowing | Owner cash | PV | WC | Net PP&E | Net loans | Other net | Debt | Equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($s in $subset) {
        Write-MarkdownRow @($s.Period,[decimal]$s.DA,[decimal]$s.Capex,[decimal]$s.WCInvestment,[decimal]$s.Other,
            [decimal]$s.Borrowing,[decimal]$s.OwnerCash,[decimal]$s.PV,[decimal]$s.WC,
            ([decimal]$s.IndustryPPE + [decimal]$s.FinancePPE),([decimal]$s.Loans - [decimal]$s.PortfolioDebt),
            ([decimal]$s.OtherNet + [decimal]$s.OtherFinance),[decimal]$s.Debt,[decimal]$s.Equity)
    }
    ''
}
$sections | Set-Content -LiteralPath (Join-Path $folder '02-model-schedules.md') -Encoding UTF8

$checks = @(
    '| ID | Revenue | EBIT | Interest | NI | NOPAT | Reinvest % | Net investment | Incremental adjustment | Borrow | OCF | TV | PV of TV |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($t in $terminal) {
        Write-MarkdownRow @($t.ID,[decimal]$t.Revenue,[decimal]$t.EBIT,[decimal]$t.Interest,[decimal]$t.NetIncome,
            [decimal]$t.NOPAT,([decimal]$t.ReinvestShare * 100),[decimal]$t.NetInvestment,[decimal]$t.MarginalAdjustment,
            [decimal]$t.Borrowing,[decimal]$t.CashFlow,[decimal]$t.Value,[decimal]$t.PV)
    }
    ''
    '| Case | P5 gap % | P10 gap % | P1–5 CAGR % | P5–10 CAGR % | P3 vs P1 CI+RI % | P3 vs P1 revenue % | P6 EBIT % | P10 EBIT % | P10 CI, RI, Power, Finance % | P10 industrial capex % |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|'
    foreach ($id in @('A','B','C','D')) {
        $s = @($rows | Where-Object ID -eq $id)
        $p1 = $s[0]; $p3 = $s[2]; $p5 = $s[4]; $p6 = $s[5]; $p10 = $s[9]
        $case = $cfg.Outcomes[$id]
        $netPower = [decimal]$p10.PowerGen + [decimal]$p10.Oil + [decimal]$p10.OtherPower
        $netIndustrial = [decimal]$p10.Construction + [decimal]$p10.Resource + $netPower
        $segments = '{0:N1} / {1:N1} / {2:N1} / {3:N1}' -f (
            [decimal]$p10.ConstructionProfit / [decimal]$p10.Construction * 100),(
            [decimal]$p10.ResourceProfit / [decimal]$p10.Resource * 100),(
            [decimal]$p10.PowerProfit / $netPower * 100),([decimal]$p10.FinanceProfit / [decimal]$p10.Finance * 100)
        Write-MarkdownRow @($id,(([decimal]$p5.Revenue / $case.Size5 - 1) * 100),(([decimal]$p10.Revenue / $case.Size10 - 1) * 100),
            (Get-Annualized ([decimal]$p5.Revenue) ([decimal]$p1.Revenue) 4),
            (Get-Annualized ([decimal]$p10.Revenue) ([decimal]$p5.Revenue) 5),
            ((([decimal]$p3.Construction + [decimal]$p3.Resource) / ([decimal]$p1.Construction + [decimal]$p1.Resource) - 1) * 100),
            (([decimal]$p3.Revenue / [decimal]$p1.Revenue - 1) * 100),([decimal]$p6.Margin * 100),([decimal]$p10.Margin * 100),
            $segments,([decimal]$p10.IndustryCapex / $netIndustrial * 100))
    }
    ''
    $invested = for ($i = 0; $i -lt 3; $i++) {
        [decimal]$history.Equity[$i] + [decimal]$history.Debt[$i] - [decimal]$history.Cash[$i] -
            [decimal]$history.Securities[$i] + [decimal]$history.MinCash - [decimal]$history.Claims[$i]
    }
    $roic = for ($i = 0; $i -lt 2; $i++) {
        [decimal]$history.EBIT[$i] * (1 - [decimal]$history.Tax[$i]) / (($invested[$i] + $invested[$i+1]) / 2)
    }
    'Historical operating capital = {0:N3} / {1:N3} / {2:N3} (FY24/25/Sep26). Approximate normalized FY25/TTM ROIC = {3:P2} / {4:P2}.' -f $invested[0],$invested[1],$invested[2],$roic[0],$roic[1]
    $e = $cfg.Restructuring
    $recoverable = [decimal]$e.Cash * [decimal]$e.CashRecovery + [decimal]$e.TradeReceivables * [decimal]$e.TradeRecovery +
        [decimal]$e.FinancedReceivables * [decimal]$e.FinanceRecovery + [decimal]$e.Inventory * [decimal]$e.InventoryRecovery +
        [decimal]$e.Property * [decimal]$e.PropertyRecovery + [decimal]$e.OtherAssets * [decimal]$e.OtherRecovery
    'E recoverable assets = {0:N4}; gross claims plus admin = {1:N4}; excess of claims = {2:N4}.' -f $recoverable,
        ([decimal]$e.Debt + [decimal]$e.OtherLiabilities + [decimal]$e.Admin),
        ([decimal]$e.Debt + [decimal]$e.OtherLiabilities + [decimal]$e.Admin - $recoverable)
)
$checks | Set-Content -LiteralPath (Join-Path $folder '02-model-checks.md') -Encoding UTF8
$checks
