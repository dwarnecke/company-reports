param(
    [switch]$Screen,
    [switch]$WriteSchedules,
    [string]$InputName,
    [decimal]$InputValue,
    [ValidateSet('All','A','B','C','D','E','F')][string]$Outcome = 'All'
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-DiscountFactor([decimal]$DiscountRate, [int]$Periods) {
    $factor = [decimal]1
    for ($period = 1; $period -le $Periods; $period++) {
        $factor *= 1 + $DiscountRate
    }
    return 1 / $factor
}

function Get-PresentValue([decimal[]]$Payments, [decimal]$DiscountRate) {
    $presentValue = [decimal]0
    for ($index = 0; $index -lt $Payments.Count; $index++) {
        $presentValue += $Payments[$index] * (Get-DiscountFactor $DiscountRate ($index + 1))
    }
    return $presentValue
}

function Join-Vectors([decimal[]]$Left, [decimal[]]$Right, [decimal]$Weight) {
    for ($index = 0; $index -lt $Left.Count; $index++) {
        $Left[$index] + ($Right[$index] - $Left[$index]) * $Weight
    }
}

function Get-RevenueStress([decimal[]]$Vector, [decimal]$Factor) {
    # A fixed ASP with fewer sellable units or service orders reproduces the cycle.
    for ($index = 0; $index -lt $Vector.Count; $index++) {
        if ($index -in @(1,4,7)) { $Vector[$index] }
        else { $Vector[$index] * $Factor }
    }
}

function Get-ProductRevenue([decimal[]]$Row) {
    $Row[0] * $Row[1] / 1000 + $Row[2]
    $Row[3] * $Row[4] / 1000 + $Row[5]
    $Row[6] * $Row[7] / 1000 + $Row[8]
    $Row[9]
}

function Get-FirstYearSales {
    [decimal[]]$firstYear = $FY27
    $firstYear = @($firstYear | ForEach-Object { [decimal]$_ })
    $q4ClientOther = [decimal]0.92
    $q4ServerOther = [decimal]1.15
    $q4ServerASP = [decimal]1580
    $q4ClientUnits = ([decimal]$Q4Sales[0] - $q4ClientOther) / $firstYear[1] * 1000
    $q4ServerUnits = ([decimal]$Q4Sales[1] - $q4ServerOther) / $q4ServerASP * 1000
    $firstYear[0] = $firstYear[0] * $FY27Fraction + $q4ClientUnits * $FutureQ4Fraction
    $firstYear[1] = ((([decimal]$Q4Sales[0] - $q4ClientOther) * $FutureQ4Fraction) + ([decimal]$FY27[0] * [decimal]$FY27[1] / 1000 * $FY27Fraction)) * 1000 / $firstYear[0]
    $firstYear[2] = $firstYear[2] * $FY27Fraction + $q4ClientOther * $FutureQ4Fraction
    $firstYear[3] = $firstYear[3] * $FY27Fraction + $q4ServerUnits * $FutureQ4Fraction
    $firstYear[4] = ((([decimal]$Q4Sales[1] - $q4ServerOther) * $FutureQ4Fraction) + ([decimal]$FY27[3] * [decimal]$FY27[4] / 1000 * $FY27Fraction)) * 1000 / $firstYear[3]
    $firstYear[5] = $firstYear[5] * $FY27Fraction + $q4ServerOther * $FutureQ4Fraction
    $firstYear[8] = $firstYear[8] * $FY27Fraction + [decimal]$Q4Sales[2] * $FutureQ4Fraction
    $firstYear[9] = $firstYear[9] * $FY27Fraction + [decimal]$Q4Sales[3] * $FutureQ4Fraction
    return $firstYear
}

function Get-OpeningBalance($Tuning, [decimal]$DiscountRate) {
    $financingDebt = $DebtReported + $FinanceLeaseProxy
    $availableCash = $CashAndShortInvestments - $Tuning.OperatingCash - $RingFencedCash
    $reportedLiabilities = $ReportedAssets - $ReportedBookEquity
    $operatingLiabilities = $reportedLiabilities - $financingDebt - $EscrowLiability - $LegalAccrual - $SLPExpenseDue
    $operatingAssets = $ReportedAssets - $availableCash - $EquityInvestmentsBook - $TaxClaimsBook - $SLPReceivable
    $investedCapital = $operatingAssets - $operatingLiabilities
    $stubNetCapex = $StubGrossCapex - $StubGrant
    $stubCash = ($StubCommonIncome + $StubDA - $stubNetCapex - $StubWCInvestment - $StubOtherInvestment + $StubBorrowing) * $StubFraction
    $productive = $DepreciableAndAmortizableAssets + ($stubNetCapex - $StubDA) * $StubFraction
    $latestWC = $TradeReceivables + $Inventory - $Payables - $CompensationAccrual - $CustomerDeposits
    $operatingWC = $latestWC + $StubWCInvestment * $StubFraction
    $otherOperating = $investedCapital - $Tuning.OperatingCash - $RingFencedCash - $DepreciableAndAmortizableAssets - $latestWC + $StubOtherInvestment * $StubFraction
    $reserve = $Tuning.OperatingCash + $RingFencedCash
    $debt = $financingDebt + $StubBorrowing * $StubFraction
    $excessAssets = $availableCash + $stubCash + $Tuning.PassiveAssets +
        (Get-PresentValue $TaxClaimCollections $DiscountRate) * $Tuning.ClaimRealization +
        (Get-PresentValue $EscrowCash $DiscountRate) + ($SLPReceivable - $SLPExpenseDue) - $LegalAccrual
    [pscustomobject]@{
        LatestCapital=$investedCapital; Ratio=$financingDebt/$investedCapital
        Reserve=$reserve; Productive=$productive; WorkingCapital=$operatingWC; Other=$otherOperating
        Debt=$debt; FundedEquity=$reserve+$productive+$operatingWC+$otherOperating-$debt
        Excess=$excessAssets; StubCash=$stubCash; AvailableCash=$availableCash
        SepOperatingAssets=$operatingAssets; SepOperatingLiab=$operatingLiabilities
    }
}

function Get-SalesVector([string]$Id, $CaseData, [int]$Year, $Tuning) {
    [decimal[]]$units = switch ($Year) {
        1 { Get-FirstYearSales }
        2 { $CaseData.P2 }
        3 { $CaseData.P3 }
        4 { Get-RevenueStress $CaseData.P3 (1 - $Tuning.CycleDepth) }
        5 { $CaseData.P5 }
        6 { Join-Vectors $CaseData.P5 $CaseData.P8 ([decimal]1/3) }
        7 { Join-Vectors $CaseData.P5 $CaseData.P8 ([decimal]2/3) }
        8 { $CaseData.P8 }
        9 { Get-RevenueStress $CaseData.P10 (1 / (1 + $CaseData.Growth10)) }
        10 { $CaseData.P10 }
    }
    $units = @($units | ForEach-Object { [decimal]$_ })
    $rampYear = $Year
    if ($Year -eq 4) { $rampYear = 3 }
    $ramp = [decimal]($rampYear - 1) / 9
    $units[1] *= 1 + ($Tuning.ClientAsmFactor - 1) * $ramp
    $units[3] *= 1 + ($Tuning.ServerUnitFactor - 1) * $ramp
    $units[4] *= 1 + ($Tuning.ServerAsmFactor - 1) * $ramp
    if ($Id -in @('A','E')) {
        $units[6] *= 1 + ($Tuning.FoundryUnitFactor - 1) * $ramp
        if ($units[6] -gt 0) { $units[7] += ($Tuning.FoundryWaferASP - 16000) * $ramp }
    }
    return $units
}

function Get-CostVector([string]$Id, $CaseData, [int]$Year, $Tuning) {
    $underlyingYear = $Year
    if ($Year -eq 4) { $underlyingYear = 3 }
    [decimal[]]$costs = if ($underlyingYear -le 5) {
        Join-Vectors $CommonCostStart $CaseData.Cost5 ([decimal]($underlyingYear - 1)/4)
    }
    elseif ($underlyingYear -le 8) {
        Join-Vectors $CaseData.Cost5 $CaseData.Cost8 ([decimal]($underlyingYear - 5)/3)
    }
    else {
        Join-Vectors $CaseData.Cost8 $CaseData.Cost10 ([decimal]($underlyingYear - 8)/2)
    }
    $ramp = [decimal]($underlyingYear - 1) / 9
    $costs[0] += $Tuning.ClientCostDelta * $ramp
    $costs[1] += $Tuning.ServerCostDelta * $ramp
    $fabExposure = if ($Id -in @('C','D')) { [decimal]0.35 } else { [decimal]1 }
    $costs[5] += $Tuning.IdleCostDelta * $ramp * $fabExposure
    if ($Year -eq 4) {
        $costs[0] += 5
        $costs[1] += 40
        $costs[2] += 450
        $costs[5] += [decimal]1.4 * $fabExposure
    }
    return $costs
}

function Get-Outcome([string]$Id, $CaseData, $Tuning, [decimal]$DiscountRate, $Opening, [switch]$NoBorrow, [switch]$HoldRatios) {
    $debt = $Opening.Debt
    $workingCapital = $Opening.WorkingCapital
    $otherCapital = $Opening.Other
    $productive = $Opening.Productive
    $budgetProductive = $Opening.Productive
    $equity = $Opening.FundedEquity
    $taxShieldLeft = $TaxShield
    $debtShare = $Opening.Ratio
    if ($NoBorrow) { $debtShare = [decimal]0 }
    $costOfDebt = [decimal]0.051
    $growth = $Tuning.LongGrowth
    $terminalROIC = $DiscountRate
    if ($null -ne $CaseData.Return) {
        $terminalROIC = $CaseData.Return + $Tuning.MaturityReturnDelta
        if ($terminalROIC -le $DiscountRate) { $terminalROIC = $DiscountRate + [decimal]0.0001 }
    }
    if ($growth -ge $DiscountRate) { throw 'Terminal growth must be below the discount rate.' }
    $rows = @()
    $pv = [decimal]0
    for ($year = 1; $year -le 10; $year++) {
        $index = $year - 1
        $units = Get-SalesVector $Id $CaseData $year $Tuning
        $sales = Get-ProductRevenue $units
        $revenue = $sales[0] + $sales[1] + $sales[2] + $sales[3]
        $costs = Get-CostVector $Id $CaseData $year $Tuning
        $maturity = [decimal]$index / 9
        $captiveShare = Join-Vectors $OpeningCaptiveShare $EndingCaptiveShare[$Id] $maturity
        $captiveWafers = $units[0] * $captiveShare[0] / $EffectiveClientPlatformsPerWafer +
            $units[3] * $captiveShare[1] / $EffectiveServerSocketsPerWafer
        $matureWafers = [decimal]0
        if ($units[6] -eq 0) {
            $matureWaferRevenue = $units[8] * $MatureWaferRevenueShare
            $matureWafers = $matureWaferRevenue * 1000 / $MatureMerchantWaferPrice
        }
        $clientOperating = $sales[0] - $units[0] * $costs[0] / 1000 - $units[2] * $ClientOtherCost - $costs[3]
        $serverOperating = $sales[1] - $units[3] * $costs[1] / 1000 - $units[5] * $ServerOtherCost - $costs[4]
        $foundryOperating = $sales[2] - $units[6] * $costs[2] / 1000 - $units[8] * $FoundryOtherCost - $costs[5]
        $otherOperating = $sales[3] * $OtherOperatingMargin
        $ebit = $clientOperating + $serverOperating + $foundryOperating + $otherOperating - $costs[6]
        $fabExposure = if ($Id -in @('C','D')) { 1 - [decimal]0.55 * $maturity } else { [decimal]1 }
        $grossCapex = [decimal]$CaseData.Gross[$index] * (1 + ($Tuning.FabCapexFactor - 1) * $fabExposure)
        $incentives = [decimal]$CaseData.Incentives[$index] * $Tuning.CreditFactor
        $netCapex = $grossCapex - $incentives
        $da = $productive * ([decimal]$CaseData.Dep[$index] + $Tuning.DepRateDelta * $maturity)
        # The loaded unit-cost budgets already include baseline D&A. Adjust EBIT
        # only for the change produced by a different plant or depreciation path.
        $budgetDA = $budgetProductive * [decimal]$CaseData.Dep[$index]
        $budgetProductive += [decimal]$CaseData.Gross[$index] - [decimal]$CaseData.Incentives[$index] - $budgetDA
        $depreciationVariance = $da - $budgetDA
        $ebit -= $depreciationVariance
        $foundryOperating -= $depreciationVariance
        $margin = $ebit / $revenue
        $wcRatio = [decimal]$CaseData.Nwc[$index] + $Tuning.WorkingCapitalDelta * $maturity
        if ($HoldRatios -and $year -gt 8) {
            $margin = $rows[7].Margin
            $ebit = $revenue * $margin
            $netCapex = $revenue * $rows[7].NetCapexRatio
            $grossCapex = $netCapex + $incentives
            $da = $revenue * $rows[7].DARatio
            $wcRatio = $rows[7].WCRatio
        }
        $endWorking = $revenue * $wcRatio
        if ($year -eq 4) { $endWorking += $CycleWCBuild }
        $wcInvestment = $endWorking - $workingCapital
        $cashOther = [decimal]$CaseData.Other[$index] * $Tuning.OtherInvestFactor
        if ($year -eq 1) { $cashOther += $Tuning.ClassiqCash }
        if (-not $HoldRatios -and $year -gt 8) {
            # Fade the old build/run-off budget to recurring replacement and growth.
            # The terminal formula determines the amount of net investment once
            # the final-period NOPAT and the physical working-capital need are known.
            $normalizedTax = [math]::Max($revenue*$ForeignCashTaxFloor, $ebit*$Tuning.CashTaxRate)
            $steadyInvestment = $growth / $terminalROIC * [math]::Max([decimal]0, $ebit - $normalizedTax)
            $steadyCapex = $da + $steadyInvestment - $wcInvestment - $cashOther
            $fadeWeight = [decimal]($year - 8) / 2
            $netCapex += ($steadyCapex - $netCapex) * $fadeWeight
            $grossCapex = $netCapex + $incentives
        }
        $netInvestment = $netCapex - $da + $wcInvestment + $cashOther
        $netBorrow = $debtShare * $netInvestment
        $openingDebt = $debt
        $interestRate = $costOfDebt + ($CaseData.Rate - $costOfDebt) * $maturity + $Tuning.FinanceRateDelta
        $interest = $openingDebt * $interestRate
        $pretax = $ebit - $interest
        $taxFloor = $revenue * $ForeignCashTaxFloor
        $taxBeforeShield = [math]::Max($taxFloor, $pretax * $Tuning.CashTaxRate)
        $shieldUsed = [math]::Min($taxShieldLeft, ($taxBeforeShield - $taxFloor) * $TaxShieldUse)
        $taxShieldLeft -= $shieldUsed
        $tax = $taxBeforeShield - $shieldUsed
        $minority = [decimal]$CaseData.Minority[$index] * $Tuning.MinoritiesFactor
        $commonIncome = $pretax - $tax - $minority
        $owner = $commonIncome - $netInvestment + $netBorrow
        $debt += $netBorrow
        $productive += $netCapex - $da
        $workingCapital = $endWorking
        $otherCapital += $cashOther
        $netOperating = $Opening.Reserve + $productive + $workingCapital + $otherCapital
        # Owner outflows are deemed distributions; negative amounts are equity funding.
        $equity += $commonIncome - $owner
        $balanceError = $netOperating - ($equity + $debt)
        if ([math]::Abs($balanceError) -gt [decimal]0.00000001) {
            throw "Operating balance sheet fails for ${Id} year ${year}."
        }
        $yearPV = $owner * (Get-DiscountFactor $DiscountRate $year)
        $pv += $yearPV
        $rows += [pscustomobject]@{
            Year=$year; End=$ValuationDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$revenue
            Client=$sales[0]; Server=$sales[1]; Foundry=$sales[2]; OtherSales=$sales[3]
            ClientUnits=$units[0]; ClientASP=$units[1]; ServerUnits=$units[3]; ServerASP=$units[4]
            FoundryUnits=$units[6]; FoundryASP=$units[7]; ClientCost=$costs[0]; ServerCost=$costs[1]; WaferCost=$costs[2]
            ClientProgram=$costs[3]; ServerProgram=$costs[4]; DAVariance=$depreciationVariance
            CaptiveWafers=$captiveWafers; MatureMerchantWafers=$matureWafers
            ClientOp=$clientOperating; ServerOp=$serverOperating; FoundryOp=$foundryOperating; OtherOp=$otherOperating
            FabResidual=$costs[5]; Corporate=$costs[6]; EBIT=$ebit; Margin=$margin
            OpeningDebt=$openingDebt; Interest=$interest; Tax=$tax; Shield=$shieldUsed; Minority=$minority
            Common=$commonIncome; DA=$da; DARatio=$da/$revenue; GrossCapex=$grossCapex; Incentives=$incentives
            NetCapex=$netCapex; NetCapexRatio=$netCapex/$revenue; WCInvestment=$wcInvestment; WCRatio=$wcRatio
            OtherInvestment=$cashOther; NetInvestment=$netInvestment; NetBorrow=$netBorrow
            Owner=$owner; PV=$yearPV; Reserve=$Opening.Reserve; Productive=$productive; WC=$workingCapital
            OtherCapital=$otherCapital; Capital=$netOperating; Debt=$debt; Equity=$equity; Error=$balanceError
        }
    }
    $last = $rows[9]
    $terminalRevenue = $last.Revenue * (1 + $growth)
    $terminalEBIT = $last.Margin * $terminalRevenue
    $terminalNOPAT = $terminalEBIT - [math]::Max($terminalRevenue*$ForeignCashTaxFloor, $terminalEBIT*$Tuning.CashTaxRate)
    $terminalInvestment = ($growth / $terminalROIC) * $terminalNOPAT
    $terminalInterest = $debt * ($CaseData.Rate + $Tuning.FinanceRateDelta)
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = [math]::Max($terminalRevenue*$ForeignCashTaxFloor, $terminalPretax*$Tuning.CashTaxRate)
    $terminalCommon = $terminalPretax - $terminalTax - $last.Minority * (1 + $growth)
    $terminalOwner = $terminalCommon - $terminalInvestment + $debtShare * $terminalInvestment
    $terminalPV = $terminalOwner / ($DiscountRate - $growth) * (Get-DiscountFactor $DiscountRate 10)
    $unfloored = ($pv + $terminalPV + $Opening.Excess) / $Shares
    [pscustomobject]@{
        Id=$Id; Name=$CaseData.Name; Probability=$CaseData.Probability; Rows=$rows
        PV=$pv; TVPV=$terminalPV; Excess=$Opening.Excess; Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored)
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT
        TerminalInvestment=$terminalInvestment; TerminalCommon=$terminalCommon; TerminalOwner=$terminalOwner
        TerminalBorrow=$debtShare*$terminalInvestment; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax
        R=$terminalROIC; ReinvestmentRate=$growth/$terminalROIC; TerminalMargin=$last.Margin
        Growth10=$last.Revenue/$rows[8].Revenue-1
    }
}

