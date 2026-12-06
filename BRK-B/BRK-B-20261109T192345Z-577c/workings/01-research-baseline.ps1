# Berkshire Hathaway (BRK.B) research-stage calculations.
# Currency inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Ratio([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

# Required tool sanity check: exact decimal arithmetic.
$sanity = [decimal]100 * ([decimal]1 + [decimal]0.10)
if ($sanity -ne [decimal]110) { throw "Decimal sanity check failed: $sanity" }
Write-Output ("Decimal sanity check: 100 * (1 + 10%) = {0:N2}" -f $sanity)

# Latest fiscal year + current YTD - prior-year YTD.
$ttmInputs = @(
    [pscustomobject]@{Line='Revenue'; FY2025=[decimal]371444; YTD2026=[decimal]301130; YTD2025=[decimal]277212},
    [pscustomobject]@{Line='Net income attributable to Berkshire'; FY2025=[decimal]66968; YTD2026=[decimal]57885; YTD2025=[decimal]47769},
    [pscustomobject]@{Line='Depreciation and amortization'; FY2025=[decimal]13476; YTD2026=[decimal]10693; YTD2025=[decimal]9927},
    [pscustomobject]@{Line='Capital expenditures'; FY2025=[decimal]20927; YTD2026=[decimal]16137; YTD2025=[decimal]14725},
    [pscustomobject]@{Line='Working-capital investment'; FY2025=[decimal]-1355; YTD2026=[decimal]3604; YTD2025=[decimal]719},
    [pscustomobject]@{Line='Net borrowing'; FY2025=[decimal]3026; YTD2026=[decimal]-96; YTD2025=[decimal]452},
    [pscustomobject]@{Line='After-tax investment gains'; FY2025=[decimal]30737; YTD2026=[decimal]20851; YTD2025=[decimal]17243},
    [pscustomobject]@{Line='After-tax FX gain (loss) on debt'; FY2025=[decimal]-642; YTD2026=[decimal]232; YTD2025=[decimal]-1259}
)
$ttm = foreach ($row in $ttmInputs) {
    $value = $row.FY2025 + $row.YTD2026 - $row.YTD2025
    [pscustomobject]@{Line=$row.Line; FY2025=$row.FY2025; YTD2026=$row.YTD2026; YTD2025=$row.YTD2025; TTM=$value}
}
Write-Output "`nTTM bridge"
$ttm | Format-Table -AutoSize

$ttmLookup = @{}
foreach ($row in $ttm) { $ttmLookup[$row.Line] = [decimal]$row.TTM }
$ownerCashUnnormalized = $ttmLookup['Net income attributable to Berkshire'] +
    $ttmLookup['Depreciation and amortization'] -
    $ttmLookup['Capital expenditures'] -
    $ttmLookup['Working-capital investment'] +
    $ttmLookup['Net borrowing']
Write-Output ("Unnormalized TTM owner-cash bridge = NI + D&A - capex - WC investment + net borrowing = {0:N0}" -f $ownerCashUnnormalized)

