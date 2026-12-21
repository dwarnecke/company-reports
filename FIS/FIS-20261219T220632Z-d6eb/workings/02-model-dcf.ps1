[CmdletBinding()]
param([ValidateSet('Final','Initial')][string]$Version = 'Final')
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Model inputs. USD millions, millions of shares and decimal rates.
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498d
$equityPremium = [decimal]0.0462d
$discountRate = $treasury + $equityPremium
$shareCount = [decimal]516.470244d
$historicalROIC = [decimal]0.05994d
$cashAtQ3 = [decimal]740
$debtAtQ3 = [decimal]20769
$equityAtQ3 = [decimal]16231
$interestPayable = [decimal]93
$financingHedgeLiability = [decimal]521
$investmentCarrying = [decimal]209
$investmentValue = [decimal]111
$minimumCash = [decimal]740
$corpOwnedCapital = $debtAtQ3 + $equityAtQ3 + $interestPayable + $financingHedgeLiability - $investmentCarrying
$debtShare = $debtAtQ3 / $corpOwnedCapital
$incomeTaxRate = [decimal]0.2325d
$initialGrowth = [decimal]0.0325d
$initialCapexShift = [decimal]0
$initialBankExpenseShift = [decimal]0
# After reading the five selected evidence sources, use the values here.
$finalGrowth = [decimal]0.0325d
$finalCapexShift = [decimal]0
$finalBankExpenseShift = [decimal]0.007d
$finalLegacyRenewal = [decimal]0
$finalRefi = [decimal]0.005d
$cashTaxShields = @(180, 180, 180, 180, 180, 177, 173, 147, 140, 135, 90, 90, 90, 90)
$oldTaxAttributes = @(15,15,15,15,10,10,0,0,0,0)
$oldPurchaseAmort = @(1020,920,800,700,650,600,480,335,200,40)
$debtCoupon = @(.0435d,.045d,.047d,.0485d,.0495d,.050d,.0505d,.051d,.051d,.051d)
$capexRate = @(.106d,.106d,.106d,.108d,.109d,.110d,.112d,.114d,.116d,.117d)
$shareExpenseRate = [decimal]0.018d
$contractAddsRate = [decimal]0.033d
$contractAmortRate = [decimal]0.029d
$organicPpeDaRate = [decimal]0.018d
$organicSoftwareDaRate = [decimal]0.061d
$acquisitionPriceToSales = [decimal]5
$disposalNet = [decimal]80
$dividendPerShare = [decimal]0.44d
$commonBasic = [decimal]515.470244d
$worldpayTaxReserveQ4 = [decimal](498 + 44 - 477)
$stubCashQ4FY = [decimal]2200 - [decimal]1861
$stubFracBefore = [decimal]80/[decimal]92
$stubFracAfter = [decimal]12/[decimal]92
$nextFiscalFrac = [decimal]353/[decimal]365
$fundingMark = $interestPayable + $financingHedgeLiability
$stubCashAfterHedge = $stubCashQ4FY - 29
$excessCash = $cashAtQ3 - $minimumCash + $stubCashAfterHedge*$stubFracBefore + $disposalNet - $dividendPerShare*$commonBasic - $worldpayTaxReserveQ4
$excessAssets = $excessCash + $investmentValue

