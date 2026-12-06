# USD millions unless otherwise noted. Signs follow the source except where the
# label says investment, additions, or cost. Dates are in ISO format.
# Sources: Klarna Group plc FY2025 Form 20-F, statements F-5 and F-8, Notes 3, 4,
# 12 and 22, and Item 5.A. Q3 2026 Form 6-K, exhibit 99.1, pp. 3, 5, 8, 12,
# 25-27 and 30, and exhibit 99.2 of the separate earnings 6-K, pp. 5-8, 13.
# Four-period LTM bridge uses FY2025 + 9M2026 - 9M2025.
$annual = [ordered]@{
    'Revenue'                         = [decimal[]](3509, 2811, 2276)
    'Operating income'                = [decimal[]](-230, -121, -323)
    'Consolidated net income'         = [decimal[]](-273, 21, -244)
    'Net income to ordinary parent'   = [decimal[]](-294, 3, -249)
    'D&A and impairment, cash flow'   = [decimal[]](125, 189, 227)
    'SBC total cost, including tax'   = [decimal[]](157, 94, 44)
    'SBC operating expense'           = [decimal[]](156, 93, 43)
    'SBC cash-flow adjustment'        = [decimal[]](157, 92, 43)
    'Property and equipment capex'    = [decimal[]](3, 1, 1)
    'Intangible investment'           = [decimal[]](27, 44, 84)
    'Divestment, net of cash disposed'= [decimal[]](0, 188, 0)
    'Separate acquisition cash outflow reported' = [decimal[]](0, 0, 0)
    'Lease principal paid'            = [decimal[]](20, 25, 42)
    'IFRS operating cash flow'         = [decimal[]](-1032, 587, 808)
    'Consumer loans, FVOCI change'     = [decimal[]](-378, 0, 0)
    'Consumer loans, FVTPL change'     = [decimal[]](-413, -2, 0)
    'Consumer loans, amortized change'= [decimal[]](-2787, -1373, -1552)
    'Other financial assets change'   = [decimal[]](0, 0, 0)
    'Settlement and trade change'     = [decimal[]](-32, 197, -172)
    'Borrowings change in CFO'        = [decimal[]](-32, -16, -115)
    'Consumer deposits change'        = [decimal[]](2148, 820, 1516)
    'Bonds and T-bills >90d change'    = [decimal[]](-852, 286, 335)
    'Other assets and liabilities change' = [decimal[]](-140, -77, 355)
    'Processing and servicing costs'  = [decimal[]](809, 596, 541)
    'Credit loss provision'           = [decimal[]](794, 495, 353)
    'Funding costs'                   = [decimal[]](667, 503, 297)
    'Technology and product expense'  = [decimal[]](486, 444, 389)
    'Consumer service revenue'        = [decimal[]](397, 344, 237)
    'Transaction revenue'             = [decimal[]](2103, 1792, 1531)
    'Interest income'                 = [decimal[]](937, 675, 508)
    'Consumer receivables net gain'   = [decimal[]](73, 0, 0)
}

# Interim columns are 9M2026 and 9M2025. Zero for an absent, separately reported line.
$interim = [ordered]@{
    'Revenue'                         = [decimal[]](3063, 2427)
    'Operating income'                = [decimal[]](-9, -218)
    'Consolidated net income'         = [decimal[]](-55, -246)
    'Net income to ordinary parent'   = [decimal[]](-72, -247)
    'D&A and impairment, cash flow'   = [decimal[]](64, 102)
    'SBC total cost, including tax'   = [decimal[]](120, 124)
    'SBC operating expense'           = [decimal[]](120, 125)
    'SBC cash-flow adjustment'        = [decimal[]](120, 124)
    'Property and equipment capex'    = [decimal[]](1, 1)
    'Intangible investment'           = [decimal[]](25, 21)
    'Divestment, net of cash disposed'= [decimal[]](0, 0)
    'Separate acquisition cash outflow reported' = [decimal[]](0, 0)
    'Lease principal paid'            = [decimal[]](15, 14)
    'IFRS operating cash flow'         = [decimal[]](-383, 2006)
    'Consumer loans, FVOCI change'     = [decimal[]](-930, 0)
    'Consumer loans, FVTPL change'     = [decimal[]](170, 0)
    'Consumer loans, amortized change'= [decimal[]](-10, -1962)
    'Other financial assets change'   = [decimal[]](-568, 0)
    'Settlement and trade change'     = [decimal[]](-141, -32)
    'Borrowings change in CFO'        = [decimal[]](-5, 1267)
    'Consumer deposits change'        = [decimal[]](700, 3189)
    'Bonds and T-bills >90d change'    = [decimal[]](-1266, -969)
    'Other assets and liabilities change' = [decimal[]](212, -150)
    'Processing and servicing costs'  = [decimal[]](754, 559)
    'Credit loss provision'           = [decimal[]](579, 545)
    'Funding costs'                   = [decimal[]](524, 457)
    'Technology and product expense'  = [decimal[]](397, 358)
    'Consumer service revenue'        = [decimal[]](419, 287)
    'Transaction revenue'             = [decimal[]](1643, 1470)
    'Interest income'                 = [decimal[]](823, 670)
    'Consumer receivables net gain'   = [decimal[]](179, 0)
}