# Working-capital investment is the negative of the cash-flow-statement source from
# unpaid losses, deferred retroactive reinsurance, unearned premiums, receivables/loans,
# other assets, and other liabilities. Income taxes are excluded.
$wcComponents = @(
    [pscustomobject]@{Period='FY2021'; UnpaidLosses=[decimal]4194; DeferredRetro=[decimal]1802; UnearnedPremiums=[decimal]2306; ReceivablesLoans=[decimal]-5864; OtherAssets=[decimal]-1862; OtherLiabilities=[decimal]154; Other=[decimal]2658},
    [pscustomobject]@{Period='FY2022'; UnpaidLosses=[decimal]4057; DeferredRetro=[decimal]769; UnearnedPremiums=[decimal]1861; ReceivablesLoans=[decimal]-5621; OtherAssets=[decimal]-4779; OtherLiabilities=[decimal]-378; Other=[decimal]1995},
    [pscustomobject]@{Period='FY2023'; UnpaidLosses=[decimal]2628; DeferredRetro=[decimal]375; UnearnedPremiums=[decimal]1854; ReceivablesLoans=[decimal]-1949; OtherAssets=[decimal]1426; OtherLiabilities=[decimal]-1328; Other=[decimal]2570},
    [pscustomobject]@{Period='FY2024'; UnpaidLosses=[decimal]2173; DeferredRetro=[decimal]698; UnearnedPremiums=[decimal]376; ReceivablesLoans=[decimal]626; OtherAssets=[decimal]-206; OtherLiabilities=[decimal]-2288; Other=[decimal]0},
    [pscustomobject]@{Period='FY2025'; UnpaidLosses=[decimal]3088; DeferredRetro=[decimal]693; UnearnedPremiums=[decimal]432; ReceivablesLoans=[decimal]-2426; OtherAssets=[decimal]-861; OtherLiabilities=[decimal]429; Other=[decimal]0},
    [pscustomobject]@{Period='9M2026'; UnpaidLosses=[decimal]582; DeferredRetro=[decimal]911; UnearnedPremiums=[decimal]2513; ReceivablesLoans=[decimal]-6988; OtherAssets=[decimal]-4448; OtherLiabilities=[decimal]3826; Other=[decimal]0},
    [pscustomobject]@{Period='9M2025'; UnpaidLosses=[decimal]2589; DeferredRetro=[decimal]499; UnearnedPremiums=[decimal]2583; ReceivablesLoans=[decimal]-5930; OtherAssets=[decimal]-1689; OtherLiabilities=[decimal]1229; Other=[decimal]0}
)
$wcCheck = foreach ($row in $wcComponents) {
    $source = $row.UnpaidLosses + $row.DeferredRetro + $row.UnearnedPremiums + $row.ReceivablesLoans + $row.OtherAssets + $row.OtherLiabilities + $row.Other
    [pscustomobject]@{Period=$row.Period; CashSource=$source; WorkingCapitalInvestment=-$source}
}
Write-Output "`nWorking-capital reconstruction"
$wcCheck | Format-Table -AutoSize

# Restated 2022 and 2021 data come from the 2023 filing after adoption of the
# long-duration insurance accounting standard.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]276185; NetIncome=[decimal]89937; DA=[decimal]10718; Capex=[decimal]13276; WCInvestment=[decimal]-3388; SBC=[decimal]0},
    [pscustomobject]@{Year=2022; Revenue=[decimal]302020; NetIncome=[decimal]-22759; DA=[decimal]10899; Capex=[decimal]15464; WCInvestment=[decimal]2096; SBC=[decimal]0},
    [pscustomobject]@{Year=2023; Revenue=[decimal]364482; NetIncome=[decimal]96223; DA=[decimal]12486; Capex=[decimal]19409; WCInvestment=[decimal]-5576; SBC=[decimal]0},
    [pscustomobject]@{Year=2024; Revenue=[decimal]371433; NetIncome=[decimal]88995; DA=[decimal]12855; Capex=[decimal]18976; WCInvestment=[decimal]-1379; SBC=[decimal]0},
    [pscustomobject]@{Year=2025; Revenue=[decimal]371444; NetIncome=[decimal]66968; DA=[decimal]13476; Capex=[decimal]20927; WCInvestment=[decimal]-1355; SBC=[decimal]0}
)
$historyRatios = foreach ($row in $history) {
    [pscustomobject]@{
        Year=$row.Year
        NetMarginPct=[math]::Round([double](Ratio $row.NetIncome $row.Revenue), 2)
        DAPctRevenue=[math]::Round([double](Ratio $row.DA $row.Revenue), 2)
        CapexPctRevenue=[math]::Round([double](Ratio $row.Capex $row.Revenue), 2)
        WCInvestmentPctRevenue=[math]::Round([double](Ratio $row.WCInvestment $row.Revenue), 2)
        SBCPctRevenue=[math]::Round([double](Ratio $row.SBC $row.Revenue), 2)
    }
}
Write-Output "`nFive-year consolidated ratios (%)"
$historyRatios | Format-Table -AutoSize

