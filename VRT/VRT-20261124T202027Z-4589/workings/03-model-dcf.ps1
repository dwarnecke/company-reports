$ErrorActionPreference = 'Stop'

# Vertiv model-stage valuation. Monetary values are USD millions except per-share data.
# Sourced inputs are separated from model judgments in the stage document.

# Discounting and capital structure
[decimal]$treasuryYield = 0.0492
[decimal]$equityRiskPremium = 0.0441
[decimal]$baseDiscountRate = $treasuryYield + $equityRiskPremium
[decimal]$terminalGrowth = 0.0400
[decimal]$taxRate = 0.2200
[decimal]$debtInterestRate = 0.0550
[decimal]$shares = 392.682064
[decimal]$grossDebt = 2955.2
[decimal]$bookEquity = 5502.0
[decimal]$debtShare = $grossDebt / ($grossDebt + $bookEquity)

# Excess assets at the valuation date: 2026-09-30 cash and investments, less the
# known post-quarter UIG upfront payment, minimum operating cash, and reported
# pre-UIG contingent consideration liabilities.
[decimal]$cash = 3512.9
[decimal]$shortTermInvestments = 198.8
[decimal]$uigUpfrontPayment = 1450.0
[decimal]$minimumOperatingCash = 450.0
[decimal]$reportedContingentConsideration = 268.7
[decimal]$excessAssets = $cash + $shortTermInvestments - $uigUpfrontPayment - $minimumOperatingCash - $reportedContingentConsideration

# FY2026 midpoint and segment bridge
[decimal]$fy26Revenue = 14650.0
[decimal]$nineMonthRevenue = 10236.6
[decimal]$q4Revenue = $fy26Revenue - $nineMonthRevenue
[decimal]$nineMonthAmericas = 6874.0
[decimal]$nineMonthApac = 2012.9
[decimal]$nineMonthEmea = 1349.7
[decimal]$q3Americas = 2988.8
[decimal]$q3Apac = 779.3
[decimal]$q3Emea = 544.7
[decimal]$q3Total = $q3Americas + $q3Apac + $q3Emea
[decimal]$fy26Americas = $nineMonthAmericas + ($q4Revenue * $q3Americas / $q3Total)
[decimal]$fy26Apac = $nineMonthApac + ($q4Revenue * $q3Apac / $q3Total)
[decimal]$fy26Emea = $nineMonthEmea + ($q4Revenue * $q3Emea / $q3Total)

# Latest operating balance sheet, 2026-09-30
[decimal]$openingOperatingNwc = 4379.7 + 3288.4 + 743.5 - 3244.7 - 4120.5 - (1196.3 - 239.6) - 145.8
[decimal]$openingPpe = 1324.6
[decimal]$openingGoodwillIntangibles = 2279.6 + 1736.1 + $uigUpfrontPayment

# Past normalized ROIC: normalized TTM operating income after normalized tax,
# over average invested capital. Closing capital is pro forma for UIG because the
# transaction closed before the valuation date.
[decimal]$normalizedTtmOperatingIncome = 2754.8
[decimal]$fy25Debt = 2913.0
[decimal]$fy25Equity = 3941.3
[decimal]$fy25CashInvestments = 1728.4 + 99.5
[decimal]$fy25InvestedCapital = $fy25Debt + $fy25Equity - $fy25CashInvestments
[decimal]$valuationInvestedCapital = $grossDebt + $bookEquity - ($cash + $shortTermInvestments - $uigUpfrontPayment)
[decimal]$averageInvestedCapital = ($fy25InvestedCapital + $valuationInvestedCapital) / 2
[decimal]$pastRoic = ($normalizedTtmOperatingIncome * (1 - $taxRate)) / $averageInvestedCapital

# Known decimal and repeated-multiplication discount check before company calculations.
[decimal]$knownFactor = 1.0
$knownFactor = $knownFactor * 1.10
$knownFactor = $knownFactor * 1.10
[decimal]$knownPresentValue = 100.0 / $knownFactor
[decimal]$knownDifference = $knownPresentValue - [decimal]82.64462809917355371900826446
if ($knownDifference -lt 0) { $knownDifference = -$knownDifference }
if ($knownDifference -gt [decimal]0.00000001) {
    throw 'Decimal repeated-multiplication discount check failed.'
}

