# NIKE research-stage baseline calculations
# Units: USD millions unless stated otherwise. All arithmetic uses [decimal].

# Known-calculation control
[decimal]$controlA = 0.1
[decimal]$controlB = 0.2
[decimal]$controlExpected = 0.3

# Fiscal-year inputs from FY2026 Form 10-K
$fy = @{
    '2026' = @{
        Revenue = [decimal]46398; GrossProfit = [decimal]19911; SGA = [decimal]16114
        NetIncome = [decimal]3108; DA = [decimal]747; Capex = [decimal]684; SBC = [decimal]715
        WC_AR = [decimal]-1207; WC_Inventory = [decimal]-31; WC_OtherAssets = [decimal]519; WC_Liabilities = [decimal]-959
        OtherInvesting = [decimal]65
    }
    '2025' = @{
        Revenue = [decimal]46309; GrossProfit = [decimal]19790; SGA = [decimal]16088
        NetIncome = [decimal]3219; DA = [decimal]775; Capex = [decimal]430; SBC = [decimal]709
        WC_AR = [decimal]-257; WC_Inventory = [decimal]120; WC_OtherAssets = [decimal]-224; WC_Liabilities = [decimal]-426
        OtherInvesting = [decimal]-8
    }
    '2024' = @{
        Revenue = [decimal]51362; GrossProfit = [decimal]22887; SGA = [decimal]16576
        NetIncome = [decimal]5700; DA = [decimal]796; Capex = [decimal]812; SBC = [decimal]804
        WC_AR = [decimal]-329; WC_Inventory = [decimal]908; WC_OtherAssets = [decimal]-260; WC_Liabilities = [decimal]397
        OtherInvesting = [decimal]15
    }
}

# Quarter inputs used to roll FY2026 forward to TTM ended August 31, 2026
$q1fy26 = @{
    Revenue = [decimal]11720; GrossProfit = [decimal]4943; SGA = [decimal]4016
    NetIncome = [decimal]727; DA = [decimal]190; Capex = [decimal]207; SBC = [decimal]185
    WC_AR = [decimal]-215; WC_Inventory = [decimal]-610; WC_OtherAssets = [decimal]-165; WC_Liabilities = [decimal]93
    OtherInvesting = [decimal]0
}
$q1fy27 = @{
    Revenue = [decimal]11213; GrossProfit = [decimal]4798; SGA = [decimal]3910
    NetIncome = [decimal]712; DA = [decimal]193; Capex = [decimal]199; SBC = [decimal]158
    WC_AR = [decimal]695; WC_Inventory = [decimal]-312; WC_OtherAssets = [decimal]-10; WC_Liabilities = [decimal]-1219
    OtherInvesting = [decimal]0
}

# Latest balance-sheet and diluted-share inputs, August 31, 2026
[decimal]$termDebt = 7893
[decimal]$leaseDebtCurrent = 473
[decimal]$leaseDebtLongTerm = 2706
[decimal]$cash = 6903
[decimal]$shortTermInvestments = 1465
[decimal]$classAShares = 281
[decimal]$classBShares = 1202
[decimal]$q1DilutedWeightedAverageShares = 1484.2

# FY2026 segment inputs from the Form 10-K segment note. Nike reports segment
# EBIT; the operating-income figures below instead use gross profit less SG&A,
# so the rows reconcile to consolidated GAAP operating income.
$segments = [ordered]@{
    'North America' = @{ Revenue = [decimal]20511; GrossProfit = [decimal]9351; SGA = [decimal]3989 }
    'EMEA' = @{ Revenue = [decimal]12572; GrossProfit = [decimal]5259; SGA = [decimal]2841 }
    'Greater China' = @{ Revenue = [decimal]5847; GrossProfit = [decimal]2670; SGA = [decimal]1448 }
    'APLA' = @{ Revenue = [decimal]6243; GrossProfit = [decimal]2624; SGA = [decimal]1244 }
    'Global Brand Divisions' = @{ Revenue = [decimal]49; GrossProfit = [decimal]-604; SGA = [decimal]4003 }
    'Converse' = @{ Revenue = [decimal]1174; GrossProfit = [decimal]514; SGA = [decimal]497 }
    'Corporate' = @{ Revenue = [decimal]2; GrossProfit = [decimal]97; SGA = [decimal]2092 }
}

function Get-OperatingIncome([hashtable]$period) {
    return [decimal]($period.GrossProfit - $period.SGA)
}

function Get-WCCashEffect([hashtable]$period) {
    return [decimal]($period.WC_AR + $period.WC_Inventory + $period.WC_OtherAssets + $period.WC_Liabilities)
}

function Get-TTM([decimal]$annual, [decimal]$oldQuarter, [decimal]$newQuarter) {
    return [decimal]($annual - $oldQuarter + $newQuarter)
}

$controlActual = [decimal]($controlA + $controlB)
if ($controlActual -ne $controlExpected) { throw "Decimal arithmetic control failed." }
Write-Output ("CONTROL 0.1 + 0.2 = {0} (expected {1})" -f $controlActual, $controlExpected)

