param([switch]$Screen,[switch]$Initial,[switch]$Brief,[switch]$Json)
$ErrorActionPreference = 'Stop'
# USD billions, years end Dec 4, security in billions of BA common equivalents.
# U.S. Treasury Dec 3 2026, Damodaran Dec 1 2026.
[decimal]$Treasury = 0.0508
[decimal]$Premium = 0.0462
[decimal]$Shares = 0.829349940
[decimal]$OpeningTotalAssets = 170.739
[decimal]$OpeningTotalEquity = 6.562
[decimal]$OpeningDebt = 45.920
[decimal]$ClosingCashAndShortInvestments = 20.714
[decimal]$PaidPreferredOctober = 0.08625
[decimal]$MinimumCash = 5
[decimal]$ArcherMark = 0.527
[decimal]$HeldAssets = 0.688
[decimal]$HeldLiabilities = 0.161
[decimal]$OpeningPpe = 16.685
[decimal]$OpeningIntangibles = 1.279
[decimal]$OpeningCashWorking = 4.069 + 10.179 + 90.948 + 2.674 - 15.288 - 67.502 - 26.441
[decimal]$PreferredInPeriod1 = 0.345
[decimal]$FiscalStub = 27d / 92d
[decimal]$FiscalNext = 338d / 365d
[decimal]$Q4Narrow = 116
[decimal]$Q4Wide = 39
$Probability = [ordered]@{ A=0.50d; B=0.30d; C=0.15d; D=0.05d }
# Three defense clusters: recurring production, legacy development/space, next programs.
# Funded opening pools are estimates. Q4 run-rate and FY27 provide the first-period bridge.
[decimal[]]$DefenseOpening = @(33,9,8)
[decimal[]]$DefenseConversion = @(.49,.40,.27)
[decimal[]]$DefenseSameYear = @(.29,.26,.19)
[decimal[]]$DefenseQ4Awards = @(5.6,1.25,1.6)
[decimal]$BgsQ4 = 5.8
[decimal]$BgsGovernmentOpening = 18
[decimal]$BgsGovernmentConversion = .32
[decimal]$BgsGovernmentSameYear = .32
# Main assumption knobs. 'Initial' reproduces the pre-research model.
$Input = [ordered]@{
    Growth=0.0275d; Price=1d; NarrowCost=0d; WideCost=0d; LateVolume=1d
    BdsCost=0d; BgsCost=0d; FundedAwards=1d; ServiceCapture=1d
    Capex=1d; WC=0d; TaxShield=5d; LoanSpread=0d; Cycle=(723d/1606d)
    NearCapex=0d; OtherSpend=1d; TerminalR=0d; ExcessAdjustment=0d; Funding=1d; Recovery=46d
}
# Evidence intervals, denominated as knobs. Price blends strategic mix and net realization.
$Bounds = [ordered]@{
    Growth=@(.020d,.035d); Price=@(.945d,1.035d); NarrowCost=@(-.025d,.04d); WideCost=@(-.025d,.04d)
    LateVolume=@(.88d,1.12d); BdsCost=@(-.025d,.028d); BgsCost=@(-.03d,.04d)
    FundedAwards=@(.90d,1.10d); ServiceCapture=@(.93d,1.07d); Capex=@(.85d,1.22d); NearCapex=@(0d,.55d)
    WC=@(-.037d,.063d); TaxShield=@(1.5d,8d); LoanSpread=@(-.006d,.014d)
    Cycle=@(.42d,.62d); OtherSpend=@(.50d,2d); TerminalR=@(-.012d,.018d)
    ExcessAdjustment=@(-4d,2d); Funding=@(.65d,1.25d); Recovery=@(34d,63d)
}
$Cases = @{
A = @{
 N=@(515,550,590,620,630,660,300,485,715,730); W=@(108,130,145,155,160,170,74,125,197,200)
 PN=@(56,57,58,59,60,62,60,64,66.5,68); PW=@(120,124,128,132,135,139,128,144,147,150)
 CN=@(.822,.807,.787,.766,.754,.744,.79,.765,.731,.747); CW=@(.900,.875,.851,.833,.813,.799,.845,.824,.791,.809)
 Over=@(2.55,2.65,2.75,2.85,2.95,3.05,2.95,3.2,3.35,3.45)
 Rd=@(2.20,2.35,2.45,2.50,2.55,2.65,2.57,2.67,2.73,2.80)
 Charges=@(.65,.52,.43,.38,.35,.34,1.65,.68,.40,.55)
 Cap=@(.065,.067,.064,.058,.056,.052,.059,.052,.044,.042)
 Inv=@(1.67,1.54,1.40,1.31,1.24,1.18,1.38,1.29,1.13,1.10)
 Adv=@(.97,.96,.94,.92,.90,.90,.79,.84,.87,.86)
 Fleet=@(11.70,12.03,12.43,12.90,13.38,13.88,13.92,14.15,14.80,15.50)
 Hours=@(1.005,1.018,1.032,1.044,1.055,1.065,.80,.93,1.064,1.071)
 ServiceYield=@(1.31,1.34,1.37,1.41,1.44,1.48,1.43,1.57,1.55,1.575)
 SustainAwards=@(7.2,7.35,7.5,7.8,8.0,8.15,8.25,8.45,8.65,8.9)
 ProductionAwards=@(21.5,22.0,22.8,23.5,24.0,24.3,24.9,25.6,26.5,27.4)
 LegacyAwards=@(4.9,5.1,5.1,5.25,5.4,5.6,5.7,5.8,6.1,6.25)
 NextAwards=@(4.9,5.7,6.8,7.7,8.6,9.3,9.8,10.4,11.0,11.6)
 DefenseCharge=@(.9,.77,.69,.62,.59,.57,.98,.71,.57,.66)
 BgsVariable=.722d; Credit=.055d; Loan=.42d; Return=.130d
}
B = @{
 N=@(485,510,515,515,500,520,230,385,535,550); W=@(107,120,128,130,120,130,63,100,135,140)
 PN=@(55.5,56,57,58,59,60,58,62,63.5,65); PW=@(119,121,123,125,127,130,121,136,139,142)
 CN=@(.833,.826,.822,.817,.808,.800,.851,.833,.768,.779); CW=@(.910,.902,.891,.876,.869,.856,.887,.864,.822,.836)
 Over=@(2.55,2.65,2.68,2.69,2.74,2.8,2.68,2.77,3.02,3.12)
 Rd=@(2.18,2.23,2.25,2.26,2.27,2.29,2.19,2.22,2.27,2.32)
 Charges=@(.74,.76,.76,.72,.70,.76,1.72,1.14,.60,.68)
 Cap=@(.065,.068,.066,.061,.060,.056,.060,.060,.048,.049)
 Inv=@(1.73,1.66,1.58,1.52,1.48,1.44,1.58,1.51,1.36,1.33)
 Adv=@(.97,.94,.91,.89,.87,.87,.75,.81,.83,.81)
 Fleet=@(11.66,11.90,12.14,12.37,12.60,12.83,12.78,12.94,13.40,13.8)
 Hours=@(1.003,1.012,1.024,1.033,1.043,1.054,.80,.92,1.052,1.06)
 ServiceYield=@(1.30,1.33,1.36,1.40,1.43,1.46,1.42,1.54,1.54,1.57)
 SustainAwards=@(7.1,7.2,7.35,7.63,7.8,7.93,8.05,8.20,8.40,8.55)
 ProductionAwards=@(21.1,21.6,21.9,22.4,22.8,23.2,23.5,23.9,24.4,25.0)
 LegacyAwards=@(4.85,5.0,5.1,5.16,5.26,5.36,5.46,5.61,5.76,5.88)
 NextAwards=@(4.7,5.3,6.1,6.9,7.5,8.05,8.6,9.3,9.8,10.25)
 DefenseCharge=@(.94,.84,.78,.74,.69,.68,1.02,.83,.66,.75)
 BgsVariable=.735d; Credit=.061d; Loan=.32d; Return=.112d
}
C = @{
 N=@(478,485,480,475,465,465,205,345,408,400); W=@(104,111,118,115,105,105,52,81,95,100)
 PN=@(55,55.5,55.5,56,56,57,54,58,60,61); PW=@(118,119,120,122,124,126,118,131,135,138)
 CN=@(.832,.822,.815,.808,.803,.796,.836,.810,.772,.785); CW=@(.909,.895,.882,.870,.857,.849,.883,.858,.819,.834)
 Over=@(2.55,2.60,2.65,2.66,2.61,2.59,2.54,2.55,2.34,2.35)
 Rd=@(2.19,2.22,2.25,2.28,2.32,2.23,2.17,2.06,1.71,1.76)
 Charges=@(.75,.68,.64,.61,.60,.55,1.48,.92,.36,.45)
 Cap=@(.063,.063,.062,.059,.058,.055,.060,.052,.044,.045)
 Inv=@(1.72,1.64,1.57,1.53,1.49,1.46,1.55,1.48,1.28,1.24)
 Adv=@(.95,.92,.89,.86,.83,.81,.71,.77,.79,.76)
 Fleet=@(11.61,11.77,11.90,11.98,12.05,12.07,11.82,11.69,11.67,11.70)
 Hours=@(1.002,1.013,1.024,1.034,1.047,1.052,.80,.92,1.053,1.065)
 ServiceYield=@(1.30,1.33,1.37,1.42,1.48,1.53,1.50,1.62,1.62,1.655)
 SustainAwards=@(7.0,7.15,7.3,7.55,7.8,8.05,8.2,8.35,8.55,8.75)
 ProductionAwards=@(21,21.4,21.7,22.1,22.5,22.85,23.2,23.6,24,24.5)
 LegacyAwards=@(4.85,4.95,5.05,5.16,5.28,5.35,5.42,5.56,5.65,5.75)
 NextAwards=@(4.65,5.2,5.95,6.65,7.4,8.0,8.55,9.08,9.56,9.95)
 DefenseCharge=@(.94,.86,.80,.76,.72,.69,1.01,.81,.68,.76)
 BgsVariable=.749d; Credit=.065d; Loan=.25d; Return=.107d
}
}
[decimal]$BaseRate = $Treasury + $Premium
[decimal]$ExcessCash = $ClosingCashAndShortInvestments - $PaidPreferredOctober - $MinimumCash
[decimal]$Excess = $ExcessCash + $ArcherMark
[decimal]$LatestCapital = $OpeningDebt + $OpeningTotalEquity - ($ClosingCashAndShortInvestments - $MinimumCash)
[decimal]$L = $OpeningDebt / $LatestCapital
[decimal]$OperatingNoncurrentAssets = 5.725
# Non-current aggregate includes goodwill separately and keeps lease/pension/tax and strategic assets operating.
[decimal]$Goodwill = 17.778
[decimal]$OpeningCoreCapital = $LatestCapital - ($HeldAssets - $HeldLiabilities)
[decimal]$OpeningOtherNet = $OpeningCoreCapital - ($MinimumCash+$OpeningPpe+$OpeningIntangibles+$OpeningCashWorking+$Goodwill)
[decimal]$OpeningCoreEquity = $OpeningCoreCapital - $OpeningDebt

