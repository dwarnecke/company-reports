$ErrorActionPreference = 'Stop'

# All monetary inputs in USD millions. Rate inputs use decimals unless marked pct.
$treasury = 0.0498d
$erp = 0.0462d
$terminalGrowth = 0.0225d
$shares = 186.837581
$valuationDate = [datetime]'2026-12-19'
$fiscalEnd = [datetime]'2026-12-27'
$quarterStart = [datetime]'2026-09-27'
$ytdWholesale = 2056.215
$ytdRetail = 2158.852
$fy26Revenue = 5450
$q4Wholesale = 625
$fy26AdjustedMargin = 0.20
$ytdAdjustedEbit = 915.4
$remainingRefund = 18
$fy26Fcf = 725
$ytdFcf = 622.2
$q4DiscontinuedCash = 10
$australiaActualUsd = 490
$termLoanRepaid = 500
$exDividendPayable = 46.2
$minimumCash = 175
$verifiedDistributableCash = 0.0
$heldSaleRecoveryFraction = 0.70
$q4WorkingCapitalIncrease = 32
$q4CashCapex = 45
$q4AccountingDa = 60
$q4LeasePrincipal = 13.2
$q4RouAdditions = 13.2

# September 27 filed balance and CAD-linked debt hedge adjustment.
$filed = @{
    Cash=249.908; Receivables=1004.899; Inventory=2068.292; OtherCurrent=218.722
    Property=1308.420; RightOfUse=222.187; Intangibles=2983.727; Goodwill=857.264
    OtherLongAssets=124.138; TradePayables=1156.257; OtherLongLiabs=535.318
    Borrowings=3980.813; FinanceLeases=309.027; Hedge=3.9; Equity=3593.410
    AustraliaAssets=769.499; AustraliaLiabs=278.943; OtherHeldSale=46.712
}
# Operating book after removing the net hedge asset in the financing bridge.
$fixedOtherNet = $filed.OtherLongAssets - $filed.OtherLongLiabs - $filed.Hedge
$reportedCapexRates = @(0.032,0.039,0.031,0.033,0.034,0.035,0.036,0.036,0.036,0.036)
$capitalTransition = @(0,0,0,0,0,0.12,0.25,0.45,0.72,1)
$ratePath = @(0.054,0.055,0.057,0.057,0.058,0.058,0.058,0.058,0.058,0.058)
$cashTaxes = @(0.18,0.185,0.19,0.195,0.20,0.205,0.21,0.21,0.21,0.21)
$taxAttributes = @(10,8,6,4,2,0,0,0,0,0)
$fixedProduction = 665
$fixedGAndA = 175
$productionSupport = @(15,15,15,14,13,12,11,10,10,10)
$jobsAndOtherSupport = @(30,30,29,28,27,26,25,24,24,24)
$factoringCostRatio = 0.0065
$fixedInflation = 0.02
$sbcRatio = 0.0065
$tangibleSoftwareDaRatio = 0.034
$purchaseIntangibleAmortization = @(46,46,44,42,40,38,36,34,33,32)
$wholesaleCost = 0.575
$retailCost = 0.506
$wholesaleSell = 0.050
$retailSell = 0.190
$longRunPriceCompetition = @(0,0,0,0,0,0.001,0.0025,0.0045,0.0060,0.007)
$wholesalePrice = @(0,0.007,-0.012,0.009,0.012,0.012,0.012,0.012,0.012,0.012)
$retailPrice = @(0.012,0.014,0.002,0.012,0.014,0.014,0.014,0.014,0.014,0.014)
$receivableRatio = @(0.163,0.159,0.155,0.156,0.156,0.156,0.156,0.156,0.156,0.156)
$inventoryRatio = @(0.345,0.332,0.315,0.327,0.325,0.324,0.324,0.324,0.324,0.324)
$prepaidRatio = 0.027
$payableRatio = 0.187
$normalCyclePeriod = 3
$normalCycleUnderabsorption = 128
$severeCycleRevenueVsNormal = 0.71
$severeCycleExtraMarginLoss = 0.105
$historicalAdjustedEbit = @(552.9,695.6,778.7)
$historicalNetDebt = @(874.0,993.4,1568.6,4417.1)
$historicalBookEquity = @(1882.162,1957.457,1456.651,3562.221)
$historicalNormalizedTax = 0.21

