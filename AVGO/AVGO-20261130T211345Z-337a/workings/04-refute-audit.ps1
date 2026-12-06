# Independent AVGO audit using US dollar billions. Valuation date 2026-11-30.
# Imports forecast assumptions as data. It does not use Model functions, balances, or forecast cash flows.
# -CompareModel optionally runs the prior script after recomputation to compare its printed numbers.
param([switch]$CompareModel)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

# Fresh source inputs from the Treasury and Damodaran for the specified dates.
[decimal]$auditTreasury = 0.0493
[decimal]$auditERP = 0.0441
[decimal]$baseRate = $auditTreasury + $auditERP
[decimal]$reportedCommon = 4.773629865
[decimal]$reportedDilutedQuarter = 4.887
[decimal]$reportedBasicQuarter = 4.766
[decimal]$commonDenominator = $reportedCommon + $reportedDilutedQuarter - $reportedBasicQuarter

# FY2025 Form 10-K, statements of operations/cash flows, and Q3 FY2026 Form 10-Q.
# Columns are FY2025, nine months FY2025, and nine months FY2026.
$actual = [ordered]@{
    Revenue=@(63.887,45.872,71.089); EBIT=@(25.484,17.976,35.306); NetIncome=@(23.126,14.608,29.747)
    Depreciation=@(0.574,0.426,0.484); AmortIncludingLeases=@(8.201,6.116,6.047)
    AcquiredAmortization=@(8.062,6.010,5.942); SBC=@(7.568,5.373,6.287)
    PPEPurchases=@(0.623,0.386,1.013); CFO=@(27.537,19.834,32.950); Research=@(10.977,7.996,8.855)
    Receivables=@(-2.717,-2.066,-6.544); Inventory=@(-0.510,-0.420,-2.253)
    Payables=@(-0.118,-0.236,2.313); Employee=@(0.300,-0.110,-0.619)
    OtherCurrent=@(-1.837,-1.028,-2.893); OtherLongTerm=@(-3.618,-2.295,1.036)
    TaxProvision=@(-0.397,1.252,3.853); CashTaxes=@(2.589,1.834,2.228)
    Interest=@(3.210,2.449,2.355); DebtExtinguishment=@(0.138,0.118,0.161)
    SemiSales=@(36.858,25.786,48.363); SemiCost=@(11.740,8.235,15.414); SemiProfit=@(21.232,14.729,29.554)
    SoftwareSales=@(27.029,20.086,22.726); SoftwareCost=@(1.902,1.431,1.507); SoftwareProfit=@(20.765,15.347,18.295)
    AcquisitionsCash=@(0,0,0); DivestitureCash=@(0.300,0.300,0)
}
# Same filing, quarter-only income statement and Q3 Exhibit 99.1 capex.
[decimal]$lastQuarterSales = 29.591
[decimal]$priorQuarterSales = 15.952
[decimal]$lastQuarterEBIT = 15.955
[decimal]$priorQuarterEBIT = 5.887
[decimal]$lastQuarterCapex = 0.532
# Last filed carrying debt and contractual principal are separate inputs.
[decimal]$filedPrincipal = 61.079
[decimal]$filedDebt = 59.419
[decimal]$filedCash = 23.975
[decimal]$filedEquity = 99.690
[decimal]$accruedInterest = 0.622
[decimal]$minimumCash = 6
[decimal]$filedPPE = 3.144
[decimal]$filedIntangibles = 26.325
[decimal]$goodwill = 97.801
[decimal]$filedWCWithoutCash = [decimal]13.707 + [decimal]4.523 + [decimal]9.968 -
    ([decimal]4.000 + [decimal]1.506 + [decimal]13.080 - $accruedInterest)
[decimal]$filedOtherNet = [decimal]8.705 - [decimal]10.453
[decimal]$filedCapital = $filedWCWithoutCash + $minimumCash + $filedPPE + $filedIntangibles + $goodwill + $filedOtherNet
[decimal]$financialCapital = $filedDebt + $filedEquity + $accruedInterest - ($filedCash - $minimumCash)
[decimal]$incrementalDebtShare = $filedDebt / $filedCapital

