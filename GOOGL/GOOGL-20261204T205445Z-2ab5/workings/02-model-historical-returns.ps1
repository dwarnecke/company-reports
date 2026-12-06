$ErrorActionPreference = 'Stop'

# Each annual vector is ordered FY2022, FY2023, FY2024, FY2025.
$bookEquity = [decimal[]] @(256.144,283.379,325.084,415.265)
$debtAndFinanceLeases = [decimal[]] @(14.999,14.616,16.535,51.043)
$cashAndMarketable = [decimal[]] @(113.762,110.916,95.657,126.843)
$privateSecurities = [decimal[]] @(30.492,31.008,37.982,68.687)
$cashReserve = [decimal]25
$operatingIncome = [decimal[]] @(74.842,84.293,112.390,129.039)
$pretax = [decimal[]] @(71.328,85.717,119.815,158.826)
$provision = [decimal[]] @(11.356,11.922,19.697,26.656)
$cashPaid = [decimal[]] @(0,19.164,27.353,21.526)

# Historical book proxy includes goodwill and has fewer provisions adjustments than the opening forecast.
$capital = for ($i=0; $i -lt 4; $i++) {
    $bookEquity[$i]+$debtAndFinanceLeases[$i]-$cashAndMarketable[$i]-$privateSecurities[$i]+$cashReserve
}
for ($i=1; $i -lt 4; $i++) {
    $etr = $provision[$i]/$pretax[$i]
    $avgCapital = ($capital[$i-1]+$capital[$i]) / 2
    $roic = $operatingIncome[$i]*(1-$etr)/$avgCapital
    "FY{0} capital {1:F1}, average capital {2:F1}, GAAP tax {3:P1}, cash tax {4:P1}, ROIC {5:P1}" -f (
        2022+$i
    ),$capital[$i],$avgCapital,$etr,($cashPaid[$i]/$pretax[$i]),$roic
}
