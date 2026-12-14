param()
$ErrorActionPreference='Stop'
$annual=Import-Csv (Join-Path $PSScriptRoot '06-model-schedules.csv')
$targets=@{A=@(250,320);B=@(360,520);C=@(170,200);D=@(235,295);E=@(105,125);F=@(140,165)}
$summary=Import-Csv (Join-Path $PSScriptRoot '06-model-valuations.csv')
$annualText=@(
    foreach($item in $summary){
        if($item.ID -eq 'G'){continue}
        $id=$item.ID
        $goal=$targets[$id]
        foreach($index in 0,1){
            $model=if($index -eq 0){[decimal]$item.R5}else{[decimal]$item.R10}
            $variance=$model/[decimal]$goal[$index]-1
            if([math]::Abs($variance) -gt [decimal]0.25){throw "Research size requires review for $id"}
        }
        "### $id. $($item.Name)"
        ''
        '| P | Sales (AI / other chip / software) | EBIT margin | Interest / tax | Common NI | D&A / capex | WC investment / other | Net debt raised | Owner cash flow | Capital / debt / equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach($row in ($annual | Where-Object ID -eq $id)){
            '| {0} | {1:F1} ({2:F1} / {3:F1} / {4:F1}) | {5:P1} | {6:F1} / {7:F1} | {8:F1} | {9:F1} / {10:F1} | {11:F1} / {12:F1} | {13:F1} | {14:F1} | {15:F1} / {16:F1} / {17:F1} |' -f $row.Period,([decimal]$row.Revenue),([decimal]$row.AI),([decimal]$row.LegacyChip),([decimal]$row.Software),([decimal]$row.Margin),([decimal]$row.Interest),([decimal]$row.Tax),([decimal]$row.NetIncome),([decimal]$row.DAndA),([decimal]$row.Capex),([decimal]$row.WCInvestment),([decimal]$row.OtherInvestment),([decimal]$row.Borrow),([decimal]$row.OwnerCF),([decimal]$row.InvestedCapital),([decimal]$row.Debt),([decimal]$row.Equity)
        }
        ''
    }
)
$annualText | Set-Content (Join-Path $PSScriptRoot '06-model-annual.md') -Encoding UTF8
$annualText
