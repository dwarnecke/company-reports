$ErrorActionPreference = 'Stop'

# Load the recorded outcome drivers only.  The review rebuild below does not read
# any model, refute, or compare output schedules.
. .\build_model.ps1 | Out-Null

$reviewRate = [decimal]0.0918
$reviewGrowth = [decimal]0.025
$reviewTax = [decimal]0.26
$reviewInterest = [decimal]496.3
$reviewShares = [decimal]1701.970085
$reviewNonDeductibleAmortization = [decimal]0.95
$reviewIntegrationPretax = [decimal]120
$reviewIntegrationAfterTax = $reviewIntegrationPretax * ([decimal]1 - $reviewTax)

# Acquisition PPA cohorts retained after Refute.
$beaconCustomer = [decimal]3900.6 / [decimal]10
$beaconTrade = [decimal]230 / [decimal]3
$kodiakCustomer = [decimal]800 / [decimal]10
$kodiakTrade = [decimal]70 / [decimal]5
$topBuildCustomer = [decimal]6100 / [decimal]10
$topBuildTrade = [decimal]230 / [decimal]5
$allCustomers = $beaconCustomer + $kodiakCustomer + $topBuildCustomer
$reviewAmortization = @(
    ($allCustomers + $beaconTrade + $kodiakTrade + $topBuildTrade),
    ($allCustomers + ($beaconTrade * [decimal]0.5) + $kodiakTrade + $topBuildTrade),
    ($allCustomers + $kodiakTrade + $topBuildTrade),
    ($allCustomers + $kodiakTrade + $topBuildTrade),
    ($allCustomers + ($kodiakTrade * [decimal]154 / [decimal]365) + ($topBuildTrade * [decimal]245 / [decimal]365)),
    $allCustomers, $allCustomers, $allCustomers,
    ($kodiakCustomer + $topBuildCustomer + ($beaconCustomer * [decimal]182 / [decimal]365)),
    (($kodiakCustomer * [decimal]155 / [decimal]366) + ($topBuildCustomer * [decimal]246 / [decimal]366))
)

function Get-ReviewDiscountFactor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    if ($period -gt 0) {
        1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    }
    return $factor
}