# Scenario wholesale and retail volume growth percentages. Changes in trade price,
# variable costs (basis points of channel/group revenue), and funding are separate.
# Savings are incremental to ~$100m already in FY26 and are net of recurring leakage.
$outcomes = @(
    @{ Id='A'; Name='Integration Delivery'; P=0.35d; Targets=@(6350,7350)
       W=@(2.5,3.2,-2.6,4.2,2.2,1.9,1.7,1.5,1.4,1.3)
       R=@(5.8,3.8,-0.1,4.4,2.6,2.4,2.1,1.9,1.7,1.5)
       WP=@(0,0,0,0,0,0,0,0,0,0); RP=@(0,0,0,0,0,0,0,0,0,0)
       Savings=@(78,125,132,140,145,145,145,145,145,145)
       Transition=@(36,24,10,0,0,0,0,0,0,0); CostBp=@(0,0,0,0,0,0,0,0,0,0)
       SellBp=0; Ar=@(0,0,0,0,0,0,0,0,0,0); Inv=@(0,0,0,0,0,0,0,0,0,0); CapBp=@(0,0,0,0,0,0,0,0,0,0); Spread=0; Tax=0 }
    @{ Id='B'; Name='Retail Shelf Gains'; P=0.15d; Targets=@(7000,8550)
       W=@(2.5,3.2,-2.6,4.2,2.2,1.9,1.7,1.5,1.4,1.3)
       R=@(11,8,-0.1,8,5.5,5,4.2,3.5,3,2)
       WP=@(0,0,0,0,0,0,0,0,0,0); RP=@(0.4,0.5,0,0.5,0.4,0.3,0.3,0.2,0.1,0)
       Savings=@(85,135,145,150,150,150,150,150,150,150)
       Transition=@(45,25,12,4,0,0,0,0,0,0); CostBp=@(-20,-25,-25,-30,-40,-50,-50,-50,-45,-40)
       SellBp=65; Ar=@(30,50,40,45,45,45,45,45,45,45); Inv=@(45,65,35,40,40,40,40,40,40,40); CapBp=@(30,35,25,15,10,0,0,0,0,0); Spread=0; Tax=0.005 }
    @{ Id='C'; Name='Distributor Reset'; P=0.15d; Targets=@(5700,6450)
       W=@(-9,-2,-3.8,4.3,2.8,1.9,1.6,1.4,1.2,1.1)
       R=@(3,2.7,-0.4,4.3,2.6,2.4,2.1,1.8,1.5,1.4)
       WP=@(-0.8,-0.6,-0.4,-0.2,0,0,0,0,0,0); RP=@(0,0,0,0,0,0,0,0,0,0)
       Savings=@(48,75,85,95,105,110,115,115,115,115)
       Transition=@(62,55,48,19,0,0,0,0,0,0); CostBp=@(55,48,42,30,20,10,10,10,10,10)
       SellBp=0; Ar=@(150,180,135,95,70,50,45,45,45,45); Inv=@(110,90,30,18,0,0,0,0,0,0); CapBp=@(-35,-60,-65,-35,-25,0,0,0,0,0); Spread=0.006; Tax=0 }
    @{ Id='D'; Name='Network Disruption'; P=0.10d; Targets=@(6100,7100)
       W=@(0.5,1,-2.7,4.8,2.9,1.9,1.7,1.5,1.4,1.3)
       R=@(2.5,2.3,-0.4,5,3.3,2.4,2.2,1.9,1.7,1.5)
       WP=@(0,0,0,0,0,0,0,0,0,0); RP=@(-0.3,-0.3,0,0,0,0,0,0,0,0)
       Savings=@(38,58,72,88,100,112,122,125,125,125)
       Transition=@(80,75,50,30,12,0,0,0,0,0); CostBp=@(45,55,45,33,20,10,8,8,8,8)
       SellBp=15; Ar=@(30,45,25,15,0,0,0,0,0,0); Inv=@(100,130,70,35,20,10,0,0,0,0); CapBp=@(55,65,50,25,15,0,0,0,0,0); Spread=0.004; Tax=0 }
    @{ Id='E'; Name='Trade Dislocation'; P=0.10d; Targets=@(6100,7000)
       W=@(0.2,0.5,-3.2,3.8,2.5,1.8,1.5,1.3,1.2,1.1)
       R=@(3,2,-0.6,4.2,2.6,2.3,2,1.8,1.6,1.4)
       WP=@(0.4,0.6,0,0.2,0.1,0,0,0,0,0); RP=@(0.4,0.7,0,0.2,0.1,0,0,0,0,0)
       Savings=@(70,100,112,115,120,125,125,125,125,125)
       Transition=@(45,42,28,15,8,0,0,0,0,0); CostBp=@(70,125,150,125,100,80,65,55,50,50)
       SellBp=10; Ar=@(10,20,15,15,15,15,15,15,15,15); Inv=@(75,90,70,50,35,20,20,20,20,20); CapBp=@(35,70,55,25,15,0,0,0,0,0); Spread=0.0045; Tax=0.005 }
    @{ Id='F'; Name='Retail Brand Displacement'; P=0.05d; Targets=@(5850,6650)
       W=@(2.5,3.0,-2.6,4.1,2.3,1.9,1.7,1.5,1.4,1.3)
       R=@(-2.2,-1.5,-1.1,3.1,2.2,2,1.8,1.6,1.4,1.2)
       WP=@(0,0,0,0,0,0,0,0,0,0); RP=@(-0.8,-0.9,-0.5,-0.3,-0.2,0,0,0,0,0)
       Savings=@(65,95,105,115,120,125,125,125,125,125)
       Transition=@(48,35,26,15,8,0,0,0,0,0); CostBp=@(20,35,45,42,36,32,30,28,25,25)
       SellBp=20; Ar=@(35,40,30,25,15,15,15,15,15,15); Inv=@(85,60,32,20,8,0,0,0,0,0); CapBp=@(-10,-30,-30,-15,-10,0,0,0,0,0); Spread=0.003; Tax=0 }
    @{ Id='G'; Name='On-Demand Expansion'; P=0.05d; Targets=@(6650,8000)
       W=@(4.4,5.3,-2.6,6.2,4.3,3.6,3.1,2.6,2.0,1.5)
       R=@(5.8,3.8,-0.1,4.4,2.6,2.4,2.1,1.9,1.7,1.5)
       WP=@(0.3,0.4,0.2,0.4,0.3,0.3,0.2,0.1,0.1,0); RP=@(0,0,0,0,0,0,0,0,0,0)
       Savings=@(82,127,137,145,150,150,150,150,150,150)
       Transition=@(39,27,12,0,0,0,0,0,0,0); CostBp=@(-8,-10,-15,-20,-22,-23,-25,-25,-25,-25)
       SellBp=25; Ar=@(20,25,20,20,20,20,20,20,20,20); Inv=@(45,65,40,45,45,45,45,45,45,45); CapBp=@(30,35,25,25,20,0,0,0,0,0); Spread=0; Tax=0 }
    @{ Id='H'; Name='License Loss'; P=0.04d; Targets=@(6250,7250)
       W=@(2.5,-0.8,-2.8,4.6,2.4,1.9,1.7,1.5,1.4,1.3)
       R=@(5.8,3.7,-0.1,4.4,2.6,2.4,2.1,1.9,1.7,1.5)
       WP=@(0,-0.3,-0.2,0,0,0,0,0,0,0); RP=@(0,0,0,0,0,0,0,0,0,0)
       Savings=@(78,125,132,140,145,145,145,145,145,145)
       Transition=@(36,36,19,2,0,0,0,0,0,0); CostBp=@(0,15,15,10,5,4,4,4,4,4)
       SellBp=-6; Ar=@(0,5,0,0,0,0,0,0,0,0); Inv=@(0,30,10,0,0,0,0,0,0,0); CapBp=@(0,-10,-10,0,0,0,0,0,0,0); Spread=0.001; Tax=0 }
    @{ Id='I'; Name='Financial Restructuring'; P=0.01d }
)