function Assert-Near([decimal]$A,[decimal]$B,[decimal]$Tolerance,[string]$Label) {
    [decimal]$difference = $A-$B
    if ($difference -gt $Tolerance -or $difference -lt -$Tolerance) { throw "$Label failed. Audit $A compared with $B." }
}
[decimal]$tight = 0.00000001
[decimal]$reportedTolerance = 0.00500001
[decimal]$factorTest = 1
foreach ($year in 1..2) { $factorTest *= [decimal]1.10 }
Assert-Near (([decimal]121 / $factorTest)) 100 $tight 'Known calculation'
Assert-Near $filedCapital $financialCapital $tight 'Filed operating-to-financing bridge'
Assert-Near $baseRate 0.0934 $tight 'Discount rate'
Assert-Near $commonDenominator 4.894629865 $tight 'Diluted share proxy'

$trail = [ordered]@{}
foreach ($name in $actual.Keys) {
    $a = $actual[$name]
    $trail[$name] = [decimal]$a[0] - [decimal]$a[1] + [decimal]$a[2]
}
[decimal]$trailDA = $trail.Depreciation + $trail.AmortIncludingLeases
[decimal]$trailWC = -($trail.Receivables+$trail.Inventory+$trail.Payables+$trail.Employee+$trail.OtherCurrent)
[decimal]$trailWCPlus = $trailWC - $trail.OtherLongTerm
Assert-Near ($trail.SemiSales+$trail.SoftwareSales) $trail.Revenue $tight 'TTM segment revenue'
'TTM | revenue {0:F3} | EBIT {1:F3} | net income {2:F3} | D&A {3:F3} | capex {4:F3} | SBC {5:F3} | WC {6:F3} | WC plus other {7:F3} | CFO {8:F3} | CFO less capex {9:F3} | R&D {10:F3}' -f $trail.Revenue,$trail.EBIT,$trail.NetIncome,$trailDA,$trail.PPEPurchases,$trail.SBC,$trailWC,$trailWCPlus,$trail.CFO,($trail.CFO-$trail.PPEPurchases),$trail.Research
'TTM | semi revenue {0:F3} gross {1:P2} segment profit {2:F3} | software revenue {3:F3} gross {4:P2} segment profit {5:F3} | unallocated {6:F3} | acquired amortization {7:F3} | taxes {8:F3}/{9:F3}' -f $trail.SemiSales,(1-$trail.SemiCost/$trail.SemiSales),$trail.SemiProfit,$trail.SoftwareSales,(1-$trail.SoftwareCost/$trail.SoftwareSales),$trail.SoftwareProfit,($trail.SemiProfit+$trail.SoftwareProfit-$trail.EBIT),$trail.AcquiredAmortization,$trail.TaxProvision,$trail.CashTaxes

# Rebuild cash rather than using Model opening or bridge outputs.
[decimal]$q4GuidedSales = 34.8
[decimal]$q4GuidedAdjMargin = 0.66
[decimal]$q4AcquiredAmort = 2.008
[decimal]$q4SBC = 2.029
[decimal]$q4Other = 0.115
[decimal]$q4Interest = 0.778
[decimal]$stubTaxRate = 0.16
[decimal]$q4Dep = 0.180
[decimal]$q4WC = 3.300
[decimal]$q4Capex = 1.400
[decimal]$q4Dividend = 3.103
[decimal]$q4Repurchases = 2.800
[decimal]$maturities = [decimal]1.500 + [decimal]0.752
[decimal]$q4EBIT = $q4GuidedSales*$q4GuidedAdjMargin - ($q4AcquiredAmort+$q4SBC+$q4Other)
[decimal]$q4Tax = ($q4EBIT-$q4Interest)*$stubTaxRate
[decimal]$q4CFO = ($q4EBIT-$q4Interest-$q4Tax) + ($q4AcquiredAmort+$q4SBC+$q4Dep) - ($q4WC+$accruedInterest)
[decimal]$q4CashNet = $q4CFO - ($q4Capex+$q4Dividend+$q4Repurchases+$maturities)

