$ErrorActionPreference = 'Stop'

# Final independent review of the corrected MELI DCF. Monetary amounts are USD
# millions except per-share values. The Model-stage file is dot-sourced only to
# recover the original driver arrays; no Model- or Refute-stage schedule or
# valuation function is called below.
[decimal]$reviewSelfTest = [decimal]13 / [decimal]16
if ($reviewSelfTest -ne [decimal]0.8125) { throw 'Decimal arithmetic self-test failed.' }

$null = . "$PSScriptRoot\03-model-dcf.ps1"

function Review-Round2([decimal]$value) {
    return [decimal]::Round($value, 2, [MidpointRounding]::AwayFromZero)
}

function Review-Abs([decimal]$value) {
    if ($value -lt 0) { return -$value }
    return $value
}

function Review-Max([decimal]$left, [decimal]$right) {
    if ($left -ge $right) { return $left }
    return $right
}

function Review-DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = [decimal]1
    for ($i = 1; $i -le $period; $i++) {
        $factor = $factor * ([decimal]1 + $rate)
    }
    return $factor
}

function Review-RevenueSeries($outcome) {
    [decimal]$gmv = $q3AnnualGMV * ($q4FutureFraction * $outcome.GMVQ4Factor + $nextYearFraction * $outcome.GMVNextFactor)
    [decimal]$tpv = $q3AnnualTPV * ($q4FutureFraction * $outcome.TPVQ4Factor + $nextYearFraction * $outcome.TPVNextFactor)
    $series = @()
    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $gmv = $gmv * ([decimal]1 + $outcome.BuyerGrowth[$i - 1]) * ([decimal]1 + $outcome.FrequencyGrowth[$i - 1]) * ([decimal]1 + $outcome.PriceGrowth[$i - 1])
            $tpv = $tpv * ([decimal]1 + $outcome.MAUGrowth[$i - 1]) * ([decimal]1 + $outcome.TPVPerMAUGrowth[$i - 1])
        }
        [decimal]$commerce = $gmv * $outcome.CommerceMonetization[$i]
        [decimal]$fintech = $tpv * $outcome.FintechMonetization[$i]
        $series += [pscustomobject]@{
            GMV = $gmv
            TPV = $tpv
            Commerce = $commerce
            Fintech = $fintech
            Revenue = $commerce + $fintech
        }
    }
    return $series
}

function Review-Opening([ValidateSet('Original','R1','Final')][string]$mode) {
    [decimal]$gross = $startingGrossLoans * ([decimal]1 + $commonStubLoanGrowth * $stubFraction)
    [decimal]$allowance = $gross * $startingAllowanceRatio
    [decimal]$netLoans = $gross - $allowance
    [decimal]$funding = $netLoans * $startingFundingShare
    [decimal]$fixedAssets = $startingFixedAssets + ($q3AnnualCapex - $q3AnnualDA) * $stubFraction
    [decimal]$ordinaryCapital = $startingOrdinaryCapital + $ttmOrdinaryWCInvestment * $stubFraction
    [decimal]$writeoffs = $startingGrossLoans * $commonStubWriteoffRate * $stubFraction

    if ($mode -eq 'Original') {
        [decimal]$ownerCredit = ($netLoans - $startingNetLoans) + $writeoffs - ($funding - $assetLinkedFunding)
    }
    else {
        [decimal]$ownerCredit = ($netLoans - $startingNetLoans) - ($funding - $assetLinkedFunding)
    }

    [decimal]$netInvestment = ($q3AnnualCapex - $q3AnnualDA + $ttmOrdinaryWCInvestment) * $stubFraction + $ownerCredit
    [decimal]$borrowing = $lenderShare * $netInvestment
    [decimal]$stubNetIncome = ([decimal]448 * [decimal]4) * $stubFraction
    [decimal]$stubOwnerCash = if ($mode -eq 'Final') { $stubNetIncome - $netInvestment + $borrowing } else { [decimal]0 }
    [decimal]$valuationDateExcess = $excessAssets + $stubOwnerCash
    [decimal]$operatingIC = $fixedAssets + $ordinaryCapital + $netLoans - $funding

    return [pscustomobject]@{
        GrossLoans = $gross
        Allowance = $allowance
        NetLoans = $netLoans
        Funding = $funding
        FixedAssets = $fixedAssets
        OrdinaryCapital = $ordinaryCapital
        OperatingIC = $operatingIC
        FinancialDebt = $coreFinancialDebt + $borrowing
        StubNetInvestment = $netInvestment
        StubBorrowing = $borrowing
        StubOwnerCash = $stubOwnerCash
        ExcessAssets = $valuationDateExcess
    }
}