function Invoke-ReviewOutcome($cfg) {
    $segments = @{
        Roof = [decimal]$startSegments.Roof
        Lbm = [decimal]$startSegments.Lbm
        Install = [decimal]$startSegments.Install
        Specialty = [decimal]$startSegments.Specialty
    }
    $priorRevenue = $segments.Roof + $segments.Lbm + $segments.Install + $segments.Specialty
    $priorNwc = [decimal]$startNwc
    $priorPpe = [decimal]$startPpe
    $priorOtherAssets = [decimal]$startOtherAssets
    $rows = @()

    0..9 | ForEach-Object {
        $index = $_
        $newSegments = @{}
        $newAcquiredRevenue = [decimal]0
        foreach ($segment in @('Roof','Lbm','Install','Specialty')) {
            $oldRevenue = [decimal]$segments[$segment]
            $driver = $cfg.Drivers[$segment][$index]
            $newAcquiredRevenue = $newAcquiredRevenue + ($oldRevenue * $driver.Acq)
            $newSegments[$segment] = $oldRevenue * ([decimal]1 + $driver.Price + $driver.Volume + $driver.Acq)
        }
        $segments = $newSegments
        $revenue = [decimal]0
        foreach ($segment in @('Roof','Lbm','Install','Specialty')) {
            $revenue = $revenue + [decimal]$segments[$segment]
        }

        $ebitda = $revenue * $cfg.EbitdaMargin[$index]
        $sbc = $revenue * $cfg.SbcRatio[$index]
        $depreciation = $revenue * [decimal]0.0125
        $amortization = $reviewAmortization[$index]
        $da = $depreciation + $amortization
        $integrationPretax = [decimal]0
        if ($index -eq 0) { $integrationPretax = $reviewIntegrationPretax }
        $ebitBeforeIntegration = $ebitda - $sbc - $da
        $ebit = $ebitBeforeIntegration - $integrationPretax
        $taxBase = $ebit + ($amortization * $reviewNonDeductibleAmortization) - $reviewInterest
        $cashTax = [decimal]0
        if ($taxBase -gt 0) { $cashTax = $taxBase * $reviewTax }
        $netIncome = $ebit - $reviewInterest - $cashTax
        $capex = $revenue * $cfg.CapexRatio[$index]
        $nwc = $revenue * $cfg.NwcRatio[$index]
        $workingCapitalInvestment = $nwc - $priorNwc
        $otherReinvestment = ($newAcquiredRevenue * $cfg.AcquisitionSalesMultiple) + ($revenue * $cfg.RemediationRatio[$index])
        $ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment
        $netPpe = $priorPpe + $capex - $depreciation
        $otherAssets = $priorOtherAssets + $otherReinvestment - $amortization - $cfg.Impairment[$index]
        if ($otherAssets -lt 0) { $otherAssets = [decimal]0 }
        $investedCapital = $nwc + $netPpe + $otherAssets + $minimumCash
        $discountFactor = Get-ReviewDiscountFactor $reviewRate ($index + 1)

        $rows += [pscustomobject]@{
            ID = $cfg.ID
            Period = $index + 1
            End = $periodEnds[$index]
            Revenue = $revenue
            Growth = ($revenue / $priorRevenue) - [decimal]1
            EBITDA = $ebitda
            EbitdaMargin = $cfg.EbitdaMargin[$index]
            SBC = $sbc
            Depreciation = $depreciation
            Amortization = $amortization
            DA = $da
            IntegrationPretax = $integrationPretax
            EBITBeforeIntegration = $ebitBeforeIntegration
            EBIT = $ebit
            Interest = $reviewInterest
            TaxBase = $taxBase
            Tax = $cashTax
            NetIncome = $netIncome
            Capex = $capex
            NWC = $nwc
            WCInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            OwnerCash = $ownerCash
            OwnerMargin = $ownerCash / $revenue
            NetPPE = $netPpe
            OtherAssets = $otherAssets
            InvestedCapital = $investedCapital
            DiscountFactor = $discountFactor
            PV = $ownerCash / $discountFactor
        }

        $priorRevenue = $revenue
        $priorNwc = $nwc
        $priorPpe = $netPpe
        $priorOtherAssets = $otherAssets
    }

    $explicitPv = [decimal]0
    foreach ($row in $rows) { $explicitPv = $explicitPv + $row.PV }
    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $reviewGrowth)
    $terminalEbitda = $terminalRevenue * $cfg.EbitdaMargin[9]
    $terminalSbc = $terminalRevenue * $cfg.SbcRatio[9]
    $terminalDepreciation = $terminalRevenue * [decimal]0.0125
    $terminalAmortization = [decimal]0
    $terminalEbit = $terminalEbitda - $terminalSbc - $terminalDepreciation
    $terminalTaxBase = $terminalEbit - $reviewInterest
    $terminalTax = [decimal]0
    if ($terminalTaxBase -gt 0) { $terminalTax = $terminalTaxBase * $reviewTax }
    $terminalNetIncome = $terminalEbit - $reviewInterest - $terminalTax
    $terminalNopat = $terminalEbit * ([decimal]1 - $reviewTax)
    $terminalReinvestment = $terminalNopat * $reviewGrowth / $reviewRate
    $terminalOperatingTax = $terminalEbit * $reviewTax
    $terminalPreInterestOwnerCash = $terminalEbit - $terminalOperatingTax - $terminalReinvestment
    $terminalAfterTaxInterest = $reviewInterest * ([decimal]1 - $reviewTax)
    $terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
    $terminalValue = ($terminalPreInterestOwnerCash / ($reviewRate - $reviewGrowth)) - ($terminalAfterTaxInterest / $reviewRate)
    $terminalPv = $terminalValue / (Get-ReviewDiscountFactor $reviewRate 10)
    $equity = $explicitPv + $terminalPv
    if ($equity -lt 0) { $equity = [decimal]0 }

    $terminal = [pscustomobject]@{
        ID = $cfg.ID
        Revenue = $terminalRevenue
        EBITDA = $terminalEbitda
        SBC = $terminalSbc
        Depreciation = $terminalDepreciation
        Amortization = $terminalAmortization
        EBIT = $terminalEbit
        Interest = $reviewInterest
        TaxBase = $terminalTaxBase
        Tax = $terminalTax
        NetIncome = $terminalNetIncome
        NOPAT = $terminalNopat
        NetReinvestment = $terminalReinvestment
        OwnerCash = $terminalOwnerCash
        PreInterestOwnerCash = $terminalPreInterestOwnerCash
        AfterTaxInterest = $terminalAfterTaxInterest
        TerminalValue = $terminalValue
        PVTerminal = $terminalPv
    }

    return [pscustomobject]@{
        ID = $cfg.ID
        Name = $cfg.Name
        Probability = [decimal]$cfg.Probability
        Rows = $rows
        Terminal = $terminal
        PVExplicit = $explicitPv
        PVTerminal = $terminalPv
        Equity = $equity
        PerShare = $equity / $reviewShares
    }
}

$changedResults = @((Invoke-ReviewOutcome $o1), (Invoke-ReviewOutcome $o2))
$changedResults | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -Path '.\review_changed_schedule.csv'
$changedResults | ForEach-Object { $_.Terminal } | Export-Csv -NoTypeInformation -Path '.\review_changed_terminal.csv'