# Recurring channels begin with mixed FY2026. Q4 total 3349, EBITDA 1390.
$startLegacy = [decimal]7229
$startIssuer = [decimal]2620
$startCapital = [decimal]3351
$startOther = [decimal]330
$q4Revenue = @([decimal]1744,[decimal]645,[decimal]895,[decimal]65)
$q4Sbc = [decimal]45
$q4Expense = @([decimal]536,([decimal]785 - $q4Sbc),[decimal]360,([decimal]278 + 98))
$q4Transition = [decimal]155
$q4PpeDa = [decimal]65
$q4SoftwareDa = [decimal]199
$q4ContractAmort = [decimal]98
$q4BuyDa = [decimal]320
$q4Capex = [decimal]340
$q4ContractAdds = [decimal]122
$q4WC = [decimal]110
$q4Yield = [decimal]218
$q4Taxes = [decimal]55
$fy27BankGrowth = [decimal]0.0075d
$fy27CapitalGrowth = [decimal]-0.005d
$fy27AdjustedEbMargin = [decimal]0.4095d
$fy27OrganicDaShare = [decimal]0.115d
$fy27AdjustedTaxRate = [decimal]0.1225d
$startWC = [decimal]1380 + $q4WC*$stubFracBefore
$startContractAssets = [decimal]1306 + ($q4ContractAdds-$q4ContractAmort)*$stubFracBefore
$startPpe = [decimal]1103 + ($q4Capex*.17d-$q4PpeDa)*$stubFracBefore
$startSoftware = [decimal]3219 + ($q4Capex*.83d-$q4SoftwareDa)*$stubFracBefore
$startAcquired = [decimal]6027 - $q4BuyDa*$stubFracBefore
$startGoodwill = [decimal]25002
$startEarnout = [decimal]125
# Other net assets include operating leases, tax timing, pension/employee accruals and accrual rounding.
$q3OtherNet = $corpOwnedCapital - (1380+1306+1103+3219+6027+25002-125)
$startOtherNet = $q3OtherNet - $disposalNet
$baseEarningsCapacity = @(.019d,.019d,.017d,.016d,.015d,.014d,.012d,.011d,.010d,.010d)
$baseTransactions = @(.047d,.045d,.044d,.041d,.039d,.037d,.035d,.033d,.031d,.029d)
$baseIssuerAccounts = @(.025d,.027d,.025d,.025d,.023d,.022d,.020d,.018d,.016d,.015d)
$baseCapitalVolume = @(.028d,.032d,.034d,.035d,.035d,.033d,.030d,.027d,.024d,.022d)
$baseFeeBank = @(.020d,.019d,.019d,.018d,.018d,.017d,.017d,.016d,.016d,.015d)
$baseFeeIssuer = @(.000d,.002d,.002d,.002d,.002d,.002d,.002d,.002d,.002d,.001d)
$baseFeeCapital = @(.018d,.019d,.019d,.019d,.018d,.017d,.017d,.017d,.016d,.015d)
$marketSlump = @(0,0,-.105d,-.0525d,0,0,0,0,0,0)
$phaseCharges = @(360,300,235,205,190,190,190,190,190,190)
$recoveryPeriod = 4
$cases = [ordered]@{
 A = @{ Name='Installed Base'; Prob=.50d; Bank=.000d; Issuer=.000d; Capital=.000d; Cost=0; Capex=0; Tuck=.0060d; Moat=.024d; P5=16800; P10=20850 }
 B = @{ Name='Platform Adoption'; Prob=.20d; Bank=.025d; Issuer=.025d; Capital=.014d; Cost=-.018d; Capex=.004d; Tuck=.0075d; Moat=.024d; P5=18600; P10=25000 }
 C = @{ Name='Modular Migration'; Prob=.15d; Bank=-.026d; Issuer=.000d; Capital=-.004d; Cost=.036d; Capex=.003d; Tuck=.0050d; Moat=.024d; P5=15150; P10=17600 }
 D = @{ Name='Issuer Insourcing'; Prob=.10d; Bank=.000d; Issuer=-.012d; Capital=.000d; Cost=.011d; Capex=-.002d; Tuck=.0055d; Moat=.024d; P5=15700; P10=19150 }
 E = @{ Name='Service Failure'; Prob=.04d; Bank=-.005d; Issuer=-.008d; Capital=-.003d; Cost=.035d; Capex=.004d; Tuck=.0040d; Moat=0; P5=12600; P10=15700 }
 F = @{ Name='Creditor Restructuring'; Prob=.01d }
}
# Sensitivity ranges are absolute inputs or changes from the common starting rates.
$ranges = [ordered]@{
 Growth = @( .0225d, .0420d, 'Mature nominal growth against economic growth and sector mix')
 BankExpenseShift = @(-.012d, .032d, 'Steady Banking and Issuer cost share, constrained by labor/service and realized savings')
 LegacyRenewal = @(-.018d, .014d, 'Recurring fee or equivalent retention change after year one')
 CapexShift = @(-.014d, .017d, 'Software and hardware intensity, cash plus financed')
 Refi = @(-.006d, .012d, 'Opening blend and subsequent refinancing cost change')
 RShift = @(-.014d, .030d, 'Long-run returns above r for protected segments')
 CapitalVolume = @(-.012d, .016d, 'Capital Markets customer/module volume change')
 TaxShift = @(-.028d, .032d, 'Normalized marginal effective statutory mix')
 WCShift = @(-.018d, .027d, 'Mature trade receivable and prepaid intensity net of offsets')
 PurchaseMultiple = @(3.7d, 6.4d, 'Tuck-in platform purchase price divided by implemented annual sales')
 IssuerCut = @(.13d, .38d, 'D portfolio exit share after conversion')
 ServiceCut = @(.09d,.24d, 'E lost bank client exposure')
 ContractShift = @(-.004d,.008d, 'Net cost to implement and acquire customer contracts')
 OtherCash = @(-250,300, 'Valuation date cash and unlisted securities uncertainty')
}
$parameters = @{
 Growth=$initialGrowth; BankExpenseShift=$initialBankExpenseShift; LegacyRenewal=[decimal]0
 CapexShift=$initialCapexShift; Refi=[decimal]0; RShift=[decimal]0; CapitalVolume=[decimal]0
 TaxShift=[decimal]0; WCShift=[decimal]0; PurchaseMultiple=$acquisitionPriceToSales
 IssuerCut=[decimal]0.24d; ServiceCut=[decimal]0.15d; ContractShift=[decimal]0; OtherCash=[decimal]0
}
$finalParameters = $parameters.Clone()
$finalParameters.Growth=$finalGrowth
$finalParameters.BankExpenseShift=$finalBankExpenseShift
$finalParameters.CapexShift=$finalCapexShift
$finalParameters.LegacyRenewal=$finalLegacyRenewal
$finalParameters.Refi=$finalRefi