$streams = @('XPU','Network','OtherSemi','VCF','OtherSoftware')
[decimal]$monthSales = 0
foreach ($stream in $streams) { $monthSales += [decimal]$novemberRevenue[$stream] }
[decimal]$novAcquiredAmort = [decimal]6.980/12
[decimal]$novSBC = 0.650
[decimal]$novDep = 0.090
[decimal]$novWC = 1.200
[decimal]$novCapex = 0.420
[decimal]$novRepurchases = 0.900
[decimal]$investmentCost = 1.000
[decimal]$novEBIT = $monthSales*[decimal]0.64 - ($novAcquiredAmort+$novSBC+[decimal]0.040)
[decimal]$novInterest = 0.225
[decimal]$novTax = ($novEBIT-$novInterest)*$stubTaxRate
[decimal]$novCFO = ($novEBIT-$novInterest-$novTax) + ($novAcquiredAmort+$novSBC+$novDep) - $novWC
[decimal]$novCashNet = $novCFO - ($novCapex+$novRepurchases+$investmentCost)
[decimal]$cashAboveFloor = $filedCash+$q4CashNet+$novCashNet-$minimumCash
[decimal]$economicOpeningDebt = $filedDebt-$maturities
[decimal]$estatePrincipal = $filedPrincipal-$maturities
[decimal]$openingPPE = $filedPPE+$q4Capex+$novCapex-$q4Dep-$novDep
[decimal]$openingIntangibles = $filedIntangibles-$q4AcquiredAmort-$novAcquiredAmort
[decimal]$openingWC = $filedWCWithoutCash+$minimumCash+$q4WC+$novWC
[decimal]$openingCapital = $openingPPE+$openingIntangibles+$openingWC+$filedOtherNet+$goodwill
'Bridge | Q4 CFO {0:F6} net cash {1:F6} | Nov CFO {2:F6} net cash {3:F6} | end cash {4:F6} | excess cash {5:F6} | capital {6:F6} | carrying debt {7:F3} | estate face debt {8:F3}' -f $q4CFO,$q4CashNet,$novCFO,$novCashNet,($cashAboveFloor+$minimumCash),$cashAboveFloor,$openingCapital,$economicOpeningDebt,$estatePrincipal
'Constants | r {0} | L {1} | shares {2}' -f $baseRate,$incrementalDebtShare,$commonDenominator
'Quarter evidence | sales exit rates Q3/Q4 guidance {0:F3}/{1:F3} | capex exit rates {2:F3}/{3:F3} | Q3 GAAP incremental EBIT margin {4:P2}' -f ($lastQuarterSales*4),($q4GuidedSales*4),($lastQuarterCapex*4),($q4Capex*4),(($lastQuarterEBIT-$priorQuarterEBIT)/($lastQuarterSales-$priorQuarterSales))