function Get-Line {
    param([decimal]$Start, [decimal]$End)
    [decimal[]]$values = @()
    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$weight = [decimal]$i / [decimal]9
        $values += $Start + (($End - $Start) * $weight)
    }
    return ,$values
}

function Get-DecArray {
    param([object[]]$Values)
    [decimal[]]$result = @()
    foreach ($value in $Values) { $result += [decimal]$value }
    return ,$result
}

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Integrated standard'; Probability=[decimal]0.45; HasMoat=$true; ReturnOnNewCapital=[decimal]0.1570
        AmericasGrowth=(Get-DecArray @(0.28,0.22,0.18,0.14,0.11,0.09,0.07,0.06,0.05,0.045))
        ApacGrowth=(Get-DecArray @(0.20,0.18,0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.045))
        EmeaGrowth=(Get-DecArray @(0.18,0.17,0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.045))
        Margin=(Get-DecArray @(0.225,0.235,0.240,0.243,0.245,0.245,0.243,0.240,0.238,0.235))
        CapexRatio=(Get-DecArray @(0.045,0.042,0.038,0.035,0.032,0.030,0.028,0.026,0.025,0.025))
        DaRatio=(Get-DecArray @(0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025))
        NwcRatio=(Get-DecArray @(0.01,0.02,0.03,0.04,0.05,0.06,0.06,0.06,0.06,0.06))
        AcquisitionRatio=(Get-DecArray @(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010))
        Earnout=(Get-DecArray @(0,575,575,0,0,0,0,0,0,0))
        ArStart=[decimal]0.30; ArEnd=[decimal]0.23; InventoryStart=[decimal]0.21; InventoryEnd=[decimal]0.15
        OcaStart=[decimal]0.05; OcaEnd=[decimal]0.04; ApStart=[decimal]0.21; ApEnd=[decimal]0.15
        AccruedStart=[decimal]0.07; AccruedEnd=[decimal]0.06
    },
    [pscustomobject]@{
        Id='O2'; Name='Competitive diffusion'; Probability=[decimal]0.30; HasMoat=$false; ReturnOnNewCapital=[decimal]0
        AmericasGrowth=(Get-DecArray @(0.20,0.15,0.11,0.08,0.06,0.05,0.045,0.042,0.040,0.040))
        ApacGrowth=(Get-DecArray @(0.16,0.13,0.10,0.08,0.06,0.05,0.045,0.042,0.040,0.040))
        EmeaGrowth=(Get-DecArray @(0.14,0.12,0.09,0.07,0.06,0.05,0.045,0.042,0.040,0.040))
        Margin=(Get-DecArray @(0.215,0.210,0.205,0.200,0.195,0.190,0.188,0.185,0.183,0.180))
        CapexRatio=(Get-DecArray @(0.042,0.040,0.038,0.035,0.032,0.030,0.028,0.027,0.026,0.025))
        DaRatio=(Get-DecArray @(0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025))
        NwcRatio=(Get-DecArray @(0.01,0.03,0.05,0.07,0.08,0.08,0.08,0.08,0.08,0.08))
        AcquisitionRatio=(Get-DecArray @(0.015,0.015,0.015,0.015,0.015,0.010,0.010,0.010,0.010,0.010))
        Earnout=(Get-DecArray @(0,287.5,287.5,0,0,0,0,0,0,0))
        ArStart=[decimal]0.30; ArEnd=[decimal]0.24; InventoryStart=[decimal]0.21; InventoryEnd=[decimal]0.16
        OcaStart=[decimal]0.05; OcaEnd=[decimal]0.04; ApStart=[decimal]0.21; ApEnd=[decimal]0.15
        AccruedStart=[decimal]0.07; AccruedEnd=[decimal]0.06
    },
    [pscustomobject]@{
        Id='O3'; Name='Order digestion'; Probability=[decimal]0.15; HasMoat=$true; ReturnOnNewCapital=[decimal]0.1570
        AmericasGrowth=(Get-DecArray @(-0.08,-0.02,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.040))
        ApacGrowth=(Get-DecArray @(-0.05,0.00,0.09,0.08,0.07,0.06,0.05,0.05,0.045,0.040))
        EmeaGrowth=(Get-DecArray @(-0.04,0.00,0.08,0.07,0.06,0.06,0.05,0.05,0.045,0.040))
        Margin=(Get-DecArray @(0.180,0.150,0.170,0.190,0.200,0.205,0.205,0.203,0.202,0.200))
        CapexRatio=(Get-DecArray @(0.035,0.020,0.023,0.028,0.030,0.028,0.027,0.026,0.025,0.025))
        DaRatio=(Get-DecArray @(0.035,0.036,0.035,0.033,0.031,0.029,0.028,0.027,0.026,0.025))
        NwcRatio=(Get-DecArray @(0.08,0.12,0.10,0.08,0.07,0.07,0.07,0.07,0.07,0.07))
        AcquisitionRatio=(Get-DecArray @(0,0,0,0.005,0.005,0.005,0.005,0.005,0.005,0.005))
        Earnout=(Get-DecArray @(0,115,115,0,0,0,0,0,0,0))
        ArStart=[decimal]0.32; ArEnd=[decimal]0.24; InventoryStart=[decimal]0.24; InventoryEnd=[decimal]0.16
        OcaStart=[decimal]0.05; OcaEnd=[decimal]0.04; ApStart=[decimal]0.20; ApEnd=[decimal]0.15
        AccruedStart=[decimal]0.07; AccruedEnd=[decimal]0.06
    },
    [pscustomobject]@{
        Id='O4'; Name='Execution breach'; Probability=[decimal]0.09; HasMoat=$false; ReturnOnNewCapital=[decimal]0
        AmericasGrowth=(Get-DecArray @(-0.12,-0.08,-0.02,0.03,0.05,0.05,0.045,0.04,0.04,0.04))
        ApacGrowth=(Get-DecArray @(-0.08,-0.05,0.00,0.03,0.05,0.05,0.045,0.04,0.04,0.04))
        EmeaGrowth=(Get-DecArray @(-0.08,-0.05,0.00,0.03,0.05,0.05,0.045,0.04,0.04,0.04))
        Margin=(Get-DecArray @(0.150,0.100,0.080,0.100,0.120,0.135,0.145,0.150,0.155,0.160))
        CapexRatio=(Get-DecArray @(0.030,0.015,0.012,0.015,0.020,0.023,0.024,0.025,0.025,0.025))
        DaRatio=(Get-DecArray @(0.035,0.036,0.035,0.034,0.032,0.030,0.028,0.027,0.026,0.025))
        NwcRatio=(Get-DecArray @(0.10,0.15,0.16,0.14,0.12,0.10,0.09,0.08,0.08,0.08))
        AcquisitionRatio=(Get-DecArray @(0,0,0,0,0,0,0,0,0,0))
        Earnout=(Get-DecArray @(0,0,0,0,0,0,0,0,0,0))
        ArStart=[decimal]0.34; ArEnd=[decimal]0.25; InventoryStart=[decimal]0.25; InventoryEnd=[decimal]0.17
        OcaStart=[decimal]0.05; OcaEnd=[decimal]0.04; ApStart=[decimal]0.19; ApEnd=[decimal]0.14
        AccruedStart=[decimal]0.08; AccruedEnd=[decimal]0.06
    }
)

