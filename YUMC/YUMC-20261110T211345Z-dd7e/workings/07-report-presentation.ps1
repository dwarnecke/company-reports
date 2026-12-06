$ErrorActionPreference = 'Stop'

# Presentation-only calculations from the reviewed schedules. US$ millions.
$rows = @(
    [pscustomobject]@{Outcome='IP franchise flywheel'; Period='P1'; Revenue=[decimal]14676.62; OwnerCash=[decimal]1005.37; NetBorrowing=[decimal]51.34; PV=[decimal]919.07},
    [pscustomobject]@{Outcome='IP franchise flywheel'; Period='P5'; Revenue=[decimal]17825.03; OwnerCash=[decimal]1332.08; NetBorrowing=[decimal]62.39; PV=[decimal]850.44},
    [pscustomobject]@{Outcome='IP franchise flywheel'; Period='P10'; Revenue=[decimal]22747.18; OwnerCash=[decimal]1772.39; NetBorrowing=[decimal]66.35; PV=[decimal]722.41},
    [pscustomobject]@{Outcome='IP franchise flywheel'; Period='Terminal'; Revenue=[decimal]23429.59; OwnerCash=[decimal]1825.52; NetBorrowing=([decimal]234.30*[decimal]0.291697014); PV=[decimal]11644.18},
    [pscustomobject]@{Outcome='Durable core'; Period='P1'; Revenue=[decimal]14469.50; OwnerCash=[decimal]954.60; NetBorrowing=[decimal]39.77; PV=[decimal]872.66},
    [pscustomobject]@{Outcome='Durable core'; Period='P5'; Revenue=[decimal]16220.26; OwnerCash=[decimal]1045.61; NetBorrowing=[decimal]47.31; PV=[decimal]667.55},
    [pscustomobject]@{Outcome='Durable core'; Period='P10'; Revenue=[decimal]18801.51; OwnerCash=[decimal]1165.47; NetBorrowing=[decimal]52.10; PV=[decimal]475.03},
    [pscustomobject]@{Outcome='Durable core'; Period='Terminal'; Revenue=[decimal]19271.55; OwnerCash=[decimal]1194.57; NetBorrowing=([decimal]183.08*[decimal]0.291697014); PV=[decimal]7066.68},
    [pscustomobject]@{Outcome='Store retrenchment'; Period='P1'; Revenue=[decimal]14226.23; OwnerCash=[decimal]876.91; NetBorrowing=[decimal]28.77; PV=[decimal]801.64},
    [pscustomobject]@{Outcome='Store retrenchment'; Period='P5'; Revenue=[decimal]13010.41; OwnerCash=[decimal]782.93; NetBorrowing=[decimal]-41.75; PV=[decimal]499.84},
    [pscustomobject]@{Outcome='Store retrenchment'; Period='P10'; Revenue=[decimal]13114.21; OwnerCash=[decimal]722.11; NetBorrowing=[decimal]32.52; PV=[decimal]294.33},
    [pscustomobject]@{Outcome='Store retrenchment'; Period='Terminal'; Revenue=[decimal]13310.93; OwnerCash=[decimal]732.74; NetBorrowing=([decimal]113.14*[decimal]0.291697014); PV=[decimal]3785.27},
    [pscustomobject]@{Outcome='Platform squeeze'; Period='P1'; Revenue=[decimal]14345.70; OwnerCash=[decimal]888.26; NetBorrowing=[decimal]31.67; PV=[decimal]812.01},
    [pscustomobject]@{Outcome='Platform squeeze'; Period='P5'; Revenue=[decimal]16782.44; OwnerCash=[decimal]821.61; NetBorrowing=[decimal]36.72; PV=[decimal]524.54},
    [pscustomobject]@{Outcome='Platform squeeze'; Period='P10'; Revenue=[decimal]18320.00; OwnerCash=[decimal]948.28; NetBorrowing=[decimal]40.08; PV=[decimal]386.51},
    [pscustomobject]@{Outcome='Platform squeeze'; Period='Terminal'; Revenue=[decimal]18594.80; OwnerCash=[decimal]962.27; NetBorrowing=([decimal]139.46*[decimal]0.291697014); PV=[decimal]4971.00}
)

Write-Output ('Known decimal test: ' + (([decimal]125 + [decimal]25 - [decimal]50) / [decimal]4))
Write-Output 'Outcome|Period|Revenue|PreFinOwnerCashMargin|OwnerCash|PV'
foreach ($row in $rows) {
    $margin = ($row.OwnerCash - $row.NetBorrowing) / $row.Revenue
    Write-Output ('{0}|{1}|{2:N2}|{3:P2}|{4:N2}|{5:N2}' -f $row.Outcome,$row.Period,$row.Revenue,$margin,$row.OwnerCash,$row.PV)
}

$weighted = [decimal]0.33*[decimal]65.4347 + [decimal]0.41*[decimal]46.6862 + [decimal]0.15*[decimal]32.3625 + [decimal]0.09*[decimal]36.9894
Write-Output ('ProbabilityTotal={0:N9}' -f ([decimal]0.33+[decimal]0.41+[decimal]0.15+[decimal]0.09+[decimal]0.02))
Write-Output ('WeightedFairValue={0:N4}' -f $weighted)
