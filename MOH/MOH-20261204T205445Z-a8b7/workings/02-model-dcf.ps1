param(
    [switch]$SummaryOnly,
    [switch]$PreEvidence,
    [switch]$WriteSchedules
)

$ErrorActionPreference = 'Stop'

# USD millions, except average covered lives (millions), unit premiums, decimals and per-share values.
# Treasury daily nominal 10-year and Damodaran Dec 1 adjusted-payout premium.
$treasuryRate = [decimal]'0.0508'
$equityRiskPremium = [decimal]'0.0462'
$terminalGrowth = [decimal]'0.0325'
$shares = [decimal]'52.5'
$valuationDate = [datetime]'2026-12-04'
$lastBalanceDate = [datetime]'2026-09-30'
$fiscalYearEnd = [datetime]'2026-12-31'
$holdcoCashAndInvestments = [decimal]608
$holdcoOperatingMinimum = [decimal]500
$statutoryTax = [decimal]'0.25'
$stateLossesAvailable = [decimal]122
$estimatedStateTaxRate = [decimal]'0.03'
$federalLossLimit = [decimal]'0.8'
$federalTaxRate = [decimal]'0.21'
$market2036 = [decimal]69
$startingPremium = [decimal]41588
$startingMedicalCost = [decimal]38565
$otherServiceMargin = [decimal]'0.10'
$runoffRecoveryYear = 2
$recovery = @{ ReceivablesRate = [decimal]'0.90'; PrepaidsRate = [decimal]'0.35'; PropertyRate = [decimal]'0.35';
    OtherRate = [decimal]'0.40'; NetFranchise = [decimal]250; IncrementalRunoffCost = [decimal]1400 }

# Reported September balances. The current finance lease component uses FY25's last separately disclosed $25m.
$sep = @{ Portfolio = 8924; Receivables = 3359; Prepaids = 576; Property = 324; Intangibles = 2073
    DeferredTax = 267; OtherAssets = 129; Claims = 4988; GovernmentPayable = 1141; AccountsPayable = 1183
    DeferredRevenue = 82; OperatingLongLiabilities = 153; Notes = 3771; LongFinanceLease = 179
    CurrentFinanceLease = 25; BookEquity = 4155 }
$equityHistory = [decimal[]](4215, 4496, 4069, 4155)
$financingHistory = [decimal[]](2406, 3141, 3975, 3975)
$historicalEBIT = [decimal[]](1707, 781, 172)
$holdcoExcessHistory = [decimal[]](0, 0, 0, 108)
$priorSeptemberOperatingCapital = [decimal]4191 + 3664 + 188 + 25

# Q4 2026 estimates calibrated to $42bn reported full-year guidance. Input text is parsed as decimal.
$q4 = [ordered]@{ Medicaid = [decimal]8950; Medicare = [decimal]1610; Marketplace = [decimal]567
    McaidMCR = [decimal]'0.9305'; McareMCR = [decimal]'0.945'; AcaMCR = [decimal]'0.960'
    Other = [decimal]23; MatchedTaxes = [decimal]540; PortfolioIncome = [decimal]100; Admin = [decimal]720
    PropertyDA = [decimal]30; IntangibleDA = [decimal]10; Capex = [decimal]27
    OtherOperatingExpense = [decimal]10; Interest = [decimal]53; TaxRate = [decimal]'0.28' }

