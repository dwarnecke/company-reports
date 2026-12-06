$ErrorActionPreference = 'Stop'

# Alphabet research-stage calculations. All dollar inputs are USD millions.
# Sources: 2025 Form 10-K and Q3 2026 Form 10-Q, as cited in the report.

if (([decimal]1 + [decimal]1) -ne [decimal]2) {
    throw 'Decimal arithmetic self-test failed.'
}

function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

$fy2025 = [ordered]@{
    Revenue = [decimal]402836
    NetIncomeCommon = [decimal]132170
    OperatingIncome = [decimal]129039
    Depreciation = [decimal]21136
    IntangibleAmortizationKnownMinimum = [decimal]375
    Capex = [decimal]91447
    Cfo = [decimal]164713
    SbcCashFlow = [decimal]24953
    DebtProceeds = [decimal]64564
    DebtRepayments = [decimal]32427
    AcquisitionsAndIntangibles = [decimal]1592
}

$ytd2026 = [ordered]@{
    Revenue = [decimal]357269
    NetIncomeCommon = [decimal]200855
    OperatingIncome = [decimal]121042
    Depreciation = [decimal]21955
    IntangibleAmortization = [decimal]920
    Capex = [decimal]131953
    Cfo = [decimal]127149
    SbcCashFlow = [decimal]23338
    DebtProceeds = [decimal]85222
    DebtRepayments = [decimal]8879
    AcquisitionsAndIntangibles = [decimal]34103
}

$ytd2025 = [ordered]@{
    Revenue = [decimal]289007
    NetIncomeCommon = [decimal]97715
    OperatingIncome = [decimal]93105
    Depreciation = [decimal]15096
    IntangibleAmortization = [decimal]375
    Capex = [decimal]63596
    Cfo = [decimal]112311
    SbcCashFlow = [decimal]17882
    DebtProceeds = [decimal]38002
    DebtRepayments = [decimal]26094
    AcquisitionsAndIntangibles = [decimal]1425
}

$ttm = [ordered]@{}
$ttm.Revenue = Ttm $fy2025.Revenue $ytd2026.Revenue $ytd2025.Revenue
$ttm.NetIncomeCommon = Ttm $fy2025.NetIncomeCommon $ytd2026.NetIncomeCommon $ytd2025.NetIncomeCommon
$ttm.OperatingIncome = Ttm $fy2025.OperatingIncome $ytd2026.OperatingIncome $ytd2025.OperatingIncome
$ttm.Depreciation = Ttm $fy2025.Depreciation $ytd2026.Depreciation $ytd2025.Depreciation
$ttm.DandAKnownMinimum = Ttm ($fy2025.Depreciation + $fy2025.IntangibleAmortizationKnownMinimum) ($ytd2026.Depreciation + $ytd2026.IntangibleAmortization) ($ytd2025.Depreciation + $ytd2025.IntangibleAmortization)
$ttm.Capex = Ttm $fy2025.Capex $ytd2026.Capex $ytd2025.Capex
$ttm.Cfo = Ttm $fy2025.Cfo $ytd2026.Cfo $ytd2025.Cfo
$ttm.SbcCashFlow = Ttm $fy2025.SbcCashFlow $ytd2026.SbcCashFlow $ytd2025.SbcCashFlow
$ttm.NetBorrowing = Ttm ($fy2025.DebtProceeds - $fy2025.DebtRepayments) ($ytd2026.DebtProceeds - $ytd2026.DebtRepayments) ($ytd2025.DebtProceeds - $ytd2025.DebtRepayments)
$ttm.OtherIdentifiedReinvestment = Ttm $fy2025.AcquisitionsAndIntangibles $ytd2026.AcquisitionsAndIntangibles $ytd2025.AcquisitionsAndIntangibles

# Working-capital investment is the negative of the cash-flow statement changes.
# Broad measure includes other assets; narrow measure excludes that mixed category.
$wcCashImpactFy2025 = [decimal]-8779 - [decimal]4542 + [decimal]907 + [decimal]12939 + [decimal]899 + [decimal]2420
$wcCashImpactYtd2026 = [decimal]-10821 - [decimal]10959 - [decimal]17757 + [decimal]1925 - [decimal]860 + [decimal]3340
$wcCashImpactYtd2025 = [decimal]-3582 - [decimal]1154 - [decimal]2906 - [decimal]771 + [decimal]6299 + [decimal]1317
$wcInvestmentFy2025 = -$wcCashImpactFy2025
$wcInvestmentYtd2026 = -$wcCashImpactYtd2026
$wcInvestmentYtd2025 = -$wcCashImpactYtd2025
$ttm.WorkingCapitalInvestmentBroad = Ttm $wcInvestmentFy2025 $wcInvestmentYtd2026 $wcInvestmentYtd2025

