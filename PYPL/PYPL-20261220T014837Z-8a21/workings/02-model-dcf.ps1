$ErrorActionPreference = 'Stop'

# All monetary inputs and results in USD billions, except share count (millions).
# Sources and reasons for estimates are in 02-model-assumptions.md.
$valuationDate = [datetime] '2026-12-19'
$treasury = 0.0498d
$erp = 0.0462d
$terminalGrowth = 0.0275
$basicShares = 830.658298
$dilutionShares = 9
$sepOutstandingShares = 837
$recentSharesBought = 28
$recentPurchaseCash = 1.5
$fundsMinimum = 4.0
$fundsTrapped = 2.0
$strategicRecovery = 0.75
$declaredDividend = 0.14
$octoberMaturity = 1.25
$q4 = @{ Revenue = 8.85; TransactionMargin = 4.08; EBIT = 1.55; Interest = 0.13; CashTax = 0.195; CFO = 2.10; Capex = 0.400; DA = 0.265; HFSRelease = 0.300 }
$sep = @{ CorporateLiquidity = 13.337; Strategic = 1.728; Debt = 13.472; CurrentFinanceLease = 0.005; LongFinanceLease = 0.006; Equity = 19.483; CustomerAssets = 38.424; CustomerLiabilities = 40.924; CustomerSettlementAR = 8.200; AR = 0.716; Prepaids = 1.824; AP = 0.152; Accruals = 4.281; OtherAssets = 3.461; OtherLiabs = 3.310; PPE = 1.705; Intangible = 0.154; Goodwill = 10.968; HFS = 3.687; HFI = 5.618 }
$fy25 = @{ EBIT = 6.065; EBT = 6.292; Tax = 1.059; CashTax = 1.099; Equity = 20.256; GrossDebt = 11.583; FinanceLeases = 0.017; CorporateLiquidity = 12.848; Strategic = 1.904 }
$fy24 = @{ Equity = 20.417; GrossDebt = 11.070; FinanceLeases = 0.023; CorporateLiquidity = 13.947; Strategic = 1.559 }
$visa = @{ EBIT = 28.110; EBT = 28.093; Tax = 4.589; Equity26 = 36.111; ShortDebt26 = 2.716; LongDebt26 = 19.355; Equity25 = 37.909; ShortDebt25 = 5.569; LongDebt25 = 19.602 }
$fy26YTD = @{ Revenue = 25.619; EBIT = 4.317; TM = 11.660; GrossInterest = 0.375; EBT = 4.077; Tax = 0.787; CashTax = 0.420; Capex = 0.600 }
$treasuryRefinanceAnchor = 0.055

# FY26 product allocation uses reported TPV mix and fees, with one small residual for checkout yield.
$base = @{
    Checkout = 514; PSP = 872; P2P = 449; Merchant = 20; Debit = 65; DebitActives = 10
    CoreYield = 0.0135; AttachYield = 0.0006; InstantAttach = 0.12; InstantFee = 0.0125
    MerchantYield = 0.0315; DebitYield = 0.0095; GrossLoanAverage = 8.9; LoanYield = 0.175
    FloatBalance = 40; FloatYield = 0.0275; OtherConsumer = 0.750; LoanSales = 32
}
$eligibleGrowth = @(6.5,6.4,6.2,6.0,5.9,5.7,5.4,5.0,4.6,4.2)
$p2pTypical = @(6.5,7,7,6.5,6,5.8,5.3,4.8,4.4,3.8)
$merchantTypical = @(18,17,16,15,14,12,10,9,6,4.5)
$debitTypical = @(16,15,14,13,12,10,9,7,5.5,4.3)
$creditTypical = @(5,5,6,6,5.8,5.5,5.1,4.7,4.3,3.8)
$pspTypical = @(8.6,8.5,8.7,8.4,8,7.3,6.6,6.2,5.5,4.4)
$checkoutTypical = @(2.3,4.4,5.6,5.7,5.6,5.4,5.1,4.7,4.3,4.0)
$cycle = @{ Demand = @(0,0.045,0.058,0.020,0,0,0,0,0,0); IncrementalLoss = @(0,0.017,0.022,0.008,0,0,0,0,0,0) }
$expense = @{
    CashSupport = 1.45; CashSales = 1.95; CashTech = 2.30; CashGA = 1.65
    CashSupportFixed = 0.52; CashSalesFixed = 0.34; CashTechFixed = 0.56; CashGAFixed = 0.75
    Inflation = 0.025; DA1 = 0.0283; SBC1 = 0.031; Capex1 = 0.0285
    GrossSavings = @(0.50,0.85,1.13,1.30,1.33,1.36,1.40,1.43,1.47,1.50)
    CheckoutLoss1 = 0.00130; PSPLoss = 0.00023; SupportVolumeElasticity = 0.60
    MatureCycleCost = 0.0055; IncrementalSalesRate = 0.027; IncrementalTechRate = 0.016
    DomesticTax1 = 0.195
}
$operations = @{ FundingShare1 = 0.061; SaleHold1 = 0.086; TerminalSaleHold = 0.079; HFIStartTrend = 5.618; CashElasticity = 0.70; CorporateOpCashYield = 0.025; DebitSpendShare = 0.25 }

