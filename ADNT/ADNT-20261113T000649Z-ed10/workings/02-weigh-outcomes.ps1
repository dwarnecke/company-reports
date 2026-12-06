$ErrorActionPreference = 'Stop'

# Adient weigh-stage calculations. Currency inputs are USD millions.
# Positive working-capital investment and other reinvestment are uses of cash.
# Owner cash flow follows the policy bridge:
# normalized net income attributable to common + D&A - capex - working-capital
# investment - other identified reinvestment + net borrowing.

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return [decimal]0 }
    return [math]::Round(($numerator / $denominator) * 100, 2)
}

Write-Output 'DECIMAL TEST'
Write-Output "2 + 3 = $known"
Write-Output ''

# FY2026 furnished results and segment data.
$fy26Revenue = [decimal]15168
$fy26AdjustedEbitda = [decimal]884
$fy26AdjustedNetIncomeCommon = [decimal]147
$fy26Depreciation = [decimal]286
$fy26Amortization = [decimal]47
$fy26Capex = [decimal]311
$fy26CompanyFcf = [decimal]222
$fy26TimingPullAhead = [decimal]60
$fy26AffiliateDividendTiming = [decimal]35
$fy27FcfFloor = [decimal]100
$initialFy26RevenueGuide = [decimal]14400
$initialFy26EbitdaGuide = [decimal]845
$initialFy26FcfGuide = [decimal]90
$fy26EndingCash = [decimal]886
$operatingCashLow = [decimal]750
$operatingCashHigh = [decimal]800

$segments = @(
    [pscustomobject]@{ Segment='Americas'; Sales25=[decimal]6856; Sales26=[decimal]7369; Ebitda25=[decimal]402; Ebitda26=[decimal]399 },
    [pscustomobject]@{ Segment='EMEA'; Sales25=[decimal]4773; Sales26=[decimal]4742; Ebitda25=[decimal]124; Ebitda26=[decimal]125 },
    [pscustomobject]@{ Segment='Asia'; Sales25=[decimal]2983; Sales26=[decimal]3148; Ebitda25=[decimal]440; Ebitda26=[decimal]450 },
    [pscustomobject]@{ Segment='Corporate/eliminations'; Sales25=[decimal]-77; Sales26=[decimal]-91; Ebitda25=[decimal]-85; Ebitda26=[decimal]-90 },
    [pscustomobject]@{ Segment='Consolidated'; Sales25=[decimal]14535; Sales26=[decimal]15168; Ebitda25=[decimal]881; Ebitda26=[decimal]884 }
)

Write-Output 'FY2026 FRESHNESS AND SEGMENT CHECK'
[pscustomobject]@{
    Revenue = $fy26Revenue
    AdjustedEBITDA = $fy26AdjustedEbitda
    AdjustedEBITDAMarginPct = Pct $fy26AdjustedEbitda $fy26Revenue
    AdjustedNetIncomeCommon = $fy26AdjustedNetIncomeCommon
    AdjustedNetIncomeMarginPct = Pct $fy26AdjustedNetIncomeCommon $fy26Revenue
    DA = $fy26Depreciation + $fy26Amortization
    DARatioPct = Pct ($fy26Depreciation + $fy26Amortization) $fy26Revenue
    Capex = $fy26Capex
    CapexRatioPct = Pct $fy26Capex $fy26Revenue
    CompanyFCF = $fy26CompanyFcf
    CompanyFCFMarginPct = Pct $fy26CompanyFcf $fy26Revenue
} | Format-List | Out-String | Write-Output

$segmentResults = foreach ($s in $segments) {
    [pscustomobject]@{
        Segment = $s.Segment
        Sales25 = $s.Sales25
        Sales26 = $s.Sales26
        SalesChange = $s.Sales26 - $s.Sales25
        Ebitda25 = $s.Ebitda25
        Ebitda26 = $s.Ebitda26
        EbitdaChange = $s.Ebitda26 - $s.Ebitda25
        Margin25Pct = Pct $s.Ebitda25 $s.Sales25
        Margin26Pct = Pct $s.Ebitda26 $s.Sales26
    }
}
$segmentResults | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

