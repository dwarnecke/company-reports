$ErrorActionPreference = 'Stop'

# Independent refute-stage recomputation for Alphabet (GOOGL).
# Currency and share amounts are USD millions and millions, respectively.
# Rates are decimals. The model-stage script is dot-sourced only to load its
# disclosed constants and scenario driver arrays; none of its valuation
# functions or schedule rows are used by the recomputation below.

if (([decimal]1 / [decimal]4) -ne [decimal]'0.25') {
    throw 'Decimal arithmetic self-test failed.'
}

$capturedModelOutput = . .\03-model-dcf.ps1

# Filing inputs independently checked in the refute stage.
$TtmInputs = [ordered]@{
    Revenue = @([decimal]'402836', [decimal]'357269', [decimal]'289007')
    NetIncomeCommon = @([decimal]'132170', [decimal]'200855', [decimal]'97715')
    OperatingIncome = @([decimal]'129039', [decimal]'121042', [decimal]'93105')
    KnownMinimumDandA = @([decimal]'21511', [decimal]'22875', [decimal]'15471')
    Capex = @([decimal]'91447', [decimal]'131953', [decimal]'63596')
    Cfo = @([decimal]'164713', [decimal]'127149', [decimal]'112311')
    SbcExpense = @([decimal]'24953', [decimal]'23338', [decimal]'17882')
    WorkingCapitalInvestment = @([decimal]'-3844', [decimal]'35132', [decimal]'797')
    OtherReinvestment = @([decimal]'1592', [decimal]'34103', [decimal]'1425')
    DebtProceeds = @([decimal]'64564', [decimal]'85222', [decimal]'38002')
    DebtRepayments = @([decimal]'32427', [decimal]'8879', [decimal]'26094')
}

function Get-Ttm([decimal[]]$Values) {
    return $Values[0] + $Values[1] - $Values[2]
}

$Ttm = [ordered]@{}
foreach ($line in $TtmInputs.Keys) {
    $Ttm[$line] = Get-Ttm $TtmInputs[$line]
}
$Ttm.NetBorrowing = $Ttm.DebtProceeds - $Ttm.DebtRepayments
$Ttm.MechanicalOwnerCash = $Ttm.NetIncomeCommon + $Ttm.KnownMinimumDandA - $Ttm.Capex - $Ttm.WorkingCapitalInvestment - $Ttm.OtherReinvestment + $Ttm.NetBorrowing

# Recheck rate and probability total from stated inputs.
$AuditRate = [decimal]'0.0486' + [decimal]'0.0441'
$ProbabilityTotal = [decimal]0
foreach ($key in $definitions.Keys) { $ProbabilityTotal += $definitions[$key].Probability }
$ProbabilityTotal += [decimal]'.005'

# The original operating balance sheet included a non-operating payable for
# unsettled investment trades. Investments are separately valued, so the
# corresponding $3,886 liability is removed from operating invested capital.
$BrokerPayable = [decimal]'3886'
$OriginalInvestedCapital = [decimal]'441933'
$CorrectedInvestedCapital = $OriginalInvestedCapital + $BrokerPayable
$OriginalLeverage = [decimal]'126118' / $OriginalInvestedCapital
$CorrectedLeverage = [decimal]'126118' / $CorrectedInvestedCapital
$OriginalExcessAssets = [decimal]'295128'
$CorrectedExcessAssets = $OriginalExcessAssets - $BrokerPayable
$NoncontrollingInterests = [decimal]'6900'

