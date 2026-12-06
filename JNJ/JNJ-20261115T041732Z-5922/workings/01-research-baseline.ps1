# Johnson & Johnson (JNJ) research-stage baseline calculations.
# All monetary inputs are USD millions and come from J&J SEC filings cited in the report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-value test required by the analytical policy.
$known = [decimal]2 + [decimal]2
if ($known -ne [decimal]4) { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal test: 2 + 2 = $known"

function Pct([decimal]$n, [decimal]$d) {
    return [math]::Round(($n / $d) * [decimal]100, 2)
}

# Latest fiscal year plus current YTD less prior-year YTD.
$fy2025 = [ordered]@{
    Revenue = [decimal]94193; NetIncome = [decimal]26804; DandA = [decimal]7503
    Capex = [decimal]4832; ARChange = [decimal]-1781; InventoryChange = [decimal]-1450
    APAccruedChange = [decimal]2377; SBC = [decimal]1354
    ShortDebtProceeds = [decimal]14586; ShortDebtRepayments = [decimal]-12330
    LongDebtProceeds = [decimal]9138; LongDebtRepayments = [decimal]-1757
    GrossProfit = [decimal]63937; COGS = [decimal]30256; SGA = [decimal]23676
    RandD = [decimal]14665; IPRDImpairment = [decimal]81; Restructuring = [decimal]228
    PretaxIncome = [decimal]32581
}
$ytd2026 = [ordered]@{
    Revenue = [decimal]74771; NetIncome = [decimal]10979; DandA = [decimal]6080
    Capex = [decimal]3732; ARChange = [decimal]-1759; InventoryChange = [decimal]-1152
    APAccruedChange = [decimal]1449; SBC = [decimal]1115
    ShortDebtProceeds = [decimal]15422; ShortDebtRepayments = [decimal]-16310
    LongDebtProceeds = [decimal]0; LongDebtRepayments = [decimal]-2004
    GrossProfit = [decimal]50517; COGS = [decimal]24254; SGA = [decimal]18751
    RandD = [decimal]11832; IPRDImpairment = [decimal]375; Restructuring = [decimal]247
    PretaxIncome = [decimal]12771
}
$ytd2025 = [ordered]@{
    Revenue = [decimal]69629; NetIncome = [decimal]21688; DandA = [decimal]5492
    Capex = [decimal]2995; ARChange = [decimal]-2172; InventoryChange = [decimal]-1404
    APAccruedChange = [decimal]1111; SBC = [decimal]1045
    ShortDebtProceeds = [decimal]10673; ShortDebtRepayments = [decimal]-10524
    LongDebtProceeds = [decimal]9138; LongDebtRepayments = [decimal]-1755
    GrossProfit = [decimal]47341; COGS = [decimal]22288; SGA = [decimal]16923
    RandD = [decimal]10413; IPRDImpairment = [decimal]0; Restructuring = [decimal]144
    PretaxIncome = [decimal]27615
}

function WorkingCapitalInvestment($x) {
    # Cash-flow-statement signs: a negative asset change is an investment; a positive liability change funds it.
    return -($x.ARChange + $x.InventoryChange + $x.APAccruedChange)
}
function NetBorrowing($x) {
    return $x.ShortDebtProceeds + $x.ShortDebtRepayments + $x.LongDebtProceeds + $x.LongDebtRepayments
}
function CoreOperatingProfit($x) {
    return $x.Revenue - $x.COGS - $x.SGA - $x.RandD - $x.IPRDImpairment - $x.Restructuring
}
function TTM([string]$key) { return $fy2025[$key] + $ytd2026[$key] - $ytd2025[$key] }

$ttmRevenue = TTM 'Revenue'
$ttmNI = TTM 'NetIncome'
$ttmDA = TTM 'DandA'
$ttmCapex = TTM 'Capex'
$wcFY = WorkingCapitalInvestment $fy2025
$wcCY = WorkingCapitalInvestment $ytd2026
$wcPY = WorkingCapitalInvestment $ytd2025
$ttmWC = $wcFY + $wcCY - $wcPY
$nbFY = NetBorrowing $fy2025
$nbCY = NetBorrowing $ytd2026
$nbPY = NetBorrowing $ytd2025
$ttmNB = $nbFY + $nbCY - $nbPY
$ttmSBC = TTM 'SBC'
$ttmGrossProfit = TTM 'GrossProfit'
$ttmPretax = TTM 'PretaxIncome'
$ttmCoreOp = (CoreOperatingProfit $fy2025) + (CoreOperatingProfit $ytd2026) - (CoreOperatingProfit $ytd2025)
$ownerCashFlowReported = $ttmNI + $ttmDA - $ttmCapex - $ttmWC + $ttmNB

Write-Output "`nTTM bridge (FY 2025 + YTD 2026 - YTD 2025):"
foreach ($row in @(
    [pscustomobject]@{Line='Revenue'; FY2025=$fy2025.Revenue; YTD2026=$ytd2026.Revenue; YTD2025=$ytd2025.Revenue; TTM=$ttmRevenue},
    [pscustomobject]@{Line='Net income'; FY2025=$fy2025.NetIncome; YTD2026=$ytd2026.NetIncome; YTD2025=$ytd2025.NetIncome; TTM=$ttmNI},
    [pscustomobject]@{Line='D&A'; FY2025=$fy2025.DandA; YTD2026=$ytd2026.DandA; YTD2025=$ytd2025.DandA; TTM=$ttmDA},
    [pscustomobject]@{Line='Capex'; FY2025=$fy2025.Capex; YTD2026=$ytd2026.Capex; YTD2025=$ytd2025.Capex; TTM=$ttmCapex},
    [pscustomobject]@{Line='Working-capital investment'; FY2025=$wcFY; YTD2026=$wcCY; YTD2025=$wcPY; TTM=$ttmWC},
    [pscustomobject]@{Line='SBC'; FY2025=$fy2025.SBC; YTD2026=$ytd2026.SBC; YTD2025=$ytd2025.SBC; TTM=$ttmSBC},
    [pscustomobject]@{Line='Net borrowing'; FY2025=$nbFY; YTD2026=$nbCY; YTD2025=$nbPY; TTM=$ttmNB}
)) { $row | Format-Table -AutoSize | Out-String -Width 160 | Write-Output }
Write-Output "TTM gross profit: $ttmGrossProfit ($(Pct $ttmGrossProfit $ttmRevenue)%)"
Write-Output "TTM core operating profit: $ttmCoreOp ($(Pct $ttmCoreOp $ttmRevenue)%)"
Write-Output "TTM pretax income: $ttmPretax ($(Pct $ttmPretax $ttmRevenue)%)"
Write-Output "TTM net margin: $(Pct $ttmNI $ttmRevenue)%"
Write-Output "TTM D&A / revenue: $(Pct $ttmDA $ttmRevenue)%"
Write-Output "TTM capex / revenue: $(Pct $ttmCapex $ttmRevenue)%"
Write-Output "TTM working-capital investment / revenue: $(Pct $ttmWC $ttmRevenue)%"
Write-Output "TTM SBC / revenue: $(Pct $ttmSBC $ttmRevenue)%"
Write-Output "Reported (not normalized) owner cash flow: $ownerCashFlowReported"

# Five fiscal years, continuing operations where the company provides a recast.
# 2021-2023 working-capital and SBC values still include discontinued Consumer Health and are flagged in the report.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]78740; GrossProfit=[decimal]55338; COGS=[decimal]23402; SGA=[decimal]20118; RandD=[decimal]14277; IPRD=[decimal]900; Restructuring=[decimal]209; Pretax=[decimal]19178; NI=[decimal]17801; Capex=[decimal]3338; DA=[decimal]6651; WC=[decimal]1213; SBC=[decimal]1135},
    [pscustomobject]@{Year=2022; Revenue=[decimal]79990; GrossProfit=[decimal]55394; COGS=[decimal]24596; SGA=[decimal]20246; RandD=[decimal]14135; IPRD=[decimal]783; Restructuring=[decimal]275; Pretax=[decimal]19359; NI=[decimal]16370; Capex=[decimal]3706; DA=[decimal]6329; WC=[decimal]2719; SBC=[decimal]1138},
    [pscustomobject]@{Year=2023; Revenue=[decimal]85159; GrossProfit=[decimal]58606; COGS=[decimal]26553; SGA=[decimal]21512; RandD=[decimal]15085; IPRD=[decimal]313; Restructuring=[decimal]489; Pretax=[decimal]15062; NI=[decimal]13326; Capex=[decimal]4381; DA=[decimal]7103; WC=[decimal]-399; SBC=[decimal]1162},
    [pscustomobject]@{Year=2024; Revenue=[decimal]88821; GrossProfit=[decimal]61350; COGS=[decimal]27471; SGA=[decimal]22869; RandD=[decimal]17232; IPRD=[decimal]211; Restructuring=[decimal]234; Pretax=[decimal]16687; NI=[decimal]14066; Capex=[decimal]4424; DA=[decimal]7339; WC=[decimal]-87; SBC=[decimal]1176},
    [pscustomobject]@{Year=2025; Revenue=[decimal]94193; GrossProfit=[decimal]63937; COGS=[decimal]30256; SGA=[decimal]23676; RandD=[decimal]14665; IPRD=[decimal]81; Restructuring=[decimal]228; Pretax=[decimal]32581; NI=[decimal]26804; Capex=[decimal]4832; DA=[decimal]7503; WC=[decimal]854; SBC=[decimal]1354}
)
Write-Output "`nFive-year ratios:"
$ratios = foreach ($h in $history) {
    $core = $h.Revenue-$h.COGS-$h.SGA-$h.RandD-$h.IPRD-$h.Restructuring
    [pscustomobject]@{
        Year=$h.Year; GrossMargin=Pct $h.GrossProfit $h.Revenue; CoreOpMargin=Pct $core $h.Revenue
        PretaxMargin=Pct $h.Pretax $h.Revenue; NetMargin=Pct $h.NI $h.Revenue
        CapexPct=Pct $h.Capex $h.Revenue; DAPct=Pct $h.DA $h.Revenue
        WCPct=Pct $h.WC $h.Revenue; SBCPct=Pct $h.SBC $h.Revenue
    }
}
$ratios | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