# Rates are end-point economic judgments. Volume growth arrays are percentages before cycle effects.
# Sequence for prices: checkout yield, checkout rail cost, PSP core yield, PSP add-on yield,
# retained PSP core spread as fraction of core revenue, P2P instant attachment, float yield.
# Sequence for operating assumptions: reinvested share of cost savings, legacy footprint at P10,
# P10 cash capex/revenue, P10 D&A/revenue, P10 SBC/revenue, tax, refinancing spread vs anchor.
$cases = @(
    @{ Id='A'; Name='Processing Led Growth'; P=0.35d; Size5=45; Size10=58; Checkout=$checkoutTypical; PSP=$pspTypical; P2P=$p2pTypical; Merchant=$merchantTypical; Debit=$debitTypical; Credit=$creditTypical;
       Price=@(0.0316,0.0168,0.01210,0.00175,0.350,0.125,0.0225); Ops=@(0.55,0.99,0.0265,0.0250,0.027,0.210,0.000); R=0; LoanLoss=0.050; LoanSaleLoss=0.0075; FundingShare=0.061; OtherGrowth=0.048 },
    @{ Id='B'; Name='Checkout Share Recovery'; P=0.20d; Size5=52; Size10=75; Checkout=@(3,7,11,12,12.5,11.8,10,8.2,6.2,4.30); PSP=@(8.7,9.1,9.6,9.4,9.1,8.1,7.5,6.7,5.7,4.45); P2P=$p2pTypical; Merchant=@(19,18,18,17,15,13,11,9,6,4.5); Debit=$debitTypical; Credit=$creditTypical;
       Price=@(0.0345,0.0170,0.01255,0.00190,0.360,0.132,0.0225); Ops=@(0.70,1.035,0.0275,0.0257,0.029,0.210,0.000); R=0.12; LoanLoss=0.049; LoanSaleLoss=0.0070; FundingShare=0.063; OtherGrowth=0.054 },
    @{ Id='C'; Name='Venmo Commerce Flywheel'; P=0.15d; Size5=48; Size10=64; Checkout=@(2.5,4.8,6.4,6.6,6.5,6.0,5.5,5.0,4.5,4.05); PSP=$pspTypical; P2P=@(7,9,11,11,10,9,8,7,5.4,4.1); Merchant=@(21,26,27,24,21,18,15,12,8,4.75); Debit=@(20,24,25,23,20,17,14,11,8,4.65); Credit=@(7,10,12,11.3,10,9,7.8,6.7,5.5,4.4);
       Price=@(0.0320,0.0169,0.01210,0.00180,0.350,0.145,0.0235); Ops=@(0.72,1.03,0.0285,0.0260,0.031,0.210,0.000); R=0.11; LoanLoss=0.054; LoanSaleLoss=0.0082; FundingShare=0.078; OtherGrowth=0.069 },
    @{ Id='D'; Name='Wallet Default Loss'; P=0.15d; Size5=34; Size10=37; Checkout=@(1,-4,-11,-10,-10,-7,-3,-0.5,1.5,2.6); PSP=@(7.8,7.0,6.6,6.0,5.8,5.4,5.0,4.5,4.0,3.5); P2P=@(6,6,5.5,5,4.5,4.4,4.2,4.0,3.7,3.4); Merchant=@(17,14,12,10,9,7,6,5,4,3.5); Debit=$debitTypical; Credit=@(4,3,2,2,2.5,3,3,3,3,3);
       Price=@(0.0282,0.01635,0.01180,0.00140,0.302,0.115,0.0210); Ops=@(0.40,0.87,0.0245,0.0235,0.030,0.220,0.004); R=0; LoanLoss=0.051; LoanSaleLoss=0.0085; FundingShare=0.054; OtherGrowth=0.030 },
    @{ Id='E'; Name='Bank Network Substitution'; P=0.05d; Size5=44; Size10=54; Checkout=$checkoutTypical; PSP=$pspTypical; P2P=@(6,4,1,-6,-10,-9,-6,-3,0,2); Merchant=@(16,12,8,1,-5,-5,-3,0,2,3); Debit=@(14,10,6,0,-5,-5,-3,0,2,3); Credit=@(4,4,3,1,1,2,2.5,3,3.3,3.5);
       Price=@(0.0316,0.0168,0.01200,0.00170,0.340,0.088,0.0210); Ops=@(0.50,0.94,0.0255,0.0244,0.028,0.212,0.001); R=0; LoanLoss=0.051; LoanSaleLoss=0.0080; FundingShare=0.051; OtherGrowth=0.030 },
    @{ Id='F'; Name='Mandated Wallet Repricing'; P=0.09d; Size5=39; Size10=46; Checkout=@(2,3.2,3.0,4.0,4.3,4.4,4.0,3.9,3.8,3.5); PSP=@(7.5,7.3,7.2,6.8,6.4,6.0,5.5,5.0,4.4,4.0); P2P=@(6,6,5,4.7,4.5,4.2,4,3.8,3.6,3.4); Merchant=$merchantTypical; Debit=$debitTypical; Credit=@(4,4,3.5,3.3,3.3,3.3,3.5,3.5,3.5,3.5);
       Price=@(0.0270,0.0174,0.01210,0.00165,0.329,0.110,0.0215); Ops=@(0.60,0.95,0.0270,0.0254,0.029,0.220,0.003); R=0; LoanLoss=0.055; LoanSaleLoss=0.0090; FundingShare=0.052; OtherGrowth=0.035 }
)
$failure = @{ Id='G'; Name='Settlement Funding Failure'; P=0.01d; Period=2; CustomerSecuritiesRecovery=0.90; SettlementReceivableRecovery=0.40; CorporateLiquidityRecovery=0.95; StrategicRecovery=0.45; HFSRecovery=0.83; HFIRecovery=0.69; OtherAssets=1.0; FranchiseProceeds=7.5; SeniorCost=2.5 }