$wcCashImpactFy2025Narrow = [decimal]-8779 + [decimal]907 + [decimal]12939 + [decimal]899 + [decimal]2420
$wcCashImpactYtd2026Narrow = [decimal]-10821 - [decimal]10959 + [decimal]1925 - [decimal]860 + [decimal]3340
$wcCashImpactYtd2025Narrow = [decimal]-3582 - [decimal]1154 - [decimal]771 + [decimal]6299 + [decimal]1317
$ttm.WorkingCapitalInvestmentNarrow = Ttm (-$wcCashImpactFy2025Narrow) (-$wcCashImpactYtd2026Narrow) (-$wcCashImpactYtd2025Narrow)

$ttm.FreeCashFlow = $ttm.Cfo - $ttm.Capex
$ttm.OwnerCashFlowMechanicalMinimum = $ttm.NetIncomeCommon + $ttm.DandAKnownMinimum - $ttm.Capex - $ttm.WorkingCapitalInvestmentBroad - $ttm.OtherIdentifiedReinvestment + $ttm.NetBorrowing

$segment = [ordered]@{
    ServicesRevenue = Ttm ([decimal]342721) ([decimal]280479) ([decimal]246859)
    CloudRevenue = Ttm ([decimal]58705) ([decimal]75505) ([decimal]41041)
    OtherBetsRevenue = Ttm ([decimal]1537) ([decimal]1165) ([decimal]1167)
    HedgesRevenue = Ttm ([decimal]-127) ([decimal]120) ([decimal]-60)
    ServicesOperatingIncome = Ttm ([decimal]139404) ([decimal]119290) ([decimal]99272)
    CloudOperatingIncome = Ttm ([decimal]13910) ([decimal]26533) ([decimal]8597)
    OtherBetsOperatingIncome = Ttm ([decimal]-7515) ([decimal]-5946) ([decimal]-3898)
    AlphabetLevelOperatingIncome = Ttm ([decimal]-16760) ([decimal]-18835) ([decimal]-10866)
}

$history = @(
    [ordered]@{ Year=2021; Revenue=[decimal]257637; NetIncome=[decimal]76033; OperatingIncome=[decimal]78714; Depreciation=[decimal]10273; Capex=[decimal]24640; Sbc=[decimal]15700; WorkingCapitalInvestment=[decimal]898 },
    [ordered]@{ Year=2022; Revenue=[decimal]282836; NetIncome=[decimal]59972; OperatingIncome=[decimal]74842; Depreciation=[decimal]13475; Capex=[decimal]31485; Sbc=[decimal]19500; WorkingCapitalInvestment=[decimal]2819 },
    [ordered]@{ Year=2023; Revenue=[decimal]307394; NetIncome=[decimal]73795; OperatingIncome=[decimal]84293; Depreciation=[decimal]11946; Capex=[decimal]32251; Sbc=[decimal]22100; WorkingCapitalInvestment=[decimal]4368 },
    [ordered]@{ Year=2024; Revenue=[decimal]350018; NetIncome=[decimal]100118; OperatingIncome=[decimal]112390; Depreciation=[decimal]15311; Capex=[decimal]52535; Sbc=[decimal]22800; WorkingCapitalInvestment=[decimal]5988 },
    [ordered]@{ Year=2025; Revenue=[decimal]402836; NetIncome=[decimal]132170; OperatingIncome=[decimal]129039; Depreciation=[decimal]21136; Capex=[decimal]91447; Sbc=[decimal]27100; WorkingCapitalInvestment=[decimal]-3844 }
)

