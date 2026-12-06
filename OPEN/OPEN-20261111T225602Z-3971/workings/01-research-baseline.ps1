# Opendoor Technologies Inc. (OPEN) research-stage calculations
# All financial amounts are USD millions unless stated otherwise.
# Inputs are transcribed from the 2025 Form 10-K and the Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return ($Numerator / $Denominator) * [decimal]100
}

function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

Write-Output 'Arithmetic test'
$test = [decimal]2 + [decimal]3
Write-Output ("2 + 3 = {0}; expected 5; pass={1}" -f $test, ($test -eq [decimal]5))

# TTM inputs: FY 2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.
$ttmInputs = [ordered]@{
    Revenue = [ordered]@{ FY2025 = [decimal]4371; CYTD = [decimal]2625; PYTD = [decimal]3635 }
    NetLoss = [ordered]@{ FY2025 = [decimal]-1300; CYTD = [decimal]-553; PYTD = [decimal]-204 }
    DepreciationAndAmortization = [ordered]@{ FY2025 = [decimal]44; CYTD = [decimal]24; PYTD = [decimal]33 }
    CapitalExpenditures = [ordered]@{ FY2025 = [decimal]12; CYTD = [decimal]13; PYTD = [decimal]9 }
}

# Working-capital cash-flow contributions. Positive means cash released; investment is the negative.
$wcCash = [ordered]@{
    FY2025 = [ordered]@{ Escrow = [decimal]2; Inventory = [decimal]1172; OtherAssets = [decimal]-9; Payables = [decimal]-7; InterestPayable = [decimal]-2; LeaseLiabilities = [decimal]-1 }
    CYTD = [ordered]@{ Escrow = [decimal]-10; Inventory = [decimal]-1703; OtherAssets = [decimal]38; Payables = [decimal]-26; InterestPayable = [decimal]5; LeaseLiabilities = [decimal]-1 }
    PYTD = [ordered]@{ Escrow = [decimal]-3; Inventory = [decimal]1054; OtherAssets = [decimal]-15; Payables = [decimal]4; InterestPayable = [decimal]6; LeaseLiabilities = [decimal]-1 }
}

function Sum-Values($Map) {
    [decimal]$sum = 0
    foreach ($value in $Map.Values) { $sum += [decimal]$value }
    return $sum
}

$ttmResults = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttmResults[$line] = Ttm $v.FY2025 $v.CYTD $v.PYTD
}

$wcCashFY = Sum-Values $wcCash.FY2025
$wcCashCY = Sum-Values $wcCash.CYTD
$wcCashPY = Sum-Values $wcCash.PYTD
$wcInvestmentFY = -$wcCashFY
$wcInvestmentCY = -$wcCashCY
$wcInvestmentPY = -$wcCashPY
$wcInvestmentTtm = Ttm $wcInvestmentFY $wcInvestmentCY $wcInvestmentPY

Write-Output ''
Write-Output 'TTM bridge'
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    Write-Output ("{0}: FY2025={1}; CYTD={2}; PYTD={3}; TTM={4}" -f $line, $v.FY2025, $v.CYTD, $v.PYTD, $ttmResults[$line])
}
Write-Output ("Working-capital cash contribution: FY2025={0}; CYTD={1}; PYTD={2}" -f $wcCashFY, $wcCashCY, $wcCashPY)
Write-Output ("Working-capital investment: FY2025={0}; CYTD={1}; PYTD={2}; TTM={3}" -f $wcInvestmentFY, $wcInvestmentCY, $wcInvestmentPY, $wcInvestmentTtm)