# First row is the FY27 plan run rate, then each following row is a December 4 valuation year.
# Lives, annual premium for Medicaid, Medicare, and Marketplace; Other revenue; segment MCR percentages;
# G&A per premium in percent; capex per premium in percent; acquisitions; interest rate in percent.
$paths = @{
    A = @'
4.44 8520  .206 27300  .153 10300  100  92.10 92.20 91.00  7.02 .245   0  5.36
4.29 8900  .215 28000  .205 10500  110  91.65 91.80 90.40  7.08 .245   0  5.67
4.32 9220  .222 28200  .250 10700  120  91.10 91.40 89.80  7.06 .245  60  5.83
4.43 9500  .225 28400  .300 10850  130  90.75 91.00 89.25  7.03 .245  60  6.00
4.55 9750  .230 28600  .350 11000  140  90.45 90.75 88.70  6.99 .245  60  6.17
4.60 10100 .241 29500  .380 11300  150  90.30 90.45 88.50  6.94 .250  50  6.20
4.57 10400 .248 30400  .385 11500  155  90.45 90.55 88.70  6.97 .248  45  6.22
4.43 10650 .245 30800  .365 11700  155  90.50 90.60 88.80  7.00 .240  40  6.23
4.60 11150 .263 32700  .410 12300  170  90.55 90.65 88.85  7.01 .245  40  6.24
4.60 11550 .275 34000  .433 12700  180  90.65 90.80 89.00  7.02 .245  40  6.25
'@
    B = @'
4.44 8520  .206 27300  .153 10300  100  92.10 92.20 91.00  7.02 .245   0  5.36
4.64 9040  .224 28000  .215 10500  115  92.00 91.90 90.55  7.14 .290 100  5.67
4.86 9390  .244 28300  .275 10750  125  91.40 91.50 90.00  7.08 .305 180  5.83
5.13 9700  .257 28500  .340 10900  135  90.85 91.15 89.45  6.94 .300 200  6.00
5.40 10050 .274 28700  .395 11050  145  90.45 90.65 88.75  6.79 .285 150  6.17
5.61 10400 .297 29600  .420 11400  152  90.10 90.35 88.45  6.62 .275 130  6.20
5.72 10700 .304 30500  .432 11600  160  90.20 90.40 88.60  6.65 .265 100  6.22
5.68 10900 .300 31200  .415 11900  165  90.30 90.50 88.70  6.66 .250  80  6.23
6.06 11520 .332 33000  .475 12400  175  90.37 90.53 88.80  6.67 .250  65  6.24
6.10 11930 .343 34200  .495 12800  185  90.45 90.60 88.90  6.68 .250  60  6.25
'@
    C = @'
4.37 8420  .204 27200  .150 10300  100  92.55 92.25 91.30  7.12 .235   0  5.36
4.08 8710  .202 27600  .200 10400  105  92.75 92.30 90.80  7.21 .233   0  5.88
3.95 8890  .204 28000  .238 10550  110  92.60 92.05 90.35  7.27 .232   0  6.22
3.85 9050  .205 28300  .275 10700  115  92.45 91.85 90.13  7.26 .230   0  6.58
3.80 9220  .211 28500  .310 10900  120  92.30 91.60 90.05  7.23 .230  20  6.92
3.74 9520  .217 29200  .320 11200  120  92.21 91.36 89.90  7.20 .232  20  7.00
3.69 9770  .220 29900  .325 11400  120  92.23 91.40 89.95  7.23 .230  15  7.03
3.55 9980  .217 30000  .305 11600  115  92.25 91.45 90.00  7.30 .225  10  7.05
3.58 10560 .232 31300  .333 12100  120  92.29 91.50 90.05  7.27 .230  15  7.06
3.59 10900 .239 32300  .345 12500  120  92.35 91.55 90.15  7.25 .230  15  7.07
'@
    D = @'
4.44 8520  .206 27300  .153 10300  100  92.10 92.20 91.00  7.02 .245   0  5.36
4.20 8890  .204 27900  .190 10500  105  91.89 92.05 90.55  7.28 .235   0  5.80
3.91 9210  .188 28000  .218 10700  108  91.78 92.00 90.30  7.52 .225   0  6.19
3.58 9440  .177 28300  .245 10900  112  91.68 91.85 90.10  7.68 .220   0  6.58
3.37 9600  .171 28600  .263 11100  117  91.60 91.72 90.00  7.62 .222   0  6.98
3.26 9900  .168 29400  .269 11400  119  91.51 91.57 89.90  7.51 .228   0  7.08
3.19 10150 .166 30200  .266 11600  120  91.54 91.59 90.00  7.52 .225   0  7.12
3.04 10310 .158 30600  .245 11800  115  91.56 91.61 90.05  7.60 .215   0  7.15
3.09 10860 .159 32200  .269 12400  120  91.60 91.65 90.10  7.54 .225   0  7.16
3.10 11200 .161 33300  .279 12800  120  91.64 91.71 90.15  7.49 .230   0  7.17
'@
}
$propertiesDA = [decimal[]]('0.00250','0.00235','0.00226','0.00223','0.00221','0.00220','0.00220','0.00220','0.00220','0.00220')
$acquiredDA = [decimal[]](42, 38, 36, 34, 32, 30, 29, 28, 27, 26)
$portfolioYield = [decimal[]]('0.0450','0.0440','0.0430','0.0420','0.0410','0.0405','0.0400','0.0400','0.0400','0.0400')
$shockWeights = [decimal[]](0,0,0,0,0,0,'0.4',1,'0.289',0)
$probability = [ordered]@{ A = [decimal]'0.50'; B = [decimal]'0.20'; C = [decimal]'0.20'; D = [decimal]'0.08'; E = [decimal]'0.02' }
$p5Research = @{ A=[decimal]'53.67'; B=[decimal]'65.04'; C=[decimal]'42.51'; D=[decimal]'38.03' }
$p10Research = @{ A=[decimal]'71.92'; B=[decimal]'94.64'; C=[decimal]'50.30'; D=[decimal]'44.68' }

