$ErrorActionPreference = 'Stop'

# Descartes USD thousands from historical results and financial statements.
# Ordered by exposure window and then January-ended fiscal year.
$histories = [ordered]@{
    'Global financial crisis' = @(
        @{ Year = 'FY08'; Revenue = 59025; EBIT = 5248; NetIncome = 22443 }
        @{ Year = 'FY09'; Revenue = 66044; EBIT = 7729; NetIncome = 20210 }
        @{ Year = 'FY10'; Revenue = 73768; EBIT = 6383; NetIncome = 14350 }
        @{ Year = 'FY11'; Revenue = 99175; EBIT = 7738; NetIncome = 11539 }
        @{ Year = 'FY12'; Revenue = 113990; EBIT = 15225; NetIncome = 12026 }
    )
    'Pandemic' = @(
        @{ Year = 'FY19'; Revenue = 275171; EBIT = 41443; NetIncome = 31277 }
        @{ Year = 'FY20'; Revenue = 325791; EBIT = 52258; NetIncome = 36997 }
        @{ Year = 'FY21'; Revenue = 348664; EBIT = 71396; NetIncome = 52100 }
    )
    'Post-pandemic freight reset' = @(
        @{ Year = 'FY22'; Revenue = 424690; EBIT = 103434; NetIncome = 86282 }
        @{ Year = 'FY23'; Revenue = 486014; EBIT = 130434; NetIncome = 102236 }
        @{ Year = 'FY24'; Revenue = 572931; EBIT = 142849; NetIncome = 115907 }
        @{ Year = 'FY25'; Revenue = 651000; EBIT = 181124; NetIncome = 143273 }
    )
    '2025 ocean-rate reset' = @(
        @{ Year = 'FY25'; Revenue = 651000; EBIT = 181124; NetIncome = 143273 }
        @{ Year = 'FY26'; Revenue = 728992; EBIT = 209978; NetIncome = 163767 }
    )
}
$marginWindows = [ordered]@{
    'Global financial crisis' = @{ Peak = 'FY09'; Trough = 'FY10' }
    'Pandemic' = @{ Peak = 'FY20'; Trough = 'FY21' }
    'Post-pandemic freight reset' = @{ Peak = 'FY23'; Trough = 'FY24' }
    '2025 ocean-rate reset' = @{ Peak = 'FY25'; Trough = 'FY26' }
}
$pandemicQuarter = @(
    @{ Year = 'Q2FY20'; Revenue = 80540; EBIT = 13080 }
    @{ Year = 'Q2FY21'; Revenue = 84045; EBIT = 15064 }
)
$maerskOcean = @{
    PeakSales = 64299; TroughSales = 33653; PeakEBIT = 29149; TroughEBIT = 2227
    RecoverySales = 37388; RecoveryEBIT = 4743
    PeakRate = 4628; TroughRate = 2313; PeakVolume = 11924; TroughVolume = 11904
}
$maersk2025Revenue = 34975
$maersk2025EBIT = 1386

foreach ($window in $histories.GetEnumerator()) {
    $yearRows = $window.Value
    $yearRows | ForEach-Object {
        '{0}: revenue {1:0.000}; EBIT {2:0.000}; margin {3:P2}; net income {4:0.000}' -f
            $_.Year, ($_.Revenue / 1000), ($_.EBIT / 1000), ($_.EBIT / $_.Revenue), ($_.NetIncome / 1000)
    }
    $endpoints = $marginWindows[$window.Key]
    $twoYears = $yearRows | Where-Object { $_.Year -in @($endpoints.Peak, $endpoints.Trough) }
    $averageMargin = ($twoYears | ForEach-Object { $_.EBIT / $_.Revenue } | Measure-Object -Average).Average
    '{0}, shock-window mean GAAP margin: {1:P2}' -f $window.Key, $averageMargin
}
$pandemicQuarter | ForEach-Object { '{0}: {1:P2} EBIT margin' -f $_.Year, ($_.EBIT / $_.Revenue) }
'Maersk Ocean sales change: {0:P2}; rate change: {1:P2}; volume change: {2:P2}' -f
    ($maerskOcean.TroughSales / $maerskOcean.PeakSales - 1), ($maerskOcean.TroughRate / $maerskOcean.PeakRate - 1),
    ($maerskOcean.TroughVolume / $maerskOcean.PeakVolume - 1)
'Maersk Ocean EBIT margin peak, trough, 2024: {0:P2}, {1:P2}, {2:P2}' -f
    ($maerskOcean.PeakEBIT / $maerskOcean.PeakSales), ($maerskOcean.TroughEBIT / $maerskOcean.TroughSales),
    ($maerskOcean.RecoveryEBIT / $maerskOcean.RecoverySales)
'Maersk Ocean FY25 sales change from FY24: {0:P2}; FY25 EBIT margin: {1:P2}' -f
    ($maersk2025Revenue / $maerskOcean.RecoverySales - 1), ($maersk2025EBIT / $maersk2025Revenue)
