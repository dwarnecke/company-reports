$ErrorActionPreference = 'Stop'

# Charter Communications research-stage calculations.
# All currency inputs are USD millions unless stated otherwise.

# Arithmetic smoke test required before the substantive calculations.
$known = ([decimal]2 + [decimal]3) * [decimal]4
if ($known -ne [decimal]20) { throw "Decimal arithmetic smoke test failed" }
Write-Output "Decimal arithmetic smoke test: (2 + 3) * 4 = $known (expected 20)"

# TTM = FY 2025 + 9M 2026 - 9M 2025.
$ttmInputs = [ordered]@{
    Revenue = [decimal[]]@(54774, 42045, 41173)
    NetIncomeAttributable = [decimal[]]@(4987, 58, 3655)
    DepreciationAmortization = [decimal[]]@(8711, 7029, 6517)
    CapitalExpenditures = [decimal[]]@(11659, 8753, 8324)
    StockCompensation = [decimal[]]@(673, 518, 530)
    OperatingIncome = [decimal[]]@(12908, 2745, 9647)
    AccountsReceivableCashFlowChange = [decimal[]]@(-416, -216, -334)
    PrepaidsOtherAssetsCashFlowChange = [decimal[]]@(-517, -284, -355)
    PayablesAccrualsOtherCashFlowChange = [decimal[]]@(280, 706, 446)
    LongTermDebtBorrowings = [decimal[]]@(15485, 25010, 12019)
    EIPFacilityBorrowings = [decimal[]]@(375, 247, 292)
    DebtRepayments = [decimal[]]@(14797, 21149, 10921)
}

function Get-Ttm([decimal[]]$values) {
    return $values[0] + $values[1] - $values[2]
}

Write-Output "`nTTM bridge (FY 2025 + 9M 2026 - 9M 2025):"
foreach ($name in $ttmInputs.Keys) {
    $v = $ttmInputs[$name]
    $result = Get-Ttm $v
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $name, $v[0], $v[1], $v[2], $result)
}

# Product and customer-type revenue use the same TTM bridge. These categories
# reconcile to consolidated revenue but are not separate accounting segments.
$productRevenueInputs = [ordered]@{
    Internet = [decimal[]]@(23765, 18113, 17960)
    Mobile = [decimal[]]@(3762, 3096, 2604)
    Video = [decimal[]]@(13703, 9816, 10580)
    Voice = [decimal[]]@(1350, 1010, 1035)
    Residential = [decimal[]]@(42580, 32123, 32267)
    Commercial = [decimal[]]@(7315, 5855, 5395)
    AdvertisingSales = [decimal[]]@(1468, 1198, 1031)
    Other = [decimal[]]@(3411, 2869, 2480)
}

Write-Output "`nTTM product/customer-type revenue bridge:"
foreach ($name in $productRevenueInputs.Keys) {
    $v = $productRevenueInputs[$name]
    $result = Get-Ttm $v
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $name, $v[0], $v[1], $v[2], $result)
}
$productTtmTotal = (Get-Ttm $productRevenueInputs.Residential) +
    (Get-Ttm $productRevenueInputs.Commercial) +
    (Get-Ttm $productRevenueInputs.AdvertisingSales) +
    (Get-Ttm $productRevenueInputs.Other)
Write-Output "TTM customer-type revenue reconciliation = $productTtmTotal (consolidated revenue expected $(Get-Ttm $ttmInputs.Revenue))"
if ($productTtmTotal -ne (Get-Ttm $ttmInputs.Revenue)) { throw "TTM customer-type revenue does not reconcile" }

$ttmRevenue = Get-Ttm $ttmInputs.Revenue
$ttmNi = Get-Ttm $ttmInputs.NetIncomeAttributable
$ttmDa = Get-Ttm $ttmInputs.DepreciationAmortization
$ttmCapex = Get-Ttm $ttmInputs.CapitalExpenditures
$ttmSbc = Get-Ttm $ttmInputs.StockCompensation
$ttmOpIncome = Get-Ttm $ttmInputs.OperatingIncome
$ttmWcCashEffect = (Get-Ttm $ttmInputs.AccountsReceivableCashFlowChange) +
    (Get-Ttm $ttmInputs.PrepaidsOtherAssetsCashFlowChange) +
    (Get-Ttm $ttmInputs.PayablesAccrualsOtherCashFlowChange)
$ttmWcInvestment = -$ttmWcCashEffect
$ttmNetBorrowing = (Get-Ttm $ttmInputs.LongTermDebtBorrowings) +
    (Get-Ttm $ttmInputs.EIPFacilityBorrowings) -
    (Get-Ttm $ttmInputs.DebtRepayments)
$ttmOwnerCashBeforeAcquisitions = $ttmNi + $ttmDa - $ttmCapex - $ttmWcInvestment + $ttmNetBorrowing
$coxCashAcquisition = [decimal]4158
$ttmOwnerCashAfterAcquisitions = $ttmOwnerCashBeforeAcquisitions - $coxCashAcquisition
$franchiseImpairment = [decimal]6326
$adjustedOpIncomeBeforeFranchiseImpairment = $ttmOpIncome + $franchiseImpairment