# Historical inputs. Working-capital investment uses the same sign convention as above.
$history = @(
    [pscustomobject]@{ Year = 2021; Revenue = [decimal]8021; GrossProfit = [decimal]730; NetIncome = [decimal]-662; DandA = [decimal]47; Capex = [decimal]33; WorkingCapitalInvestment = [decimal]5724; SBC = [decimal]536; HomesSold = [decimal]21725; ContributionProfit = [decimal]525; ContributionMargin = [decimal]6.5 },
    [pscustomobject]@{ Year = 2022; Revenue = [decimal]15567; GrossProfit = [decimal]667; NetIncome = [decimal]-1353; DandA = [decimal]83; Capex = [decimal]37; WorkingCapitalInvestment = [decimal]-956; SBC = [decimal]171; HomesSold = [decimal]39183; ContributionProfit = [decimal]525; ContributionMargin = [decimal]3.4 },
    [pscustomobject]@{ Year = 2023; Revenue = [decimal]6946; GrossProfit = [decimal]487; NetIncome = [decimal]-275; DandA = [decimal]65; Capex = [decimal]37; WorkingCapitalInvestment = [decimal]-2557; SBC = [decimal]126; HomesSold = [decimal]18708; ContributionProfit = [decimal]-258; ContributionMargin = [decimal]-3.7 },
    [pscustomobject]@{ Year = 2024; Revenue = [decimal]5153; GrossProfit = [decimal]433; NetIncome = [decimal]-392; DandA = [decimal]48; Capex = [decimal]25; WorkingCapitalInvestment = [decimal]429; SBC = [decimal]114; HomesSold = [decimal]13593; ContributionProfit = [decimal]242; ContributionMargin = [decimal]4.7 },
    [pscustomobject]@{ Year = 2025; Revenue = [decimal]4371; GrossProfit = [decimal]350; NetIncome = [decimal]-1300; DandA = [decimal]44; Capex = [decimal]12; WorkingCapitalInvestment = [decimal]-1155; SBC = [decimal]159; HomesSold = [decimal]11791; ContributionProfit = [decimal]150; ContributionMargin = [decimal]3.4 }
)

