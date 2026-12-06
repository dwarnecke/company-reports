$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/03-model-inputs.ps1"

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $Periods; $i++) { $factor *= 1 + $Rate }
    return $factor
}

if ((Get-DiscountFactor 0.10 2) -ne [decimal]'1.21' -or ([decimal]121 / (Get-DiscountFactor 0.10 2)) -ne 100) {
    throw 'Decimal discount-factor check failed.'
}
Write-Output 'Decimal check passed: 121 discounted for 2 years at 10% = 100.'

function Get-Sum([decimal[]]$Values) {
    [decimal]$result = 0
    foreach ($value in $Values) { $result += $value }
    return $result
}

function Get-GrossProfit([decimal[]]$Revenue, [decimal[]]$Margin) {
    [decimal]$result = 0
    for ($i = 0; $i -lt $Revenue.Count; $i++) { $result += $Revenue[$i] * $Margin[$i] }
    return $result
}

function Get-Interpolated([decimal[]]$Anchors, [int]$Year) {
    $left = [int][decimal]::Floor(([decimal]$Year - 1) / 3)
    if ($left -eq 3) { return $Anchors[3] }
    [decimal]$position = ($Year - 1 - 3 * $left) / [decimal]3
    return ($Anchors[$left] + $position * ($Anchors[$left + 1] - $Anchors[$left]))
}

function Assert-Close([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt [decimal]'0.00000001') {
        throw "$Label does not reconcile. Actual $Actual, expected $Expected."
    }
}

function Get-Tax([decimal]$Pretax, $State, [int]$CalendarYear) {
    if ($Pretax -le 0) {
        $State.Loss -= $Pretax * $tax.LossConversion * $tax.USProfitShare
        return $tax.NearTermCashTaxFloor
    }
    $usIncome = $tax.USProfitShare * $Pretax
    $lossUsed = [math]::Min($State.Loss, [math]::Min($tax.LossUseFraction * $usIncome, $tax.AnnualLossUseCap))
    $State.Loss -= $lossUsed
    $federal = $tax.Federal * ($usIncome - $lossUsed)
    if ($CalendarYear -gt $tax.CreditLastYear) { $State.Credit = [decimal]0 }
    $creditUsed = [math]::Min($State.Credit, [math]::Min($tax.CreditUseFraction * $federal, $tax.AnnualCreditUseCap))
    $State.Credit -= $creditUsed
    return [math]::Max($tax.NearTermCashTaxFloor, $federal - $creditUsed + $tax.Other * $Pretax)
}

