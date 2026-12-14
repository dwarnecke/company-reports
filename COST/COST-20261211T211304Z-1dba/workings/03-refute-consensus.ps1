$ErrorActionPreference = 'Stop'

# MarketScreener Projected Income Statement, annual and quarterly views,
# and Costco's Q1 8-K. USD billions. Other is EBT minus EBIT plus interest.
$fiscal = @(
    @{ Revenue=331.252d; Ebit=12.992d; Interest=0.1456d; Ebt=13.208d; NI=10.132d },
    @{ Revenue=355.608d; Ebit=14.351d; Interest=0.1398d; Ebt=14.886d; NI=11.166d },
    @{ Revenue=380.618d; Ebit=15.741d; Interest=0.1302d; Ebt=16.373d; NI=12.285d }
)
$actual27Q1 = @{ Revenue=75.767d; Ebit=2.920d; Interest=0.033d; Ebt=3.078d; NI=2.514d }
$q27 = @(
    @{ Revenue=76.874d; Ebit=2.878d; Interest=0.03524d; Ebt=2.880d; NI=2.182d },
    @{ Revenue=76.153d; Ebit=3.112d; Interest=0.03517d; Ebt=3.226d; NI=2.386d },
    @{ Revenue=102.973d; Ebit=4.133d; Interest=0.04031d; Ebt=4.277d; NI=3.195d }
)
$q28 = @(
    @{ Revenue=80.306d; Ebit=3.079d; Interest=0.03137d; Ebt=3.174d; NI=2.387d },
    @{ Revenue=82.327d; Ebit=3.204d; Interest=0.03123d; Ebt=3.325d; NI=2.487d },
    @{ Revenue=81.821d; Ebit=3.416d; Interest=0.03123d; Ebt=3.527d; NI=2.641d },
    @{ Revenue=113.981d; Ebit=4.635d; Interest=0.04171d; Ebt=4.831d; NI=3.616d }
)
# Costco's FY2026 10-K and Q1/Q2 FY2026 SEC income statements.
$historical26 = @{ Revenue=303.154d; Ebit=11.685d; Interest=0.145d; Ebt=12.251d; NI=9.226d }
$historical26q1 = @{ Revenue=67.307d; Ebit=2.463d; Interest=0.035d; Ebt=2.583d; NI=2.001d }
$historical26q2 = @{ Revenue=69.597d; Ebit=2.606d; Interest=0.033d; Ebt=2.721d; NI=2.035d }
$shares = 444.138d
$weights = @{ A=0.64d; B=0.20d; C=0.15d; D=0.01d }
$end27 = [datetime]'2027-08-29'
$end28 = [datetime]'2028-09-03'
$valueDate = [datetime]'2026-12-11'
$weeksInQuarter = 12
$holidaySalesFactor = 1.20d
$cutoff27 = [decimal]($valueDate-[datetime]'2026-11-22').Days/(7*$weeksInQuarter)
$cutoff28 = [decimal]($valueDate.AddYears(1)-$end27.AddDays(7*$weeksInQuarter)).Days/(7*$weeksInQuarter)
$cutoff29 = [decimal]($valueDate.AddYears(2)-$end28.AddDays(7*$weeksInQuarter)).Days/(7*$weeksInQuarter)

function Sum-Number($v) {
    $s=0d
    foreach ($n in $v) { $s += [decimal]$n }
    $s
}

if ((Sum-Number $weights.Values) -ne 1d -or 44.4138d*1000d/$shares -ne 100d) { throw 'Known EPS or weights check failed' }
$consensus1 = @{}
$consensus2 = @{}
foreach ($line in @('Revenue','Ebit','Interest','Ebt','NI')) {
    $season = 1d
    if ($line -eq 'Revenue') { $season = $holidaySalesFactor }
    $annual27Remaining=$fiscal[0][$line]-$actual27Q1[$line]
    $within27=$annual27Remaining*(1d-$q27[0][$line]*(($cutoff27*$season)/(Sum-Number ($q27 | ForEach-Object {$_[$line]}))))
    $through28=$fiscal[1][$line]*($q28[0][$line]+$q28[1][$line]*$cutoff28*$season)/
        (Sum-Number ($q28 | ForEach-Object {$_[$line]}))
    $through29=$fiscal[2][$line]*($historical26q1[$line]+$historical26q2[$line]*$cutoff29*$season)/$historical26[$line]
    $consensus1[$line]=$within27+$through28
    $consensus2[$line]=$fiscal[1][$line]-$through28+$through29
}

$model=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
$report = foreach ($period in 1..2) {
    $c=@($consensus1,$consensus2)[$period-1]
    $a=$model | Where-Object {$_.ID -eq 'A' -and [int]$_.Period -eq $period}
    $r=0d
    $n=0d
    foreach ($row in ($model | Where-Object { [int]$_.Period -eq $period })) {
        $r+=[decimal]$row.Revenue*$weights[$row.ID]
        $n+=[decimal]$row.NI*$weights[$row.ID]
    }
    # D's event is in P3. Assign A's normal pre-event operations in P1/2
    # solely for the earnings diagnostic, since D has an estate schedule.
    $r+=[decimal]$a.Revenue*$weights.D
    $n+=[decimal]$a.NI*$weights.D
    $gap=$c.NI-[decimal]$a.NI
    $other=$c.Ebt-$c.Ebit+$c.Interest
    $basis=$other*$c.NI/$c.Ebt
    $scale=($c.Revenue-[decimal]$a.Revenue)*[decimal]$a.NI/[decimal]$a.Revenue
    $margin=$gap-$basis-$scale
    if ([math]::Abs($gap-$basis-$scale-$margin) -gt 0.00000001d) { throw 'Gap does not add up' }
    [pscustomobject]@{Period=$period; Series='Rebased MarketScreener consensus'; Revenue=$c.Revenue; NI=$c.NI; EPS=$c.NI*1000d/$shares}
    [pscustomobject]@{Period=$period; Series='Probability-weighted model'; Revenue=$r; NI=$n; EPS=$n*1000d/$shares}
    [pscustomobject]@{Period=$period; Series='A Warehouse Replication'; Revenue=[decimal]$a.Revenue; NI=[decimal]$a.NI; EPS=[decimal]$a.NI*1000d/$shares}
    'P{0} gap {1:F6} basis {2:F6} scale {3:F6} margin {4:F6} inferred pretax other {5:F6} consensus EBT {6:F6} EBIT {7:F6}' -f
        $period,$gap,$basis,$scale,$margin,$other,$c.Ebt,$c.Ebit | Write-Host
}
$report | Format-Table | Out-String -Width 200
$report | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