Write-Output "`nDerived TTM values:"
Write-Output "Working-capital cash effect = $ttmWcCashEffect; working-capital investment = $ttmWcInvestment"
Write-Output "Disclosed long-term and EIP net borrowing = $ttmNetBorrowing (excludes changes embedded in financing 'Other, net')"
Write-Output "Mechanical reported owner-cash bridge before acquisition reinvestment = $ttmOwnerCashBeforeAcquisitions (not a normalized result)"
Write-Output "After separately identified Cox cash acquisition reinvestment of $coxCashAcquisition = $ttmOwnerCashAfterAcquisitions (diagnostic only)"
Write-Output ("Reported operating margin = {0:N3}%" -f (($ttmOpIncome / $ttmRevenue) * 100))
Write-Output ("Operating margin before franchise impairment only = {0:N3}%" -f (($adjustedOpIncomeBeforeFranchiseImpairment / $ttmRevenue) * 100))
Write-Output ("Net margin = {0:N3}%" -f (($ttmNi / $ttmRevenue) * 100))
Write-Output ("D&A / revenue = {0:N3}%" -f (($ttmDa / $ttmRevenue) * 100))
Write-Output ("Capex / revenue = {0:N3}%" -f (($ttmCapex / $ttmRevenue) * 100))
Write-Output ("Working-capital investment / revenue = {0:N3}%" -f (($ttmWcInvestment / $ttmRevenue) * 100))
Write-Output ("SBC / revenue = {0:N3}%" -f (($ttmSbc / $ttmRevenue) * 100))

# Fiscal-year history.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]51682; OperatingIncome=[decimal]10526; NetIncome=[decimal]4654; DA=[decimal]9345; Capex=[decimal]7635; SBC=[decimal]430; AR=[decimal]-35; Prepaids=[decimal]-167; Payables=[decimal]362; TreasuryStock=[decimal]15431; NciPurchases=[decimal]2234 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]54022; OperatingIncome=[decimal]11962; NetIncome=[decimal]5055; DA=[decimal]8903; Capex=[decimal]9376; SBC=[decimal]470; AR=[decimal]-342; Prepaids=[decimal]-202; Payables=[decimal]148; TreasuryStock=[decimal]10277; NciPurchases=[decimal]1602 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]54607; OperatingIncome=[decimal]12559; NetIncome=[decimal]4557; DA=[decimal]8696; Capex=[decimal]11115; SBC=[decimal]692; AR=[decimal]-44; Prepaids=[decimal]-572; Payables=[decimal]169; TreasuryStock=[decimal]3215; NciPurchases=[decimal]427 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]55085; OperatingIncome=[decimal]13118; NetIncome=[decimal]5083; DA=[decimal]8673; Capex=[decimal]11269; SBC=[decimal]651; AR=[decimal]-129; Prepaids=[decimal]-609; Payables=[decimal]-310; TreasuryStock=[decimal]1213; NciPurchases=[decimal]189 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]54774; OperatingIncome=[decimal]12908; NetIncome=[decimal]4987; DA=[decimal]8711; Capex=[decimal]11659; SBC=[decimal]673; AR=[decimal]-416; Prepaids=[decimal]-517; Payables=[decimal]280; TreasuryStock=[decimal]5132; NciPurchases=[decimal]373 }
)

Write-Output "`nFive-year history (ratios are percentages of revenue):"
foreach ($row in $history) {
    $wcInvestment = -($row.AR + $row.Prepaids + $row.Payables)
    Write-Output ("{0}: revenue={1}; opMargin={2:N3}%; netMargin={3:N3}%; D&A={4:N3}%; capex={5:N3}%; WCinvestment={6} ({7:N3}%); SBC={8:N3}%" -f 
        $row.Year, $row.Revenue, (($row.OperatingIncome/$row.Revenue)*100), (($row.NetIncome/$row.Revenue)*100), (($row.DA/$row.Revenue)*100), (($row.Capex/$row.Revenue)*100), $wcInvestment, (($wcInvestment/$row.Revenue)*100), (($row.SBC/$row.Revenue)*100))
}

$treasuryTotal = [decimal]0
$nciTotal = [decimal]0
foreach ($row in $history) { $treasuryTotal += $row.TreasuryStock; $nciTotal += $row.NciPurchases }
Write-Output "`n2021-2025 treasury-stock cash outflow = $treasuryTotal"
Write-Output "2021-2025 noncontrolling-interest purchase cash outflow = $nciTotal"
Write-Output ("2021-2025 total common-claim repurchase outflow = {0}" -f ($treasuryTotal + $nciTotal))

