# TSLA weigh-stage reproducible calculations
# Units: USD millions, percentages, and probability decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-value decimal arithmetic test: 100 * 1.10 * 1.10 = 121.00.
[decimal]$testFactor = 1
1..2 | ForEach-Object { $testFactor = $testFactor * [decimal]1.10 }
[decimal]$testResult = [decimal]100 * $testFactor
if ($testResult -ne [decimal]121) { throw "Decimal arithmetic test failed: $testResult" }

# Historical owner-cash inputs from Tesla's 2025 Form 10-K.
# WC investment is positive when cash is invested and negative when WC supplies cash.
$history = @(
    [pscustomobject]@{ Year='2023 reported'; Revenue=[decimal]96773; CommonNI=[decimal]14997; DA=[decimal]4667; Capex=[decimal]8899; WCInvestment=[decimal]2248; OtherReinvestment=[decimal]0; NetBorrowing=[decimal](3931-1351) },
    # Tesla released $6.54bn of valuation allowance, but only $5.93bn benefited 2023 net income.
    [pscustomobject]@{ Year='2023 normalized'; Revenue=[decimal]96773; CommonNI=[decimal](14997-5930); DA=[decimal]4667; Capex=[decimal]8899; WCInvestment=[decimal]2248; OtherReinvestment=[decimal]0; NetBorrowing=[decimal](3931-1351) },
    [pscustomobject]@{ Year='2024'; Revenue=[decimal]97690; CommonNI=[decimal]7091; DA=[decimal]5368; Capex=[decimal]11342; WCInvestment=[decimal]-81; OtherReinvestment=[decimal]0; NetBorrowing=[decimal](5744-2500) },
    [pscustomobject]@{ Year='2025'; Revenue=[decimal]94827; CommonNI=[decimal]3794; DA=[decimal]6148; Capex=[decimal]8527; WCInvestment=[decimal]-642; OtherReinvestment=[decimal]0; NetBorrowing=[decimal](5586-5546) },
    [pscustomobject]@{ Year='TTM 2026-09-30'; Revenue=[decimal]103570; CommonNI=[decimal]3218; DA=[decimal]6704; Capex=[decimal]15407; WCInvestment=[decimal]-4154; OtherReinvestment=[decimal]0; NetBorrowing=[decimal]1486 }
)

$ownerCash = foreach ($row in $history) {
    [decimal]$ocf = $row.CommonNI + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
    [pscustomobject]@{
        Period = $row.Year
        Revenue = $row.Revenue
        CommonNI = $row.CommonNI
        DA = $row.DA
        Capex = $row.Capex
        WCInvestment = $row.WCInvestment
        OtherReinvestment = $row.OtherReinvestment
        NetBorrowing = $row.NetBorrowing
        OwnerCash = $ocf
        OwnerCashMarginPct = [math]::Round([double]([decimal]100 * $ocf / $row.Revenue), 2)
    }
}

# Settled-year owner-cash margin sizing. Mixes and component margins are analyst judgments,
# stated explicitly so the model stage can replace them. Arithmetic is decimal.
[decimal]$autonomyLowMargin = ([decimal]0.70 * [decimal]0.05) + ([decimal]0.30 * [decimal]0.30)
[decimal]$autonomyHighMargin = ([decimal]0.60 * [decimal]0.08) + ([decimal]0.40 * [decimal]0.33)
[decimal]$robotLowMargin = ([decimal]0.80 * [decimal]0.05) + ([decimal]0.20 * [decimal]0.20)
[decimal]$robotHighMargin = ([decimal]0.70 * [decimal]0.08) + ([decimal]0.30 * [decimal]0.28)
[decimal]$vehicleLowMargin = [decimal]0.05
[decimal]$vehicleHighMargin = [decimal]0.08
[decimal]$energyLowMargin = ([decimal]0.70 * [decimal]0.03) + ([decimal]0.30 * [decimal]0.10)
[decimal]$energyHighMargin = ([decimal]0.60 * [decimal]0.05) + ([decimal]0.40 * [decimal]0.15)
[decimal]$commodityLowMargin = [decimal]0.00
[decimal]$commodityHighMargin = [decimal]0.02

function Format-MarginRange([decimal]$low, [decimal]$high) {
    return ('{0:N1}%-{1:N1}%' -f ([decimal]100*$low),([decimal]100*$high))
}

