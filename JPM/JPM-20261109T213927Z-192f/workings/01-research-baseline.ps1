# JPM research-stage calculations. All amounts are USD millions unless stated.
# Sourced inputs are entered below; calculations are deliberately transparent.

$fy2025 = [ordered]@{
    Revenue = [decimal]182447
    NetIncome = [decimal]57048
    CommonNetIncome = [decimal]55681
    DA = [decimal]8821
    NetPremisesEquipmentEnd = [decimal]36244
    NetPremisesEquipmentStart = [decimal]32223
    AutoLeaseDepreciation = [decimal]2418
    FiniteIntangibleAmortization = [decimal]292
    HFSOriginations = [decimal]260772
    HFSProceeds = [decimal]235232
    TradingAssetsCashFlow = [decimal]-156461
    SecuritiesBorrowedCashFlow = [decimal]-66648
    ReceivablesCashFlow = [decimal]-11514
    OtherAssetsCashFlow = [decimal]-12582
    TradingLiabilitiesCashFlow = [decimal]23134
    PayablesCashFlow = [decimal]5270
    LongTermDebtProceeds = [decimal]120761
    LongTermDebtRepayments = [decimal]108100
}

$ytd2026 = [ordered]@{
    Revenue = [decimal]157355
    NetIncome = [decimal]52954
    CommonNetIncome = [decimal]51837
    DA = [decimal]7584
    NetPremisesEquipmentEnd = [decimal]38678
    NetPremisesEquipmentStart = [decimal]36244
    AutoLeaseDepreciation = [decimal]2256
    # 2025 10-K expected full-year 2026 finite-lived intangible amortization, prorated 9/12.
    FiniteIntangibleAmortizationEstimate = [decimal]266 * [decimal]9 / [decimal]12
    HFSOriginations = [decimal]219486
    HFSProceeds = [decimal]220382
    TradingAssetsCashFlow = [decimal]-292539
    SecuritiesBorrowedCashFlow = [decimal]-43680
    ReceivablesCashFlow = [decimal]-54566
    OtherAssetsCashFlow = [decimal]-24123
    TradingLiabilitiesCashFlow = [decimal]88826
    PayablesCashFlow = [decimal]53645
    LongTermDebtProceeds = [decimal]119245
    LongTermDebtRepayments = [decimal]85224
}

$ytd2025 = [ordered]@{
    Revenue = [decimal]136649
    NetIncome = [decimal]44023
    CommonNetIncome = [decimal]42991
    DA = [decimal]6509
    NetPremisesEquipmentEnd = [decimal]35063
    NetPremisesEquipmentStart = [decimal]32223
    AutoLeaseDepreciation = [decimal]1742
    # 2025 full-year actual finite-lived intangible amortization, prorated 9/12.
    FiniteIntangibleAmortizationEstimate = [decimal]292 * [decimal]9 / [decimal]12
    HFSOriginations = [decimal]183408
    HFSProceeds = [decimal]171286
    TradingAssetsCashFlow = [decimal]-304983
    SecuritiesBorrowedCashFlow = [decimal]-28828
    ReceivablesCashFlow = [decimal]-41383
    OtherAssetsCashFlow = [decimal]-7559
    TradingLiabilitiesCashFlow = [decimal]48148
    PayablesCashFlow = [decimal]5984
    LongTermDebtProceeds = [decimal]85014
    LongTermDebtRepayments = [decimal]78612
}

function Get-CapexProxy($p, [string]$amortizationKey) {
    # Fixed-asset investment proxy, not disclosed cash capex:
    # change in net premises/equipment + total D&A - auto-lease depreciation - finite intangible amortization.
    return ($p.NetPremisesEquipmentEnd - $p.NetPremisesEquipmentStart) + $p.DA - $p.AutoLeaseDepreciation - $p[$amortizationKey]
}

function Get-OperatingWorkingCapitalInvestment($p) {
    # Bank-specific operating working-capital proxy. Positive is cash invested.
    # Excludes deposits, repos and debt, which are financing/funding for a bank.
    $hfsCashFlow = -$p.HFSOriginations + $p.HFSProceeds
    $includedCashFlows = $hfsCashFlow + $p.TradingAssetsCashFlow + $p.SecuritiesBorrowedCashFlow + $p.ReceivablesCashFlow + $p.OtherAssetsCashFlow + $p.TradingLiabilitiesCashFlow + $p.PayablesCashFlow
    return -$includedCashFlows
}

$fyCapex = Get-CapexProxy $fy2025 'FiniteIntangibleAmortization'
$currentCapex = Get-CapexProxy $ytd2026 'FiniteIntangibleAmortizationEstimate'
$priorCapex = Get-CapexProxy $ytd2025 'FiniteIntangibleAmortizationEstimate'
$ttmCapex = $fyCapex + $currentCapex - $priorCapex

$fyWc = Get-OperatingWorkingCapitalInvestment $fy2025
$currentWc = Get-OperatingWorkingCapitalInvestment $ytd2026
$priorWc = Get-OperatingWorkingCapitalInvestment $ytd2025
$ttmWc = $fyWc + $currentWc - $priorWc

$fyNetBorrowing = $fy2025.LongTermDebtProceeds - $fy2025.LongTermDebtRepayments
$currentNetBorrowing = $ytd2026.LongTermDebtProceeds - $ytd2026.LongTermDebtRepayments
$priorNetBorrowing = $ytd2025.LongTermDebtProceeds - $ytd2025.LongTermDebtRepayments
$ttmNetBorrowing = $fyNetBorrowing + $currentNetBorrowing - $priorNetBorrowing

