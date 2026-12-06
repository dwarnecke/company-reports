$ErrorActionPreference = 'Stop'

# QXO research-stage reproducible calculations.
# Units are USD millions except per-unit, percentages and share counts.

[decimal]$known = 2 + 3 * 4
if ($known -ne 14) { throw 'Decimal arithmetic test failed.' }
"Known calculation test: 2 + 3*4 = $known"

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return $Numerator / $Denominator * 100
}

"`nTTM bridge: FY2025 + 6M2026 - 6M2025"
$ttmInputs = [ordered]@{
    Revenue = @([decimal]6842.2, [decimal]4976.0, [decimal]1920.0)
    NetIncome = @([decimal]-279.4, [decimal]-282.0, [decimal]-50.0)
    NetIncomeAttributableToCommon = @([decimal]-388.3, [decimal]-366.0, [decimal]-98.0)
    DandA = @([decimal]423.1, [decimal]362.0, [decimal]107.0)
    Capex = @([decimal]78.2, [decimal]54.0, [decimal]20.0)
    WorkingCapitalInvestment = @([decimal]45.7, [decimal]242.0, [decimal]158.0)
    StockCompensation = @([decimal]144.5, [decimal]68.0, [decimal]85.0)
    NetBorrowing = @([decimal]3069.6, [decimal]2985.0, [decimal]3293.0)
}
foreach ($line in $ttmInputs.GetEnumerator()) {
    $fy, $cytd, $pytd = $line.Value
    $ttm = $fy + $cytd - $pytd
    "{0}: FY={1:N3}; CYTD={2:N3}; PYTD={3:N3}; TTM={4:N3}" -f $line.Key, $fy, $cytd, $pytd, $ttm
}

[decimal]$ttmOwnerCashBeforeBorrowing = [decimal]-656.3 + [decimal]678.1 - [decimal]112.2 - [decimal]129.7
[decimal]$ttmOwnerCashAfterBorrowing = $ttmOwnerCashBeforeBorrowing + [decimal]2761.6
"Mechanical, unnormalized owner-cash bridge before net borrowing={0:N3}; after net borrowing={1:N3}" -f $ttmOwnerCashBeforeBorrowing, $ttmOwnerCashAfterBorrowing

"`nWorking-capital convention check (cash-flow signs; investment is the negative of the sum)"
$wc2025CashEffects = [decimal]159.8 + [decimal]287.8 - [decimal]186.8 + [decimal]19.9 - [decimal]326.4
$wc6m2026CashEffects = [decimal]-441 + [decimal]-367 + [decimal]-97 + [decimal]-49 + [decimal]712
$wc6m2025CashEffects = [decimal]-226 + [decimal]-16 + [decimal]-229 + [decimal]1 + [decimal]312
"FY2025 cash effect={0:N3}; investment={1:N3}" -f $wc2025CashEffects, -$wc2025CashEffects
"6M2026 cash effect={0:N3}; investment={1:N3}" -f $wc6m2026CashEffects, -$wc6m2026CashEffects
"6M2025 cash effect={0:N3}; investment={1:N3}" -f $wc6m2025CashEffects, -$wc6m2025CashEffects
"TTM investment={0:N3}" -f ((-$wc2025CashEffects) + (-$wc6m2026CashEffects) - (-$wc6m2025CashEffects))