function Product-Rate ([decimal]$activity,[decimal]$price) {
    (1+$activity)*(1+$price)
}

function Step-CapitalMarkets ([decimal[]]$lines,[decimal]$volume,[decimal]$fee,[decimal]$tuck) {
    $subscription = $lines[0]*(Product-Rate $volume $fee)
    $license = $lines[1]*(1+$volume*.65d)
    $services = $lines[2]*(1+$volume*.80d)
    $acquiredSales = ($subscription+$license+$services)*$tuck
    @(($subscription+$acquiredSales), $license, $services, $acquiredSales)
}

function Measure-Cost ($run,[decimal]$legacy,[decimal]$issuer,[decimal]$capital,[decimal]$corporate,
                       [decimal]$loss,[decimal]$taper,[int]$year,[decimal]$bankShift) {
    # Rate x processed volume proxies direct cost; funded platform and staff scale more slowly than sales.
    $direct = $legacy*(.164d-.007d*$taper) + $issuer*(.213d-.007d*$taper) + $capital*.061d
    $personnel = $legacy*(.234d-.011d*$taper) + $issuer*(.165d-.012d*$taper) + $capital*(.250d-.011d*$taper)
    $infra = $legacy*(.040d-.003d*$taper) + $issuer*(.097d-.013d*$taper) + $capital*(.035d-.003d*$taper)
    $allocated = $legacy*.091d + $issuer*.051d + $capital*.126d
    $other = $legacy*.020d + $issuer*.022d + $capital*.012d
    # Incremental revenue confers scale only after safe migration. Attrition strands delivery capacity.
    $personnel += ($legacy+$issuer)*([decimal]$run.Cost+$bankShift)*$taper*.65d
    $infra += ($legacy+$issuer)*([decimal]$run.Cost+$bankShift)*$taper*.35d
    if ($loss -lt 0) { $personnel += -$loss*([decimal]0.12d*$legacy+[decimal]0.18d*$issuer) }
    $central = [decimal]995
    for ($k=0; $k -lt ($year-1); $k++) { $central *= [decimal]1.022d }
    $central -= [decimal]135*$taper
    $central += $corporate*.22d
    $sbc = ($legacy+$issuer+$capital+$corporate)*$shareExpenseRate
    @($direct,$personnel,$infra,($allocated+$other+$central),$sbc)
}