function Get-AuditRun {
    param([hashtable]$Scenario,[decimal]$Discount,[switch]$ZeroNewDebt,[switch]$FrozenRatios)
    $settings = $common.Clone()
    foreach ($key in $Scenario.Overrides.Keys) { $settings[$key] = $Scenario.Overrides[$key] }
    [decimal]$perpetualGrowth = $Scenario.G
    [decimal]$targetROC = $baseRate
    [decimal]$terminalROC = $Discount
    if ($null -ne $Scenario.R) { $targetROC = $Scenario.R; $terminalROC = $Scenario.R }
    [decimal]$fundedShare = $incrementalDebtShare
    if ($ZeroNewDebt) { $fundedShare = 0 }

    $opening = [pscustomobject]@{
        Capital=$openingCapital; Debt=$economicOpeningDebt; PPE=$openingPPE; Intang=$openingIntangibles
        WC=$openingWC; Equity=($openingCapital-$economicOpeningDebt)
        FundedAssets=[decimal]0; StrategyAssets=[decimal]0; OtherNet=$filedOtherNet
        Sales=[decimal]0; EBIT=[decimal]0
    }
    [decimal]$discountFactor = 1
    [decimal]$oneYearDF = 1/(1+$Discount)
    [decimal]$explicitPV = 0
    $schedule = @()
    $ratesForStreams = @('XpuGross','NetworkGross','LegacyGross','VcfGross','OtherSoftwareGross')
    for ($t = 0; $t -lt 10; $t++) {
        $salesByStream = @{}
        [decimal]$grossCost = 0
        for ($j = 0; $j -lt $streams.Count; $j++) {
            $stream = $streams[$j]
            [decimal]$currentFY = $settings[$stream][$t]
            [decimal]$nextFY = $settings[$stream][$t+1]
            [decimal]$bookedMonth = $currentFY/12
            if ($t -eq 0) { $bookedMonth = $novemberRevenue[$stream] }
            $salesByStream[$stream] = ($currentFY-$bookedMonth)+$nextFY/12
            $grossCost += [decimal]$salesByStream[$stream]*(1-[decimal]$settings[$ratesForStreams[$j]][$t])
        }

        [decimal]$semi = $salesByStream.XPU + $salesByStream.Network + $salesByStream.OtherSemi
        [decimal]$software = $salesByStream.VCF + $salesByStream.OtherSoftware
        [decimal]$sales = $semi + $software
        [decimal]$grossProfit = $sales-$grossCost
        [decimal]$sgna = $semi*$semiSalesOverhead + $software*$softwareSalesOverhead
        [decimal]$researchCost = $fixedResearch + [decimal]$t*$fixedResearchStep +
            ([decimal]$settings.RDSemi[$t]*$semi + [decimal]$settings.RDSoftware[$t]*$software)
        [decimal]$compensation = $sbcBase + $sbcSlope*($sales-$sbcBaseSales)
        [decimal]$cashCost = $settings.OperatingCharges[$t]
        [decimal]$loss = $settings.CreditLoss[$t]
        [decimal]$amort = [decimal]$existingAmortization[$t] +
            ([decimal]$existingAmortization[$t+1]-[decimal]$existingAmortization[$t])/12
        [decimal]$capexCash = $sales*[decimal]$settings.Capex[$t]
        [decimal]$ppeExpense = $depreciationOnOpeningPPE*$opening.PPE + $depreciationOnNewCapex*$capexCash
        [decimal]$workingBalance = ([decimal]$settings.WC[$t]+$operatingCashToSales)*$sales
        [decimal]$ebit = $sales - ($grossCost+$researchCost+$sgna+$compensation+$cashCost+$loss+$amort)

        if ($FrozenRatios -and $t -ge 7) {
            $anchor = $schedule[6]
            [decimal]$scale = $sales/$anchor.Sales
            $ebit = $anchor.EBIT*$scale
            $capexCash = $anchor.Capex*$scale
            $ppeExpense = $anchor.DA*$scale-$amort
            $workingBalance = $anchor.WC*$scale
        }

        [decimal]$interestCharge = $opening.Debt*[decimal]$settings.Interest[$t]
        [decimal]$taxRate = $tax[$t]
        [decimal]$taxCash = ($ebit+$loss-$interestCharge)*$taxRate
        [decimal]$profit = $ebit-$interestCharge-$taxCash
        [decimal]$nopat = $profit+$interestCharge*(1-$taxRate)
        [decimal]$netPPE = $opening.PPE+$capexCash-$ppeExpense
        [decimal]$netIntang = $opening.Intang-$amort
        [decimal]$taxCashLegacy = $taxSettlement[$t]
        [decimal]$netOther = $opening.OtherNet+$taxCashLegacy
        [decimal]$programFlow = $settings.Advances[$t]
        [decimal]$fundedAssets = $opening.FundedAssets+$programFlow
        [decimal]$beforeStrategyCapital = $workingBalance+$netPPE+$netIntang+$netOther+
            $fundedAssets+$opening.StrategyAssets+$goodwill
        [decimal]$strategy = 0
        [decimal]$targetGap = $nopat*$perpetualGrowth/$targetROC - ($beforeStrategyCapital-$opening.Capital)
        if ($targetGap -gt 0) { $strategy = [decimal]$capitalTransition[$t]*$targetGap }
        [decimal]$closingCapital = $beforeStrategyCapital+$strategy

        # Derive investment from the movement in operating assets, and test it against cash-flow items.
        [decimal]$movement = $closingCapital-$opening.Capital
        [decimal]$da = $ppeExpense+$amort
        [decimal]$wcInvestment = $workingBalance-$opening.WC
        Assert-Near $movement ($capexCash-$da+$wcInvestment+$taxCashLegacy+$programFlow+$strategy) $tight "Net investment P$($t+1)"
        [decimal]$borrowing = $movement*$fundedShare
        [decimal]$debtClosing = $opening.Debt+$borrowing
        [decimal]$cashToCommon = $profit-$movement+$borrowing
        [decimal]$equityClosing = $opening.Equity+$profit-$cashToCommon
        Assert-Near ($equityClosing+$debtClosing) $closingCapital $tight "Economic balance sheet P$($t+1)"
        $discountFactor *= $oneYearDF
        [decimal]$rowPV = $discountFactor*$cashToCommon
        $explicitPV += $rowPV
        [decimal]$growth = 0
        [decimal]$incremental = 0
        if ($t -gt 0) {
            $growth = $sales/$opening.Sales-1
            if ($sales -ne $opening.Sales) { $incremental = ($ebit-$opening.EBIT)/($sales-$opening.Sales) }
        }
        $opening = [pscustomobject]@{
            P=($t+1); Capital=$closingCapital; Debt=$debtClosing; Equity=$equityClosing
            PPE=$netPPE; Intang=$netIntang; WC=$workingBalance; OtherNet=$netOther
            FundedAssets=$fundedAssets; StrategyAssets=($opening.StrategyAssets+$strategy)
            Sales=$sales; EBIT=$ebit; DA=$da; Capex=$capexCash; Growth=$growth; Incremental=$incremental
            CF=$cashToCommon; PV=$rowPV; Margin=($ebit/$sales); Borrowing=$borrowing; NetInv=$movement
            Interest=$interestCharge; Tax=$taxCash; NI=$profit; Discount=$discountFactor
            XPU=$salesByStream.XPU; Network=$salesByStream.Network; OtherSemi=$salesByStream.OtherSemi
            VCF=$salesByStream.VCF; OtherSoftware=$salesByStream.OtherSoftware; GP=$grossProfit
            RD=$researchCost; SGA=$sgna; SBC=$compensation; Charges=$cashCost; Loss=$loss; Amort=$amort
            WCInvestment=$wcInvestment; TaxLegacy=$taxCashLegacy; Advances=$programFlow; Strategic=$strategy
        }
        $schedule += $opening
    }
    $last = $schedule[9]
    Assert-Near $last.Growth $perpetualGrowth 0.02 'P10 versus terminal growth'
    [decimal]$nextOperatingIncome = $last.EBIT*(1+$perpetualGrowth)
    [decimal]$terminalTax = $tax[9]
    [decimal]$nextNOPAT = $nextOperatingIncome*(1-$terminalTax)
    [decimal]$nextInterest = $last.Debt*[decimal]$settings.Interest[9]
    [decimal]$nextInvestment = $perpetualGrowth*$nextNOPAT/$terminalROC
    Assert-Near $nextInvestment (($perpetualGrowth/$terminalROC)*$nextNOPAT) $tight 'Terminal investment identity'
    [decimal]$nextNI = $nextNOPAT-$nextInterest*(1-$terminalTax)
    [decimal]$terminalBorrow = $nextInvestment*$fundedShare
    [decimal]$terminalCash = $nextNI-$nextInvestment+$terminalBorrow
    [decimal]$terminal = $terminalCash/($Discount-$perpetualGrowth)
    [decimal]$financialAssets = $cashAboveFloor+$investmentCost*[decimal]$settings.AnthropicStakeRecovery
    [decimal]$raw = ($explicitPV+$terminal*$discountFactor+$financialAssets)/$commonDenominator
    [decimal]$value = $raw
    if ($value -lt 0) { $value = 0 }
    [pscustomobject]@{
        Schedule=$schedule; PV=$explicitPV; TerminalPV=($terminal*$discountFactor)
        TV=$terminal; Value=$value; Raw=$raw; Excess=$financialAssets
        Investment11=$nextInvestment; NOPAT11=$nextNOPAT; CF11=$terminalCash
        R=$terminalROC; Growth=$perpetualGrowth; Borrow11=$terminalBorrow
        VCFContribution=$last.VCF*([decimal]$settings.VcfGross[9]-[decimal]$settings.RDSoftware[9]-$softwareSalesOverhead)
    }
}

