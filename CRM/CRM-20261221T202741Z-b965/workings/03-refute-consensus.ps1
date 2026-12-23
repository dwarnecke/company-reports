[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement (annual and quarterly), retrieved 2026-12-21.
# Units are USD billions. The quarterly table ends at FY29 Q3.
$annualSales = @{ 2028=50.559; 2029=55.296 }
$annualNet = @{ 2028=7.772; 2029=9.156 }
$q4Sales = @{ 2027=12.231; 2028=13.337 }
$q4Net = @{ 2027=1.245; 2028=1.960 }
$fy29FirstThreeSales = @(13.194,13.464,13.724)
$fy29FirstThreeNet = @(2.092,2.186,2.305)
$valuationDate = [datetime]'2026-12-21'
$quarterOpen = [datetime]'2026-10-31'
$quarterClose = [datetime]'2027-01-31'

# Reuse the independently rebuilt cash-flow forecasts rather than entering their rounded printout.
$rebuilt = & {
    . (Join-Path $PSScriptRoot '03-refute-rebuild.ps1') | Out-Null
    @{ Weighted=$sum; PaidAttach=$results.A.Rows; Shares=$dilutedShares }
}
$stub = ($quarterClose-$valuationDate).Days / ($quarterClose-$quarterOpen).Days
$q4Sales[2029] = $annualSales[2029] - ($fy29FirstThreeSales | Measure-Object -Sum).Sum
$q4Net[2029] = $annualNet[2029] - ($fy29FirstThreeNet | Measure-Object -Sum).Sum
$central = $rebuilt.PaidAttach

'Q4 FY29 residual: sales {0:N3}B, net income {1:N3}B. Q4 stub fraction: {2:P4}.' -f $q4Sales[2029],$q4Net[2029],$stub
'| Period | Series | Revenue | Net income | EPS |'
'|---|---|---:|---:|---:|'
for ($p=1;$p -le 2;$p++) {
    $year = 2027+$p
    $modelIndex = ($p-1)*2
    $data = [ordered]@{}
    $data['Rebased consensus'] = @(
        ($annualSales[$year]+$stub*($q4Sales[$year-1]-$q4Sales[$year])),
        ($annualNet[$year]+$stub*($q4Net[$year-1]-$q4Net[$year])))
    $data['Weighted model'] = @($rebuilt.Weighted[$modelIndex],$rebuilt.Weighted[$modelIndex+1])
    $data['A Paid Attach'] = @($central[$p-1].Revenue,$central[$p-1].Ni)
    foreach ($label in $data.Keys) {
        $sales, $net = $data[$label]
        '| {0} | {1} | {2:N3} | {3:N3} | {4:N2} |' -f $p,$label,$sales,$net,($net/$rebuilt.Shares)
    }
}
