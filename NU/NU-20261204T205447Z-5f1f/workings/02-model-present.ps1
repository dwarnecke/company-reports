# Presents the exported forecast. All calculations use printed unrounded CSV inputs.
$ErrorActionPreference='Stop'
$sections = [System.Collections.Generic.List[string]]::new()
function F([decimal]$value) {
    return ('{0:0.00}' -f $value).Replace('-','−')
}
function Multi([object[]]$values) {
    $cells = foreach ($value in $values) { F ([decimal]$value) }
    return $cells -join '/'
}
foreach ($id in @('R','B','C','G')) {
    $data = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id.csv")
    $sections.Add("### $id")
    $sections.Add('| P | Rev (BR/MX/CO/other) | Funding | ECL | Txn + cash OpEx | SBC / D&A | Op / % | Bills int. / tax | NI | Capex / ΔWC / borrow | Owner CF / PV |')
    $sections.Add('|---:|---|---:|---:|---:|---|---|---|---:|---|---|')
    foreach ($y in $data) {
        $fund = [decimal]$y.DepCost+[decimal]$y.OtherFunding
        $cashOpex = [decimal]$y.Txn+[decimal]$y.Service+[decimal]$y.Marketing+[decimal]$y.Overhead
        $cells=@($y.P,((F $y.Revenue)+' ('+(Multi @($y.Brazil,$y.Mexico,$y.Colombia,$y.Global))+')'),
            (F $fund),(F $y.ECL),(F $cashOpex),(Multi @($y.SBC,$y.DA)),
            (Multi @($y.Op,$y.Margin)),(Multi @($y.Interest,$y.Tax)),(F $y.NI),
            (Multi @($y.Capex,$y.WC,$y.Borrow)),(Multi @($y.CashFlow,$y.PV)))
        $sections.Add('| '+($cells -join ' | ')+' |')
    }
    $sections.Add('')
    $sections.Add('| P | Net credit | Op liquidity | Other assets including DTA and fixed | Assets | Deposits / network | Secured and other liabilities | Bills debt | Equity | RWA |')
    $sections.Add('|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|')
    foreach ($y in $data) {
        $oA = [decimal]$y.OpOtherAssets+[decimal]$y.DTA+[decimal]$y.Fixed
        $oL = [decimal]$y.LinkedFunding+[decimal]$y.OpOtherLiab
        $cells=@($y.P,(F $y.NetCredit),(F $y.Liquid),(F $oA),(F $y.Assets),(Multi @($y.Deposits,$y.Network)),
            (F $oL),(F $y.Debt),(F $y.Equity),(F $y.RWA))
        $sections.Add('| '+($cells -join ' | ')+' |')
    }
    $sections.Add('')
}
$sections | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-presentation.md')