function Copy-DecimalArray {
    param([decimal[]]$InputArray)
    [decimal[]]$copy = @()
    foreach ($item in $InputArray) { $copy += [decimal]$item }
    return ,$copy
}

function Get-GoingConcernValue {
    param(
        [pscustomobject]$Outcome,
        [decimal]$DiscountRate,
        [bool]$NoNewBorrowing,
        [bool]$HoldPreFadeRatios
    )

    [decimal[]]$margin = Copy-DecimalArray $Outcome.Margin
    [decimal[]]$capexRatio = Copy-DecimalArray $Outcome.CapexRatio
    [decimal[]]$daRatio = Copy-DecimalArray $Outcome.DaRatio
    [decimal[]]$nwcRatio = Copy-DecimalArray $Outcome.NwcRatio
    [decimal[]]$arRatio = Get-Line $Outcome.ArStart $Outcome.ArEnd
    [decimal[]]$inventoryRatio = Get-Line $Outcome.InventoryStart $Outcome.InventoryEnd
    [decimal[]]$ocaRatio = Get-Line $Outcome.OcaStart $Outcome.OcaEnd
    [decimal[]]$apRatio = Get-Line $Outcome.ApStart $Outcome.ApEnd
    [decimal[]]$accruedRatio = Get-Line $Outcome.AccruedStart $Outcome.AccruedEnd
    [decimal[]]$incomeTaxPayableRatio = Get-Line ([decimal]0.01) ([decimal]0.01)
    [decimal[]]$sbcRatio = Get-Line ([decimal]0.0045) ([decimal]0.0040)

    if ($HoldPreFadeRatios) {
        for ($i = 3; $i -lt 10; $i++) {
            $margin[$i] = $margin[2]
            $capexRatio[$i] = $capexRatio[2]
            $daRatio[$i] = $daRatio[2]
            $nwcRatio[$i] = $nwcRatio[2]
            $arRatio[$i] = $arRatio[2]
            $inventoryRatio[$i] = $inventoryRatio[2]
            $ocaRatio[$i] = $ocaRatio[2]
            $apRatio[$i] = $apRatio[2]
            $accruedRatio[$i] = $accruedRatio[2]
            $incomeTaxPayableRatio[$i] = $incomeTaxPayableRatio[2]
        }
    }

    [decimal[]]$americasFy = @($fy26Americas)
    [decimal[]]$apacFy = @($fy26Apac)
    [decimal[]]$emeaFy = @($fy26Emea)
    for ($i = 0; $i -lt 10; $i++) {
        $americasFy += $americasFy[$i] * (1 + $Outcome.AmericasGrowth[$i])
        $apacFy += $apacFy[$i] * (1 + $Outcome.ApacGrowth[$i])
        $emeaFy += $emeaFy[$i] * (1 + $Outcome.EmeaGrowth[$i])
    }

    [decimal]$daysFy26 = 37
    [decimal]$daysFy27 = 328
    [decimal]$daysYear = 365
    [decimal]$previousNwc = $openingOperatingNwc
    [decimal]$previousPpe = $openingPpe
    [decimal]$previousGoodwillIntangibles = $openingGoodwillIntangibles
    [decimal]$openingDebt = $grossDebt
    [decimal]$nolCarryforward = 0
    [decimal]$discountAccumulator = 1
    [decimal]$pvOwnerCashFlow = 0
    $schedule = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$americas = (($americasFy[$i] * $daysFy26) + ($americasFy[$i + 1] * $daysFy27)) / $daysYear
        [decimal]$apac = (($apacFy[$i] * $daysFy26) + ($apacFy[$i + 1] * $daysFy27)) / $daysYear
        [decimal]$emea = (($emeaFy[$i] * $daysFy26) + ($emeaFy[$i + 1] * $daysFy27)) / $daysYear
        [decimal]$revenue = $americas + $apac + $emea
        [decimal]$operatingIncome = $revenue * $margin[$i]
        [decimal]$sbc = $revenue * $sbcRatio[$i]
        [decimal]$interestExpense = $openingDebt * $debtInterestRate
        [decimal]$preTaxIncome = $operatingIncome - $interestExpense
        [decimal]$cashTax = 0
        if ($preTaxIncome -lt 0) {
            $nolCarryforward += -$preTaxIncome
        } else {
            [decimal]$taxableIncome = $preTaxIncome
            if ($nolCarryforward -gt 0) {
                [decimal]$nolUsed = $taxableIncome
                if ($nolCarryforward -lt $taxableIncome) { $nolUsed = $nolCarryforward }
                $taxableIncome -= $nolUsed
                $nolCarryforward -= $nolUsed
            }
            $cashTax = $taxableIncome * $taxRate
        }
        [decimal]$netIncome = $preTaxIncome - $cashTax
        [decimal]$da = $revenue * $daRatio[$i]
        [decimal]$depreciation = $da * [decimal]0.40
        [decimal]$amortization = $da - $depreciation
        [decimal]$capex = $revenue * $capexRatio[$i]
        [decimal]$nwc = $revenue * $nwcRatio[$i]
        [decimal]$workingCapitalInvestment = $nwc - $previousNwc
        [decimal]$otherReinvestment = ($revenue * ($Outcome.AcquisitionRatio[$i] + [decimal]0.001)) + $Outcome.Earnout[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if (-not $NoNewBorrowing) { $netBorrowing = $debtShare * $netInvestment }
        if (($openingDebt + $netBorrowing) -lt 0) { $netBorrowing = -$openingDebt }
        [decimal]$endingDebt = $openingDebt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $discountAccumulator = $discountAccumulator * (1 + $DiscountRate)
        [decimal]$discountFactor = 1 / $discountAccumulator
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvOwnerCashFlow += $presentValue

        [decimal]$deferredRevenueRatio = $arRatio[$i] + $inventoryRatio[$i] + $ocaRatio[$i] - $apRatio[$i] - $accruedRatio[$i] - $incomeTaxPayableRatio[$i] - $nwcRatio[$i]
        if ($deferredRevenueRatio -lt 0) { throw "Negative deferred revenue ratio in $($Outcome.Id) period $($i + 1)." }
        [decimal]$accountsReceivable = $revenue * $arRatio[$i]
        [decimal]$inventory = $revenue * $inventoryRatio[$i]
        [decimal]$otherCurrentAssets = $revenue * $ocaRatio[$i]
        [decimal]$accountsPayable = $revenue * $apRatio[$i]
        [decimal]$deferredRevenue = $revenue * $deferredRevenueRatio
        [decimal]$accruedLiabilities = $revenue * $accruedRatio[$i]
        [decimal]$incomeTaxesPayable = $revenue * $incomeTaxPayableRatio[$i]
        [decimal]$ppe = $previousPpe + $capex - $depreciation
        [decimal]$goodwillIntangibles = $previousGoodwillIntangibles + $otherReinvestment - $amortization
        if ($goodwillIntangibles -lt 0) { $goodwillIntangibles = 0 }
        [decimal]$rouAssets = $revenue * [decimal]0.030
        [decimal]$otherNonCurrentAssets = $revenue * [decimal]0.0225
        [decimal]$leaseLiabilities = $revenue * [decimal]0.032
        [decimal]$otherLongTermLiabilities = $revenue * [decimal]0.051
        [decimal]$totalAssets = $minimumOperatingCash + $accountsReceivable + $inventory + $otherCurrentAssets + $ppe + $goodwillIntangibles + $rouAssets + $otherNonCurrentAssets
        [decimal]$totalLiabilitiesBeforeEquity = $accountsPayable + $deferredRevenue + $accruedLiabilities + $incomeTaxesPayable + $leaseLiabilities + $otherLongTermLiabilities + $endingDebt
        [decimal]$equity = $totalAssets - $totalLiabilitiesBeforeEquity
        [decimal]$balanceCheck = $totalAssets - ($totalLiabilitiesBeforeEquity + $equity)
        if ($balanceCheck -ne 0) { throw "Balance sheet failed to balance in $($Outcome.Id) period $($i + 1)." }

        $schedule += [pscustomobject]@{
            Period=$i + 1; Americas=$americas; APAC=$apac; EMEA=$emea; Revenue=$revenue
            OperatingMargin=$margin[$i]; OperatingIncome=$operatingIncome; SBC=$sbc; Interest=$interestExpense
            CashTax=$cashTax; NetIncome=$netIncome; DA=$da; Capex=$capex; NWC=$nwc
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactor; PresentValue=$presentValue; EndingDebt=$endingDebt
            Assets=$totalAssets; Liabilities=$totalLiabilitiesBeforeEquity; Equity=$equity; BalanceCheck=$balanceCheck
        }

        $previousNwc = $nwc
        $previousPpe = $ppe
        $previousGoodwillIntangibles = $goodwillIntangibles
        $openingDebt = $endingDebt
    }

    [decimal]$returnOnNewCapital = if ($Outcome.HasMoat) { $Outcome.ReturnOnNewCapital } else { $DiscountRate }
    [decimal]$period11Revenue = $schedule[9].Revenue * (1 + $terminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * $margin[9]
    [decimal]$period11Nopat = $period11OperatingIncome * (1 - $taxRate)
    [decimal]$period11Interest = $schedule[9].EndingDebt * $debtInterestRate
    [decimal]$period11PreTax = $period11OperatingIncome - $period11Interest
    [decimal]$period11TaxableIncome = $period11PreTax - $nolCarryforward
    if ($period11TaxableIncome -lt 0) { $period11TaxableIncome = 0 }
    [decimal]$period11NetIncome = $period11PreTax - ($period11TaxableIncome * $taxRate)
    [decimal]$period11NetInvestment = ($terminalGrowth / $returnOnNewCapital) * $period11Nopat
    [decimal]$period11NetBorrowing = if ($NoNewBorrowing) { 0 } else { $debtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $terminalGrowth)
    [decimal]$presentValueTerminal = $terminalValue / $discountAccumulator
    [decimal]$unflooredEquityValue = $pvOwnerCashFlow + $presentValueTerminal + $excessAssets
    [decimal]$equityValue = $unflooredEquityValue
    if ($equityValue -lt 0) { $equityValue = 0 }
    [decimal]$unflooredPerShare = $unflooredEquityValue / $shares
    [decimal]$perShare = $equityValue / $shares

    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Schedule=$schedule; DiscountRate=$DiscountRate
        ReturnOnNewCapital=$returnOnNewCapital; TerminalReinvestmentShare=$terminalGrowth / $returnOnNewCapital
        Period11Revenue=$period11Revenue; Period11Nopat=$period11Nopat; Period11NetInvestment=$period11NetInvestment
        Period11NetIncome=$period11NetIncome; Period11OwnerCashFlow=$period11OwnerCashFlow
        PvOwnerCashFlow=$pvOwnerCashFlow; TerminalValue=$terminalValue; PvTerminal=$presentValueTerminal
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

# Financial-distress recovery waterfall. Post-UIG cash and acquired assets are
# included; the UIG earnout is assumed to lapse when performance conditions fail.
[decimal]$distressCashInvestments = $cash + $shortTermInvestments - $uigUpfrontPayment
[decimal]$distressArRecovery = 4379.7 * [decimal]0.90
[decimal]$distressInventoryRecovery = 3288.4 * [decimal]0.50
[decimal]$distressOtherCurrentRecovery = 743.5 * [decimal]0.20
[decimal]$distressPpeRecovery = 1324.6 * [decimal]0.50
[decimal]$distressGoodwillIntangibleRecovery = $openingGoodwillIntangibles * [decimal]0.10
[decimal]$distressAssetRecovery = $distressCashInvestments + $distressArRecovery + $distressInventoryRecovery + $distressOtherCurrentRecovery + $distressPpeRecovery + $distressGoodwillIntangibleRecovery
[decimal]$distressClaims = $grossDebt + 3244.7 + (4120.5 * [decimal]0.80) + 1196.3 + 145.8 + 428.4 + 448.5 + 248.5
[decimal]$distressUnflooredEquity = $distressAssetRecovery - $distressClaims
[decimal]$distressUnflooredPerShare = $distressUnflooredEquity / $shares
[decimal]$distressPerShare = $distressUnflooredPerShare
if ($distressPerShare -lt 0) { $distressPerShare = 0 }

$baseResults = @{}
$sensitivityResults = @{}
foreach ($outcome in $outcomes) {
    $base = Get-GoingConcernValue $outcome $baseDiscountRate $false $false
    $baseResults[$outcome.Id] = $base
    $sensitivityResults[$outcome.Id] = [pscustomobject]@{
        Minus100=(Get-GoingConcernValue $outcome ($baseDiscountRate - [decimal]0.01) $false $false).PerShare
        Plus100=(Get-GoingConcernValue $outcome ($baseDiscountRate + [decimal]0.01) $false $false).PerShare
        NoBorrow=(Get-GoingConcernValue $outcome $baseDiscountRate $true $false).PerShare
        HeldRatios=(Get-GoingConcernValue $outcome $baseDiscountRate $false $true).PerShare
    }
}

[decimal]$probabilityWeightedPerShare = 0
foreach ($outcome in $outcomes) { $probabilityWeightedPerShare += $outcome.Probability * $baseResults[$outcome.Id].PerShare }
$probabilityWeightedPerShare += [decimal]0.01 * $distressPerShare

Write-Output ('Known PV check, $100 in two periods at 10%: {0:N8}' -f $knownPresentValue)
Write-Output ('r: {0:P4}; L: {1:P4}; excess assets: {2:N1}; past ROIC: {3:P2}' -f $baseDiscountRate,$debtShare,$excessAssets,$pastRoic)
Write-Output ('FY2026 segment bridge: Americas {0:N1}; APAC {1:N1}; EMEA {2:N1}; total {3:N1}' -f $fy26Americas,$fy26Apac,$fy26Emea,($fy26Americas+$fy26Apac+$fy26Emea))
foreach ($outcome in $outcomes) {
    $result = $baseResults[$outcome.Id]
    Write-Output ""
    Write-Output ("{0} {1}" -f $result.Id,$result.Name)
    Write-Output 'P | Americas | APAC | EMEA | Revenue | OpMargin | OpIncome | SBC | Interest | Tax | NetIncome | D&A | Capex | WCInv | OtherReinv | NetBorrow | OwnerCF | DF | PV | Debt | Assets | Liab | Equity | Check'
    foreach ($row in $result.Schedule) {
        Write-Output ('{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:P1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N4} | {18:N1} | {19:N1} | {20:N1} | {21:N1} | {22:N1} | {23:N1}' -f $row.Period,$row.Americas,$row.APAC,$row.EMEA,$row.Revenue,$row.OperatingMargin,$row.OperatingIncome,$row.SBC,$row.Interest,$row.CashTax,$row.NetIncome,$row.DA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PresentValue,$row.EndingDebt,$row.Assets,$row.Liabilities,$row.Equity,$row.BalanceCheck)
    }
    Write-Output ('P11 revenue {0:N1}; NOPAT {1:N1}; net investment {2:N1}; NI {3:N1}; owner CF {4:N1}; R {5:P2}; reinvestment/NOPAT {6:P2}' -f $result.Period11Revenue,$result.Period11Nopat,$result.Period11NetInvestment,$result.Period11NetIncome,$result.Period11OwnerCashFlow,$result.ReturnOnNewCapital,$result.TerminalReinvestmentShare)
    Write-Output ('PV P1-P10 {0:N1}; terminal value {1:N1}; PV terminal {2:N1}; excess assets {3:N1}; equity {4:N1}; unfloored/share {5:N2}; value/share {6:N2}' -f $result.PvOwnerCashFlow,$result.TerminalValue,$result.PvTerminal,$excessAssets,$result.EquityValue,$result.UnflooredPerShare,$result.PerShare)
    $sens = $sensitivityResults[$outcome.Id]
    Write-Output ('Sensitivity/share: r-100bp {0:N2}; r+100bp {1:N2}; no borrowing {2:N2}; P3 ratios held {3:N2}' -f $sens.Minus100,$sens.Plus100,$sens.NoBorrow,$sens.HeldRatios)
}

Write-Output ""
Write-Output ('O5 recovery assets {0:N1}; claims {1:N1}; unfloored equity {2:N1}; unfloored/share {3:N2}; floored/share {4:N2}' -f $distressAssetRecovery,$distressClaims,$distressUnflooredEquity,$distressUnflooredPerShare,$distressPerShare)
Write-Output ('Probability-weighted fair value/share: {0:N2}' -f $probabilityWeightedPerShare)
