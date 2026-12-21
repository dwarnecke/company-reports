[CmdletBinding()]
param([ValidateSet('Initial','Final')][string]$Version='Final')

$ErrorActionPreference = 'Stop'
$tag = $Version.ToLowerInvariant()
$rows = Import-Csv (Join-Path $PSScriptRoot "02-model-annual-$tag.csv")
$valuation = Import-Csv (Join-Path $PSScriptRoot "02-model-valuation-$tag.csv")
$taxRate = .257d
$g = .02d
$rate = .0946d
$assetCost = 379.4d
$cokeTons = .875d
$cokeRatio = .30d
$scrapCost = 376d
$scrapRatio = .30d
$pelletRatio = 1.30d
$oreCost = @(60d,80d,95d)
$gasRatio = 6d
$gasCost = @(5.25d,6d,7.25d)
$cokeRange = @(320d,380d,425d)
$scrapRange = @(335d,365d,385d)
$funding = @{2022=4249d+215d+8042d;2023=3137d+215d+8122d;2024=7065d+382d+6867d;2025=7253d+402d+6323d}
$ebit = @{2022=1939d;2023=659d;2024=-763d;2025=-1579d}
$roic = for ($year=2022;$year -le 2025;$year++) {
    $denominator = $funding[$year]
    if ($year -gt 2022) { $denominator = ($denominator+$funding[$year-1])/2d }
    [pscustomobject]@{ Year=$year; EBIT=$ebit[$year]; Invested=$denominator; ROIC=100d*$ebit[$year]*(1d-$taxRate)/$denominator }
}
$rangeIndicative = for ($i=0;$i -lt 3;$i++) {
    $pelletRatio*$oreCost[$i]+$cokeRatio*$cokeRange[$i]+$scrapRatio*$scrapRange[$i]+$gasRatio*$gasCost[$i]
}
function M($d) { ([decimal]$d).ToString('0',[cultureinfo]::InvariantCulture) }
function F($d) { ([decimal]$d).ToString('0.00',[cultureinfo]::InvariantCulture) }

$out = @('# Forecast summary tables','')
$forValues = @('| ID | P5 sales | P10 sales | P10 growth % | EBIT margin % | P1→P3 sales change % | P1→P3 tons change % | P1→P3 HRC change % |',
    '|---|---:|---:|---:|---:|---:|---:|---:|')
foreach ($case in $valuation) {
    $id = $case.ID
    if ($id -eq 'F') { continue }
    $sub = @($rows | Where-Object Case -eq $id)
    $p1=$sub[0]
    $p3=$sub[2]
    $p5=$sub[4]
    $p10=$sub[9]
    $size = @($id,(M $p5.Sales),(M $p10.Sales),$case.P10Growth,(F (100d*[decimal]$p10.Margin)),
        (F (100d*([decimal]$p3.Sales/[decimal]$p1.Sales-1d))),
        (F (100d*([decimal]$p3.Tons/[decimal]$p1.Tons-1d))),
        (F (100d*([decimal]$p3.Hrc/[decimal]$p1.Hrc-1d))))
    $forValues += '| '+($size -join ' | ')+' |'
    $out += "## $id $($case.Name)",''
    $out += '| P | Tons | ASP | Steel / other sales | EBIT / margin % | Interest / tax | Common NI | D&A / capex | ΔWC / other | Net borrowing | Owner CF / PV | NWC | Plant + intang. | Other net | Debt / book equity |'
    $out += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $sub) {
        $items = @($row.P,(F $row.Tons),(M $row.Price),((M $row.Steelmaking)+' / '+(M $row.OtherBus)),
            ((M $row.Ebit)+' / '+(F (100d*[decimal]$row.Margin))),((M $row.Interest)+' / '+(M $row.Tax)),
            (M $row.NI),((M $row.Dda)+' / '+(M $row.Capex)),((M $row.WC)+' / '+(M $row.Other)),
            (M $row.Borrow),((M $row.Owner)+' / '+(M $row.PV)),(M $row.Working),
            (M ([decimal]$row.PPE+[decimal]$row.Intangible)),(M $row.OtherNet),
            ((M $row.Debt)+' / '+(M ([decimal]$row.Equity+[decimal]$row.Minority))))
        $out += '| '+($items -join ' | ')+' |'
    }
    $out += ''
}
$out += $forValues
$out | Set-Content (Join-Path $PSScriptRoot "02-model-deliverable-tables-$tag.md") -Encoding UTF8
"Reinvestment ratio $(F (100d*$g/$rate))%"
"Coke revenue per ton $(F ($assetCost/$cokeTons)); implied illustrative raw recipes $($rangeIndicative -join ', ')"
$roic | Format-Table -AutoSize
$forValues