# Exchange reference observations published by the ECB on 2026-11-30, per EUR.
$usdPerEur = [decimal]1.0894
$sekPerEur = [decimal]11.2320
$dkkPerEur = [decimal]7.4736
$gbpPerEur = [decimal]0.83490

# Klarna Holding AB Annual Report 2022, pp. 16, 33, 37 and 41. Discrete SEK inputs.
$predecessorSek = [ordered]@{
    'GMV' = [decimal]837000
    'Revenue, management definition' = [decimal]19340
    'Statutory net operating income' = [decimal]16707
    'Statutory operating result' = [decimal]-10470
    'Consolidated net result' = [decimal]-10437
    'Credit losses' = [decimal]5718
    'D&A and impairment, income statement' = [decimal]1639
    'SBC cash-flow adjustment' = [decimal]954
    'Tangible investment' = [decimal]119
    'Intangible investment' = [decimal]949
    'Acquisitions cash used' = [decimal]3578
    'Other assets and liabilities cash change' = [decimal]-2129
    'Consumer loan cash investment' = [decimal]10901
    'CFO' = [decimal]2376
}

# Q3 2026 Form 6-K Notes 14-15, and earnings release p. 13.
$ordinary = [decimal]380350154
$parentRsus = [decimal]3695727
$subsidiaryRsuEquivalents = [decimal]1994972
$activeConsumersMillions = [decimal]122
$q3Gmv = [decimal]36053
$q3Revenue = [decimal]1009
$q3Processing = [decimal]255
$q3Provision = [decimal]201
$q3Funding = [decimal]182
$q3UsRevenue = [decimal]395
$q3UsTmd = [decimal]70
$q3ExUsTmd = [decimal]301
$q3UsGmv = [decimal]8200
$annualGmv = [decimal[]](127862, 105015, 92465)
$annualReportedTmd = [decimal[]](1238, 1217, 1085)
$trailingQuarterGmv = [decimal[]](38698, 33691, 36648, 36053)
$trailingQuarterTmd = [decimal[]](372, 389, 446, 371)
$trailingQuarterAdjustedOperatingIncome = [decimal[]](47, 68, 91, 21)
$trailingQuarterOperatingDai = [decimal[]](28, 24, 23, 22)
$fy2025Aov = [decimal]103
$holdingCet1 = [decimal]17.96
$holdingCet1IncludingGuidance = [decimal]13.53
$holdingTotalCapital = [decimal]22.71
$holdingTotalCapitalIncludingGuidance = [decimal]17.50
$q3Cash = [decimal]3536
$q3DebtSecurities = [decimal]2796
$q3Deposits = [decimal]12733
$q3Borrowings = [decimal]1728
$q3DerivativeLiabilities = [decimal]73
$q3LoanBalances = [decimal[]](8244, 1393, 364)
$marketTotalIssuance = [decimal]156.7
$marketKlarna = [decimal]23.9
$marketPayInFour = [decimal]78.3
$marketKlarnaPayInFour = [decimal]7
$marketPayInFour2023 = [decimal]43.9
$ukDpcSizeGbp = [decimal]13000
$swedishAmlFineSek = [decimal]500
$priceRunnerPrincipalApprox = [decimal[]](1000, 675, 950)
$priceRunnerInterestApprox = [decimal[]](400, 250, 300)
$registryNominalCapital = [decimal]70848.6743
$q3ClassB = [decimal]160587710
$q3Deferred = [decimal]167548879
$nominalShareValue = [decimal]0.00010

function Get-TrailingValue([decimal]$FullYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    $FullYear + $CurrentYtd - $PriorYtd
}