function Get-Model(
    [hashtable]$Override = @{},
    [decimal]$RateShift = 0,
    [switch]$NoBorrow,
    [switch]$HoldRatios
) {
    $tuning = @{}
    foreach ($name in $Assumptions.Keys) {
        $tuning[$name] = [decimal]$Assumptions[$name].Base
    }
    foreach ($name in $Override.Keys) {
        if (-not $tuning.ContainsKey($name)) { throw "Unknown input: $name" }
        $tuning[$name] = [decimal]$Override[$name]
    }
    $rate = $Treasury + $ERP + $RateShift
    $opening = Get-OpeningBalance $tuning $rate
    $results = [ordered]@{}
    $weighted = [decimal]0
    $probability = $DefaultProbability
    foreach ($id in $Profiles.Keys) {
        $result = Get-Outcome $id $Profiles[$id] $tuning $rate $opening -NoBorrow:$NoBorrow -HoldRatios:$HoldRatios
        $results[$id] = $result
        $weighted += $result.Probability * $result.Value
        $probability += $result.Probability
    }
    if ($probability -ne [decimal]1) { throw 'Probabilities must sum to one.' }
    $distressResidual = [decimal]0
    foreach ($amount in $DistressAssets) { $distressResidual += [decimal]$amount }
    foreach ($claim in $DistressClaims) { $distressResidual -= [decimal]$claim }
    $distressPerShare = $distressResidual * (Get-DiscountFactor $rate 3) / $Shares
    $distressValue = [math]::Max([decimal]0,$distressPerShare)
    $results['F'] = [pscustomobject]@{
        Id='F'; Name='Financial Restructuring'; Probability=$DefaultProbability
        DistressResidual=$distressResidual; Unfloored=$distressPerShare; Value=$distressValue
    }
    $weighted += $DefaultProbability * $distressValue
    [pscustomobject]@{ Rate=$rate; Opening=$opening; Cases=$results; Weighted=$weighted }
}

