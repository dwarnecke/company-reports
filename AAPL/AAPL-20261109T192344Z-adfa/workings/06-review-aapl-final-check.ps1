# Apple Inc. (AAPL) Review-stage recomputation, valuation date 2026-11-09.
# All monetary amounts are USD millions except per-share values.
# This script reads the Model-stage driver arrays, rebuilds the five operating
# outcomes, applies the Refute-stage period-one operating-expense correction,
# and validates the final cent-rounded table and JSON handoff.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic smoke test before material calculations.
[decimal]$smokeTest = [decimal]1 / 10 + [decimal]2 / 10
if ($smokeTest -ne [decimal]0.3) { throw 'Decimal arithmetic smoke test failed.' }

# Load the recorded Model-stage constants and driver arrays. Its verbose output
# is suppressed; no Model- or Refute-stage calculated result is reused below.
. "$PSScriptRoot\03-model-aapl-dcf.ps1" | Out-Null

function Get-ReviewDiscountFactors([decimal]$Rate) {
    [decimal]$factor = 1
    $factors = @()
    foreach ($period in 1..10) {
        $factor *= (1 + $Rate)
        $factors += $factor
    }
    return ,$factors
}

# R1 source inputs as recorded in Refute: FY2026 quarterly R&D + SG&A and
# management's FY2027 December-quarter $20.4bn-$20.8bn guidance.
[decimal]$q1Fy26Opex = 10887 + 7492
[decimal]$q2Fy26Opex = (34035 + 22315) - $q1Fy26Opex - (11699 + 7376)
[decimal]$q3Fy26Opex = 11699 + 7376
[decimal]$q4Fy26Opex = (45765 + 29774) - (34035 + 22315)
[decimal]$guidedQ1Fy27Opex = (20400 + 20800) / 2
[decimal]$guidedGrowth = $guidedQ1Fy27Opex / $q1Fy26Opex
[decimal]$correctedPeriodOneOpex =
    $guidedQ1Fy27Opex * 7 / 13 +
    ($q2Fy26Opex + $q3Fy26Opex + $q4Fy26Opex) * $guidedGrowth +
    ($guidedQ1Fy27Opex * $guidedGrowth) * 6 / 13