function Get-AuditDiscountFactors([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    $factors = @()
    1..$Periods | ForEach-Object {
        $factor = $factor * ([decimal]1 + $Rate)
        $factors += ([decimal]1 / $factor)
    }
    return $factors
}

function Get-AuditP1Revenue([decimal]$RunRate, [decimal]$SequentialGrowth, [decimal]$NextYearGrowth) {
    $q4Rate = $RunRate * ([decimal]1 + $SequentialGrowth)
    $nextYearRate = $q4Rate * ([decimal]1 + $NextYearGrowth)
    return (($q4Rate * [decimal]52) + ($nextYearRate * [decimal]313)) / [decimal]365
}

function Invoke-AuditScenario {
    param(
        [hashtable]$Definition,
        [decimal]$Rate,
        [decimal]$Leverage,
        [decimal]$StartingInvestedCapital,
        [bool]$ZeroNetBorrowing,
        [bool]$HoldPreFade,
        [decimal]$ExcessAssetAmount,
        [decimal]$NciClaim
    )

    $searchGrowth = @($Definition.SearchGrowth)
    $otherServicesGrowth = @($Definition.OtherServicesGrowth)
    $cloudGrowth = @($Definition.CloudGrowth)
    $otherBetsGrowth = @($Definition.OtherBetsGrowth)
    $servicesMargin = @($Definition.ServicesMargin)
    $cloudMargin = @($Definition.CloudMargin)
    $otherBetsMargin = @($Definition.OtherBetsMargin)
    $corporateCostRatio = @($Definition.CorporateCostRatio)
    $capexRatio = @($Definition.CapexRatio)
    $dandaRatio = @($Definition.DandARatio)
    $workingCapitalRatio = @($Definition.WorkingCapitalRatio)
    $otherReinvestmentRatio = @($Definition.OtherReinvestmentRatio)

    if ($HoldPreFade) {
        6..9 | ForEach-Object {
            $i = $_
            $searchGrowth[$i] = $searchGrowth[5]
            $otherServicesGrowth[$i] = $otherServicesGrowth[5]
            $cloudGrowth[$i] = $cloudGrowth[5]
            $otherBetsGrowth[$i] = $otherBetsGrowth[5]
            $servicesMargin[$i] = $servicesMargin[5]
            $cloudMargin[$i] = $cloudMargin[5]
            $otherBetsMargin[$i] = $otherBetsMargin[5]
            $corporateCostRatio[$i] = $corporateCostRatio[5]
            $capexRatio[$i] = $capexRatio[5]
            $dandaRatio[$i] = $dandaRatio[5]
            $workingCapitalRatio[$i] = $workingCapitalRatio[5]
            $otherReinvestmentRatio[$i] = $otherReinvestmentRatio[5]
        }
    }

    $search = @(Get-AuditP1Revenue ([decimal]'63350' * 4) $Definition.Q4Sequential[0] $searchGrowth[0])
    $otherServices = @(Get-AuditP1Revenue (([decimal]'96302' - [decimal]'63350') * 4) $Definition.Q4Sequential[1] $otherServicesGrowth[0])
    $cloud = @(Get-AuditP1Revenue ([decimal]'30709' * 4) $Definition.Q4Sequential[2] $cloudGrowth[0])
    $otherBets = @(Get-AuditP1Revenue ([decimal]'372' * 4) $Definition.Q4Sequential[3] $otherBetsGrowth[0])

    1..9 | ForEach-Object {
        $i = $_
        $search += $search[$i - 1] * ([decimal]1 + $searchGrowth[$i])
        $otherServices += $otherServices[$i - 1] * ([decimal]1 + $otherServicesGrowth[$i])
        $cloud += $cloud[$i - 1] * ([decimal]1 + $cloudGrowth[$i])
        $otherBets += $otherBets[$i - 1] * ([decimal]1 + $otherBetsGrowth[$i])
    }

    $discountFactors = Get-AuditDiscountFactors $Rate 10
    $interestRates = @([decimal]'.040',[decimal]'.042',[decimal]'.044',[decimal]'.046',[decimal]'.048',[decimal]'.050',[decimal]'.050',[decimal]'.050',[decimal]'.050',[decimal]'.050')
    $taxRates = @([decimal]'.19',[decimal]'.19',[decimal]'.20',[decimal]'.20',[decimal]'.20',[decimal]'.21',[decimal]'.21',[decimal]'.21',[decimal]'.21',[decimal]'.21')
    $inflationRates = @([decimal]'.024',[decimal]'.022',[decimal]'.021',[decimal]'.020',[decimal]'.020',[decimal]'.020',[decimal]'.020',[decimal]'.020',[decimal]'.020',[decimal]'.020')
    $preferredDividends = @([decimal]'1203.125',[decimal]'1203.125',[decimal]'601.5625',[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

    $openingDebt = [decimal]'126118'
    $openingInvestedCapital = $StartingInvestedCapital
    $inflationIndex = [decimal]1
    $pvExplicit = [decimal]0
    $rows = @()

    0..9 | ForEach-Object {
        $i = $_
        $servicesRevenue = $search[$i] + $otherServices[$i]
        $revenue = $servicesRevenue + $cloud[$i] + $otherBets[$i]
        $operatingIncome = ($servicesRevenue * $servicesMargin[$i]) + ($cloud[$i] * $cloudMargin[$i]) + ($otherBets[$i] * $otherBetsMargin[$i]) - ($revenue * $corporateCostRatio[$i])
        $interest = $openingDebt * $interestRates[$i]
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRates[$i] } else { [decimal]0 }
        $netIncomeCommon = $pretax - $tax - $preferredDividends[$i]
        $danda = $revenue * $dandaRatio[$i]
        $capex = $revenue * $capexRatio[$i]
        $workingCapital = $revenue * $workingCapitalRatio[$i]
        $otherReinvestment = $revenue * $otherReinvestmentRatio[$i]
        $netInvestment = $capex - $danda + $workingCapital + $otherReinvestment
        $netBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $Leverage * $netInvestment }
        $ownerCash = $netIncomeCommon + $danda - $capex - $workingCapital - $otherReinvestment + $netBorrowing
        $closingDebt = $openingDebt + $netBorrowing
        $closingInvestedCapital = $openingInvestedCapital + $netInvestment
        $closingOperatingEquity = $closingInvestedCapital - $closingDebt
        $inflationIndex = $inflationIndex * ([decimal]1 + $inflationRates[$i])
        $pvExplicit += $ownerCash * $discountFactors[$i]
        $rows += [pscustomobject][ordered]@{
            Period = $i + 1
            Search = $search[$i]
            OtherServices = $otherServices[$i]
            Cloud = $cloud[$i]
            OtherBets = $otherBets[$i]
            Revenue = $revenue
            OperatingIncome = $operatingIncome
            Interest = $interest
            NetIncomeCommon = $netIncomeCommon
            DandA = $danda
            Capex = $capex
            WorkingCapital = $workingCapital
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            PolicyNetBorrowing = $Leverage * $netInvestment
            OwnerCash = $ownerCash
            OwnerCashMargin = $ownerCash / $revenue
            OpeningDebt = $openingDebt
            ClosingDebt = $closingDebt
            ClosingInvestedCapital = $closingInvestedCapital
            ClosingOperatingEquity = $closingOperatingEquity
            BalanceCheck = $closingInvestedCapital - $closingDebt - $closingOperatingEquity
            InflationIndex = $inflationIndex
        }
        $openingDebt = $closingDebt
        $openingInvestedCapital = $closingInvestedCapital
    }

    $g = $Definition.TerminalGrowth
    $terminalRevenue = $rows[9].Revenue * ([decimal]1 + $g)
    $terminalSearch = $rows[9].Search * ([decimal]1 + $g)
    $terminalOtherServices = $rows[9].OtherServices * ([decimal]1 + $g)
    $terminalCloud = $rows[9].Cloud * ([decimal]1 + $g)
    $terminalOtherBets = $rows[9].OtherBets * ([decimal]1 + $g)
    $terminalOi = (($terminalSearch + $terminalOtherServices) * $servicesMargin[9]) + ($terminalCloud * $cloudMargin[9]) + ($terminalOtherBets * $otherBetsMargin[9]) - ($terminalRevenue * $corporateCostRatio[9])
    $terminalInterest = $rows[9].ClosingDebt * $interestRates[9]
    $terminalPretax = $terminalOi - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRates[9] } else { [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDandA = $terminalRevenue * $dandaRatio[9]
    $terminalCapex = $terminalRevenue * $capexRatio[9]
    $terminalWorkingCapital = $terminalRevenue * $workingCapitalRatio[9]
    $terminalOther = $terminalRevenue * $otherReinvestmentRatio[9]
    $terminalNetInvestment = $terminalCapex - $terminalDandA + $terminalWorkingCapital + $terminalOther
    $terminalNetBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $Leverage * $terminalNetInvestment }
    $terminalOwnerCash = $terminalNetIncome + $terminalDandA - $terminalCapex - $terminalWorkingCapital - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($Rate - $g)
    $pvTerminal = $terminalValue * $discountFactors[9]
    $terminalNopat = $terminalOi * ([decimal]1 - $taxRates[9])
    $p10Nopat = $rows[9].OperatingIncome * ([decimal]1 - $taxRates[9])
    $terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
    $terminalRonicFromRate = $g / $terminalReinvestmentRate
    $terminalRonicFromBalance = ($terminalNopat - $p10Nopat) / $terminalNetInvestment
    $unfloored = $pvExplicit + $pvTerminal + $ExcessAssetAmount - $NciClaim
    $equityValue = if ($unfloored -gt 0) { $unfloored } else { [decimal]0 }

    $searchRealCagr = [decimal]([math]::Pow([double](($rows[9].Search / $rows[9].InflationIndex) / ($rows[6].Search / $rows[6].InflationIndex)), (1.0 / 3.0)) - 1.0)
    $cloudRealCagr = [decimal]([math]::Pow([double](($rows[9].Cloud / $rows[9].InflationIndex) / ($rows[6].Cloud / $rows[6].InflationIndex)), (1.0 / 3.0)) - 1.0)
    $averageServicesMargin = ($servicesMargin[7] + $servicesMargin[8] + $servicesMargin[9]) / [decimal]3
    $averageCloudMargin = ($cloudMargin[7] + $cloudMargin[8] + $cloudMargin[9]) / [decimal]3
    $averageOwnerCashMargin = ($rows[7].OwnerCashMargin + $rows[8].OwnerCashMargin + $rows[9].OwnerCashMargin) / [decimal]3
    $averageNetBorrowingRatio = (($rows[7].PolicyNetBorrowing / $rows[7].Revenue) + ($rows[8].PolicyNetBorrowing / $rows[8].Revenue) + ($rows[9].PolicyNetBorrowing / $rows[9].Revenue)) / [decimal]3
    $searchPass = ($searchRealCagr -ge 0) -and ($averageServicesMargin -ge [decimal]'.30')
    $capitalPass = ($cloudRealCagr -ge [decimal]'.10') -and ($averageCloudMargin -ge [decimal]'.20') -and ($averageOwnerCashMargin -ge [decimal]'.12') -and ($averageNetBorrowingRatio -le [decimal]'.02')

    $maxBalanceError = [decimal]0
    foreach ($row in $rows) {
        $absolute = if ($row.BalanceCheck -lt 0) { -$row.BalanceCheck } else { $row.BalanceCheck }
        if ($absolute -gt $maxBalanceError) { $maxBalanceError = $absolute }
    }

    return [pscustomobject][ordered]@{
        ID = $Definition.ID
        Probability = $Definition.Probability
        PerShare = $equityValue / [decimal]'12460.458'
        UnflooredPerShare = $unfloored / [decimal]'12460.458'
        PvExplicit = $pvExplicit
        PvTerminal = $pvTerminal
        SearchRealCagr = $searchRealCagr
        CloudRealCagr = $cloudRealCagr
        SearchPass = [int]$searchPass
        CapitalPass = [int]$capitalPass
        MaxBalanceError = $maxBalanceError
        P1Revenue = $rows[0].Revenue
        P1OperatingMargin = $rows[0].OperatingIncome / $rows[0].Revenue
        P1Capex = $rows[0].Capex
        P1DandA = $rows[0].DandA
        TerminalReinvestmentRate = $terminalReinvestmentRate
        TerminalRonicFromRate = $terminalRonicFromRate
        TerminalRonicFromBalance = $terminalRonicFromBalance
    }
}

function Invoke-AuditDistress([decimal]$Rate, [decimal]$Leverage, [bool]$ZeroNetBorrowing) {
    $discountFactors = Get-AuditDiscountFactors $Rate 3
    $netIncome = @([decimal]'-35000',[decimal]'-70000',[decimal]'-110000')
    $danda = @([decimal]'35000',[decimal]'32000',[decimal]'25000')
    $capex = @([decimal]'150000',[decimal]'90000',[decimal]'40000')
    $workingCapital = @([decimal]'15000',[decimal]'-10000',[decimal]'-20000')
    $other = @([decimal]'5000',[decimal]'3000',[decimal]'1000')
    $pv = [decimal]0
    0..2 | ForEach-Object {
        $i = $_
        $netInvestment = $capex[$i] - $danda[$i] + $workingCapital[$i] + $other[$i]
        $netBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $Leverage * $netInvestment }
        $ownerCash = $netIncome[$i] + $danda[$i] - $capex[$i] - $workingCapital[$i] - $other[$i] + $netBorrowing
        $pv += $ownerCash * $discountFactors[$i]
    }
    $equityValue = if ($pv -gt 0) { $pv } else { [decimal]0 }
    return [pscustomobject][ordered]@{ID='O6';Probability=[decimal]'.005';PerShare=$equityValue/[decimal]'12460.458';UnflooredPerShare=$pv/[decimal]'12460.458';MaxBalanceError=[decimal]0}
}