if ((100d*1.1d*1.1d) -ne 121d) { throw 'Decimal compounding check failed' }
[decimal]$pTotal = 0
foreach ($p in $Probability.Values) { $pTotal += $p }
if ($pTotal -ne 1) { throw 'Probabilities do not sum to 1' }

# Final revisions are populated after targeted evidence review.
if (-not $Initial) {
    $Input.NarrowCost = .0035d
    $Input.BdsCost = .003d
    $Input.NearCapex = .25d
}

function Run-Case {
    param([string]$Id,[decimal]$Rate,[System.Collections.IDictionary]$K,[switch]$WithoutBorrowing,[switch]$BeforeFade)
    [decimal]$addedAssets = $Excess + $K.ExcessAdjustment
    if ($Id -eq 'D') {
        # Pre-conversion restructuring in P1. EV already reflects trade/deposits and operating pensions.
        [decimal]$estateCash = 6
        [decimal]$priority = 52 + 3 + 5.75
        [decimal]$residue = $K.Recovery + $estateCash - $priority
        [decimal]$raw = $residue / (1 + $Rate) / $Shares
        return [pscustomobject]@{ Id=$Id; Raw=$raw; Value=[math]::Max(0d,$raw); Recovery=$residue; Rows=@() }
    }
    $c = $Cases[$Id]
    [decimal[]]$pool = $DefenseOpening.Clone()
    [decimal]$servicesPool = $BgsGovernmentOpening
    [decimal]$ppe = $OpeningPpe
    [decimal]$intangibles = $OpeningIntangibles
    [decimal]$owc = $OpeningCashWorking
    [decimal]$otherNet = $OpeningOtherNet
    [decimal]$debt = $OpeningDebt
    [decimal]$equity = $OpeningCoreEquity
    [decimal]$remainingTax = $K.TaxShield
    [decimal]$factor = 1
    [decimal]$pvYears = 0
    [decimal]$priorBca = 44.0
    [decimal]$priorRevenue = 98.0
    [decimal]$effectiveL = [math]::Min($L,$c.Loan*$K.Funding)
    if ($WithoutBorrowing) { $effectiveL = 0 }
    [decimal]$newReturn = [math]::Max($Rate,$c.Return+$K.TerminalR)
    $lines = [System.Collections.Generic.List[object]]::new()
    for ($year=1; $year -le 10; $year++) {
        $i = $year - 1
        [decimal]$lateVolume = 1 + ($K.LateVolume-1)*$i/9
        [decimal]$priceMultiplier = 1 + ($K.Price-1)*([decimal]$year/10)
        [decimal]$narrow = [decimal]$c.N[$i] * $lateVolume
        [decimal]$wide = [decimal]$c.W[$i] * $lateVolume
        if ($year -eq 7) {
            $narrow = [decimal]$c.N[5]*$K.Cycle*$lateVolume
            $wide = [decimal]$c.W[5]*$K.Cycle*$lateVolume
        }
        if ($year -eq 1) {
            $narrow = $narrow*$FiscalNext + $Q4Narrow*$FiscalStub
            $wide = $wide*$FiscalNext + $Q4Wide*$FiscalStub
        }
        [decimal]$rawNarrowSales = $narrow*[decimal]$c.PN[$i]/1000
        [decimal]$rawWideSales = $wide*[decimal]$c.PW[$i]/1000
        [decimal]$bca = ($rawNarrowSales + $rawWideSales)*$priceMultiplier
        [decimal]$bcaVariable = $rawNarrowSales*([decimal]$c.CN[$i]+$K.NarrowCost) + $rawWideSales*([decimal]$c.CW[$i]+$K.WideCost)

        [decimal[]]$awards = @($c.ProductionAwards[$i],$c.LegacyAwards[$i],$c.NextAwards[$i])
        [decimal[]]$defWork = @(0,0,0)
        for ($p=0; $p -lt 3; $p++) {
            $awards[$p] *= $K.FundedAwards
            if ($year -eq 1) { $awards[$p] = $FiscalNext*$awards[$p]+$FiscalStub*$DefenseQ4Awards[$p] }
            $defWork[$p] = $pool[$p]*$DefenseConversion[$p] + $awards[$p]*$DefenseSameYear[$p]
            $pool[$p] += $awards[$p] - $defWork[$p]
        }
        [decimal]$bds = $defWork[0]+$defWork[1]+$defWork[2]
        [decimal]$serviceOrders = [decimal]$c.SustainAwards[$i]
        [decimal]$serviceGovernment = $servicesPool*$BgsGovernmentConversion + $serviceOrders*$BgsGovernmentSameYear
        $servicesPool += $serviceOrders-$serviceGovernment
        [decimal]$serviceCommercial = [decimal]$c.Fleet[$i]*[decimal]$c.Hours[$i]*[decimal]$c.ServiceYield[$i]*$K.ServiceCapture
        if ($year -eq 1) { $serviceCommercial = $FiscalNext*$serviceCommercial + $FiscalStub*($BgsQ4*.66d) }
        [decimal]$bgs = $serviceCommercial+$serviceGovernment
        [decimal]$elim = .24d+.025d*$year
        [decimal]$revenue = $bca+$bds+$bgs-$elim

        [decimal]$capex = ([decimal]$c.Cap[$i]*$bca+.035d*$bds+.029d*$bgs+.36d)*$K.Capex
        if ($year -eq 1) { $capex += $K.NearCapex }
        if ($year -eq 2) { $capex += .4d*$K.NearCapex }
        [decimal]$depreciation = .084d*$ppe+.007d*$revenue
        [decimal]$amort = [math]::Min(.28d,$intangibles)
        [decimal]$da = $depreciation+$amort
        [decimal]$sbc = .0047d*$revenue
        [decimal]$stock401 = .017d*$revenue
        [decimal]$bcaEbit = $bca-$bcaVariable-[decimal]$c.Over[$i]-[decimal]$c.Rd[$i]-[decimal]$c.Charges[$i]-.62d*$da-.52d*($sbc+$stock401)
        [decimal]$bdsDirect = $defWork[0]*(.810d+$K.BdsCost)+$defWork[1]*(.847d+$K.BdsCost)+$defWork[2]*(.813d+$K.BdsCost)
        [decimal]$bdsEbit = $bds-$bdsDirect-.060d*$bds-[decimal]$c.DefenseCharge[$i]-.18d*$da-.23d*($sbc+$stock401)
        [decimal]$bgsEbit = $bgs-$serviceCommercial*($c.BgsVariable+$K.BgsCost)-$serviceGovernment*(.766d+$K.BgsCost)-.046d*$bgs-.12d*$da-.18d*($sbc+$stock401)-.12d
        [decimal]$corporate = -.016d*$revenue-.37d-.08d*$da-.07d*($sbc+$stock401)+.72d
        [decimal]$ebit = $bcaEbit+$bdsEbit+$bgsEbit+$corporate

        [decimal]$inventoryBasis = .8d*$bca+.2d*$priorBca
        if ($year -eq 7) { $inventoryBasis = .48d*$bca+.52d*$priorBca }
        [decimal]$receivables = .123d*$revenue + .10d*$bds
        [decimal]$inventory = [decimal]$c.Inv[$i]*$inventoryBasis+.28d*$bds+.34d*$bgs
        [decimal]$depositBasis = $bca
        if ($year -eq 7) { $depositBasis = .55d*$bca+.45d*$priorBca }
        [decimal]$advances = [decimal]$c.Adv[$i]*$depositBasis+.79d*$bds+.13d*$bgs
        [decimal]$payables = .151d*$revenue
        [decimal]$accruals = (.262d-.007d*$year)*$revenue
        $advances -= $K.WC*$revenue
        [decimal]$wcEnd = $receivables+$inventory+.029d*$revenue-$advances-$payables-$accruals
        [decimal]$other = [decimal](.45d-.037d*$year)
        if ($year -eq 7) { $other += .30d }
        $other *= $K.OtherSpend
        if ($BeforeFade -and $year -gt 9) {
            $preFade = $lines[8]
            $ebit = $preFade.Ebit/$preFade.Revenue*$revenue
            $bcaEbit = $preFade.BcaEbit/$preFade.Bca*$bca
            $bdsEbit = $preFade.BdsEbit/$preFade.Bds*$bds
            $bgsEbit = $preFade.BgsEbit/$preFade.Bgs*$bgs
            $corporate = $ebit-$bcaEbit-$bdsEbit-$bgsEbit
            $capex = $preFade.Capex/$preFade.Revenue*$revenue
            $da = $preFade.DA/$preFade.Revenue*$revenue
            $amort = 0
            $depreciation = $da
            $wcEnd = $preFade.OperatingWC/$preFade.Revenue*$revenue
            $advances = $receivables+$inventory+.029d*$revenue-$payables-$accruals-$wcEnd
        }
        [decimal]$wcInvest = $wcEnd-$owc
        $owc = $wcEnd
        [decimal]$netInvest = $capex-$da+$wcInvest+$other
        [decimal]$rateOnDebt = $c.Credit+$K.LoanSpread
        if ($year -eq 1) { $rateOnDebt = .0533d+$K.LoanSpread }
        [decimal]$interest = $rateOnDebt*$debt
        [decimal]$pretax = $ebit-$interest
        [decimal]$positiveTaxable = [math]::Max(0d,$pretax)
        [decimal]$taxBenefit = [math]::Min($remainingTax,.1428d*$positiveTaxable)
        $remainingTax -= $taxBenefit
        [decimal]$tax = [math]::Max(.0026d*$revenue,.24d*$positiveTaxable-$taxBenefit)
        [decimal]$preferred = 0
        if ($year -eq 1) { $preferred = $PreferredInPeriod1 }
        [decimal]$netIncome = $pretax-$tax-$preferred-.00015d*$revenue
        [decimal]$newDebt = $effectiveL*$netInvest
        if ($newDebt -gt 0) {
            [decimal]$committedHeadroom = [math]::Min(10d,[math]::Max(0d,55.92d-$debt))
            $newDebt = [math]::Min($newDebt,$committedHeadroom)
        }
        # Capital discipline from the 2026 debt repayments: retain part of positive surplus to repay.
        if (-not $WithoutBorrowing) {
            [decimal]$paydown = [math]::Min([math]::Max(0d,$netIncome-$netInvest)*.18d,[math]::Max(0d,$debt-30d))
            $newDebt -= $paydown
        }
        [decimal]$owner = $netIncome-$netInvest+$newDebt
        $debt += $newDebt
        $ppe += $capex-$depreciation
        $intangibles -= $amort
        $otherNet += $other
        $equity += $netIncome-$owner
        [decimal]$coreCapital = $MinimumCash+$ppe+$intangibles+$otherNet+$Goodwill+$owc
        [decimal]$assetTotal = $MinimumCash+$ppe+$intangibles+$Goodwill+$receivables+$inventory+.029d*$revenue+$OperatingNoncurrentAssets+($otherNet-$OpeningOtherNet)
        [decimal]$opLiabilities = $advances+$payables+$accruals+$OperatingNoncurrentAssets-$OpeningOtherNet
        $factor *= 1+$Rate
        [decimal]$pv = $owner/$factor
        $pvYears += $pv
        if ([math]::Abs($assetTotal-$opLiabilities-$debt-$equity) -gt .00000001d) { throw "Unbalanced $Id period $year" }
        $lines.Add([pscustomobject]@{
            P=$year; Narrow=$narrow; Wide=$wide; PN=([decimal]$c.PN[$i]*$priceMultiplier); PW=([decimal]$c.PW[$i]*$priceMultiplier); Bca=$bca; Bds=$bds; Bgs=$bgs; Revenue=$revenue; Growth=($revenue/$priorRevenue-1)
            BcaEbit=$bcaEbit; BdsEbit=$bdsEbit; BgsEbit=$bgsEbit; Corp=$corporate; Ebit=$ebit; Margin=$ebit/$revenue
            Sbc=$sbc; Stock401=$stock401; Interest=$interest; Tax=$tax; TaxShieldRemaining=$remainingTax; NetIncome=$netIncome; DA=$da; Capex=$capex
            WCInvest=$wcInvest; Other=$other; NetInvest=$netInvest; Borrowing=$newDebt; Owner=$owner; PV=$pv
            Receivables=$receivables; Inventory=$inventory; Advances=$advances; Payables=$payables; Accruals=$accruals; OperatingWC=$owc
            PPandE=$ppe; OtherNoncurrent=($intangibles+$Goodwill+$otherNet); Assets=$assetTotal; OpLiabilities=$opLiabilities
            OperatingCapital=$coreCapital; Debt=$debt; Equity=$equity; FundedDefense=($pool[0]+$pool[1]+$pool[2]); GovernmentBgsBacklog=$servicesPool
        })
        $priorBca=$bca
        $priorRevenue=$revenue
    }
    $last = $lines[9]
    [decimal]$g=$K.Growth
    [decimal]$terminalRevenue=$last.Revenue*(1+$g)
    [decimal]$terminalEBIT=$last.Ebit*(1+$g)
    [decimal]$terminalInterest=($c.Credit+$K.LoanSpread)*$debt
    [decimal]$terminalNOPAT=$terminalEBIT*.76d
    [decimal]$terminalNI=($terminalEBIT-$terminalInterest)*.76d-.00015d*$terminalRevenue
    [decimal]$terminalInvestment=$g/$newReturn*$terminalNOPAT
    [decimal]$terminalBorrowing=$effectiveL*$terminalInvestment
    [decimal]$terminalOwner=$terminalNI-$terminalInvestment+$terminalBorrowing
    [decimal]$pvTerminal=$terminalOwner/($Rate-$g)/$factor
    # A finite carryover supplements the fully taxed steady state. No book DTA is added.
    [decimal]$pvTailTax = 0
    [decimal]$taxableTail = [math]::Max(0d,$terminalEBIT-$terminalInterest)
    [decimal]$taxFactor = $factor
    [decimal]$remainingTailTax = $remainingTax
    for ($taxYear=11; $taxYear -le 19 -and $remainingTailTax -gt 0 -and $taxableTail -gt 0; $taxYear++) {
        $taxFactor *= 1 + $Rate
        [decimal]$saved = [math]::Min($remainingTailTax,.1428d*$taxableTail)
        $pvTailTax += $saved/$taxFactor
        $remainingTailTax -= $saved
        $taxableTail *= 1 + $g
    }
    [decimal]$raw=($pvYears+$pvTerminal+$pvTailTax+$addedAssets)/$Shares
    [pscustomobject]@{
        Id=$Id; Raw=$raw; Value=[math]::Max(0d,$raw); YearsPV=$pvYears; TVPV=$pvTerminal; TaxTailPV=$pvTailTax; Excess=$addedAssets
        R=$newReturn; Funding=$effectiveL; ReinvestShare=$g/$newReturn; TerminalRevenue=$terminalRevenue
        TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI
        TerminalInterest=$terminalInterest; TerminalInvestment=$terminalInvestment; TerminalDebt=$terminalBorrowing; TerminalOwner=$terminalOwner; Rows=$lines
    }
}
function Get-WeightedValue([System.Collections.IDictionary]$Knobs) {
    [decimal]$weighted = 0
    foreach ($id in $Probability.Keys) {
        $result = Run-Case $id $BaseRate $Knobs
        $weighted += $Probability[$id]*$result.Value
    }
    return $weighted
}
if ($Screen) {
    $ranking = foreach ($key in $Bounds.Keys) {
        $lo,$hi=$Bounds[$key]
        $lowInput=[ordered]@{}; $highInput=[ordered]@{}
        foreach ($name in $Input.Keys) { $lowInput[$name]=$Input[$name]; $highInput[$name]=$Input[$name] }
        $lowInput[$key]=$lo; $highInput[$key]=$hi
        $vLo=Get-WeightedValue $lowInput
        $vHi=Get-WeightedValue $highInput
        [pscustomobject]@{ Key=$key; Base=$Input[$key]; Low=$lo; High=$hi; ValueLow=[math]::Round($vLo,4); ValueHigh=[math]::Round($vHi,4); Span=[math]::Round([math]::Abs($vHi-$vLo),4) }
    }
    $ranking | Sort-Object Span -Descending | Format-Table -AutoSize | Out-String -Width 160
    return
}
if ($Json) {
    $results = foreach ($id in $Probability.Keys) { Run-Case $id $BaseRate $Input }
    $results | ConvertTo-Json -Depth 8 -Compress
    return
}
'RISK FREE={0:P2} ERP={1:P2} R={2:P2} SHARES={3:N9} EXCESS={4:F5} BOOK L={5:P5} CAP={6:F5} CORE={7:F5}' -f $Treasury,$Premium,$BaseRate,$Shares,$Excess,$L,$LatestCapital,$OpeningCoreCapital
foreach ($id in $Probability.Keys) {
    $base=Run-Case $id $BaseRate $Input
    $minus=Run-Case $id ($BaseRate-.01d) $Input
    $plus=Run-Case $id ($BaseRate+.01d) $Input
    $none=Run-Case $id $BaseRate $Input -WithoutBorrowing
    $freeze=Run-Case $id $BaseRate $Input -BeforeFade
    '{0} P={1:F2} RAW={2:F3} BASE={3:F3} -100={4:F3} +100={5:F3} NoBorrow={6:F3} Freeze={7:F3}' -f $Id,$Probability[$id],$base.Raw,$base.Value,$minus.Value,$plus.Value,$none.Value,$freeze.Value
    if ($id -eq 'D') { 'Estate residual: {0:F3}' -f $base.Recovery; continue }
    $row=$base.Rows[9]
    'PV Years={0:F3} PV terminal={1:F3} terminal EBIT={2:F3} taxNOPAT={3:F3} term NI={4:F3} reinvest={5:F3} borrowing={6:F3} owner={7:F3} R={8:P2} reinvest share={9:P2} effective L={10:P2} P10 growth={11:P2} P10 EBIT margin={12:P2}' -f $base.YearsPV,$base.TVPV,$base.TerminalEBIT,$base.TerminalNOPAT,$base.TerminalNI,$base.TerminalInvestment,$base.TerminalDebt,$base.TerminalOwner,$base.R,$base.ReinvestShare,$base.Funding,$row.Growth,$row.Margin
    'PV finite tax carryover after P10={0:F3}; terminal interest={1:F3}; terminal revenue={2:F3}' -f $base.TaxTailPV,$base.TerminalInterest,$base.TerminalRevenue
    if ($Brief) { continue }
    $base.Rows | Select-Object P,Narrow,Wide,Bca,Bds,Bgs,Revenue,BcaEbit,BdsEbit,BgsEbit,Corp,Ebit,Margin,Interest,Tax,NetIncome | ConvertTo-Csv -NoTypeInformation
    $base.Rows | Select-Object P,DA,Capex,WCInvest,Other,Borrowing,Owner,PV,Receivables,Inventory,Advances,OperatingWC,PPandE,OtherNoncurrent,Assets,OpLiabilities,OperatingCapital,Debt,Equity,FundedDefense | ConvertTo-Csv -NoTypeInformation
}
'WEIGHTED={0:F6}' -f (Get-WeightedValue $Input)