# 2025 segment data. Insurance revenue includes underwriting premiums and
# investment income; pretax earnings are the filing's segment earnings measure.
$segments = @(
    [pscustomobject]@{Segment='Insurance'; Revenue=[decimal]104212; Pretax=[decimal]24721; Capex=[decimal]109; DA=[decimal]438},
    [pscustomobject]@{Segment='BNSF'; Revenue=[decimal]23533; Pretax=[decimal]7175; Capex=[decimal]3796; DA=[decimal]2722},
    [pscustomobject]@{Segment='BHE'; Revenue=[decimal]26297; Pretax=[decimal]2342; Capex=[decimal]10589; DA=[decimal]4220},
    [pscustomobject]@{Segment='Manufacturing'; Revenue=[decimal]78487; Pretax=[decimal]12571; Capex=[decimal]2681; DA=[decimal]2464},
    [pscustomobject]@{Segment='Service and retailing'; Revenue=[decimal]42647; Pretax=[decimal]4039; Capex=[decimal]2604; DA=[decimal]1643},
    [pscustomobject]@{Segment='McLane'; Revenue=[decimal]50998; Pretax=[decimal]676; Capex=[decimal]207; DA=[decimal]214},
    [pscustomobject]@{Segment='Pilot'; Revenue=[decimal]42198; Pretax=[decimal]190; Capex=[decimal]941; DA=[decimal]1095}
)
$segmentRatios = foreach ($row in $segments) {
    [pscustomobject]@{
        Segment=$row.Segment
        PretaxMarginPct=[math]::Round([double](Ratio $row.Pretax $row.Revenue), 2)
        CapexPctRevenue=[math]::Round([double](Ratio $row.Capex $row.Revenue), 2)
        DAPctRevenue=[math]::Round([double](Ratio $row.DA $row.Revenue), 2)
        CapexLessDA=$row.Capex-$row.DA
    }
}
Write-Output "`nFY2025 segment economics"
$segmentRatios | Format-Table -AutoSize

$segmentAssets2025 = @{
    'Insurance'=[decimal]571145
    'BNSF'=[decimal]82532
    'BHE'=[decimal]136515
    'Manufacturing'=[decimal]122132
    'Service and retailing'=[decimal]39124
    'McLane'=[decimal]7135
    'Pilot'=[decimal]18828
}
$segmentReturns = foreach ($row in $segments) {
    [pscustomobject]@{
        Segment=$row.Segment
        IdentifiableAssets=$segmentAssets2025[$row.Segment]
        PretaxReturnOnYearEndAssetsPct=[math]::Round([double](Ratio $row.Pretax $segmentAssets2025[$row.Segment]), 2)
    }
}
Write-Output "`nFY2025 pretax earnings / year-end identifiable assets (rough capital-return proxy)"
$segmentReturns | Format-Table -AutoSize