"`nFive-year legal-issuer history and ratios"
$history = @(
    [pscustomobject]@{ Year=2025; Revenue=[decimal]6842.2; GrossProfit=[decimal]1572.7; OperatingIncome=[decimal]-245.2; NetIncome=[decimal]-279.4; DandA=[decimal]423.1; Capex=[decimal]78.2; WCInvestment=[decimal]45.7; SBC=[decimal]144.5 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]56.873; GrossProfit=[decimal]22.932; OperatingIncome=[decimal]-71.000; NetIncome=[decimal]27.969; DandA=[decimal]1.122; Capex=[decimal]0.102; WCInvestment=[decimal]-22.409; SBC=[decimal]34.513 },
    # 2023 operating loss uses the 2024 filing's reclassified comparative presentation.
    [pscustomobject]@{ Year=2023; Revenue=[decimal]54.516941; GrossProfit=[decimal]21.613809; OperatingIncome=[decimal]-1.311848; NetIncome=[decimal]-1.070095; DandA=[decimal]1.000398; Capex=[decimal]0.120927; WCInvestment=[decimal]-0.929191; SBC=[decimal]0.041497 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]44.985276; GrossProfit=[decimal]17.960736; OperatingIncome=[decimal]-0.385379; NetIncome=[decimal]-0.282219; DandA=[decimal]1.119399; Capex=[decimal]0.038742; WCInvestment=[decimal]-1.050700; SBC=[decimal]0.180260 },
    [pscustomobject]@{ Year=2021; Revenue=[decimal]41.701380; GrossProfit=[decimal]17.208058; OperatingIncome=[decimal]-0.230986; NetIncome=[decimal]-0.134434; DandA=[decimal]0.877304; Capex=[decimal]0.114761; WCInvestment=[decimal]0.399385; SBC=[decimal]0.441310 }
)
foreach ($row in $history) {
    "{0}: gross margin={1:N2}%; operating margin={2:N2}%; net margin={3:N2}%; D&A/revenue={4:N2}%; capex/revenue={5:N2}%; WC investment/revenue={6:N2}%; SBC/revenue={7:N2}%" -f `
        $row.Year, (Pct $row.GrossProfit $row.Revenue), (Pct $row.OperatingIncome $row.Revenue), (Pct $row.NetIncome $row.Revenue), (Pct $row.DandA $row.Revenue), (Pct $row.Capex $row.Revenue), (Pct $row.WCInvestment $row.Revenue), (Pct $row.SBC $row.Revenue)
}

"`nPre-acquisition operating history for the two largest present businesses"
$beaconHistory = @(
    [pscustomobject]@{ Year=2024; Revenue=[decimal]9763.2; GrossProfit=[decimal]2504.8; OperatingIncome=[decimal]665.4; DandA=[decimal]201.8; Capex=[decimal]126.6; WCInvestment=[decimal]198.3; SBC=[decimal]31.0 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]9119.8; GrossProfit=[decimal]2342.7; OperatingIncome=[decimal]712.2; DandA=[decimal]176.2; Capex=[decimal]122.9; WCInvestment=[decimal]-138.5; SBC=[decimal]28.0 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]8429.7; GrossProfit=[decimal]2235.5; OperatingIncome=[decimal]703.4; DandA=[decimal]159.2; Capex=[decimal]90.1; WCInvestment=[decimal]280.6; SBC=[decimal]27.6 }
)
foreach ($row in $beaconHistory) {
    "Beacon {0}: gross margin={1:N2}%; operating margin={2:N2}%; D&A/revenue={3:N2}%; capex/revenue={4:N2}%; WC investment/revenue={5:N2}%; SBC/revenue={6:N2}%" -f `
        $row.Year, (Pct $row.GrossProfit $row.Revenue), (Pct $row.OperatingIncome $row.Revenue), (Pct $row.DandA $row.Revenue), (Pct $row.Capex $row.Revenue), (Pct $row.WCInvestment $row.Revenue), (Pct $row.SBC $row.Revenue)
}
$topBuildHistory = @(
    [pscustomobject]@{ Year=2025; Revenue=[decimal]5409.086; GrossProfit=[decimal]1568.997; OperatingIncome=[decimal]791.933; DandA=[decimal]169.372; Capex=[decimal]59.431; WCInvestment=[decimal]-28.0; SBC=[decimal]16.644 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]5329.803; GrossProfit=[decimal]1624.918; OperatingIncome=[decimal]886.343; DandA=[decimal]140.491; Capex=[decimal]69.349; WCInvestment=[decimal]25.085; SBC=[decimal]16.579 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]5194.694; GrossProfit=[decimal]1603.820; OperatingIncome=[decimal]878.825; DandA=[decimal]132.878; Capex=[decimal]63.998; WCInvestment=[decimal]-79.432; SBC=[decimal]15.838 }
)
foreach ($row in $topBuildHistory) {
    "TopBuild {0}: gross margin={1:N2}%; operating margin={2:N2}%; D&A/revenue={3:N2}%; capex/revenue={4:N2}%; WC investment/revenue={5:N2}%; SBC/revenue={6:N2}%" -f `
        $row.Year, (Pct $row.GrossProfit $row.Revenue), (Pct $row.OperatingIncome $row.Revenue), (Pct $row.DandA $row.Revenue), (Pct $row.Capex $row.Revenue), (Pct $row.WCInvestment $row.Revenue), (Pct $row.SBC $row.Revenue)
}

"`n2025 combined-company unaudited pro forma"
[decimal]$pfRevenue = 17283.7
[decimal]$pfGrossProfit = 4457.8
[decimal]$pfDandA = 210.9 + 1217.6
[decimal]$pfNetLoss = -587.1
[decimal]$pfGoodwill = 15312.7
[decimal]$pfIntangibles = 10904.5
[decimal]$pfAssets = 34865.5
"Revenue={0:N1}; gross margin={1:N2}%; D&A/revenue={2:N2}%; net margin={3:N2}%" -f $pfRevenue, (Pct $pfGrossProfit $pfRevenue), (Pct $pfDandA $pfRevenue), (Pct $pfNetLoss $pfRevenue)
"Goodwill + intangibles={0:N1}; percent of pro forma assets={1:N2}%" -f ($pfGoodwill + $pfIntangibles), (Pct ($pfGoodwill + $pfIntangibles) $pfAssets)