$priorCompare = @{
    # Parse long decimals from strings so PowerShell never routes them through
    # a binary floating-point literal before the decimal cast.
    O1 = [decimal]'13.002263294427929638954010282'
    O2 = [decimal]'6.9817623264160414803809023450'
}
$reviewValues = @()
foreach ($result in $changedResults) {
    $reviewValues += [pscustomobject]@{
        ID = $result.ID
        Name = $result.Name
        Probability = $result.Probability
        PVExplicit = $result.PVExplicit
        PVTerminal = $result.PVTerminal
        Equity = $result.Equity
        RecomputedPerShare = $result.PerShare
        EarlierPerShare = $priorCompare[$result.ID]
        Difference = $result.PerShare - $priorCompare[$result.ID]
    }
}
$reviewValues | Export-Csv -NoTypeInformation -Path '.\review_values.csv'

$finalO1 = ($reviewValues | Where-Object { $_.ID -eq 'O1' }).RecomputedPerShare
$finalO2 = ($reviewValues | Where-Object { $_.ID -eq 'O2' }).RecomputedPerShare
$finalO3 = [decimal]'1.8794316564697351447281023116'
$finalO4 = [decimal]0
$probabilityTotal = [decimal]0.25 + [decimal]0.45 + [decimal]0.23 + [decimal]0.07
$weightedExact = ([decimal]0.25 * $finalO1) + ([decimal]0.45 * $finalO2) + ([decimal]0.23 * $finalO3) + ([decimal]0.07 * $finalO4)
$weightedRoundedTable = ([decimal]0.25 * [decimal]13.00) + ([decimal]0.45 * [decimal]6.98) + ([decimal]0.23 * [decimal]1.88) + ([decimal]0.07 * [decimal]0.00)
$integrationPv = $reviewIntegrationAfterTax / (Get-ReviewDiscountFactor $reviewRate 1)
$integrationPerShareEffect = -$integrationPv / $reviewShares
$weightedIntegrationEffect = ([decimal]0.25 + [decimal]0.45) * $integrationPerShareEffect

$checks = [pscustomobject]@{
    KnownTenDivFour = ([decimal]10 / [decimal]4)
    IntegrationPretax = $reviewIntegrationPretax
    IntegrationAfterTax = $reviewIntegrationAfterTax
    IntegrationPV = $integrationPv
    IntegrationPerShareEffectO1O2 = $integrationPerShareEffect
    WeightedIntegrationEffect = $weightedIntegrationEffect
    ProbabilityTotal = $probabilityTotal
    ProbabilityWithinOneEminusNine = ([decimal]1 - $probabilityTotal -lt [decimal]0.000000001)
    WeightedExact = $weightedExact
    WeightedFromRoundedTable = $weightedRoundedTable
    O1P4Margin = ($changedResults[0].Rows[3].OwnerMargin)
    O1P5Margin = ($changedResults[0].Rows[4].OwnerMargin)
    O1P6Margin = ($changedResults[0].Rows[5].OwnerMargin)
    O1P7Margin = ($changedResults[0].Rows[6].OwnerMargin)
    O1P8Margin = ($changedResults[0].Rows[7].OwnerMargin)
    O1P9Margin = ($changedResults[0].Rows[8].OwnerMargin)
    O1P10Margin = ($changedResults[0].Rows[9].OwnerMargin)
    O2P4Margin = ($changedResults[1].Rows[3].OwnerMargin)
    O2P5Margin = ($changedResults[1].Rows[4].OwnerMargin)
}
$checks | Export-Csv -NoTypeInformation -Path '.\review_checks.csv'

"KNOWN TEST: 10/4=$($checks.KnownTenDivFour)"
foreach ($value in $reviewValues) {
    "REVIEW $($value.ID): explicit=$($value.PVExplicit); terminal=$($value.PVTerminal); per-share=$($value.RecomputedPerShare); earlier=$($value.EarlierPerShare); difference=$($value.Difference)"
}
"INTEGRATION: pretax=$reviewIntegrationPretax; after-tax=$reviewIntegrationAfterTax; PV=$integrationPv; effect/share=$integrationPerShareEffect; weighted effect=$weightedIntegrationEffect"
"CHECKS: probability=$probabilityTotal; weighted exact=$weightedExact; rounded-table weighted=$weightedRoundedTable"
"PARTITION MARGINS: O1 P4-P10=$($checks.O1P4Margin),$($checks.O1P5Margin),$($checks.O1P6Margin),$($checks.O1P7Margin),$($checks.O1P8Margin),$($checks.O1P9Margin),$($checks.O1P10Margin); O2 P4-P5=$($checks.O2P4Margin),$($checks.O2P5Margin)"
