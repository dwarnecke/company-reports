# USD millions except shares in millions, rates as decimals and years as integers.
# Source inputs are annotated in 03-model.md. Forecast assumptions are judgments.
param([switch]$Detailed)
$ErrorActionPreference = 'Stop'

$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$equityRiskPremium = [decimal]0.0441
$shares = [decimal]384.045881
$excessAssets = [decimal]0
$taxRate = [decimal]0.24
$minimumJurisdictionTaxRate = [decimal]0.012
$maxAnnualShield = [decimal]12
$taxShieldShare = [decimal]0.35
$nciIncome = [decimal]23
$filedCet1Ratio = [decimal]0.1796
$targetCet1Proxy = [decimal]0.14

$september = [ordered]@{
    Liquidity = [decimal]6332; Loans = [decimal]10001; OtherFinance = [decimal]518
    TradeReceivables = [decimal]522; TangibleAndSoftware = [decimal]347; Intangibles = [decimal]323
    Goodwill = [decimal]659; DeferredTax = [decimal]25; OtherAssets = [decimal]535
    Deposits = [decimal]12733; Warehouse = [decimal]569; CreditLinkedNotes = [decimal]218
    Hedges = [decimal]73; OtherBankDebt = [decimal]134; SeniorDebt = [decimal]457
    SubDebt = [decimal]177; CommercialPaper = [decimal]100; TradePayables = [decimal]1491
    LeaseLiability = [decimal]58; OtherLiabilities = [decimal]335
    Common = [decimal]2363; Nci = [decimal]231; Assets = [decimal]18939
}
$historical = [ordered]@{
    Revenue = [decimal]4145; Gmv = [decimal]145090
    Fy24Equity = [decimal]2257; Fy24FinDebt = [decimal]452
    Fy25Equity = [decimal]2684; Fy25FinDebt = [decimal]757
    Fy25EbitReported = [decimal]-230; LtmEbitReported = [decimal]-21
    Fy25FinInterestProxy = [decimal]35; LtmFinInterestProxy = [decimal]49
}
$firstQuarterBridge = [ordered]@{
    # Q4 2026 estimate. Four guide midpoints and the two derived total cost lines.
    Gmv = [decimal]43600; FairMix = [decimal]0.15; Revenue = [decimal]1057
    Sale = [decimal]75; CreditInterest = [decimal]211; LiquidityInterest = [decimal]55
    ReportedTmd = [decimal]429; ReportedAoi = [decimal]110
    Processing = [decimal]257; Provision = [decimal]218
    Technology = [decimal]108; Sales = [decimal]94; Service = [decimal]49
    Overhead = [decimal]68; Sbc = [decimal]42; NonLeaseDa = [decimal]18
    LeaseDaIncludedInOperatingRent = [decimal]6; Restructuring = [decimal]3
    CashCapex = [decimal]9; FinRate = [decimal]0.06; Nci = [decimal]6
    Fy26Gmv = [decimal]150000; MonthsOfQ4BeforeValuation = [decimal]2
    Fy27Weight = [decimal]11 / [decimal]12
}
$legal = [ordered]@{
    RecoveryProbability = [decimal]0.60; GrossAwardOrSettlement = [decimal]1500
    KlarnaFraction = [decimal]0.55; TaxRate = [decimal]0.206; PaymentPeriod = 4
}
$distress = [ordered]@{
    Probability = [decimal]0.05; ResolutionPeriod = 2
    LoanHaircut = [decimal]0.18; IntangibleHaircut = [decimal]0.70
    OtherFinanceHaircut = [decimal]0.20; OtherAssetsHaircut = [decimal]0.20
    LiquidityHaircut = [decimal]0.01; Costs = [decimal]275
}
$lastGrowthPeriod = 10
$preFadePeriod = 4

# Driver order for the three anchor rows in each case. Anchors are FY2027,
# P4, P10. Fee, sale, treasury income and transaction costs are fractions of
# GMV. Product interest is a fraction of the product's own GMV. Corporate
# operating costs, D&A, cash capex and WC are fractions of revenue.
$driverNames = @('FairMix','Fee','FairInterest','ShortInterest','Sale','Treasury',
    'Processing','Provision','OperatingFunding','Tech','Sales','Service','Overhead',
    'Sbc','Da','Capex','Wc')