$baseInputs = @{
    MedicaidMCR = [decimal]0; Admin = [decimal]0; Membership = [decimal]1; Capitation = [decimal]1
    Buffer = [decimal]1; Growth = $terminalGrowth; Shock = [decimal]'0.045'
    Yield = [decimal]0; Tax = $statutoryTax; Spread = [decimal]0; Acquisition = [decimal]1
    DebtFraction = [decimal]1; Freeze = $false; RecoveryFactor = [decimal]1; NOLUse = $federalLossLimit
}
# Full-scenario revised assumptions are applied here once supported by the evidence.
$afterEvidence = @{ NOLUse = [decimal]'0.95' }
$ranges = @(
    @{ Key='MedicaidMCR'; Low=[decimal]'-0.005'; High=[decimal]'0.0075' }
    @{ Key='Admin'; Low=[decimal]'-0.003'; High=[decimal]'0.003' }
    @{ Key='Growth'; Low=[decimal]'0.025'; High=[decimal]'0.0425' }
    @{ Key='Membership'; Low=[decimal]'0.90'; High=[decimal]'1.10' }
    @{ Key='Capitation'; Low=[decimal]'0.92'; High=[decimal]'1.08' }
    @{ Key='Buffer'; Low=[decimal]'0.80'; High=[decimal]'1.25' }
    @{ Key='Shock'; Low=[decimal]'0.035'; High=[decimal]'0.0525' }
    @{ Key='Yield'; Low=[decimal]'-0.006'; High=[decimal]'0.006' }
    @{ Key='Tax'; Low=[decimal]'0.235'; High=[decimal]'0.28' }
    @{ Key='Spread'; Low=[decimal]'-0.0075'; High=[decimal]'0.01' }
    @{ Key='Acquisition'; Low=[decimal]'0.50'; High=[decimal]'1.50' }
    @{ Key='RecoveryFactor'; Low=[decimal]'0.75'; High=[decimal]'1.25' }
    @{ Key='NOLUse'; Low=[decimal]'0.80'; High=[decimal]'1.00' }
)

function Assert-Near ([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt [decimal]'0.00001') {
        throw "$Label failed: got $Actual, expected $Expected"
    }
}

$discountRate = $treasuryRate + $equityRiskPremium
$excessAssets = $holdcoCashAndInvestments - $holdcoOperatingMinimum
$openingFunding = [decimal]$sep.Notes + $sep.LongFinanceLease + $sep.CurrentFinanceLease
$recoveryDebt = [decimal]3800 + $sep.LongFinanceLease + $sep.CurrentFinanceLease
$operatingCapitalSep = $openingFunding + $sep.BookEquity - $excessAssets
$debtShare = $openingFunding / $operatingCapitalSep
$quarterDays = ($fiscalYearEnd - $lastBalanceDate).Days
$stubDays = ($valuationDate - $lastBalanceDate).Days
$remainingDays = ($fiscalYearEnd - $valuationDate).Days
$annualDays = ($valuationDate.AddYears(1) - $valuationDate).Days
$afterYearEndDays = $annualDays - $remainingDays
$q4StubWeight = [decimal]$remainingDays / $quarterDays
$fy27Weight = [decimal]$afterYearEndDays / $annualDays
$preValuationWeight = [decimal]$stubDays / $quarterDays
$q4Premium = $q4.Medicaid + $q4.Medicare + $q4.Marketplace
$q4Medical = $q4.Medicaid * $q4.McaidMCR + $q4.Medicare * $q4.McareMCR + $q4.Marketplace * $q4.AcaMCR
$q4Ebit = $q4Premium - $q4Medical + $q4.Other * $otherServiceMargin + $q4.PortfolioIncome -
    $q4.Admin - $q4.PropertyDA - $q4.IntangibleDA - $q4.OtherOperatingExpense
