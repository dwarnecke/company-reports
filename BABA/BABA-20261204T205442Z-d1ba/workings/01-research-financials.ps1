$ErrorActionPreference = 'Stop'
$fx = [decimal]'6.6710'
$annual = [ordered]@{
    Revenue = @(1023670, 996347, 941168)
    OperatingIncome = @(50150, 140905, 113350)
    NetIncome = @(102127, 125976, 71332)
    DepreciationBundle = @(37067, 29260, 26640)
    AcquiredIntangibleAmortization = @(3350, 5702, 9503)
    IntangibleAndCopyrightAmortization = @(10051, 13199, 17864)
    PropertyCapex = @(126063, 85972, 32087)
    WorkingCapitalAndCopyright = @(20574, 25956, 8985)
    ShareBasedCompensation = @(14821, 15577, 18546)
    ProductDevelopmentExpense = @(66533, 57151, 52256)
    MinorityInterestsPurchased = @(16768, 21949, 5821)
    BusinessCombinationCash = @(1212, -353, 2204)
    StandaloneIntangiblePurchases = @(874, 0, 842)
    EquityAndDebtInvestments = @(63753, 10342, 15240)
    EquityMethodPurchases = @(3723, 3822, 3525)
    OperatingCashFlow = @(76213, 163509, 182593)
    InterestExpense = @(9793, 9596, 7947)
}
# Interim pairs are current first, prior second. All inputs above and below are RMB millions.
$interim = @{
    Revenue = @(540472, 495447)
    OperatingIncome = @(44277, 40353)
    NetIncome = @(74864, 62994)
    DepreciationBundle = @(25233, 15074)
    AcquiredIntangibleAmortization = @(1321, 1633)
    PropertyCapex = @(118155, 70177)
    ShareBasedCompensation = @(6731, 6870)
    ProductDevelopmentExpense = @(45161, 32096)
    MinorityInterestsPurchased = @(254, 1155)
    BusinessCombinationCash = @(19, 62)
    EquityAndDebtInvestments = @(66789, 18690)
    EquityMethodPurchases = @(2487, 1179)
    OperatingCashFlow = @(38635, 30771)
    InterestExpense = @(5091, 4995)
}
$segments = [ordered]@{
    ChinaEcommerce = @(554217, 508380, 107509)
    InternationalCommerce = @(144170, 132300, -2051)
    CloudIntelligence = @(158132, 118028, 14265)
    AllOthers = @(254367, 338347, -35737)
    Unallocated = @(2340, 1924, -5150)
    IntersegmentElimination = @(-89556, -102632, -2420)
}
$factor = [decimal]1
foreach ($period in 1..2) { $factor *= [decimal]'1.10' }
if (([decimal]121 / $factor) -ne 100) { throw 'Known calculation failed' }
function Format-Amount([decimal]$amount) { '{0:F2}' -f ($amount / $fx / 1000) }
"Line | TTM | FY26 | FY25 | FY24"
foreach ($line in $annual.Keys) {
    $years = $annual[$line]
    $ttm = 'ND'
    if ($interim.ContainsKey($line)) {
        $halves = $interim[$line]
        $ttm = Format-Amount ([decimal]$years[0] + $halves[0] - $halves[1])
    }
    "$line | $ttm | $((($years | ForEach-Object { Format-Amount $_ }) -join ' | '))"
}
$da = for ($i = 0; $i -lt 3; $i++) {
    [decimal]$annual.DepreciationBundle[$i] + $annual.AcquiredIntangibleAmortization[$i]
}
$ttmDa = $da[0] + $interim.DepreciationBundle[0] - $interim.DepreciationBundle[1] + $interim.AcquiredIntangibleAmortization[0] - $interim.AcquiredIntangibleAmortization[1]
"Matched D&A proxy | $(Format-Amount $ttmDa) | $((($da | ForEach-Object { Format-Amount $_ }) -join ' | '))"
"Segment | FY26 revenue | FY25 revenue | FY26 adjusted EBITA"
foreach ($name in $segments.Keys) {
    "$name | $((($segments[$name] | ForEach-Object { Format-Amount $_ }) -join ' | '))"
}
$ttmInterest = [decimal]$annual.InterestExpense[0] + $interim.InterestExpense[0] - $interim.InterestExpense[1]
$ttmEbit = [decimal]$annual.OperatingIncome[0] + $interim.OperatingIncome[0] - $interim.OperatingIncome[1]
"TTM GAAP interest coverage = {0:F2}x" -f ($ttmEbit / $ttmInterest)
"September funding data in USD billions"
foreach ($amount in @(192143,168017,487929,267209,23250,68541,79142)) { Format-Amount $amount }

