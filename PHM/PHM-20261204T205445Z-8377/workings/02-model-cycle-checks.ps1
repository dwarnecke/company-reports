# USD millions except rates. Published cash taxes and pretax earnings.
[decimal[]]$cashTax=784.453,739.680,698.756
[decimal[]]$pretax=3449.267,4005.879,2911.321
foreach($i in 0..2){ "FY$(2023+$i) cash tax rate: $([decimal]::Round((100*$cashTax[$i]/$pretax[$i]),2))%" }
foreach($id in @('A','B','C')){
    $f=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-annual.csv")
    [decimal]$sum=0
    foreach($x in $f){$sum += [decimal]$x.Margin}
    $last=$f[-1]; $prior=$f[-2]
    "$id P1-P10 mean margin: $([decimal]::Round((100*$sum/10),2))%; P10 margin: $([decimal]::Round((100*[decimal]$last.Margin),2))%; P10 sales growth: $([decimal]::Round((100*([decimal]$last.Revenue/[decimal]$prior.Revenue-1)),2))%; P10 capex: $([decimal]::Round((100*[decimal]$last.Capex/[decimal]$last.Revenue),2))%; P10 investment: $([decimal]::Round([decimal]$last.NetInvestment))"
}