Write-Output ''
Write-Output 'Five-year operating history and ratios'
foreach ($h in $history) {
    Write-Output ("{0}: GM={1:N2}%; net margin={2:N2}%; D&A/revenue={3:N2}%; capex/revenue={4:N2}%; capex/D&A={5:N2}%; WC investment/revenue={6:N2}%; SBC/revenue={7:N2}%; revenue/home=USD {8:N1}k; GP/home=USD {9:N1}k; contribution/home=USD {10:N1}k; contribution margin={11:N1}%" -f `
        $h.Year,
        (Pct $h.GrossProfit $h.Revenue),
        (Pct $h.NetIncome $h.Revenue),
        (Pct $h.DandA $h.Revenue),
        (Pct $h.Capex $h.Revenue),
        (Pct $h.Capex $h.DandA),
        (Pct $h.WorkingCapitalInvestment $h.Revenue),
        (Pct $h.SBC $h.Revenue),
        (($h.Revenue * [decimal]1000) / $h.HomesSold),
        (($h.GrossProfit * [decimal]1000) / $h.HomesSold),
        (($h.ContributionProfit * [decimal]1000) / $h.HomesSold),
        $h.ContributionMargin)
}

# TTM net borrowing: new debt less principal repayments.
$netBorrowingFY2025 = ([decimal]75 + [decimal]684) - ([decimal]1176 + [decimal]1489)
$netBorrowingCYTD = ([decimal]650 + [decimal]1766) - ([decimal]135 + [decimal]526)
$netBorrowingPYTD = ([decimal]75 + [decimal]684) - ([decimal]0 + [decimal]1268)
$netBorrowingTtm = Ttm $netBorrowingFY2025 $netBorrowingCYTD $netBorrowingPYTD

# Other identified reinvestment: Doma acquisition plus purchases of non-marketable securities.
$otherReinvestmentFY2025 = [decimal]6
$otherReinvestmentCYTD = [decimal]10 + [decimal]5
$otherReinvestmentPYTD = [decimal]6
$otherReinvestmentTtm = Ttm $otherReinvestmentFY2025 $otherReinvestmentCYTD $otherReinvestmentPYTD

$rawOwnerCashFlow = $ttmResults.NetLoss + $ttmResults.DepreciationAndAmortization - $ttmResults.CapitalExpenditures - $wcInvestmentTtm - $otherReinvestmentTtm + $netBorrowingTtm

Write-Output ''
Write-Output 'Raw, unnormalized TTM owner-cash-flow bridge'
Write-Output ("Net borrowing: FY2025={0}; CYTD={1}; PYTD={2}; TTM={3}" -f $netBorrowingFY2025, $netBorrowingCYTD, $netBorrowingPYTD, $netBorrowingTtm)
Write-Output ("Other reinvestment: FY2025={0}; CYTD={1}; PYTD={2}; TTM={3}" -f $otherReinvestmentFY2025, $otherReinvestmentCYTD, $otherReinvestmentPYTD, $otherReinvestmentTtm)
Write-Output ("Owner cash flow = NI {0} + D&A {1} - capex {2} - WC investment {3} - other reinvestment {4} + net borrowing {5} = {6}" -f `
    $ttmResults.NetLoss, $ttmResults.DepreciationAndAmortization, $ttmResults.CapitalExpenditures, $wcInvestmentTtm, $otherReinvestmentTtm, $netBorrowingTtm, $rawOwnerCashFlow)
Write-Output 'SBC is already an expense in net income and is not added back.'

# Q3 2026 unit economics and inventory capital intensity.
$q3Revenue = [decimal]1022
$q3GrossProfit = [decimal]38
$q3ContributionProfit = [decimal]34
$q3HomesSold = [decimal]2728
$q2Inventory = [decimal]1845
$q3Inventory = [decimal]2568
$q3HomesInventory = [decimal]7596
$q3AssetBackedDebt = [decimal]2364
$averageInventory = ($q2Inventory + $q3Inventory) / [decimal]2
$quarterlyContributionReturn = $q3ContributionProfit / $averageInventory
$simpleAnnualizedContributionReturn = $quarterlyContributionReturn * [decimal]4

Write-Output ''
Write-Output 'Q3 2026 unit economics'
Write-Output ("Revenue/home sold=USD {0:N1}k; gross profit/home sold=USD {1:N1}k; contribution/home sold=USD {2:N1}k" -f `
    (($q3Revenue * [decimal]1000) / $q3HomesSold),
    (($q3GrossProfit * [decimal]1000) / $q3HomesSold),
    (($q3ContributionProfit * [decimal]1000) / $q3HomesSold))
Write-Output ("Inventory/home at quarter-end=USD {0:N1}k; asset-backed debt/inventory={1:N2}%" -f `
    (($q3Inventory * [decimal]1000) / $q3HomesInventory),
    (Pct $q3AssetBackedDebt $q3Inventory))
Write-Output ("Contribution profit / average inventory={0:N2}% for Q3; simple annualized={1:N2}% (before interest and fixed corporate costs; not ROIC)" -f `
    (Pct $q3ContributionProfit $averageInventory),
    ($simpleAnnualizedContributionReturn * [decimal]100))

# Valuation-date share convention.
$coverShares = [decimal]930.238919
$ordinaryRsus = [decimal]27.591
$options = [decimal]2.823
$espp = [decimal]1.124
$baseDilutedShares = $coverShares + $ordinaryRsus + $options + $espp
$marketConditionRsus = [decimal]107.602
$warrants = [decimal]99.587
$convertibleShares = [decimal]159.522

Write-Output ''
Write-Output 'Share count (millions)'
Write-Output ("Base diluted shares={0:N6} = cover shares {1:N6} + ordinary RSUs {2:N3} + options {3:N3} + ESPP {4:N3}" -f $baseDilutedShares, $coverShares, $ordinaryRsus, $options, $espp)
Write-Output ("Excluded contingent/alternative-settlement instruments: market RSUs={0:N3}; warrants={1:N3}; convertibles={2:N3}; total={3:N3}" -f `
    $marketConditionRsus, $warrants, $convertibleShares, ($marketConditionRsus + $warrants + $convertibleShares))

# Excess-asset convention.
$unrestrictedCash = [decimal]910
$minimumOperatingCash = [decimal]500
$excessCash = $unrestrictedCash - $minimumOperatingCash
$equityInvestments = [decimal]73
Write-Output ''
Write-Output 'Excess assets (judgment plus sourced balances)'
Write-Output ("Unrestricted cash {0} - minimum operating cash judgment {1} = excess cash {2}" -f $unrestrictedCash, $minimumOperatingCash, $excessCash)
Write-Output ("Excess cash {0} + equity investments at carrying value {1} = total potential excess assets {2}" -f $excessCash, $equityInvestments, ($excessCash + $equityInvestments))
