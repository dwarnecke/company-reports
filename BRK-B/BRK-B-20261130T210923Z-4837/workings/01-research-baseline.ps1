$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions except shares and operating unit counts. Positive capex and
# acquisition values are cash outlays. Working-capital lines are cash-flow signs.
# FY 2023-25: Berkshire 2025 Form 10-K, pp. K-35, K-69 and K-71.
# 9M 2025-26: Berkshire September 2026 Form 10-Q, pp. 4, 7 and 33.
# FY 2022: comparative figures in Berkshire 2024 Form 10-K, pp. K-68 and K-70.
# FY 2020-21: as filed in Berkshire 2022 Form 10-K, pp. K-73 and K-75.
$periods = [ordered]@{
    'FY 2020' = @{ Revenue=245579; Costs=231289; Interest=4083; Pretax=55693; Net=43253; ParentNet=42521; InvestmentRevenue=8092; InvestmentGains=40746; DA=10596; Capex=13012; Acquisitions=2532; CFO=39773; Receivables=-1609; Inventory=681; OtherAssets=-1790; OtherLiabilities=3719; LossReserves=4476; Retro=1307; Unearned=1587 }
    'FY 2021' = @{ Revenue=276203; Costs=243945; Interest=4172; Pretax=111686; Net=90807; ParentNet=89795; InvestmentRevenue=7465; InvestmentGains=78542; DA=10718; Capex=13276; Acquisitions=456; CFO=39421; Receivables=-5834; Inventory=-1862; OtherAssets=176; OtherLiabilities=2790; LossReserves=4194; Retro=1802; Unearned=2306 }
    'FY 2022' = @{ Revenue=302020; Costs=266484; Interest=4352; Pretax=-30500; Net=-21998; ParentNet=-22759; InvestmentRevenue=10263; InvestmentGains=-67899; DA=10899; Capex=15464; Acquisitions=10594; CFO=37350; Receivables=-5621; Inventory=-4779; OtherAssets=-378; OtherLiabilities=1719; LossReserves=4057; Retro=769; Unearned=1861 }
    'FY 2023' = @{ Revenue=364482; Costs=321144; Interest=5003; Pretax=120166; Net=97147; ParentNet=96223; InvestmentRevenue=15764; InvestmentGains=74855; AfterTaxGains=58873; EquityImpairment=0; DA=12486; Capex=19409; Acquisitions=8604; CFO=49196; Receivables=-1949; Inventory=0; OtherAssets=98; OtherLiabilities=2570; LossReserves=2628; Retro=375; Unearned=1854; Underwriting=6913; InsuranceInvestIncome=9567; CorporateInvestIncome=959 }
    'FY 2024' = @{ Revenue=371433; Costs=315697; Interest=5200; Pretax=110376; Net=89561; ParentNet=88995; InvestmentRevenue=21825; InvestmentGains=52799; AfterTaxGains=41558; EquityImpairment=0; DA=12855; Capex=18976; Acquisitions=396; CFO=30592; Receivables=626; Inventory=0; OtherAssets=-206; OtherLiabilities=-2288; LossReserves=2173; Retro=698; Unearned=376; Underwriting=11405; InsuranceInvestIncome=13670; CorporateInvestIncome=1445 }
    'FY 2025' = @{ Revenue=371444; Costs=318473; Interest=5069; Pretax=82459; Net=67260; ParentNet=66968; InvestmentRevenue=23261; InvestmentGains=39078; AfterTaxGains=30737; EquityImpairment=8255; DA=13476; Capex=20927; Acquisitions=1074; CFO=45969; Receivables=-2426; Inventory=0; OtherAssets=-861; OtherLiabilities=429; LossReserves=3088; Retro=693; Unearned=432; Underwriting=9460; InsuranceInvestIncome=12513; CorporateInvestIncome=3566 }
    '9M 2025' = @{ Revenue=277212; Costs=236788; Interest=3771; Pretax=58003; Net=47993; ParentNet=47769; InvestmentRevenue=17331; InvestmentGains=21868; AfterTaxGains=17243; EquityImpairment=3760; DA=9927; Capex=14725; Acquisitions=918; CFO=34777; Receivables=-5930; Inventory=0; OtherAssets=-1689; OtherLiabilities=1229; LossReserves=2589; Retro=499; Unearned=2583; Underwriting=7419; InsuranceInvestIncome=9441; CorporateInvestIncome=2639 }
    '9M 2026' = @{ Revenue=301130; Costs=257423; Interest=3995; Pretax=71528; Net=58137; ParentNet=57885; InvestmentRevenue=16798; InvestmentGains=26418; AfterTaxGains=20851; EquityImpairment=0; DA=10693; Capex=16137; Acquisitions=16205; CFO=33914; Receivables=-6988; Inventory=0; OtherAssets=-4448; OtherLiabilities=3826; LossReserves=582; Retro=911; Unearned=2513; Underwriting=6128; InsuranceInvestIncome=8472; CorporateInvestIncome=2854 }
}
# Inventory has its own cash-flow row through FY 2022. From FY 2023 the zero
# placeholder denotes an absent separate row, not zero inventory investment.