function Get-Forecast ($id,$run,$assumptions,[decimal]$rate,[switch]$NoBorrow,[switch]$Freeze) {
    # All maturity rollovers leave principal unchanged except net investment and required cures.
    $legacyCores = $startLegacy*[decimal]0.58d
    $legacyRails = $startLegacy*[decimal]0.29d
    $legacyProject = $startLegacy-$legacyCores-$legacyRails
    $issuerAccounts = $startIssuer*[decimal]0.48d
    $issuerTransactions = $startIssuer*[decimal]0.42d
    $issuerAddons = $startIssuer-$issuerAccounts-$issuerTransactions
    $marketLines = @(($startCapital*[decimal]0.74d),($startCapital*[decimal]0.17d),($startCapital*[decimal]0.09d))
    $otherRevenue = $startOther
    $priorRevenue = $startLegacy+$startIssuer+$startCapital+$startOther
    $wc = $startWC
    $contractAssets = $startContractAssets
    $netPpe = $startPpe
    $netSoftware = $startSoftware
    $acquiredAssets = $startAcquired
    $goodwill = $startGoodwill
    $otherNet = $startOtherNet
    $earnout = $startEarnout
    $debt = $debtAtQ3
    $operatingEquity = $wc+$contractAssets+$netPpe+$netSoftware+$acquiredAssets+$goodwill+$otherNet-$earnout-$debt-$fundingMark
    $discountFactor = [decimal]1
    $pvFlows = [decimal]0
    $acquisitionCosts = [System.Collections.Generic.List[decimal]]::new()
    $rows = [System.Collections.Generic.List[object]]::new()
    $frozen = $null
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $taper = [decimal][Math]::Min([decimal]1, [decimal]$i/[decimal]6)
        $deployment = [decimal][Math]::Min([decimal]1, [decimal]$i/[decimal]2)
        $marketMomentum = $deployment
        if ($year -gt 6) { $marketMomentum *= 1-([decimal]($year-6)*.14d) }
        $renewals = [decimal]$assumptions.LegacyRenewal*$deployment
        $legacyCores *= Product-Rate ([decimal]$baseEarningsCapacity[$i]+[decimal]$run.Bank*$marketMomentum*.72d) ([decimal]$baseFeeBank[$i]+.006d+[decimal]$run.Bank*$marketMomentum*.46d+$renewals)
        $legacyRails *= Product-Rate ([decimal]$baseTransactions[$i]+[decimal]$run.Bank*$marketMomentum*.85d) (-.007d+[decimal]$run.Bank*$marketMomentum*.30d+$renewals)
        $legacyProject *= 1+([decimal]$run.Bank*$marketMomentum*.60d)+.010d
        $issuerAccounts *= Product-Rate ([decimal]$baseIssuerAccounts[$i]+[decimal]$run.Issuer*$marketMomentum*.8d) ([decimal]$baseFeeIssuer[$i]+[decimal]$run.Issuer*$marketMomentum*.30d)
        $issuerTransactions *= Product-Rate ([decimal]$baseTransactions[$i]+[decimal]$run.Issuer*$marketMomentum) ([decimal]$baseFeeIssuer[$i]-.007d)
        $issuerAddons *= 1+.048d+[decimal]$run.Issuer*$marketMomentum*1.1d
        if ($id -eq 'D' -and $year -eq 3) {
            $exit = 1-[decimal]$assumptions.IssuerCut
            $issuerAccounts*=$exit; $issuerTransactions*=$exit; $issuerAddons*=$exit
        }
        if ($id -eq 'E' -and $year -eq 2) {
            $exit = 1-[decimal]$assumptions.ServiceCut
            $legacyCores*=$exit; $legacyRails*=$exit; $legacyProject*=$exit
            $issuerAccounts*=($exit-.025d); $issuerTransactions*=($exit-.025d); $issuerAddons*=($exit-.025d)
            $marketLines = @($marketLines | ForEach-Object { $_*($exit+.035d) })
        }
        if ($id -eq 'E' -and $year -eq 3) {
            $legacyCores*=.972d; $legacyRails*=.972d; $issuerAccounts*=.967d; $issuerTransactions*=.967d
            $marketLines = @($marketLines | ForEach-Object { $_*.977d })
        }
        $tuck = [decimal]0
        if ($year -ge 4 -and ($id -ne 'E' -or $year -ge 6)) {
            $tuck = [decimal]$run.Tuck * [Math]::Min([decimal]1,([decimal]($year-3)/3))
        }
        $buyLegacy = ($legacyCores+$legacyRails+$legacyProject)*$tuck
        $buyIssuer = ($issuerAccounts+$issuerTransactions+$issuerAddons)*$tuck*.65d
        $legacyCores += $buyLegacy
        $issuerAccounts += $buyIssuer
        $cap = Step-CapitalMarkets $marketLines ([decimal]$baseCapitalVolume[$i]+[decimal]$run.Capital*$marketMomentum+[decimal]$assumptions.CapitalVolume*$deployment) ([decimal]$baseFeeCapital[$i]) $tuck
        $marketLines = @($cap[0],$cap[1],$cap[2])
        $corporate = [Math]::Max([decimal]100, $otherRevenue*[decimal]0.83d)
        $otherRevenue = $corporate
        $volumeLoss=[decimal]$marketSlump[$i]
        $legacy = $legacyCores+$legacyRails*(1+$volumeLoss)+$legacyProject
        $issuer = $issuerAccounts+$issuerTransactions*(1+$volumeLoss)+$issuerAddons
        $capital = $marketLines[0]+$marketLines[1]+$marketLines[2]
        if ($year -eq 1) {
            # The FY27 expiration/licensing headwind reduces reported sales only in year one.
            $legacy = ($startLegacy+$startIssuer)*(1+$fy27BankGrowth)-$issuer
            $capital = $startCapital*(1+$fy27CapitalGrowth)
        }
        $acq = ($buyLegacy+$buyIssuer+$cap[3])*[decimal]$assumptions.PurchaseMultiple
        $beforeStubRevenue = $legacy+$issuer+$capital+$corporate
        $cost = Measure-Cost $run $legacy $issuer $capital $corporate $volumeLoss $taper $year ([decimal]$assumptions.BankExpenseShift)
        $transition = [decimal]$phaseCharges[$i]
        if ($id -eq 'B' -and $year -ge 2 -and $year -le 4) { $transition += 65 }
        if ($id -eq 'C' -and $year -ge 3 -and $year -le 6) { $transition += 70 }
        if ($id -eq 'D' -and $year -ge 3 -and $year -le 5) { $transition += 100 }
        if ($id -eq 'E') { $transition += [decimal](@(0,570,490,310,180,95,40,0,0,0)[$i]) }
        $capex = $beforeStubRevenue * ([decimal]$capexRate[$i]+([decimal]$run.Capex+[decimal]$assumptions.CapexShift)*$taper)
        $origination = $beforeStubRevenue*($contractAddsRate+[decimal]$assumptions.ContractShift*$taper+$tuck*.35d)
        $contractAmort = $beforeStubRevenue*$contractAmortRate
        $ppeDa = $beforeStubRevenue*$organicPpeDaRate
        $softwareDa = $beforeStubRevenue*$organicSoftwareDaRate
        $purchasedAmort = [decimal]$oldPurchaseAmort[$i]
        for ($k=[Math]::Max(0,$i-6); $k -lt $i; $k++) { $purchasedAmort += $acquisitionCosts[$k]*.25d/6 }
        $acquisitionCosts.Add($acq)
        $settlePay = [decimal](@(0,25,25,25,25,25,0,0,0,0)[$i])
        # Harvest a portion of short dated taxes and customer timing, then add financeable WC with sales.
        $arRatio = [decimal]0.177d - .007d*$taper
        $prepaidRatio = [decimal]0.117d + [decimal]$assumptions.WCShift*$taper
        $apRatio = [decimal]0.175d - .006d*$taper
        $deferredRatio = [decimal]0.068d
        $settlementRatio = [decimal]-.004d
        $cashFloor = $minimumCash * ([decimal]0.60d + .40d*$beforeStubRevenue/13530)
        $targetWC = $cashFloor+$beforeStubRevenue*($arRatio+$prepaidRatio-$apRatio-$deferredRatio+$settlementRatio)
        if ($id -eq 'E' -and $year -ge 2) {
            $targetWC += [decimal](@(0,350,420,300,170,80,40,0,0,0)[$i])
        }
        $actualRunRate = [decimal]$debtCoupon[$i] + [decimal]$assumptions.Refi*$deployment
        if ($id -eq 'D' -and $year -ge 3 -and $year -le 6) { $actualRunRate+=.0045d }
        if ($id -eq 'C' -and $year -ge 3) { $actualRunRate+=.003d }
        if ($id -eq 'E') { $actualRunRate += [decimal](@(0,.008d,.014d,.014d,.011d,.008d,.005d,.003d,.001d,0)[$i]) }
        $interest = $debt*$actualRunRate
        $taxRate=$incomeTaxRate+[decimal]$assumptions.TaxShift
        $taxShields = [decimal]$cashTaxShields[$i]+[decimal]$oldTaxAttributes[$i]
        $firstFullTax = [decimal]0
        if ($year -eq 1) {
            $rawComparableEbitda = $beforeStubRevenue-$cost[0]-$cost[1]-$cost[2]-$cost[3]-$cost[4]+$contractAmort
            $cost[3] += $rawComparableEbitda-$beforeStubRevenue*$fy27AdjustedEbMargin
            $softwareDa = $beforeStubRevenue*$fy27OrganicDaShare-$ppeDa-$contractAmort
            $adjustedTaxBase = $beforeStubRevenue*($fy27AdjustedEbMargin-$fy27OrganicDaShare)-$interest
            $firstFullTax = [Math]::Max([decimal]0,$adjustedTaxBase*($fy27AdjustedTaxRate+[decimal]$assumptions.TaxShift)-$transition*$taxRate)
            $legacy = $legacy*$nextFiscalFrac+$q4Revenue[0]*$stubFracAfter
            $issuer = $issuer*$nextFiscalFrac+$q4Revenue[1]*$stubFracAfter
            $capital = $capital*$nextFiscalFrac+$q4Revenue[2]*$stubFracAfter
            $corporate = $corporate*$nextFiscalFrac+$q4Revenue[3]*$stubFracAfter
            $cost = @(
                $cost[0]*$nextFiscalFrac+$q4Expense[0]*$stubFracAfter
                $cost[1]*$nextFiscalFrac+$q4Expense[1]*$stubFracAfter
                $cost[2]*$nextFiscalFrac+$q4Expense[2]*$stubFracAfter
                $cost[3]*$nextFiscalFrac+$q4Expense[3]*$stubFracAfter
                $cost[4]*$nextFiscalFrac+$q4Sbc*$stubFracAfter
            )
            $capex=$capex*$nextFiscalFrac+$q4Capex*$stubFracAfter
            $ppeDa=$ppeDa*$nextFiscalFrac+$q4PpeDa*$stubFracAfter
            $softwareDa=$softwareDa*$nextFiscalFrac+$q4SoftwareDa*$stubFracAfter
            $purchasedAmort=$purchasedAmort*$nextFiscalFrac+$q4BuyDa*$stubFracAfter
            $origination=$origination*$nextFiscalFrac+$q4ContractAdds*$stubFracAfter
            $contractAmort=$contractAmort*$nextFiscalFrac+$q4ContractAmort*$stubFracAfter
            $interest=$interest*$nextFiscalFrac+$q4Yield*$stubFracAfter
            $transition=$transition*$nextFiscalFrac+$q4Transition*$stubFracAfter
        }
        $revenue=$legacy+$issuer+$capital+$corporate
        $purchasedAmort=[Math]::Min($acquiredAssets,$purchasedAmort)
        $da=$ppeDa+$softwareDa+$purchasedAmort+$contractAmort
        # Operating cost rates include contract amortization. Reverse it for filing-comparable EBITDA.
        $adjEbitda=$revenue-$cost[0]-$cost[1]-$cost[2]-$cost[3]-$cost[4]+$contractAmort
        $ebit=$adjEbitda-$transition-$da
        $wcInvestment=$targetWC-$wc
        if ($year -eq 6) {
            $frozen=@{ EBIT=$ebit/$revenue; Capex=$capex/$revenue; Ppe=$ppeDa/$revenue
                        DA=$da/$revenue; Purchase=$purchasedAmort/$revenue
                        ContractAmort=$contractAmort/$revenue; WC=$targetWC/$revenue }
        }
        if ($Freeze -and $year -gt 6) {
            $capex=$revenue*$frozen.Capex
            $ppeDa=$revenue*$frozen.Ppe
            $purchasedAmort=[Math]::Min($acquiredAssets,$revenue*$frozen.Purchase); $contractAmort=$revenue*$frozen.ContractAmort
            $da=$revenue*$frozen.DA
            $softwareDa=$da-$ppeDa-$purchasedAmort-$contractAmort
            $targetWC=$revenue*$frozen.WC; $wcInvestment=$targetWC-$wc
            $ebit=$revenue*$frozen.EBIT
        }
        $pretax=$ebit-$interest
        $bookTax=$pretax*$taxRate
        $normalizedTax=[Math]::Max([decimal]0,($pretax+$purchasedAmort)*$taxRate-$taxShields)
        if ($year -eq 1) {
            $normalizedTax=$firstFullTax*$nextFiscalFrac+$q4Taxes*$stubFracAfter
        }
        $ni=$pretax-$normalizedTax-3
        $reinvestmentOther=$origination+$acq+$settlePay
        $netInvestment=$capex-$da+$wcInvestment+$reinvestmentOther
        $netBorrow=$debtShare*$netInvestment
        if ($id -eq 'E' -and $year -ge 2 -and $year -le 6) {
            # Conditional waiver followed by sponsor/owner cash cure at the model discount rate.
            $ceiling = [decimal](@(0,4.4d,4.15d,3.90d,3.75d,3.75d)[$i])
            $eligibleEbitda=$adjEbitda-$contractAmort
            $netBorrow = [Math]::Min($netBorrow, $ceiling*$eligibleEbitda-$debt)
        }
        if ($NoBorrow) { $netBorrow=[Math]::Min([decimal]0,$netBorrow) }
        $netBorrow=[Math]::Max(-$debt,$netBorrow)
        $owner=$ni-$netInvestment+$netBorrow
        $wc=$targetWC
        $netPpe+=$capex*.17d-$ppeDa
        $netSoftware+=$capex*.83d-$softwareDa
        $acquiredAssets+=$acq*.25d-$purchasedAmort
        $goodwill+=$acq*.75d
        $contractAssets+=$origination-$contractAmort
        $earnout-=$settlePay
        $debt+=$netBorrow
        $operatingEquity+=$ni-$owner
        $assetCapital=$wc+$netPpe+$netSoftware+$acquiredAssets+$goodwill+$contractAssets+$otherNet-$earnout
        $capitalSources=$debt+$fundingMark+$operatingEquity
        if ([Math]::Abs($assetCapital-$capitalSources) -gt .000001d) { throw "Balance failure: $id $year" }
        if ($netPpe -lt 0 -or $netSoftware -lt 0 -or $contractAssets -lt 0) { throw "Negative operating assets: $id $year" }
        $discountFactor *= 1+$rate
        $pv = $owner/$discountFactor
        $pvFlows+=$pv
        $rows.Add([pscustomobject][ordered]@{
            ID=$id; Period=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Legacy=$legacy; Issuer=$issuer; Capital=$capital; Corporate=$corporate; Revenue=$revenue; Growth=$revenue/$priorRevenue-1
            Direct=$cost[0]; Labor=$cost[1]; Infra=$cost[2]; Overhead=$cost[3]; SBC=$cost[4]; AdjEBITDA=$adjEbitda; Transition=$transition
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; CashTax=$normalizedTax; BookTax=$bookTax; NetIncome=$ni; BookIncome=$pretax-$bookTax-3
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; Acquisitions=$acq; ContractSpend=$origination
            OtherInvestment=$reinvestmentOther; NetInvestment=$netInvestment; NetBorrow=$netBorrow; Owner=$owner; PV=$pv
            WC=$wc; ContractAssets=$contractAssets; PPENet=$netPpe; SoftwareNet=$netSoftware; AcquiredNet=$acquiredAssets
            Goodwill=$goodwill; OtherNet=$otherNet; Earnout=$earnout; InvestedCapital=$assetCapital; Debt=$debt
            OtherFinancing=$fundingMark; OpEquity=$operatingEquity; Sources=$capitalSources; Balance=$assetCapital-$capitalSources; Coupon=$actualRunRate; PurchaseAmort=$purchasedAmort
        })
        $priorRevenue=$revenue
    }
    $last=$rows[9]
    $g=[decimal]$assumptions.Growth
    $terminalRate=$rate
    if ($run.Moat -gt 0) { $terminalRate = $discountRate+[decimal]$run.Moat+[decimal]$assumptions.RShift }
    $terminalRevenue=$last.Revenue*(1+$g)
    $terminalEbit=$terminalRevenue*$last.Margin
    $taxRate=$incomeTaxRate+[decimal]$assumptions.TaxShift
    $terminalNopat=$terminalEbit*(1-$taxRate)
    $terminalInterest=$last.Debt*$last.Coupon
    $terminalNet=$terminalEbit-$terminalInterest-($terminalEbit-$terminalInterest+$last.PurchaseAmort*(1+$g))*$taxRate-3*(1+$g)
    $terminalInvest=$g/$terminalRate*$terminalNopat
    $terminalLoan=$debtShare*$terminalInvest
    if ($NoBorrow) { $terminalLoan=0 }
    $terminalOwner=$terminalNet-$terminalInvest+$terminalLoan
    $terminalValue=$terminalOwner/($rate-$g)
    # The remaining life of the acquired finite tax shield is separate from perpetual cash flow.
    $taxPV=[decimal]0
    $factor=$discountFactor
    for ($i=10; $i -lt $cashTaxShields.Count; $i++) {
        $factor*=1+$rate
        $taxPV += [decimal]$cashTaxShields[$i]/$factor
    }
    $perShare=($pvFlows+$terminalValue/$discountFactor+$taxPV+$excessAssets+[decimal]$assumptions.OtherCash)/$shareCount
    [pscustomobject]@{
        ID=$id; Rows=$rows; Unfloored=$perShare; PerShare=[Math]::Max([decimal]0,$perShare)
        PVFlows=$pvFlows; PVTerminal=$terminalValue/$discountFactor; TaxPV=$taxPV; TerminalValue=$terminalValue
        TerminalOwner=$terminalOwner; TerminalInterest=$terminalInterest; TerminalNopat=$terminalNopat; TerminalInvest=$terminalInvest
        TerminalDebt=$terminalLoan; TerminalNet=$terminalNet; TerminalEbit=$terminalEbit; TerminalRevenue=$terminalRevenue
        Return=$terminalRate; Fraction=$g/$terminalRate; EndMargin=$last.Margin
    }
}