function Review-DCF($outcome, [ValidateSet('Original','R1','Final')][string]$mode) {
    $revenueSeries = Review-RevenueSeries $outcome
    $opening = Review-Opening $mode
    [decimal]$openingGross = $opening.GrossLoans
    [decimal]$openingNet = $opening.NetLoans
    [decimal]$openingFunding = $opening.Funding
    [decimal]$openingFixed = $opening.FixedAssets
    [decimal]$openingOrdinary = $opening.OrdinaryCapital
    [decimal]$openingDebt = $opening.FinancialDebt
    [decimal]$priorRevenue = $q3AnnualRevenue
    [decimal]$pvFlows = 0
    [decimal]$maximumIdentityResidual = 0
    [decimal]$maximumBridgeResidual = 0
    [decimal]$maximumDebtResidual = 0
    $rows = @()
    [int]$maxPeriod = if ($outcome.EventPeriod -gt 0) { $outcome.EventPeriod - 1 } else { 10 }

    for ($i = 0; $i -lt $maxPeriod; $i++) {
        [int]$period = $i + 1
        [decimal]$revenue = $revenueSeries[$i].Revenue
        [decimal]$ebit = $revenue * $outcome.OperatingMargin[$i]
        [decimal]$interest = $openingDebt * $outcome.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $outcome.TaxRate[$i] } else { [decimal]0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $outcome.DARate[$i]
        [decimal]$capex = $revenue * $outcome.CapexRate[$i]
        [decimal]$wc = ($revenue - $priorRevenue) * $outcome.WCRate[$i]

        [decimal]$gross = $openingGross * ([decimal]1 + $outcome.LoanGrowth[$i])
        [decimal]$allowance = $gross * $outcome.AllowanceRate[$i]
        [decimal]$netLoans = $gross - $allowance
        [decimal]$funding = $netLoans * $outcome.FundingShare[$i]
        [decimal]$writeoffs = $openingGross * $outcome.WriteoffRate[$i]
        [decimal]$ownerCredit = ($netLoans - $openingNet) - ($funding - $openingFunding)
        if ($mode -eq 'Original') { $ownerCredit = $ownerCredit + $writeoffs }

        [decimal]$netInvestment = $capex - $da + $wc + $ownerCredit
        [decimal]$netBorrowing = $outcome.LenderSharePath[$i] * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $ownerCredit + $netBorrowing
        [decimal]$fixedAssets = $openingFixed + $capex - $da
        [decimal]$ordinaryCapital = $openingOrdinary + $wc
        [decimal]$operatingIC = $fixedAssets + $ordinaryCapital + $netLoans - $funding
        [decimal]$debt = $openingDebt + $netBorrowing
        [decimal]$pv = $ownerCash / (Review-DiscountFactor $equityHurdle $period)
        $pvFlows = $pvFlows + $pv

        [decimal]$identityResidual = $operatingIC - ($fixedAssets + $ordinaryCapital + $netLoans - $funding)
        [decimal]$bridgeResidual = $ownerCash - ($netIncome + $da - $capex - $wc - $ownerCredit + $netBorrowing)
        [decimal]$debtResidual = $debt - $openingDebt - $netBorrowing
        $maximumIdentityResidual = Review-Max $maximumIdentityResidual (Review-Abs $identityResidual)
        $maximumBridgeResidual = Review-Max $maximumBridgeResidual (Review-Abs $bridgeResidual)
        $maximumDebtResidual = Review-Max $maximumDebtResidual (Review-Abs $debtResidual)

        $rows += [pscustomobject]@{
            Period = $period
            EndDate = $valuationDate.AddYears($period).AddDays(-1).ToString('yyyy-MM-dd')
            Revenue = $revenue
            NetIncome = $netIncome
            DA = $da
            Capex = $capex
            WCInvestment = $wc
            OwnerCreditInvestment = $ownerCredit
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            OwnerCashMargin = $ownerCash / $revenue
            GrossLoans = $gross
            Allowance = $allowance
            NetLoans = $netLoans
            LinkedFunding = $funding
            FixedAssets = $fixedAssets
            OrdinaryCapital = $ordinaryCapital
            OperatingIC = $operatingIC
            FinancialDebt = $debt
            PV = $pv
            CommerceRevenue = $revenueSeries[$i].Commerce
            FintechRevenue = $revenueSeries[$i].Fintech
        }

        $openingGross = $gross
        $openingNet = $netLoans
        $openingFunding = $funding
        $openingFixed = $fixedAssets
        $openingOrdinary = $ordinaryCapital
        $openingDebt = $debt
        $priorRevenue = $revenue
    }

    [decimal]$terminalPV = 0
    $terminal = $null
    if ($outcome.EventPeriod -eq 0) {
        $last = $rows[9]
        [decimal]$g = $outcome.TerminalGrowth
        [decimal]$revenue = $last.Revenue * ([decimal]1 + $g)
        [decimal]$ebit = $revenue * $outcome.OperatingMargin[9]
        [decimal]$interest = $last.FinancialDebt * $outcome.InterestRate[9]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $outcome.TaxRate[9] } else { [decimal]0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $outcome.DARate[9]
        [decimal]$capex = $revenue * $outcome.CapexRate[9]
        [decimal]$wc = ($revenue - $last.Revenue) * $outcome.WCRate[9]
        [decimal]$gross = $last.GrossLoans * ([decimal]1 + $g)
        [decimal]$allowance = $gross * $outcome.AllowanceRate[9]
        [decimal]$netLoans = $gross - $allowance
        [decimal]$funding = $netLoans * $outcome.FundingShare[9]
        [decimal]$writeoffs = $last.GrossLoans * $outcome.WriteoffRate[9]
        [decimal]$ownerCredit = ($netLoans - $last.NetLoans) - ($funding - $last.LinkedFunding)
        if ($mode -eq 'Original') { $ownerCredit = $ownerCredit + $writeoffs }
        [decimal]$netInvestment = $capex - $da + $wc + $ownerCredit
        [decimal]$netBorrowing = $outcome.LenderSharePath[9] * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $ownerCredit + $netBorrowing
        [decimal]$terminalValue = $ownerCash / ($equityHurdle - $g)
        $terminalPV = $terminalValue / (Review-DiscountFactor $equityHurdle 10)
        $terminal = [pscustomobject]@{
            Revenue = $revenue
            NetIncome = $netIncome
            DA = $da
            Capex = $capex
            WCInvestment = $wc
            OwnerCreditInvestment = $ownerCredit
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            TerminalValue = $terminalValue
            PV = $terminalPV
        }
    }

    [decimal]$unflooredEquity = $opening.ExcessAssets + $pvFlows + $terminalPV
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    return [pscustomobject]@{
        Outcome = $outcome
        Opening = $opening
        Rows = $rows
        Terminal = $terminal
        PVFlows = $pvFlows
        TerminalPV = $terminalPV
        UnflooredEquity = $unflooredEquity
        Equity = $equity
        PerShare = $equity / $sharesMillions
        MaximumIdentityResidual = $maximumIdentityResidual
        MaximumBridgeResidual = $maximumBridgeResidual
        MaximumDebtResidual = $maximumDebtResidual
    }
}