$Reproduced = [ordered]@{}
$BrokerOnly = [ordered]@{}
$FreshZeroBorrowNoNci = [ordered]@{}
$Corrected = [ordered]@{}
$CorrectedZeroBorrow = [ordered]@{}
$CorrectedRateDown = [ordered]@{}
$CorrectedRateUp = [ordered]@{}
$CorrectedPreFade = [ordered]@{}

foreach ($key in $definitions.Keys) {
    $Reproduced[$key] = Invoke-AuditScenario $definitions[$key] $AuditRate $OriginalLeverage $OriginalInvestedCapital $false $false $OriginalExcessAssets 0
    $BrokerOnly[$key] = Invoke-AuditScenario $definitions[$key] $AuditRate $CorrectedLeverage $CorrectedInvestedCapital $false $false $CorrectedExcessAssets 0
    $FreshZeroBorrowNoNci[$key] = Invoke-AuditScenario $definitions[$key] $AuditRate $CorrectedLeverage $CorrectedInvestedCapital $true $false $OriginalExcessAssets 0
    $Corrected[$key] = Invoke-AuditScenario $definitions[$key] $AuditRate $CorrectedLeverage $CorrectedInvestedCapital $false $false $CorrectedExcessAssets $NoncontrollingInterests
    $CorrectedZeroBorrow[$key] = Invoke-AuditScenario $definitions[$key] $AuditRate $CorrectedLeverage $CorrectedInvestedCapital $true $false $CorrectedExcessAssets $NoncontrollingInterests
    $CorrectedRateDown[$key] = Invoke-AuditScenario $definitions[$key] ($AuditRate - [decimal]'.01') $CorrectedLeverage $CorrectedInvestedCapital $false $false $CorrectedExcessAssets $NoncontrollingInterests
    $CorrectedRateUp[$key] = Invoke-AuditScenario $definitions[$key] ($AuditRate + [decimal]'.01') $CorrectedLeverage $CorrectedInvestedCapital $false $false $CorrectedExcessAssets $NoncontrollingInterests
    $CorrectedPreFade[$key] = Invoke-AuditScenario $definitions[$key] $AuditRate $CorrectedLeverage $CorrectedInvestedCapital $false $true $CorrectedExcessAssets $NoncontrollingInterests
}
$Reproduced.O6 = Invoke-AuditDistress $AuditRate $OriginalLeverage $false
$BrokerOnly.O6 = Invoke-AuditDistress $AuditRate $CorrectedLeverage $false
$FreshZeroBorrowNoNci.O6 = Invoke-AuditDistress $AuditRate $CorrectedLeverage $true
$Corrected.O6 = Invoke-AuditDistress $AuditRate $CorrectedLeverage $false
$CorrectedZeroBorrow.O6 = Invoke-AuditDistress $AuditRate $CorrectedLeverage $true
$CorrectedRateDown.O6 = Invoke-AuditDistress ($AuditRate - [decimal]'.01') $CorrectedLeverage $false
$CorrectedRateUp.O6 = Invoke-AuditDistress ($AuditRate + [decimal]'.01') $CorrectedLeverage $false