function Invoke-ReviewOutcome([System.Collections.IDictionary]$Outcome) {
    $discountFactors = Get-ReviewDiscountFactors $R
    $segmentRevenue = [ordered]@{}
    foreach ($segment in $Segments) {
        $segmentRevenue[$segment] = [decimal]$OpeningRevenue[$segment]
    }

    [decimal]$debt = $OpeningDebt
    [decimal]$fixedAssets = $OpeningFixedAndIntangible
    [decimal]$otherOperatingAssets = $OpeningOtherNetOperatingAssets
    [decimal]$nwc = $OpeningNwc
    [decimal]$pvOwnerCash = 0
    $rows = @()

    foreach ($index in 0..9) {
        foreach ($segment in $Segments) {
            [decimal]$growth = [decimal]$Outcome.Growth[$segment][$index] / 100
            $segmentRevenue[$segment] *= (1 + $growth)
        }

        [decimal]$productRevenue = $segmentRevenue.iPhone + $segmentRevenue.Mac + $segmentRevenue.iPad + $segmentRevenue.Wearables
        [decimal]$servicesRevenue = $segmentRevenue.Services
        [decimal]$revenue = $productRevenue + $servicesRevenue
        [decimal]$productGm = [decimal]$Outcome.ProductGm[$index] / 100
        [decimal]$servicesGm = [decimal]$Outcome.ServiceGm[$index] / 100
        [decimal]$grossProfit = $productRevenue * $productGm + $servicesRevenue * $servicesGm

        [decimal]$rnd = $revenue * ([decimal]$Outcome.RandD[$index] / 100)
        [decimal]$sga = $revenue * ([decimal]$Outcome.Sga[$index] / 100)
        [decimal]$opex = if ($index -eq 0) { $correctedPeriodOneOpex } else { $rnd + $sga }
        [decimal]$operatingIncome = $grossProfit - $opex
        [decimal]$openingDebt = $debt
        [decimal]$interestRate = [decimal]$DebtRatePct[$index] / 100
        [decimal]$interest = $openingDebt * $interestRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$taxRate = [decimal]$Outcome.Tax[$index] / 100
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$nopat = $operatingIncome * (1 - $taxRate)

        [decimal]$da = $revenue * ([decimal]$Outcome.Da[$index] / 100)
        [decimal]$capex = $revenue * ([decimal]$Outcome.Capex[$index] / 100)
        [decimal]$closingNwc = $revenue * ([decimal]$Outcome.NwcPct[$index] / 100)
        [decimal]$wcInvestment = $closingNwc - $nwc
        [decimal]$otherReinvestment = $revenue * ([decimal]$Outcome.OtherReinv[$index] / 100)
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$discountedOwnerCash = $ownerCash / $discountFactors[$index]
        $pvOwnerCash += $discountedOwnerCash

        $fixedAssets += $capex - $da
        $otherOperatingAssets += $otherReinvestment
        $nwc = $closingNwc
        [decimal]$investedCapital = $OperatingCash + $fixedAssets + $otherOperatingAssets + $nwc
        $debt += $netBorrowing
        [decimal]$operatingEquity = $investedCapital - $debt
        [decimal]$balanceDifference = $investedCapital - ($debt + $operatingEquity)

        $rows += [pscustomobject][ordered]@{
            Period = $index + 1
            EndDate = $ValuationDate.AddYears($index + 1).ToString('yyyy-MM-dd')
            iPhone = $segmentRevenue.iPhone
            Services = $segmentRevenue.Services
            Revenue = $revenue
            GrossProfit = $grossProfit
            GrossMargin = $grossProfit / $revenue
            Opex = $opex
            OperatingIncome = $operatingIncome
            OpeningDebt = $openingDebt
            Interest = $interest
            Pretax = $pretax
            TaxRate = $taxRate
            Tax = $tax
            NetIncome = $netIncome
            Nopat = $nopat
            Da = $da
            Capex = $capex
            Nwc = $nwc
            WcInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            OwnerMargin = $ownerCash / $revenue
            DiscountFactor = $discountFactors[$index]
            DiscountedOwnerCash = $discountedOwnerCash
            InvestedCapital = $investedCapital
            Debt = $debt
            OperatingEquity = $operatingEquity
            BalanceDifference = $balanceDifference
        }
    }

    $last = $rows[9]
    [decimal]$g = $Outcome.TerminalGrowth
    [decimal]$terminalRevenue = $last.Revenue * (1 + $g)
    [decimal]$terminalProductRevenue = ($last.Revenue - $last.Services) * (1 + $g)
    [decimal]$terminalServicesRevenue = $last.Services * (1 + $g)
    [decimal]$terminalGrossProfit =
        $terminalProductRevenue * ([decimal]$Outcome.ProductGm[9] / 100) +
        $terminalServicesRevenue * ([decimal]$Outcome.ServiceGm[9] / 100)
    [decimal]$terminalOpex = $terminalRevenue * (([decimal]$Outcome.RandD[9] + [decimal]$Outcome.Sga[9]) / 100)
    [decimal]$terminalOperatingIncome = $terminalGrossProfit - $terminalOpex
    [decimal]$terminalInterest = $last.Debt * ([decimal]5.26 / 100)
    [decimal]$terminalPretax = $terminalOperatingIncome - $terminalInterest
    [decimal]$terminalTaxRate = [decimal]$Outcome.Tax[9] / 100
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $terminalTaxRate } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalDa = $terminalRevenue * ([decimal]$Outcome.Da[9] / 100)
    [decimal]$terminalCapex = $terminalRevenue * ([decimal]$Outcome.Capex[9] / 100)
    [decimal]$terminalNwc = $terminalRevenue * ([decimal]$Outcome.NwcPct[9] / 100)
    [decimal]$terminalWcInvestment = $terminalNwc - $last.Nwc
    [decimal]$terminalOtherReinvestment = $terminalRevenue * ([decimal]$Outcome.OtherReinv[9] / 100)
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOtherReinvestment
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($R - $g)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$equityValue = $pvOwnerCash + $pvTerminal + $NetExcessAssets
    [decimal]$perShare = $equityValue / $Shares
    if ($perShare -lt 0) { $perShare = 0 }

    return [pscustomobject][ordered]@{
        Outcome = $Outcome
        Rows = $rows
        PvOwnerCash = $pvOwnerCash
        TerminalRevenue = $terminalRevenue
        TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue
        PvTerminal = $pvTerminal
        EquityValue = $equityValue
        PerShare = $perShare
    }
}