# FY 2025 segment data, 10-K Note 26, pp. K-108 to K-110.
$segments = [ordered]@{
    'GEICO' = @(44481, 42252, 6824, 0)
    'BH Primary' = @(18713, 18733, 785, 0)
    'BHRG' = @(25708, 27272, 1851, 0)
    'Insurance investment income' = @(15310, 16812, 15261, 0)
    'BNSF' = @(23533, 23572, 7175, 1098)
    'BHE' = @(26297, 26348, 2342, 2642)
    'Manufacturing' = @(78487, 77231, 12571, 1211)
    'Service and retailing' = @(42647, 39874, 4039, 113)
    'McLane' = @(50998, 51907, 676, 32)
    'Pilot' = @(42198, 46891, 190, 227)
    'Corporate, eliminations and other' = @(3072, 541, 1257, -254)
}
# 10-Q cover and 10-K Note 22. November 16 Berkshire news release.
$classA = [decimal]480476
$classB = [decimal]1403805594
$exchangeRatio = [decimal]1500
$convertedA = [decimal]6150

# 10-Q pp. 2-3, 20, 38 and 49. 10-K pp. K-67 to K-68 and K-98.
$current = @{ Cash=36034; Bills=336735; BillsPayable=20489; RailEnergyCash=4666; InsuranceCashBills=230941; InsuranceBillsPayable=15400; Debt=45767; RailEnergyDebt=85016; DebtFairValue=38810; RailEnergyDebtFairValue=72890; EquityCost=108462; EquityFairValue=335515; EquityMethodKraftOccCarrying=20190; EquityMethodKraftOccFair=22055; EquityMethodTotal=20650 }
$yearEnd = @{ Cash=47719; Bills=321434; BillsPayable=167; RailEnergyCash=4158; Debt=45763; RailEnergyDebt=83318 }
# FY 2024 Form 10-K, consolidated balance sheets, p. K-67.
$olderDebt = [ordered]@{ 'FY 2024'=@(44885, 79877); 'FY 2023'=@(48468, 79803) }
$debtSchedule = @(
    @{ Year=2026; InsuranceOther=5759; RailEnergy=4023 }
    @{ Year=2027; InsuranceOther=4972; RailEnergy=1659 }
    @{ Year=2028; InsuranceOther=3424; RailEnergy=1769 }
    @{ Year=2029; InsuranceOther=2603; RailEnergy=3733 }
    @{ Year=2030; InsuranceOther=3222; RailEnergy=2571 }
)
# NAIC countrywide auto direct written premiums and Census/HUD home sales.
$naicBerkshireAuto = [decimal]42905060406
$naicBerkshireShare = [decimal]0.1156
$census2025NewHomes = [decimal]678000
$census2024NewHomes = [decimal]686000
# BNSF LLC 2025 Form 10-K, MD&A, pp. 11-12.
$bnsfOperatingRevenue = [decimal]23421
$bnsfOperatingCost = [decimal]15366
$bnsfCarsInThousands = [decimal]9622
# Berkshire 2025 Form 10-K Note 26, p. K-110.
$bnsf2025Capex = [decimal]3796
$bhe2025Capex = [decimal]10589

$knownRate = [decimal]0.10
$knownFactor = [decimal]1
for ($year = 1; $year -le 2; $year++) {
    $knownFactor *= (1 + $knownRate)
}
if (([decimal]121 / $knownFactor) -ne [decimal]100) {
    throw 'Known decimal discount calculation failed.'
}
Write-Output 'Decimal check passed: 121 discounted by 10% for two years = 100.'

$ttm = @{}
foreach ($metric in $periods['FY 2025'].Keys) {
    $ttm[$metric] = [decimal]$periods['FY 2025'][$metric] + $periods['9M 2026'][$metric] - $periods['9M 2025'][$metric]
}
$periods.Add('TTM Sep 2026', $ttm)

