$ErrorActionPreference = 'Stop'

# USD millions, FY26 filing figures used in the company analysis.
$fy26Revenue = [decimal]707.007
$cloudFY26 = [decimal]128.795
$cloudFY25 = [decimal]16.394
$miningFY26 = [decimal]578.212
$miningFY25 = [decimal]484.629
$equipmentFinancingAnchor = [decimal]0.09
$equityPremiumJudgment = [decimal]0.035
$halfPoint = [decimal]0.005
$outcomes = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.csv')
$description = @{
    A='Anchor capacity enters service, IREN expands against contracted demand, and rival supply brings GPU renewal prices toward the cost of new capacity.'
    B='IREN energizes priority campuses and earns a sustained premium as training and inference demand outpace the supply of usable power.'
    C='Custom accelerators displace merchant GPU rentals, pushing renewal prices below replacement economics and shifting IREN toward powered halls and selected managed workloads.'
    D='IREN loses a material campus or customer tranche through a project-specific failure and refinances the surviving sites at competitive market rates.'
    E='A delivery or refinancing failure forces an exchange or restructuring and redirects proceeds from operating assets and sales to creditor claims.'
}
$sens = @{
    A=@(0,0,0,0.35)
    B=@(44.25,21.39,0,0)
    C=@(0,0,0,0)
    D=@(0,0,0,0)
    E=@(0,0,0,0)
}

function PerShare([decimal]$amount) {
    $display = [decimal]::Round($amount,0).ToString('F0')
    if ($amount -lt 5) { $display = [decimal]::Round($amount,2).ToString('F2') }
    '\$' + $display
}

if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne 100) { throw 'Decimal arithmetic check failed.' }
$marketRate = [decimal]::Round(($equipmentFinancingAnchor + $equityPremiumJudgment) / $halfPoint,0) * $halfPoint
if ($marketRate -ne [decimal]0.125) { throw 'Market rate differs from the pre-quote judgment.' }
$value = [decimal]0
$probability = [decimal]0
$summaryRows = foreach ($outcome in $outcomes) {
    $p = [decimal]$outcome.P
    $price = [decimal]$outcome.Price
    $value += $p * $price
    $probability += $p
    '| {0} | {1} | {2:P0} | {3} |' -f $outcome.Name,$description[$outcome.ID],$p,(PerShare $price)
}
if ($probability -ne 1 -or [decimal]::Round($value,2) -ne [decimal]6.14) { throw 'Weighted value mismatch.' }
$sensitivityRows = foreach ($outcome in $outcomes) {
    $row = $sens[$outcome.ID]
    '| {0} | {1} | {2} | {3} | {4} |' -f $outcome.Name,(PerShare $row[0]),(PerShare $row[1]),(PerShare $row[2]),(PerShare $row[3])
}
$segments = @(
    ('| AI Cloud | Dedicated and managed accelerator capacity, leases and related services. | {0:P1} | {1:P1} | Undisclosed | Undisclosed |' -f ($cloudFY26/$fy26Revenue),($cloudFY26/$cloudFY25-1))
    ('| Bitcoin Mining | Sells the bitcoin earned by supplying computing power to mining pools. | {0:P1} | {1:P1} | Undisclosed | Undisclosed |' -f ($miningFY26/$fy26Revenue),($miningFY26/$miningFY25-1))
    '| Unallocated costs | Corporate and other operating items. | - | - | -\$1.53 billion | - |'
)
$tables = @(
    '| Outcome | Description | Probability | Value |'
    '|---|---|---:|---:|'
) + $summaryRows + @(
    ''
    '| Segment | Description | Revenue share | Growth | Operating income | Margin |'
    '|---|---|---:|---:|---:|---:|'
) + $segments + @(
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
) + $sensitivityRows
Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Value $tables -Encoding UTF8
'Weighted fair value {0} | Market rate {1:P1}' -f (PerShare $value),$marketRate
$tables
