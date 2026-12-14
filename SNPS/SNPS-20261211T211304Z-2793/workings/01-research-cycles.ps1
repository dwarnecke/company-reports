# 01-research-cycles.ps1. USD millions except ESD aggregate, USD billions.
$history = @(
    [pscustomobject]@{ Year=2001; Revenue=680.350d; EBIT=-.251d; WCItems=@(-5.190d,-.231d,-8.072d,229.160d) }
    [pscustomobject]@{ Year=2002; Revenue=906.534d; EBIT=-80.317d; WCItems=@(5.275d,2.930d,-77.546d,5.993d) }
    [pscustomobject]@{ Year=2003; Revenue=1176.983d; EBIT=194.905d; WCItems=@(7.183d,66.289d,-31.840d,5.226d) }
    [pscustomobject]@{ Year=2007; Revenue=1212.469d; EBIT=118.044d; WCItems=@(-.124d,-6.557d,12.380d,142.002d) }
    [pscustomobject]@{ Year=2008; Revenue=1336.951d; EBIT=219.112d; WCItems=@(-8.571d,-22.338d,3.834d,6.856d) }
    [pscustomobject]@{ Year=2009; Revenue=1360.045d; EBIT=208.251d; WCItems=@(22.830d,11.416d,-28.206d,-96.606d) }
)
$cycles = @(
    [pscustomobject]@{ Name='2001-02'; Peak=4.0d; Trough=3.7d; StartYear=2001; EndYear=2002 }
    [pscustomobject]@{ Name='2007-09'; Peak=5.8d; Trough=4.8d; StartYear=2007; EndYear=2009 }
)
if ((100d - 83d) / 100d -ne .17d) { throw 'Decimal arithmetic test failed.' }
foreach ($year in $history) {
    $signedCashFlow = 0d
    foreach ($item in $year.WCItems) { $signedCashFlow += $item }
    [pscustomobject]@{ Year=$year.Year; OperatingMarginPct=[decimal]::Round(100d * $year.EBIT / $year.Revenue,2); WorkingCapitalInvestment=-$signedCashFlow }
}
foreach ($cycle in $cycles) {
    $marginSum = 0d
    foreach ($year in $history) {
        if ($year.Year -ge $cycle.StartYear -and $year.Year -le $cycle.EndYear) { $marginSum += $year.EBIT / $year.Revenue }
    }
    [pscustomobject]@{ Cycle=$cycle.Name; ESDDeclinePct=[decimal]::Round(100d * (1d - $cycle.Trough / $cycle.Peak),2); MeanOperatingMarginPct=[decimal]::Round(100d * $marginSum / ($cycle.EndYear - $cycle.StartYear + 1),2) } | Format-List
}
