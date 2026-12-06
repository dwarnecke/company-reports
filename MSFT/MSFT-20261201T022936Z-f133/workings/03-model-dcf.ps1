$ErrorActionPreference = 'Stop'

function ConvertTo-DecimalSeries([string]$Values) {
    foreach ($value in ($Values -split '\s+' | Where-Object { $_ })) {
        [decimal]::Parse($value, [System.Globalization.CultureInfo]::InvariantCulture)
    }
}

# USD billions and billions of shares. Rates are decimals unless the input says pct.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$shares = [decimal]'7.446194552'
$probabilities = ConvertTo-DecimalSeries '.40 .35 .15 .09 .01'
$preFadePeriod = 4
$taxRates = ConvertTo-DecimalSeries '.20 .20 .205 .21 .21 .21 .21 .21 .21 .21'

# September 2026 Form 10-Q balance sheet and Notes 1, 4, 6, 9, 12 and 14.
$liquid = [decimal]'64.509'
$minCash = [decimal]15
$equityInvestments = [decimal]'37.808'
$equityMethodPool = [decimal]'12.4'
$currentRestricted = [decimal]4
$noncurrentRestricted = [decimal]'8.6'
$supplierReceivables = [decimal]'35.7'
$accountsReceivable = [decimal]'62.084'
$inventory = [decimal]'1.835'
$otherCurrentAssets = [decimal]'57.709'
$accountsPayable = [decimal]'42.625'
$ppePayable = [decimal]'26.5'
$compensationPayable = [decimal]'10.156'
$ordinaryCurrentTax = [decimal]'1.447'
$deferredRevenue = [decimal]'66.866' + [decimal]'2.697'
$otherCurrentLiabilities = [decimal]'26.483'
$operatingLeaseCurrent = [decimal]'5.758'
$operatingLeaseLiability = [decimal]'27.477'
$operatingLeaseAssets = [decimal]'30.178'
$dividendPayable = [decimal]'7.279'
$financeLeaseCurrent = [decimal]'5.005'
$financeLeaseLong = [decimal]'65.968'
$financialDebt = [decimal]'35.481'
$financialDebtFace = [decimal]'41.269'
$taxClaim = [decimal]'29.235'
$bookEquity = [decimal]'470.509'
$netPpe = [decimal]'346.844'
$netIntangibles = [decimal]'17.751'
$goodwill = [decimal]'119.646'
$otherLongAssets = [decimal]'41.039'
$otherLongLiabilities = [decimal]'69.011'
$deferredTax = [decimal]'3.174'
$totalFiledLiabilities = [decimal]'308.894'
$totalFiledAssets = [decimal]'779.403'
$notCommencedLeasePayments = [decimal]'364.6'

# October prospectus cover and underwriting expenses, November 4 8-K.
$newDebtFace = [decimal]25
$proceedsBeforeExpenses = [decimal]'24.911915'
$offeringExpenses = [decimal]'0.0347'
$newDebtBook = [decimal]'24.877'
$newAnnualCouponBeforeSofr = [decimal]'1.29305'
$floatingPrincipal = [decimal]2
$illustrativeSofr = [decimal]'.041'

# OpenAI, March 2026 financing, and Microsoft's September equity-method disclosures.
$privateRound = [decimal]852
$asConvertedInterest = [decimal]'.24'
$privateDispositionTax = [decimal]'.21'
$remainingOpenAICommitment = [decimal]1
$normalPrivateValueFraction = [decimal]'.50'
$resetPrivateValueFraction = [decimal]'.15'

# September Segment Recast 8-K Exhibit 99.1. Order Azure, M365 Cloud,
# other Agents (licensing, industry and support), Search, Xbox and Windows OEM/Devices.
$fy26Q2 = ConvertTo-DecimalSeries '24.129 24.466 15.846 6.393 5.958 4.481'
$fy26Q3 = ConvertTo-DecimalSeries '26.008 25.418 16.012 6.065 5.341 4.042'
$fy26Q4 = ConvertTo-DecimalSeries '29.417 26.721 18.438 6.435 4.983 4.013'
$fy27Q1 = ConvertTo-DecimalSeries '33.165 27.778 15.852 6.554 5.379 3.551'
$septemberTrailingRevenue = [decimal]'346.445'