function Get-Default {
    # Distressed mid-case at year 4. Enterprise proceeds are priced after operating lease expense.
    $ebitda = [decimal]2800
    $multiple = [decimal]5.5d
    $sale = $ebitda*$multiple
    $cashAtSale = [decimal]600
    $seniorPrincipal = [decimal]19600
    $priorityCost = [decimal]950
    $additional = [decimal]600
    $raw = $sale+$cashAtSale-$seniorPrincipal-$priorityCost-$additional
    [pscustomobject]@{ ID='F'; Proceeds=$sale; Cash=$cashAtSale; Principal=$seniorPrincipal; Priority=$priorityCost; Additional=$additional; Raw=$raw }
}
function Get-Weighted ($assumptions,[decimal]$rate,[switch]$NoBorrow,[switch]$Freeze) {
    $weighted=[decimal]0
    foreach ($id in @('A','B','C','D','E')) {
        $run=Get-Forecast $id $cases[$id] $assumptions $rate -NoBorrow:$NoBorrow -Freeze:$Freeze
        $weighted+=$run.PerShare*[decimal]$cases[$id].Prob
    }
    $default=Get-Default
    $factor=[decimal]1
    for ($i=0;$i -lt $recoveryPeriod;$i++) { $factor*=1+$rate }
    $weighted+[Math]::Max([decimal]0,$default.Raw/$factor/$shareCount)*[decimal]$cases.F.Prob
}
function Write-Result ($scenario,$name) {
    $scenario.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-${name}-$($scenario.ID).csv")
    '{0} {1}: PV explicit {2:N2}, PV TV {3:N2}, PV tax {4:N2}, full TV {5:N2}, per share {6:N4}, raw {7:N4}; P5/P10 revenue {8:N2}/{9:N2}' -f
      $name,$scenario.ID,$scenario.PVFlows,$scenario.PVTerminal,$scenario.TaxPV,$scenario.TerminalValue,$scenario.PerShare,$scenario.Unfloored,$scenario.Rows[4].Revenue,$scenario.Rows[9].Revenue
}