function Format-Value($Value) {
    '{0:F2}' -f $Value
}

function Write-MarkdownRow([object[]]$Columns) {
    '| ' + ($Columns -join ' | ') + ' |'
}

function Get-ScheduleMarkdown($Model) {
    '# Intel outcome schedules'
    ''
    'Cash flow, capital balances and valuation in USD billions except per-share values. Rates and percentages use decimal math.'
    ''
    foreach ($id in $Profiles.Keys) {
        $result = $Model.Cases[$id]
        "## $id - $($result.Name)"
        ''
        'Revenue split, operating income and cash flow'
        ''
        '| P | Client | DCAI | Foundry external | Other | Revenue | EBIT | Margin % | Interest | Cash tax | NCI | Common NI | D&A | Net capex | WC invest. | Other invest. | Net borrowing | Owner cash | PV owner cash |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $result.Rows) {
            Write-MarkdownRow (@($row.Year) + (@($row.Client,$row.Server,$row.Foundry,$row.OtherSales,$row.Revenue,$row.EBIT,($row.Margin*100),$row.Interest,$row.Tax,$row.Minority,$row.Common,$row.DA,$row.NetCapex,$row.WCInvestment,$row.OtherInvestment,$row.NetBorrow,$row.Owner,$row.PV) | ForEach-Object { Format-Value $_ }))
        }
        ''
        'Operating balance sheet and capital schedule'
        ''
        '| P | Operating cash | Net plant and amortizable assets | Operating WC | Other net operating assets | Invested capital | Debt | Funded equity | Balance error | Gross capex | Incentives |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $result.Rows) {
            Write-MarkdownRow (@($row.Year) + (@($row.Reserve,$row.Productive,$row.WC,$row.OtherCapital,$row.Capital,$row.Debt,$row.Equity,$row.Error,$row.GrossCapex,$row.Incentives) | ForEach-Object { Format-Value $_ }))
        }
        ''
        'Volume and cost schedule'
        ''
        '| P | Client units m | Client ASP | Client product cost | Server sockets m | Server ASP | Server product cost | Foundry wafers m | Wafer ASP | Wafer cost | Client EBIT | DCAI EBIT | Merchant contribution less residual fab | Other EBIT | Corporate |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $result.Rows) {
            Write-MarkdownRow (@($row.Year) + (@($row.ClientUnits,$row.ClientASP,$row.ClientCost,$row.ServerUnits,$row.ServerASP,$row.ServerCost,$row.FoundryUnits,$row.FoundryASP,$row.WaferCost,$row.ClientOp,$row.ServerOp,$row.FoundryOp,$row.OtherOp,$row.Corporate) | ForEach-Object { Format-Value $_ }))
        }
        ''
    }
}