# Five-year segment history. For 2021-2022, Berkshire's then-current segment
# disclosure reported depreciation of tangible assets rather than D&A; those two
# columns are therefore a conservative proxy and are explicitly labeled below.
$segmentHistory = @(
    [pscustomobject]@{Segment='Insurance'; Year=2021; Revenue=[decimal]75122; Pretax=[decimal]6760; Capex=[decimal]62; DA=[decimal]72; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='Insurance'; Year=2022; Revenue=[decimal]82310; Pretax=[decimal]7702; Capex=[decimal]82; DA=[decimal]69; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='Insurance'; Year=2023; Revenue=[decimal]95022; Pretax=[decimal]18494; Capex=[decimal]68; DA=[decimal]401; DABasis='D&A'},
    [pscustomobject]@{Segment='Insurance'; Year=2024; Revenue=[decimal]105069; Pretax=[decimal]28153; Capex=[decimal]99; DA=[decimal]411; DABasis='D&A'},
    [pscustomobject]@{Segment='Insurance'; Year=2025; Revenue=[decimal]104212; Pretax=[decimal]24721; Capex=[decimal]109; DA=[decimal]438; DABasis='D&A'},
    [pscustomobject]@{Segment='BNSF'; Year=2021; Revenue=[decimal]23282; Pretax=[decimal]7861; Capex=[decimal]2910; DA=[decimal]2406; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='BNSF'; Year=2022; Revenue=[decimal]25888; Pretax=[decimal]7708; Capex=[decimal]3532; DA=[decimal]2479; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='BNSF'; Year=2023; Revenue=[decimal]23876; Pretax=[decimal]6614; Capex=[decimal]3920; DA=[decimal]2627; DABasis='D&A'},
    [pscustomobject]@{Segment='BNSF'; Year=2024; Revenue=[decimal]23572; Pretax=[decimal]6648; Capex=[decimal]3690; DA=[decimal]2621; DABasis='D&A'},
    [pscustomobject]@{Segment='BNSF'; Year=2025; Revenue=[decimal]23533; Pretax=[decimal]7175; Capex=[decimal]3796; DA=[decimal]2722; DABasis='D&A'},
    [pscustomobject]@{Segment='BHE'; Year=2021; Revenue=[decimal]25096; Pretax=[decimal]3293; Capex=[decimal]6611; DA=[decimal]3584; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='BHE'; Year=2022; Revenue=[decimal]26393; Pretax=[decimal]3146; Capex=[decimal]7505; DA=[decimal]3702; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='BHE'; Year=2023; Revenue=[decimal]26008; Pretax=[decimal]940; Capex=[decimal]9148; DA=[decimal]4010; DABasis='D&A'},
    [pscustomobject]@{Segment='BHE'; Year=2024; Revenue=[decimal]26348; Pretax=[decimal]2292; Capex=[decimal]9013; DA=[decimal]4003; DABasis='D&A'},
    [pscustomobject]@{Segment='BHE'; Year=2025; Revenue=[decimal]26297; Pretax=[decimal]2342; Capex=[decimal]10589; DA=[decimal]4220; DABasis='D&A'},
    [pscustomobject]@{Segment='Manufacturing'; Year=2021; Revenue=[decimal]68730; Pretax=[decimal]9841; Capex=[decimal]2100; DA=[decimal]2037; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='Manufacturing'; Year=2022; Revenue=[decimal]75781; Pretax=[decimal]11177; Capex=[decimal]2477; DA=[decimal]2021; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='Manufacturing'; Year=2023; Revenue=[decimal]75405; Pretax=[decimal]11445; Capex=[decimal]2714; DA=[decimal]2290; DABasis='D&A'},
    [pscustomobject]@{Segment='Manufacturing'; Year=2024; Revenue=[decimal]77231; Pretax=[decimal]11895; Capex=[decimal]2779; DA=[decimal]2422; DABasis='D&A'},
    [pscustomobject]@{Segment='Manufacturing'; Year=2025; Revenue=[decimal]78487; Pretax=[decimal]12571; Capex=[decimal]2681; DA=[decimal]2464; DABasis='D&A'},
    [pscustomobject]@{Segment='Service and retailing'; Year=2021; Revenue=[decimal]34832; Pretax=[decimal]4481; Capex=[decimal]1487; DA=[decimal]1177; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='Service and retailing'; Year=2022; Revenue=[decimal]38303; Pretax=[decimal]4771; Capex=[decimal]1775; DA=[decimal]1219; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='Service and retailing'; Year=2023; Revenue=[decimal]39996; Pretax=[decimal]4721; Capex=[decimal]2590; DA=[decimal]1335; DABasis='D&A'},
    [pscustomobject]@{Segment='Service and retailing'; Year=2024; Revenue=[decimal]39874; Pretax=[decimal]3700; Capex=[decimal]2360; DA=[decimal]1522; DABasis='D&A'},
    [pscustomobject]@{Segment='Service and retailing'; Year=2025; Revenue=[decimal]42647; Pretax=[decimal]4039; Capex=[decimal]2604; DA=[decimal]1643; DABasis='D&A'},
    [pscustomobject]@{Segment='McLane'; Year=2021; Revenue=[decimal]49450; Pretax=[decimal]230; Capex=[decimal]106; DA=[decimal]189; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='McLane'; Year=2022; Revenue=[decimal]53209; Pretax=[decimal]271; Capex=[decimal]93; DA=[decimal]176; DABasis='Depreciation only'},
    [pscustomobject]@{Segment='McLane'; Year=2023; Revenue=[decimal]52607; Pretax=[decimal]455; Capex=[decimal]264; DA=[decimal]208; DABasis='D&A'},
    [pscustomobject]@{Segment='McLane'; Year=2024; Revenue=[decimal]51907; Pretax=[decimal]634; Capex=[decimal]236; DA=[decimal]217; DABasis='D&A'},
    [pscustomobject]@{Segment='McLane'; Year=2025; Revenue=[decimal]50998; Pretax=[decimal]676; Capex=[decimal]207; DA=[decimal]214; DABasis='D&A'},
    [pscustomobject]@{Segment='Pilot'; Year=2023; Revenue=[decimal]51739; Pretax=[decimal]968; Capex=[decimal]705; DA=[decimal]796; DABasis='D&A; 11-month revenue'},
    [pscustomobject]@{Segment='Pilot'; Year=2024; Revenue=[decimal]46891; Pretax=[decimal]614; Capex=[decimal]799; DA=[decimal]1012; DABasis='D&A'},
    [pscustomobject]@{Segment='Pilot'; Year=2025; Revenue=[decimal]42198; Pretax=[decimal]190; Capex=[decimal]941; DA=[decimal]1095; DABasis='D&A'}
)
$segmentHistoryRatios = foreach ($row in $segmentHistory) {
    [pscustomobject]@{
        Segment=$row.Segment
        Year=$row.Year
        PretaxMarginPct=[math]::Round([double](Ratio $row.Pretax $row.Revenue), 2)
        CapexPctRevenue=[math]::Round([double](Ratio $row.Capex $row.Revenue), 2)
        DAPctRevenue=[math]::Round([double](Ratio $row.DA $row.Revenue), 2)
        DABasis=$row.DABasis
    }
}
Write-Output "`nFive-year segment ratios (%)"
$segmentHistoryRatios | Format-Table -AutoSize