# December 2026 guidance midpoint, with judgmental within-segment and expense splits.
$q2Agents = [decimal]'80.40'
$q2Devices = [decimal]'16.15'
$q2AzureGrowth = [decimal]'.495'
$q2M365Growth = [decimal]'.185'
$q2SearchGrowth = [decimal]'.11'
$q2WindowsGrowth = [decimal]'-.35'
$q2Cogs = [decimal]'32.80'
$q2DeviceGm = [decimal]'.61'
$q2Rd = [decimal]'10.00'
$q2Selling = [decimal]'6.30'
$q2Admin = [decimal]'2.25'
$q2Capex = [decimal]52
$q2Da = [decimal]'12.5'
$q2NewFinanceLeases = [decimal]10
$q2FinancePrincipal = [decimal]1
$q2CoreWorkingCapitalInvestment = [decimal]'6.25'
$q2SupplierInvestment = [decimal]4
$stubTwoThirds = [decimal]2 / [decimal]3
$stubBuybacks = [decimal]'1.95'
$stubOldQuarterInterest = [decimal]'.870'
$stubNewInterestDays = [decimal]26
$cashRatio = [decimal]'.042'
$coreAssetRatio = [decimal]'.25'
$sbcMemoRatio = [decimal]'.035' # Already included in gross and operating expenses.
$deviceGrossMargins = ConvertTo-DecimalSeries '.614 .612 .610 .609 .609 .609 .608 .608 .608'
$leaseRatios = ConvertTo-DecimalSeries '.09 .10 .11 .12 .12 .115 .11 .105 .10 .10'
$searchGrowth = ConvertTo-DecimalSeries '.085 .075 .065 .060 .055 .050 .045 .040 .035'
$xboxGrowth = ConvertTo-DecimalSeries '.04 .05 .045 .04 .04 .036 .034 .032 .03'
$windowsGrowth = ConvertTo-DecimalSeries '.045 .04 .035 .032 .03 .03 .028 .028 .026'

# Quarterly YoY judgment path for FY27 Q3/Q4 and FY28 Q1/Q2, then annual P2-P10.
# Expense and reinvestment paths are ratios to segment revenue or total revenue.
$scenarios = [ordered]@{
    A = @{
        Name = 'Platform Capture'; G = [decimal]'.035'; R = [decimal]'.14'; PrivateFraction = $normalPrivateValueFraction
        Quarter = @('50 18 3 11 3 -25', '48 19 4 11 2 -15', '41 19 6 10 3 4', '38 18 6 9 4 10')
        Azure = '.29 .23 .18 .14 .11 .085 .065 .050 .040'
        M365 = '.16 .14 .12 .105 .090 .075 .060 .048 .038'
        Other = '.055 .050 .050 .048 .047 .045 .043 .040 .036'
        EarlyCosts = '.674 .615 .102 .063 .022 .56 .145'
        AgentsGm = '.671 .680 .690 .702 .711 .714 .713 .711 .709'
        Rd = '.109 .110 .108 .104 .101 .099 .097 .097 .097'
        Sell = '.062 .060 .059 .058 .057 .056 .056 .056 .056'
        Admin = '.022 .022 .021 .020 .019 .019 .019 .019 .019'
        Capex = '.50 .42 .35 .30 .28 .274 .270 .266'
        Da = '.195 .220 .222 .207 .192 .180 .170 .165 .160'
        Wc = '-.014 -.017 -.019 -.020 -.021 -.021 -.022 -.022 -.022 -.022'
        Supplier = '.165 .172 .160 .140 .115 .095 .080 .070 .065 .060'
        Interest = '.041 .044 .047 .049 .050 .051 .052 .053 .054 .054'
    }
    B = @{
        Name = 'Competitive Compute'; G = [decimal]'.030'; R = [decimal]'.12'; PrivateFraction = $normalPrivateValueFraction
        Quarter = @('46 17 2 11 3 -25', '43 16 3 11 2 -15', '35 15 3 10 3 4', '30 14 4 9 4 10')
        Azure = '.215 .17 .13 .105 .085 .069 .055 .044 .035'
        M365 = '.115 .10 .085 .070 .060 .050 .043 .037 .033'
        Other = '.038 .036 .035 .034 .032 .031 .031 .030 .030'
        EarlyCosts = '.663 .613 .105 .065 .022 .55 .145'
        AgentsGm = '.651 .647 .648 .650 .653 .655 .656 .656 .656'
        Rd = '.108 .108 .107 .105 .103 .101 .100 .100 .100'
        Sell = '.065 .065 .065 .065 .064 .064 .064 .064 .064'
        Admin = '.022 .023 .023 .022 .022 .022 .022 .022 .022'
        Capex = '.47 .39 .34 .30 .28 .265 .252 .242'
        Da = '.195 .215 .216 .202 .190 .178 .166 .157 .150'
        Wc = '-.010 -.011 -.012 -.012 -.012 -.012 -.012 -.012 -.012 -.012'
        Supplier = '.165 .172 .158 .136 .115 .100 .086 .075 .068 .065'
        Interest = '.041 .044 .047 .049 .051 .053 .054 .054 .054 .054'
    }
    C = @{
        Name = 'Contract Reset'; G = [decimal]'.025'; R = [decimal]'.12'; PrivateFraction = $resetPrivateValueFraction
        Quarter = @('32 17 1 11 3 -25', '23 16 2 11 2 -15', '15 15 3 10 3 4', '8 14 3 9 4 10')
        Azure = '.025 .07 .13 .115 .090 .070 .054 .041 .032'
        M365 = '.115 .10 .090 .080 .070 .059 .049 .039 .030'
        Other = '.025 .025 .032 .035 .035 .034 .032 .030 .028'
        EarlyCosts = '.641 .613 .107 .065 .024 .52 .145'
        AgentsGm = '.593 .605 .630 .650 .660 .665 .670 .672 .672'
        Rd = '.112 .111 .106 .103 .100 .098 .097 .097 .097'
        Sell = '.070 .070 .067 .064 .062 .061 .060 .060 .060'
        Admin = '.027 .027 .025 .023 .022 .022 .021 .021 .021'
        Capex = '.365 .295 .285 .267 .25 .239 .228 .222'
        Da = '.205 .214 .209 .193 .176 .165 .154 .147 .140'
        Wc = '.010 .028 .026 .016 .006 .000 -.005 -.008 -.009 -.010'
        Supplier = '.180 .190 .175 .150 .129 .112 .098 .090 .084 .080'
        Interest = '.041 .049 .055 .059 .059 .058 .057 .056 .056 .056'
    }
    D = @{
        Name = 'Workflow Unbundling'; G = [decimal]'.0225'; R = [decimal]'.11'; PrivateFraction = $normalPrivateValueFraction
        Quarter = @('46 17 0 11 3 -25', '42 16 -1 11 2 -15', '35 14 -2 10 3 4', '29 11 -3 9 4 10')
        Azure = '.20 .15 .12 .090 .075 .062 .050 .041 .033'
        M365 = '.045 .015 -.015 -.025 -.005 .012 .022 .027 .026'
        Other = '-.035 -.040 -.045 -.035 -.016 .000 .012 .020 .023'
        EarlyCosts = '.662 .613 .106 .067 .023 .53 .145'
        AgentsGm = '.648 .629 .610 .600 .595 .598 .603 .608 .610'
        Rd = '.110 .115 .119 .119 .116 .112 .109 .108 .107'
        Sell = '.070 .074 .077 .078 .077 .075 .073 .072 .072'
        Admin = '.025 .028 .031 .032 .031 .030 .029 .028 .027'
        Capex = '.465 .38 .32 .277 .253 .230 .215 .202'
        Da = '.195 .214 .213 .193 .175 .159 .146 .137 .130'
        Wc = '-.009 -.003 .006 .013 .017 .018 .018 .018 .018 .018'
        Supplier = '.160 .160 .147 .125 .104 .088 .075 .068 .063 .060'
        Interest = '.041 .045 .049 .052 .054 .055 .056 .056 .056 .056'
    }
}