foreach ($year in @('2026', '2025', '2024')) {
    $p = $fy[$year]
    [decimal]$operatingIncome = Get-OperatingIncome $p
    [decimal]$wcCashEffect = Get-WCCashEffect $p
    [decimal]$wcInvestment = -$wcCashEffect
    Write-Output ("FY{0}: Revenue={1}; OperatingIncome={2}; NetIncome={3}; D&A={4}; Capex={5}; WCInvestment={6}; SBC={7}; OtherInvestingOutflow={8}" -f $year, $p.Revenue, $operatingIncome, $p.NetIncome, $p.DA, $p.Capex, $wcInvestment, $p.SBC, $p.OtherInvesting)
}

[decimal]$ttmRevenue = Get-TTM $fy['2026'].Revenue $q1fy26.Revenue $q1fy27.Revenue
[decimal]$ttmOperatingIncome = Get-TTM (Get-OperatingIncome $fy['2026']) (Get-OperatingIncome $q1fy26) (Get-OperatingIncome $q1fy27)
[decimal]$ttmNetIncome = Get-TTM $fy['2026'].NetIncome $q1fy26.NetIncome $q1fy27.NetIncome
[decimal]$ttmDA = Get-TTM $fy['2026'].DA $q1fy26.DA $q1fy27.DA
[decimal]$ttmCapex = Get-TTM $fy['2026'].Capex $q1fy26.Capex $q1fy27.Capex
[decimal]$ttmSBC = Get-TTM $fy['2026'].SBC $q1fy26.SBC $q1fy27.SBC
[decimal]$ttmWCCashEffect = Get-TTM (Get-WCCashEffect $fy['2026']) (Get-WCCashEffect $q1fy26) (Get-WCCashEffect $q1fy27)
[decimal]$ttmWCInvestment = -$ttmWCCashEffect
[decimal]$ttmOtherInvesting = Get-TTM $fy['2026'].OtherInvesting $q1fy26.OtherInvesting $q1fy27.OtherInvesting

Write-Output ("TTM 2026-08-31: Revenue={0}; OperatingIncome={1}; NetIncome={2}; D&A={3}; Capex={4}; WCInvestment={5}; SBC={6}; OtherInvestingOutflow={7}" -f $ttmRevenue, $ttmOperatingIncome, $ttmNetIncome, $ttmDA, $ttmCapex, $ttmWCInvestment, $ttmSBC, $ttmOtherInvesting)

[decimal]$leaseDebt = $leaseDebtCurrent + $leaseDebtLongTerm
[decimal]$liquidity = $cash + $shortTermInvestments
[decimal]$netDebtExLeases = $termDebt - $liquidity
[decimal]$netDebtIncludingLeases = $termDebt + $leaseDebt - $liquidity
[decimal]$basicOutstandingShares = $classAShares + $classBShares

Write-Output ("BALANCE 2026-08-31: TermDebt={0}; LeaseLiabilities={1}; CashAndSTInvestments={2}; NetDebtExLeases={3}; NetDebtIncludingLeases={4}" -f $termDebt, $leaseDebt, $liquidity, $netDebtExLeases, $netDebtIncludingLeases)
Write-Output ("SHARES 2026-08-31: BasicOutstandingRounded={0}; Q1DilutedWeightedAverage={1}" -f $basicOutstandingShares, $q1DilutedWeightedAverageShares)

[decimal]$revenue100 = 100
[decimal]$fy26COGSPer100 = ([decimal]26487 / [decimal]46398) * $revenue100
[decimal]$fy26DemandPer100 = ([decimal]4754 / [decimal]46398) * $revenue100
[decimal]$fy26OverheadPer100 = ([decimal]11360 / [decimal]46398) * $revenue100
[decimal]$fy26OperatingIncomePer100 = ([decimal](Get-OperatingIncome $fy['2026']) / [decimal]46398) * $revenue100
Write-Output ("FY2026 per `$100 revenue: COGS={0:N2}; DemandCreation={1:N2}; OperatingOverhead={2:N2}; OperatingIncome={3:N2}" -f $fy26COGSPer100, $fy26DemandPer100, $fy26OverheadPer100, $fy26OperatingIncomePer100)

[decimal]$segmentRevenueCheck = 0
[decimal]$segmentOperatingIncomeCheck = 0
foreach ($segmentName in $segments.Keys) {
    $segment = $segments[$segmentName]
    [decimal]$segmentOperatingIncome = Get-OperatingIncome $segment
    $segmentRevenueCheck += $segment.Revenue
    $segmentOperatingIncomeCheck += $segmentOperatingIncome
    Write-Output ("SEGMENT FY2026 {0}: Revenue={1}; OperatingIncome={2}" -f $segmentName, $segment.Revenue, $segmentOperatingIncome)
}
if ($segmentRevenueCheck -ne $fy['2026'].Revenue) { throw "Segment revenue does not reconcile." }
if ($segmentOperatingIncomeCheck -ne (Get-OperatingIncome $fy['2026'])) { throw "Segment operating income does not reconcile." }
Write-Output ("SEGMENT CHECK: Revenue={0}; OperatingIncome={1}" -f $segmentRevenueCheck, $segmentOperatingIncomeCheck)