# Non-recurring and non-operating TTM candidates.
$combinedRestructuringSpecial = [decimal]152 + [decimal]69 + ([decimal]157 - ([decimal]142 + [decimal]-3))
$maCosts = [decimal]129 + [decimal]181 - [decimal]65
$assetSaleLoss = [decimal]130 + [decimal]9 - [decimal]119
$transitionExpense = [decimal]19 + [decimal]165 - [decimal]4
$equityInvestmentLoss = [decimal]357 + [decimal]229 - [decimal]282
$financialInstrumentGain = ([decimal]-27) + [decimal]45 - ([decimal]-80)
$debtExtinguishmentGain = ([decimal]-28) + [decimal]1630 - ([decimal]-28)
$pensionBenefit = [decimal]4 + [decimal]7 - [decimal]12
Write-Output "`nTTM normalization candidates:"
Write-Output "Restructuring + special charges = $combinedRestructuringSpecial (Q4 2025 cannot be split after 2026 reclassification)"
Write-Output "M&A costs = $maCosts"
Write-Output "Net loss on sale/retirement = $assetSaleLoss"
Write-Output "Transition expense = $transitionExpense"
Write-Output "Franchise impairment = $franchiseImpairment"
Write-Output "Loss on equity investments = $equityInvestmentLoss"
Write-Output "Gain on financial instruments = $financialInstrumentGain"
Write-Output "Gain on debt extinguishment = $debtExtinguishmentGain"
Write-Output "Net periodic pension benefit (negative means cost) = $pensionBenefit"

# Cash, debt, fully diluted share count, maturities, and selected unit economics.
$cash = [decimal]573
$minimumOperatingCash = [decimal]500
$excessCash = [math]::Max([double]($cash - $minimumOperatingCash), 0)
$debtPrincipalExcludingEip = [decimal]108574
$debtCarryingValueExcludingEip = [decimal]107052
$eipDebt = [decimal]1696
$eipReceivables = [decimal]2400
$totalFundedDebtCarryingValue = $debtCarryingValueExcludingEip + $eipDebt
$reportedLegalShares = [decimal]114454222
$partnershipUnitsAsConverted = [decimal]61665168
$rsusAndOptions = [decimal]1262770
$fullyDilutedShares = $reportedLegalShares + $partnershipUnitsAsConverted + $rsusAndOptions
Write-Output "`nBalance sheet and shares:"
Write-Output "Excess cash = max($cash - $minimumOperatingCash, 0) = $excessCash"
Write-Output "Debt principal excluding EIP facility = $debtPrincipalExcludingEip; carrying value excluding EIP facility = $debtCarryingValueExcludingEip"
Write-Output "EIP facility = $eipDebt; pledged EIP receivables = $eipReceivables"
Write-Output "Total funded-debt carrying value including EIP facility = $totalFundedDebtCarryingValue"
Write-Output "Fully diluted shares = $reportedLegalShares + $partnershipUnitsAsConverted + $rsusAndOptions = $fullyDilutedShares"

$maturities = [ordered]@{
  2026=75; 2027=2305; 2028=6516; 2029=7183; 2030=16588; 2031=9383; 2032=6537; 2033=6117;
  2034=6001; 2035=3900; 2036=2441; 2037=1500; 2038=4197; 2039=1921; 2040=1200; 2041=3919;
  2042=2737; 2043=500; 2045=3500; 2047=1757; 2048=2430; 2049=731; 2050=2355; 2051=2227;
  2052=1884; 2053=2020; 2054=750; 2055=1250; 2056=1000; 2061=3250; 2062=1400; 2063=1000
}
$maturityTotal = [decimal]0
foreach ($amount in $maturities.Values) { $maturityTotal += [decimal]$amount }
Write-Output "Maturity schedule sum = $maturityTotal (debt principal excluding EIP expected $debtPrincipalExcludingEip)"
if ($maturityTotal -ne $debtPrincipalExcludingEip) { throw "Debt maturity schedule does not reconcile" }

$internetCustomers = [decimal]34.314
$passings = [decimal]70.706
$customerRelationships = [decimal]36.691
$ruralSpend = [decimal]7700
$ruralActivatedPassings = [decimal]1.3
$ruralTargetPassings = [decimal]1.7
$grantFunding = [decimal]2000
$proFormaCapexGuide = [decimal]13000
$proFormaMonthlyResidentialRevenuePerCustomer = [decimal]117.85
Write-Output "`nSelected unit economics and scale:"
Write-Output ("Internet customers / passings (definitions differ; only a rough density proxy) = {0:N3}%" -f (($internetCustomers/$passings)*100))
Write-Output ("Customer relationships / passings (definitions differ) = {0:N3}%" -f (($customerRelationships/$passings)*100))
Write-Output ('2026 pro forma capex guidance / September passings = ${0:N2} per passing' -f (($proFormaCapexGuide*1000000)/($passings*1000000)))
Write-Output ('Rural gross spend / activated passing = ${0:N0}' -f (($ruralSpend*1000000)/($ruralActivatedPassings*1000000)))
Write-Output ('Indicative net rural spend after >$2bn grants / targeted passing = <${0:N0}; not a cohort return' -f ((($ruralSpend-$grantFunding)*1000000)/($ruralTargetPassings*1000000)))
Write-Output ('Q3 pro forma monthly residential revenue per customer annualized = ${0:N2}; this is revenue, not contribution' -f ($proFormaMonthlyResidentialRevenuePerCustomer * 12))
Write-Output "2025 capex less D&A = $([decimal]11659 - [decimal]8711)"
Write-Output "TTM capex less D&A = $($ttmCapex - $ttmDa)"
