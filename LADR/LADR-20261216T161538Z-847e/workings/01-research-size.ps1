# US dollars in millions for company revenue, billions for mortgage balances.
$ltmRevenue = 417.276d
$historicalRevenue = [ordered]@{ FY19=515.762d; FY21=297.251d; FY22=414.298d; FY23=512.642d; FY25=385.913d }
$commercialMortgages = 4070.3d
$multifamilyMortgages = 2523.2d
$period10Market = 9000d
$currentLoanBalance = 3.006420d
$cases = @(
    @{ Id='A'; Period5=440d; Period10=510d; Period10Loans=4.6d; Probability=.55d }
    @{ Id='B'; Period5=530d; Period10=680d; Period10Loans=7.1d; Probability=.20d }
    @{ Id='C'; Period5=300d; Period10=330d; Period10Loans=2.3d; Probability=.20d }
    @{ Id='D'; Probability=.05d }
)
$comparisons = @(
    @{ Name='Latest originations recession, MBA broad series'; Peak=891d; Trough=429d }
    @{ Name='Latest recession, Walker Capital Markets origination fees'; Peak=440.044d; Trough=232.625d }
    @{ Name='Pandemic originations recession, MBA broad series'; Peak=713d; Trough=614d }
    @{ Name='Pandemic originations recession, MBA mortgage bankers'; Peak=600d; Trough=442d }
    @{ Name='Global financial crisis, MBA mortgage bankers'; Peak=507d; Trough=82d }
    @{ Name='Latest CRE price peak to trough through September 2026'; Peak=143.918119070283d; Trough=111.207258237526d }
    @{ Name='Global financial crisis real CRE price decline'; Peak=134.16706569052d; Trough=82.5577278418559d }
)

function Get-Cagr([decimal]$Start, [decimal]$End, [int]$Years) {
    $ratio = $End / $Start
    $low = 0d
    $high = 4d
    for ($iteration = 0; $iteration -lt 80; $iteration++) {
        $midpoint = ($low + $high) / 2d
        $power = 1d
        for ($period = 0; $period -lt $Years; $period++) { $power *= $midpoint }
        if ($power -lt $ratio) { $low = $midpoint } else { $high = $midpoint }
    }
    return (($low + $high) / 2d - 1d)
}

if ([decimal]::Round((Get-Cagr 100d 121d 2), 8) -ne .10d) { throw 'Known CAGR check failed.' }
$totalProbability = 0d
foreach ($case in $cases) { $totalProbability += $case.Probability }
if ($totalProbability -ne 1d) { throw 'Outcome probabilities must sum to 1.' }

$currentMarket = $commercialMortgages + $multifamilyMortgages
Write-Output ('Market now: ${0:N1}bn; period 10: ${1:N0}bn; CAGR {2:P2}; LADR current share {3:P3}' -f $currentMarket,$period10Market,(Get-Cagr $currentMarket $period10Market 10),($currentLoanBalance / $currentMarket))
foreach ($case in $cases) {
    if ($case.Id -eq 'D') { continue }
    Write-Output ('{0}: P5 ${1:N0}m, P10 ${2:N0}m, CAGRs to P5 {3:P2}, to P10 {4:P2}, P5-P10 {5:P2}; P10 share {6:P3}' -f $case.Id,$case.Period5,$case.Period10,(Get-Cagr $ltmRevenue $case.Period5 5),(Get-Cagr $ltmRevenue $case.Period10 10),(Get-Cagr $case.Period5 $case.Period10 5),($case.Period10Loans / $period10Market))
}
foreach ($item in $comparisons) { Write-Output ('{0}: {1:P2}' -f $item.Name, ($item.Trough / $item.Peak - 1d)) }
Write-Output ('Company revenue CAGRs: 2019-25 {0:P2}; 2021-25 {1:P2}; 2023-25 {2:P2}; LTM vs FY25 {3:P2}' -f (Get-Cagr $historicalRevenue.FY19 $historicalRevenue.FY25 6),(Get-Cagr $historicalRevenue.FY21 $historicalRevenue.FY25 4),(Get-Cagr $historicalRevenue.FY23 $historicalRevenue.FY25 2),($ltmRevenue / $historicalRevenue.FY25 - 1d))
