# Moderna (MRNA) weigh-stage outcome calculations
# Monetary amounts are USD millions unless otherwise stated.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal arithmetic smoke test.
$known = [decimal]1.00 + [decimal]2.00
if ($known -ne [decimal]3.00) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output ("Decimal smoke test: 1.00 + 2.00 = {0:N2}" -f $known)

# Probability inputs are unconditional subjective judgments from the weigh stage.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Oncology Platform'; Probability=[decimal]0.34; Year1Revenue=[decimal]3100; Year5Revenue=[decimal]6400; Year10Revenue=[decimal]9000; Year5OCFMargin=[decimal]0.12; Year10OCFMargin=[decimal]0.25 },
    [pscustomobject]@{ ID='O2'; Name='Melanoma Franchise'; Probability=[decimal]0.41; Year1Revenue=[decimal]3000; Year5Revenue=[decimal]4300; Year10Revenue=[decimal]5200; Year5OCFMargin=[decimal]0.05; Year10OCFMargin=[decimal]0.14 },
    [pscustomobject]@{ ID='O3'; Name='Vaccine Pivot'; Probability=[decimal]0.17; Year1Revenue=[decimal]2700; Year5Revenue=[decimal]3100; Year10Revenue=[decimal]3300; Year5OCFMargin=[decimal]0.00; Year10OCFMargin=[decimal]0.05 },
    [pscustomobject]@{ ID='O4'; Name='Funded Retrenchment'; Probability=[decimal]0.06; Year1Revenue=[decimal]2300; Year5Revenue=[decimal]1900; Year10Revenue=[decimal]1800; Year5OCFMargin=[decimal]-0.25; Year10OCFMargin=[decimal]-0.05 },
    [pscustomobject]@{ ID='O5'; Name='Capital Restructuring'; Probability=[decimal]0.02; Year1Revenue=[decimal]2000; Year5Revenue=$null; Year10Revenue=$null; Year5OCFMargin=$null; Year10OCFMargin=$null }
)

$probabilitySum = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum
if ($probabilitySum -ne [decimal]1.00) { throw "Probabilities sum to $probabilitySum, not 1.00." }
Write-Output "`nProbability check:"
[pscustomobject]@{ ProbabilitySum=$probabilitySum; DifferenceFromOne=$probabilitySum-[decimal]1.00 } |
    Format-List | Out-String | Write-Output

# Intismeran scale identity. The price is a judgmental benchmark, not guidance:
# 75% of the September 2026 Keytruda list price for nine 400 mg Q6W doses.
$keytrudaPricePer400mgDose = [decimal]25034.88
$keytrudaNineDoseCourse = $keytrudaPricePer400mgDose * [decimal]9
$intismeranUltimateNetPriceBenchmark = $keytrudaNineDoseCourse * [decimal]0.75
$modernaRecognizedShare = [decimal]0.60
$modernaRevenuePerTreatedPatient = $intismeranUltimateNetPriceBenchmark * $modernaRecognizedShare
$usEligibleMelanomaPatients = [decimal]22000

$o1UsPenetration = [decimal]0.50
$o1ExUsMultiplier = [decimal]1.70  # Global Moderna revenue divided by U.S. Moderna revenue.
$o1UsPatients = $usEligibleMelanomaPatients * $o1UsPenetration
$o1UsRevenue = $o1UsPatients * $modernaRevenuePerTreatedPatient / [decimal]1000000
$o1GlobalMelanomaRevenue = $o1UsRevenue * $o1ExUsMultiplier

$o2UsPenetration = [decimal]0.35
$o2ExUsMultiplier = [decimal]1.50
$o2UsPatients = $usEligibleMelanomaPatients * $o2UsPenetration
$o2UsRevenue = $o2UsPatients * $modernaRevenuePerTreatedPatient / [decimal]1000000
$o2GlobalMelanomaRevenue = $o2UsRevenue * $o2ExUsMultiplier

