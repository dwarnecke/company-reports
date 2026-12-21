$ErrorActionPreference = 'Stop'

# MarketScreener, FMC Financial Data, Forecast Income Statement, annual and quarterly, retrieved 2026-12-16.
# All amounts are USD millions except EPS. Period 2 ends in leap-year 2028.
$sales26Q4 = 1040d
$income26Q4 = 78.32d
$sales27 = 3438d
$income27 = 103.8d
$sales27Q4 = 1093d
$income27Q4 = 107d
$sales28 = 3591d
$income28 = 172.5d
$sales28FirstThreeQuarters = 766.5d + 908.3d + 880.5d
$shareCount = 156d
$periodYears = @(2027, 2028)
$p = @{ A=0.45d; B=0.25d; C=0.10d; D=0.20d }
$q4Fraction = 15d / 92d
$inferredSales28Q4 = $sales28 - $sales28FirstThreeQuarters
$street = @(
    @{ Revenue=$sales27+($sales26Q4-$sales27Q4)*$q4Fraction; NI=$income27+($income26Q4-$income27Q4)*$q4Fraction }
    @{ Revenue=$sales28+($sales27Q4-$inferredSales28Q4)*$q4Fraction; NI=$income28*(351d/366d)+$income27Q4*$q4Fraction }
)
$rows = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv'))
$table = [System.Collections.Generic.List[object]]::new()
$gaps = [System.Collections.Generic.List[object]]::new()
for ($i=0; $i -lt $periodYears.Count; $i++) {
    $periodRows = @($rows | Where-Object { [int]$_.Period -eq $i + 1 })
    $main = $periodRows | Where-Object { $_.ID -eq 'A' }
    $weightedSales = 0d
    $weightedIncome = 0d
    foreach ($row in $periodRows) {
        $weightedSales += $p[$row.ID] * [decimal]$row.Revenue
        $weightedIncome += $p[$row.ID] * [decimal]$row.NI
    }
    $period = "December 16, $($periodYears[$i])"
    $series = @(
        @{ Name='MarketScreener consensus rebased'; Revenue=$street[$i].Revenue; NI=$street[$i].NI }
        @{ Name='Probability-weighted continuing paths'; Revenue=$weightedSales; NI=$weightedIncome }
        @{ Name='Conditional on going concern'; Revenue=$weightedSales/(1d-$p.D); NI=$weightedIncome/(1d-$p.D) }
        @{ Name='A Channel Repair'; Revenue=[decimal]$main.Revenue; NI=[decimal]$main.NI }
    )
    foreach ($line in $series) {
        $table.Add([pscustomobject]@{ Period=$period; Series=$line.Name; Revenue=$line.Revenue
            NI=$line.NI; EPS=$line.NI/$shareCount })
    }
    $netGap = $street[$i].NI - [decimal]$main.NI
    $scale = ($street[$i].Revenue - [decimal]$main.Revenue) * [decimal]$main.NI / [decimal]$main.Revenue
    $gaps.Add([pscustomobject]@{ Period=$period; NIGap=$netGap; Scale=$scale; BasisPlusMargin=$netGap-$scale })
}
$table | Format-Table Period,Series,@{N='Revenue';E={'{0:F2}' -f $_.Revenue}},@{N='NI';E={'{0:F2}' -f $_.NI}},@{N='EPS';E={'{0:F4}' -f $_.EPS}}
$gaps | Format-Table Period,@{N='NI gap';E={'{0:F2}' -f $_.NIGap}},@{N='Scale';E={'{0:F2}' -f $_.Scale}},
    @{N='Basis plus margin';E={'{0:F2}' -f $_.BasisPlusMargin}}
$table | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