$r = [double] ($treasury + $erp)
$shareCount = $basicShares + $dilutionShares
$quarterEnd = [datetime] '2026-12-31'
$q4Days = ($quarterEnd - [datetime] '2026-09-30').Days
$q4Stub = ($quarterEnd - $valuationDate).Days / $q4Days
$fy27Share = 1 - $q4Stub * ($q4.Revenue / ($fy26YTD.Revenue + $q4.Revenue))
$throughDate = 1 - $q4Stub
$fy26Revenue = $fy26YTD.Revenue + $q4.Revenue
$baseConsumer = $base.P2P * $base.InstantAttach * $base.InstantFee + $base.Merchant * $base.MerchantYield + $base.Debit * $base.DebitYield + $base.GrossLoanAverage * $base.LoanYield + $base.FloatBalance * $base.FloatYield + $base.OtherConsumer
$basePSP = $base.PSP * ($base.CoreYield + $base.AttachYield)
$baseCheckout = $fy26Revenue - $baseConsumer - $basePSP
$baseCheckoutYield = $baseCheckout / $base.Checkout
$faceDebt = $sep.Debt + $sep.CurrentFinanceLease + $sep.LongFinanceLease
$sepInvestedCapital = $faceDebt + $sep.Equity - ($sep.CorporateLiquidity - $fundsMinimum - $fundsTrapped) - $sep.Strategic
$L = $faceDebt / $sepInvestedCapital
$ic25 = $fy25.GrossDebt + $fy25.FinanceLeases + $fy25.Equity - ($fy25.CorporateLiquidity - $fundsMinimum - $fundsTrapped) - $fy25.Strategic
$ic24 = $fy24.GrossDebt + $fy24.FinanceLeases + $fy24.Equity - ($fy24.CorporateLiquidity - $fundsMinimum - $fundsTrapped) - $fy24.Strategic
$roic = $fy25.EBIT * (1 - $fy25.Tax / $fy25.EBT) / (($ic24 + $ic25) / 2)
$visaGrossROIC = $visa.EBIT * (1 - $visa.Tax/$visa.EBT) / (($visa.Equity26+$visa.ShortDebt26+$visa.LongDebt26+$visa.Equity25+$visa.ShortDebt25+$visa.LongDebt25)/2)
$buybackCash = ($sepOutstandingShares - $basicShares) * $recentPurchaseCash / $recentSharesBought
$balanceDateDebt = $faceDebt - $octoberMaturity
$companyLiquidity = $sep.CorporateLiquidity + ($q4.CFO - $q4.Capex) * $throughDate - $octoberMaturity - $buybackCash
$dividendReserve = $basicShares * $declaredDividend / 1000
$cashExcess = $companyLiquidity - $fundsMinimum - $fundsTrapped - $dividendReserve
$excessAssets = $cashExcess + $sep.Strategic * $strategicRecovery

function Get-OpenBalance {
    $equipment = $sep.PPE + $sep.Intangible + ($q4.Capex - $q4.DA) * $throughDate
    $hfs = $sep.HFS - $q4.HFSRelease * $throughDate
    $otherLiabilities = $sep.OtherLiabs - $sep.LongFinanceLease
    $accruals = $sep.Accruals - $sep.CurrentFinanceLease
    $netWorking = $fundsMinimum + $fundsTrapped + $sep.AR + $sep.Prepaids - $sep.AP - $accruals
    $netCredit = $hfs + $sep.HFI - ($sep.CustomerLiabilities - $sep.CustomerAssets)
    $invested = $equipment + $sep.Goodwill + $sep.OtherAssets - $otherLiabilities + $netWorking + $netCredit
    [pscustomobject]@{
        Cash = $fundsMinimum + $fundsTrapped; AR = $sep.AR; Prepaids = $sep.Prepaids; AP = $sep.AP; Accruals = $accruals
        OtherAssets = $sep.OtherAssets; OtherLiabs = $otherLiabilities; CustomerLiabs = $sep.CustomerLiabilities
        CustomerAssets = $sep.CustomerAssets; HFS = $hfs; HFI = $sep.HFI; Work = $netWorking; NetCredit = $netCredit
        Equipment = $equipment; Goodwill = $sep.Goodwill; IC = $invested; Debt = $balanceDateDebt; Equity = $invested - $balanceDateDebt
    }
}

function Move-FromStart {
    param([double]$Start,[double]$Finish,[double]$Progress)
    $Start + ($Finish - $Start) * $Progress
}