$cases = @(
    @{
        Id='A'; Name='Integrated Network'; Weight=[decimal]0.30; G=[decimal]0.03
        Return=[decimal]0.145; FinRate=[decimal]0.060; TaxShield=[decimal]40
        Growth=[decimal[]](.16,.16,.15,.13,.105,.085,.068,.055,.045,.036)
        Balance=[decimal[]](.200,.045,.0035,.45,.0063)
        First=[decimal[]](.160,.0185,.0305,.0020,.00155,.00122,.00680,.00560,.00425,.101,.091,.052,.074,.034,.016,.009,.600)
        Peak =[decimal[]](.225,.0194,.0325,.0020,.00155,.00115,.00655,.00560,.00420,.083,.075,.039,.048,.028,.013,.013,.720)
        Last =[decimal[]](.250,.0191,.0315,.0020,.00140,.00115,.00655,.00555,.00435,.087,.081,.043,.050,.027,.012,.014,0)
    }, @{
        Id='B'; Name='Checkout Services'; Weight=[decimal]0.10; G=[decimal]0.028
        Return=[decimal]0.120; FinRate=[decimal]0.0625; TaxShield=[decimal]35
        Growth=[decimal[]](.12,.115,.10,.085,.068,.057,.048,.04,.036,.032)
        Balance=[decimal[]](.130,.044,.0040,.45,.0060)
        First=[decimal[]](.153,.0186,.0280,.0019,.00160,.00122,.00680,.00550,.00410,.102,.093,.052,.073,.034,.016,.009,.510)
        Peak =[decimal[]](.162,.0196,.0265,.0018,.00180,.00115,.00680,.00520,.00375,.095,.087,.047,.059,.031,.012,.011,.500)
        Last =[decimal[]](.150,.0199,.0240,.0018,.00170,.00115,.00680,.00505,.00370,.092,.089,.049,.061,.029,.011,.012,0)
    }, @{
        Id='C'; Name='Selective Credit'; Weight=[decimal]0.35; G=[decimal]0.028
        Return=[decimal]0.130; FinRate=[decimal]0.065; TaxShield=[decimal]35
        Growth=[decimal[]](.10,.095,.085,.075,.065,.055,.047,.040,.035,.031)
        Balance=[decimal[]](.190,.046,.0030,.44,.0065)
        First=[decimal[]](.160,.0185,.0312,.0020,.00140,.00122,.00680,.00570,.00425,.100,.089,.053,.074,.034,.016,.0085,.550)
        Peak =[decimal[]](.183,.0185,.0340,.0020,.00135,.00115,.00670,.00555,.00400,.084,.076,.043,.054,.029,.012,.011,.610)
        Last =[decimal[]](.190,.0179,.0330,.0020,.00120,.00115,.00675,.00560,.00405,.083,.075,.044,.054,.026,.010,.011,0)
    }, @{
        Id='D'; Name='Payment Utility'; Weight=[decimal]0.20; G=[decimal]0.020
        Return=[decimal]0.105; FinRate=[decimal]0.070; TaxShield=[decimal]20
        Growth=[decimal[]](.05,.04,.022,.005,0,.01,.016,.02,.022,.022)
        Balance=[decimal[]](.120,.044,.0020,.47,.0055)
        First=[decimal[]](.145,.0185,.0295,.0019,.00120,.00122,.00690,.00600,.00440,.101,.088,.053,.075,.034,.016,.0075,.490)
        Peak =[decimal[]](.128,.0179,.0280,.0018,.00092,.00115,.00695,.00585,.00430,.080,.066,.047,.055,.025,.010,.008,.390)
        Last =[decimal[]](.115,.0172,.0270,.0017,.00080,.00115,.00685,.00545,.00410,.070,.060,.041,.043,.021,.0085,.009,0)
    }
)

function Get-Sum([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}

function Get-Discount([decimal]$Rate, [int]$Years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $Years; $year++) { $factor *= (1 + $Rate) }
    [decimal]1 / $factor
}

if ((Get-Discount .10 2) -ne ([decimal]1 / [decimal]1.21)) { throw 'Expected 1 / 1.21.' }
if ((Get-Sum ($cases.Weight + $distress.Probability)) -ne 1) { throw 'Operating probabilities must sum to 1.' }