# Distress underwriting after the common cyclical trough, period 3.
$defaultPeriod = 3
$distressAssets = [ordered]@{
    Cash=@(100,1.00); NetReceivables=@(850,0.85); Inventory=@(1900,0.52)
    OwnPPandE=@(1250,0.55); TradableIPandOther=@(710,1.00)
}
$distressClaims = [ordered]@{
    FinancingIncludingLeases=4100; TradeAndOrdinaryAccruals=1000; EmployeeAndPension=100
    TaxAndOtherPriority=100; DIPandAdministration=175
}

$r = $treasury + $erp
$fy26Wholesale = $ytdWholesale + $q4Wholesale
$q4Revenue = $fy26Revenue - $ytdWholesale - $ytdRetail
$q4Retail = $q4Revenue - $q4Wholesale
$fy26Retail = $ytdRetail + $q4Retail
$q4Fraction = ($fiscalEnd - $valuationDate).Days / ($fiscalEnd - $quarterStart).Days
$fy27Fraction = 1 - ($fiscalEnd - $valuationDate).Days / 365
$q4CleanEbit = $fy26Revenue * $fy26AdjustedMargin - $ytdAdjustedEbit - $remainingRefund
$preValuationFcf = ($fy26Fcf - $ytdFcf - $q4DiscontinuedCash - $remainingRefund) * (1 - $q4Fraction)
$asOfCash = $filed.Cash + $preValuationFcf + $australiaActualUsd - $termLoanRepaid - $exDividendPayable -
    $q4LeasePrincipal * (1 - $q4Fraction)