$q4NetIncome = ($q4Ebit - $q4.Interest) * (1 - $q4.TaxRate)
$preValuationNI = $q4NetIncome * $preValuationWeight
$preValuationProperty = ($q4.Capex - $q4.PropertyDA) * $preValuationWeight
$preValuationIntangibles = -$q4.IntangibleDA * $preValuationWeight
$preValuationCash = $preValuationNI - $preValuationProperty - $preValuationIntangibles
$opening = $sep.Clone()
$opening.Portfolio = [decimal]$sep.Portfolio - $excessAssets + $preValuationCash
$opening.Property = [decimal]$sep.Property + $preValuationProperty
$opening.Intangibles = [decimal]$sep.Intangibles + $preValuationIntangibles
$opening.BookEquity = [decimal]$sep.BookEquity - $excessAssets + $preValuationNI
$opening.AccountsPayable = [decimal]$sep.AccountsPayable - $sep.CurrentFinanceLease
$riskBuffer = [decimal]$sep.Portfolio - $excessAssets - $holdcoOperatingMinimum - $sep.Claims

function Get-WorkingCapital ($Balance) {
    return [decimal]$Balance.Portfolio + $Balance.Receivables + $Balance.Prepaids - $Balance.Claims -
        $Balance.GovernmentPayable - $Balance.AccountsPayable - $Balance.DeferredRevenue
}
function Assert-Balance ($Balance, [decimal]$Debt, [decimal]$Equity, [string]$Label) {
    $assets = [decimal]$Balance.Portfolio + $Balance.Receivables + $Balance.Prepaids + $Balance.Property +
        $Balance.Intangibles + $Balance.DeferredTax + $Balance.OtherAssets
    $liabilities = [decimal]$Balance.Claims + $Balance.GovernmentPayable + $Balance.AccountsPayable +
        $Balance.DeferredRevenue + $Balance.OperatingLongLiabilities + $Debt
    Assert-Near $assets ($liabilities + $Equity) $Label
}
function Get-OwnerCash ([decimal]$NetIncome, [decimal]$Investment, [decimal]$Borrowing) {
    return $NetIncome - $Investment + $Borrowing
}
Assert-Near (Get-OwnerCash 10 4 2) 8 'Known owner cash calculation'
$knownDiscountFactor = [decimal]1 / [decimal]'1.1'
$knownDiscountFactor /= [decimal]'1.1'
Assert-Near (121 * $knownDiscountFactor) 100 'Known two-period PV calculation'
Assert-Balance $opening $openingFunding $opening.BookEquity 'December opening balance'
$totalProbability = [decimal]0
foreach ($weight in $probability.Values) { $totalProbability += $weight }
Assert-Near $totalProbability 1 'Outcome probabilities'