function Get-Forecast {
    param($Case, [double]$DiscountRate, [switch]$NoBorrow, $Peak, [switch]$NoCycle)
    $prev = Get-OpenBalance
    $priorRevenue = $fy26Revenue
    $vol = @{ Checkout=$base.Checkout; PSP=$base.PSP; P2P=$base.P2P; Merchant=$base.Merchant; DebitUsers=$base.DebitActives; DebitSpend=$base.Debit/$base.DebitActives; HFI=$operations.HFIStartTrend; Sales=$base.LoanSales; Other=$base.OtherConsumer; Eligible=$base.Checkout }
    $rows = [System.Collections.Generic.List[object]]::new()
    $growthBase = if ($Case.Id -in 'D','F','E') { 0.025 } else { 0.045 }
    for ($i=0; $i -lt 10; $i++) {
        $t = $i + 1
        $progress = $i / 9
        $stress = if ($NoCycle) { 0.0 } else { $cycle.Demand[$i] }
        $extraLoss = if ($NoCycle) { 0.0 } else { $cycle.IncrementalLoss[$i] }
        $changeAge = if ($Case.Id -eq 'F') { @(0,0.08,0.38,0.68,0.82,0.90,0.94,0.97,0.985,1)[$i] } else { $progress }
        $captureChange = (1 + $Case.Checkout[$i] / 100) / (1 + $eligibleGrowth[$i] / 100)
        $vol.Eligible *= 1 + $eligibleGrowth[$i] / 100
        $vol.Checkout *= (1 + $eligibleGrowth[$i] / 100) * $captureChange
        $vol.PSP *= 1 + $Case.PSP[$i] / 100
        $vol.P2P *= 1 + $Case.P2P[$i] / 100
        $vol.Merchant *= 1 + $Case.Merchant[$i] / 100
        $vol.DebitUsers *= [math]::Pow(1 + $Case.Debit[$i] / 100, 1 - $operations.DebitSpendShare)
        $vol.DebitSpend *= [math]::Pow(1 + $Case.Debit[$i] / 100, $operations.DebitSpendShare)
        $vol.HFI *= 1 + $Case.Credit[$i] / 100
        $vol.Sales *= 1 + $Case.Credit[$i] / 100
        $otherRate = Move-FromStart $Case.OtherGrowth ($terminalGrowth + 0.010) $progress
        $vol.Other *= 1 + $otherRate

        $checkoutTPV = $vol.Checkout * (1 - 1.18 * $stress)
        $pspTPV = $vol.PSP * (1 - 0.83 * $stress)
        $p2pTPV = $vol.P2P * (1 - 0.42 * $stress)
        $merchantTPV = $vol.Merchant * (1 - 1.14 * $stress)
        $debitTPV = $vol.DebitUsers * $vol.DebitSpend * (1 - 0.88 * $stress)
        $sales = $vol.Sales * (1 - 0.75 * $stress)
        $hfs = $sales * (Move-FromStart $operations.SaleHold1 $operations.TerminalSaleHold $progress) * (1 + 1.6 * $stress)
        $hfi = $vol.HFI * (1 - 0.40 * $stress)
        $customerLiabs = $sep.CustomerLiabilities * (0.65 * $p2pTPV / $base.P2P + 0.35 * $checkoutTPV / $base.Checkout)
        $customerFunding = $customerLiabs * (Move-FromStart $operations.FundingShare1 $Case.FundingShare $progress)
        $customerAssets = $customerLiabs - $customerFunding
        $loanBookAverage = ($prev.HFS + $prev.HFI + $hfs + $hfi) / 2

        $checkoutYield = Move-FromStart 0.0328 $Case.Price[0] $changeAge
        $checkoutFunding = Move-FromStart 0.01725 $Case.Price[1] $changeAge
        $coreYield = Move-FromStart 0.01322 $Case.Price[2] $progress
        $attachYield = Move-FromStart 0.00067 $Case.Price[3] $progress
        $retainedSpread = Move-FromStart 0.335 $Case.Price[4] $progress
        $instantAttach = Move-FromStart 0.121 $Case.Price[5] $changeAge
        $floatYield = Move-FromStart 0.0275 $Case.Price[6] $progress
        $loanYield = Move-FromStart $base.LoanYield $(if ($Case.Id -eq 'C') { 0.180 } else { 0.160 }) $progress
        $debitYield = Move-FromStart $base.DebitYield 0.0088 $progress
        $merchantYield = Move-FromStart $base.MerchantYield 0.0285 $progress
        $checkout = $checkoutTPV * $checkoutYield
        $psp = $pspTPV * ($coreYield + $attachYield)
        $p2pRevenue = $p2pTPV * $instantAttach * $base.InstantFee
        $debitRevenue = $debitTPV * $debitYield
        $merchantRevenue = $merchantTPV * $merchantYield
        $loanRevenue = $loanBookAverage * $loanYield
        $floatRevenue = ($prev.CustomerLiabs + $customerLiabs) / 2 * $floatYield
        $consumer = $p2pRevenue + $debitRevenue + $merchantRevenue + $loanRevenue + $floatRevenue + $vol.Other * (1 - $stress)
        $projectedRevenue = $checkout + $psp + $consumer

        $checkoutTrans = $checkoutTPV * $checkoutFunding
        $pspTrans = $pspTPV * ($coreYield * (1 - $retainedSpread) + $attachYield * 0.40)
        $consumerTrans = $p2pTPV * 0.00053 + $merchantTPV * 0.014 + $debitTPV * 0.00145
        $checkoutRisk = $checkoutTPV * (Move-FromStart $expense.CheckoutLoss1 0.00117 $progress)
        $pspRisk = $pspTPV * $expense.PSPLoss
        $consumerRisk = $p2pTPV * 0.00071 + $merchantTPV * 0.00180 + $debitTPV * 0.00060
        $creditFunding = $customerFunding * (Move-FromStart 0.0155 $(if ($Case.Id -eq 'C') {0.024} else {0.018}) $progress)
        $holdLoss = ($prev.HFI + $hfi) / 2 * (Move-FromStart 0.051 $Case.LoanLoss $progress)
        $saleLoss = $sales * (Move-FromStart 0.008 $Case.LoanSaleLoss $progress)
        $cycleNormalization = $expense.MatureCycleCost * [math]::Max(0,($t-5)/5)
        $lossStress = $projectedRevenue * ($extraLoss+$cycleNormalization)
        $checkoutContribution = $checkout - $checkoutTrans - $checkoutRisk - 0.42 * $lossStress
        $pspContribution = $psp - $pspTrans - $pspRisk - 0.18 * $lossStress
        $consumerContribution = $consumer - $consumerTrans - $consumerRisk - $holdLoss - $saleLoss - $creditFunding - 0.40 * $lossStress

        $scale = $projectedRevenue / $fy26Revenue
        $trendScale = $scale / (1 - 0.83 * $stress)
        $inflation = [math]::Pow(1 + $expense.Inflation, $t)
        $footprint = Move-FromStart 1 $Case.Ops[1] $progress
        $grossSavings = $expense.GrossSavings[$i]
        $netSavings = $grossSavings * (1 - $Case.Ops[0])
        $cashSupport = $expense.CashSupport * ($expense.CashSupportFixed * $inflation + (1-$expense.CashSupportFixed)*[math]::Pow($trendScale,$expense.SupportVolumeElasticity)) * $footprint - 0.27*$netSavings
        $cashSales = $expense.CashSales * ($expense.CashSalesFixed * $inflation + (1-$expense.CashSalesFixed)*$trendScale) * $footprint - 0.15*$netSavings
        $cashTech = $expense.CashTech * ($expense.CashTechFixed * $inflation + (1-$expense.CashTechFixed)*[math]::Pow($trendScale,0.88)) * $footprint - 0.23*$netSavings
        $cashGA = $expense.CashGA * ($expense.CashGAFixed * $inflation + (1-$expense.CashGAFixed)*[math]::Pow($trendScale,0.74)) * $footprint - 0.35*$netSavings
        $expandedRevenue = [math]::Max(0,$trendScale*$fy26Revenue-$fy26Revenue)
        $cashSales += $expense.IncrementalSalesRate*$expandedRevenue
        $cashTech += $expense.IncrementalTechRate*$expandedRevenue
        $otherCost = 0.035 * $inflation
        if ($Case.Id -eq 'F') { $otherCost += 0.19*$changeAge*$inflation + 0.30*([math]::Max(0,1-[math]::Abs($t-4)/2)) }
        $sbc = $projectedRevenue * (Move-FromStart $expense.SBC1 $Case.Ops[4] $progress)
        $da = $projectedRevenue * (Move-FromStart $expense.DA1 $Case.Ops[3] $progress)
        $capex = $projectedRevenue * (Move-FromStart $expense.Capex1 $Case.Ops[2] $progress)

        if ($t -eq 1) {
            $checkout = $checkout * $fy27Share + $q4.Revenue * $q4Stub * $baseCheckout / $fy26Revenue
            $psp = $psp * $fy27Share + $q4.Revenue * $q4Stub * $basePSP / $fy26Revenue
            $consumer = $consumer * $fy27Share + $q4.Revenue * $q4Stub * $baseConsumer / $fy26Revenue
            $totalProductContribution = $checkoutContribution + $pspContribution + $consumerContribution
            $q4Contribution = $q4.TransactionMargin - 0.08
            $checkoutContribution *= $fy27Share + $q4Contribution * $q4Stub / $totalProductContribution
            $pspContribution *= $fy27Share + $q4Contribution * $q4Stub / $totalProductContribution
            $consumerContribution *= $fy27Share + $q4Contribution * $q4Stub / $totalProductContribution
            $freshOpex = $cashSupport+$cashSales+$cashTech+$cashGA+$otherCost+$sbc+$da
            $q4Opex = $q4Contribution - $q4.EBIT
            $q4SBC = 0.255
            $q4CashShare = $fy27Share + ($q4Opex-$q4SBC-$q4.DA) * $q4Stub / ($freshOpex-$sbc-$da)
            $cashSupport *= $q4CashShare; $cashSales *= $q4CashShare; $cashTech *= $q4CashShare; $cashGA *= $q4CashShare; $otherCost *= $q4CashShare
            $sbc = $sbc * $fy27Share + $q4SBC * $q4Stub
            $da = $da * $fy27Share + $q4.DA * $q4Stub
            $capex = $capex * $fy27Share + $q4.Capex * $q4Stub
        }
        $revenue = $checkout + $psp + $consumer
        $ebit = $checkoutContribution + $pspContribution + $consumerContribution - $cashSupport - $cashSales - $cashTech - $cashGA - $otherCost - $sbc - $da
        $cash = $fundsTrapped + $fundsMinimum * [math]::Pow($revenue/$fy26Revenue,$operations.CashElasticity)
        $ar = $sep.AR * $revenue/$fy26Revenue; $prepaids = $sep.Prepaids * $revenue/$fy26Revenue
        $ap = $sep.AP * $revenue/$fy26Revenue; $accruals = ($sep.Accruals-$sep.CurrentFinanceLease) * $revenue/$fy26Revenue
        if ($Peak -and $t -ge $Peak.Period) {
            $ebit = $revenue * $Peak.Margin
            $capex = $revenue * $Peak.Capex / $Peak.Revenue
            $da = $revenue * $Peak.DA / $Peak.Revenue
            $cash = $revenue * $Peak.Cash / $Peak.Revenue
            $ar = $revenue * $Peak.AR / $Peak.Revenue; $prepaids = $revenue * $Peak.Prepaids / $Peak.Revenue
            $ap = $revenue * $Peak.AP / $Peak.Revenue; $accruals = $revenue * $Peak.Accruals / $Peak.Revenue
        }
        $otherAssets = $sep.OtherAssets * [math]::Pow($revenue/$fy26Revenue,0.55)
        $otherLiabs = ($sep.OtherLiabs-$sep.LongFinanceLease) * [math]::Pow($revenue/$fy26Revenue,0.55)
        $work = $cash + $ar + $prepaids - $ap - $accruals
        $netCredit = $hfs + $hfi - $customerFunding
        $equipment = $prev.Equipment + $capex - $da
        $ic = $equipment + $sep.Goodwill + $otherAssets - $otherLiabs + $work + $netCredit
        $wcInvestment = $work - $prev.Work
        $otherReinvestment = $netCredit - $prev.NetCredit + $otherAssets - $otherLiabs - ($prev.OtherAssets - $prev.OtherLiabs)
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $newDebt = if ($NoBorrow) { 0 } else { $netInvestment * $L }
        $debt = $prev.Debt + $newDebt
        $rate = Move-FromStart 0.0415 ($treasuryRefinanceAnchor + $Case.Ops[6]) ([math]::Min(1,$i/8))
        $interest = $prev.Debt * $rate
        $operatingInterest = ($prev.Cash+$cash-2*$fundsTrapped)/2*$operations.CorporateOpCashYield
        $ebt = $ebit + $operatingInterest - $interest
        $taxRate = Move-FromStart $expense.DomesticTax1 $Case.Ops[5] ([math]::Min(1,$i/5))
        $tax = $ebt * $taxRate
        $netIncome = $ebt - $tax
        $ownerCF = $netIncome - $netInvestment + $newDebt
        $equity = $prev.Equity + $netIncome - $ownerCF
        $operatingAssets = $cash+$ar+$prepaids+$otherAssets+$equipment+$sep.Goodwill+$hfs+$hfi+$customerAssets
        $operatingLiabs = $ap+$accruals+$otherLiabs+$customerLiabs
        if ([math]::Abs($operatingAssets - $operatingLiabs - $debt - $equity) -gt 1e-8 -or $equipment -lt 0 -or $debt -lt 0) { throw "Invalid operating balance sheet $($Case.Id) P$t." }
        if ([math]::Abs($ic - $prev.IC - $netInvestment) -gt 1e-8) { throw "Invested capital failed to roll $($Case.Id) P$t." }
        $row = [pscustomobject][ordered]@{
            ID=$Case.Id; Period=$t; Date=$valuationDate.AddYears($t).ToString('yyyy-MM-dd'); CheckoutTPV=$checkoutTPV; PSPTPV=$pspTPV; P2PTPV=$p2pTPV; MerchantTPV=$merchantTPV; DebitTPV=$debitTPV; DebitActives=$vol.DebitUsers; EligibleIndex=$vol.Eligible/$base.Checkout;
            Checkout=$checkout; PSP=$psp; Consumer=$consumer; Revenue=$revenue; Growth=$revenue/$priorRevenue-1; CheckoutYield=$checkoutYield; PSPYield=$coreYield+$attachYield; CheckoutContribution=$checkoutContribution; PSPContribution=$pspContribution; ConsumerContribution=$consumerContribution;
            CashSupport=$cashSupport; CashSales=$cashSales; CashTech=$cashTech; CashGA=$cashGA; OtherCosts=$otherCost; CashOpex=$cashSupport+$cashSales+$cashTech+$cashGA+$otherCost; SalesCredit=$sales; CreditLoss=$holdLoss+$saleLoss; DirectCosts=$revenue-$checkoutContribution-$pspContribution-$consumerContribution;
            DA=$da; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$revenue; OpInterest=$operatingInterest; OpeningDebt=$prev.Debt; DebtRate=$rate; Interest=$interest; EBT=$ebt; TaxRate=$taxRate; Tax=$tax; NI=$netIncome;
            Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NewDebt=$newDebt; OwnerCF=$ownerCF; PV=$ownerCF/[math]::Pow(1+$DiscountRate,$t);
            Cash=$cash; AR=$ar; Prepaids=$prepaids; AP=$ap; Accruals=$accruals; Work=$work; Equipment=$equipment; Goodwill=$sep.Goodwill; HFS=$hfs; HFI=$hfi; NetCredit=$netCredit; CustomerAssets=$customerAssets; CustomerLiabs=$customerLiabs; OtherAssets=$otherAssets; OtherLiabs=$otherLiabs; Assets=$operatingAssets; OpLiabs=$operatingLiabs; IC=$ic; Debt=$debt; Equity=$equity
        }
        $rows.Add($row)
        $prev = $row
        $priorRevenue = $revenue
    }

    $last = $rows[9]
    $terminalR = if ($Case.R -eq 0) { $DiscountRate } else { $Case.R }
    $terminalRevenue = $last.Revenue * (1 + $terminalGrowth)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalNOPAT = $terminalEBIT * (1 - $last.TaxRate)
    $terminalInterest = $last.Debt * $last.DebtRate
    $terminalOperatingInterest = $last.OpInterest * (1 + $terminalGrowth)
    $terminalNI = ($terminalEBIT + $terminalOperatingInterest - $terminalInterest) * (1 - $last.TaxRate)
    $terminalReinvestment = ($terminalGrowth / $terminalR) * $terminalNOPAT
    $terminalCapex = $last.Capex * (1 + $terminalGrowth)
    $terminalDA = $last.DA * (1 + $terminalGrowth)
    $terminalWC = $last.Work * $terminalGrowth
    $terminalOther = ($last.NetCredit + $last.OtherAssets - $last.OtherLiabs) * $terminalGrowth
    $terminalAdditionalGrowthCapital = $terminalReinvestment - ($terminalCapex-$terminalDA+$terminalWC+$terminalOther)
    $terminalBorrowing = if ($NoBorrow) { 0 } else { $L * $terminalReinvestment }
    $terminalOwnerCF = $terminalNI - $terminalReinvestment + $terminalBorrowing
    $terminalValue = $terminalOwnerCF / ($DiscountRate - $terminalGrowth)
    $terminalPV = $terminalValue/[math]::Pow(1+$DiscountRate,$last.Period)
    $explicitPV = ($rows | Measure-Object -Property PV -Sum).Sum
    $total = $explicitPV + $terminalPV + $excessAssets
    [pscustomobject][ordered]@{
        ID=$Case.Id; Rows=$rows.ToArray(); ExplicitPV=$explicitPV; TerminalPV=$terminalPV; TerminalValue=$terminalValue; EquityValue=$total; PerShare=$total*1000/$shareCount;
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalInterest=$terminalInterest; TerminalOperatingInterest=$terminalOperatingInterest; TerminalNI=$terminalNI; TerminalReinvestment=$terminalReinvestment; TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWC=$terminalWC; TerminalOtherAtP10Ratios=$terminalOther; AdditionalEconomicGrowthCapital=$terminalAdditionalGrowthCapital; TerminalBorrowing=$terminalBorrowing; TerminalCF=$terminalOwnerCF; R=$terminalR; ReinvestmentFraction=$terminalGrowth/$terminalR
    }
}