$periodRows = foreach ($name in $periods.Keys) {
    $p = $periods[$name]
    $op = [decimal]$p.Revenue - $p.Costs + $p.Interest
    $workingCapital = -([decimal]$p.Receivables + $p.Inventory + $p.OtherAssets + $p.OtherLiabilities)
    $insuranceCash = [decimal]$p.LossReserves + $p.Retro + $p.Unearned
    $earningsExGainsImpairments = if ($p.ContainsKey('AfterTaxGains')) {
        [decimal]$p.ParentNet - $p.AfterTaxGains + $p.EquityImpairment
    }
    [pscustomobject][ordered]@{
        Period=$name; Revenue=$p.Revenue; Costs=$p.Costs; Interest=$p.Interest
        OperatingIncome=$op; InvestmentRevenue=$p.InvestmentRevenue
        OperatingIncomeExInvestmentRevenue=$op - $p.InvestmentRevenue
        Pretax=$p.Pretax; Net=$p.Net; ParentNet=$p.ParentNet
        InvestmentGains=$p.InvestmentGains; AfterTaxGains=$p['AfterTaxGains']
        EquityImpairment=$p['EquityImpairment']; EarningsExGainsImpairments=$earningsExGainsImpairments
        DA=$p.DA; Capex=$p.Capex; Acquisitions=$p.Acquisitions; CFO=$p.CFO
        WorkingCapitalInvestment=$workingCapital; SeparateInsuranceCashContribution=$insuranceCash
        UnderwritingPretax=$p['Underwriting']; InsuranceInvestIncomeAfterTax=$p['InsuranceInvestIncome']
        CorporateInvestIncomeAfterTax=$p['CorporateInvestIncome']
    }
}
$periodRows | ConvertTo-Csv -NoTypeInformation

Write-Output 'Segment bridge (USD millions).'
$opTotal = [decimal]0
foreach ($segment in $segments.Keys) {
    $segmentInputs = $segments[$segment]
    $segmentOp = [decimal]$segmentInputs[2] + $segmentInputs[3]
    $opTotal += $segmentOp
    Write-Output ("{0}: FY25 revenue {1}; FY24 revenue {2}; FY25 pretax income {3}; FY25 interest {4}; FY25 operating income {5}" -f $segment, $segmentInputs[0], $segmentInputs[1], $segmentInputs[2], $segmentInputs[3], $segmentOp)
}
if ($opTotal -ne ([decimal]$periods['FY 2025'].Revenue - $periods['FY 2025'].Costs + $periods['FY 2025'].Interest)) {
    throw 'Segment results do not reconcile to consolidated operating income.'
}
Write-Output "FY25 reconciled operating income: $opTotal"

$equivalentShares = $classB + $classA * $exchangeRatio
Write-Output "Class B-equivalent shares: $equivalentShares"
Write-Output ('After announced conversion, A {0} and B {1}, assuming no other changes.' -f ($classA - $convertedA), ($classB + $convertedA * $exchangeRatio))

foreach ($dataset in @($current, $yearEnd)) {
    $insuranceOtherNet = [decimal]$dataset.Cash + $dataset.Bills - $dataset.BillsPayable
    Write-Output ('Insurance and other cash/bills net of bills payable {0}; consolidated net cash/bills {1}; consolidated carrying debt {2}' -f $insuranceOtherNet, ($insuranceOtherNet + $dataset.RailEnergyCash), ([decimal]$dataset.Debt + $dataset.RailEnergyDebt))
}
Write-Output ('Consolidated debt fair value: {0}' -f ([decimal]$current.DebtFairValue + $current.RailEnergyDebtFairValue))
Write-Output ('Insurance-only cash/bills, net of unsettled purchases (approximate): {0}' -f ([decimal]$current.InsuranceCashBills - $current.InsuranceBillsPayable))
Write-Output ('Net unrealized equity portfolio gains: {0}' -f ([decimal]$current.EquityFairValue - $current.EquityCost))
Write-Output ('Kraft Heinz and Occidental fair value less carrying value: {0}' -f ([decimal]$current.EquityMethodKraftOccFair - $current.EquityMethodKraftOccCarrying))
Write-Output ('Other equity-method investments carrying value: {0}' -f ([decimal]$current.EquityMethodTotal - $current.EquityMethodKraftOccCarrying))
foreach ($period in $olderDebt.Keys) {
    Write-Output ('{0} consolidated carrying debt: {1}' -f $period, ([decimal]$olderDebt[$period][0] + $olderDebt[$period][1]))
}
foreach ($year in $debtSchedule) {
    Write-Output ('{0} maturity: insurance/other {1}; rail/energy {2}; consolidated {3}' -f $year.Year, $year.InsuranceOther, $year.RailEnergy, ([decimal]$year.InsuranceOther + $year.RailEnergy))
}
Write-Output ('Private passenger auto written premium market implied by rounded NAIC share: {0:N2} billion' -f ($naicBerkshireAuto / $naicBerkshireShare / 1000000000))
Write-Output ('New US single-family home sales YoY: {0:P2}' -f ($census2025NewHomes / $census2024NewHomes - 1))
Write-Output ('BNSF LLC FY25 operating earnings: {0}; blended cost per car/unit: {1:N0}' -f ($bnsfOperatingRevenue - $bnsfOperatingCost), ($bnsfOperatingCost / $bnsfCarsInThousands * 1000))
Write-Output ('BNSF plus BHE FY25 capex: {0}; share of consolidated capex: {1:P1}' -f ($bnsf2025Capex + $bhe2025Capex), (($bnsf2025Capex + $bhe2025Capex) / $periods['FY 2025'].Capex))
