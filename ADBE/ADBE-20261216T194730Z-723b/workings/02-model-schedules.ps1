param([string]$Prefix = '02-model-final')
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$invariant = [System.Globalization.CultureInfo]::InvariantCulture

function Convert-Cell {
    param([string]$Name, [string]$Value)
    if ($Name -in @('ID','Group','Name','Period','Key','Scope')) { return $Value }
    [decimal]$number = [decimal]::Parse($Value, $invariant)
    if ($Name -in @('Growth','EBITMargin','P10Growth','P10Margin','P7Margin','TerminalReinvestPct',
            'Size5Difference','Size10Difference','Probability','AROIC','P10NetInvestmentRate','FirstRate','CashRate',
            'CoveragePercent','P10MarketShare','P5Deviation','P10Deviation','L','R','g','SGAM','SGRD','SGGA','Dlv')) {
        return $number.ToString('P1',$invariant)
    }
    return $number.ToString('F2',$invariant)
}

function Format-MarkdownTable {
    param($Rows, [string[]]$Columns)
    '| ' + ($Columns -join ' | ') + ' |'
    '| ' + (($Columns | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($row in $Rows) {
        $data = @(foreach ($column in $Columns) { Convert-Cell $column $row.$column })
        '| ' + ($data -join ' | ') + ' |'
    }
}

[decimal]$reportedEbit26 = 9.428
[decimal]$reportedTax26 = 2.100
[decimal]$reportedPretax26 = 9.393
[decimal]$reportedCapital25 = 11.623 + [decimal]6.210 - [decimal]6.595
[decimal]$reportedCapital26 = 12.161 + [decimal]6.092 - [decimal]5.947
[decimal]$operatingCashReserve = 1.20
[decimal]$historicalNopat = $reportedEbit26 * (1 - $reportedTax26/$reportedPretax26)
[decimal]$oldRoic = 2 * $historicalNopat / ($reportedCapital25 + $reportedCapital26)
[decimal]$roicWithReserve = 2 * $historicalNopat / ($reportedCapital25 + $reportedCapital26 + 2*$operatingCashReserve)
[decimal]$fy25CashTaxRate = [decimal]2.219 / [decimal]8.734
[decimal]$fy24CashTaxRate = [decimal]1.727 / [decimal]6.931
[decimal]$nineMonthCashTaxRate = [decimal]1.529 / [decimal]7.017
[decimal]$intuitSales = [decimal]5.534 / [decimal]21.448
[decimal]$ptcSales = [decimal]0.561628 / [decimal]2.733431
[decimal]$docusignSales = [decimal]1.203885 / [decimal]3.219500
[decimal]$intuitRd = [decimal]3.376 / [decimal]21.448
[decimal]$ptcRd = [decimal]0.479946 / [decimal]2.733431
[decimal]$reportedQ4 = 6.866
[decimal]$adobeCreditPrice = [decimal]19.99 / 4000

$tables = @(
    '# Operating and valuation schedules'
    ('FY26 ROIC on all-liquids-deducted basis {0:P2}; operating reserve basis {1:P2}.' -f $oldRoic,$roicWithReserve)
    ('Effective FY26 GAAP and FY25, FY24, FY26 9M cash/PBT {0:P2}, {1:P2}, {2:P2}, {3:P2}.' -f
      ($reportedTax26 / $reportedPretax26),$fy25CashTaxRate,$fy24CashTaxRate,$nineMonthCashTaxRate)
    ('Annualized Q4 sales {0:F3}. Pro credit price {1:F5}.' -f ($reportedQ4 * 4),$adobeCreditPrice)
    ('PTC, Intuit, DocuSign S&M {0:P2}, {1:P2}, {2:P2}. PTC and Intuit R&D {3:P2}, {4:P2}.' -f
      $ptcSales,$intuitSales,$docusignSales,$ptcRd,$intuitRd)
    ''
    $valueRows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "$Prefix-valuation.csv")
    $sens = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "$Prefix-sensitivities.csv")
    $evidence = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "$Prefix-evidence.csv")
    foreach ($id in @('A','B','C')) {
        "## $id"
        $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "$Prefix-$id.csv")
        $bridge = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "$Prefix-$id-bridge.csv")
        Format-MarkdownTable $bridge @('Group','FY27','LessFY27Stub','PlusFY28Stub','Period1')
        [decimal]$fyTotal = 0
        [decimal]$oldStub = 0
        [decimal]$newStub = 0
        foreach ($line in $bridge) {
            $fyTotal += [decimal]$line.FY27; $oldStub += [decimal]$line.LessFY27Stub; $newStub += [decimal]$line.PlusFY28Stub
        }
        ('FY27 fiscal {0:F3} minus {1:F3} plus {2:F3} = P1 {3:F3}.' -f $fyTotal,$oldStub,$newStub,($fyTotal-$oldStub+$newStub))
        ''
        Format-MarkdownTable $rows @('Period','Creative','Productivity','CXO','Legacy','Revenue','Growth','Delivery','RD','Sales','GA','SeparateAmortization','EBIT','EBITMargin')
        ''
        Format-MarkdownTable $rows @('Period','SBCIncluded','Interest','Tax','NetIncome','DA','Capex','WCInvestment',
          'OtherInvestment','NetBorrowing','OwnerCash','PV')
        ''
        Format-MarkdownTable $rows @('Period','OperatingCash','Receivables','Prepaid','Ppe','IntangiblesAndOther','OtherFixedAssets',
          'OperatingAssets','PayablesAndAccruals','DeferredRevenue','OtherOperationalLiabilities','Debt','OperatingEquity')
        ''
        $caseValue = $valueRows | Where-Object { $_.ID -eq $id }
        $current = [decimal]$caseValue.P1
        $periodTenMarket = @{A=[decimal]135;B=[decimal]175;C=[decimal]115}[$id]
        [decimal]$shareTen = ([decimal]$rows[-1].Creative + [decimal]$rows[-1].CXO) / $periodTenMarket
        ('Size deviation P5 {0:P2}, P10 {1:P2}; market share P10 {2:P2}; terminal share of PV {3:P2}.' -f
          [decimal]$caseValue.Size5Difference,[decimal]$caseValue.Size10Difference,$shareTen,
          ([decimal]$caseValue.PVTerminal/[decimal]$caseValue.EquityUnfloored))
        ''
    }

    '## Terminal and valuation bridge'
    Format-MarkdownTable $valueRows @('ID','TerminalRevenue','TerminalEBIT','TerminalInterest','TerminalTax','TerminalNetIncome',
      'TerminalNOPAT','P10NetInvestment','TerminalReinvestPct','TerminalInvestment','TerminalBorrowing','TerminalOwnerCash',
      'TerminalValue','PVExplicit','PVTerminal','Excess','EquityUnfloored','PerShare')
    ''
    '## Sensitivities'
    Format-MarkdownTable $sens @('ID','Minus100','Plus100','WithoutNewBorrowing','PreFade')
    ''
    '## Evidence screening'
    Format-MarkdownTable $evidence @('Key','Scope','Base','InputLow','InputHigh','ValueLow','ValueHigh','Span')
    ''
    [decimal]$weighted = 0
    foreach ($line in $valueRows) { $weighted += [decimal]$line.Probability * [decimal]$line.PerShare }
    ('Weighted equity value per share {0:F2}.' -f $weighted)
)
$tables | Set-Content -LiteralPath (Join-Path $PSScriptRoot "$Prefix-schedules.md") -Encoding utf8
$tables

