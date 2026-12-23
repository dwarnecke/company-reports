$ErrorActionPreference = 'Stop'

# Company filings, in USD thousands and thousands of shares unless noted.
$annual = @(
    @{ Year = 2026; Revenue = 30251613; Costs = @(27565812, 494126, 252862, 169267, 551753, 77670); Pretax = 1115469; ParentIncome = 831984; Equity = 21437733; DilutedAverage = 239616; HomebuildingRevenue = 29049550; HomebuildingEarnings = 1541768 },
    @{ Year = 2025; Revenue = 34186934; Costs = @(31519110); Pretax = 2813863; ParentIncome = 2078179; Equity = 21959417; DilutedAverage = 257746; HomebuildingRevenue = 32266680; HomebuildingEarnings = 3015252; DandA = 134310; Capex = 188629; SBC = 163494; WorkingCapitalCash = @(66764,-150921,-1549664,-186071,123733,-690751); CFO = 216812; Contributions = 253713; CapitalDistributions = 281536; Acquisitions = 254492 },
    @{ Year = 2024; Revenue = 35441452; Costs = @(30671689); Pretax = 5184908; ParentIncome = 3932533; Equity = 27870135; DilutedAverage = 272019; HomebuildingRevenue = 33906426; HomebuildingEarnings = 5342252; DandA = 115528; Capex = 171503; SBC = 176676; WorkingCapitalCash = @(-129212,-285095,-1631783,-113276,-218393,380380); CFO = 2403379; Contributions = 425562; CapitalDistributions = 231096; Acquisitions = 0 },
    @{ Year = 2023; Revenue = 34233366; Costs = @(28866807); Pretax = 5202304; ParentIncome = 3938511; Equity = 26580664; DilutedAverage = 283319; HomebuildingRevenue = 32660987; HomebuildingEarnings = 5527707; DandA = 110164; Capex = 99799; SBC = 160720; WorkingCapitalCash = @(-329191,2274083,-295761,-85005,-366728,-625862); CFO = 5179738; Contributions = 201042; CapitalDistributions = 99643; Acquisitions = 0 }
)
$nineMonths2026 = @{ DandA = 104610; Capex = 40829; SBC = 117907; CFO = -822184; Contributions = 87871; CapitalDistributions = 182632; WorkingCapitalCash = @(333172,-1738751,-794939,-103469,392267,-371236); Interest = 174629; Acquisitions = 0 }
$nineMonths2025 = @{ DandA = 99326; Capex = 103424; SBC = 138363; CFO = -1542675; Contributions = 203010; CapitalDistributions = 235593; WorkingCapitalCash = @(-10286,-1314933,-1248390,-209892,240394,-978048); Interest = 128203; Acquisitions = 254492 }
$augustClassA = 207876.222
$augustClassB = 30024.017
$augustClassAIssued = 263124.142
$novemberClassAParBalance = 26324
$parValue = 0.10
$novemberCash = 1287295
$novemberRevolverCommitments = 3795000
$novemberRevolverDraws = 0
$notes2027 = 1050000
$fy25HomebuildingInterestIncurred = 184589
$novemberGrossDebt = 4271605
$novemberDepositAssets = 7322911
$fy25DepositAssets = 6383633
$novemberOwnedInventory = 11490253
$fy25OwnedInventory = 9921232
$fy26BuybackCost = 940000
$fy26BuybackShares = 10000
$fy26NineMonthDividends = 366000
$fy26Q4DividendPerShare = 0.50

function Get-Sum($Values) { ($Values | Measure-Object -Sum).Sum }

for ($index = 0; $index -lt $annual.Count; $index++) {
    $year = $annual[$index]
    $prior = $annual[$index + 1]
    $operatingIncome = $year.Revenue - (Get-Sum $year.Costs)
    "FY{0} operating income: {1:N3}m; margin: {2:P2}; reported homebuilding margin: {3:P2}" -f $year.Year, ($operatingIncome / 1000), ($operatingIncome / $year.Revenue), ($year.HomebuildingEarnings / $year.HomebuildingRevenue)
    if ($prior) {
        "  ROE: {0:P2}" -f ($year.ParentIncome / (($year.Equity + $prior.Equity) / 2))
    }
    if ($year.ContainsKey('WorkingCapitalCash')) {
        "  Working-capital investment: {0:N3}m; CFO less net additions to properties and equipment: {1:N3}m" -f (-(Get-Sum $year.WorkingCapitalCash) / 1000), (($year.CFO - $year.Capex) / 1000)
    }
}

foreach ($item in @('DandA','Capex','SBC','CFO','Contributions','CapitalDistributions','Acquisitions')) {
    "{0}, 9M August 2026 / trailing August 2026: {1:N3}m / {2:N3}m" -f $item, ($nineMonths2026[$item] / 1000), (($annual[1][$item] + $nineMonths2026[$item] - $nineMonths2025[$item]) / 1000)
}

$nineMonthWorkingCapital = -(Get-Sum $nineMonths2026.WorkingCapitalCash)
$trailingWorkingCapital = -(Get-Sum $annual[1].WorkingCapitalCash) + $nineMonthWorkingCapital + (Get-Sum $nineMonths2025.WorkingCapitalCash)
"Working-capital investment, 9M August / trailing August: {0:N3}m / {1:N3}m" -f ($nineMonthWorkingCapital / 1000), ($trailingWorkingCapital / 1000)
$augustShares = $augustClassA + $augustClassB
$novemberShareEstimate = $augustShares + ($novemberClassAParBalance / $parValue - $augustClassAIssued)
"Shares, August actual / November proxy: {0:N3}m / {1:N3}m" -f ($augustShares / 1000), ($novemberShareEstimate / 1000)
$liquidity = $novemberCash + $novemberRevolverCommitments - $novemberRevolverDraws
$augustTrailingInterest = $fy25HomebuildingInterestIncurred + $nineMonths2026.Interest - $nineMonths2025.Interest
$fy26ReportedCostOperatingIncome = $annual[0].Revenue - (Get-Sum $annual[0].Costs)
"Liquidity before any letters of credit: {0:N3}m; 2027 note coverage by liquidity: {1:N2}x; net homebuilding debt: {2:N3}m" -f ($liquidity / 1000), ($liquidity / $notes2027), (($novemberGrossDebt - $novemberCash) / 1000)
"August trailing homebuilding interest incurred: {0:N3}m; FY26 operating profit / that interest: {1:N2}x" -f ($augustTrailingInterest / 1000), ($fy26ReportedCostOperatingIncome / $augustTrailingInterest)
"Owned inventory plus deposits book increase: {0:N3}m" -f (($novemberOwnedInventory + $novemberDepositAssets - $fy25OwnedInventory - $fy25DepositAssets) / 1000)
"FY26 buyback price: {0:C}; estimated dividends: {1:N3}m; FY26 buybacks / profit: {2:P1}" -f ($fy26BuybackCost / $fy26BuybackShares), (($fy26NineMonthDividends + $fy26Q4DividendPerShare * $augustShares) / 1000), ($fy26BuybackCost / $annual[0].ParentIncome)