$cashAboveMinimum = [math]::Max(0.0, $asOfCash - $minimumCash)
$excessCash = [math]::Min($verifiedDistributableCash, $cashAboveMinimum)
$excessAssets = $excessCash + $filed.OtherHeldSale * $heldSaleRecoveryFraction
$septDebt = $filed.Borrowings + $filed.FinanceLeases - $filed.Hedge
$septAdjustedEquity = $filed.Equity - ($filed.AustraliaAssets - $filed.AustraliaLiabs) -
    ($filed.Cash - $minimumCash) - $filed.OtherHeldSale
$investedCapital = $septDebt + $septAdjustedEquity
$L = $septDebt / $investedCapital
$openingDebt = $septDebt - $termLoanRepaid + ($q4RouAdditions - $q4LeasePrincipal) * (1 - $q4Fraction)
$openingWC = $minimumCash + $filed.Receivables + $filed.Inventory + $filed.OtherCurrent - $filed.TradePayables +
    $q4WorkingCapitalIncrease * (1 - $q4Fraction)
$openingDeployableAssets = $filed.Property + $filed.RightOfUse + $filed.Intangibles +
    ($q4CashCapex + $q4RouAdditions - $q4AccountingDa) * (1 - $q4Fraction)
$openingFixed = $openingDeployableAssets + $filed.Goodwill + $fixedOtherNet

function Get-ClosingWorkingCapital($Rev, $Year, $Case) {
    $i = $Year - 1
    @{
        Cash = $minimumCash * $Rev / $fy26Revenue
        AR = $Rev * $receivableRatio[$i] + $Case.Ar[$i]
        Inventory = $Rev * $inventoryRatio[$i] + $Case.Inv[$i]
        Prepaid = $Rev * $prepaidRatio
        Payables = $Rev * $payableRatio
    }
}