$discountRate = $treasury + $equityRiskPremium
$startingDebt = Get-Sum @($september.OtherBankDebt, $september.SeniorDebt, $september.SubDebt, $september.CommercialPaper)
$reportedIc = Get-Sum @($september.Common, $september.Nci, $startingDebt)
$leverage = $startingDebt / $reportedIc
$startingWc = $reportedIc - $september.TangibleAndSoftware - $september.Goodwill - $september.DeferredTax
$startingTangibleCommon = $september.Common - $september.Intangibles - $september.Goodwill - $september.DeferredTax
$q4FinInterest = $startingDebt * $firstQuarterBridge.FinRate / 4
$q4Fees = $firstQuarterBridge.Revenue - $firstQuarterBridge.Sale - $firstQuarterBridge.CreditInterest - $firstQuarterBridge.LiquidityInterest
$q4OpFunding = $firstQuarterBridge.Revenue - $firstQuarterBridge.ReportedTmd - $firstQuarterBridge.Processing - $firstQuarterBridge.Provision - $q4FinInterest
$q4CashlikeOpex = Get-Sum @($firstQuarterBridge.Technology, $firstQuarterBridge.Sales, $firstQuarterBridge.Service, $firstQuarterBridge.Overhead)
if ($q4CashlikeOpex -ne ($firstQuarterBridge.ReportedTmd - $firstQuarterBridge.ReportedAoi)) { throw 'Q4 guide bridge failed.' }
$q4ReportedEbit = $firstQuarterBridge.ReportedAoi - $firstQuarterBridge.Sbc - $firstQuarterBridge.NonLeaseDa - $firstQuarterBridge.LeaseDaIncludedInOperatingRent - $firstQuarterBridge.Restructuring
$q4NormalizedEbit = $q4ReportedEbit + $firstQuarterBridge.Restructuring + $q4FinInterest
$q4Tax = $q4ReportedEbit * $taxRate
$q4Common = $q4ReportedEbit - $q4Tax - $firstQuarterBridge.Nci
$octNovFraction = $firstQuarterBridge.MonthsOfQ4BeforeValuation / 3
$decFraction = 1 - $octNovFraction
$preValueCommon = $q4Common * $octNovFraction
$preValueFixedChange = ($firstQuarterBridge.CashCapex - $firstQuarterBridge.NonLeaseDa) * $octNovFraction
$preValueLiquidityChange = $preValueCommon - $preValueFixedChange
$openingCommon = $september.Common + $preValueCommon
$openingFixed = $september.TangibleAndSoftware + $preValueFixedChange
$openingWc = $startingWc + $preValueLiquidityChange
$netLegalReceipt = $legal.GrossAwardOrSettlement * $legal.KlarnaFraction * (1 - $legal.TaxRate)

function Get-Drivers($Case, [int]$Period, [decimal]$TerminalWc) {
    if ($Period -le $preFadePeriod) {
        $from = $Case.First
        $to = $Case.Peak
        $fraction = [decimal]($Period - 1) / ($preFadePeriod - 1)
    } else {
        $from = $Case.Peak
        $to = [decimal[]]$Case.Last.Clone()
        $to[16] = $TerminalWc
        $fraction = [decimal]($Period - $preFadePeriod) / ($lastGrowthPeriod - $preFadePeriod)
    }
    $drivers = @{}
    for ($index = 0; $index -lt $driverNames.Count; $index++) {
        $drivers[$driverNames[$index]] = $from[$index] + $fraction * ($to[$index] - $from[$index])
    }
    $drivers
}

function Get-Income([decimal]$Gmv, $Drivers) {
    $fairGmv = $Gmv * $Drivers.FairMix
    $fees = $Gmv * $Drivers.Fee
    $creditInterest = $fairGmv * $Drivers.FairInterest + ($Gmv - $fairGmv) * $Drivers.ShortInterest
    $sale = $Gmv * $Drivers.Sale
    $liqInterest = $Gmv * $Drivers.Treasury
    $revenue = $fees + $creditInterest + $sale + $liqInterest
    $processing = $Gmv * $Drivers.Processing
    $provision = $Gmv * $Drivers.Provision
    $operatingFunding = $Gmv * $Drivers.OperatingFunding
    $tech = $revenue * $Drivers.Tech
    $sales = $revenue * $Drivers.Sales
    $service = $revenue * $Drivers.Service
    $overhead = $revenue * $Drivers.Overhead
    $sbc = $revenue * $Drivers.Sbc
    $da = $revenue * $Drivers.Da
    $capex = $revenue * $Drivers.Capex
    [ordered]@{
        Gmv=$Gmv; FairGmv=$fairGmv; Fees=$fees; CreditInterest=$creditInterest; Sale=$sale
        LiqInterest=$liqInterest; Revenue=$revenue; Processing=$processing; Provision=$provision
        OperatingFunding=$operatingFunding; Tech=$tech; Sales=$sales; Service=$service
        Overhead=$overhead; Sbc=$sbc; Da=$da; Capex=$capex
        Ebit=$revenue-($processing+$provision+$operatingFunding+$tech+$sales+$service+$overhead+$sbc+$da)
    }
}