$open = Get-OpenBalance
$requiredProbability = $failure.P
$summaries = [System.Collections.Generic.List[object]]::new()
$schedules = [System.Collections.Generic.List[object]]::new()
$terminals = [System.Collections.Generic.List[object]]::new()
foreach ($case in $cases) {
    $requiredProbability += $case.P
    $regular = Get-Forecast $case $r
    $clean = Get-Forecast $case $r -NoCycle
    $peak = $regular.Rows | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    $rLow = Get-Forecast $case ($r-0.01)
    $rHigh = Get-Forecast $case ($r+0.01)
    $zeroBorrow = Get-Forecast $case $r -NoBorrow
    $holdPeak = Get-Forecast $case $r -Peak $peak
    $last = $regular.Rows[9]
    $fifth = $regular.Rows[4]
    if ([math]::Abs($last.Growth - $terminalGrowth) -gt 0.0201) { throw "Excess last-period growth in $($case.Id): $($last.Growth)." }
    if ([math]::Abs($fifth.Revenue / $case.Size5 - 1) -gt 0.25 -or [math]::Abs($last.Revenue / $case.Size10 - 1) -gt 0.25) { throw "Size anchor breached in $($case.Id)." }
    $summaries.Add([pscustomobject][ordered]@{
        ID=$case.Id; Name=$case.Name; Probability=$case.P; PerShare=$regular.PerShare; AtRMinus100=$rLow.PerShare; AtRPlus100=$rHigh.PerShare; NoNewBorrowing=$zeroBorrow.PerShare; PeakRatios=$holdPeak.PerShare; PeakPeriod=$peak.Period;
        P5=$fifth.Revenue; P5Gap=$fifth.Revenue/$case.Size5-1; P10=$last.Revenue; P10Gap=$last.Revenue/$case.Size10-1; P10Growth=$last.Growth; P10Margin=$last.Margin; P10CashTechCapexPct=($last.CashTech+0.72*$last.Capex)/$last.Revenue;
        P3CycleMarginLoss=$clean.Rows[2].Margin-$regular.Rows[2].Margin; ROIC10=$last.EBIT*(1-$last.TaxRate)/(($last.IC+$regular.Rows[8].IC)/2); P10NetCapexRatio=($last.Capex-$last.DA)/$last.Revenue
    })
    $terminals.Add(($regular | Select-Object -Property * -ExcludeProperty Rows))
    foreach ($row in $regular.Rows) { $schedules.Add($row) }
}
if ($requiredProbability -ne 1d) { throw 'Probability sum must be exactly one.' }

