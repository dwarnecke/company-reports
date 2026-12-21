$revenue = [decimal[]] @(450.817, 829.448, 3.551)
$operatingIncome = [decimal[]] @(-707.171, 98.346, -601.080)
$interest = [decimal[]] @(93.708, 89.361, 32.352)
$workingCapitalChanges = @(
    [decimal[]] @(-3.285, -9.075, -57.104, 12.475, 17.294),
    [decimal[]] @(-56.967, 0, -9.939, 6.286, 41.497),
    [decimal[]] @(0, 0, -1.664, -5.536, 32.117)
)
$deferredRevenue = [decimal[]] @(110.586, 2.399, -0.866)
$cashLine = [decimal] 29.278
$vieCash = [decimal] 33.457
$securities = [decimal] 1130.248
$termDraw = [decimal] 400
$termPayoff = [decimal] 404.4
$termFeeRate = [decimal] 0.02
$termMinimumRate = [decimal] 0.065
$voucherCost = [decimal] 215
$voucherProceeds = [decimal] 210
$common = [decimal] 141368004
$warrants = [decimal[]] @(917441, 1550387)
$rsus = [decimal] 5756615
$subsequentRSUs = [decimal] 196885
$options = [decimal] 754965
$optionStrike = [decimal] 33.94
$notesShares = [decimal] 8039080
$treasuryShares = [decimal] 2660989
$treasuryConsideration = [decimal] 50000000
$treasuryCarryingValue = [decimal] 53193000
$historicalCommon = [decimal[]] @(124376000, 135702000, 141290000)
$productRevenue = [decimal] 6.603
$productCost = [decimal] 1.799
$assumedUSProductFraction = [decimal] 0.85
$assumedFCSNetPrice = [decimal] 35000
$estimatedFCSPatients = [decimal] 1500
$obesityAdjunctPatients = [decimal] 125000
$obesityAdjunctNetPrice = [decimal] 9000
$obesityPartnerRevenue = [decimal] 125
$twoLargestPartnerRevenues = [decimal[]] @(316.886, 89.010)
$sareptaRevenue = [decimal] 316.886
$reportedOperatingCash = [decimal] -271.949
$identifiedContractCash = [decimal[]] @(200, 200, 50, 25)
$threeYearResearch = [decimal[]] @(739.144, 607.159, 505.870)
$takeup = @(
    @{ ID='A'; Probability=[decimal]0.40; P5=[decimal]1200; P10=[decimal]2200; US10=[decimal]48000; Market10=[decimal]2600000 },
    @{ ID='B'; Probability=[decimal]0.30; P5=[decimal]400; P10=[decimal]720; US10=[decimal]14000; Market10=[decimal]2600000 },
    @{ ID='C'; Probability=[decimal]0.10; P5=[decimal]1350; P10=[decimal]3450; US10=[decimal]48000; Market10=[decimal]2600000 },
    @{ ID='D'; Probability=[decimal]0.08; P5=[decimal]90; P10=[decimal]135; US10=[decimal]750; Market10=[decimal]1650 },
    @{ ID='E'; Probability=[decimal]0.03; P5=[decimal]1200; P10=[decimal]550; US10=[decimal]12000; Market10=[decimal]2600000 },
    @{ ID='F'; Probability=[decimal]0.01 },
    @{ ID='G'; Probability=[decimal]0.03; P5=[decimal]1200; P10=[decimal]700; US10=[decimal]10000; Market10=[decimal]2600000 },
    @{ ID='H'; Probability=[decimal]0.05; P5=[decimal]1200; P10=[decimal]2200; US10=[decimal]48000; Market10=[decimal]2600000 }
)

$sizeInputs = @{
    A = @(@{ Patients=24000; Price=32500; OutsideUS=200; FCS=70; Other=150 }, @{ Patients=48000; Price=30000; OutsideUS=420; FCS=90; Other=250 });
    B = @(@{ Patients=7000; Price=30000; OutsideUS=70; FCS=50; Other=70 }, @{ Patients=14000; Price=27500; OutsideUS=135; FCS=70; Other=130 });
    C = @(@{ Patients=24000; Price=32500; OutsideUS=200; FCS=70; Other=300 }, @{ Patients=48000; Price=30000; OutsideUS=420; FCS=90; Other=1500 });
    D = @(@{ Patients=0; Price=0; OutsideUS=0; FCS=55; Other=35 }, @{ Patients=0; Price=0; OutsideUS=0; FCS=75; Other=60 });
    E = @(@{ Patients=24000; Price=32500; OutsideUS=200; FCS=70; Other=150 }, @{ Patients=12000; Price=22500; OutsideUS=145; FCS=35; Other=100 });
    G = @(@{ Patients=24000; Price=32500; OutsideUS=200; FCS=70; Other=150 }, @{ Patients=10000; Price=30000; OutsideUS=165; FCS=75; Other=160 });
    H = @(@{ Patients=24000; Price=32500; OutsideUS=200; FCS=70; Other=150 }, @{ Patients=48000; Price=30000; OutsideUS=420; FCS=90; Other=250 });
}

function Get-GrowthFactor([decimal] $Ratio, [int] $Years) {
    [decimal] $lower = 0
    [decimal] $upper = 1
    if ($Ratio -gt 1) { $upper = $Ratio }
    for ($iteration = 0; $iteration -lt 100; $iteration++) {
        [decimal] $midpoint = ($lower + $upper) / 2
        [decimal] $power = 1
        for ($year = 0; $year -lt $Years; $year++) {
            $power *= $midpoint
        }
        if ($power -gt $Ratio) { $upper = $midpoint } else { $lower = $midpoint }
    }
    return ($lower + $upper) / 2
}