$audit = [ordered]@{}
[decimal]$probTotal = [decimal]$restructuring.Probability
[decimal]$weighted = 0
[decimal]$weightedNoBorrow = 0
foreach ($id in $cases.Keys) {
    $base = Get-AuditRun $cases[$id] $baseRate
    $down = Get-AuditRun $cases[$id] ($baseRate-[decimal]0.01)
    $up = Get-AuditRun $cases[$id] ($baseRate+[decimal]0.01)
    $without = Get-AuditRun $cases[$id] $baseRate -ZeroNewDebt
    $held = Get-AuditRun $cases[$id] $baseRate -FrozenRatios
    $audit[$id] = @{Base=$base; Down=$down; Up=$up; NoBorrow=$without; Hold=$held}
    $probTotal += [decimal]$cases[$id].Probability
    $weighted += [decimal]$cases[$id].Probability*$base.Value
    $weightedNoBorrow += [decimal]$cases[$id].Probability*$without.Value
    $end = $base.Schedule[9]
    'AUDIT {0} | P1 sales {1:F3} P1 EBIT {2:F3} | P2 incremental margin {3:P2} | P7/P10/P10 incremental margin {4:P2}/{5:P2}/{6:P2} | P10 growth {7:P2} | P11 NOPAT {8:F3} reinvestment {9:F3} owner flow {10:F3} | PV years {11:F3} TV {12:F3} PV TV {13:F3} | raw and floor {14:F6}/{15:F6} | sensitivities {16:F2}/{17:F2}/{18:F2}/{19:F2}' -f $id,$base.Schedule[0].Sales,$base.Schedule[0].EBIT,$base.Schedule[1].Incremental,$base.Schedule[6].Margin,$end.Margin,$end.Incremental,$end.Growth,$base.NOPAT11,$base.Investment11,$base.CF11,$base.PV,$base.TV,$base.TerminalPV,$base.Raw,$base.Value,$down.Value,$up.Value,$without.Value,$held.Value
    'FINANCING {0} | P10 debt {1:F3} | P11 borrowing {2:F3} | implied debt growth {3:P2} versus operating growth {4:P2}' -f $id,$end.Debt,$base.Borrow11,($base.Borrow11/$end.Debt),$base.Growth
    'ECONOMICS {0} | P1 adjusted EBIT before SBC/amort/other {1:P2} P1 capex {2:F3} | P10 VCF direct contribution / group EBIT {3:P2} | P10 network / group sales {4:P2}' -f $id,(($base.Schedule[0].EBIT+$base.Schedule[0].SBC+$base.Schedule[0].Amort+$base.Schedule[0].Charges)/$base.Schedule[0].Sales),$base.Schedule[0].Capex,($base.VCFContribution/$end.EBIT),($end.Network/$end.Sales)
    foreach ($row in $base.Schedule) {
        'ROW {0} {1} revenue/ebit/ni {2:F3}/{3:F3}/{4:F3} netInv/CF/PV {5:F3}/{6:F3}/{7:F3} balances {8:F3}/{9:F3}/{10:F3}' -f $id,$row.P,$row.Sales,$row.EBIT,$row.NI,$row.NetInv,$row.CF,$row.PV,$row.Capital,$row.Debt,$row.Equity
    }
}
Assert-Near $probTotal 1 $tight 'Total probability'

