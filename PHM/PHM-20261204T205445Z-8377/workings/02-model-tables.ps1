param([switch]$Print)
$ErrorActionPreference='Stop'
function Val($x,[int]$digits=0){'{0}' -f ([decimal]::Round([decimal]$x,$digits))}
function Line($items){'| ' + ($items -join ' | ') + ' |'}
foreach($id in @('A','B','C')) {
    $f=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-annual.csv")
    $seg=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-segments.csv")
    $t=@("## $id","", "| P | Communities | Net orders | Backlog | Closings | ASP $k | Sales | EBIT | Margin | Interest | Book tax | NI |", "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
    foreach($r in $f){
        $t+=Line @($r.Period,(Val $r.Communities),(Val $r.Orders),(Val $r.Backlog),(Val $r.Units),(Val $r.ASP),(Val $r.Revenue),(Val $r.EBIT),(Val (100*[decimal]$r.Margin) 1),(Val $r.Interest),(Val $r.Tax),(Val $r.NetIncome))
    }
    $t+=@("", "| P | Land expense | Direct build | Warranty + site | Housing SG&A | Land/other rev | FS rev | FS expense |", "|---:|---:|---:|---:|---:|---:|---:|---:|")
    foreach($r in $f){
        $t+=Line @($r.Period,(Val $r.LandCost),(Val $r.BuildCost),(Val ([decimal]$r.Warranty+[decimal]$r.Site)),(Val $r.HomeSga),(Val $r.AncRev),(Val ([decimal]$r.MortRev+[decimal]$r.Title+[decimal]$r.Insurance)),(Val $r.FinanceCost))
    }
    $t+=@("", "| P | D&A | Capex | WC use | Other use | Net borrowing | FCFE | PV FCFE | H+L inventory | Lot deposits | Net op. WC | Assets | Op. liabilities | Debt | Op. equity |", "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
    foreach($r in $f){
        $t+=Line @($r.Period,(Val $r.DA),(Val $r.Capex),(Val $r.WCUse),(Val $r.OtherInvestment),(Val $r.Borrowing),(Val $r.OwnerCF),(Val $r.PV),(Val ([decimal]$r.Land+[decimal]$r.Wip)),(Val $r.Option),(Val $r.WC),(Val $r.OpAssets),(Val $r.OpLiabilities),(Val $r.Debt),(Val $r.Equity))
    }
    $t+=@("", "| Region sales | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |","|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
    foreach($region in @('NE','SE','FL','MW','TX','West')) {
        $items=@($region)
        $items+=@($seg | Where-Object Region -eq $region | ForEach-Object { Val $_.Revenue })
        $t+=Line $items
    }
    $t | Set-Content -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedules.md") -Encoding utf8
    if($Print){$t}
}