function Get-OperatingPath($Case, [bool]$Severe) {
    $wholesale = $fy26Wholesale
    $retail = $fy26Retail
    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $wholesale *= (1 + $Case.W[$i] / 100) * (1 + $wholesalePrice[$i] + $Case.WP[$i] / 100)
        $retail *= (1 + $Case.R[$i] / 100) * (1 + $retailPrice[$i] + $Case.RP[$i] / 100)
        $periodWholesale = $wholesale
        $periodRetail = $retail
        if ($period -eq 1) {
            $periodWholesale = $wholesale * $fy27Fraction + $q4Wholesale * $q4Fraction
            $periodRetail = $retail * $fy27Fraction + $q4Retail * $q4Fraction
        }
        if ($Severe -and $period -eq $normalCyclePeriod) {
            $periodWholesale *= $severeCycleRevenueVsNormal
            $periodRetail *= $severeCycleRevenueVsNormal
        }
        $rev = $periodWholesale + $periodRetail
        $cogsWholesale = $periodWholesale * ($wholesaleCost + $longRunPriceCompetition[$i] + $Case.CostBp[$i] / 10000)
        $cogsRetail = $periodRetail * ($retailCost + $longRunPriceCompetition[$i] + $Case.CostBp[$i] / 10000)
        $cogsFixed = $fixedProduction * [math]::Pow(1 + $fixedInflation,$i) - $productionSupport[$i]
        $sellBp = $Case.SellBp
        $debtSpread = $Case.Spread
        if ($Case.Id -eq 'H' -and $period -eq 1) {
            $sellBp = 0
            $debtSpread = 0
        }
        $sellingWholesale = $periodWholesale * ($wholesaleSell + $sellBp / 20000)
        $sellingRetail = $periodRetail * ($retailSell + $sellBp / 10000)
        $factoringFees = $rev * $factoringCostRatio
        $sharedSGA = $fixedGAndA * [math]::Pow(1 + $fixedInflation,$i) - $jobsAndOtherSupport[$i] + $factoringFees
        $sbc = $rev * $sbcRatio
        $amort = $purchaseIntangibleAmortization[$i]
        $da = $rev * $tangibleSoftwareDaRatio + $amort
        $sga = $sellingWholesale + $sellingRetail + $sharedSGA + $sbc
        $cashCogs = $cogsWholesale + $cogsRetail + $cogsFixed
        $netProgramCost = $Case.Transition[$i] - $Case.Savings[$i]
        if ($period -eq $normalCyclePeriod) { $netProgramCost += $normalCycleUnderabsorption }
        if ($Severe -and $period -eq $normalCyclePeriod) {
            # The stress includes additional losses beyond the normal downturn, with no permanent footprint assumption.
            $netProgramCost += $rev * $severeCycleExtraMarginLoss / 2
        }
        $ebit = $rev - $cashCogs - $sga - $da - $netProgramCost
        if ($period -eq 1) {
            # Solve the Q4 stub COGS from the observed guidance bridge. Keep recurring SBC in SG&A.
            $stubRevenue = $q4Revenue * $q4Fraction
            $stubFY27Ebit = $ebit * ($stubRevenue / $rev)
            $cashCogs += $stubFY27Ebit - $q4CleanEbit * $q4Fraction
            $ebit = $rev - $cashCogs - $sga - $da - $netProgramCost
        }
        $wc = Get-ClosingWorkingCapital $rev $period $Case
        $wcTotal = $wc.Cash + $wc.AR + $wc.Inventory + $wc.Prepaid - $wc.Payables
        $tax = $cashTaxes[$i] + $Case.Tax
        $neededInv = ($terminalGrowth / [double]$r) * $ebit * (1 - $tax)
        $growthWC = $wcTotal * $terminalGrowth / (1 + $terminalGrowth)
        $requiredCapex = $da + $neededInv - $growthWC
        $organicCapex = $rev * ($reportedCapexRates[$i] + $Case.CapBp[$i] / 10000)
        $capex = (1 - $capitalTransition[$i]) * $organicCapex + $capitalTransition[$i] * $requiredCapex
        [pscustomobject]@{
            Period=$period; W=$periodWholesale; Retail=$periodRetail; Revenue=$rev
            WholesaleCogs=$cogsWholesale; RetailCogs=$cogsRetail; SharedProduction=$cashCogs-$cogsWholesale-$cogsRetail
            CashCogs=$cashCogs; WholesaleSelling=$sellingWholesale; RetailSelling=$sellingRetail; SharedSGA=$sharedSGA
            SGA=$sga; SBC=$sbc; FactoringFees=$factoringFees; DA=$da; Amort=$amort; NetProgramCost=$netProgramCost; EBIT=$ebit; Margin=$ebit/$rev
            Capex=$capex; OrganicCapex=$organicCapex; WC=$wcTotal; OpCash=$wc.Cash; AR=$wc.AR
            Inventory=$wc.Inventory; Prepaid=$wc.Prepaid; Payables=$wc.Payables
            TaxRate=$tax; TaxCredit=$taxAttributes[$i]; Rate=$ratePath[$i]+$debtSpread
        }
    }
}

