$ErrorActionPreference = 'Stop'

# Independent audit of the MELI outcome DCF. Amounts are USD millions except
# per-share values. The original file is dot-sourced only to recover the stated
# outcome-driver arrays; none of its schedule or valuation functions are used
# in the independent recomputation below.
[decimal]$auditSelfTest = [decimal]11 / [decimal]8
if ($auditSelfTest -ne [decimal]1.375) { throw 'Decimal arithmetic self-test failed.' }

$null = . "$PSScriptRoot\03-model-dcf.ps1"

function Audit-DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = [decimal]1
    for ($i = 1; $i -le $period; $i++) {
        $factor *= ([decimal]1 + $rate)
    }
    return $factor
}

function Audit-RevenueSeries($outcome) {
    [decimal]$gmv = $q3AnnualGMV * ($q4FutureFraction * $outcome.GMVQ4Factor + $nextYearFraction * $outcome.GMVNextFactor)
    [decimal]$tpv = $q3AnnualTPV * ($q4FutureFraction * $outcome.TPVQ4Factor + $nextYearFraction * $outcome.TPVNextFactor)
    $result = @()
    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $gmv *= ([decimal]1 + $outcome.BuyerGrowth[$i - 1]) * ([decimal]1 + $outcome.FrequencyGrowth[$i - 1]) * ([decimal]1 + $outcome.PriceGrowth[$i - 1])
            $tpv *= ([decimal]1 + $outcome.MAUGrowth[$i - 1]) * ([decimal]1 + $outcome.TPVPerMAUGrowth[$i - 1])
        }
        [decimal]$commerce = $gmv * $outcome.CommerceMonetization[$i]
        [decimal]$fintech = $tpv * $outcome.FintechMonetization[$i]
        $result += [pscustomobject]@{
            GMV = $gmv; TPV = $tpv; Commerce = $commerce; Fintech = $fintech
            Revenue = $commerce + $fintech
        }
    }
    return $result
}

function Audit-Opening([string]$stubMode) {
    # Common 39-day estimate for October 1-November 8, 2026.
    [decimal]$gross = $startingGrossLoans * ([decimal]1 + $commonStubLoanGrowth * $stubFraction)
    [decimal]$allowance = $gross * $startingAllowanceRatio
    [decimal]$netLoans = $gross - $allowance
    [decimal]$funding = $netLoans * $startingFundingShare
    [decimal]$fixedAssets = $startingFixedAssets + ($q3AnnualCapex - $q3AnnualDA) * $stubFraction
    [decimal]$ordinaryCapital = $startingOrdinaryCapital + $ttmOrdinaryWCInvestment * $stubFraction
    [decimal]$writeoffs = $startingGrossLoans * $commonStubWriteoffRate * $stubFraction

    if ($stubMode -eq 'Modeled') {
        [decimal]$cashLoanInvestment = ($netLoans - $startingNetLoans) + $writeoffs
        [decimal]$ownerCreditInvestment = $cashLoanInvestment - ($funding - $assetLinkedFunding)
        [decimal]$netInvestment = ($q3AnnualCapex - $q3AnnualDA + $ttmOrdinaryWCInvestment) * $stubFraction + $ownerCreditInvestment
        [decimal]$borrowing = $lenderShare * $netInvestment
        [decimal]$stubOwnerCash = [decimal]0
        [decimal]$valuationDateExcess = $excessAssets
    }
    else {
        # Net income has already absorbed CECL. Therefore the balance-sheet
        # reinvestment is the change in loans net of the loss allowance, less
        # the change in asset-linked funding. This is algebraically identical
        # to adding provision back and deducting gross loan cash deployment
        # when the allowance roll-forward reconciles.
        [decimal]$stubNetIncome = ([decimal]448 * [decimal]4) * $stubFraction
        [decimal]$ownerCreditInvestment = ($netLoans - $startingNetLoans) - ($funding - $assetLinkedFunding)
        [decimal]$netInvestment = ($q3AnnualCapex - $q3AnnualDA + $ttmOrdinaryWCInvestment) * $stubFraction + $ownerCreditInvestment
        [decimal]$borrowing = $lenderShare * $netInvestment
        [decimal]$estimatedStubOwnerCash = $stubNetIncome - $netInvestment + $borrowing
        if ($stubMode -eq 'CorrectNoCash') {
            $stubOwnerCash = [decimal]0
            $valuationDateExcess = $excessAssets
        }
        else {
            $stubOwnerCash = $estimatedStubOwnerCash
            $valuationDateExcess = $excessAssets + $stubOwnerCash
        }
        $cashLoanInvestment = $netLoans - $startingNetLoans
    }

    [decimal]$operatingIC = $fixedAssets + $ordinaryCapital + $netLoans - $funding
    return [pscustomobject]@{
        GrossLoans = $gross; Allowance = $allowance; NetLoans = $netLoans; Funding = $funding
        FixedAssets = $fixedAssets; OrdinaryCapital = $ordinaryCapital; OperatingIC = $operatingIC
        FinancialDebt = $coreFinancialDebt + $borrowing; StubNetInvestment = $netInvestment
        StubBorrowing = $borrowing; StubOwnerCash = $stubOwnerCash; ExcessAssets = $valuationDateExcess
        CashLoanInvestment = $cashLoanInvestment; OwnerCreditInvestment = $ownerCreditInvestment
    }
}