$ttm = [ordered]@{
    Revenue = $fy2025.Revenue + $ytd2026.Revenue - $ytd2025.Revenue
    NetIncome = $fy2025.NetIncome + $ytd2026.NetIncome - $ytd2025.NetIncome
    CommonNetIncome = $fy2025.CommonNetIncome + $ytd2026.CommonNetIncome - $ytd2025.CommonNetIncome
    DA = $fy2025.DA + $ytd2026.DA - $ytd2025.DA
    CapexProxy = $ttmCapex
    OperatingWorkingCapitalInvestmentProxy = $ttmWc
    LongTermNetBorrowing = $ttmNetBorrowing
}
$ttm.OwnerCashFlowMechanical = $ttm.CommonNetIncome + $ttm.DA - $ttm.CapexProxy - $ttm.OperatingWorkingCapitalInvestmentProxy + $ttm.LongTermNetBorrowing

"TTM bridge (FY2025 + 9M2026 - 9M2025)"
foreach ($key in $ttm.Keys) { "{0}={1:N1}" -f $key, $ttm[$key] }
""
"Component checks"
"CapexProxy FY2025={0:N1}; 9M2026={1:N1}; 9M2025={2:N1}; TTM={3:N1}" -f $fyCapex,$currentCapex,$priorCapex,$ttmCapex
"WCInvestmentProxy FY2025={0:N1}; 9M2026={1:N1}; 9M2025={2:N1}; TTM={3:N1}" -f $fyWc,$currentWc,$priorWc,$ttmWc
"LongTermNetBorrowing FY2025={0:N1}; 9M2026={1:N1}; 9M2025={2:N1}; TTM={3:N1}" -f $fyNetBorrowing,$currentNetBorrowing,$priorNetBorrowing,$ttmNetBorrowing

# Five-year history. Capex is the same proxy; 2021 lacks separately disclosed finite-intangible amortization,
# so its proxy is an upper estimate by that unknown amount.
$history = @(
    [ordered]@{Year=2021;Revenue=[decimal]121649;CommonNI=[decimal]46503;DA=[decimal]7932;SBC=[decimal]2929;NetPEStart=[decimal]27109;NetPEEnd=[decimal]27070;AutoLeaseDA=[decimal]3380;IntangibleAmort=[decimal]0;WCInvestment=[decimal]-24450},
    [ordered]@{Year=2022;Revenue=[decimal]128695;CommonNI=[decimal]35892;DA=[decimal]7051;SBC=[decimal]2794;NetPEStart=[decimal]27070;NetPEEnd=[decimal]27734;AutoLeaseDA=[decimal]2475;IntangibleAmort=[decimal]145;WCInvestment=[decimal]-51228},
    [ordered]@{Year=2023;Revenue=[decimal]158104;CommonNI=[decimal]47760;DA=[decimal]7512;SBC=[decimal]3117;NetPEStart=[decimal]27734;NetPEEnd=[decimal]30157;AutoLeaseDA=[decimal]1778;IntangibleAmort=[decimal]315;WCInvestment=[decimal]54983},
    [ordered]@{Year=2024;Revenue=[decimal]177556;CommonNI=[decimal]56868;DA=[decimal]7938;SBC=[decimal]3504;NetPEStart=[decimal]30157;NetPEEnd=[decimal]32223;AutoLeaseDA=[decimal]1685;IntangibleAmort=[decimal]339;WCInvestment=[decimal]121155},
    [ordered]@{Year=2025;Revenue=[decimal]182447;CommonNI=[decimal]55681;DA=[decimal]8821;SBC=[decimal]3614;NetPEStart=[decimal]32223;NetPEEnd=[decimal]36244;AutoLeaseDA=[decimal]2418;IntangibleAmort=[decimal]292;WCInvestment=[decimal]244341}
)
""
"Five-year ratios"
"Year|CommonNIMargin|DA/Revenue|CapexProxy|CapexProxy/Revenue|WCInvestment/Revenue|SBC/Revenue"
foreach ($h in $history) {
    $capex = ($h.NetPEEnd - $h.NetPEStart) + $h.DA - $h.AutoLeaseDA - $h.IntangibleAmort
    "{0}|{1:P2}|{2:P2}|{3:N1}|{4:P2}|{5:P2}|{6:P2}" -f $h.Year,($h.CommonNI/$h.Revenue),($h.DA/$h.Revenue),$capex,($capex/$h.Revenue),($h.WCInvestment/$h.Revenue),($h.SBC/$h.Revenue)
}

# Share count: period-end common shares plus the latest-quarter dilutive impact.
$periodEndSharesMillions = [decimal]2655.609509
$q3DilutiveImpactMillions = [decimal]4.4
$valuationDilutedSharesMillions = $periodEndSharesMillions + $q3DilutiveImpactMillions
""
"Valuation diluted shares (million)={0:N6}" -f $valuationDilutedSharesMillions

# Capital headroom is not treated as excess cash. This scenario only illustrates a chosen operating buffer.
$cet1 = [decimal]304146
$standardizedRwa = [decimal]2177516
$regulatoryMinimum = [decimal]0.115
$minimumWithJudgmentBuffer = [decimal]0.130
$headroomAboveRegulatoryMinimum = $cet1 - ($standardizedRwa * $regulatoryMinimum)
$headroomAboveJudgmentMinimum = $cet1 - ($standardizedRwa * $minimumWithJudgmentBuffer)
"CET1 headroom above 11.5% regulatory requirement={0:N1}" -f $headroomAboveRegulatoryMinimum
"CET1 headroom above 13.0% judgment minimum={0:N1}" -f $headroomAboveJudgmentMinimum
"Separately valued excess cash/investments=0.0 (judgment; liquidity assets support regulated operations and liabilities)"