# Segment economics.
$im2025 = [decimal]22266 / [decimal]60401 * [decimal]100
$im2024 = [decimal]18919 / [decimal]56964 * [decimal]100
$mt2025 = [decimal]4113 / [decimal]33792 * [decimal]100
$mt2024 = [decimal]3740 / [decimal]31857 * [decimal]100
Write-Output "Segment pretax margins: IM 2025 $( [math]::Round($im2025,2) )%, IM 2024 $( [math]::Round($im2024,2) )%, MedTech 2025 $( [math]::Round($mt2025,2) )%, MedTech 2024 $( [math]::Round($mt2024,2) )%"

# Capital allocation over 2021-2025.
$capex5 = [decimal]3338+3706+4381+4424+4832
$acquisitions5 = [decimal]60+17652+0+15146+17541
$iprdCash5 = [decimal]0+0+470+1783+385
$dividends5 = [decimal]11032+11682+11770+11823+12381
$buybacks5 = [decimal]3456+6035+5054+2432+5953
Write-Output "Five-year uses: capex $capex5; acquisitions $acquisitions5; acquired IPRD/milestones $iprdCash5; dividends $dividends5; buybacks $buybacks5"

# A transparent pre-tax return-on-invested-capital proxy.
$ic2024 = [decimal]36634 + [decimal]71490 - [decimal]24522
$ic2025 = [decimal]47933 + [decimal]81544 - [decimal]20102
$avgIC = ($ic2024 + $ic2025) / [decimal]2
$coreOp2025 = CoreOperatingProfit $fy2025
Write-Output "Invested-capital proxy: 2024 $ic2024; 2025 $ic2025; average $avgIC; 2025 core operating profit $coreOp2025; pretax return $(Pct $coreOp2025 $avgIC)%"