$WeightedReproduced = [decimal]0
$WeightedBrokerOnly = [decimal]0
$WeightedFreshZeroBorrowNoNci = [decimal]0
$WeightedPublishedZeroBorrow = [decimal]0
$WeightedCorrected = [decimal]0
$WeightedZeroBorrow = [decimal]0
$WeightedRateDown = [decimal]0
$WeightedRateUp = [decimal]0
$WeightedPreFade = [decimal]0
$MaxModelDifference = [decimal]0

'DECIMAL_TEST|1/4=0.25'
"RATE|Treasury=0.0486|ERP=0.0441|r=$AuditRate"
"PROBABILITY_TOTAL|$ProbabilityTotal"
foreach ($line in $Ttm.Keys) { "TTM|$line|$($Ttm[$line])" }
"INVESTED_CAPITAL|original=$OriginalInvestedCapital|broker_payable=$BrokerPayable|corrected=$CorrectedInvestedCapital|L_original=$OriginalLeverage|L_corrected=$CorrectedLeverage"
"EXCESS_ASSETS|original=$OriginalExcessAssets|broker_payable=$BrokerPayable|corrected=$CorrectedExcessAssets"
"NCI_CLAIM|$NoncontrollingInterests|per_share=$($NoncontrollingInterests/[decimal]'12460.458')"