function Get-Table([object[]]$Rows, [string[]]$Columns, [int]$Digits=1) {
    '| ' + ($Columns -join ' | ') + ' |'
    $separator = foreach ($column in $Columns) { '---:' }
    '| ' + ($separator -join ' | ') + ' |'
    foreach ($row in $Rows) {
        $cells = foreach ($column in $Columns) {
            $value = $row.$column
            if ($value -is [decimal]) { $value.ToString("F$Digits", [cultureinfo]::InvariantCulture) }
            else { [string]$value }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

$r = $treasury + $equityPremium
$normalTax = $tax.Federal * $tax.USProfitShare + $tax.Other
$marketable = $filed.Cash + $filed.ShortInvest + $filed.LongInvest
$strategicCarrying = $filed.PublicStrategic + $filed.PrivateStrategic
$sellerClaims = $filed.CurrentEarnouts + $filed.LongEarnouts
$financeLeases = $filed.CurrentFinanceLease + $filed.LongFinanceLease
$fundedPrincipal = $filed.Principal + $financeLeases
$bookInterestDebt = $filed.BookDebt + $financeLeases
$loanRate = ($cashInterestRates[0] * $filed.ViePrincipal + $cashInterestRates[1] * $filed.ToolsPrincipal + $cashInterestRates[2] * $financeLeases) / $fundedPrincipal

# Operating cash is part of productive assets. Restricted cash stays in operating other assets.
# Contract liabilities (including long-term), payables, residual accruals are operating.
# Operating leases net with ROU and keep rent in costs. The finance lease and funded loans are debt.
# The warrant carrying amount and seller claims enter the financing-side reconciliation only.
$operatingCurrentAssets = $filed.Receivables + $filed.ContractAssets + $filed.CurrentOtherAssets - $filed.PublicStrategic - $filed.AccruedInterest - $filed.CurrentResearch
$operatingCurrentLiabilities = $filed.Payables + $filed.CurrentAccruals - $filed.CurrentFinanceLease - $filed.CurrentEarnouts - $filed.CurrentOperatingLease + $filed.CurrentContracts
$sepWC = $operatingCurrentAssets - $operatingCurrentLiabilities - $filed.LongContracts
$sepResearch = $filed.CurrentResearch + $filed.LongResearch
$otherOperatingAssets = $filed.LongOtherAssets - $filed.PrivateStrategic - $filed.LongResearch - $noncurrentInvestmentTaxCredit
$otherOperatingLiabilities = $filed.LongOtherLiabilities - $filed.LongFinanceLease - $filed.LongEarnouts + $filed.CurrentOperatingLease
$fixedOtherOperating = $otherOperatingAssets - $otherOperatingLiabilities
$sepIC = $operatingCash + $sepWC + $sepResearch + $noncurrentInvestmentTaxCredit + $fixedOtherOperating + $filed.PPE + $filed.Intangibles + $filed.Goodwill
$financeApproachIC = $filed.TotalEquity + $bookInterestDebt + $sellerClaims + $filed.WarrantCarrying - $marketable - $strategicCarrying - $filed.AccruedInterest + $operatingCash
Assert-Close $sepIC $financeApproachIC 'September operating invested capital'
Assert-Close $filed.Assets ($filed.Liabilities + $filed.TotalEquity) 'Filed September balance sheet'
$L = $fundedPrincipal / $sepIC

$q4Total = ($fyGuidanceLow + $fyGuidanceHigh) / 2 - $ytdRevenue
[decimal[]]$q4Revenue = $q4FirstFourRevenue + ($q4Total - (Get-Sum $q4FirstFourRevenue))
[decimal[]]$decRevenue = for ($i=0; $i -lt $q4Revenue.Count; $i++) {
    if ($i -eq 2) { $q4Revenue[$i] / 2 } else { $q4Revenue[$i] / 3 }
}
[decimal[]]$elapsedRevenue = for ($i=0; $i -lt $q4Revenue.Count; $i++) { $q4Revenue[$i] - $decRevenue[$i] }
$elapsedGross = Get-GrossProfit $elapsedRevenue $q4GrossRates
$elapsedRD = $q4Cost[0] * $elapsedQuarterFraction
$elapsedSelling = $q4Cost[1] * $elapsedQuarterFraction
$elapsedAdmin = ($q4Cost[2] + $q4OneTimeCash) * $elapsedQuarterFraction
$elapsedDep = $q4PhysicalDA * $elapsedQuarterFraction
$elisityAnnualAmort = $elisityIntangibles / $elisityUsefulLife
$elapsedAmort = ($q4ExistingAmort * $elapsedQuarterFraction) + $elisityAnnualAmort / 12
$elapsedDebtInterest = $fundedPrincipal * $loanRate * $q4YearFraction * $elapsedQuarterFraction
$leaseInterestQ4 = $financeLeases * $cashInterestRates[2] * $q4YearFraction
$elapsedPrincipal = ($q4PrincipalDue + $q4FinanceLeaseCashDue - $leaseInterestQ4) * $elapsedQuarterFraction
$elapsedInvestmentInterest = $elapsedInvestmentYield * ($marketable * 2 + $octoberOffering * $offeringMonthsInvested) / 12
$elapsedResearchRunoff = $q4ResearchRunoff * $elapsedQuarterFraction
$elapsedWC = $q4WorkingCapitalUse * $elapsedQuarterFraction
$elapsedCashTax = $tax.NearTermCashTaxFloor * $elapsedQuarterFraction * $q4YearFraction
$elapsedCapex = $q4CashCapex * $elapsedQuarterFraction
$elapsedSoftware = $q4CashSoftware * $elapsedQuarterFraction
$elapsedCashChange = $elapsedGross - $elapsedRD - $elapsedSelling - $elapsedAdmin + $elapsedResearchRunoff - $elapsedCashTax - $elapsedDebtInterest - $elapsedWC - $elapsedCapex - $elapsedSoftware - $elapsedPrincipal + $elapsedInvestmentInterest
$elapsedEconomicPretax = $elapsedGross - $elapsedRD - $elapsedSelling - $elapsedAdmin - $elapsedDep - $elapsedAmort - $elapsedDebtInterest - $q4Cost[3] * $elapsedQuarterFraction
$openingTaxLoss = $tax.FederalLossOpening + ($ytdNormalizedOperatingLoss - $elapsedEconomicPretax) * $elapsedTaxDeductibleLossShare * $tax.USProfitShare
$strategicValue = $filed.PublicStrategic * $publicInvestmentRecovery + $filed.PrivateStrategic * $privateInvestmentRecovery
$asOfLiquidity = $marketable + $octoberOffering + $filed.AccruedInterest + $elapsedCashChange
$excess = $asOfLiquidity - $operatingCash + $strategicValue - $sellerClaims
$opening = @{
    PPE=$filed.PPE + $elapsedCapex - $elapsedDep
    Intangibles=$filed.Intangibles + $elisityIntangibles + $elapsedSoftware - $elapsedAmort
    Goodwill=$filed.Goodwill + $elisityConsideration - $elisityIntangibles
    WC=$sepWC + $elapsedWC; Research=$sepResearch - $elapsedResearchRunoff; Other=$fixedOtherOperating
    TaxAsset=$noncurrentInvestmentTaxCredit - $q4TaxCreditCollected; Debt=$fundedPrincipal - $elapsedPrincipal
}
$opening.IC = $operatingCash + $opening.PPE + $opening.Intangibles + $opening.Goodwill + $opening.WC + $opening.Research + $opening.Other + $opening.TaxAsset
$opening.Common = $opening.IC - $opening.Debt - $filed.Minority

function Get-Case([string]$Id, $Case, [decimal]$Rate, [switch]$NoNewDebt, [switch]$Freeze) {
    $effectiveL = $L
    if ($NoNewDebt) { $effectiveL = [decimal]0 }
    $return = $Rate
    if ($null -ne $Case.R) { $return = $Case.R }
    if ($Case.G -ge $Rate -or $Case.G -ge $return) { throw "Invalid terminal growth in $Id." }

    [decimal[]]$firstRevenue = for ($i=0; $i -lt 5; $i++) { $decRevenue[$i] + $Case.FY27[$i] * 11 / 12 }
    $scenarioRevenue = @($null, $firstRevenue)
    $streamGrowth = @($Case.Hardware, $Case.Services, $Case.Security, $Case.Advanced, $Case.CMOS)
    for ($year=2; $year -le 10; $year++) {
        [decimal[]]$streamSales = for ($i=0; $i -lt 5; $i++) {
            $scenarioRevenue[$year - 1][$i] * (1 + $streamGrowth[$i][$year - 2])
        }
        $scenarioRevenue += ,$streamSales
    }
    $lastRevenue = Get-Sum $scenarioRevenue[10]
    $baselineReturn = $r
    if ($null -ne $Case.R) { $baselineReturn = $Case.R }
    $lastDA = $lastRevenue * $Case.Dep[3] + $Case.Amort[3]
    $lastOperatingProfit = (Get-GrossProfit $scenarioRevenue[10] $Case.Gross[3]) - $lastRevenue * (Get-Sum $Case.Spend[3]) - $lastDA
    $steadyNetInvest = ($Case.G / $baselineReturn) * $lastOperatingProfit * (1 - $normalTax)
    $steadyWCUse = $lastRevenue * $Case.WC[3] * $Case.G / (1 + $Case.G)
    $steadyCapexRatio = ($lastDA + $steadyNetInvest - $steadyWCUse) / $lastRevenue - $Case.Software[3]
    [decimal[]]$capexAnchors = $Case.Capex + $steadyCapexRatio
    $fy27Total = Get-Sum $Case.FY27
    $wc = $opening.WC
    $ppe = $opening.PPE
    $intangibles = $opening.Intangibles
    $researchPrepaid = $opening.Research
    $taxAsset = $opening.TaxAsset
    $debt = $opening.Debt
    $common = $opening.Common
    $ic = $opening.IC
    $taxState = @{ Loss=$openingTaxLoss; Credit=$tax.CreditOpening }
    [decimal]$discount = 1
    [decimal]$netPV = 0
    $schedule = @()
    for ($year=1; $year -le 10; $year++) {
        [decimal[]]$revenueStreams = $scenarioRevenue[$year]
        $sales = Get-Sum $revenueStreams
        [decimal[]]$grossMargins = for ($i=0; $i -lt 5; $i++) {
            Get-Interpolated @($Case.Gross[0][$i], $Case.Gross[1][$i], $Case.Gross[2][$i], $Case.Gross[3][$i]) $year
        }
        $gross = Get-GrossProfit $revenueStreams $grossMargins
        [decimal[]]$expense = for ($i=0; $i -lt 4; $i++) {
            Get-Interpolated @($Case.Spend[0][$i], $Case.Spend[1][$i], $Case.Spend[2][$i], ($lastRevenue * [decimal]$Case.Spend[3][$i])) $year
        }
        $capex = $sales * (Get-Interpolated $capexAnchors $year)
        $depreciation = $sales * (Get-Interpolated $Case.Dep $year)
        $amort = Get-Interpolated $Case.Amort $year
        $software = $sales * (Get-Interpolated $Case.Software $year)
        $wcEnd = $sales * (Get-Interpolated $Case.WC $year)
        $researchRunoff = [math]::Min($researchPrepaid, $filed.CurrentResearch)
        $taxCreditReceivableRunoff = [decimal]0
        if ($year -eq 1) {
            $gross = (Get-GrossProfit $decRevenue $q4GrossRates) + (Get-GrossProfit $Case.FY27 $grossMargins) * 11 / 12
            for ($i=0; $i -lt 4; $i++) { $expense[$i] = $q4Cost[$i] / 3 + $expense[$i] * 11 / 12 }
            $expense[2] += $q4OneTimeCash / 3
            $capex = $q4CashCapex / 3 + $fy27Total * $Case.Capex[0] * 11 / 12
            $depreciation = $q4PhysicalDA / 3 + $fy27Total * $Case.Dep[0] * 11 / 12
            $amort = $q4ExistingAmort / 3 + $elisityAnnualAmort / 12 + $amort * 11 / 12
            $software = $q4CashSoftware / 3 + $fy27Total * $Case.Software[0] * 11 / 12
            $taxCreditReceivableRunoff = $taxAsset
        }
        if ($Freeze -and $year -gt 7) {
            $frozen = $schedule[6]
            $ratio = $sales / $frozen.Sales
            $gross = $frozen.Gross * $ratio
            $expense = [decimal[]]@(($frozen.RD * $ratio), ($frozen.SM * $ratio), ($frozen.GA * $ratio), ($frozen.SBC * $ratio))
            $capex = $frozen.Capex * $ratio
            $depreciation = $frozen.Dep * $ratio
            $amort = $frozen.Amort * $ratio
            $wcEnd = $frozen.NWC * $ratio
        }
        $da = $depreciation + $amort
        $ebit = $gross - (Get-Sum $expense) - $da
        $interest = $debt * $loanRate
        $pretax = $ebit - $interest
        $incomeTax = Get-Tax $pretax $taxState ($valuationDate.Year + $year)
        $minorityIncome = [math]::Max([decimal]0, $ebit * (1 - $normalTax) * $minorityProfitShare)
        $netCommon = $pretax - $incomeTax - $minorityIncome
        $deltaWC = $wcEnd - $wc
        $otherInvest = $software - $researchRunoff - $taxCreditReceivableRunoff
        $netInvest = $capex - $da + $deltaWC + $otherInvest
        $borrow = [math]::Max(-$debt, $effectiveL * $netInvest)
        $ownerCF = $netCommon - $netInvest + $borrow
        $discount *= 1 + $Rate
        $pv = $ownerCF / $discount
        $netPV += $pv

        $wc = $wcEnd
        $ppe += $capex - $depreciation
        $intangibles += $software - $amort
        $researchPrepaid -= $researchRunoff
        $taxAsset -= $taxCreditReceivableRunoff
        $debt += $borrow
        $common += $netCommon - $ownerCF
        $newIC = $operatingCash + $wc + $ppe + $intangibles + $opening.Goodwill + $researchPrepaid + $taxAsset + $opening.Other
        Assert-Close ($newIC - $ic) $netInvest "$Id operating investment year $year"
        Assert-Close $newIC ($debt + $common + $filed.Minority) "$Id operating balance sheet year $year"
        if ($ppe -lt 0 -or $intangibles -lt 0) { throw "$Id year $year has a negative productive book asset." }
        $ic = $newIC
        $schedule += [pscustomobject][ordered]@{
            Y=$year; Ending=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Hardware=$revenueStreams[0]; Services=$revenueStreams[1]
            Security=$revenueStreams[2]; Advanced=$revenueStreams[3]; CMOS=$revenueStreams[4]; Platform=$revenueStreams[0]+$revenueStreams[1]+$revenueStreams[2]
            Foundry=$revenueStreams[3]+$revenueStreams[4]; Sales=$sales; Gross=$gross; Direct=$sales-$gross; RD=$expense[0]; SM=$expense[1]; GA=$expense[2]; SBC=$expense[3]
            Dep=$depreciation; Amort=$amort; DA=$da; EBIT=$ebit; OM=100*$ebit/$sales; Interest=$interest; Tax=$incomeTax; NCIIncome=$minorityIncome; NI=$netCommon
            Capex=$capex; WCUse=$deltaWC; OtherInv=$otherInvest; Invest=$netInvest; Borrow=$borrow; OCF=$ownerCF; PV=$pv
            NWC=$wc; PPE=$ppe; Intangibles=$intangibles; Research=$researchPrepaid; TaxAsset=$taxAsset; Invested=$ic; Debt=$debt; Common=$common
            TotalFunds=$debt+$common+$filed.Minority; NOL=$taxState.Loss; Credits=$taxState.Credit
        }
    }

    $last = $schedule[9]
    $growthLast = $last.Sales / $schedule[8].Sales - 1
    if ([math]::Abs($growthLast - $Case.G) -gt [decimal]'0.02') { throw "$Id has not faded to terminal growth." }
    $sales11 = $last.Sales * (1 + $Case.G)
    $ebit11 = $last.EBIT * (1 + $Case.G)
    $nopat11 = $ebit11 - [math]::Max([decimal]0, $ebit11) * $normalTax
    $interest11 = $debt * $loanRate
    $terminalPretax = $ebit11 - $interest11
    $ni11 = $terminalPretax - [math]::Max([decimal]0, $terminalPretax) * $normalTax - [math]::Max([decimal]0, $nopat11) * $minorityProfitShare
    $reinvestRate = $Case.G / $return
    $invest11 = $reinvestRate * $nopat11
    if ($Rate -eq $r -and -not $Freeze) {
        $impliedInvestment = ($last.Capex - $last.DA + $last.Sales * $Case.Software[3]) * (1 + $Case.G) + $last.NWC * $Case.G
        Assert-Close $impliedInvestment $invest11 "$Id terminal capex and reinvestment"
    }
    $borrow11 = $effectiveL * $invest11
    $ocf11 = $ni11 - $invest11 + $borrow11
    $tv = $ocf11 / ($Rate - $Case.G)

    # Finite tax effects are an overlay to the fully taxed perpetuity. They never repeat forever.
    [decimal]$shieldAt10 = 0
    [decimal]$shieldDiscount = 1
    [decimal]$taxableProjection = $terminalPretax
    for ($offset=1; $offset -le 40 -and $terminalPretax -gt 0 -and ($taxState.Loss -gt 0 -or $taxState.Credit -gt 0); $offset++) {
        $shieldDiscount *= 1 + $Rate
        $taxWithOffsets = Get-Tax $taxableProjection $taxState ($valuationDate.Year + 10 + $offset)
        $shieldAt10 += [math]::Max([decimal]0, $taxableProjection * $normalTax - $taxWithOffsets) / $shieldDiscount
        $taxableProjection *= 1 + $Case.G
    }

    $unfloored = $netPV + ($tv + $shieldAt10) / $discount + $excess
    return [pscustomobject][ordered]@{
        ID=$Id; Name=$Case.Name; Probability=$Case.Probability; R=$return; G=$Case.G; Growth10=$growthLast
        OM10=$last.OM; Capex10=$last.Capex/$last.Sales; DA10=$last.DA/$last.Sales; WC10=$last.NWC/$last.Sales
        ReinvestmentRate=$reinvestRate; Sales11=$sales11; EBIT11=$ebit11; NOPAT11=$nopat11; Interest11=$interest11; NI11=$ni11
        Invest11=$invest11; Borrow11=$borrow11; OCF11=$ocf11; TV=$tv; PV10=$netPV; PVTV=$tv/$discount
        ShieldAt10=$shieldAt10; PVShield=$shieldAt10/$discount; Excess=$excess; Unfloored=$unfloored; RawPerShare=$unfloored/$shares
        PerShare=[math]::Max([decimal]0,$unfloored/$shares); Schedule=$schedule
    }
}

function Get-Distress([decimal]$Rate) {
    $receivables = ($filed.Receivables + $filed.ContractAssets) * $distress.ReceivableRate
    $inventory = ($filed.Materials + $filed.Inventory) * $distress.InventoryRate
    $physical = ($filed.PPE - $filed.FinanceLeaseAsset) * $distress.PPESaleRate + $distress.LeaseAssetNetProceeds
    $intangible = ($filed.Intangibles + $elisityIntangibles) * $distress.IntangibleRate
    $strategic = $strategicCarrying * $distress.StrategicRate
    $sale = $distress.Cash + $receivables + $inventory + $physical + $intangible + $strategic
    $tradeAndOtherAccruals = $filed.Payables + $filed.CurrentAccruals - $filed.CurrentFinanceLease - $filed.CurrentOperatingLease - $filed.CurrentEarnouts
    $customerClaims = ($filed.CurrentContracts + $filed.LongContracts) * $distress.CustomerClaimRate
    $leaseRejection = $filed.OperatingLease * $distress.LeaseRejectionRate
    $claims = $fundedPrincipal + $tradeAndOtherAccruals + $customerClaims + $leaseRejection + $sellerClaims + $filed.Pension + $distress.WindDown + $distress.OtherClaims
    $unfloored = ($sale - $claims) / (Get-DiscountFactor $Rate $distress.Year)
    return [pscustomobject][ordered]@{
        ID='F'; Name=$distress.Name; Probability=$distress.Probability; Year=$distress.Year; Cash=$distress.Cash; Receivables=$receivables
        Inventory=$inventory; Physical=$physical; Intangibles=$intangible; Strategic=$strategic; Proceeds=$sale; Debt=$fundedPrincipal
        TradeAccruals=$tradeAndOtherAccruals; Customer=$customerClaims; OperatingLease=$leaseRejection; Sellers=$sellerClaims
        Pension=$filed.Pension; WindDown=$distress.WindDown; Other=$distress.OtherClaims; Claims=$claims; ResolutionRaw=$sale-$claims
        Unfloored=$unfloored; RawPerShare=$unfloored/$shares; PerShare=[math]::Max([decimal]0,$unfloored/$shares)
    }
}

$sep25IC = $historical.Sep25Equity + $historical.Sep25Warrants + $historical.Sep25SellerLiabilities - $historical.Sep25CashInvest - $historical.Sep25Private - $historical.Sep25InterestReceivable
$dec24IC = $historical.Dec24Equity + $historical.Dec24Warrants + $historical.Dec24SellerLiabilities - $historical.Dec24CashInvest - $historical.Dec24InterestReceivable
$dec25IC = $historical.Dec25Equity + $historical.Dec25Warrants + $historical.Dec25SellerLiabilities - $historical.Dec25CashInvest - $historical.Dec25Private - $historical.Dec25InterestReceivable
$fy25ROIC = 2 * $historical.FY25EBIT / ($dec24IC + $dec25IC)
$ttmROIC = 2 * $historical.TTMEBIT / ($sep25IC + $sepIC - $operatingCash)
$klaOperating = $benchmarks.KlaSales - $benchmarks.KlaDirect - $benchmarks.KlaRD - $benchmarks.KlaSGA
$klaAverageCapital = ((Get-Sum $benchmarks.KlaEquity) + (Get-Sum $benchmarks.KlaDebt) - (Get-Sum $benchmarks.KlaCashInvest)) / 2
$klaROIC = $klaOperating * (1 - $normalTax) / $klaAverageCapital
$gfAverageCapital = ((Get-Sum $benchmarks.GFEquity) + (Get-Sum $benchmarks.GFDebtWithLeases) - (Get-Sum $benchmarks.GFCashInvest)) / 2
$gfROIC = $benchmarks.GF23EBIT * (1 - $benchmarks.GF23Tax / $benchmarks.GF23PBT) / $gfAverageCapital

$constants = [pscustomobject][ordered]@{
    R=$r; Treasury=$treasury; ERP=$equityPremium; Shares=$shares; SepFinancial=$marketable; OctoberRaise=$octoberOffering
    SeptemberInterestReceivable=$filed.AccruedInterest; ElapsedRevenue=(Get-Sum $elapsedRevenue); DecRevenue=(Get-Sum $decRevenue)
    Q4Revenue=$q4Total; Q4Gross=(Get-GrossProfit $q4Revenue $q4GrossRates); ElapsedGross=$elapsedGross; ElapsedCashRD=$elapsedRD
    ElapsedCashSelling=$elapsedSelling; ElapsedCashAdminAndDeal=$elapsedAdmin; ElapsedInvestmentInterest=$elapsedInvestmentInterest
    ElapsedDebtInterest=$elapsedDebtInterest; ElapsedCashTax=$elapsedCashTax; ElapsedDebtPrincipal=$elapsedPrincipal; ElapsedResearchRunoff=$elapsedResearchRunoff
    ElapsedCashCapex=$elapsedCapex; ElapsedCashSoftware=$elapsedSoftware; ElapsedWC=$elapsedWC; ElapsedCashChange=$elapsedCashChange
    ProFormaLiquidity=$asOfLiquidity; OperatingCash=$operatingCash; StrategicValue=$strategicValue; SellerClaims=$sellerClaims; Excess=$excess
    SepOperatingWC=$sepWC; SepIC=$sepIC; SepDebtPrincipal=$fundedPrincipal; L=$L; InterestRate=$loanRate; NormalCashTax=$normalTax
    AsOfPPE=$opening.PPE; AsOfIntangible=$opening.Intangibles; AsOfGoodwill=$opening.Goodwill; AsOfWC=$opening.WC; AsOfOther=$opening.Other
    AsOfResearch=$opening.Research; AsOfTaxAsset=$opening.TaxAsset; AsOfDebt=$opening.Debt; AsOfIC=$opening.IC; AsOfCommon=$opening.Common; NCI=$filed.Minority; OpeningNOL=$openingTaxLoss
    AsOfFY25IC=$dec25IC; AsOfFY24IC=$dec24IC; AsOfSep25IC=$sep25IC; HistoricalFY25ROIC=$fy25ROIC; HistoricalTTMROIC=$ttmROIC
    KLAFY26EBIT=$klaOperating; KLAAverageNetCapital=$klaAverageCapital; KLAStandardTaxROIC=$klaROIC
    GlobalFoundriesFY23AverageNetCapital=$gfAverageCapital; GlobalFoundriesFY23TaxedROIC=$gfROIC
    GlobalFoundriesFY25CapexRatio=$benchmarks.GF25Capex/$benchmarks.GF25Sales; IonQTTMCapexRatio=$benchmarks.IonQTTMCapex/$benchmarks.IonQTTMSales
}
'OPENING AND HISTORICAL BRIDGES'
$constants | Format-List | Out-String -Width 180

$outcomes = @()
$sensitivities = @()
foreach ($entry in $operatingCases.GetEnumerator()) {
    $id = $entry.Key
    $case = $entry.Value
    $base = Get-Case $id $case $r
    $lower = Get-Case $id $case ($r - [decimal]'0.01')
    $upper = Get-Case $id $case ($r + [decimal]'0.01')
    $unlevered = Get-Case $id $case $r -NoNewDebt
    $freeze = Get-Case $id $case $r -Freeze
    $outcomes += $base
    $sensitivities += [pscustomobject]@{ ID=$id; Lower=$lower.PerShare; Upper=$upper.PerShare; NoDebt=$unlevered.PerShare; Freeze=$freeze.PerShare; FreezeOM=$freeze.OM10; FreezeUnfloored=$freeze.RawPerShare }

    # Treat available cash as retained and growing at r for a deliberately generous exercise check.
    # From the anniversary after expiry discount the remaining operating cash flows forward to that date.
    # This provides a deterministic exercise screen, not a market option-value calculation.
    $maxImplied = [decimal]0
    foreach ($warrant in $warrants) {
        $anniversary = $warrant.Expiry.Year - $valuationDate.Year
        $factor = Get-DiscountFactor $r $anniversary
        [decimal]$remainingPV = $base.PVTV + $base.PVShield + $excess
        foreach ($row in $base.Schedule) {
            if ($row.Y -gt $anniversary) { $remainingPV += $row.PV }
        }
        $indicativeValue = [math]::Max([decimal]0, $remainingPV * $factor / $shares)
        $maxImplied = [math]::Max($maxImplied, $indicativeValue)
        if ($indicativeValue -ge $warrant.Strike) { throw "$id may exercise series $($warrant.Series). Update the claim bridge before using results." }
    }

    "OUTCOME $id"
    $base | Select-Object * -ExcludeProperty Schedule | Format-List | Out-String -Width 180
    "Largest indicative share value at an expiry anniversary: $($maxImplied.ToString('F2'))"
    Get-Table $base.Schedule @('Y','Hardware','Services','Security','Advanced','CMOS','Sales','Gross','RD','SM','GA','SBC','DA','EBIT','OM','Interest','Tax','NCIIncome','NI')
    Get-Table $base.Schedule @('Y','Capex','WCUse','OtherInv','Borrow','OCF','PV','NWC','PPE','Intangibles','Research','TaxAsset','Invested','Debt','Common','NOL')
}

$f = Get-Distress $r
$outcomes += $f
$sensitivities += [pscustomobject]@{
    ID='F'; Lower=(Get-Distress ($r-[decimal]'0.01')).PerShare; Upper=(Get-Distress ($r+[decimal]'0.01')).PerShare; NoDebt=$f.PerShare; Freeze=$f.PerShare
}
'OUTCOME F'
$f | Format-List | Out-String -Width 180
'SENSITIVITIES'
Get-Table $sensitivities @('ID','Lower','Upper','NoDebt','Freeze','FreezeOM','FreezeUnfloored') 4
'OUTCOMES'
Get-Table $outcomes @('ID','Name','Probability','RawPerShare','PerShare') 4
$probability = Get-Sum @($outcomes.Probability)
Assert-Close $probability 1 'Probability sum'
[decimal]$expectedValue = 0
foreach ($result in $outcomes) { $expectedValue += $result.Probability * $result.PerShare }
"Probability weighted value: $expectedValue"
