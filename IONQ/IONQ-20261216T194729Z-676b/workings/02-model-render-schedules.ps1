param([string]$Phase='final')
$ErrorActionPreference='Stop'
$dir = $PSScriptRoot
$all = Import-Csv -LiteralPath (Join-Path $dir "02-model-$Phase-schedules.csv")
$values = Import-Csv -LiteralPath (Join-Path $dir "02-model-$Phase-values.csv")
function F([decimal]$x) { return $x.ToString('0') }
$markdown = foreach ($id in 'A','B','C','D') {
    $v = $values | Where-Object ID -eq $id
    "### $id. $($v.Name)"
    ''
    '|P|Platform / foundry|Sales|Direct costs|R&D / SG&A / SBC|D&A|EBIT %|Interest / tax / NCI|NI to common|Capex / WC / other|Net debt draw|Owner CF|Assets / op. liab. / debt / common book|'
    '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($r in ($all | Where-Object ID -eq $id)) {
        $parts = @(
            $r.P
            ('{0}/{1}' -f (F ([decimal]$r.Compute+[decimal]$r.OtherSales)),(F $r.Foundry))
            (F $r.Revenue)
            (F ([decimal]$r.ComputeCost+[decimal]$r.FoundryCost+[decimal]$r.OtherCost))
            ('{0}/{1}/{2}' -f (F $r.RD),(F $r.SGA),(F $r.SBC))
            (F $r.DA)
            ([decimal]$r.Margin).ToString('P1')
            ('{0}/{1}/{2}' -f (F $r.Interest),(F $r.Taxes),(F $r.Minority))
            (F $r.NI)
            ('{0}/{1}/{2}' -f (F $r.Capex),(F $r.WCInvestment),(F $r.OtherInvestment))
            ([decimal]$r.NetBorrow).ToString('0.0')
            (F $r.OCF)
            ('{0}/{1}/{2}/{3}' -f (F $r.Assets),(F $r.Liabilities),(F $r.Debt),(F $r.Equity))
        )
        '|' + ($parts -join '|') + '|'
    }
    ''
}
$markdown | Set-Content -LiteralPath (Join-Path $dir "02-model-$Phase-schedules.md") -Encoding utf8
$markdown