function Get-ProjectedLoans($Case, $Income, [int]$Period) {
    $blend = [decimal]$Period / $lastGrowthPeriod
    $loanBase = $Income.Gmv * ($september.Loans / $historical.Gmv)
    $mixLoans = ($Income.Gmv - $Income.FairGmv) * $Case.Balance[1] + $Income.FairGmv * $Case.Balance[0]
    $loanBase + $blend * ($mixLoans - $loanBase)
}

function Get-ProjectedBalance($Case, $Income, [int]$Period, [decimal]$Wc, [decimal]$FixedAssets,
                              [decimal]$Loans, [decimal]$Debt, [decimal]$CommonEquity) {
    $blend = [decimal]$Period / $lastGrowthPeriod
    $revScale = $Income.Revenue / $historical.Revenue
    $otherFinanceBase = $september.OtherFinance / $historical.Gmv
    $otherFinance = $Income.Gmv * ($otherFinanceBase + $blend * ($Case.Balance[2] - $otherFinanceBase))
    $liquidityRatioBase = $september.Liquidity / $september.Deposits
    $liquidityRatio = $liquidityRatioBase + $blend * ($Case.Balance[3] - $liquidityRatioBase)
    $assetFundingRate = ($september.Warehouse + $september.CreditLinkedNotes) / $historical.Gmv
    $assetFunding = $Income.Gmv * ($assetFundingRate + $blend * ($Case.Balance[4] - $assetFundingRate))
    $tradeAssets = $september.TradeReceivables * $revScale
    $tradeLiabilities = $september.TradePayables * $revScale
    $otherAssets = $september.OtherAssets * $revScale
    $otherLiabilities = ($september.OtherLiabilities + $september.LeaseLiability + $september.Hedges) * $revScale
    $deposits = ($loans + $otherFinance + $tradeAssets + $otherAssets - $assetFunding - $tradeLiabilities - $otherLiabilities - $Wc) / (1 - $liquidityRatio)
    $liquidity = $liquidityRatio * $deposits
    $otherGrossAssets = $otherFinance + $tradeAssets + $otherAssets + $FixedAssets + $september.Goodwill + $september.DeferredTax
    $otherOpLiabilities = $assetFunding + $tradeLiabilities + $otherLiabilities
    [ordered]@{
        Loans=$loans; Liquidity=$liquidity; OtherAssets=$otherGrossAssets
        Assets=$loans+$liquidity+$otherGrossAssets; Deposits=$deposits; OtherOpLiabilities=$otherOpLiabilities
        Debt=$Debt; Nci=$september.Nci; Common=$CommonEquity
        BalanceCheck=$loans+$liquidity+$otherGrossAssets-$deposits-$otherOpLiabilities-$Debt-$september.Nci-$CommonEquity
    }
}