"`nIdentified one-off TTM bridge: FY2025 + 6M2026 - 6M2025"
$oneOffs = [ordered]@{
    DebtExtinguishment = @([decimal]49.7, [decimal]0, [decimal]46)
    Restructuring = @([decimal]59.6, [decimal]24, [decimal]35)
    Transaction = @([decimal]83.7, [decimal]71, [decimal]76)
    Transformation = @([decimal]44.9, [decimal]36, [decimal]12)
    InventoryFairValue = @([decimal]131.7, [decimal]0, [decimal]80)
}
[decimal]$oneOffTotal = 0
foreach ($line in $oneOffs.GetEnumerator()) {
    $fy, $cytd, $pytd = $line.Value
    $ttm = $fy + $cytd - $pytd
    $oneOffTotal += $ttm
    "{0}: FY={1:N1}; CYTD={2:N1}; PYTD={3:N1}; TTM={4:N1}" -f $line.Key, $fy, $cytd, $pytd, $ttm
}
"Identified TTM total (pre-tax)={0:N1}" -f $oneOffTotal

"`nSelected unit economics"
[decimal]$beacon2024Revenue = 9763.2
[decimal]$beaconBranches = 586
[decimal]$beaconCustomers = 110000
[decimal]$beaconDeliveries = 1400000
"Beacon 2024: revenue/branch=`${0:N2}m; deliveries/branch={1:N0}; revenue/delivery=`${2:N0}; revenue/customer=`${3:N0}" -f ($beacon2024Revenue/$beaconBranches), ($beaconDeliveries/$beaconBranches), (($beacon2024Revenue*1000000)/$beaconDeliveries), (($beacon2024Revenue*1000000)/$beaconCustomers)
[decimal]$topBuildRevenue = 5409.1
[decimal]$topBuildLocationsApprox = 450
[decimal]$topBuildEmployees = 14707
"TopBuild 2025: revenue/approximate location=`${0:N2}m; revenue/employee=`${1:N0}" -f ($topBuildRevenue/$topBuildLocationsApprox), (($topBuildRevenue*1000000)/$topBuildEmployees)

"`nDiluted valuation share-count ceiling (millions)"
[decimal]$commonShares = 1037.490709
[decimal]$prefundedWarrants = 42.0
[decimal]$convertiblePreferred = 219.010074
[decimal]$mandatoryPreferredMax = 34.848450
[decimal]$seriesCAfterTopBuild = 3000 / [decimal]23.25
[decimal]$investorWarrants = 219.010074
[decimal]$stockAwardsQ2 = 24.3
[decimal]$topBuildReplacementRSUs = 2.3
[decimal]$baseEquivalent = $commonShares + $prefundedWarrants
[decimal]$fullyDilutedCeiling = $baseEquivalent + $convertiblePreferred + $mandatoryPreferredMax + $seriesCAfterTopBuild + $investorWarrants + $stockAwardsQ2 + $topBuildReplacementRSUs
"Common={0:N6}; common + pre-funded={1:N6}; Series C as-converted={2:N6}; fully diluted ceiling={3:N6}" -f $commonShares, $baseEquivalent, $seriesCAfterTopBuild, $fullyDilutedCeiling

"`nPreferred cash dividends at stated annual rates"
[decimal]$convertibleDividend = 1000 * [decimal]0.09
[decimal]$mandatoryDividend = 575 * [decimal]0.055
[decimal]$seriesCDividend = 3000 * [decimal]0.0475
"Convertible=`${0:N3}m; mandatory=`${1:N3}m; Series C=`${2:N3}m; total=`${3:N3}m" -f $convertibleDividend, $mandatoryDividend, $seriesCDividend, ($convertibleDividend + $mandatoryDividend + $seriesCDividend)

"`nProvisional post-TopBuild excess cash judgment"
[decimal]$proFormaCash = 949.6
[decimal]$minimumOperatingCash = 500.0
"Pro forma cash=`${0:N1}m; minimum operating cash judgment=`${1:N1}m; provisional excess=`${2:N1}m" -f $proFormaCash, $minimumOperatingCash, ($proFormaCash - $minimumOperatingCash)

"`nAcquisition consideration (preliminary where purchase accounting is not final)"
[decimal]$beaconConsideration = 10787.9
[decimal]$kodiakConsideration = 2257.9
[decimal]$topBuildConsideration = 15034.0
"Beacon=`${0:N1}m; Kodiak=`${1:N1}m; TopBuild approximately=`${2:N1}m; total approximately=`${3:N1}m" -f $beaconConsideration, $kodiakConsideration, $topBuildConsideration, ($beaconConsideration + $kodiakConsideration + $topBuildConsideration)