if ((Get-TrailingValue 100 90 70) -ne [decimal]120) {
    throw 'Trailing period calculation should equal 120.'
}
Write-Output 'Known check passed: 100 + 90 - 70 = 120.'

$columns = [ordered]@{
    'LTM 2026-09-30' = [ordered]@{}
    'FY2025' = [ordered]@{}
    'FY2024' = [ordered]@{}
    'FY2023' = [ordered]@{}
}

foreach ($line in $annual.Keys) {
    $values = $annual[$line]
    $ytd = $interim[$line]
    $columns['LTM 2026-09-30'][$line] = Get-TrailingValue $values[0] $ytd[0] $ytd[1]
    $columns['FY2025'][$line] = $values[0]
    $columns['FY2024'][$line] = $values[1]
    $columns['FY2023'][$line] = $values[2]
}

foreach ($period in $columns.Keys) {
    $data = $columns[$period]
    $data['Total cash capex'] = $data['Property and equipment capex'] + $data['Intangible investment']
    $data['Consumer loan cash investment'] = -($data['Consumer loans, FVOCI change'] + $data['Consumer loans, FVTPL change'] + $data['Consumer loans, amortized change'])
    $data['Other working capital investment proxy'] = -($data['Settlement and trade change'] + $data['Other assets and liabilities change'])
    $data['Total working balance-sheet investment'] = $data['Consumer loan cash investment'] + $data['Other working capital investment proxy'] - $data['Borrowings change in CFO'] - $data['Consumer deposits change'] - $data['Bonds and T-bills >90d change'] - $data['Other financial assets change']
    $data['TMD from rounded statement lines'] = $data['Revenue'] - $data['Processing and servicing costs'] - $data['Credit loss provision'] - $data['Funding costs']
    $data['Operating margin percent'] = [decimal]100 * $data['Operating income'] / $data['Revenue']
    Write-Output "`n$period"
    $data | Format-Table Name, Value -AutoSize | Out-String -Width 100 | Write-Output
}

$usdPerSek = $usdPerEur / $sekPerEur
$usdPerDkk = $usdPerEur / $dkkPerEur
$usdPerGbp = $usdPerEur / $gbpPerEur
Write-Output ('USD per SEK {0:N8}, USD per DKK {1:N8}, USD per GBP {2:N8}' -f $usdPerSek, $usdPerDkk, $usdPerGbp)
foreach ($line in $predecessorSek.Keys) {
    Write-Output ('FY2022 predecessor {0}: SEK {1:N0}m = USD {2:N1}m' -f $line, $predecessorSek[$line], ($predecessorSek[$line] * $usdPerSek))
}