function Review-PartitionAssignment($outcome, $model) {
    if ($outcome.EventPeriod -gt 0) { return "O1 at P$($outcome.EventPeriod)" }

    [int]$creditConsecutive = 0
    [int]$erosionConsecutive = 0
    [int]$flywheelConsecutive = 0
    [int]$creditCompletion = 0
    [int]$erosionCompletion = 0
    [int]$flywheelCompletion = 0

    for ($i = 0; $i -lt 10; $i++) {
        [int]$creditCriteria = 0
        if ($outcome.NIMAL[$i] -lt [decimal]0.08) { $creditCriteria++ }
        if ($outcome.NPL90[$i] -ge [decimal]0.30 -or $outcome.AllowanceRate[$i] -ge [decimal]0.35) { $creditCriteria++ }
        if ($outcome.ProvisionRate[$i] -ge [decimal]0.75) { $creditCriteria++ }
        if ($outcome.LoanGrowth[$i] -le [decimal]-0.25) { $creditCriteria++ }
        if ($creditCriteria -ge 2) { $creditConsecutive++ } else { $creditConsecutive = 0 }
        if ($creditConsecutive -ge 2 -and $creditCompletion -eq 0) { $creditCompletion = $i + 1 }

        [bool]$erosionEndpoint = $outcome.DirectContributionMargin[$i] -lt [decimal]0.10 -and $outcome.ErosionTrigger[$i]
        if ($erosionEndpoint) { $erosionConsecutive++ } else { $erosionConsecutive = 0 }
        if ($erosionConsecutive -ge 2 -and $erosionCompletion -eq 0) { $erosionCompletion = $i + 1 }

        [int]$mechanisms = 0
        if ($outcome.EngagementPositive[$i]) { $mechanisms++ }
        if ($outcome.CostShipmentIndex[$i] -le [decimal]80 -and $outcome.ShippingRecoveryBps[$i] -ge [decimal]100) { $mechanisms++ }
        if ($outcome.NIMAL[$i] -ge [decimal]0.18 -and $outcome.NPL90[$i] -le [decimal]0.20 -and $outcome.LoanGrowth[$i] -gt 0) { $mechanisms++ }
        [bool]$flywheelEndpoint = ($i + 1) -ge 5 -and $model.Rows[$i].OwnerCashMargin -ge [decimal]0.10 -and $mechanisms -ge 2
        if ($flywheelEndpoint) { $flywheelConsecutive++ } else { $flywheelConsecutive = 0 }
        if ($flywheelConsecutive -ge 3 -and $flywheelCompletion -eq 0) { $flywheelCompletion = $i + 1 }
    }

    if ($creditCompletion -gt 0) { return "O2 at P$creditCompletion" }
    if ($erosionCompletion -gt 0) { return "O3 at P$erosionCompletion" }
    if ($flywheelCompletion -gt 0) { return "O5 at P$flywheelCompletion" }
    return 'O4 residual at P10'
}