function Get-Scenario ([string]$ID, [decimal]$Rate, [hashtable]$Inputs) {
    if ($ID -eq 'E') {
        $grossRecovery = [decimal]$sep.Portfolio + $sep.Receivables * $recovery.ReceivablesRate +
            $sep.Prepaids * $recovery.PrepaidsRate + $sep.Property * $recovery.PropertyRate +
            $sep.OtherAssets * $recovery.OtherRate + $recovery.NetFranchise
        $operatingClaims = [decimal]$sep.Claims + $sep.GovernmentPayable + $sep.AccountsPayable +
            $sep.DeferredRevenue + $sep.OperatingLongLiabilities - $sep.CurrentFinanceLease
        $undiscountedRecovery = $grossRecovery - $operatingClaims - $recoveryDebt -
            $recovery.IncrementalRunoffCost * $Inputs.RecoveryFactor
        $factor = [decimal]1
        foreach ($year in 1..$runoffRecoveryYear) { $factor /= 1 + $Rate }
        $raw = $undiscountedRecovery * $factor / $shares
        return [pscustomobject]@{ ID = $ID; Value = [math]::Max([decimal]0, $raw); Raw = $raw
            Recovery = $undiscountedRecovery; GrossRecovery = $grossRecovery; OperatingClaims = $operatingClaims
            RecoveryDebt = $recoveryDebt }
    }

    $path = $paths[$ID].Trim() -split '\r?\n'
    $balance = $opening.Clone()
    $closingEquity = [decimal]$opening.BookEquity
    $closingDebt = $openingFunding
    $fundingShare = $debtShare * $Inputs.DebtFraction
    $lastRevenue = [decimal]0
    $discountFactor = [decimal]1
    $explicitPV = [decimal]0
    $federalLossCarry = [decimal]0
    $remainingStateTaxAsset = $stateLossesAvailable * $estimatedStateTaxRate
    $preFade = $null
    $schedule = foreach ($period in 1..10) {
        $i = $period - 1
        $row = [decimal[]]($path[$i].Trim() -split '\s+')
        $phase = [math]::Min([decimal]1, ([decimal]($period - 1) / 4))
        $medicaidLives = $row[0] * (1 + ($Inputs.Membership - 1) * $phase)
        $medicaidPMPY = $row[1] * (1 + ($Inputs.Capitation - 1) * $phase)
        $medicareLives = $row[2]
        $marketplaceLives = $row[4]
        $medicaid = $medicaidLives * $medicaidPMPY
        $medicare = $medicareLives * $row[3]
        $marketplace = $marketplaceLives * $row[5]
        $other = $row[6]
        $medicaidMCR = $row[7] / 100 + $Inputs.MedicaidMCR * $phase
        $medicareMCR = $row[8] / 100
        $marketplaceMCR = $row[9] / 100
        $adminRatio = $row[10] / 100 + $Inputs.Admin * $phase
        $capexRatio = $row[11] / 100
        $fixedDARatio = $propertiesDA[$i]
        $intangibleDA = $acquiredDA[$i]
        $otherInvestment = $row[12] * $Inputs.Acquisition
        $interestRate = $row[13] / 100 + $Inputs.Spread * $phase
        $yield = $portfolioYield[$i] + $Inputs.Yield * $phase
        $openingDebt = $closingDebt
        $openWorkingCapital = Get-WorkingCapital $balance
        $calPremium = $medicaid + $medicare + $marketplace
        $admin = $calPremium * $adminRatio
        $capex = $calPremium * $capexRatio
        $fixedDA = $calPremium * $fixedDARatio
        $medicaidMedical = $medicaid * $medicaidMCR
        $medicareMedical = $medicare * $medicareMCR
        $marketplaceMedical = $marketplace * $marketplaceMCR
        $coreOtherExpense = $calPremium * [decimal]'0.0005'
        $passThrough = $medicaid * [decimal]'0.061'
        $investmentIncome = [decimal]$balance.Portfolio * $yield

        if ($period -eq 1) {
            $medicaid = $medicaid * $fy27Weight + $q4.Medicaid * $q4StubWeight
            $medicare = $medicare * $fy27Weight + $q4.Medicare * $q4StubWeight
            $marketplace = $marketplace * $fy27Weight + $q4.Marketplace * $q4StubWeight
            $other = $other * $fy27Weight + $q4.Other * $q4StubWeight
            $medicaidMedical = $medicaidMedical * $fy27Weight + ($q4.Medicaid * $q4.McaidMCR) * $q4StubWeight
            $medicareMedical = $medicareMedical * $fy27Weight + ($q4.Medicare * $q4.McareMCR) * $q4StubWeight
            $marketplaceMedical = $marketplaceMedical * $fy27Weight + ($q4.Marketplace * $q4.AcaMCR) * $q4StubWeight
            $passThrough = $passThrough * $fy27Weight + $q4.MatchedTaxes * $q4StubWeight
            $admin = $admin * $fy27Weight + $q4.Admin * $q4StubWeight
            $fixedDA = $fixedDA * $fy27Weight + $q4.PropertyDA * $q4StubWeight
            $intangibleDA = $intangibleDA * $fy27Weight + $q4.IntangibleDA * $q4StubWeight
            $capex = $capex * $fy27Weight + $q4.Capex * $q4StubWeight
            $coreOtherExpense = $coreOtherExpense * $fy27Weight + $q4.OtherOperatingExpense * $q4StubWeight
            $investmentIncome = $investmentIncome * $fy27Weight + $q4.PortfolioIncome * $q4StubWeight
        }
        $premium = $medicaid + $medicare + $marketplace
        $totalRevenue = $premium + $other + $passThrough + $investmentIncome
        $stress = $shockWeights[$i] * $Inputs.Shock * $totalRevenue
        $medicaidMedical += $stress * $medicaid / $premium
        $medicareMedical += $stress * $medicare / $premium
        $marketplaceMedical += $stress * $marketplace / $premium
        $medical = $medicaidMedical + $medicareMedical + $marketplaceMedical
        $ebit = $premium - $medical + $other * $otherServiceMargin + $investmentIncome -
            $admin - $fixedDA - $intangibleDA - $coreOtherExpense

        $close = $balance.Clone()
        $close.Claims = $medical * $sep.Claims / $startingMedicalCost
        $close.Receivables = $premium * $sep.Receivables / $startingPremium
        $close.Prepaids = $premium * $sep.Prepaids / $startingPremium
        $close.GovernmentPayable = $premium * $sep.GovernmentPayable / $startingPremium
        $close.AccountsPayable = $premium * $opening.AccountsPayable / $startingPremium
        $close.DeferredRevenue = $premium * $sep.DeferredRevenue / $startingPremium
        $effectiveBuffer = $riskBuffer * (1 + ($Inputs.Buffer - 1) * $phase)
        $close.Portfolio = $close.Claims + $holdcoOperatingMinimum + $effectiveBuffer * $premium / $startingPremium

        if ($Inputs.Freeze -and $period -gt 6) {
            $capex = $premium * $preFade.CapexToPremium
            $fixedDA = $premium * $preFade.FixedDAToPremium
            $intangibleDA = $premium * $preFade.IntangibleDAToPremium
            $ebit = $totalRevenue * $preFade.Margin - $stress
            $frozenWorkingCapital = $premium * $preFade.WorkingCapitalToPremium
            $close.Portfolio += $frozenWorkingCapital - (Get-WorkingCapital $close)
        }
        $workingCapital = Get-WorkingCapital $close
        $workingInvestment = $workingCapital - $openWorkingCapital
        $totalDA = $fixedDA + $intangibleDA
        $investment = $capex - $totalDA + $workingInvestment + $otherInvestment
        $netBorrowing = $fundingShare * $investment
        $closingDebt = $openingDebt + $netBorrowing
        $interest = $openingDebt * $interestRate
        if ($period -eq 1) { $interest = $interest * $fy27Weight + $q4.Interest * $q4StubWeight }
        $pretax = $ebit - $interest
        $taxRate = $Inputs.Tax
        if ($period -eq 1) { $taxRate += [decimal]'0.03' }
        if ($period -eq 2) { $taxRate += [decimal]'0.01' }
        $tax = [math]::Max([decimal]0, $pretax) * $taxRate
        # No immediate income tax refund on negative earnings. Allow only later federal utilization.
        if ($pretax -lt 0) {
            $federalLossCarry -= $pretax
        } else {
            $lossUsed = [math]::Min($federalLossCarry, $pretax * $Inputs.NOLUse)
            $federalLossCarry -= $lossUsed
            $tax -= $lossUsed * $federalTaxRate
        }
        if ($period -le 2 -and $tax -gt 0) {
            $credit = [math]::Min($tax, $remainingStateTaxAsset / (3 - $period))
            $tax -= $credit
            $remainingStateTaxAsset -= $credit
        }
        $netIncome = $pretax - $tax
        $ownerCash = Get-OwnerCash $netIncome $investment $netBorrowing
        $discountFactor /= 1 + $Rate
        $ownerPV = $ownerCash * $discountFactor
        $explicitPV += $ownerPV
        $close.Property = $balance.Property + $capex - $fixedDA
        $close.Intangibles = $balance.Intangibles + $otherInvestment - $intangibleDA
        $closingEquity += $netIncome - $ownerCash
        Assert-Balance $close $closingDebt $closingEquity "$ID period $period"
        $margin = $ebit / $totalRevenue
        if ($period -eq 6) {
            $preFade = @{ CapexToPremium = $capex / $premium; FixedDAToPremium = $fixedDA / $premium
                IntangibleDAToPremium = $intangibleDA / $premium; WorkingCapitalToPremium = $workingCapital / $premium
                Margin = $margin }
        }
        $growth = $null
        if ($lastRevenue -gt 0) { $growth = $totalRevenue / $lastRevenue - 1 }
        $lastRevenue = $totalRevenue
        $balance = $close
        [pscustomobject]@{
            ID=$ID; Period=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            MedicaidLives=$medicaidLives; MedicaidPMPY=$medicaidPMPY; Medicaid=$medicaid; MedicaidMCR=$medicaidMedical/$medicaid
            MedicareLives=$medicareLives; MedicarePMPY=$row[3]; Medicare=$medicare; MedicareMCR=$medicareMedical/$medicare
            MarketLives=$marketplaceLives; MarketPMPY=$row[5]; Marketplace=$marketplace; MarketMCR=$marketplaceMedical/$marketplace
            Other=$other; Premium=$premium; InvestmentIncome=$investmentIncome; PremiumTax=$passThrough
            Revenue=$totalRevenue; Growth=$growth; Medical=$medical; Admin=$admin; CoreOther=$coreOtherExpense
            DA=$totalDA; Capex=$capex; EBIT=$ebit; Margin=$margin; Interest=$interest; Tax=$tax; NI=$netIncome
            WCInvestment=$workingInvestment; OtherInvestment=$otherInvestment; Investment=$investment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; DiscountFactor=$discountFactor; PV=$ownerPV
            Portfolio=$close.Portfolio; Receivables=$close.Receivables; Prepaids=$close.Prepaids
            Property=$close.Property; Intangibles=$close.Intangibles; DeferredTax=$close.DeferredTax; OtherAssets=$close.OtherAssets
            Claims=$close.Claims; Govt=$close.GovernmentPayable; AP=$close.AccountsPayable; DeferredRev=$close.DeferredRevenue
            OtherOpLiab=$close.OperatingLongLiabilities; WC=$workingCapital; Debt=$closingDebt; Equity=$closingEquity
            InterestRate=$interestRate; FederalLossCarry=$federalLossCarry
        }
    }
    $last = $schedule[-1]
    $g = $Inputs.Growth
    $R = $Rate
    if ($Rate -le $g) { throw 'Discount rate must exceed terminal growth.' }
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEbit * (1 - $Inputs.Tax)
    $terminalInterest = $last.Debt * $last.InterestRate
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalNI = $terminalPretax - [math]::Max([decimal]0, $terminalPretax) * $Inputs.Tax
    $terminalInvestment = ($g / $R) * $terminalNopat
    $terminalBorrowing = $fundingShare * $terminalInvestment
    $terminalCash = Get-OwnerCash $terminalNI $terminalInvestment $terminalBorrowing
    $terminalValue = $terminalCash / ($Rate - $g)
    $terminalPV = $terminalValue * $last.DiscountFactor
    # Discount any remaining finite tax shield at its realization dates, outside the Gordon numerator.
    $remainingLoss = $last.FederalLossCarry
    $futurePretax = $terminalPretax
    $taxDiscount = $last.DiscountFactor
    $finiteTaxPV = [decimal]0
    while ($remainingLoss -gt 0 -and $futurePretax -gt 0) {
        $taxDiscount /= 1 + $Rate
        $lossUsed = [math]::Min($remainingLoss, $futurePretax * $Inputs.NOLUse)
        $finiteTaxPV += $lossUsed * $federalTaxRate * $taxDiscount
        $remainingLoss -= $lossUsed
        $futurePretax *= 1 + $g
    }
    $rawValue = ($explicitPV + $finiteTaxPV + $terminalPV + $excessAssets) / $shares
    return [pscustomobject]@{
        ID=$ID; Value=[math]::Max([decimal]0,$rawValue); Raw=$rawValue; Schedule=$schedule; ExplicitPV=$explicitPV
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalNOPAT=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalCash; TerminalPV=$terminalPV
        TerminalValue=$terminalValue; FiniteTaxPV=$finiteTaxPV; R=$R; ReinvestmentRate=$g/$R; PreFade=$preFade
        GapP5=($schedule[4].Revenue/1000)/[decimal]$p5Research[$ID]-1
        GapP10=($last.Revenue/1000)/[decimal]$p10Research[$ID]-1
        ShareP10=$last.MedicaidLives/$market2036
    }
}

