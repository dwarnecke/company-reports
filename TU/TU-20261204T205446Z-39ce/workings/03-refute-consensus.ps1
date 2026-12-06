$ErrorActionPreference='Stop'
# MarketScreener Canada, TELUS Financial Calendar, annual and quarterly tables.
# Inputs are CAD billions except reported CAD EPS.
$fx=1.0801d/1.5412d
$shares=1.615d
$consensus=@{
    FY27Revenue=20.143d; FY28Revenue=20.132d
    FY27Q1Revenue=4.990d; FY27Q2Revenue=4.933d; FY27Q3Revenue=5.031d
    FY26Q4Revenue=5.160d; FY26Q4NI=.0999d
    FY27NI=.881d; FY28NI=1.069d
    FY26Q4Eps=.10d; FY27Eps=.53d; FY28Eps=.63d
}
$schedule = Import-Csv ./03-refute-schedules.csv
$date=[datetime]'2026-12-04'
$start27=[datetime]'2026-12-31'
$start28=[datetime]'2027-12-31'
$tails27=($start28-$date.AddYears(1)).Days
$tailQ4=$tails27/92d
$growth27=($date.AddYears(1)-$start27).Days/365d
$growth28=($date.AddYears(2)-$start28).Days/366d
$q427=$consensus.FY27Revenue-$consensus.FY27Q1Revenue-$consensus.FY27Q2Revenue-$consensus.FY27Q3Revenue
$readings=@(
    @{Period=1; Revenue=$consensus.FY26Q4Revenue*$tailQ4+$consensus.FY27Revenue-$q427*$tailQ4
        NI=$consensus.FY26Q4NI*$tailQ4+$consensus.FY27NI*$growth27
        HeadlineEPS=$consensus.FY26Q4Eps*$tailQ4+$consensus.FY27Eps*$growth27},
    @{Period=2; Revenue=$q427*$tailQ4+$consensus.FY28Revenue*$growth28
        NI=$consensus.FY27NI*(1d-$growth27)+$consensus.FY28NI*$growth28
        HeadlineEPS=$consensus.FY27Eps*(1d-$growth27)+$consensus.FY28Eps*$growth28}
)
"FY27 implied Q4 revenue CAD bn $q427, Q4 remaining weight $tailQ4, FY27 weight $growth27, FY28 weight $growth28"
foreach ($estimate in $readings) {
    $scenario=$schedule | Where-Object { $_.ID -eq 'A' -and $_.Period -eq $estimate.Period }
    $revenue=$estimate.Revenue*$fx
    $netIncome=$estimate.NI*$fx
    $gap=$netIncome-[decimal]$scenario.NI
    $scale=($revenue-[decimal]$scenario.Revenue)*[decimal]$scenario.NI/[decimal]$scenario.Revenue
    [pscustomobject]@{
        Period=$estimate.Period
        ConsensusRevenue=$revenue; ConsensusNI=$netIncome; ConsensusEPS=$netIncome/$shares
        ConsensusHeadlineEPSBeforeShareRebase=$estimate.HeadlineEPS*$fx
        Gap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale
        OutcomeAMargin=[decimal]$scenario.NI/[decimal]$scenario.Revenue
    } | Format-List
}