# FY2027 guidance midpoints and timing check. The FCF guide is a floor, so the
# midpoint cannot be calculated; use only the stated floor.
$fy27RevenueLow = [decimal]14800
$fy27RevenueHigh = [decimal]15000
$fy27RevenueMid = ($fy27RevenueLow + $fy27RevenueHigh) / [decimal]2
$fy27EbitdaLow = [decimal]900
$fy27EbitdaHigh = [decimal]925
$fy27EbitdaMid = ($fy27EbitdaLow + $fy27EbitdaHigh) / [decimal]2
$fy27CapexLow = [decimal]300
$fy27CapexHigh = [decimal]325
$fy27CapexMid = ($fy27CapexLow + $fy27CapexHigh) / [decimal]2
$twoYearFcfFloor = $fy26CompanyFcf + $fy27FcfFloor
$fy26FcfExTiming = $fy26CompanyFcf - $fy26TimingPullAhead - $fy26AffiliateDividendTiming

Write-Output 'INITIAL FY2026 GUIDANCE VERSUS RESULT'
[pscustomobject]@{
    InitialRevenueGuide = $initialFy26RevenueGuide
    ActualRevenue = $fy26Revenue
    RevenueAboveGuide = $fy26Revenue - $initialFy26RevenueGuide
    InitialAdjustedEBITDAGuide = $initialFy26EbitdaGuide
    ActualAdjustedEBITDA = $fy26AdjustedEbitda
    AdjustedEBITDAAboveGuide = $fy26AdjustedEbitda - $initialFy26EbitdaGuide
    InitialFCFGuide = $initialFy26FcfGuide
    ActualCompanyFCF = $fy26CompanyFcf
    FCFAboveGuide = $fy26CompanyFcf - $initialFy26FcfGuide
    FCFEx60And35Timing = $fy26FcfExTiming
    FCFExTimingAboveGuide = $fy26FcfExTiming - $initialFy26FcfGuide
} | Format-List | Out-String | Write-Output

Write-Output 'FY2027 GUIDANCE AND TIMING CHECK'
[pscustomobject]@{
    RevenueMidpoint = $fy27RevenueMid
    RevenueChangeFromFY26Pct = Pct ($fy27RevenueMid - $fy26Revenue) $fy26Revenue
    AdjustedEBITDAMidpoint = $fy27EbitdaMid
    AdjustedEBITDAMidpointMarginPct = Pct $fy27EbitdaMid $fy27RevenueMid
    CapexMidpoint = $fy27CapexMid
    FY2027FCFFloor = $fy27FcfFloor
    FY2026PlusFY2027FCFFloor = $twoYearFcfFloor
    FY2026FCFLess60TimingAnd35DividendTiming = $fy26FcfExTiming
} | Format-List | Out-String | Write-Output

Write-Output 'OPERATING CASH RANGE REVISION'
[pscustomobject]@{
    FY2026EndingCash = $fy26EndingCash
    OperatingCashLow = $operatingCashLow
    OperatingCashHigh = $operatingCashHigh
    CandidateExcessAtLowOperatingCash = $fy26EndingCash - $operatingCashLow
    CandidateExcessAtHighOperatingCash = $fy26EndingCash - $operatingCashHigh
} | Format-List | Out-String | Write-Output