function Get-WeightedValue ([decimal]$Rate, [hashtable]$Inputs) {
    $result = [decimal]0
    foreach ($id in $probability.Keys) {
        $scenario = Get-Scenario $id $Rate $Inputs
        $result += $scenario.Value * $probability[$id]
    }
    return $result
}

$activeInputs = $baseInputs.Clone()
if (-not $PreEvidence) {
    foreach ($key in $afterEvidence.Keys) { $activeInputs[$key] = $afterEvidence[$key] }
}
$all = foreach ($id in $probability.Keys) { Get-Scenario $id $discountRate $activeInputs }

'Rate {0:P4}; L {1:P6}; September operating capital {2:N2}; excess assets {3:N2}; shares {4:N2}' -f (
    $discountRate, $debtShare, $operatingCapitalSep, $excessAssets, $shares)
'Q4 premium {0:N2}, EBIT {1:N2}, normalized NI {2:N2}; prevaluation NI {3:N2}, cash adjustment {4:N2}' -f (
    $q4Premium, $q4Ebit, $q4NetIncome, $preValuationNI, $preValuationCash)
'Opening operating portfolio {0:N2}; funded debt {1:N2}; equity {2:N2}; working capital {3:N2}' -f (
    $opening.Portfolio, $openingFunding, $opening.BookEquity, (Get-WorkingCapital $opening))
