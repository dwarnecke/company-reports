$ErrorActionPreference = 'Stop'
$inputFile = Join-Path $PSScriptRoot '02-model-schedules.csv'
$outputFile = Join-Path $PSScriptRoot '02-model-compact.md'
$outcomeNames = @{
    A='Workflow Renewal'; B='Agentic Expansion'; C='Creative Substitution'
    D='Suite Consolidation'; E='Rights Constraint'
}
$targets = @{ A=@(37,51); B=@(45,73); C=@(29,36); D=@(31,38); E=@(33,44) }
$intuit = @{ EBIT=5884; Pretax=6017; Tax=1451; CurrentEquity=18992; PreviousEquity=19710; CurrentDebt=7669; PreviousDebt=5973; CurrentCashAndCurrentInvestments=7200; PreviousCashAndCurrentInvestments=4552; CurrentSales=21448 }
$autodesk = @{ EBIT=1578; Sales=7206 }
$adobe = @{ FY25CashTax=2219; FY25Pretax=8734; FY24CashTax=1727; FY24Pretax=6931; FY26Tax=2100; FY26Pretax=9393 }
$rows = Import-Csv -LiteralPath $inputFile
if ($rows.Count -ne 50) { throw 'Expected fifty forecast rows.' }
function Format-Amounts($values) {
    ($values | ForEach-Object { '{0:F2}' -f [double]$_ }) -join '/'
}
$md = foreach ($case in 'A','B','C','D','E') {
    $outcome = @($rows | Where-Object ID -eq $case)
    '### {0} · {1}' -f $case,$outcomeNames[$case]
    ''
    '| P | Sales C/P/X/O | Total sales | Growth % | Direct / R&D / S&M / G&A / SBC / rights | EBIT | % | Interest / tax / NI |'
    '|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($z in $outcome) {
        $costs = Format-Amounts @($z.GrossCost,$z.RD,$z.SM,$z.GA,$z.SBC,$z.Rights)
        $sales = Format-Amounts @($z.Creative,$z.Productivity,$z.CXO,$z.OtherRevenue)
        $earn = Format-Amounts @($z.Interest,$z.Tax,$z.Earn)
        '| {0} | {1} | {2:F2} | {3:F1} | {4} | {5:F2} | {6:F1} | {7} |' -f $z.Period,$sales,[double]$z.Revenue,(100*[double]$z.Growth),$costs,[double]$z.EBIT,(100*[double]$z.Margin),$earn
    }
    ''
    '| P | Capex / D&A / change in WC / other | Net investment | Net borrowing | Owner cash | PV | Net operating WC / PP&E / intangibles + commissions / growth assets | Invested capital | Debt / operating equity |'
    '|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($z in $outcome) {
        $capitalSpending = Format-Amounts @($z.Capex,$z.DA,$z.WC,$z.OtherInvestment)
        $work = [double]$z.WorkAssets-[double]$z.WorkLiabs
        $intangible = [double]$z.BS_Intangibles+[double]$z.BS_Commission
        $opCapital = Format-Amounts @($work,$z.BS_PPE,$intangible,$z.BS_GrowthAsset)
        $funding = Format-Amounts @($z.Debt,$z.Equity)
        if ([math]::Abs($work+[double]$z.BS_PPE+$intangible+[double]$z.BS_GrowthAsset+[double]$z.BS_FixedNet+[double]$z.BS_TaxNet-[double]$z.Capital) -gt 1e-8) { throw 'Exported operating balance failed.' }
        if ([math]::Abs([double]$z.Capital-[double]$z.Debt-[double]$z.Equity) -gt 1e-8) { throw 'Exported financing balance failed.' }
        '| {0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6} | {7:F2} | {8} |' -f $z.Period,$capitalSpending,[double]$z.NetInvestment,[double]$z.Borrow,[double]$z.Owner,[double]$z.PV,$opCapital,[double]$z.Capital,$funding
    }
    ''
}
$md | Set-Content -LiteralPath $outputFile -Encoding UTF8
$md
'Confirmed 50 operating and financing balance identities at full precision.'
$intuitCapital = ($intuit.CurrentEquity+$intuit.CurrentDebt-$intuit.CurrentCashAndCurrentInvestments+$intuit.PreviousEquity+$intuit.PreviousDebt-$intuit.PreviousCashAndCurrentInvestments)/2
$intuitNopat = $intuit.EBIT*(1-$intuit.Tax/$intuit.Pretax)
'Intuit FY26 EBIT margin {0:P2}; book ROIC {1:P2}; average capital {2:F0}m; NOPAT {3:F0}m; Autodesk FY26 EBIT margin {4:P2}' -f ($intuit.EBIT/$intuit.CurrentSales),($intuitNopat/$intuitCapital),$intuitCapital,$intuitNopat,($autodesk.EBIT/$autodesk.Sales)
'Adobe FY24 cash tax/pretax {0:P2}; FY25 cash tax/pretax {1:P2}; FY26 effective tax {2:P2}' -f ($adobe.FY24CashTax/$adobe.FY24Pretax),($adobe.FY25CashTax/$adobe.FY25Pretax),($adobe.FY26Tax/$adobe.FY26Pretax)
foreach ($id in 'A','B','C','D','E') {
    $scenario = @($rows | Where-Object ID -eq $id)
    '{0} deviation from research size P5 {1:P2} and P10 {2:P2}; P10 capex/revenue {3:P2}; total R&D/revenue before SBC {4:P2}' -f $id,([double]$scenario[4].Revenue/$targets[$id][0]-1),([double]$scenario[9].Revenue/$targets[$id][1]-1),([double]$scenario[9].Capex/[double]$scenario[9].Revenue),([double]$scenario[9].RD/[double]$scenario[9].Revenue)
}