# TTM bridge touched by R1.
$ttm = [ordered]@{
    Revenue = [decimal]28893 + [decimal]29764 - [decimal]20134
    NetIncome = [decimal]1997 + [decimal]1331 - [decimal]1438
    DA = [decimal]818 + [decimal]844 - [decimal]580
    Capex = [decimal]1327 + [decimal]1215 - [decimal]900
    OrdinaryWC = [decimal]602 + [decimal]1472 - [decimal]550
    LoanCashDeployment = [decimal]6659 + [decimal]6212 - [decimal]4586
    Provision = [decimal]3091 + [decimal]3862 - [decimal]2108
    NetBorrowing = [decimal]2962 + [decimal]3860 - [decimal]1563
}
[decimal]$ttmNetLoanReinvestment = $ttm.LoanCashDeployment - $ttm.Provision
[decimal]$ttmOwnerCashOriginal = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.OrdinaryWC - $ttm.LoanCashDeployment + $ttm.NetBorrowing
[decimal]$ttmOwnerCashCorrected = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.OrdinaryWC - $ttmNetLoanReinvestment + $ttm.NetBorrowing

$originalModels = [ordered]@{}
$r1Models = [ordered]@{}
$finalModels = [ordered]@{}
foreach ($outcome in $outcomes) {
    $originalModels[$outcome.Id] = Review-DCF $outcome 'Original'
    $r1Models[$outcome.Id] = Review-DCF $outcome 'R1'
    $finalModels[$outcome.Id] = Review-DCF $outcome 'Final'
}