$segmentHistory = @(
    [ordered]@{ Year='2021'; ServicesRevenue=[decimal]237529; ServicesOI=[decimal]88132; CloudRevenue=[decimal]19206; CloudOI=[decimal]-2282; OtherRevenue=[decimal]753; OtherOI=[decimal]-4051 },
    [ordered]@{ Year='2022'; ServicesRevenue=[decimal]253528; ServicesOI=[decimal]82699; CloudRevenue=[decimal]26280; CloudOI=[decimal]-1922; OtherRevenue=[decimal]1068; OtherOI=[decimal]-4636 },
    [ordered]@{ Year='2023'; ServicesRevenue=[decimal]272543; ServicesOI=[decimal]95858; CloudRevenue=[decimal]33088; CloudOI=[decimal]1716; OtherRevenue=[decimal]1527; OtherOI=[decimal]-4095 },
    [ordered]@{ Year='2024'; ServicesRevenue=[decimal]304930; ServicesOI=[decimal]121263; CloudRevenue=[decimal]43229; CloudOI=[decimal]6112; OtherRevenue=[decimal]1648; OtherOI=[decimal]-4444 },
    [ordered]@{ Year='2025'; ServicesRevenue=[decimal]342721; ServicesOI=[decimal]139404; CloudRevenue=[decimal]58705; CloudOI=[decimal]13910; OtherRevenue=[decimal]1537; OtherOI=[decimal]-7515 },
    [ordered]@{ Year='TTM'; ServicesRevenue=$segment.ServicesRevenue; ServicesOI=$segment.ServicesOperatingIncome; CloudRevenue=$segment.CloudRevenue; CloudOI=$segment.CloudOperatingIncome; OtherRevenue=$segment.OtherBetsRevenue; OtherOI=$segment.OtherBetsOperatingIncome }
)

$ttmAdvertisingRevenue = Ttm ([decimal]294691) ([decimal]240894) ([decimal]212407)
$ttmTac = Ttm ([decimal]59926) ([decimal]47773) ([decimal]43329)

'DECIMAL TEST: 1 + 1 = 2'
'TTM BASELINE (USD millions)'
$ttm.GetEnumerator() | ForEach-Object { '{0}={1:N0}' -f $_.Key, $_.Value }
'TTM RATIOS'
'OperatingMargin={0:N2}%' -f (Pct $ttm.OperatingIncome $ttm.Revenue)
'CapexToRevenue={0:N2}%' -f (Pct $ttm.Capex $ttm.Revenue)
'DepreciationToRevenue={0:N2}%' -f (Pct $ttm.Depreciation $ttm.Revenue)
'WorkingCapitalInvestmentBroadToRevenue={0:N2}%' -f (Pct $ttm.WorkingCapitalInvestmentBroad $ttm.Revenue)
'SbcCashFlowToRevenue={0:N2}%' -f (Pct $ttm.SbcCashFlow $ttm.Revenue)
'SEGMENT TTM (USD millions)'
$segment.GetEnumerator() | ForEach-Object { '{0}={1:N0}' -f $_.Key, $_.Value }
'ServicesMargin={0:N2}%' -f (Pct $segment.ServicesOperatingIncome $segment.ServicesRevenue)
'CloudMargin={0:N2}%' -f (Pct $segment.CloudOperatingIncome $segment.CloudRevenue)
'TTMAdvertisingRevenue={0:N0}' -f $ttmAdvertisingRevenue
'TTMTAC={0:N0}' -f $ttmTac
'TTMTACRate={0:N2}%' -f (Pct $ttmTac $ttmAdvertisingRevenue)
'HISTORY RATIOS'
$history | ForEach-Object {
    '{0}: OperatingMargin={1:N2}%; NetMargin={2:N2}%; Capex/Revenue={3:N2}%; Depreciation/Revenue={4:N2}%; WCInvestment/Revenue={5:N2}%; SBC/Revenue={6:N2}%' -f $_.Year, (Pct $_.OperatingIncome $_.Revenue), (Pct $_.NetIncome $_.Revenue), (Pct $_.Capex $_.Revenue), (Pct $_.Depreciation $_.Revenue), (Pct $_.WorkingCapitalInvestment $_.Revenue), (Pct $_.Sbc $_.Revenue)
}
'SEGMENT HISTORY'
$segmentHistory | ForEach-Object {
    '{0}: ServicesRevenue={1:N0}; ServicesMargin={2:N2}%; CloudRevenue={3:N0}; CloudMargin={4:N2}%; OtherRevenue={5:N0}; OtherMargin={6:N2}%' -f $_.Year, $_.ServicesRevenue, (Pct $_.ServicesOI $_.ServicesRevenue), $_.CloudRevenue, (Pct $_.CloudOI $_.CloudRevenue), $_.OtherRevenue, (Pct $_.OtherOI $_.OtherRevenue)
}