function Get-Valuation($Case, [decimal]$Rate, [bool]$NoBorrowing, [bool]$HoldPreFade) {
    $baseTerminalDrivers = Get-Drivers $Case 10 0
    $baseTerminalIncome = Get-Income 1 $baseTerminalDrivers
    $t10Margin = $baseTerminalIncome.Ebit / $baseTerminalIncome.Revenue
    $terminalWcRatio = (1 + $Case.G) * ($t10Margin * (1 - $taxRate) / $Case.Return - ($baseTerminalDrivers.Capex - $baseTerminalDrivers.Da) / $Case.G)
    $rows = @()
    $previousWc = $openingWc
    $fixedAssets = $openingFixed
    $debt = $startingDebt
    $commonEquity = $openingCommon
    $taxShield = $Case.TaxShield
    $gmv = $firstQuarterBridge.Fy26Gmv
    $explicitPv = [decimal]0
    $legalPv = $legal.RecoveryProbability * $netLegalReceipt * (Get-Discount $Rate $legal.PaymentPeriod)
    $borrowingShare = $leverage
    if ($NoBorrowing) { $borrowingShare = [decimal]0 }
    $preFadeDrivers = Get-Drivers $Case $preFadePeriod $terminalWcRatio
    $preFadeIncome = Get-Income 1 $preFadeDrivers
    $preFadeMargin = $preFadeIncome.Ebit / $preFadeIncome.Revenue
    $preFadeWcRatio = $preFadeDrivers.Wc

    for ($period = 1; $period -le $lastGrowthPeriod; $period++) {
        $gmv *= 1 + $Case.Growth[$period - 1]
        $drivers = Get-Drivers $Case $period $terminalWcRatio
        $income = Get-Income $gmv $drivers
        if ($HoldPreFade -and $period -gt $preFadePeriod) {
            $newEbit = $income.Revenue * $preFadeMargin
            $newDa = $income.Revenue * $preFadeDrivers.Da
            $income.Overhead += $income.Ebit - $newEbit + $income.Da - $newDa
            $income.Da = $newDa
            $income.Capex = $income.Revenue * $preFadeDrivers.Capex
            $income.Ebit = $newEbit
            $drivers.Wc = $preFadeWcRatio
        }
        if ($period -eq 1) {
            $stub = [ordered]@{
                Gmv=$firstQuarterBridge.Gmv; FairGmv=$firstQuarterBridge.Gmv*$firstQuarterBridge.FairMix
                Fees=$q4Fees; CreditInterest=$firstQuarterBridge.CreditInterest; Sale=$firstQuarterBridge.Sale
                LiqInterest=$firstQuarterBridge.LiquidityInterest; Revenue=$firstQuarterBridge.Revenue
                Processing=$firstQuarterBridge.Processing; Provision=$firstQuarterBridge.Provision; OperatingFunding=$q4OpFunding
                Tech=$firstQuarterBridge.Technology; Sales=$firstQuarterBridge.Sales; Service=$firstQuarterBridge.Service
                Overhead=$firstQuarterBridge.Overhead+$firstQuarterBridge.LeaseDaIncludedInOperatingRent
                Sbc=$firstQuarterBridge.Sbc; Da=$firstQuarterBridge.NonLeaseDa; Capex=$firstQuarterBridge.CashCapex
                Ebit=$q4NormalizedEbit
            }
            foreach ($key in @($income.Keys)) {
                $income[$key] = $income[$key] * $firstQuarterBridge.Fy27Weight + $stub[$key] * $decFraction
            }
            $gmv = $income.Gmv
        }

        $fixedAssets += $income.Capex - $income.Da
        $loans = Get-ProjectedLoans $Case $income $period
        $minimumCommon = $startingTangibleCommon * ($loans / $september.Loans) * ($targetCet1Proxy / $filedCet1Ratio) +
            $september.Goodwill + $september.DeferredTax + $fixedAssets * ($september.Intangibles / $september.TangibleAndSoftware)
        $wcBeforeBuffer = $income.Revenue * $drivers.Wc
        $investmentBeforeBuffer = $income.Capex - $income.Da + $wcBeforeBuffer - $previousWc
        $additionalBuffer = [math]::Max([decimal]0, ($minimumCommon - $commonEquity) / (1 - $borrowingShare) - $investmentBeforeBuffer)
        $wc = $wcBeforeBuffer + $additionalBuffer
        if ($period -eq $preFadePeriod) { $preFadeWcRatio = $wc / $income.Revenue }
        $wcInvestment = $wc - $previousWc
        $netInvestment = $investmentBeforeBuffer + $additionalBuffer
        $interest = $debt * $Case.FinRate
        $pretax = $income.Ebit - $interest
        $minimumTax = $income.Revenue * $minimumJurisdictionTaxRate
        $earningsTax = [math]::Max($minimumTax, $pretax * $taxRate)
        $shieldUsed = [math]::Min($taxShield, [math]::Min($maxAnnualShield, ($earningsTax - $minimumTax) * $taxShieldShare))
        $taxShield -= $shieldUsed
        $tax = $earningsTax - $shieldUsed
        $netIncome = $pretax - $tax - $nciIncome
        $netDebt = $borrowingShare * $netInvestment
        $ownerCash = $netIncome - $netInvestment + $netDebt
        $debt += $netDebt
        $commonEquity += $netIncome - $ownerCash
        $previousWc = $wc
        $balance = Get-ProjectedBalance $Case $income $period $wc $fixedAssets $loans $debt $commonEquity
        if ([math]::Abs($balance.BalanceCheck) -gt [decimal]0.000001) { throw "Balance check failed for $($Case.Id) period $period." }
        if ($fixedAssets -lt 0 -or $balance.Deposits -lt 0 -or $debt -lt 0) { throw "Invalid balance for $($Case.Id) period $period." }
        $factor = Get-Discount $Rate $period
        $explicitPv += $ownerCash * $factor
        $rows += [pscustomobject]@{
            P=$period; End=$valuationDate.AddYears($period); Gmv=$income.Gmv; FairGmv=$income.FairGmv
            Fees=$income.Fees; CreditInterest=$income.CreditInterest; Sale=$income.Sale; LiqInterest=$income.LiqInterest
            Revenue=$income.Revenue; Processing=$income.Processing; Provision=$income.Provision; OpFunding=$income.OperatingFunding
            Tech=$income.Tech; Sales=$income.Sales; Service=$income.Service; Overhead=$income.Overhead; Sbc=$income.Sbc
            Ebit=$income.Ebit; Margin=$income.Ebit/$income.Revenue; FinInterest=$interest; Tax=$tax; Shield=$shieldUsed; NetIncome=$netIncome
            Da=$income.Da; Capex=$income.Capex; Wc=$wc; Wci=$wcInvestment; NetInvestment=$netInvestment; NetDebt=$netDebt; Ocf=$ownerCash; DF=$factor
            Loans=$balance.Loans; Liquidity=$balance.Liquidity; OtherAssets=$balance.OtherAssets; Assets=$balance.Assets
            Deposits=$balance.Deposits; OtherOpLiab=$balance.OtherOpLiabilities; Debt=$debt; Nci=$september.Nci
            Common=$commonEquity; Fixed=$fixedAssets; ExtraCapitalWorkingBalance=$additionalBuffer; BalanceCheck=$balance.BalanceCheck
        }
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1 + $Case.G)
    $terminalEbit = $last.Ebit * (1 + $Case.G)
    $terminalNopat = $terminalEbit * (1 - $taxRate)
    $terminalFinInterest = $debt * $Case.FinRate
    $terminalPretax = $terminalEbit - $terminalFinInterest
    $terminalTax = [math]::Max($terminalRevenue * $minimumJurisdictionTaxRate, $terminalPretax * $taxRate)
    $terminalCommon = $terminalPretax - $terminalTax - $nciIncome
    $normalizedInvestment = $Case.G / $Case.Return * $terminalNopat
    $ratioInvestment = ($last.Capex - $last.Da) * (1 + $Case.G) + $last.Wc * $Case.G
    if (-not $HoldPreFade -and -not $NoBorrowing -and [math]::Abs($normalizedInvestment - $ratioInvestment) -gt [decimal]0.000001) { throw "Terminal reinvestment does not match operating ratios for $($Case.Id)." }
    $terminalNetDebt = $borrowingShare * $normalizedInvestment
    $terminalOwnerCash = $terminalCommon - $normalizedInvestment + $terminalNetDebt
    $terminalValue = $terminalOwnerCash / ($Rate - $Case.G)
    $terminalPv = $terminalValue * (Get-Discount $Rate $lastGrowthPeriod)
    $equity = $explicitPv + $terminalPv + $legalPv + $excessAssets
    [pscustomobject]@{
        Id=$Case.Id; Rows=$rows; G=$Case.G; R=$Case.Return; TerminalWcRatio=$terminalWcRatio; P11Revenue=$terminalRevenue
        P11Ebit=$terminalEbit; P11Nopat=$terminalNopat; P11Interest=$terminalFinInterest; P11Tax=$terminalTax; P11Common=$terminalCommon
        P11Investment=$normalizedInvestment; P11NetDebt=$terminalNetDebt; P11OwnerCash=$terminalOwnerCash
        Reinvest=$normalizedInvestment/$terminalNopat; RatioImpliedReturn=$Case.G*$terminalNopat/$ratioInvestment
        TerminalValue=$terminalValue; ExplicitPv=$explicitPv; TerminalPv=$terminalPv
        LegalPv=$legalPv; Equity=$equity; Unfloored=$equity/$shares; PerShare=[math]::Max([decimal]0,$equity/$shares)
    }
}