[decimal]$distressedSale = [decimal]$restructuring.SemiEBITDA*[decimal]$restructuring.SemiSaleMultiple +
    [decimal]$restructuring.SoftwareEBITDA*[decimal]$restructuring.SoftwareSaleMultiple+[decimal]$restructuring.CashRecovery
[decimal]$otherSenior = [decimal]$restructuring.EmergencyRevolver+[decimal]$restructuring.NetGuaranteeClaims+
    [decimal]$restructuring.OtherContractClaims+[decimal]$restructuring.AdminClaims
[decimal]$modelResidual = $distressedSale-$otherSenior-$economicOpeningDebt
[decimal]$correctedResidual = $distressedSale-$otherSenior-$estatePrincipal
[decimal]$estateDF = 1
for ($i=0; $i -lt $restructuring.Period; $i++) { $estateDF *= 1/(1+$baseRate) }
[decimal]$priorEstateValue = $modelResidual*$estateDF/$commonDenominator
[decimal]$correctedEstateValue = $correctedResidual*$estateDF/$commonDenominator
[decimal]$correctedEstateFloor = $correctedEstateValue
if ($correctedEstateFloor -lt 0) { $correctedEstateFloor = 0 }
[decimal]$priorEstateFloor = $priorEstateValue
if ($priorEstateFloor -lt 0) { $priorEstateFloor = 0 }
$weighted += [decimal]$restructuring.Probability*$correctedEstateFloor

