# ServiceNow (NOW) weigh-stage outcome calculations.
# Units are percentages unless stated otherwise. Revenue paths are indices with Year 0 = 100.
# Source inputs: ServiceNow 2025 Form 10-K, Q3 2026 Form 10-Q, Q2/Q3 2026 results,
# 2026 Financial Analyst Day targets, and Q3 2026 investor presentation.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [math]::Round([decimal]100 * $numerator / $denominator, 2)
}

function RevenueIndex([decimal[]]$growthRates) {
    $index = [decimal]100
    $result = @()
    for ($year = 0; $year -lt $growthRates.Count; $year++) {
        $index = $index * ([decimal]1 + $growthRates[$year] / [decimal]100)
        $result += [pscustomobject]@{ Year=($year + 1); Index=$index }
    }
    return $result
}

# Small known-value decimal test.
$knownTest = ([decimal]100 + [decimal]20) * ([decimal]1 + [decimal]10 / [decimal]100)
if ($knownTest -ne [decimal]132) { throw 'Known decimal arithmetic test failed.' }

# Current owner-cash starting points before acquisition cash and net borrowing.
# Policy bridge: common net income + D&A - capex - working-capital investment
#                - other identified reinvestment + net borrowing.
$fy25 = [ordered]@{ Revenue=[decimal]13278; NetIncome=[decimal]1748; DA=[decimal]738; Capex=[decimal]868; WcInvestment=[decimal]-29 }
$ttm = [ordered]@{ Revenue=[decimal]15431; NetIncome=[decimal]1445; DA=[decimal]1267; Capex=[decimal]584; WcInvestment=[decimal]428 }
$fy25OwnerCashPreAcquisitions = $fy25.NetIncome + $fy25.DA - $fy25.Capex - $fy25.WcInvestment
$ttmOwnerCashPreAcquisitions = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WcInvestment

# Guidance and transaction cross-checks.
$fy26SubscriptionGuideMidpoint = ([decimal]15780 + [decimal]15790) / [decimal]2
$fad2030SubscriptionFloor = [decimal]30000
$fadYears = 4
$fadCagrDouble = [math]::Pow([double]($fad2030SubscriptionFloor / $fy26SubscriptionGuideMidpoint), [double]([decimal]1 / [decimal]$fadYears)) - 1
$fadCagr = [decimal]$fadCagrDouble
$fadRebuild = $fy26SubscriptionGuideMidpoint
1..$fadYears | ForEach-Object { $fadRebuild = $fadRebuild * ([decimal]1 + $fadCagr) }

$q4CrpoGuideCc = [decimal]18.5
$q4ArmisCrpoContributionBps = [decimal]175
$q4ReportedOrganicCrpoApprox = $q4CrpoGuideCc - $q4ArmisCrpoContributionBps / [decimal]100
$q4T4cBacklogExcludedBps = [decimal]50
$q4OnPremHeadwindBps = [decimal]25

$purchaseConsideration = [ordered]@{ Armis=[decimal]7600; Veza=[decimal]1200; Other2026=[decimal]612; Moveworks=[decimal]2407 }
$largeAcquisitionConsideration = $purchaseConsideration.Armis + $purchaseConsideration.Veza + $purchaseConsideration.Other2026 + $purchaseConsideration.Moveworks