# E liquidation assumptions at end of P4. Estimate dollars directly for an
# operating software asset sale, with the separate P&E recoveries outside it.
$distressPeriod = 4
$distressCash = [decimal]15
$distressCoreArRecovery = [decimal]'.60'
$distressSupplierRecovery = [decimal]'.25'
$distressInventoryRecovery = [decimal]'.20'
$distressInvestmentRecovery = [decimal]'.25'
$distressPpeRecovery = [decimal]'.25'
$distressSoftwareRecovery = [decimal]105
$distressDeferredPerformanceRecovery = [decimal]'.40'
$distressOtherUncommencedLeaseClaim = [decimal]'.12'
$distressAdministration = [decimal]8

function Get-Total([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Assert-Close([decimal]$Left, [decimal]$Right, [string]$Check) {
    if ([math]::Abs([decimal]($Left - $Right)) -gt [decimal]'.000001') { throw "$Check failed ($Left vs $Right)." }
}

$check = [decimal]1
foreach ($i in 1..2) { $check *= [decimal]'1.10' }
Assert-Close ([decimal]121 / $check) ([decimal]100) 'Decimal discount test'
$r = $treasury + $erp
Assert-Close $totalFiledAssets ($totalFiledLiabilities + $bookEquity) 'Filed balance sheet'

$openingCoreAssets = $accountsReceivable + $inventory + $otherCurrentAssets - $supplierReceivables
$openingCoreLiabilities = $accountsPayable - $ppePayable + $compensationPayable + $ordinaryCurrentTax +
    $deferredRevenue + $otherCurrentLiabilities - $dividendPayable - $operatingLeaseCurrent - $financeLeaseCurrent
$openingWc = $minCash + $openingCoreAssets - $openingCoreLiabilities
$openingSupplier = $supplierReceivables + $currentRestricted + $noncurrentRestricted
$openingPlant = $netPpe + $netIntangibles - $ppePayable
$leaseNet = $operatingLeaseAssets - $operatingLeaseLiability
$otherAssets = $goodwill + $otherLongAssets
$otherLiabilities = $otherLongLiabilities - $financeLeaseLong + $deferredTax
$openingDebt = $financialDebt + $financeLeaseCurrent + $financeLeaseLong
$openingOperatingCapital = $openingWc + $openingSupplier + $openingPlant + $leaseNet + $otherAssets - $otherLiabilities
$reportedExcessCash = $liquid - $currentRestricted - $minCash
$reportedExcessInvestments = $equityInvestments - $noncurrentRestricted
Assert-Close $openingOperatingCapital ($bookEquity + $openingDebt - $reportedExcessCash - $reportedExcessInvestments + $taxClaim + $dividendPayable) 'Opening capital'
$l = $openingDebt / $openingOperatingCapital

$fy27Q2Azure = $fy26Q2[0] * (1 + $q2AzureGrowth)
$fy27Q2M365 = $fy26Q2[1] * (1 + $q2M365Growth)
$fy27Q2Search = $fy26Q2[3] * (1 + $q2SearchGrowth)
$fy27Q2Windows = $fy26Q2[5] * (1 + $q2WindowsGrowth)
$fy27Q2 = @($fy27Q2Azure, $fy27Q2M365, ($q2Agents - $fy27Q2Azure - $fy27Q2M365),
    $fy27Q2Search, ($q2Devices - $fy27Q2Search - $fy27Q2Windows), $fy27Q2Windows)
$q2Revenue = Get-Total $fy27Q2
$q2GrossProfit = $q2Revenue - $q2Cogs
$q2DeviceGp = $q2Devices * $q2DeviceGm
$q2AgentsGp = $q2GrossProfit - $q2DeviceGp
$q2Ebit = $q2GrossProfit - $q2Rd - $q2Selling - $q2Admin
$novTrailingRevenue = $septemberTrailingRevenue + ($q2Revenue - (Get-Total $fy26Q2)) * $stubTwoThirds

$stubInterest = $stubOldQuarterInterest * $stubTwoThirds + ($newAnnualCouponBeforeSofr + $floatingPrincipal * $illustrativeSofr) * $stubNewInterestDays / [decimal]365
$stubIncome = ($q2Ebit * $stubTwoThirds - $stubInterest) * (1 - $taxRates[0])
$stubInvestment = ($q2Capex - $q2Da + $q2CoreWorkingCapitalInvestment + $q2SupplierInvestment) * $stubTwoThirds
$stubLeaseFunding = ($q2NewFinanceLeases - $q2FinancePrincipal) * $stubTwoThirds
$stubEnterpriseCash = $stubIncome - $stubInvestment + $stubLeaseFunding - $stubBuybacks
$updatedDebt = $openingDebt + $newDebtBook + $stubLeaseFunding
$updatedWc = $openingWc + $q2CoreWorkingCapitalInvestment * $stubTwoThirds
$updatedSupplier = $openingSupplier + $q2SupplierInvestment * $stubTwoThirds
$updatedPlant = $openingPlant + ($q2Capex - $q2Da) * $stubTwoThirds
$updatedOperatingCapital = $openingOperatingCapital + $stubInvestment
$updatedOperatingEquity = $updatedOperatingCapital - $updatedDebt
$liquidExcess = $reportedExcessCash + $proceedsBeforeExpenses - $offeringExpenses + $stubEnterpriseCash
$sharedExcess = $liquidExcess + $reportedExcessInvestments - $equityMethodPool - $taxClaim - $dividendPayable - $remainingOpenAICommitment
Assert-Close $updatedOperatingCapital ($updatedPlant + $updatedWc + $updatedSupplier + $leaseNet + $otherAssets - $otherLiabilities) 'November operating asset bridge'

function Get-PrivateValue([decimal]$Fraction) {
    $grossValue = $privateRound * $asConvertedInterest * $Fraction
    $taxableGain = [math]::Max([decimal]0, [decimal]($grossValue - $equityMethodPool))
    return ($grossValue - $taxableGain * $privateDispositionTax)
}

function Get-RevenueGroup([decimal[]]$Groups) {
    return [pscustomobject]@{
        Agents = $Groups[0] + $Groups[1] + $Groups[2]
        Devices = $Groups[3] + $Groups[4] + $Groups[5]
        Total = Get-Total $Groups
    }
}

function Get-FirstPeriod($Scenario) {
    $baseQuarters = @($fy26Q3, $fy26Q4, $fy27Q1, $fy27Q2)
    $revenue = [decimal[]]::new(6)
    for ($j = 0; $j -lt 6; $j++) { $revenue[$j] = $fy27Q2[$j] * (1 - $stubTwoThirds) }
    $laterQuarterAgents = [decimal]0
    $laterQuarterDevices = [decimal]0
    $quarters = foreach ($q in 0..3) {
        $growth = ConvertTo-DecimalSeries $Scenario.Quarter[$q]
        $current = foreach ($j in 0..5) { $baseQuarters[$q][$j] * (1 + $growth[$j] / [decimal]100) }
        $totals = Get-RevenueGroup $current
        $weight = [decimal]1
        if ($q -eq 3) { $weight = $stubTwoThirds }
        for ($j = 0; $j -lt 6; $j++) { $revenue[$j] += $current[$j] * $weight }
        $laterQuarterAgents += $totals.Agents * $weight
        $laterQuarterDevices += $totals.Devices * $weight
        [pscustomobject]@{ Agents = $totals.Agents; Devices = $totals.Devices; Total = $totals.Total }
    }
    $remainingQ2 = 1 - $stubTwoThirds
    $laterRevenue = $laterQuarterAgents + $laterQuarterDevices
    $earlyCosts = ConvertTo-DecimalSeries $Scenario.EarlyCosts
    [pscustomobject]@{
        Groups = $revenue; Quarters = $quarters
        AgentsGp = $q2AgentsGp * $remainingQ2 + $laterQuarterAgents * $earlyCosts[0]
        DevicesGp = $q2DeviceGp * $remainingQ2 + $laterQuarterDevices * $earlyCosts[1]
        Rd = $q2Rd * $remainingQ2 + $laterRevenue * $earlyCosts[2]
        Selling = $q2Selling * $remainingQ2 + $laterRevenue * $earlyCosts[3]
        Admin = $q2Admin * $remainingQ2 + $laterRevenue * $earlyCosts[4]
        Capex = $q2Capex * $remainingQ2 + $laterRevenue * $earlyCosts[5]
        Da = $q2Da * $remainingQ2 + $laterRevenue * $earlyCosts[6]
    }
}

function Get-ScenarioValue($Scenario, [decimal]$DiscountRate, [bool]$NoBorrowing, [bool]$FreezeRatios) {
    $growth = @((ConvertTo-DecimalSeries $Scenario.Azure), (ConvertTo-DecimalSeries $Scenario.M365),
        (ConvertTo-DecimalSeries $Scenario.Other), $searchGrowth, $xboxGrowth, $windowsGrowth)
    $agentsGm = ConvertTo-DecimalSeries $Scenario.AgentsGm
    $rd = ConvertTo-DecimalSeries $Scenario.Rd
    $sell = ConvertTo-DecimalSeries $Scenario.Sell
    $admin = ConvertTo-DecimalSeries $Scenario.Admin
    $capex = ConvertTo-DecimalSeries $Scenario.Capex
    $da = ConvertTo-DecimalSeries $Scenario.Da
    $wc = ConvertTo-DecimalSeries $Scenario.Wc
    $supplier = ConvertTo-DecimalSeries $Scenario.Supplier
    $interestRate = ConvertTo-DecimalSeries $Scenario.Interest
    $first = Get-FirstPeriod $Scenario
    $groups = $first.Groups
    $debt = $updatedDebt
    $returnedCash = [decimal]0
    $priorWc = $updatedWc
    $priorSupplier = $updatedSupplier
    $priorRevenue = $novTrailingRevenue
    $plant = $updatedPlant
    $operatingEquity = $updatedOperatingEquity
    $factor = [decimal]1
    $debtShare = $l
    if ($NoBorrowing) { $debtShare = [decimal]0 }
    $g = $Scenario.G
    $returnOnNewCapital = $Scenario.R
    if ($g -ge $DiscountRate) { throw 'Perpetuity growth must be below the discount rate.' }

    $rows = foreach ($i in 0..9) {
        $period = $i + 1
        if ($i -gt 0) {
            $groups = foreach ($j in 0..5) { $groups[$j] * (1 + $growth[$j][$i - 1]) }
        }
        $revenue = Get-RevenueGroup $groups
        $tax = $taxRates[$i]
        $wcRatio = $wc[$i]
        if ($i -eq 0) {
            $agentsGp = $first.AgentsGp
            $devicesGp = $first.DevicesGp
            $rdCost = $first.Rd
            $sellCost = $first.Selling
            $adminCost = $first.Admin
            $periodCapexRatio = $first.Capex / $revenue.Total
            $periodDaRatio = $first.Da / $revenue.Total
        } else {
            $agentsGp = $revenue.Agents * $agentsGm[$i - 1]
            $devicesGp = $revenue.Devices * $deviceGrossMargins[$i - 1]
            $rdCost = $rd[$i - 1] * $revenue.Total
            $sellCost = $sell[$i - 1] * $revenue.Total
            $adminCost = $admin[$i - 1] * $revenue.Total
            $periodDaRatio = $da[$i - 1]
            $periodCapexRatio = $capex[$i - 1]
        }
        $ebit = $agentsGp + $devicesGp - $rdCost - $sellCost - $adminCost
        $margin = $ebit / $revenue.Total
        if ($i -eq 9) {
            $periodCapexRatio = $periodDaRatio + $g / $returnOnNewCapital * $margin * (1 - $tax) -
                ($wcRatio + $supplier[$i]) * $g / (1 + $g)
        }
        if ($period -eq $preFadePeriod) {
            $heldMargin = $margin
            $heldCapex = $periodCapexRatio
            $heldDa = $periodDaRatio
            $heldWc = $wcRatio
        }
        if ($FreezeRatios -and $period -gt $preFadePeriod) {
            $margin = $heldMargin
            $ebit = $margin * $revenue.Total
            $periodCapexRatio = $heldCapex
            $periodDaRatio = $heldDa
            $wcRatio = $heldWc
        }

        $periodCapex = $periodCapexRatio * $revenue.Total
        $periodDa = $periodDaRatio * $revenue.Total
        $netWc = $revenue.Total * $wcRatio
        $supplierAsset = $revenue.Total * $supplier[$i]
        $wcInvestment = $netWc - $priorWc
        $otherInvestment = $supplierAsset - $priorSupplier
        $investment = $periodCapex - $periodDa + $wcInvestment + $otherInvestment
        $netBorrowing = $debtShare * $investment
        $financingCost = $debt * $interestRate[$i]
        $incomeTax = ($ebit - $financingCost) * $tax
        $income = $ebit - $financingCost - $incomeTax
        $ownerCf = $income - $investment + $netBorrowing
        $factor *= (1 + $DiscountRate)
        $returnedCash += $ownerCf / $factor

        $opCash = $cashRatio * $revenue.Total
        $coreAssets = $coreAssetRatio * $revenue.Total
        $coreLiabilities = $opCash + $coreAssets - $netWc
        $operatingLease = $leaseRatios[$i] * $revenue.Total
        $leaseAsset = $operatingLease + $leaseNet
        $plant += $periodCapex - $periodDa
        $debt += $netBorrowing
        $operatingEquity += $income - $ownerCf
        $operatingAssets = $opCash + $coreAssets + $supplierAsset + $plant + $leaseAsset + $otherAssets
        $operatingLiabilities = $coreLiabilities + $operatingLease + $otherLiabilities
        Assert-Close $operatingAssets ($operatingLiabilities + $debt + $operatingEquity) "Balance sheet P$period $($Scenario.Name)"
        [pscustomobject]@{
            Period = $period; Date = $valuationDate.AddYears($period); Revenue = $revenue.Total
            Growth = $revenue.Total / $priorRevenue - 1; AgentsRevenue = $revenue.Agents; DevicesRevenue = $revenue.Devices
            Azure = $groups[0]; M365 = $groups[1]; OtherAgents = $groups[2]; Search = $groups[3]; Xbox = $groups[4]; Windows = $groups[5]
            AgentsGp = $agentsGp; DevicesGp = $devicesGp; RAndD = $rdCost; Selling = $sellCost; Admin = $adminCost
            EBIT = $ebit; Margin = $margin; Interest = $financingCost; Tax = $incomeTax; Income = $income
            SbcInCosts = $revenue.Total * $sbcMemoRatio
            Da = $periodDa; Capex = $periodCapex; WcInvestment = $wcInvestment; OtherInvestment = $otherInvestment
            NetInvestment = $investment; Borrowing = $netBorrowing; OwnerCf = $ownerCf
            Cash = $opCash; CoreAssets = $coreAssets; Supplier = $supplierAsset; Plant = $plant; LeaseAsset = $leaseAsset
            CoreLiabilities = $coreLiabilities; OperatingLease = $operatingLease; Debt = $debt; Equity = $operatingEquity
            TotalAssets = $operatingAssets; TotalLiabilitiesEquity = $operatingLiabilities + $debt + $operatingEquity
            Nwc = $netWc; DiscountedCf = $ownerCf / $factor
        }
        $priorWc = $netWc
        $priorSupplier = $supplierAsset
        $priorRevenue = $revenue.Total
    }

    $terminalRevenue = $priorRevenue * (1 + $g)
    $terminalEbit = $terminalRevenue * $margin
    $terminalNopat = $terminalEbit * (1 - $tax)
    $terminalInterest = $debt * $interestRate[9]
    $terminalIncome = ($terminalEbit - $terminalInterest) * (1 - $tax)
    $ratioInvestment = $terminalRevenue * ($periodCapexRatio - $periodDaRatio) +
        $terminalRevenue * ($wcRatio + $supplier[9]) - $priorWc - $priorSupplier
    $terminalInvestment = ($g / $returnOnNewCapital) * $terminalNopat
    if ($FreezeRatios) {
        $terminalInvestment = $ratioInvestment
        $returnOnNewCapital = $g * $terminalNopat / $terminalInvestment
    } else {
        Assert-Close $ratioInvestment $terminalInvestment 'Terminal reinvestment continuity'
    }
    $terminalBorrowing = $terminalInvestment * $debtShare
    $terminalCf = $terminalIncome - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalCf / ($DiscountRate - $g)
    $terminalPv = $terminalValue / $factor
    $excess = $sharedExcess + (Get-PrivateValue $Scenario.PrivateFraction)
    $unfloored = ($returnedCash + $terminalPv + $excess) / $shares
    [pscustomobject]@{
        Rows = $rows; Quarters = $first.Quarters; ExplicitPv = $returnedCash; TerminalPv = $terminalPv
        Excess = $excess; R = $returnOnNewCapital; G = $g; TerminalRevenue = $terminalRevenue; TerminalEbit = $terminalEbit
        Nopat = $terminalNopat; TerminalIncome = $terminalIncome; TerminalInterest = $terminalInterest
        TerminalInvestment = $terminalInvestment; TerminalBorrowing = $terminalBorrowing; TerminalCf = $terminalCf
        TerminalValue = $terminalValue; Unfloored = $unfloored; Floored = [math]::Max([decimal]0, $unfloored)
        CapexRatio = $periodCapexRatio; DaRatio = $periodDaRatio; WcRatio = $wcRatio; Margin = $margin
        HeldMargin = $heldMargin; HeldCapex = $heldCapex; HeldDa = $heldDa; HeldWc = $heldWc
    }
}

function Get-DistressValue([decimal]$DiscountRate) {
    $recoverableAssets = $distressCash + $accountsReceivable * $distressCoreArRecovery +
        $openingSupplier * $distressSupplierRecovery + $inventory * $distressInventoryRecovery +
        $reportedExcessInvestments * $distressInvestmentRecovery + $netPpe * $distressPpeRecovery + $distressSoftwareRecovery
    $creditorClaims = $totalFiledLiabilities - $financialDebt - $deferredRevenue + $financialDebtFace + $newDebtFace +
        $deferredRevenue * $distressDeferredPerformanceRecovery + $notCommencedLeasePayments * $distressOtherUncommencedLeaseClaim + $distressAdministration
    $discount = [decimal]1
    for ($p = 1; $p -le $distressPeriod; $p++) { $discount *= (1 + $DiscountRate) }
    $unfloored = ($recoverableAssets - $creditorClaims) / $discount / $shares
    return [pscustomobject]@{ Assets = $recoverableAssets; Claims = $creditorClaims; Unfloored = $unfloored; Floored = [math]::Max([decimal]0, $unfloored) }
}

function Write-MarkdownRow($Cells) {
    $formatted = foreach ($cell in $Cells) {
        if ($cell -is [decimal]) { $cell.ToString('0.00', [System.Globalization.CultureInfo]::InvariantCulture) }
        else { [string]$cell }
    }
    Write-Output ('| ' + ($formatted -join ' | ') + ' |')
}

Write-Output "Decimal check passed. r=$r L=$l shares=$shares."
[pscustomobject][ordered]@{
    FiledOperatingCapital = $openingOperatingCapital; FiledFinancingDebt = $openingDebt
    OpeningWc = $openingWc; OpeningSupplier = $openingSupplier; OpeningPlant = $openingPlant
    FixedOtherAssets = $otherAssets; FixedOtherLiabilities = $otherLiabilities
    ReportedExcessCash = $reportedExcessCash; NetProceeds = $proceedsBeforeExpenses - $offeringExpenses
    StubIncome = $stubIncome; StubInvestment = $stubInvestment; StubInterest = $stubInterest
    StubLeaseFunding = $stubLeaseFunding; StubCashChangeAfterBuybacks = $stubEnterpriseCash
    NovemberDebt = $updatedDebt; NovemberCapital = $updatedOperatingCapital; NovemberEquity = $updatedOperatingEquity
    NovemberWc = $updatedWc; NovemberSupplier = $updatedSupplier; NovemberPlant = $updatedPlant
    ExcessLiquid = $liquidExcess; SharedExcess = $sharedExcess
    PrivateA_B_D = Get-PrivateValue $normalPrivateValueFraction; PrivateC = Get-PrivateValue $resetPrivateValueFraction
    HistoricalNovemberTrailingRevenueEstimate = $novTrailingRevenue
} | Format-List | Out-String -Width 130 | Write-Output
Write-Output 'FY27 Q2 product groups'; Write-MarkdownRow $fy27Q2

$weightedValue = [decimal]0
$pIndex = 0
foreach ($id in $scenarios.Keys) {
    $model = Get-ScenarioValue $scenarios[$id] $r $false $false
    $lower = Get-ScenarioValue $scenarios[$id] ($r - [decimal]'.01') $false $false
    $higher = Get-ScenarioValue $scenarios[$id] ($r + [decimal]'.01') $false $false
    $unlevered = Get-ScenarioValue $scenarios[$id] $r $true $false
    $held = Get-ScenarioValue $scenarios[$id] $r $false $true
    Write-Output "## $id $($scenarios[$id].Name)"
    Write-Output '| Quarter bridge (full-quarter estimates) | Agents | Devices | Total |'
    $bridgeLabels = 'FY27 Q3', 'FY27 Q4', 'FY28 Q1', 'FY28 Q2'
    for ($i = 0; $i -lt $bridgeLabels.Count; $i++) {
        $q = $model.Quarters[$i]
        Write-MarkdownRow @($bridgeLabels[$i], $q.Agents, $q.Devices, $q.Total)
    }
    Write-Output '| P | Azure | M365c | Other A | Ads | Xbox | Windows | Agents | Devices | Total | Growth % | Agents GP | Devices GP | R&D | Sales | G&A | EBIT | EBIT % | Int. | Tax | Net income | SBC in costs |'
    foreach ($row in $model.Rows) {
        Write-MarkdownRow @($row.Period, $row.Azure, $row.M365, $row.OtherAgents, $row.Search, $row.Xbox, $row.Windows,
            $row.AgentsRevenue, $row.DevicesRevenue, $row.Revenue, (100 * $row.Growth), $row.AgentsGp, $row.DevicesGp,
            $row.RAndD, $row.Selling, $row.Admin, $row.EBIT, (100 * $row.Margin), $row.Interest, $row.Tax, $row.Income, $row.SbcInCosts)
    }
    Write-Output '| P | D&A | Capex | WC investment | Other investment | Net investment | Borrowing | Owner CF | PV owner CF |'
    foreach ($row in $model.Rows) {
        Write-MarkdownRow @($row.Period, $row.Da, $row.Capex, $row.WcInvestment, $row.OtherInvestment,
            $row.NetInvestment, $row.Borrowing, $row.OwnerCf, $row.DiscountedCf)
    }
    Write-Output '| P | Min cash | Core assets | Supplier | Plant | Op lease ROU | Total op assets | Core liabilities | Op lease liab | Debt | Op equity | Total liab + equity |'
    foreach ($row in $model.Rows) {
        Write-MarkdownRow @($row.Period, $row.Cash, $row.CoreAssets, $row.Supplier, $row.Plant, $row.LeaseAsset, $row.TotalAssets,
            $row.CoreLiabilities, $row.OperatingLease, $row.Debt, $row.Equity, $row.TotalLiabilitiesEquity)
    }
    Write-Output '| Terminal revenue | EBIT | NOPAT | Interest | net income | Net investment | Borrowing | Owner CF | Terminal value | PV explicit | PV terminal | Excess | Unfloored per share | Floored per share |'
    Write-MarkdownRow @($model.TerminalRevenue, $model.TerminalEbit, $model.Nopat, $model.TerminalInterest, $model.TerminalIncome, $model.TerminalInvestment,
        $model.TerminalBorrowing, $model.TerminalCf, $model.TerminalValue, $model.ExplicitPv, $model.TerminalPv, $model.Excess, $model.Unfloored, $model.Floored)
    Write-Output '| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Hold P4 ratios | Held margin % | Held capex % | Held DA % | Held WC % | Implied held R % | P10 capex % | P10 DA % | P10 WC % | P11 reinvested NOPAT % |'
    Write-MarkdownRow @($id, $lower.Floored, $higher.Floored, $unlevered.Floored, $held.Floored, (100 * $model.HeldMargin),
        (100 * $model.HeldCapex), (100 * $model.HeldDa), (100 * $model.HeldWc), (100 * $held.R),
        (100 * $model.CapexRatio), (100 * $model.DaRatio), (100 * $model.WcRatio), (100 * $model.G / $model.R))
    $weightedValue += $model.Floored * $probabilities[$pIndex]
    $pIndex++
}
$distress = Get-DistressValue $r
$distressLower = Get-DistressValue ($r - [decimal]'.01')
$distressHigher = Get-DistressValue ($r + [decimal]'.01')
Write-Output '| E assets | E claims | Unfloored | Floored | Minus 100 bp floored | Plus 100 bp floored |'
Write-MarkdownRow @($distress.Assets, $distress.Claims, $distress.Unfloored, $distress.Floored, $distressLower.Floored, $distressHigher.Floored)
$weightedValue += $distress.Floored * $probabilities[$pIndex]
Assert-Close (Get-Total $probabilities) ([decimal]1) 'Outcome probabilities'
Write-Output 'Probability-weighted value per share'; Write-MarkdownRow @($weightedValue)