$resolution = [ordered]@{
    CorporateCashAndBonds = $companyLiquidity * $failure.CorporateLiquidityRecovery
    StrategicInvestments = $sep.Strategic * $failure.StrategicRecovery
    CustomerLiquidAssets = ($sep.CustomerAssets - $sep.CustomerSettlementAR) * $failure.CustomerSecuritiesRecovery
    CustomerSettlementReceivables = $sep.CustomerSettlementAR * $failure.SettlementReceivableRecovery
    HeldForSaleLoans = $open.HFS * $failure.HFSRecovery
    HeldForInvestmentLoans = $open.HFI * $failure.HFIRecovery
    SeparatelyRealizableOperatingAssets = $failure.OtherAssets
    GoingConcernAssetSalesExcludingCashAndLoans = $failure.FranchiseProceeds
    CustomerClaims = -$open.CustomerLiabs
    FinancingClaims = -$open.Debt
    OtherRecordedLiabilities = -($open.AP + $open.Accruals + $open.OtherLiabs)
    IncrementalResolutionCosts = -$failure.SeniorCost
}
$unflooredTerminal = ($resolution.Values | Measure-Object -Sum).Sum
$resolutionAssets = ($resolution.Values | Where-Object { $_ -gt 0 } | Measure-Object -Sum).Sum
$resolutionClaims = -($resolution.Values | Where-Object { $_ -lt 0 } | Measure-Object -Sum).Sum
$gShare = [math]::Max(0,$unflooredTerminal)*1000/$shareCount/[math]::Pow(1+$r,$failure.Period)
$summaries.Add([pscustomobject][ordered]@{
    ID='G'; Name=$failure.Name; Probability=$failure.P; PerShare=$gShare;
    AtRMinus100=[math]::Max(0,$unflooredTerminal)*1000/$shareCount/[math]::Pow(1+$r-0.01,$failure.Period);
    AtRPlus100=[math]::Max(0,$unflooredTerminal)*1000/$shareCount/[math]::Pow(1+$r+0.01,$failure.Period);
    NoNewBorrowing=$gShare; PeakRatios=$gShare
})
$weighted = ($summaries | ForEach-Object { [double] $_.Probability * $_.PerShare } | Measure-Object -Sum).Sum