'ESTATE | sale and cash {0:F3} | prior/corrected claims {1:F3}/{2:F3} | prior/corrected nominal residual {3:F3}/{4:F3} | prior/corrected unfloored per share {5:F6}/{6:F6} | floor {7:F2} | weighted effect {8:F6}' -f $distressedSale,($otherSenior+$economicOpeningDebt),($otherSenior+$estatePrincipal),$modelResidual,$correctedResidual,$priorEstateValue,$correctedEstateValue,$correctedEstateFloor,([decimal]$restructuring.Probability*($correctedEstateFloor-$priorEstateFloor))
'WEIGHTED | probability {0:F2} | value {1:F8}' -f $probTotal,$weighted
'Weighted no incremental financing, existing debt refinanced: {0:F4}' -f ($weightedNoBorrow+[decimal]$restructuring.Probability*$correctedEstateFloor)

if ($CompareModel) {
    # This comparison is performed only after the independent values are complete.
    $modelReport = & (Join-Path $PSScriptRoot '03-model-dcf.ps1')
    $incomeFields = @('XPU','Network','OtherSemi','VCF','OtherSoftware','Sales','Growth','GP','RD','SGA','SBC','Charges','Loss','Amort','EBIT','Margin','Interest','Tax','NI')
    $cashFields = @('DA','Capex','WCInvestment','Advances','TaxLegacy','Strategic','NetInv','Borrowing','CF','Discount','PV','WC','PPE','Intang','OtherNet','FundedAssets','StrategyAssets','Capital','Debt','Equity')
    $currentID = ''
    $rowCount = 0
    $baseCells = 0
    $sensitivityCells = 0
    foreach ($line in $modelReport) {
        if ($line -match '^OUTCOME ([A-E]):') { $currentID = $Matches[1]; $rowCount = 0 }
        if ($line -match '^\d+\|' -and $currentID) {
            $printed = $line.Split('|')
            $pnum = [int]$printed[0]
            $recomputed = $audit[$currentID].Base.Schedule[$pnum-1]
            $fields = $incomeFields
            if ($rowCount -ge 10) { $fields = $cashFields }
            for ($col=0; $col -lt $fields.Count; $col++) {
                $field = $fields[$col]
                [decimal]$computed = $recomputed.$field
                if ($field -in @('Growth','Margin')) { $computed *= 100 }
                [decimal]$tol = $reportedTolerance
                if ($field -eq 'Discount') { $tol = [decimal]0.00000501 }
                Assert-Near $computed ([decimal]$printed[$col+1]) $tol "$currentID P$pnum $field versus Model"
                $baseCells++
            }
            $rowCount++
        }
        if ($line -match '^PV years 1-10' -and $currentID) {
            $reported = $line.Split('|')
            $valuationCells = @($audit[$currentID].Base.PV,$audit[$currentID].Base.TerminalPV,$audit[$currentID].Base.Excess,$audit[$currentID].Base.Raw,$audit[$currentID].Base.Value)
            for ($col=0; $col -lt $valuationCells.Count; $col++) {
                $printedNumber = ($reported[$col] -split ' ')[-1]
                Assert-Near ([decimal]$valuationCells[$col]) ([decimal]$printedNumber) $reportedTolerance "$currentID valuation item $col"
            }
            $sens = @($audit[$currentID].Down.Value,$audit[$currentID].Up.Value,$audit[$currentID].NoBorrow.Value,$audit[$currentID].Hold.Value)
            for ($col=0; $col -lt $sens.Count; $col++) {
                $printedNumber = ($reported[$col+5] -split ' ')[-1]
                Assert-Near ([decimal]$sens[$col]) ([decimal]$printedNumber) $reportedTolerance "$currentID sensitivity $col"
                $sensitivityCells++
            }
        }
    }
    if ($baseCells -ne 1950 -or $sensitivityCells -ne 20) { throw 'Comparison was incomplete.' }
    'COMPARISON PASSED | {0} yearly cells | {1} sensitivity results' -f $baseCells,$sensitivityCells
}