function Get-Valuation($Operating, [double]$Discount, [double]$BorrowShare, [bool]$UsePeak) {
    $peak = $Operating[0]
    foreach ($item in $Operating) { if ($item.Margin -gt $peak.Margin) { $peak = $item } }
    $presentValue = 0.0
    $debt = $openingDebt
    $workingCapital = $openingWC
    $fixed = $openingFixed
    $equity = $workingCapital + $fixed - $debt
    $rows = foreach ($item in $Operating) {
        $row = $item.PSObject.Copy()
        if ($UsePeak -and $row.Period -gt $peak.Period) {
            $factor = $row.Revenue / $peak.Revenue
            foreach ($field in @('EBIT','CashCogs','SGA','SBC','DA','Capex','WC','OpCash','AR','Inventory','Prepaid','Payables','NetProgramCost')) {
                $row.$field = $peak.$field * $factor
            }
            $row.Margin = $peak.Margin
        }
        $interest = $debt * $row.Rate
        $pretax = $row.EBIT - $interest
        $tax = [math]::Max(0.0, $pretax * $row.TaxRate - $row.TaxCredit)
        $netIncome = $pretax - $tax
        $deltaWC = $row.WC - $workingCapital
        $netInvestment = $row.Capex - $row.DA + $deltaWC
        $netBorrowing = $netInvestment * $BorrowShare
        $ownerCash = $netIncome - $netInvestment + $netBorrowing
        $fixed += $row.Capex - $row.DA
        $workingCapital = $row.WC
        $debt += $netBorrowing
        $equity += $netIncome - $ownerCash
        $longAsset = $fixed - $fixedOtherNet - $filed.Goodwill
        $operatingAssets = $row.OpCash + $row.AR + $row.Inventory + $row.Prepaid +
            $longAsset + $filed.Goodwill + $filed.OtherLongAssets - $filed.Hedge
        $operatingLiabilities = $row.Payables + $filed.OtherLongLiabs
        $error = $operatingAssets - $operatingLiabilities - $debt - $equity
        if ([math]::Abs($error) -gt 0.000001) { throw "Unbalanced operating book at period $($row.Period)." }
        $presentValue += $ownerCash / [math]::Pow(1 + $Discount,$row.Period)
        $row | Add-Member -NotePropertyMembers @{
            Interest=$interest; Tax=$tax; NI=$netIncome; DeltaWC=$deltaWC; NetInv=$netInvestment
            NetBorrow=$netBorrowing; OwnerCF=$ownerCash; Fixed=$fixed; Debt=$debt; Equity=$equity; Error=$error
            NetLongOperatingAssets=$longAsset; Goodwill=$filed.Goodwill; OperatingAssets=$operatingAssets
            OperatingLiabilities=$operatingLiabilities; OtherInvestment=0.0
        }
        $row
    }
    $last = $rows[-1]
    # No material structural moat, so R moves with the discount rate.
    $R = $Discount
    $terminalSales = $last.Revenue * (1 + $terminalGrowth)
    $terminalEbit = $terminalSales * $last.Margin
    $terminalNopat = $terminalEbit * (1 - $last.TaxRate)
    $terminalInterest = $last.Debt * $last.Rate
    $terminalNI = ($terminalEbit - $terminalInterest) * (1 - $last.TaxRate)
    $terminalInvestment = $terminalGrowth / $R * $terminalNopat
    $terminalBorrowing = $terminalInvestment * $BorrowShare
    $terminalOwnerCash = $terminalNI - $terminalInvestment + $terminalBorrowing
    $terminalPV = ($terminalOwnerCash / ($Discount - $terminalGrowth)) / [math]::Pow(1 + $Discount, $last.Period)
    $unfloored = ($presentValue + $terminalPV + $excessAssets) / $shares
    @{
        Rows=$rows; Peak=$peak.Period; PerShare=[math]::Max(0.0,$unfloored); PV=$presentValue; TerminalPV=$terminalPV
        TerminalSales=$terminalSales; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalNI=$terminalNI
        TerminalInterest=$terminalInterest; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing
        TerminalCF=$terminalOwnerCash; R=$R
    }
}