$ltm = $columns['LTM 2026-09-30']
$fy2025 = $columns['FY2025']
$q3Tmd = $q3Revenue - $q3Processing - $q3Provision - $q3Funding
$ltmGmv = $trailingQuarterGmv[0] + $trailingQuarterGmv[1] + $trailingQuarterGmv[2] + $trailingQuarterGmv[3]
$ltmTmd = $trailingQuarterTmd[0] + $trailingQuarterTmd[1] + $trailingQuarterTmd[2] + $trailingQuarterTmd[3]
$ltmAdjustedOperatingIncome = $trailingQuarterAdjustedOperatingIncome[0] + $trailingQuarterAdjustedOperatingIncome[1] + $trailingQuarterAdjustedOperatingIncome[2] + $trailingQuarterAdjustedOperatingIncome[3]
$ltmOperatingDai = $trailingQuarterOperatingDai[0] + $trailingQuarterOperatingDai[1] + $trailingQuarterOperatingDai[2] + $trailingQuarterOperatingDai[3]
Write-Output ('Parent RSU-inclusive valuation share count: {0:N0}' -f ($ordinary + $parentRsus))
Write-Output ('Including subsidiary RSU equivalents on exchange: {0:N0}' -f ($ordinary + $parentRsus + $subsidiaryRsuEquivalents))
Write-Output ('September registry nominal capital tie-out: {0:N4} against {1:N4} USD' -f (($ordinary + $q3ClassB + $q3Deferred) * $nominalShareValue), $registryNominalCapital)
Write-Output ('LTM GMV {0:N0}, TMD {1:N0}, adjusted operating income {2:N0}, operating D&A incl. impairments {3:N0} USDm' -f $ltmGmv, $ltmTmd, $ltmAdjustedOperatingIncome, $ltmOperatingDai)
Write-Output ('LTM take rate {0:P2}, TMD margin {1:P2}, credit provision / GMV {2:P2}' -f ($ltm['Revenue'] / $ltmGmv), ($ltmTmd / $ltm['Revenue']), ($ltm['Credit loss provision'] / $ltmGmv))
Write-Output ('TMD per active consumer USD {0:N2} and ARPAC USD {1:N2}' -f ($ltmTmd / $activeConsumersMillions), ($ltm['Revenue'] / $activeConsumersMillions))
Write-Output ('FY2025 per average order: revenue {0:N2}, processing {1:N2}, credit losses {2:N2}, funding {3:N2}, TMD {4:N2} USD' -f ($fy2025['Revenue'] / $annualGmv[0] * $fy2025Aov), ($fy2025['Processing and servicing costs'] / $annualGmv[0] * $fy2025Aov), ($fy2025['Credit loss provision'] / $annualGmv[0] * $fy2025Aov), ($fy2025['Funding costs'] / $annualGmv[0] * $fy2025Aov), ($annualReportedTmd[0] / $annualGmv[0] * $fy2025Aov))
Write-Output ('Annual revenue take rates: {0:P2}, {1:P2}, {2:P2}' -f ($annual['Revenue'][0] / $annualGmv[0]), ($annual['Revenue'][1] / $annualGmv[1]), ($annual['Revenue'][2] / $annualGmv[2]))
Write-Output ('Q3 per USD 100 GMV: revenue {0:N2}, processing {1:N2}, credit {2:N2}, funding {3:N2}, TMD {4:N2}' -f (100 * $q3Revenue / $q3Gmv), (100 * $q3Processing / $q3Gmv), (100 * $q3Provision / $q3Gmv), (100 * $q3Funding / $q3Gmv), (100 * $q3Tmd / $q3Gmv))
Write-Output ('Q3 TMD margin: US {0:P1}, ex-US {1:P1}. Q3 US TMD per USD 100 GMV {2:N2}' -f ($q3UsTmd / $q3UsRevenue), ($q3ExUsTmd / ($q3Revenue - $q3UsRevenue)), (100 * $q3UsTmd / $q3UsGmv))
Write-Output ('FI capital headroom including guidance: CET1 {0:N2} pp, total capital {1:N2} pp' -f ($holdingCet1 - $holdingCet1IncludingGuidance), ($holdingTotalCapital - $holdingTotalCapitalIncludingGuidance))
Write-Output ('Q3 cash and debt securities {0:N0}, total net consumer receivables {1:N0}, non-deposit borrowing excluding derivatives {2:N0} USDm' -f ($q3Cash + $q3DebtSecurities), ($q3LoanBalances[0] + $q3LoanBalances[1] + $q3LoanBalances[2]), ($q3Borrowings - $q3DerivativeLiabilities))
Write-Output ('Deposits / (deposits + reported notes and other borrowings) {0:P1}' -f ($q3Deposits / ($q3Deposits + $q3Borrowings)))
Write-Output ('Fed estimated shares: overall {0:P1}, Pay in 4 {1:P1}, market Pay in 4 two-year growth {2:P1}' -f ($marketKlarna / $marketTotalIssuance), ($marketKlarnaPayInFour / $marketPayInFour), ($marketPayInFour / $marketPayInFour2023 - 1))
Write-Output ('UK deferred payment market is over USD {0:N1}m and Swedish AML fine is USD {1:N1}m at valuation date FX' -f ($ukDpcSizeGbp * $usdPerGbp), ($swedishAmlFineSek * $usdPerSek))
$priceRunnerPrincipalUsd = $priceRunnerPrincipalApprox[0] * $usdPerSek + $priceRunnerPrincipalApprox[1] * $usdPerDkk + $priceRunnerPrincipalApprox[2] * $usdPerGbp
$priceRunnerInterestUsd = $priceRunnerInterestApprox[0] * $usdPerSek + $priceRunnerInterestApprox[1] * $usdPerDkk + $priceRunnerInterestApprox[2] * $usdPerGbp
Write-Output ('Court approximate components converted at valuation date: USD {0:N1}m principal, {1:N1}m initial interest, {2:N1}m total' -f $priceRunnerPrincipalUsd, $priceRunnerInterestUsd, ($priceRunnerPrincipalUsd + $priceRunnerInterestUsd))