Write-Output "`nIntismeran melanoma scale identity:"
[pscustomobject]@{
    KeytrudaListPricePer400mgDose = [decimal]::Round($keytrudaPricePer400mgDose,2)
    KeytrudaNineDoseCourse = [decimal]::Round($keytrudaNineDoseCourse,2)
    IntismeranPriceBenchmarkAt75Pct = [decimal]::Round($intismeranUltimateNetPriceBenchmark,2)
    ModernaRecognizedSharePct = $modernaRecognizedShare * 100
    ModernaRevenuePerPatient = [decimal]::Round($modernaRevenuePerTreatedPatient,2)
    O1UsTreatedPatients = $o1UsPatients
    O1GlobalMelanomaRevenueMillions = [decimal]::Round($o1GlobalMelanomaRevenue,1)
    O2UsTreatedPatients = $o2UsPatients
    O2GlobalMelanomaRevenueMillions = [decimal]::Round($o2GlobalMelanomaRevenue,1)
} | Format-List | Out-String | Write-Output

# Terminal owner-cash margins follow normalized NI + D&A - capex - WC investment
# - other reinvestment, before net borrowing. SBC remains expensed in NI.
$marginBridges = @(
    [pscustomobject]@{ ID='O1'; NetIncomeMargin=[decimal]0.25; DAMargin=[decimal]0.05; CapexMargin=[decimal]0.04; WCInvestmentMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.00 },
    [pscustomobject]@{ ID='O2'; NetIncomeMargin=[decimal]0.14; DAMargin=[decimal]0.04; CapexMargin=[decimal]0.03; WCInvestmentMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.00 },
    [pscustomobject]@{ ID='O3'; NetIncomeMargin=[decimal]0.04; DAMargin=[decimal]0.04; CapexMargin=[decimal]0.02; WCInvestmentMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.00 },
    [pscustomobject]@{ ID='O4'; NetIncomeMargin=[decimal]-0.08; DAMargin=[decimal]0.04; CapexMargin=[decimal]0.01; WCInvestmentMargin=[decimal]0.00; OtherReinvestmentMargin=[decimal]0.00 }
)

Write-Output "`nYear-10 owner-cash margin bridges before net borrowing:"
foreach ($bridge in $marginBridges) {
    $ownerCashMargin = $bridge.NetIncomeMargin + $bridge.DAMargin - $bridge.CapexMargin - $bridge.WCInvestmentMargin - $bridge.OtherReinvestmentMargin
    $expected = ($outcomes | Where-Object ID -eq $bridge.ID).Year10OCFMargin
    if ($ownerCashMargin -ne $expected) { throw "Owner-cash margin mismatch for $($bridge.ID)." }
    [pscustomobject]@{
        ID=$bridge.ID
        NetIncomePct=$bridge.NetIncomeMargin*100
        DAPct=$bridge.DAMargin*100
        CapexPct=$bridge.CapexMargin*100
        WCInvestmentPct=$bridge.WCInvestmentMargin*100
        OtherReinvestmentPct=$bridge.OtherReinvestmentMargin*100
        OwnerCashMarginPct=$ownerCashMargin*100
    } | Format-Table -AutoSize | Out-String | Write-Output
}

Write-Output "`nOutcome economic checkpoints:"
foreach ($outcome in $outcomes) {
    $year5OwnerCash = if ($null -eq $outcome.Year5Revenue) { $null } else { $outcome.Year5Revenue * $outcome.Year5OCFMargin }
    $year10OwnerCash = if ($null -eq $outcome.Year10Revenue) { $null } else { $outcome.Year10Revenue * $outcome.Year10OCFMargin }
    [pscustomobject]@{
        ID=$outcome.ID
        Probability=$outcome.Probability
        Year1Revenue=$outcome.Year1Revenue
        Year5Revenue=$outcome.Year5Revenue
        Year5OwnerCashBeforeBorrowing=$year5OwnerCash
        Year10Revenue=$outcome.Year10Revenue
        Year10OwnerCashBeforeBorrowing=$year10OwnerCash
    } | Format-Table -AutoSize | Out-String | Write-Output
}