$constants = [pscustomobject][ordered]@{
    ValuationDate=$valuationDate.ToString('yyyy-MM-dd'); Treasury=$treasury; ERP=$erp; DiscountRate=$r; TerminalGrowth=$terminalGrowth; SharesMM=$shareCount; ExcessAssets=$excessAssets; L=$L; SeptemberInvestedCapital=$sepInvestedCapital; HistoricalROIC=$roic; HistoricalCapital24=$ic24; HistoricalCapital25=$ic25; VisaGrossROIC=$visaGrossROIC;
    OpeningDebt=$balanceDateDebt; OperatingCash=$open.Cash; OpeningInvestedCapital=$open.IC; CorporateLiquidityDec=$companyLiquidity; CashExcess=$cashExcess; AssumedBuybackCash=$buybackCash; DividendReserve=$dividendReserve; LiquidityCashIncrease=($q4.CFO-$q4.Capex)*$throughDate; Q4StubFraction=$q4Stub; FY27Fraction=$fy27Share; FY26Revenue=$fy26Revenue; FY26TransactionMargin=$fy26YTD.TM+$q4.TransactionMargin; FY26ReportedYTDPlusNormalizedQ4EBIT=$fy26YTD.EBIT+$q4.EBIT; FY26BaseCheckout=$baseCheckout; FY26BasePSP=$basePSP; FY26BaseConsumer=$baseConsumer; FY26BaseCheckoutYield=$baseCheckoutYield; UnflooredG=$unflooredTerminal; UnflooredGPerShare=$unflooredTerminal*1000/$shareCount/[math]::Pow(1+$r,$failure.Period); WeightedPerShare=$weighted
}
$constants | Format-List
[pscustomobject]$resolution | Format-List
$summaries | Format-Table ID,Probability,PerShare,AtRMinus100,AtRPlus100,NoNewBorrowing,PeakRatios,PeakPeriod,P5,P5Gap,P10,P10Gap,P10Growth,P10Margin,P3CycleMarginLoss | Out-String -Width 240
$terminals | Format-Table ID,ExplicitPV,TerminalPV,EquityValue,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalOperatingInterest,TerminalNI,TerminalReinvestment,TerminalBorrowing,TerminalCF,R,ReinvestmentFraction | Out-String -Width 260
$schedules | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation -Encoding UTF8
$summaries | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-results.csv') -NoTypeInformation -Encoding UTF8
$terminals | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation -Encoding UTF8
$constants | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-constants.csv') -NoTypeInformation -Encoding UTF8
$resolution.Add('RealizableAssets', $resolutionAssets)
$resolution.Add('PriorityClaimsAndCosts', $resolutionClaims)
$resolution.Add('UnflooredCommonRecovery', $unflooredTerminal)
$resolution.Add('FlooredCommonRecovery', [math]::Max(0,$unflooredTerminal))
[pscustomobject] $resolution | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-recovery.csv') -NoTypeInformation -Encoding UTF8