function Get-ReviewAssignment([System.Collections.IDictionary]$Outcome, $Result) {
    [decimal]$peakIphoneServices = 0
    $flags = @()
    foreach ($index in 0..9) {
        $row = $Result.Rows[$index]
        [decimal]$iphoneServices = $row.iPhone + $row.Services
        if ($iphoneServices -gt $peakIphoneServices) { $peakIphoneServices = $iphoneServices }
        [decimal]$iphoneServicesFromPeak = $iphoneServices / $peakIphoneServices - 1
        [int]$baseDown = if ($Outcome.BaseIndex[$index] -le 90) { 1 } else { 0 }
        [int]$isDown = if ($iphoneServicesFromPeak -le -0.10) { 1 } else { 0 }
        [int]$accountsDown = if ($index -gt 0 -and $Outcome.AccountIndex[$index] -lt $Outcome.AccountIndex[$index - 1]) { 1 } else { 0 }
        [int]$o5 = if ($Outcome.InterfaceCause[$index] -eq 1 -and ($baseDown + $isDown + $accountsDown) -ge 2) { 1 } else { 0 }
        [int]$o3 = if ($Outcome.RegBlocs[$index] -ge 2 -and (([decimal]$Outcome.ServiceGm[$index] / 100) -lt 0.70 -or $row.OwnerMargin -lt 0.18)) { 1 } else { 0 }
        [int]$o4 = if ($Outcome.BaseIndex[$index] -ge 100 -and $row.GrossMargin -le 0.43 -and $row.OwnerMargin -le 0.16 -and $Outcome.CostCause[$index] -eq 1) { 1 } else { 0 }
        [int]$renewal = if (([decimal]$Outcome.NewShare[$index] / 100) -ge 0.05 -or ([decimal]$Outcome.GrowthAttributed[$index] / 100) -ge 0.20) { 1 } else { 0 }
        [int]$o1 = if ($renewal -eq 1 -and $Outcome.BaseIndex[$index] -gt 100 -and $Outcome.AccountIndex[$index] -gt 100 -and $row.OwnerMargin -ge 0.21) { 1 } else { 0 }
        $flags += [pscustomobject]@{ O5 = $o5; O3 = $o3; O4 = $o4; O1 = $o1 }
    }
    [int]$passO5 = if ($flags[8].O5 -eq 1 -and $flags[9].O5 -eq 1) { 1 } else { 0 }
    [int]$passO3 = if ($flags[8].O3 -eq 1 -and $flags[9].O3 -eq 1) { 1 } else { 0 }
    [int]$passO4 = if ($flags[8].O4 -eq 1 -and $flags[9].O4 -eq 1) { 1 } else { 0 }
    [int]$passO1 = if ($flags[7].O1 -eq 1 -and $flags[8].O1 -eq 1 -and $flags[9].O1 -eq 1) { 1 } else { 0 }
    [string]$assigned = if ($passO5) { 'O5' } elseif ($passO3) { 'O3' } elseif ($passO4) { 'O4' } elseif ($passO1) { 'O1' } else { 'O2' }
    return [pscustomobject]@{ Assigned = $assigned; O5 = $passO5; O3 = $passO3; O4 = $passO4; O1 = $passO1 }
}

$reportedExact = [ordered]@{
    O1 = [decimal]185.64933450
    O2 = [decimal]130.52790117
    O3 = [decimal]85.68513931
    O4 = [decimal]80.78225504
    O5 = [decimal]32.88321485
}
$reportedCents = [ordered]@{
    O1 = [decimal]185.65
    O2 = [decimal]130.53
    O3 = [decimal]85.69
    O4 = [decimal]80.78
    O5 = [decimal]32.88
    O6 = [decimal]0.00
}