function Audit-Scenario($outcome, [string]$creditMode, [string]$stubMode, [decimal]$rate, [bool]$zeroNetBorrowing = $false) {
    $revenueSeries = Audit-RevenueSeries $outcome
    $opening = Audit-Opening $stubMode
    [decimal]$openingGross = $opening.GrossLoans
    [decimal]$openingAllowance = $opening.Allowance
    [decimal]$openingNet = $opening.NetLoans
    [decimal]$openingFunding = $opening.Funding
    [decimal]$openingFixed = $opening.FixedAssets
    [decimal]$openingOrdinary = $opening.OrdinaryCapital
    [decimal]$openingDebt = $opening.FinancialDebt
    [decimal]$priorRevenue = $q3AnnualRevenue
    [decimal]$pvFlows = 0
    $rows = @()
    [int]$maxPeriod = if ($outcome.EventPeriod -gt 0) { $outcome.EventPeriod - 1 } else { 10 }

    for ($i = 0; $i -lt $maxPeriod; $i++) {
        [int]$period = $i + 1
        [decimal]$revenue = $revenueSeries[$i].Revenue
        [decimal]$creditRevenue = $revenueSeries[$i].Fintech * $outcome.CreditRevenueShare[$i]
        [decimal]$provision = $creditRevenue * $outcome.ProvisionRate[$i]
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
        [decimal]$fundingChange = $funding - $openingFunding

        if ($creditMode -eq 'Modeled') {
            [decimal]$cashLoanInvestment = ($netLoans - $openingNet) + $writeoffs
            [decimal]$ownerCreditInvestment = $cashLoanInvestment - $fundingChange
        }
        else {
            # NI is after CECL; use the change in the net loan asset, less the
            # change in asset-linked operating funding. This avoids deducting
            # the same expected credit loss again as a write-off replacement.
            $cashLoanInvestment = $netLoans - $openingNet
            $ownerCreditInvestment = $cashLoanInvestment - $fundingChange
        }

        [decimal]$netInvestment = $capex - $da + $wc + $ownerCreditInvestment
        [decimal]$netBorrowing = if ($zeroNetBorrowing) { [decimal]0 } else { $outcome.LenderSharePath[$i] * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $ownerCreditInvestment + $netBorrowing
        [decimal]$fixedAssets = $openingFixed + $capex - $da
        [decimal]$ordinaryCapital = $openingOrdinary + $wc
        [decimal]$operatingIC = $fixedAssets + $ordinaryCapital + $netLoans - $funding
        [decimal]$debt = $openingDebt + $netBorrowing
        [decimal]$pv = $ownerCash / (Audit-DiscountFactor $rate $period)
        $pvFlows += $pv
        [decimal]$allowanceOther = $allowance - $openingAllowance - $provision + $writeoffs
        [decimal]$nopat = $ebit * ([decimal]1 - $outcome.TaxRate[$i])

        $rows += [pscustomobject]@{
            Period = $period; EndDate = $valuationDate.AddYears($period).AddDays(-1).ToString('yyyy-MM-dd')
            GMV = $revenueSeries[$i].GMV; TPV = $revenueSeries[$i].TPV
            CommerceRevenue = $revenueSeries[$i].Commerce; FintechRevenue = $revenueSeries[$i].Fintech
            Revenue = $revenue; EBIT = $ebit; Interest = $interest; Tax = $tax; NetIncome = $netIncome
            Provision = $provision; DA = $da; Capex = $capex; WCInvestment = $wc
            GrossLoans = $gross; Allowance = $allowance; NetLoans = $netLoans; LinkedFunding = $funding
            Writeoffs = $writeoffs; CashLoanInvestment = $cashLoanInvestment
            OwnerCreditInvestment = $ownerCreditInvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCash = $ownerCash; OwnerCashMargin = $ownerCash / $revenue
            FixedAssets = $fixedAssets; OrdinaryCapital = $ordinaryCapital; OperatingIC = $operatingIC
            FinancialDebt = $debt; NOPAT = $nopat; PV = $pv; AllowanceOther = $allowanceOther
        }

        $openingGross = $gross; $openingAllowance = $allowance; $openingNet = $netLoans
        $openingFunding = $funding; $openingFixed = $fixedAssets; $openingOrdinary = $ordinaryCapital
        $openingDebt = $debt; $priorRevenue = $revenue
    }

    [decimal]$terminalPV = 0
    $terminal = $null
    if ($outcome.EventPeriod -eq 0) {
        $last = $rows[9]
        [decimal]$g = $outcome.TerminalGrowth
        [decimal]$revenue = $last.Revenue * ([decimal]1 + $g)
        [decimal]$commerce = $last.CommerceRevenue * ([decimal]1 + $g)
        [decimal]$fintech = $last.FintechRevenue * ([decimal]1 + $g)
        [decimal]$creditRevenue = $fintech * $outcome.CreditRevenueShare[9]
        [decimal]$provision = $creditRevenue * $outcome.ProvisionRate[9]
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
        [decimal]$fundingChange = $funding - $last.LinkedFunding
        if ($creditMode -eq 'Modeled') {
            [decimal]$cashLoanInvestment = ($netLoans - $last.NetLoans) + $writeoffs
            [decimal]$ownerCreditInvestment = $cashLoanInvestment - $fundingChange
        }
        else {
            $cashLoanInvestment = $netLoans - $last.NetLoans
            $ownerCreditInvestment = $cashLoanInvestment - $fundingChange
        }
        [decimal]$netInvestment = $capex - $da + $wc + $ownerCreditInvestment
        [decimal]$netBorrowing = if ($zeroNetBorrowing) { [decimal]0 } else { $outcome.LenderSharePath[9] * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $ownerCreditInvestment + $netBorrowing
        [decimal]$tv = $ownerCash / ($rate - $g)
        $terminalPV = $tv / (Audit-DiscountFactor $rate 10)
        [decimal]$terminalNOPAT = $ebit * ([decimal]1 - $outcome.TaxRate[9])
        [decimal]$reinvestmentRate = $netInvestment / $terminalNOPAT
        [decimal]$cashRONIC = if ($reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { [decimal]0 }
        [decimal]$fixedAssets = $last.FixedAssets + $capex - $da
        [decimal]$ordinaryCapital = $last.OrdinaryCapital + $wc
        [decimal]$operatingIC = $fixedAssets + $ordinaryCapital + $netLoans - $funding
        [decimal]$bsRONIC = ($terminalNOPAT - $last.NOPAT) / ($operatingIC - $last.OperatingIC)
        [decimal]$allowanceOther = $allowance - $last.Allowance - $provision + $writeoffs
        $terminal = [pscustomobject]@{
            Revenue = $revenue; Growth = $g; Provision = $provision; NetIncome = $netIncome
            DA = $da; Capex = $capex; WCInvestment = $wc; GrossLoans = $gross
            Allowance = $allowance; NetLoans = $netLoans; LinkedFunding = $funding
            Writeoffs = $writeoffs; OwnerCreditInvestment = $ownerCreditInvestment
            NetInvestment = $netInvestment; NetBorrowing = $netBorrowing; OwnerCash = $ownerCash
            OwnerCashMargin = $ownerCash / $revenue; TerminalValue = $tv; PV = $terminalPV
            NOPAT = $terminalNOPAT; ReinvestmentRate = $reinvestmentRate; CashRONIC = $cashRONIC
            OperatingIC = $operatingIC; BalanceSheetRONIC = $bsRONIC; AllowanceOther = $allowanceOther
        }
    }

    [decimal]$unflooredEquity = $opening.ExcessAssets + $pvFlows + $terminalPV
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    return [pscustomobject]@{
        Outcome = $outcome; Opening = $opening; Rows = $rows; Terminal = $terminal
        PVFlows = $pvFlows; TerminalPV = $terminalPV; UnflooredEquity = $unflooredEquity
        Equity = $equity; PerShare = $equity / $sharesMillions
    }
}

function Audit-PreFade($outcome, $model, [string]$creditMode) {
    if ($outcome.EventPeriod -gt 0) { return $null }
    $p8 = $model.Rows[7]
    $p7 = $model.Rows[6]
    [decimal]$growth = $p8.Revenue / $p7.Revenue - [decimal]1
    if ($growth -ge $equityHurdle) { return [pscustomobject]@{ Valid = $false; Growth = $growth } }
    $last = $model.Rows[9]
    [decimal]$revenue = $last.Revenue * ([decimal]1 + $growth)
    [decimal]$fintech = $last.FintechRevenue * ([decimal]1 + $growth)
    [decimal]$provision = $fintech * $outcome.CreditRevenueShare[7] * $outcome.ProvisionRate[7]
    [decimal]$ebit = $revenue * $outcome.OperatingMargin[7]
    [decimal]$interest = $last.FinancialDebt * $outcome.InterestRate[7]
    [decimal]$pretax = $ebit - $interest
    [decimal]$tax = if ($pretax -gt 0) { $pretax * $outcome.TaxRate[7] } else { [decimal]0 }
    [decimal]$ni = $pretax - $tax
    [decimal]$da = $revenue * $outcome.DARate[7]
    [decimal]$capex = $revenue * $outcome.CapexRate[7]
    [decimal]$wc = ($revenue - $last.Revenue) * $outcome.WCRate[7]
    [decimal]$gross = $last.GrossLoans * ([decimal]1 + $outcome.LoanGrowth[7])
    [decimal]$allowance = $gross * $outcome.AllowanceRate[7]
    [decimal]$netLoans = $gross - $allowance
    [decimal]$funding = $netLoans * $outcome.FundingShare[7]
    [decimal]$writeoffs = $last.GrossLoans * $outcome.WriteoffRate[7]
    if ($creditMode -eq 'Modeled') {
        [decimal]$ownerCredit = ($netLoans - $last.NetLoans) + $writeoffs - ($funding - $last.LinkedFunding)
    }
    else {
        $ownerCredit = ($netLoans - $last.NetLoans) - ($funding - $last.LinkedFunding)
    }
    [decimal]$netInvestment = $capex - $da + $wc + $ownerCredit
    [decimal]$borrowing = $outcome.LenderSharePath[7] * $netInvestment
    [decimal]$ownerCash = $ni + $da - $capex - $wc - $ownerCredit + $borrowing
    [decimal]$pv = ($ownerCash / ($equityHurdle - $growth)) / (Audit-DiscountFactor $equityHurdle 10)
    [decimal]$equity = $model.Opening.ExcessAssets + $model.PVFlows + $pv
    return [pscustomobject]@{ Valid = $true; Growth = $growth; OwnerCash = $ownerCash; PerShare = $equity / $sharesMillions }
}

# Independently rebuild the TTM baseline and its cash bridge.
$ttmInputs = [ordered]@{
    Revenue = @([decimal]28893, [decimal]29764, [decimal]20134)
    NetIncome = @([decimal]1997, [decimal]1331, [decimal]1438)
    DA = @([decimal]818, [decimal]844, [decimal]580)
    Capex = @([decimal]1327, [decimal]1215, [decimal]900)
    WCInvestment = @([decimal]602, [decimal]1472, [decimal]550)
    LoanCashInvestment = @([decimal]6659, [decimal]6212, [decimal]4586)
    Provision = @([decimal]3091, [decimal]3862, [decimal]2108)
    NetBorrowing = @([decimal]2962, [decimal]3860, [decimal]1563)
}
$ttmResult = [ordered]@{}
foreach ($entry in $ttmInputs.GetEnumerator()) {
    $ttmResult[$entry.Key] = $entry.Value[0] + $entry.Value[1] - $entry.Value[2]
}
[decimal]$reportedBridge = $ttmResult.NetIncome + $ttmResult.DA - $ttmResult.Capex - $ttmResult.WCInvestment - $ttmResult.LoanCashInvestment + $ttmResult.NetBorrowing
[decimal]$correctBridge = $reportedBridge + $ttmResult.Provision

# Screening estimate for the unresolved excess-asset-income overlap. It is not
# applied because the filing does not allocate operating investment income to
# excess versus regulatory/customer-fund balances.
[decimal]$excessPretaxIncomeEstimate = $excessAssets * $treasury10Y
$excessIncomeEffects = [ordered]@{}
[decimal]$excessIncomeWeightedEffect = 0
foreach ($outcome in $outcomes) {
    [decimal]$afterTaxIncome = $excessPretaxIncomeEstimate * ([decimal]1 - $outcome.TaxRate[0])
    if ($outcome.EventPeriod -gt 0) {
        [decimal]$pvIncome = 0
        for ($p = 1; $p -lt $outcome.EventPeriod; $p++) {
            $pvIncome += $afterTaxIncome / (Audit-DiscountFactor $equityHurdle $p)
        }
    }
    else {
        $pvIncome = $afterTaxIncome / $equityHurdle
    }
    [decimal]$perShareEffect = -$pvIncome / $sharesMillions
    $excessIncomeEffects[$outcome.Id] = $perShareEffect
    $excessIncomeWeightedEffect += $outcome.Probability * $perShareEffect
}

$audit = [ordered]@{}
[decimal]$probabilityTotal = 0
[decimal]$modeledWeighted = 0
[decimal]$recomputedWeighted = 0
[decimal]$r1Weighted = 0
[decimal]$finalWeighted = 0

foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $reproduced = Audit-Scenario $outcome 'Modeled' 'Modeled' $equityHurdle
    $r1 = Audit-Scenario $outcome 'Corrected' 'CorrectNoCash' $equityHurdle
    $final = Audit-Scenario $outcome 'Corrected' 'Corrected' $equityHurdle
    $lowRate = Audit-Scenario $outcome 'Corrected' 'Corrected' ($equityHurdle - [decimal]0.01)
    $highRate = Audit-Scenario $outcome 'Corrected' 'Corrected' ($equityHurdle + [decimal]0.01)
    $zeroBorrow = Audit-Scenario $outcome 'Corrected' 'Corrected' $equityHurdle $true
    $preFade = Audit-PreFade $outcome $final 'Corrected'
    $audit[$outcome.Id] = [pscustomobject]@{
        Reproduced = $reproduced; R1 = $r1; Final = $final; LowRate = $lowRate; HighRate = $highRate; ZeroBorrow = $zeroBorrow; PreFade = $preFade
    }
    $modeledWeighted += $outcome.Probability * $models[$outcome.Id].Base.PerShare
    $recomputedWeighted += $outcome.Probability * $reproduced.PerShare
    $r1Weighted += $outcome.Probability * $r1.PerShare
    $finalWeighted += $outcome.Probability * $final.PerShare
}

Write-Output 'AUDIT CONSTANTS'
Write-Output ("Self-test 11/8={0}; r={1:P6}; probabilities={2:N12}; 53+312={3} days" -f $auditSelfTest,$equityHurdle,$probabilityTotal,($q4FutureFraction*365+$nextYearFraction*365))
Write-Output ("TTM revenue={0}; NI={1}; DA={2}; capex={3}; WC={4}; loan cash={5}; provision={6}; net borrowing={7}" -f $ttmResult.Revenue,$ttmResult.NetIncome,$ttmResult.DA,$ttmResult.Capex,$ttmResult.WCInvestment,$ttmResult.LoanCashInvestment,$ttmResult.Provision,$ttmResult.NetBorrowing)
Write-Output ("TTM bridge as modeled={0}; corrected={1}" -f $reportedBridge,$correctBridge)
Write-Output ("Unapplied excess-income screen: pretax annual={0:N6}; O1={1:N6}/sh; O2={2:N6}/sh; O3={3:N6}/sh; O4={4:N6}/sh; O5={5:N6}/sh; weighted={6:N6}/sh" -f $excessPretaxIncomeEstimate,$excessIncomeEffects.O1,$excessIncomeEffects.O2,$excessIncomeEffects.O3,$excessIncomeEffects.O4,$excessIncomeEffects.O5,$excessIncomeWeightedEffect)

Write-Output "`nWORKINGS"
Write-Output 'Outcome|Published|Independent reproduction|R1 corrected credit|Final incl stub|R1 effect|R2 effect|Total effect'
foreach ($outcome in $outcomes) {
    $a = $audit[$outcome.Id]
    [decimal]$published = $models[$outcome.Id].Base.PerShare
    Write-Output ("{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}" -f $outcome.Id,$published,$a.Reproduced.PerShare,$a.R1.PerShare,$a.Final.PerShare,($a.R1.PerShare-$a.Reproduced.PerShare),($a.Final.PerShare-$a.R1.PerShare),($a.Final.PerShare-$a.Reproduced.PerShare))
}
Write-Output ("Weighted|{0:N6}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}" -f $modeledWeighted,$recomputedWeighted,$r1Weighted,$finalWeighted,($r1Weighted-$recomputedWeighted),($finalWeighted-$r1Weighted),($finalWeighted-$recomputedWeighted))

Write-Output "`nSTUB"
$modeledOpening = Audit-Opening 'Modeled'
$correctOpening = Audit-Opening 'Corrected'
Write-Output ("Modeled: investment={0:N6}; borrowing={1:N6}; owner cash not rolled=0; excess={2:N6}; debt={3:N6}" -f $modeledOpening.StubNetInvestment,$modeledOpening.StubBorrowing,$modeledOpening.ExcessAssets,$modeledOpening.FinancialDebt)
Write-Output ("Correct: investment={0:N6}; borrowing={1:N6}; owner cash={2:N6}; excess={3:N6}; debt={4:N6}" -f $correctOpening.StubNetInvestment,$correctOpening.StubBorrowing,$correctOpening.StubOwnerCash,$correctOpening.ExcessAssets,$correctOpening.FinancialDebt)

foreach ($outcome in $outcomes) {
    $model = $audit[$outcome.Id].Final
    Write-Output ("`n{0} CORRECTED VALUE: PV flows={1:N6}; PV terminal={2:N6}; excess={3:N6}; equity={4:N6}; per share={5:N6}; r-100={6:N6}; r+100={7:N6}; zeroBorrow={8:N6}" -f $outcome.Id,$model.PVFlows,$model.TerminalPV,$model.Opening.ExcessAssets,$model.Equity,$model.PerShare,$audit[$outcome.Id].LowRate.PerShare,$audit[$outcome.Id].HighRate.PerShare,$audit[$outcome.Id].ZeroBorrow.PerShare)
    Write-Output 'P|Revenue|NI|Provision|OwnerCreditReinvest|NetBorrowing|OwnerCash|PV|OperatingIC|Debt|AllowanceOther'
    foreach ($row in $model.Rows) {
        Write-Output ("{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}" -f $row.Period,$row.Revenue,$row.NetIncome,$row.Provision,$row.OwnerCreditInvestment,$row.NetBorrowing,$row.OwnerCash,$row.PV,$row.OperatingIC,$row.FinancialDebt,$row.AllowanceOther)
    }
    if ($null -ne $model.Terminal) {
        $t = $model.Terminal
        [decimal]$impliedWriteoffs = $t.Writeoffs - $t.AllowanceOther
        [decimal]$impliedWriteoffRate = $impliedWriteoffs / $model.Rows[9].GrossLoans
        Write-Output ("Terminal|Revenue={0:N3}|Provision={1:N3}|CreditReinvest={2:N3}|NetInvestment={3:N3}|Borrowing={4:N3}|OwnerCash={5:N3}|TV={6:N3}|PV={7:N3}|RR={8:P6}|CashRONIC={9:P6}|BSRONIC={10:P6}|AllowanceOther={11:N3}|StatedWriteoffs={12:N3}|ImpliedWriteoffs={13:N3}|ImpliedRate={14:P6}" -f $t.Revenue,$t.Provision,$t.OwnerCreditInvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,$t.TerminalValue,$t.PV,$t.ReinvestmentRate,$t.CashRONIC,$t.BalanceSheetRONIC,$t.AllowanceOther,$t.Writeoffs,$impliedWriteoffs,$impliedWriteoffRate)
        if ($model.Outcome.EventPeriod -eq 0) {
            $pf = $audit[$outcome.Id].PreFade
            if ($pf.Valid) { Write-Output ("PreFade P8 held|growth={0:P6}|OwnerCash={1:N3}|PerShare={2:N3}" -f $pf.Growth,$pf.OwnerCash,$pf.PerShare) }
            else { Write-Output ("PreFade P8 held|invalid growth={0:P6}" -f $pf.Growth) }
        }
    }

    [decimal]$maxICDiff = 0
    [decimal]$maxBorrowDiff = 0
    foreach ($row in $model.Rows) {
        [decimal]$icDiff = $row.OperatingIC - ($row.FixedAssets + $row.OrdinaryCapital + $row.NetLoans - $row.LinkedFunding)
        if ($icDiff -lt 0) { $icDiff = -$icDiff }
        if ($icDiff -gt $maxICDiff) { $maxICDiff = $icDiff }
        [decimal]$borrowDiff = $row.NetBorrowing - $row.NetInvestment * $outcome.LenderSharePath[$row.Period - 1]
        if ($borrowDiff -lt 0) { $borrowDiff = -$borrowDiff }
        if ($borrowDiff -gt $maxBorrowDiff) { $maxBorrowDiff = $borrowDiff }
    }
    $partition = Get-PartitionRows $outcome $model
    Write-Output ("Checks|max IC identity diff={0}|max borrowing formula diff={1}|P10 assignment={2}" -f $maxICDiff,$maxBorrowDiff,$partition[9].Assignment)
}

Write-Output "`nFINAL VALUES"
foreach ($outcome in $outcomes) {
    $v = $audit[$outcome.Id].Final.PerShare
    Write-Output ("{0}|{1}|{2:P2}|{3:N6}|weighted={4:N6}" -f $outcome.Id,$outcome.Name,$outcome.Probability,$v,($outcome.Probability*$v))
}
Write-Output ("Weighted corrected value={0:N6}" -f $finalWeighted)