function Format-Pair($a,$b) { '{0:0}/{1:0}' -f $a,$b }
'Opening observations and constants'
[pscustomobject]@{
    RiskFree=$treasury; ERP=$erp; Rate=$r; TerminalGrowth=$terminalGrowth; Shares=$shares
    ExAssets=$excessAssets; AsOfCash=$asOfCash; CashAboveMinimum=$cashAboveMinimum; ExcessCash=$excessCash
    BeforeValuationFcf=$preValuationFcf
    SeptemberDebt=$septDebt; SeptemberOperatingEquity=$septAdjustedEquity; InvestedCapital=$investedCapital
    CapitalDebtShare=$L; OpeningDebt=$openingDebt; OpeningWorkingCapital=$openingWC; OpeningFixedNet=$openingFixed
    FY26Wholesale=$fy26Wholesale; FY26Retail=$fy26Retail; Q4NormalizedEbit=$q4CleanEbit
} | Format-List | Out-String
'Historical returns using average book capital and a common normalized tax rate'
for ($i = 0; $i -lt $historicalAdjustedEbit.Count; $i++) {
    $averageCapital = ($historicalNetDebt[$i] + $historicalBookEquity[$i] +
        $historicalNetDebt[$i + 1] + $historicalBookEquity[$i + 1]) / 2
    'FY{0} normalized operating ROIC = {1:P2}' -f (2023 + $i),($historicalAdjustedEbit[$i] * (1 - $historicalNormalizedTax) / $averageCapital)
}