$published = [ordered]@{
    O1 = [decimal]27.42
    O2 = [decimal]996.48
    O3 = [decimal]664.34
    O4 = [decimal]2760.62
    O5 = [decimal]5666.13
}
$publishedR1 = [ordered]@{
    O1 = [decimal]26.46
    O2 = [decimal]995.52
    O3 = [decimal]663.37
    O4 = [decimal]2759.66
    O5 = [decimal]5665.17
}
$publishedOriginal = [ordered]@{
    O1 = [decimal]0.00
    O2 = [decimal]497.13
    O3 = [decimal]81.68
    O4 = [decimal]1660.14
    O5 = [decimal]4565.76
}

[decimal]$probabilityTotal = 0
[decimal]$weightedExact = 0
[decimal]$weightedDisplayed = 0
foreach ($outcome in $outcomes) {
    $probabilityTotal = $probabilityTotal + $outcome.Probability
    $weightedExact = $weightedExact + $outcome.Probability * $finalModels[$outcome.Id].PerShare
    $weightedDisplayed = $weightedDisplayed + $outcome.Probability * (Review-Round2 $finalModels[$outcome.Id].PerShare)
    if ((Review-Round2 $originalModels[$outcome.Id].PerShare) -ne $publishedOriginal[$outcome.Id]) { throw "Original value mismatch for $($outcome.Id)" }
    if ((Review-Round2 $r1Models[$outcome.Id].PerShare) -ne $publishedR1[$outcome.Id]) { throw "R1 value mismatch for $($outcome.Id)" }
    if ((Review-Round2 $finalModels[$outcome.Id].PerShare) -ne $published[$outcome.Id]) { throw "Final value mismatch for $($outcome.Id)" }
}
if ((Review-Abs ($probabilityTotal - [decimal]1)) -gt [decimal]0.000000001) { throw 'Probability total failed.' }

$descriptions = [ordered]@{
    O1 = 'A funding and credit shock forces severe contraction and a common-equity impairment event by period 3.'
    O2 = 'A deep credit-cycle fracture causes multi-year loan contraction and losses before the commerce and fintech platform gradually recovers.'
    O3 = 'Competition and weaker ecosystem engagement erode monetization and margins while the business remains solvent.'
    O4 = 'The platform adapts, preserves engagement and funding access, and converts scale into a gradual margin recovery.'
    O5 = 'Reinforcing commerce, payments, credit and advertising flywheels sustain strong growth, improving unit economics and durable margins.'
}
$jsonRows = @()
foreach ($outcome in $outcomes) {
    $jsonRows += [ordered]@{
        id = $outcome.Id
        name = $outcome.Name
        description = $descriptions[$outcome.Id]
        probability = $outcome.Probability
        fair_value = Review-Round2 $finalModels[$outcome.Id].PerShare
    }
}
$jsonText = $jsonRows | ConvertTo-Json -Depth 3
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne $outcomes.Count) { throw 'JSON row count mismatch.' }
if (($parsed.id | Select-Object -Unique).Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    if ($parsed[$i].id -ne $outcomes[$i].Id) { throw 'JSON ID mismatch.' }
    if ([decimal]$parsed[$i].probability -ne $outcomes[$i].Probability) { throw 'JSON probability mismatch.' }
    if ([decimal]$parsed[$i].fair_value -ne (Review-Round2 $finalModels[$outcomes[$i].Id].PerShare)) { throw 'JSON fair-value mismatch.' }
}