foreach ($i in 0..2) {
    $j = $i + 1
    $openingIC = $equityHistory[$i] + $financingHistory[$i] - $holdcoExcessHistory[$i]
    if ($i -eq 2) { $openingIC = $priorSeptemberOperatingCapital }
    $closingIC = $equityHistory[$j] + $financingHistory[$j] - $holdcoExcessHistory[$j]
    'Historical normalized-tax ROIC observation {0}: {1:P3}, average operating capital {2:N1}' -f (
        ($i + 1), ($historicalEBIT[$i]*(1-$statutoryTax)/(($openingIC+$closingIC)/2)), (($openingIC+$closingIC)/2))
}

'OUTCOME VALUES'
$all | Select-Object ID,Value,Raw,ExplicitPV,TerminalPV,TerminalInvestment,TerminalCash,GapP5,GapP10,ShareP10 |
    Format-Table -AutoSize
'WEIGHTED {0:N4}' -f (Get-WeightedValue $discountRate $activeInputs)
'SENSITIVITIES'
$noBorrow = $activeInputs.Clone()
$noBorrow.DebtFraction = [decimal]0
$freeze = $activeInputs.Clone()
$freeze.Freeze = $true
$sensitivities = foreach ($id in $probability.Keys) {
    [pscustomobject]@{
        ID=$id; Minus100=(Get-Scenario $id ($discountRate - [decimal]'0.01') $activeInputs).Value
        Plus100=(Get-Scenario $id ($discountRate + [decimal]'0.01') $activeInputs).Value
        NoBorrow=(Get-Scenario $id $discountRate $noBorrow).Value; Freeze=(Get-Scenario $id $discountRate $freeze).Value
    }
}
$sensitivities | Format-Table -AutoSize
'EVIDENCE RANGE VALUES'
$rangeValues = foreach ($candidate in $ranges) {
    $low = $activeInputs.Clone()
    $high = $activeInputs.Clone()
    $low[$candidate.Key] = $candidate.Low
    $high[$candidate.Key] = $candidate.High
    $lowValue = Get-WeightedValue $discountRate $low
    $highValue = Get-WeightedValue $discountRate $high
    [pscustomobject]@{ Key=$candidate.Key; Low=$candidate.Low; High=$candidate.High; LowValue=$lowValue
        HighValue=$highValue; Span=[math]::Abs($lowValue-$highValue) }
}
$rangeValues | Sort-Object Span -Descending | Format-Table -AutoSize
if (-not $SummaryOnly) {
    foreach ($scenario in $all) {
        if ($scenario.ID -eq 'E') {
            $scenario | Format-List
        } else {
            $scenario | Select-Object ID,Value,Raw,ExplicitPV,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,
                TerminalNI,TerminalInvestment,TerminalBorrowing,TerminalCash,TerminalValue,TerminalPV,R,ReinvestmentRate |
                Format-List
            $scenario.Schedule | Select-Object Period,Revenue,Medicaid,Medicare,Marketplace,EBIT,Margin,NI,DA,Capex,
                WCInvestment,OtherInvestment,NetBorrowing,OwnerCash,PV,Portfolio,WC,Debt,Equity | Format-Table -AutoSize
        }
    }
}
if ($WriteSchedules) {
    foreach ($scenario in $all) {
        if ($scenario.Schedule) {
            $scenario.Schedule | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$($scenario.ID).csv")
        }
    }
    $all | Select-Object ID,Value,Raw,ExplicitPV,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,
        TerminalNI,TerminalInvestment,TerminalBorrowing,TerminalCash,TerminalPV,TerminalValue,FiniteTaxPV,
        R,ReinvestmentRate,GapP5,GapP10,ShareP10,Recovery,GrossRecovery,OperatingClaims,RecoveryDebt |
        Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
    $sensitivities | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    $rangeValues | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-ranges.csv')
}

