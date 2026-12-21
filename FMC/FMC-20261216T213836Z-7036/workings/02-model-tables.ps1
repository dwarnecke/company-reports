$records = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$evidence = Import-Csv (Join-Path $PSScriptRoot '02-model-evidence.csv')
$cases = 'A','B','C'

function Write-Table($data, [string[]]$keys, [string[]]$labels, [string[]]$percentKeys, [int]$places=0) {
    '| ' + ($labels -join ' | ') + ' |'
    '| ' + ((@(foreach ($key in $keys) { if ($key -eq 'ID' -or $key -eq 'Input') { '---' } else { '---:' } }) -join ' | ')) + ' |'
    foreach ($row in $data) {
        $cells = foreach ($key in $keys) {
            if ($key -eq 'ID' -or $key -eq 'Input') { $row.$key }
            elseif ($key -in $percentKeys) { '{0:P1}' -f [decimal]$row.$key }
            else { ([decimal]$row.$key).ToString("N$places") }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}
foreach ($case in $cases) {
    $caseRows = $records | Where-Object ID -eq $case
    "## Outcome $case"
    ''
    Write-Table $caseRows @('Period','Legacy','Existing','Partner','Launch','Revenue','Cogs','Sga','Rd','Sbc','Environmental','Ebit','Margin','Interest','Tax','NI') @('P','Core','Established','Partner','New','Revenue','COGS','SG&A','R&D','SBC','Env.','EBIT','Margin','Interest','Tax','NI') @('Margin')
    ''
    Write-Table $caseRows @('Period','DA','Capex','WCInvestment','OtherInvestment','NetBorrowing','OwnerCF','Pv','WC','Capital','OtherNet','Cash','NetAssets','Debt','Equity') @('P','D&A','Capex','ΔWC','Other inv.','Net borrow','Owner CF','PV','WC closing','Long assets','Other net','Cash','Net assets','Debt closing','Equity closing') @()
    ''
}
'## Terminal'
Write-Table ($values | Where-Object ID -in $cases) @('ID','TerminalSales','TerminalEbit','TerminalNopat','TerminalInterest','TerminalTax','TerminalNi','TerminalDa','TerminalCapex','TerminalWcInvestment','TerminalInvestment','TerminalBorrow','TerminalCashFlow','TerminalValue','PvTerminal') @('ID','Sales','EBIT','NOPAT','Interest','Tax','NI','D&A','Capex','ΔWC','Net inv.','Borrow','Owner CF','TV','TV PV') @()
'## Value'
Write-Table $values @('ID','Value','Raw','PvExplicit','PvTerminal') @('ID','Value','Raw','PV explicit','PV terminal') @() 2
'## Sensitivity'
Write-Table (Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv')) @('ID','LowRate','HighRate','NoBorrow','NoFade') @('ID','Rate −100bp','Rate +100bp','No new borrowing','Pre-fade ratios') @() 2
'## Evidence'
Write-Table $evidence @('Input','AtLower','AtUpper','Span') @('Input','At lower','At upper','Span') @() 2