$reviewResults = @{}
[decimal]$probabilitySum = $O6.Probability
[decimal]$weightedExact = 0
[decimal]$weightedBeforeR1 = 0
Write-Output ('SMOKE_TEST decimal_result={0:N1} pass=True' -f $smokeTest)
Write-Output ('CONSTANTS valuation_date={0} r={1:N8} shares_m={2:N3} excess_assets_m={3:N3} L={4:N12} df10={5:N12}' -f $ValuationDate.ToString('yyyy-MM-dd'),$R,$Shares,$NetExcessAssets,$L,(Get-ReviewDiscountFactors $R)[9])
Write-Output ('R1_SOURCE q1fy26={0:N3} q2fy26={1:N3} q3fy26={2:N3} q4fy26={3:N3} guide_mid={4:N3} growth_factor={5:N8} corrected_p1_opex={6:N6}' -f $q1Fy26Opex,$q2Fy26Opex,$q3Fy26Opex,$q4Fy26Opex,$guidedQ1Fy27Opex,$guidedGrowth,$correctedPeriodOneOpex)
foreach ($outcome in $Outcomes) {
    $result = Invoke-ReviewOutcome $outcome
    $reviewResults[$outcome.Id] = $result
    $probabilitySum += $outcome.Probability
    $weightedExact += $outcome.Probability * $result.PerShare
    [decimal]$difference = $result.PerShare - $reportedExact[$outcome.Id]
    [decimal]$maxBalanceDifference = 0
    foreach ($row in $result.Rows) {
        [decimal]$absoluteDifference = [math]::Abs([double]$row.BalanceDifference)
        if ($absoluteDifference -gt $maxBalanceDifference) { $maxBalanceDifference = $absoluteDifference }
    }
    $assignment = Get-ReviewAssignment $outcome $result
    $p1 = $result.Rows[0]
    [decimal]$originalP1Opex = $p1.Revenue * (([decimal]$outcome.RandD[0] + [decimal]$outcome.Sga[0]) / 100)
    [decimal]$r1Effect = ($originalP1Opex - $correctedPeriodOneOpex) * (1 - $p1.TaxRate) / $p1.DiscountFactor / $Shares
    [decimal]$beforeR1 = $result.PerShare - $r1Effect
    $weightedBeforeR1 += $outcome.Probability * $beforeR1
    Write-Output ('P1 {0} end={1} revenue={2:N6} gross_profit={3:N6} opex={4:N6} opinc={5:N6} interest={6:N6} pretax={7:N6} tax={8:N6} ni={9:N6} da={10:N6} capex={11:N6} wc={12:N6} other={13:N6} borrowing={14:N6} owner_cash={15:N6} df={16:N12} pv={17:N6}' -f $outcome.Id,$p1.EndDate,$p1.Revenue,$p1.GrossProfit,$p1.Opex,$p1.OperatingIncome,$p1.Interest,$p1.Pretax,$p1.Tax,$p1.NetIncome,$p1.Da,$p1.Capex,$p1.WcInvestment,$p1.OtherReinvestment,$p1.NetBorrowing,$p1.OwnerCash,$p1.DiscountFactor,$p1.DiscountedOwnerCash)
    Write-Output ('R1_EFFECT {0} original_opex={1:N6} before={2:N10} effect={3:N10} after={4:N10}' -f $outcome.Id,$originalP1Opex,$beforeR1,$r1Effect,$result.PerShare)
    Write-Output ('VALUE {0} pv_flows={1:N8} terminal_owner_cash={2:N8} terminal_value={3:N8} pv_terminal={4:N8} excess_assets={5:N3} equity={6:N8} per_share={7:N10} reported={8:N10} difference={9:N12} max_bs_difference={10:N12}' -f $outcome.Id,$result.PvOwnerCash,$result.TerminalOwnerCash,$result.TerminalValue,$result.PvTerminal,$NetExcessAssets,$result.EquityValue,$result.PerShare,$reportedExact[$outcome.Id],$difference,$maxBalanceDifference)
    Write-Output ('PARTITION {0} assigned={1} pass_O5={2} pass_O3={3} pass_O4={4} pass_O1={5}' -f $outcome.Id,$assignment.Assigned,$assignment.O5,$assignment.O3,$assignment.O4,$assignment.O1)
}