function Get-Distress([decimal]$Rate) {
    $liquidity = $september.Liquidity + $preValueLiquidityChange
    $saleLoss = $september.Loans * $distress.LoanHaircut + $september.Goodwill
    $intangibles = $september.Intangibles + $preValueFixedChange
    $saleLoss += $intangibles * $distress.IntangibleHaircut + $september.OtherFinance * $distress.OtherFinanceHaircut
    $saleLoss += $september.OtherAssets * $distress.OtherAssetsHaircut + $liquidity * $distress.LiquidityHaircut + $september.DeferredTax
    $waterfall = $openingCommon - $saleLoss - $distress.Costs
    $discountedWaterfall = $waterfall * (Get-Discount $Rate $distress.ResolutionPeriod)
    $pvReceipt = $netLegalReceipt * (Get-Discount $Rate $legal.PaymentPeriod)
    $weightedResidual = (1 - $legal.RecoveryProbability) * [math]::Max([decimal]0,$discountedWaterfall) + $legal.RecoveryProbability * [math]::Max([decimal]0,($discountedWaterfall+$pvReceipt))
    [pscustomobject]@{
        OpeningCommon=$openingCommon; AssetHaircuts=$saleLoss; Costs=$distress.Costs; UndiscountedShortfall=$waterfall
        DiscountedShortfall=$discountedWaterfall; LegalPv=$pvReceipt*$legal.RecoveryProbability
        Unfloored=($discountedWaterfall+$pvReceipt*$legal.RecoveryProbability)/$shares; PerShare=$weightedResidual/$shares
    }
}