if ((Get-PresentValue @([decimal]110,[decimal]121) ([decimal]0.10)) -ne [decimal]200) {
    throw 'Known two-period discount check failed.'
}
if (-not [string]::IsNullOrWhiteSpace($InputName)) {
    $base = Get-Model @{ $InputName = $InputValue }
}
else {
    $base = Get-Model
}
'Rate={0:F6}  Shares={1:F3}  Excess={2:F4}  L={3:F8}  Latest IC={4:F4}  Stub cash={5:F4}  Wt={6:F5}' -f $base.Rate,$Shares,$base.Opening.Excess,$base.Opening.Ratio,$base.Opening.LatestCapital,$base.Opening.StubCash,$base.Weighted
if ($Screen) {
    $rank = foreach ($name in $Assumptions.Keys) {
        $low = Get-Model @{ $name = $Assumptions[$name].Low }
        $high = Get-Model @{ $name = $Assumptions[$name].High }
        [pscustomobject]@{
            Input=$name; LowInput=$Assumptions[$name].Low; HighInput=$Assumptions[$name].High
            LowValue=$low.Weighted; HighValue=$high.Weighted; Impact=[math]::Abs($high.Weighted-$low.Weighted)
        }
    }
    foreach ($item in ($rank | Sort-Object Impact -Descending)) {
        '{0} | {1} | {2} | {3:F4} | {4:F4} | {5:F4}' -f $item.Input,$item.LowInput,$item.HighInput,$item.LowValue,$item.HighValue,$item.Impact
    }
}
else {
    'Opening excess bridge | cash {0:F4} | prevaluation cash movement {1:F4} | passive holdings {2:F4} | tax-receivable PV {3:F4} | escrow cash PV {4:F4} | SLP net {5:F4} | legal reserve {6:F4}' -f $base.Opening.AvailableCash,$base.Opening.StubCash,$InvestmentRecovery,(Get-PresentValue $TaxClaimCollections $base.Rate),(Get-PresentValue $EscrowCash $base.Rate),($SLPReceivable-$SLPExpenseDue),$LegalAccrual
    foreach ($year in $HistoricalCapitalInputs.Keys) {
        [decimal[]]$history = $HistoricalCapitalInputs[$year]
        $historicalCapital = $history[1] + $history[2] - $history[3]
        '{0} closing invested capital ROIC proxy | {1:F4} | {2:P3}' -f $year,$historicalCapital,($history[0]/$historicalCapital)
    }
    'TTM closing invested capital ROIC proxy | {0:P3}' -f ($HistoricalTTMEBIT*(1-$CashTaxRate)/$base.Opening.LatestCapital)
    $down = Get-Model -RateShift ([decimal]-0.01)
    $up = Get-Model -RateShift ([decimal]0.01)
    $noBorrow = Get-Model -NoBorrow
    $holdRatio = Get-Model -HoldRatios
    'ID | p | Unfloored | Floored | minus100bp | plus100bp | no borrow | P8 ratios'
    foreach ($id in $base.Cases.Keys) {
        if ($Outcome -ne 'All' -and $id -ne $Outcome) { continue }
        $caseResult = $base.Cases[$id]
        '{0} | {1:F2} | {2:F6} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6}' -f $id,$caseResult.Probability,$caseResult.Unfloored,$caseResult.Value,$down.Cases[$id].Value,$up.Cases[$id].Value,$noBorrow.Cases[$id].Value,$holdRatio.Cases[$id].Value
    }
    'ID | PV periods | PV terminal | P5 sales | P10 sales | P10 growth | Last EBIT margin | R | Reinvest | terminal sales | terminal EBIT | terminal int | terminal tax | terminal NOPAT | terminal NI | terminal net inv | terminal borrowing | terminal FCFE'
    foreach ($id in $Profiles.Keys) {
        if ($Outcome -ne 'All' -and $id -ne $Outcome) { continue }
        $caseResult = $base.Cases[$id]
        '{0} | {1:F4} | {2:F4} | {3:F4} | {4:F4} | {5:F4} | {6:F4} | {7:F4} | {8:F4} | {9:F4} | {10:F4} | {11:F4} | {12:F4} | {13:F4} | {14:F4} | {15:F4} | {16:F4} | {17:F4}' -f $id,$caseResult.PV,$caseResult.TVPV,$caseResult.Rows[4].Revenue,$caseResult.Rows[9].Revenue,$caseResult.Growth10,$caseResult.TerminalMargin,$caseResult.R,$caseResult.ReinvestmentRate,$caseResult.TerminalRevenue,$caseResult.TerminalEBIT,$caseResult.TerminalInterest,$caseResult.TerminalTax,$caseResult.TerminalNOPAT,$caseResult.TerminalCommon,$caseResult.TerminalInvestment,$caseResult.TerminalBorrow,$caseResult.TerminalOwner
    }
    'Weighted sensitivity total | {0:F5} | {1:F5} | {2:F5} | {3:F5}' -f $down.Weighted,$up.Weighted,$noBorrow.Weighted,$holdRatio.Weighted
    foreach ($id in $Profiles.Keys) {
        $result = $base.Cases[$id]
        'Owned captive wafer-equivalent m P1, P5, P10 | {0} | {1:F3} | {2:F3} | {3:F3} | mature external P10 {4:F3}' -f $id,$result.Rows[0].CaptiveWafers,$result.Rows[4].CaptiveWafers,$result.Rows[9].CaptiveWafers,$result.Rows[9].MatureMerchantWafers
    }
}
if ($WriteSchedules) {
    Get-ScheduleMarkdown $base | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
}