# Current Class B-equivalent share count. One Class A share has the economic
# interest of 1,500 Class B shares. Berkshire reports no equity compensation.
$classA = [decimal]480476
$classB = [decimal]1403805594
$bEquivalent = $classB + ([decimal]1500 * $classA)
Write-Output ("`nClass B-equivalent shares at 2026-10-28 = {0:N0} + 1,500 * {1:N0} = {2:N0}" -f $classB, $classA, $bEquivalent)

# September 30, 2026 debt at carrying value.
$insuranceOtherDebt = [decimal]45767
$railUtilitiesEnergyDebt = [decimal]85016
$totalDebt = $insuranceOtherDebt + $railUtilitiesEnergyDebt
Write-Output ("Debt at 2026-09-30 = {0:N0} + {1:N0} = {2:N0}" -f $insuranceOtherDebt, $railUtilitiesEnergyDebt, $totalDebt)

# The latest year-by-year maturity schedule is dated December 31, 2025 and was
# not reissued after the first nine months of 2026 financing activity.
$maturities = @(
    [pscustomobject]@{Year=2026; InsuranceOther=[decimal]5759; RailUtilitiesEnergy=[decimal]4023},
    [pscustomobject]@{Year=2027; InsuranceOther=[decimal]4972; RailUtilitiesEnergy=[decimal]1659},
    [pscustomobject]@{Year=2028; InsuranceOther=[decimal]3424; RailUtilitiesEnergy=[decimal]1769},
    [pscustomobject]@{Year=2029; InsuranceOther=[decimal]2603; RailUtilitiesEnergy=[decimal]3733},
    [pscustomobject]@{Year=2030; InsuranceOther=[decimal]3222; RailUtilitiesEnergy=[decimal]2571}
)
$maturityTotals = foreach ($row in $maturities) {
    [pscustomobject]@{Year=$row.Year; InsuranceOther=$row.InsuranceOther; RailUtilitiesEnergy=$row.RailUtilitiesEnergy; Combined=$row.InsuranceOther+$row.RailUtilitiesEnergy}
}
Write-Output "`nDebt principal maturities from 2025 year-end schedule"
$maturityTotals | Format-Table -AutoSize

# Excess-liquid-asset judgment. Excludes restricted cash and unsettled purchases.
$insuranceOtherCash = [decimal]36034
$insuranceOtherTreasuryBills = [decimal]336735
$railUtilitiesCash = [decimal]4666
$unsettledPurchases = [decimal]20500
$unrestrictedNetCashBills = $insuranceOtherCash + $insuranceOtherTreasuryBills + $railUtilitiesCash - $unsettledPurchases
$selectedOperatingMinimum = [decimal]150000
$hardRepurchaseFloor = [decimal]30000
$excessSelected = $unrestrictedNetCashBills - $selectedOperatingMinimum
$excessAtHardFloor = $unrestrictedNetCashBills - $hardRepurchaseFloor
Write-Output ("Unrestricted cash/T-bills net of unsettled purchases = {0:N0}" -f $unrestrictedNetCashBills)
Write-Output ("Excess-liquid proxy at selected 150,000 operating minimum = {0:N0}" -f $excessSelected)
Write-Output ("Upper-bound excess at stated 30,000 repurchase floor = {0:N0}" -f $excessAtHardFloor)

# BNSF and GEICO unit checks.
$bnsfRevenue2025 = [decimal]23350
$bnsfUnits2025 = [decimal]9.622
$bnsfRevenuePerUnit = $bnsfRevenue2025 / $bnsfUnits2025
Write-Output ('BNSF 2025 freight revenue per car/unit = ${0:N0}' -f $bnsfRevenuePerUnit)

$geicoCombined2025 = [decimal]72.3 + [decimal]12.4
$geicoCombined9M2026 = [decimal]75.7 + [decimal]14.3
Write-Output ("GEICO combined ratio: FY2025 {0:N1}%; 9M2026 {1:N1}%" -f $geicoCombined2025, $geicoCombined9M2026)