# Disclosed restructuring-plan economics. Gross savings are management
# estimates; net percentages are disclosed for 2023-2025. The 2026 plan says
# minimal net earnings impact, so it is not assigned fabricated net savings.
$plans = @(
    [pscustomobject]@{ Plan='2023'; GrossSavings=[decimal]30; NetPct=[decimal]15; NetSavings=[decimal]30 * [decimal]0.15 },
    [pscustomobject]@{ Plan='2024'; GrossSavings=[decimal]110; NetPct=[decimal]60; NetSavings=[decimal]110 * [decimal]0.60 },
    [pscustomobject]@{ Plan='2025'; GrossSavings=[decimal]70; NetPct=[decimal]45; NetSavings=[decimal]70 * [decimal]0.45 }
)
$grossPlanSavings = ($plans | Measure-Object -Property GrossSavings -Sum).Sum
$netPlanSavings = ($plans | Measure-Object -Property NetSavings -Sum).Sum

Write-Output 'DISCLOSED RESTRUCTURING PLAN CHECK'
$plans | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
[pscustomobject]@{
    GrossSavings2023to2025 = $grossPlanSavings
    NetSavings2023to2025 = $netPlanSavings
    NetSavingsAsPctFY26Revenue = Pct $netPlanSavings $fy26Revenue
    Plan2026GrossSavings = [decimal]34
    Plan2026NetImpact = 'Minimal (company statement; not quantified)'
} | Format-List | Out-String | Write-Output

# Outcome probabilities are disclosed subjective judgments, not frequencies.
# Outcome owner-cash margins are steady-state representative inputs for the
# later model, except the restructuring outcome, which has no going-concern
# terminal margin. SBC remains in normalized net income and is not added back.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Localized renewal'; Probability=[decimal]0.27;
        NormalizedNetIncomePct=[decimal]2.20; DAPct=[decimal]2.10;
        CapexPct=[decimal]2.00; WCInvestmentPct=[decimal]0.10;
        OtherReinvestmentPct=[decimal]0.20; NetBorrowingPct=[decimal]0.00
    },
    [pscustomobject]@{
        ID='O2'; Name='Managed stagnation'; Probability=[decimal]0.48;
        NormalizedNetIncomePct=[decimal]1.20; DAPct=[decimal]2.20;
        CapexPct=[decimal]1.90; WCInvestmentPct=[decimal]0.10;
        OtherReinvestmentPct=[decimal]0.50; NetBorrowingPct=[decimal]0.00
    },
    [pscustomobject]@{
        ID='O3'; Name='Customer squeeze'; Probability=[decimal]0.22;
        NormalizedNetIncomePct=[decimal]0.00; DAPct=[decimal]2.20;
        CapexPct=[decimal]1.80; WCInvestmentPct=[decimal]0.00;
        OtherReinvestmentPct=[decimal]0.70; NetBorrowingPct=[decimal]0.00
    },
    [pscustomobject]@{
        ID='O4'; Name='Refinancing failure'; Probability=[decimal]0.03;
        NormalizedNetIncomePct=$null; DAPct=$null; CapexPct=$null;
        WCInvestmentPct=$null; OtherReinvestmentPct=$null; NetBorrowingPct=$null
    }
)

$outcomeResults = foreach ($o in $outcomes) {
    $ownerCashPct = $null
    if ($null -ne $o.NormalizedNetIncomePct) {
        $ownerCashPct = $o.NormalizedNetIncomePct + $o.DAPct - $o.CapexPct -
            $o.WCInvestmentPct - $o.OtherReinvestmentPct + $o.NetBorrowingPct
    }
    [pscustomobject]@{
        ID = $o.ID
        Name = $o.Name
        Probability = $o.Probability
        NormalizedNetIncomePct = $o.NormalizedNetIncomePct
        DAPct = $o.DAPct
        CapexPct = $o.CapexPct
        WCInvestmentPct = $o.WCInvestmentPct
        OtherReinvestmentPct = $o.OtherReinvestmentPct
        NetBorrowingPct = $o.NetBorrowingPct
        OwnerCashMarginPct = $ownerCashPct
    }
}

$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Probabilities do not sum to 1: $probabilitySum"
}

Write-Output 'OUTCOME PROBABILITIES AND OWNER-CASH MARGINS'
$outcomeResults | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
Write-Output "Probability sum = $probabilitySum"