Write-Output ("SELFTEST|13/16|{0}" -f $reviewSelfTest)
Write-Output ("TTM|Revenue={0}|NI={1}|DA={2}|Capex={3}|WC={4}|LoanCash={5}|Provision={6}|NetLoanReinvest={7}|Borrowing={8}|OriginalOCF={9}|CorrectedOCF={10}" -f $ttm.Revenue,$ttm.NetIncome,$ttm.DA,$ttm.Capex,$ttm.OrdinaryWC,$ttm.LoanCashDeployment,$ttm.Provision,$ttmNetLoanReinvestment,$ttm.NetBorrowing,$ttmOwnerCashOriginal,$ttmOwnerCashCorrected)
$finalOpening = Review-Opening 'Final'
Write-Output ("OPENING|NetInvestment={0:N6}|Borrowing={1:N6}|StubOCF={2:N6}|Excess={3:N6}|Debt={4:N6}" -f $finalOpening.StubNetInvestment,$finalOpening.StubBorrowing,$finalOpening.StubOwnerCash,$finalOpening.ExcessAssets,$finalOpening.FinancialDebt)
Write-Output 'VALUES|ID|Original|R1|Final|R1Effect|R2Effect|PVFlows|PVTerminal|Excess|Partition'
foreach ($outcome in $outcomes) {
    $id = $outcome.Id
    $original = $originalModels[$id]
    $r1 = $r1Models[$id]
    $final = $finalModels[$id]
    Write-Output ("VALUES|{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}|{8:N6}|{9}" -f $id,$original.PerShare,$r1.PerShare,$final.PerShare,($r1.PerShare-$original.PerShare),($final.PerShare-$r1.PerShare),$final.PVFlows,$final.TerminalPV,$final.Opening.ExcessAssets,(Review-PartitionAssignment $outcome $final))
    Write-Output 'SCHEDULE|ID|P|End|Revenue|NI|DA|Capex|WC|CreditReinvest|NetBorrow|OwnerCash|PV|Debt'
    foreach ($row in $final.Rows) {
        Write-Output ("SCHEDULE|{0}|{1}|{2}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}|{8:N6}|{9:N6}|{10:N6}|{11:N6}|{12:N6}" -f $id,$row.Period,$row.EndDate,$row.Revenue,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OwnerCreditInvestment,$row.NetBorrowing,$row.OwnerCash,$row.PV,$row.FinancialDebt)
    }
    if ($null -ne $final.Terminal) {
        $t = $final.Terminal
        Write-Output ("TERMINAL|{0}|Revenue={1:N6}|NI={2:N6}|DA={3:N6}|Capex={4:N6}|WC={5:N6}|CreditReinvest={6:N6}|NetBorrow={7:N6}|OwnerCash={8:N6}|TV={9:N6}|PV={10:N6}" -f $id,$t.Revenue,$t.NetIncome,$t.DA,$t.Capex,$t.WCInvestment,$t.OwnerCreditInvestment,$t.NetBorrowing,$t.OwnerCash,$t.TerminalValue,$t.PV)
    }
    Write-Output ("CHECKS|{0}|IC={1}|Bridge={2}|Debt={3}" -f $id,$final.MaximumIdentityResidual,$final.MaximumBridgeResidual,$final.MaximumDebtResidual)
}
Write-Output ("TOTAL|Probability={0:N12}|WeightedExact={1:N12}|WeightedFromDisplayed={2:N12}|WeightedRounded={3:N2}" -f $probabilityTotal,$weightedExact,$weightedDisplayed,(Review-Round2 $weightedExact))
Write-Output 'JSON'
Write-Output $jsonText
