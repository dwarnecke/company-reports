$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture

# MarketScreener projected income statement, annual and quarterly, read 2026-12-16.
# Expense sign is positive for the provider's negative net-interest row.
$years = @{
    2026=@{ Sales=6466d; Income=-464.2d; Ebt=-463.6d; NetInterest=35.85d }
    2027=@{ Sales=7552d; Income=199d; Ebt=239.8d; NetInterest=38.07d }
    2028=@{ Sales=8466d; Income=571.2d; Ebt=659.5d; NetInterest=46.17d }
}
$quarters = @{
    2026=@{ Sales=2035d; Income=49.1d; Ebt=66.85d; NetInterest=12.13d }
    2027=@{ Sales=2420d; Income=352.3d; Ebt=377.6d; NetInterest=10.74d }
    2028=@{
        Sales=($years[2028].Sales-2007d-1873d-1931d)
        Income=($years[2028].Income-127.7d-130.9d-3.312d)
        Ebt=($years[2028].Ebt-131.1d-54.41d-(-72.25d))
        NetInterest=($years[2028].NetInterest-15.73d-15.69d-15.65d)
    }
}
$fy27IncomeResidual = $years[2027].Income - 5.569d - 65.06d - (-183.3d)
$shares = 545.378090d
$start = [datetime]'2026-12-16'
$q4 = ([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$fraction = [decimal]([datetime]'2026-12-31' - $start).Days / $q4

function Rebase-Consensus([int]$Year, [string]$Series, [hashtable]$Q4) {
    $years[$Year][$Series] + ($Q4[$Year-1][$Series] - $Q4[$Year][$Series]) * $fraction
}

$model = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Stage Corrected -Section Bridge
$modelCsv = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Stage Corrected -Section Forecast
'| P | Series | Revenue | Net income | EPS |'
'|---:|---|---:|---:|---:|'
$gaps = @(
    foreach ($p in 1..2) {
        $line = @($model | Where-Object { $_ -match ("^P{0} A sales " -f $p) })
        $pattern = '^P\d+ A sales ([\d.]+) NI (-?[\d.]+) EPS (-?[\d.]+); weighted ongoing contributions sales ([\d.]+) NI (-?[\d.]+) EPS (-?[\d.]+); conditional on A-D sales ([\d.]+) NI (-?[\d.]+)'
        if ($line.Count -ne 1 -or $line[0] -notmatch $pattern) { throw 'Model bridge is unavailable.' }
        $aSales = [decimal]::Parse($Matches[1],$culture)
        $aNi = [decimal]::Parse($Matches[2],$culture)
        $weightedSales = [decimal]::Parse($Matches[4],$culture)
        $weightedNi = [decimal]::Parse($Matches[5],$culture)
        $goingSales = [decimal]::Parse($Matches[7],$culture)
        $goingNi = [decimal]::Parse($Matches[8],$culture)

        $year = 2026 + $p
        $revenue = Rebase-Consensus $year 'Sales' $quarters
        $income = Rebase-Consensus $year 'Income' $quarters
        $ebt = Rebase-Consensus $year 'Ebt' $quarters
        $interest = Rebase-Consensus $year 'NetInterest' $quarters
        $gap = $income - $aNi
        $scale = ($revenue - $aSales) * $aNi / $aSales
        $joint = $gap - $scale
        if ([math]::Abs($scale+$joint-$gap) -gt .000000001d) { throw 'Income bridge does not add.' }
        $stateRow = ($modelCsv | Where-Object { $_ -match ('^\| A \| {0} \|' -f $p) }).Split('|')
        $aGrossInterest = [decimal]::Parse($stateRow[6].Trim(),$culture)
        $aCashTax = [decimal]::Parse($stateRow[7].Trim(),$culture)

        [pscustomobject]@{ P=$p; ConsensusSales=$revenue; ConsensusIncome=$income; ASales=$aSales; AIncome=$aNi; WSales=$weightedSales; WIncome=$weightedNi; GoingSales=$goingSales; GoingIncome=$goingNi; Gap=$gap; Scale=$scale; Joint=$joint; MarketNetInterest=$interest; GrossInterest=$aGrossInterest; BelowEbt=$ebt-$income; ACashTax=$aCashTax }
    }
)
foreach ($x in $gaps) {
    '| {0} | Consensus date and share rebased | {1:F2} | {2:F2} | {3:F4} |' -f $x.P,$x.ConsensusSales,$x.ConsensusIncome,($x.ConsensusIncome/$shares)
    '| {0} | State-Led Gaming | {1:F2} | {2:F2} | {3:F4} |' -f $x.P,$x.ASales,$x.AIncome,($x.AIncome/$shares)
    '| {0} | Weighted operating contributions | {1:F2} | {2:F2} | {3:F4} |' -f $x.P,$x.WSales,$x.WIncome,($x.WIncome/$shares)
    '| {0} | Conditional on A-D | {1:F2} | {2:F2} | {3:F4} |' -f $x.P,$x.GoingSales,$x.GoingIncome,($x.GoingIncome/$shares)
}
'| P | Consensus minus A NI | Scale | Joint basis and margin | Consensus net interest expense | A gross interest | Consensus below-EBT drag | A cash tax |'
'|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($x in $gaps) {
    '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} |' -f $x.P,$x.Gap,$x.Scale,$x.Joint,$x.MarketNetInterest,$x.GrossInterest,$x.BelowEbt,$x.ACashTax
}
'Q4 2028 residual revenue {0:F3}, net income {1:F3}; 2027 Q4 published NI {2:F3}, panel residual {3:F3}; max rebase shift due to using residual instead {4:F3}' -f $quarters[2028].Sales,$quarters[2028].Income,$quarters[2027].Income,$fy27IncomeResidual,([math]::Abs($quarters[2027].Income-$fy27IncomeResidual)*$fraction)