foreach ($key in $Corrected.Keys) {
    $probability = $Corrected[$key].Probability
    $WeightedReproduced += $probability * $Reproduced[$key].PerShare
    $WeightedBrokerOnly += $probability * $BrokerOnly[$key].PerShare
    $WeightedFreshZeroBorrowNoNci += $probability * $FreshZeroBorrowNoNci[$key].PerShare
    $WeightedPublishedZeroBorrow += $probability * $models[$key].PerShareNoBorrowing
    $WeightedCorrected += $probability * $Corrected[$key].PerShare
    $WeightedZeroBorrow += $probability * $CorrectedZeroBorrow[$key].PerShare
    $WeightedRateDown += $probability * $CorrectedRateDown[$key].PerShare
    $WeightedRateUp += $probability * $CorrectedRateUp[$key].PerShare
    if ($key -ne 'O6') { $WeightedPreFade += $probability * $CorrectedPreFade[$key].PerShare }
    $difference = $Reproduced[$key].PerShare - $models[$key].PerShare
    $absoluteDifference = if ($difference -lt 0) { -$difference } else { $difference }
    if ($absoluteDifference -gt $MaxModelDifference) { $MaxModelDifference = $absoluteDifference }
    if ($key -eq 'O6') {
        "OUTCOME|$key|modeled=$($models[$key].PerShare)|reproduced=$($Reproduced[$key].PerShare)|broker_only=$($BrokerOnly[$key].PerShare)|corrected=$($Corrected[$key].PerShare)|published_zero_borrow=$($models[$key].PerShareNoBorrowing)|fresh_zero_borrow_before_nci=$($FreshZeroBorrowNoNci[$key].PerShare)|zero_borrow=$($CorrectedZeroBorrow[$key].PerShare)|rate_down=$($CorrectedRateDown[$key].PerShare)|rate_up=$($CorrectedRateUp[$key].PerShare)|unfloored=$($Corrected[$key].UnflooredPerShare)"
    } else {
        "OUTCOME|$key|modeled=$($models[$key].PerShare)|reproduced=$($Reproduced[$key].PerShare)|broker_only=$($BrokerOnly[$key].PerShare)|corrected=$($Corrected[$key].PerShare)|published_zero_borrow=$($models[$key].PerShareNoBorrowing)|fresh_zero_borrow_before_nci=$($FreshZeroBorrowNoNci[$key].PerShare)|zero_borrow=$($CorrectedZeroBorrow[$key].PerShare)|rate_down=$($CorrectedRateDown[$key].PerShare)|rate_up=$($CorrectedRateUp[$key].PerShare)|prefade=$($CorrectedPreFade[$key].PerShare)|search_cagr=$($Corrected[$key].SearchRealCagr)|cloud_cagr=$($Corrected[$key].CloudRealCagr)|search_pass=$($Corrected[$key].SearchPass)|capital_pass=$($Corrected[$key].CapitalPass)|balance_error=$($Corrected[$key].MaxBalanceError)|p1_revenue=$($Corrected[$key].P1Revenue)|p1_margin=$($Corrected[$key].P1OperatingMargin)|p1_capex=$($Corrected[$key].P1Capex)|p1_danda=$($Corrected[$key].P1DandA)|terminal_reinvestment_rate=$($Corrected[$key].TerminalReinvestmentRate)|terminal_ronic_rate=$($Corrected[$key].TerminalRonicFromRate)|terminal_ronic_balance=$($Corrected[$key].TerminalRonicFromBalance)"
        "EFFECT|$key|broker=$($BrokerOnly[$key].PerShare-$Reproduced[$key].PerShare)|nci=$($Corrected[$key].PerShare-$BrokerOnly[$key].PerShare)|total=$($Corrected[$key].PerShare-$Reproduced[$key].PerShare)|zero_borrow_formula=$($FreshZeroBorrowNoNci[$key].PerShare-$models[$key].PerShareNoBorrowing)|prefade_minus_corrected=$($CorrectedPreFade[$key].PerShare-$Corrected[$key].PerShare)"
        "P1_DELTA|$key|revenue_vs_run_rate=$($Corrected[$key].P1Revenue/[decimal]'510308'-1)|margin_vs_run_rate=$($Corrected[$key].P1OperatingMargin/(([decimal]'40576'+[decimal]'1000')/[decimal]'127577')-1)|capex_vs_run_rate=$($Corrected[$key].P1Capex/[decimal]'205600'-1)|danda_vs_run_rate=$($Corrected[$key].P1DandA/[decimal]'34976'-1)"
    }
}
"WEIGHTED|reproduced=$WeightedReproduced|broker_only=$WeightedBrokerOnly|corrected=$WeightedCorrected|published_zero_borrow=$WeightedPublishedZeroBorrow|fresh_zero_borrow_before_nci=$WeightedFreshZeroBorrowNoNci|zero_borrow=$WeightedZeroBorrow|rate_down=$WeightedRateDown|rate_up=$WeightedRateUp|prefade=$WeightedPreFade|max_model_difference=$MaxModelDifference"
"WEIGHTED_EFFECT|broker=$($WeightedBrokerOnly-$WeightedReproduced)|nci=$($WeightedCorrected-$WeightedBrokerOnly)|total=$($WeightedCorrected-$WeightedReproduced)|zero_borrow_formula=$($WeightedFreshZeroBorrowNoNci-$WeightedPublishedZeroBorrow)"
$RequiredNominalThreeYearGrowth = ([decimal]'1.10' * [decimal]'1.10' * [decimal]'1.10') * ([decimal]'1.02' * [decimal]'1.02' * [decimal]'1.02')
$RequiredP10CloudGrowth = $RequiredNominalThreeYearGrowth / ([decimal]'1.15' * [decimal]'1.15') - [decimal]1
"CLOUD_THRESHOLD_FRAGILITY|p8_growth=0.15|p9_growth=0.15|modeled_p10_growth=0.07|required_p10_growth=$RequiredP10CloudGrowth|headroom_basis_points=$(([decimal]'.07'-$RequiredP10CloudGrowth)*[decimal]10000)"