if (([decimal]1.10d*[decimal]1.10d) -ne [decimal]1.21d -or ([decimal]121/([decimal]1.10d*[decimal]1.10d)) -ne 100) { throw 'Decimal check failed' }
$pSum = [decimal]0
foreach($case in $cases.Values) { $pSum += [decimal]$case.Prob }
if ($pSum -ne 1) { throw 'Probabilities do not sum to one' }
$selectedParameters = $parameters
if ($Version -eq 'Final') { $selectedParameters = $finalParameters }
'Valuation inputs: r={0} Treasury={1} ERP={2} L={3} IC={4} excess cash={5} excess assets={6} shares={7} historical ROIC={8}' -f $discountRate,$treasury,$equityPremium,$debtShare,$corpOwnedCapital,$excessCash,$excessAssets,$shareCount,$historicalROIC
$default=Get-Default
$default | Format-List
$valuations = foreach ($id in @('A','B','C','D','E')) {
    $model=Get-Forecast $id $cases[$id] $selectedParameters $discountRate
    Write-Result $model $Version | Write-Host
    $low=Get-Forecast $id $cases[$id] $selectedParameters ($discountRate-.01d)
    $high=Get-Forecast $id $cases[$id] $selectedParameters ($discountRate+.01d)
    $lever=Get-Forecast $id $cases[$id] $selectedParameters $discountRate -NoBorrow
    $hold=Get-Forecast $id $cases[$id] $selectedParameters $discountRate -Freeze
    [pscustomobject]@{ ID=$id; Prob=$cases[$id].Prob; Base=$model.PerShare; Raw=$model.Unfloored; LowRate=$low.PerShare; HighRate=$high.PerShare
        NoLoan=$lever.PerShare; PreFade=$hold.PerShare; TV=$model.TerminalValue; TVPV=$model.PVTerminal; ExpPV=$model.PVFlows
        FiniteTaxPV=$model.TaxPV; TermSales=$model.TerminalRevenue; TermEbit=$model.TerminalEbit; TermNOPAT=$model.TerminalNopat; TermNI=$model.TerminalNet
        TermInterest=$model.TerminalInterest; TermInvest=$model.TerminalInvest; TermBorrow=$model.TerminalDebt; TermFCFE=$model.TerminalOwner
        R=$model.Return; Reinvest=$model.Fraction; Margin10=$model.EndMargin }
}
$defaultFactor=[decimal]1
for($i=0;$i -lt $recoveryPeriod;$i++) { $defaultFactor*=1+$discountRate }
$valuations += [pscustomobject]@{ ID='F'; Prob=.01d; Base=0; Raw=$default.Raw/$defaultFactor/$shareCount; LowRate=0; HighRate=0; NoLoan=0; PreFade=0 }
$valuations | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-${Version}-values.csv")
$valuations | Format-Table ID,Prob,Base,Raw,LowRate,HighRate,NoLoan,PreFade,TermInvest,TermFCFE
$weighted = Get-Weighted $selectedParameters $discountRate
'Weighted {0}: {1:N6}' -f $Version,$weighted
$ranking = foreach($key in $ranges.Keys) {
    $set=$ranges[$key]
    $atLow=$selectedParameters.Clone()
    $atHigh=$selectedParameters.Clone()
    $atLow[$key]=[decimal]$set[0]
    $atHigh[$key]=[decimal]$set[1]
    $valueLow=Get-Weighted $atLow $discountRate
    $valueHigh=Get-Weighted $atHigh $discountRate
    [pscustomobject]@{ Key=$key; Base=$selectedParameters[$key]; Low=$atLow[$key]; High=$atHigh[$key]; ValueLow=$valueLow; ValueHigh=$valueHigh
                      Swing=[Math]::Abs($valueHigh-$valueLow); Basis=$set[2] }
}
$ranking | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-${Version}-ranges.csv")
$ranking | Sort-Object Swing -Descending | Format-Table Key,Base,Low,High,ValueLow,ValueHigh,Swing