# Outcome assumptions. Growth schedules are central hand-off paths, not DCFs.
# Year-10 owner-cash margins reproduce from the stated policy-bridge components.
$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Control Layer'; Probability=[decimal]0.22
        Growth=@([decimal]20,[decimal]20,[decimal]19,[decimal]18,[decimal]16,[decimal]15,[decimal]14,[decimal]13,[decimal]12,[decimal]11)
        EarlyOwnerCash=@([decimal]13,[decimal]14,[decimal]16)
        NetMargin=[decimal]23; DA=[decimal]4; Capex=[decimal]3; WC=[decimal]0.5; OtherReinvestment=[decimal]2; NetBorrowing=[decimal]0
    },
    [pscustomobject]@{
        Id='O2'; Name='Workflow Compounder'; Probability=[decimal]0.48
        Growth=@([decimal]17.4,[decimal]17.4,[decimal]17.4,[decimal]17.4,[decimal]13,[decimal]12,[decimal]11,[decimal]10,[decimal]9,[decimal]8)
        EarlyOwnerCash=@([decimal]11,[decimal]12,[decimal]13)
        NetMargin=[decimal]19; DA=[decimal]3.5; Capex=[decimal]3; WC=[decimal]0.5; OtherReinvestment=[decimal]1.5; NetBorrowing=[decimal]0
    },
    [pscustomobject]@{
        Id='O3'; Name='Suite Compression'; Probability=[decimal]0.19
        Growth=@([decimal]11,[decimal]11,[decimal]10,[decimal]9,[decimal]8,[decimal]7,[decimal]6,[decimal]5,[decimal]5,[decimal]4)
        EarlyOwnerCash=@([decimal]9,[decimal]8,[decimal]8)
        NetMargin=[decimal]13; DA=[decimal]3.5; Capex=[decimal]4; WC=[decimal]0.5; OtherReinvestment=[decimal]2.5; NetBorrowing=[decimal]0
    },
    [pscustomobject]@{
        Id='O4'; Name='Acquisition Overreach'; Probability=[decimal]0.08
        Growth=@([decimal]12,[decimal]12,[decimal]11,[decimal]10,[decimal]9,[decimal]8,[decimal]8,[decimal]7,[decimal]7,[decimal]6)
        EarlyOwnerCash=@([decimal]6,[decimal]7,[decimal]9)
        NetMargin=[decimal]16; DA=[decimal]4.5; Capex=[decimal]3.5; WC=[decimal]0.5; OtherReinvestment=[decimal]3; NetBorrowing=[decimal]0
    },
    [pscustomobject]@{
        Id='O5'; Name='Federal Restriction'; Probability=[decimal]0.03
        Growth=@([decimal]-5,[decimal]-2,[decimal]7,[decimal]8,[decimal]9,[decimal]9,[decimal]8,[decimal]8,[decimal]7,[decimal]7)
        EarlyOwnerCash=@([decimal]7,[decimal]8,[decimal]11)
        NetMargin=[decimal]17; DA=[decimal]3.5; Capex=[decimal]3.5; WC=[decimal]0.5; OtherReinvestment=[decimal]1; NetBorrowing=[decimal]0
    }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities do not sum to 1: $probabilitySum" }

"Known decimal test: (100 + 20) x 1.10 = $knownTest (PASS)"
""
"Current owner-cash starting points (USD millions)"
"Period|Revenue|Net income|D&A|Capex|WC investment|Owner cash pre-acquisition cash/pre-net borrowing|Margin"
"FY2025|$($fy25.Revenue)|$($fy25.NetIncome)|$($fy25.DA)|$($fy25.Capex)|$($fy25.WcInvestment)|$fy25OwnerCashPreAcquisitions|$(Pct $fy25OwnerCashPreAcquisitions $fy25.Revenue)%"
"TTM Sep-2026|$($ttm.Revenue)|$($ttm.NetIncome)|$($ttm.DA)|$($ttm.Capex)|$($ttm.WcInvestment)|$ttmOwnerCashPreAcquisitions|$(Pct $ttmOwnerCashPreAcquisitions $ttm.Revenue)%"
""
"Primary-evidence cross-checks"
"FY2026 subscription guide midpoint=$fy26SubscriptionGuideMidpoint"
"2030 subscription floor=$fad2030SubscriptionFloor; required 2026-2030 CAGR=$([math]::Round([decimal]100*$fadCagr,2))%; rebuilt 2030=$([math]::Round($fadRebuild,2))"
"Q4 cRPO guide=$q4CrpoGuideCc%; less Armis contribution=$q4ArmisCrpoContributionBps bps; approximate reported organic cRPO growth=$q4ReportedOrganicCrpoApprox%"
"Other disclosed Q4 cRPO comparability items (not mechanically added because interactions/timing are not fully quantified): T4C backlog excluded=$q4T4cBacklogExcludedBps bps; on-prem mix headwind=$q4OnPremHeadwindBps bps"
"Armis + Veza + other 2026 + Moveworks purchase consideration=$largeAcquisitionConsideration"
""
"Outcome central operating paths"
"ID|Probability|Y1 owner-cash margin|Y2|Y3|Y4 revenue index|Y10 revenue index|Y10 NI margin|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Y10 owner-cash margin"
foreach ($outcome in $outcomes) {
    $path = RevenueIndex $outcome.Growth
    $y4 = ($path | Where-Object Year -eq 4).Index
    $y10 = ($path | Where-Object Year -eq 10).Index
    $ownerCashMargin = $outcome.NetMargin + $outcome.DA - $outcome.Capex - $outcome.WC - $outcome.OtherReinvestment + $outcome.NetBorrowing
    "$($outcome.Id)|$($outcome.Probability)|$($outcome.EarlyOwnerCash[0])%|$($outcome.EarlyOwnerCash[1])%|$($outcome.EarlyOwnerCash[2])%|$([math]::Round($y4,2))|$([math]::Round($y10,2))|$($outcome.NetMargin)%|$($outcome.DA)%|$($outcome.Capex)%|$($outcome.WC)%|$($outcome.OtherReinvestment)%|$($outcome.NetBorrowing)%|$ownerCashMargin%"
}
"Probability sum=$probabilitySum"
""
"Financing convention: central paths use zero net borrowing after the valuation date. The model stage must either deduct valuation-date net debt or model repayment through net borrowing, never both. O4 assumes no additional material debt-funded acquisition; O5 assumes no external rescue capital."
