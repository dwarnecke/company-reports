$ErrorActionPreference='Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# MarketScreener annual and quarter-level projected income statements, retrieved 2026-12-20.
$annual = @{2027=@(2223.,92.85); 2028=@(2257.,111.9)}
$quarter = @{2026=@(559.9,16.89); 2027=@(543.2,18.81); 2028=@((2257.-541.6-580.-576.7),(111.9-18.9-34.-33.45))}
$quarterDays = @{2026=98; 2027=91; 2028=91}
$quarterEnds = @{2026=[datetime]'2027-01-03'; 2027=[datetime]'2028-01-02'; 2028=[datetime]'2028-12-31'}
$asOf = [datetime]'2026-12-19'
$shareCount = 192.242899
$goingConcern=[ordered]@{A=.45; B=.20; C=.15; D=.05}
$run = @{}
foreach ($id in $goingConcern.Keys) {$run[$id]=@(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-annual.csv"))}
$weight = ($goingConcern.Values | Measure-Object -Sum).Sum
$rows=foreach ($p in 1..2) {
    $fromYear=2025+$p
    $toYear=$fromYear+1
    $startStub = ($quarterEnds[$fromYear]-$asOf.AddYears($p-1)).Days/$quarterDays[$fromYear]
    $endStub = ($quarterEnds[$toYear]-$asOf.AddYears($p)).Days/$quarterDays[$toYear]
    $consensus=@(foreach ($i in 0..1) { $annual[$toYear][$i]+$quarter[$fromYear][$i]*$startStub-$quarter[$toYear][$i]*$endStub })
    $modelRevenue=0.; $modelEarnings=0.
    foreach ($id in $goingConcern.Keys) {
        $modelRevenue += $goingConcern[$id]*[double]$run[$id][$p-1].Revenue/$weight
        $modelEarnings += $goingConcern[$id]*[double]$run[$id][$p-1].NetIncome/$weight
    }
    [pscustomobject]@{ P=$p; Series='Rebased consensus'; Revenue=$consensus[0]; NetIncome=$consensus[1]; EPS=$consensus[1]/$shareCount }
    [pscustomobject]@{ P=$p; Series='Weighted continuing forecast'; Revenue=$modelRevenue; NetIncome=$modelEarnings; EPS=$modelEarnings/$shareCount }
    [pscustomobject]@{ P=$p; Series='A Portfolio Stabilization'; Revenue=[double]$run.A[$p-1].Revenue; NetIncome=[double]$run.A[$p-1].NetIncome; EPS=[double]$run.A[$p-1].NetIncome/$shareCount }
}
$lines=@('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|') + @(foreach ($x in $rows) {'| {0} | {1} | {2:F2} | {3:F2} | {4:F3} |' -f $x.P,$x.Series,$x.Revenue,$x.NetIncome,$x.EPS})
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md')
$lines
'Outside target timing equivalents, price alone, Northcoast {0:F2}, Morgan Stanley {1:F2}' -f (13/1.096),(5.5/1.096)
'Undervaluable reported equity denominator restated at 192.242899m {0:F2}' -f (16420./$shareCount)
'C haircut illustration, if one half of $168m gross proceeds were held back with no offset {0:F2}' -f (81.870-168/2.)