# Balance-sheet separation of operating cash, excess cash, equity investments, and debt.
$cashAndCurrentMarketable = [decimal]16910 + [decimal]318
$minimumOperatingCash = [decimal]10000
$excessCurrentCash = $cashAndCurrentMarketable - $minimumOperatingCash
$noncurrentEquityInvestments = [decimal]824 + [decimal]1325
$separatelyValuedExcessAssets = $excessCurrentCash + $noncurrentEquityInvestments
$debt = [decimal]8852 + [decimal]35799
$adjustedNetDebt = $debt - $separatelyValuedExcessAssets
Write-Output "Cash/current marketable $cashAndCurrentMarketable; operating-cash judgment $minimumOperatingCash; excess current cash $excessCurrentCash; noncurrent equity investments $noncurrentEquityInvestments; total separately valued excess assets $separatelyValuedExcessAssets; debt $debt; adjusted net debt $adjustedNetDebt"

# Valuation-date diluted-share proxy: cover-page common shares plus Q3 incremental dilution.
$coverShares = [decimal]2407.310266
$q3IncrementalDilution = [decimal]2448.6 - [decimal]2409.6
$dilutedShareProxy = $coverShares + $q3IncrementalDilution
Write-Output "Diluted-share proxy: cover shares $coverShares + Q3 incremental dilution $q3IncrementalDilution = $dilutedShareProxy million"

