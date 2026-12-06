$ErrorActionPreference = 'Stop'
# All financial inputs are USD thousands. Source locations are in the financials table.
$annual = @(
    @{ Year = 'FY25'; Revenue = 529832; Gross = 295629; Sga = 229203; Net = 52203; Dep = 14952; Capex = 25545; Sbc = 2930; Film = -272; CFO = 65052; WC = @(-11317,-5433,3340,8021,-586,1147) }
    @{ Year = 'FY24'; Revenue = 496404; Gross = 272518; Sga = 206238; Net = 51785; Dep = 14772; Capex = 19317; Sbc = 2175; Film = 513; CFO = 47087; WC = @(-6550,-7742,-750,-3480,-2298,427) }
    @{ Year = 'FY23'; Revenue = 486114; Gross = 264392; Sga = 198992; Net = 52805; Dep = 13657; Capex = 18295; Sbc = 2089; Film = -1913; CFO = 64310; WC = @(7102,5870,6776,-11083,-1310,-2987) }
)
$q3CurrentYtd = @{ Revenue = 353104; Gross = 201743; Sga = 162387; Net = 29832; Dep = 12025; Capex = 20821 }
$q3PriorYtd = @{ Revenue = 375321; Gross = 210319; Sga = 165268; Net = 35808; Dep = 11067; Capex = 12872 }
$augCurrentYtd = @{ Sbc = -189; Film = -66; CFO = 26146; WC = @(881,5066,-1730,-9813,-1482,-1399) }
$augPriorYtd = @{ Sbc = 1172; Film = 0; CFO = 32017; WC = @(-11240,2928,2950,3657,-1513,-83) }
$octCurrent = @(80254,14712,12693,-16001,-16433,-13822,-4360)
$octPrior = @(83275,15566,11568,-17442,-19853,-14163,-4792)
$priorYearTariffRefund = [decimal]7000
$afterTaxRefund = [decimal]5338
$discreteTax = [decimal]482
function Sum-Decimal($amounts) {
    $result = [decimal]0
    foreach ($amount in $amounts) { $result += [decimal]$amount }
    return $result
}
if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne 100) { throw 'Decimal arithmetic check failed.' }
foreach ($year in $annual) {
    $ebit = [decimal]$year.Gross - $year.Sga
    [pscustomobject]@{
        Period = $year.Year; Revenue = $year.Revenue; EBIT = $ebit; NetIncome = $year.Net
        DA = $year.Dep; Capex = $year.Capex; SBC = $year.Sbc
        WCInvestment = -(Sum-Decimal $year.WC); FilmInvestment = -$year.Film; CFO = $year.CFO
        EBITMarginPercent = [decimal]100 * $ebit / $year.Revenue
    } | Format-List
}
$ttm = @{}
foreach ($key in $q3CurrentYtd.Keys) {
    $ttm[$key] = [decimal]$annual[0][$key] + $q3CurrentYtd[$key] - $q3PriorYtd[$key]
}
$ttmEbit = $ttm.Gross - $ttm.Sga
[pscustomobject]@{
    Period = 'October 2026 TTM'; Revenue = $ttm.Revenue; EBIT = $ttmEbit
    NetIncome = $ttm.Net; DA = $ttm.Dep; Capex = $ttm.Capex
    AdjustedEBIT = $ttmEbit - $priorYearTariffRefund
    AdjustedNet = $ttm.Net - $afterTaxRefund + $discreteTax
    WorkingCapitalBalanceChangeProxy = (Sum-Decimal $octCurrent) - (Sum-Decimal $octPrior)
} | Format-List
[pscustomobject]@{
    Period = 'August 2026 TTM cash-flow corroboration'
    SBC = [decimal]$annual[0].Sbc + $augCurrentYtd.Sbc - $augPriorYtd.Sbc
    OperatingCashFlow = [decimal]$annual[0].CFO + $augCurrentYtd.CFO - $augPriorYtd.CFO
    FilmInvestment = -([decimal]$annual[0].Film + $augCurrentYtd.Film - $augPriorYtd.Film)
    WCInvestment = -((Sum-Decimal $annual[0].WC) + (Sum-Decimal $augCurrentYtd.WC) - (Sum-Decimal $augPriorYtd.WC))
} | Format-List