$sensitivities = @()
$summaries = @()
$probability = 0d
$weighted = 0.0
$terminalRows = @()
$persistenceRows = @()
foreach ($case in $outcomes) {
    $probability += $case.P
    if ($case.Id -eq 'I') { continue }
    $path = Get-OperatingPath $case $false
    $base = Get-Valuation $path $r $L $false
    $low = Get-Valuation $path ($r - 0.01) $L $false
    $high = Get-Valuation $path ($r + 0.01) $L $false
    $noNew = Get-Valuation $path $r 0 $false
    $peak = Get-Valuation $path $r $L $true
    $severePath = Get-OperatingPath $case $true
    $severe = Get-Valuation $severePath $r $L $false
    $last = $base.Rows[-1]
    $year5 = $base.Rows[4]
    $terminalImpliedCapex = $base.TerminalInvestment + $last.DA * (1 + $terminalGrowth) -
        $last.WC * $terminalGrowth
    if ([math]::Abs($terminalImpliedCapex - $last.Capex * (1 + $terminalGrowth)) -gt 0.000001) {
        throw "$($case.Id) terminal investment and period-10 capex ratio do not reconcile."
    }
    if ($low.PerShare -lt $base.PerShare -or $high.PerShare -gt $base.PerShare) {
        throw "$($case.Id) discount-rate sensitivity failed monotonicity."
    }
    $weighted += $case.P * $base.PerShare
    $terminalRows += '| {0} | {1:0} | {2:0} | {3:0} | {4:0} | {5:0} | {6:0} | {7:0} | {8:0} | {9:0} | {10:0} |' -f $case.Id,$base.TerminalSales,$base.TerminalEbit,$base.TerminalNopat,$base.TerminalInterest,$base.TerminalNI,$base.TerminalInvestment,$base.TerminalBorrowing,$base.TerminalCF,$base.PV,$base.TerminalPV
    $persistenceRows += '| {0} | {1:P2} | {2:P2} | P{3} | {4:P2} | {5:P2} | {6:0.00} |' -f $case.Id,$last.Margin,($last.Revenue/$base.Rows[8].Revenue-1),$base.Peak,($last.Capex/$last.Revenue),($last.DA/$last.Revenue),$severe.PerShare
    $summaries += '| {0} | {1} | {2:0.00} | {3:0.00} |' -f $case.Id,$case.Name,$case.P,$base.PerShare
    $sensitivities += '| {0} | {1:0.00} | {2:0.00} | {3:0.00} | {4:0.00} |' -f $case.Id,$low.PerShare,$high.PerShare,$noNew.PerShare,$peak.PerShare

    '### {0}. {1}' -f $case.Id,$case.Name
    'Value {0:0.00}; explicit PV {1:0.0}; TV PV {2:0.0}; terminal sales/EBIT/NOPAT/interest/net income/net investment/borrow/OCF {3:0.0}/{4:0.0}/{5:0.0}/{6:0.0}/{7:0.0}/{8:0.0}/{9:0.0}/{10:0.0}.' -f $base.PerShare,$base.PV,$base.TerminalPV,$base.TerminalSales,$base.TerminalEbit,$base.TerminalNopat,$base.TerminalInterest,$base.TerminalNI,$base.TerminalInvestment,$base.TerminalBorrowing,$base.TerminalCF
    'Period-5 and 10 sales vs research {0:0.0}/{1:0.0} ({2:P1}/{3:P1}). Last margin/growth {4:P2}/{5:P2}. Peak P{6}; severe P3 sales/margin/value {7:0.0}/{8:P1}/{9:0.00}. Max debt/EBITDA {10:0.00}.' -f $year5.Revenue,$last.Revenue,($year5.Revenue/$case.Targets[0]-1),($last.Revenue/$case.Targets[1]-1),$last.Margin,($last.Revenue/$base.Rows[8].Revenue-1),$base.Peak,$severe.Rows[2].Revenue,$severe.Rows[2].Margin,$severe.PerShare,(($base.Rows | ForEach-Object {$_.Debt / ($_.EBIT + $_.DA)} | Measure-Object -Maximum).Maximum)
    '| P | W/R sales | Cash COGS/SG&A | D&A/SBC | Adj. costs | EBIT | Interest/tax/NI | Capex/ΔWC | Net inv./borrow | Owner CF | WC/net fixed | Debt/equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $base.Rows) {
        '| {0} | {1} | {2} | {3} | {4:0} | {5:0} | {6:0}/{7:0}/{8:0} | {9} | {10} | {11:0} | {12} | {13} |' -f $row.Period,(Format-Pair $row.W $row.Retail),(Format-Pair $row.CashCogs $row.SGA),(Format-Pair $row.DA $row.SBC),$row.NetProgramCost,$row.EBIT,$row.Interest,$row.Tax,$row.NI,(Format-Pair $row.Capex $row.DeltaWC),(Format-Pair $row.NetInv $row.NetBorrow),$row.OwnerCF,(Format-Pair $row.WC $row.Fixed),(Format-Pair $row.Debt $row.Equity)
    }
    $base.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-outcome-$($case.Id).csv")
    ''
}
if ($probability -ne 1d) { throw "Probability sum is $probability." }
$recoveryAssets = ($distressAssets.Values | ForEach-Object { $_[0] * $_[1] } | Measure-Object -Sum).Sum
$recoveryClaims = ($distressClaims.Values | Measure-Object -Sum).Sum
$unfloored = $recoveryAssets - $recoveryClaims
$distressValue = [math]::Max(0.0,$unfloored) / [math]::Pow(1 + $r,$defaultPeriod) / $shares
$weighted += 0.01 * $distressValue
'### I. Financial Restructuring'
'Assets {0:0.0}; claims {1:0.0}; common unfloored {2:0.0}; discounted unfloored/share {3:0.00}; recovery/share {4:0.00}' -f $recoveryAssets,$recoveryClaims,$unfloored,($unfloored/[math]::Pow(1+$r,$defaultPeriod)/$shares),$distressValue
''
'| ID | Terminal sales | EBIT | NOPAT | Interest | NI | Net investment | Borrowing | Owner CF | PV years 1-10 | PV terminal |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$terminalRows
''
'| ID | P10 margin | P10 growth | Peak | P10 capex/sales | P10 DA/sales | Severe P3 value |'
'|---|---:|---:|---:|---:|---:|---:|'
$persistenceRows
''
'| ID | r - 100 bp | r + 100 bp | No new borrowing | Peak ratios |'
'|---|---:|---:|---:|---:|'
$sensitivities
'| I | 0.00 | 0.00 | 0.00 | 0.00 |'
''
'| ID | Outcome | Probability | Value per share |'
'|---|---|---:|---:|'
$summaries
'| I | Financial Restructuring | 0.01 | {0:0.00} |' -f $distressValue
'Probability-weighted value = {0:0.00}' -f $weighted