Write-Output 'Known discount check: 1/(1.10 x 1.10) = 1/1.21.'
Write-Output ('r={0:P3}; Treasury={1:P2}; premium={2:P2}; shares={3}; L={4:P5}; reported OIC={5}; debt={6}; excess={7}' -f $discountRate,$treasury,$equityRiskPremium,$shares,$leverage,$reportedIc,$startingDebt,$excessAssets)
Write-Output ('Q4: fees={0}; reported EBIT={1}; normalized EBIT={2}; common={3}; corporate interest={4}; op funding={5}. Oct-Nov: common={6}; fixed change={7}; liquidity change={8}; opening WC={9}; opening fixed={10}' -f $q4Fees,$q4ReportedEbit,$q4NormalizedEbit,$q4Common,$q4FinInterest,$q4OpFunding,$preValueCommon,$preValueFixedChange,$preValueLiquidityChange,$openingWc,$openingFixed)
$fy25Ic = ($historical.Fy24Equity + $historical.Fy24FinDebt + $historical.Fy25Equity + $historical.Fy25FinDebt)/2
$ltmIc = ($historical.Fy25Equity + $historical.Fy25FinDebt + $reportedIc)/2
Write-Output ('ROIC FY25 average OIC {0:F1} -> {1:P2}; LTM OIC proxy {2:F1} -> {3:P2}' -f $fy25Ic,(($historical.Fy25EbitReported+$historical.Fy25FinInterestProxy)/$fy25Ic),$ltmIc,(($historical.LtmEbitReported+$historical.LtmFinInterestProxy)*(1-$taxRate)/$ltmIc))
$weighted = [decimal]0
$weightedNoLegal = [decimal]0
$summary = @()
foreach ($case in $cases) {
    $base = Get-Valuation $case $discountRate $false $false
    $lower = Get-Valuation $case ($discountRate - [decimal]0.01) $false $false
    $upper = Get-Valuation $case ($discountRate + [decimal]0.01) $false $false
    $noDebt = Get-Valuation $case $discountRate $true $false
    $hold = Get-Valuation $case $discountRate $false $true
    $weighted += $case.Weight * $base.PerShare
    $weightedNoLegal += $case.Weight * [math]::Max([decimal]0,($base.Equity - $base.LegalPv)/$shares)
    $summary += [pscustomobject]@{Id=$case.Id; Probability=$case.Weight; Minus=$lower.PerShare; Plus=$upper.PerShare; NoDebt=$noDebt.PerShare; Held=$hold.PerShare; Base=$base.PerShare}
    Write-Output "`n$($case.Id) $($case.Name)"
    Write-Output 'P | GMV | Fair GMV | Fees | Loan int | Gain | Liq int | Revenue | EBIT | Margin % | Interest | Tax | NI common | D&A | Capex | WC investment | Net debt | Owner CF'
    foreach ($row in $base.Rows) {
        Write-Output ('{0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F2} | {10:F0} | {11:F0} | {12:F0} | {13:F0} | {14:F0} | {15:F0} | {16:F0} | {17:F0}' -f $row.P,$row.Gmv,$row.FairGmv,$row.Fees,$row.CreditInterest,$row.Sale,$row.LiqInterest,$row.Revenue,$row.Ebit,($row.Margin*100),$row.FinInterest,$row.Tax,$row.NetIncome,$row.Da,$row.Capex,$row.Wci,$row.NetDebt,$row.Ocf)
    }
    Write-Output 'P | Loans | Liquidity | Other assets | Total assets | Deposits | Other op liabilities | Fin debt | NCI | Common | WC'
    foreach ($row in $base.Rows) {
        Write-Output ('{0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0}' -f $row.P,$row.Loans,$row.Liquidity,$row.OtherAssets,$row.Assets,$row.Deposits,$row.OtherOpLiab,$row.Debt,$row.Nci,$row.Common,$row.Wc)
    }
    Write-Output ('P11 rev={0:F2} EBIT={1:F2} NOPAT={2:F2} interest={3:F2} tax={4:F2} NI={5:F2} invest={6:F2} borrow={7:F2} OCF={8:F2} TV={9:F2} pvTV={10:F2} pvExplicit={11:F2} pvLegal={12:F2} equity={13:F2} unfloored={14:F4} perShare={15:F4} reinvestment={16:P2} WC/rev={17:P2}' -f $base.P11Revenue,$base.P11Ebit,$base.P11Nopat,$base.P11Interest,$base.P11Tax,$base.P11Common,$base.P11Investment,$base.P11NetDebt,$base.P11OwnerCash,$base.TerminalValue,$base.TerminalPv,$base.ExplicitPv,$base.LegalPv,$base.Equity,$base.Unfloored,$base.PerShare,$base.Reinvest,$base.TerminalWcRatio)
    $costs = $base.Rows[0] | ForEach-Object { $_.Processing,$_.Provision,$_.OpFunding,$_.Tech,$_.Sales,$_.Service,$_.Overhead,$_.Sbc }
    Write-Output ('P1 cost allocation (process, credit, operating funding, tech, sales, service, overhead, SBC) {0}. Shield used total {1:F2}.' -f (($costs | ForEach-Object {'{0:F2}' -f $_}) -join '/'),(Get-Sum $base.Rows.Shield))
    Write-Output ('Extra working balances due to the capital floor P1-P10: {0}. Held-ratio terminal diagnostic implied R {1:P2}.' -f ($base.Rows.ExtraCapitalWorkingBalance -join '/'),$hold.RatioImpliedReturn)
    if ($Detailed) { $base.Rows | ConvertTo-Json -Depth 4 }
}
$failure = Get-Distress $discountRate
$failure | Format-List | Out-String | Write-Output
$weighted += $distress.Probability * $failure.PerShare
$summary += [pscustomobject]@{Id='E'; Probability=$distress.Probability; Minus=(Get-Distress ($discountRate - [decimal]0.01)).PerShare; Plus=(Get-Distress ($discountRate + [decimal]0.01)).PerShare; NoDebt=$failure.PerShare; Held=$failure.PerShare; Base=$failure.PerShare}
foreach ($item in $summary) {
    Write-Output ('{0} | {1:F2} | {2:F4} | {3:F4} | {4:F4} | {5:F4} | {6:F4}' -f $item.Id,$item.Probability,$item.Minus,$item.Plus,$item.NoDebt,$item.Held,$item.Base)
}
Write-Output ('Probability weighted per share: {0:F4}, excluding contingent claim: {1:F4}' -f $weighted,$weightedNoLegal)