# Unconditional ten-year outcome probabilities. These are evidence-based analyst judgments.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='SpaceX combination'; Probability=[decimal]0.15; OwnerCashMargin='Not determinable before terms and combined financials' },
    [pscustomobject]@{ ID='O2'; Name='Autonomy network'; Probability=[decimal]0.23; OwnerCashMargin=(Format-MarginRange $autonomyLowMargin $autonomyHighMargin) },
    [pscustomobject]@{ ID='O3'; Name='Robot labor'; Probability=[decimal]0.05; OwnerCashMargin=(Format-MarginRange $robotLowMargin $robotHighMargin) },
    [pscustomobject]@{ ID='O4'; Name='Vehicle revival'; Probability=[decimal]0.17; OwnerCashMargin=(Format-MarginRange $vehicleLowMargin $vehicleHighMargin) },
    [pscustomobject]@{ ID='O5'; Name='Energy engine'; Probability=[decimal]0.25; OwnerCashMargin=(Format-MarginRange $energyLowMargin $energyHighMargin) },
    [pscustomobject]@{ ID='O6'; Name='Commodity squeeze'; Probability=[decimal]0.12; OwnerCashMargin=((Format-MarginRange $commodityLowMargin $commodityHighMargin) + ' after negative transition years') },
    [pscustomobject]@{ ID='O7'; Name='Funding rupture'; Probability=[decimal]0.03; OwnerCashMargin='Negative before restructuring; post-restructuring not set' }
)

[decimal]$probabilitySum = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum
[decimal]$tolerance = [decimal]0.000000001
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt [double]$tolerance) {
    throw "Probabilities do not sum to one within tolerance: $probabilitySum"
}

# Liquidity observations used to bound the separate funding-rupture outcome.
[decimal]$cashAndShortInvestments = 45447
[decimal]$insuranceRestrictedInvestments = 231
[decimal]$minimumOperatingCash = 10000 # Analyst judgment carried from the research stage.
[decimal]$accessibleCash = $cashAndShortInvestments - $insuranceRestrictedInvestments
[decimal]$excessCash = $accessibleCash - $minimumOperatingCash
[decimal]$unusedFacilities = 30000
[decimal]$grossLiquidityAboveMinimumIncludingFacilities = $excessCash + $unusedFacilities

Write-Output 'DECIMAL TEST'
Write-Output ("100 * 1.10 * 1.10 = {0:N2}" -f $testResult)

Write-Output "`nHISTORICAL OWNER-CASH BRIDGE"
$ownerCash | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

Write-Output 'OUTCOME PROBABILITIES AND OWNER-CASH MARGIN JUDGMENTS'
$outcomes | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output ("Probability sum = {0}" -f $probabilitySum)
Write-Output ("Probability tolerance test = within {0}" -f $tolerance)

Write-Output "`nOWNER-CASH MARGIN MIX CALCULATIONS"
@(
    [pscustomobject]@{ ID='O2 low'; Calculation='70% legacy at 5% + 30% autonomy at 30%'; ResultPct=[decimal]100*$autonomyLowMargin },
    [pscustomobject]@{ ID='O2 high'; Calculation='60% legacy at 8% + 40% autonomy at 33%'; ResultPct=[decimal]100*$autonomyHighMargin },
    [pscustomobject]@{ ID='O3 low'; Calculation='80% legacy at 5% + 20% robots at 20%'; ResultPct=[decimal]100*$robotLowMargin },
    [pscustomobject]@{ ID='O3 high'; Calculation='70% legacy at 8% + 30% robots at 28%'; ResultPct=[decimal]100*$robotHighMargin },
    [pscustomobject]@{ ID='O4 low/high'; Calculation='Vehicle/software manufacturer judgment'; ResultPct='5.0-8.0' },
    [pscustomobject]@{ ID='O5 low'; Calculation='70% core at 3% + 30% energy at 10%'; ResultPct=[decimal]100*$energyLowMargin },
    [pscustomobject]@{ ID='O5 high'; Calculation='60% core at 5% + 40% energy at 15%'; ResultPct=[decimal]100*$energyHighMargin },
    [pscustomobject]@{ ID='O6 low/high'; Calculation='Solvent commodity manufacturer judgment'; ResultPct='0.0-2.0' }
) | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Write-Output "`nLIQUIDITY OBSERVATIONS"
[pscustomobject]@{
    CashAndShortInvestments = $cashAndShortInvestments
    LessInsuranceRestrictedInvestments = $insuranceRestrictedInvestments
    AccessibleCashAndInvestments = $accessibleCash
    LessMinimumOperatingCashJudgment = $minimumOperatingCash
    ExcessCashAndInvestments = $excessCash
    UnusedCommittedFacilities = $unusedFacilities
    GrossLiquidityAboveMinimumIncludingFacilities = $grossLiquidityAboveMinimumIncludingFacilities
} | Format-List | Out-String | Write-Output