# Unit economics per $100 of 2025 revenue.
Write-Output "Per `$100 of 2025 sales: gross profit $(Pct $fy2025.GrossProfit $fy2025.Revenue); SGA $(Pct $fy2025.SGA $fy2025.Revenue); R&D $(Pct $fy2025.RandD $fy2025.Revenue); capex $(Pct $fy2025.Capex $fy2025.Revenue); D&A $(Pct $fy2025.DandA $fy2025.Revenue); core operating profit $(Pct $coreOp2025 $fy2025.Revenue)"

# TTM normalization inventory. Expenses are positive; income/benefits are negative.
$ttmLitigation = [decimal]-6000 + [decimal]6100 - [decimal]-6900
$ttmFairValueSecurities = [decimal]-400 + [decimal]-300 - [decimal]-300
$ttmAcqIntegrationDivestiture = [decimal]200 + [decimal]100 - [decimal]400
$ttmEmployeeBenefits = [decimal]-500 + [decimal]-500 - [decimal]-400
$ttmOtherIncomeExpense = [decimal]-500 + [decimal]-200 - [decimal]-600
$ttmRestructuringPrograms = [decimal]512 + [decimal]533 - [decimal]302
$ttmIntangibleAmortization = [decimal]4600 + [decimal]3700 - [decimal]3400
Write-Output "TTM normalization inventory (expense positive): litigation $ttmLitigation; fair-value securities $ttmFairValueSecurities; acquisition/integration/divestiture $ttmAcqIntegrationDivestiture; employee benefits $ttmEmployeeBenefits; other $ttmOtherIncomeExpense; restructuring programs $ttmRestructuringPrograms; intangible amortization $ttmIntangibleAmortization"

# Concentration and peer economics.
$wholesalerConcentration = [decimal]21.8 + [decimal]15.5 + [decimal]11.1
$darzalexShare = Pct ([decimal]14351) ([decimal]94193)
$stelaraShare = Pct ([decimal]6078) ([decimal]94193)
$tremfyaShare = Pct ([decimal]5155) ([decimal]94193)
$abbvieOpMargin = Pct ([decimal]15075) ([decimal]61160)
$merckPretaxMargin = Pct ([decimal]21067) ([decimal]65011)
$strykerOpMargin = Pct ([decimal]4889) ([decimal]25116)
Write-Output "Concentration: three wholesalers $wholesalerConcentration% of 2025 gross revenue; DARZALEX $darzalexShare%, STELARA $stelaraShare%, TREMFYA $tremfyaShare% of 2025 net sales"
Write-Output "Peer reported margins (not directly comparable): AbbVie operating $abbvieOpMargin%; Merck pretax $merckPretaxMargin%; Stryker operating $strykerOpMargin%"