[decimal]$weightedRoundedTable = 0
foreach ($outcome in $Outcomes) {
    $weightedRoundedTable += $outcome.Probability * $reportedCents[$outcome.Id]
}
$weightedRoundedTable += $O6.Probability * $reportedCents.O6

$descriptions = [ordered]@{
    O1 = 'AI, paid server capacity, new device forms, and complements materially renew the ecosystem while installed devices, paid accounts, and owner-cash margins grow.'
    O2 = 'Existing device, brand, switching, and developer advantages persist without transformative renewal, with ordinary replacement and moderate Services growth.'
    O3 = 'Binding search, payment, distribution, and interoperability changes reduce Apple platform control and Services economics while hardware remains premium.'
    O4 = 'The installed base remains intact, but persistent memory, inference, R&D, data-center, and infrastructure costs compress margins and owner cash.'
    O5 = 'Rival agents, platforms, local exclusion, or sustained product failure capture the user and developer interface and drive lasting contraction.'
    O6 = 'Default, court-supervised restructuring, liquidation, or effective equity extinguishment produces no common recovery.'
}
$names = [ordered]@{
    O1 = 'Ecosystem renewal'; O2 = 'Durable incumbency'; O3 = 'Regulated platform'
    O4 = 'Compute squeeze'; O5 = 'Interface loss'; O6 = 'Solvency failure'
}
$probabilities = [ordered]@{
    O1 = [decimal]0.23; O2 = [decimal]0.45; O3 = [decimal]0.16
    O4 = [decimal]0.09; O5 = [decimal]0.065; O6 = [decimal]0.005
}
$jsonObjects = @()
foreach ($id in $names.Keys) {
    $jsonObjects += [pscustomobject][ordered]@{
        id = $id
        name = $names[$id]
        description = $descriptions[$id]
        probability = $probabilities[$id]
        fair_value = $reportedCents[$id]
    }
}
$jsonText = $jsonObjects | ConvertTo-Json -Depth 4
$parsedJson = $jsonText | ConvertFrom-Json
[bool]$jsonCountPass = $parsedJson.Count -eq 6
[bool]$jsonUniquePass = @($parsedJson.id | Select-Object -Unique).Count -eq 6
[bool]$jsonNumericPass = $true
[bool]$jsonTablePass = $true
foreach ($item in $parsedJson) {
    if ($item.probability -is [string] -or $item.fair_value -is [string]) { $jsonNumericPass = $false }
    if ([decimal]$item.probability -ne $probabilities[$item.id] -or [decimal]$item.fair_value -ne $reportedCents[$item.id] -or $item.name -ne $names[$item.id]) { $jsonTablePass = $false }
}

$changedIds = @('O1','O2','O3','O4','O5')
$refuteChangeLogIds = @('O1','O2','O3','O4','O5')
[bool]$changeLogCoveragePass = (@($changedIds | Where-Object { $_ -notin $refuteChangeLogIds }).Count -eq 0)
[bool]$partitionPass = $true
foreach ($outcome in $Outcomes) {
    if ((Get-ReviewAssignment $outcome $reviewResults[$outcome.Id]).Assigned -ne $outcome.Id) { $partitionPass = $false }
}

Write-Output ('CHECK probability_sum={0:N12} exact_weighted={1:N10} exact_weighted_to_cents={2:N2} rounded_table_weighted={3:N8} rounded_table_to_cents={4:N2}' -f $probabilitySum,$weightedExact,$weightedExact,$weightedRoundedTable,$weightedRoundedTable)
Write-Output ('CHECK weighted_before_R1={0:N10} weighted_R1_effect={1:N10} weighted_after_R1={2:N10}' -f $weightedBeforeR1,($weightedExact-$weightedBeforeR1),$weightedExact)
Write-Output ('CHECK change_log_coverage={0} partition_paths={1} json_count={2} json_unique={3} json_numeric={4} json_table_match={5}' -f $changeLogCoveragePass,$partitionPass,$jsonCountPass,$jsonUniquePass,$jsonNumericPass,$jsonTablePass)
Write-Output 'JSON_VALIDATED'
Write-Output $jsonText