$knownGrowthFactor = Get-GrowthFactor -Ratio ([decimal]1.21) -Years 2
[decimal] $knownDiscountFactor = 1
for ($year = 0; $year -lt 2; $year++) { $knownDiscountFactor *= ([decimal]1 / [decimal]1.1) }
if ([decimal]::Round($knownGrowthFactor, 12) -ne [decimal]1.1 -or [decimal]::Round($knownDiscountFactor * 121, 12) -ne [decimal]100) {
    throw 'Arithmetic check failed.'
}
'Known checks passed: 1.21 over two years gives 10% CAGR, and 121 discounted at 10% for two years gives 100.'

for ($index = 0; $index -lt $revenue.Length; $index++) {
    [decimal] $core = 0
    foreach ($change in $workingCapitalChanges[$index]) { $core -= $change }
    'FY{0} core WC investment {1:F3}, incl deferred {2:F3}, EBIT/interest {3:F3}x' -f (26 - $index), $core, ($core - $deferredRevenue[$index]), ($operatingIncome[$index] / $interest[$index])
}
[decimal] $warrantTotal = $warrants[0] + $warrants[1]
[decimal] $parentLiquidity = $cashLine + $securities
[decimal] $adjustedLiquidity = $parentLiquidity + $termDraw - $termPayoff - $termDraw * $termFeeRate
[decimal] $contractCash = 0
foreach ($receipt in $identifiedContractCash) { $contractCash += $receipt }
'Parent liquidity {0:F3}, consolidated {1:F3}, post-refinancing pre-other changes {2:F3}, if voucher closes {3:F3}' -f $parentLiquidity, ($parentLiquidity + $vieCash), $adjustedLiquidity, ($adjustedLiquidity + $voucherProceeds)
'Normalized EBIT {0:F3}, gross margin {1:P1}, Sarepta share {2:P1}, cash interest floor {3:F3}' -f ($operatingIncome[0] + $voucherCost), (($productRevenue - $productCost) / $productRevenue), ($sareptaRevenue / $revenue[0]), ($termDraw * $termMinimumRate)
'Cash flow ex identified receipts {0:F3}, three-year reported research {1:F3}, voucher cost less price {2:F3}' -f ($reportedOperatingCash - $contractCash), ($threeYearResearch[0] + $threeYearResearch[1] + $threeYearResearch[2]), ($voucherCost - $voucherProceeds)
$grossDiluted = $common + $warrantTotal + $rsus + $subsequentRSUs + $options
'As-converted funded shares {0}, gross pre-notes diluted shares {1}, gross incl notes {2}, option proceeds {3:F2}' -f ($common + $warrantTotal), $grossDiluted, ($grossDiluted + $notesShares), ($options * $optionStrike)
'Share count growth FY24–26 {0:P1}, FY25–26 {1:P1}, treasury implied consideration {2:F2}, treasury fair value {3:F2}' -f ($historicalCommon[2] / $historicalCommon[0] - 1), ($historicalCommon[2] / $historicalCommon[1] - 1), ($treasuryConsideration / $treasuryShares), ($treasuryCarryingValue / $treasuryShares)
'FY26 vs FY25 revenue {0:P1}, FY24–26 revenue CAGR {1:P1}' -f ($revenue[0] / $revenue[1] - 1), ((Get-GrowthFactor ($revenue[0] / $revenue[2]) 2) - 1)
[decimal] $impliedUSPaidFCS = $productRevenue * 1000000 * $assumedUSProductFraction / $assumedFCSNetPrice
'FY26 implied U.S. FCS paid equivalents {0:F0}, population share {1:P1}; FY26 two largest partners {2:P1} of total revenue' -f $impliedUSPaidFCS, ($impliedUSPaidFCS / $estimatedFCSPatients), (($twoLargestPartnerRevenues[0] + $twoLargestPartnerRevenues[1]) / $revenue[0])
'C P10 obesity add-on total {0:F0} million' -f ($obesityAdjunctPatients * $obesityAdjunctNetPrice / 1000000 + $obesityPartnerRevenue)

[decimal] $probabilityTotal = 0
foreach ($outcome in $takeup) {
    $probabilityTotal += $outcome.Probability
    if (-not $outcome.ContainsKey('P5')) { continue }
    $sizes = foreach ($inputs in $sizeInputs[$outcome.ID]) {
        [decimal] $inputs.Patients * [decimal] $inputs.Price / [decimal] 1000000 + [decimal] $inputs.OutsideUS + [decimal] $inputs.FCS + [decimal] $inputs.Other
    }
    if ($sizes[0] -ne $outcome.P5 -or $sizes[1] -ne $outcome.P10) { throw "Revenue inputs do not reconcile for $($outcome.ID)." }
    $fromBase5 = (Get-GrowthFactor ($outcome.P5 / $revenue[0]) 5) - 1
    $fromBase10 = (Get-GrowthFactor ($outcome.P10 / $revenue[0]) 10) - 1
    $later = (Get-GrowthFactor ($outcome.P10 / $outcome.P5) 5) - 1
    '{0}: {1:P1} to P5, {2:P1} to P10, {3:P1} P5-P10; market share {4:P2}; revenue {5} / {6}' -f $outcome.ID, $fromBase5, $fromBase10, $later, ($outcome.US10 / $outcome.Market10), $sizes[0], $sizes[1]
}
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }
'Total probability: {0:F2}' -f $probabilityTotal
