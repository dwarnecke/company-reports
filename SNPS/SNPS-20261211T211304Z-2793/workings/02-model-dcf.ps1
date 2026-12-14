[CmdletBinding()]
param(
    [ValidateSet('All','Weighted','Compact','Schedules','Results','Report')] [string] $Mode = 'All',
    [decimal] $RateShift = 0d,
    [switch] $NoBorrowing,
    [switch] $HoldRatios,
    [hashtable] $Change = @{},
    [switch] $PreReview
)

$ErrorActionPreference = 'Stop'

# Model inputs. All financial balances and flows in USD billions, shares in billions.
# Treasury Dec 10 CMT and NYU Stern Dec 1 adjusted-payout ERP.
$valuationDate = [datetime]'2026-12-11'
$treasury = .0493d
$erp = .0462d
$discount = $treasury + $erp + $RateShift
$shares = .191179d

$fiscal = @{
    Revenue=9.773958d; Eda=4.8859d; Simulation=3.0297d; IP=1.8584d
    Interest=.562251d; QuarterInterest=.132938d; OperatingIncome=1.027275d
    Cash=3.599212d; Debt=10.029093d; Equity=30.609207d
    AR=1.906978d; Inventory=.573265d; Prepaids=1.222245d; AP=1.684101d
    DeferredRevenue=3.433295d; DeferredRevenueAdvance=.4d
    PPE=.795235d; AcquiredIntangibles=11.053425d; Goodwill=26.824241d
    LeaseAsset=.683866d; LeaseLiability=.793799d; Commissions=.1251d
    DeferredCompAsset=.447232d; DeferredCompLiability=.447232d
}
$year1 = @{
    Revenue=11.15d; Q1=2.850d; Eda=5.50d; Simulation=3.45d; IP=2.20d
    Hardware=.87d; Royalties=.13d; SBC=.087d; Capex=.50d
    QuarterCapex=.10d; QuarterAcqAmort=.4025d; QuarterRestruct=.025d
    DaysElapsed=41d; DaysQuarter=92d; AdvanceUsedByValDate=.04d
}
# October 2026 remaining carrying amount. Fiscal-year note estimates are kept
# in the near years. The later allocation is a judgment within the filed total.
$acquiredFiscalRunoff = @(
    1.542106d,1.383126d,1.380166d,1.374666d,1.33d,1.16d,1.00d,.75d,.40d,.15d,
    .062d,.045d,.045d,.045d,.045d,.045d,.045d,.045d,.045d,.045d,
    .045d,.045d,.045d
)
$acquiredResidual = $fiscal.AcquiredIntangibles
for ($i=0; $i -lt $acquiredFiscalRunoff.Count-1; $i++) { $acquiredResidual -= $acquiredFiscalRunoff[$i] }
$acquiredFiscalRunoff[-1] = $acquiredResidual
if ($acquiredResidual -lt 0d) { throw 'Acquired asset runoff exceeds carrying balance.' }

# Final defaults. PreReview restores the initial exact assumptions for comparison.
$assumptions = @{
    TerminalGrowth=.035d; EdaDemand=0d; SimulationDemand=-.0075d; IPAttach=0d
    CostLeverage=-.016d; NetPrice=0d; CashTax=.215d; CashBuffer=.06d
    TrappedCash=.15d; CapexFactor=1d; DeferredFactor=1d
    CycleDepth=.17d; InterestSpread=0d; TerminalROIC=0d
    StubCashWC=.09d; StubOtherCharges=.007d; NondeductibleAcq=.90d
    DistressAssetSale=6.2d; DistressCash=.8d; DistressSeniorDebt=9.5d; DistressPriority=1.0d
}
if ($PreReview) { $assumptions.CostLeverage=0d; $assumptions.SimulationDemand=0d }
foreach ($key in $Change.Keys) {
    if (-not $assumptions.ContainsKey($key)) { throw "Unknown assumption $key" }
    $assumptions[$key] = [decimal]$Change[$key]
}

# Cohort parameters are commercial driver judgments, before the shared cycle.
# EDA and simulation demand profile = P2, P6, P10 and mature initial growth.
# Costs are proportions of revenue excluding centralized SBC and acquired amortization.
$paths = @(
    @{
        ID='A'; Name='Parallel Franchises'; Probability=.50d; Years=10; Fade=8; CostMaturity=17; EarlyNextQ=3.20d
        EdaDemand=@(.075d,.068d,.043d); EdaRetention=.960d; EdaPrice=.027d; EdaAttach=@(.067d,.061d,.039d)
        HardwareVolume=@(.15d,.10d,.057d); HardwarePrice=.015d
        SimNew=@(.070d,.056d,.040d); SimRetention=.950d; SimPrice=.028d; SimExpansion=@(.072d,.066d,.046d)
        IPDesign=@(.110d,.071d,.045d); BlockAttach=@(.045d,.029d,.020d); IPPrice=.022d
        RoyaltyGrowth=@(.44d,.24d,.105d); RoyaltyAdds=.012d
        EndDirect=.154d; EndRD=.223d; EndSM=.108d; EndGA=.050d; EndSBC=.076d
        EarlyRD=.229d; EarlySM=.115d; EarlyGA=.056d; FinRate=.056d; MatureGrowth=.040d
        ROIC=.125d; PostRecoveryDemand=.035d; P5=16.4d; P10=23.5d
    }
    @{
        ID='B'; Name='Integrated Workflows'; Probability=.25d; Years=20; Fade=10; CostMaturity=20; EarlyNextQ=3.31d
        EdaDemand=@(.095d,.095d,.070d); EdaRetention=.966d; EdaPrice=.033d; EdaAttach=@(.082d,.080d,.060d)
        HardwareVolume=@(.18d,.13d,.077d); HardwarePrice=.020d
        SimNew=@(.087d,.082d,.068d); SimRetention=.955d; SimPrice=.032d; SimExpansion=@(.080d,.075d,.066d)
        IPDesign=@(.135d,.100d,.073d); BlockAttach=@(.066d,.054d,.036d); IPPrice=.030d
        RoyaltyGrowth=@(.56d,.31d,.15d); RoyaltyAdds=.022d
        EndDirect=.147d; EndRD=.208d; EndSM=.101d; EndGA=.044d; EndSBC=.076d
        EarlyRD=.226d; EarlySM=.111d; EarlyGA=.054d; FinRate=.055d; MatureGrowth=.047d
        ROIC=.145d; PostRecoveryDemand=.049d; P5=19.4d; P10=34d
    }
    @{
        ID='C'; Name='Workflow Portability'; Probability=.15d; Years=10; Fade=6; CostMaturity=10; EarlyNextQ=3.04d
        EdaDemand=@(.052d,.048d,.043d); EdaRetention=.943d; EdaPrice=.007d; EdaAttach=@(.056d,.051d,.048d)
        HardwareVolume=@(.12d,.070d,.037d); HardwarePrice=.001d
        SimNew=@(.069d,.054d,.040d); SimRetention=.944d; SimPrice=.022d; SimExpansion=@(.075d,.063d,.051d)
        IPDesign=@(.075d,.050d,.036d); BlockAttach=@(.014d,.010d,.009d); IPPrice=.001d
        RoyaltyGrowth=@(.30d,.15d,.075d); RoyaltyAdds=.008d
        EndDirect=.172d; EndRD=.247d; EndSM=.127d; EndGA=.057d; EndSBC=.083d
        EarlyRD=.251d; EarlySM=.124d; EarlyGA=.061d; FinRate=.060d; MatureGrowth=.039d
        ROIC=.113d; PostRecoveryDemand=.062d; P5=13.1d; P10=15.5d
    }
    @{
        ID='D'; Name='China Market Loss'; Probability=.09d; Years=10; Fade=8; CostMaturity=17; EarlyNextQ=3.12d
        EdaDemand=@(.070d,.066d,.046d); EdaRetention=.955d; EdaPrice=.025d; EdaAttach=@(.062d,.057d,.043d)
        HardwareVolume=@(.14d,.09d,.054d); HardwarePrice=.014d
        SimNew=@(.069d,.056d,.040d); SimRetention=.949d; SimPrice=.027d; SimExpansion=@(.072d,.066d,.052d)
        IPDesign=@(.100d,.070d,.045d); BlockAttach=@(.039d,.022d,.017d); IPPrice=.020d
        RoyaltyGrowth=@(.40d,.21d,.095d); RoyaltyAdds=.011d
        EndDirect=.157d; EndRD=.228d; EndSM=.113d; EndGA=.054d; EndSBC=.078d
        EarlyRD=.235d; EarlySM=.120d; EarlyGA=.059d; FinRate=.058d; MatureGrowth=.040d
        ROIC=.122d; PostRecoveryDemand=.035d; P5=14.8d; P10=20.8d
    }
)

function Blend([decimal]$From,[decimal]$To,[decimal]$Step) { $From + ($To-$From) * $Step }
function Pace([decimal[]]$Profile,[int]$Year) {
    if ($Year -le 6) { Blend $Profile[0] $Profile[1] (($Year-2)/4d) }
    else { Blend $Profile[1] $Profile[2] (($Year-6)/4d) }
}
function FloorZero([decimal]$Value) { if ($Value -gt 0d) { $Value } else { 0d } }
function DiscountFactor([decimal]$Rate,[int]$Years) {
    $factor=1d
    for ($j=0; $j -lt $Years; $j++) { $factor *= 1d + $Rate }
    1d/$factor
}
if ([decimal]::Round((121d*(DiscountFactor .10d 2)),12) -ne 100d) { throw 'Discount arithmetic test failed.' }
if ($discount -le $assumptions.TerminalGrowth) { throw 'Discount rate must exceed perpetual growth.' }

# Balance-sheet calibration and pre-valuation cash bridge from October 31.
$fraction = $year1.DaysElapsed/$year1.DaysQuarter
$stubSales = $year1.Q1*$fraction
$minimumOct = $assumptions.CashBuffer*$fiscal.Revenue
$octExcess = $fiscal.Cash - $minimumOct - $assumptions.TrappedCash
$octCapital = $fiscal.Debt + $fiscal.Equity - $octExcess
$L = $fiscal.Debt/$octCapital
$stubAcqAmort=$year1.QuarterAcqAmort*$fraction
$stubDep=.22d*$fraction/4d
$stubCommAmort=.098d*$fraction/4d
$stubCommissionAdds=.033d*$fraction
$stubCapex=$year1.QuarterCapex*$fraction
$stubEbit=.353d*$stubSales-$stubAcqAmort-$year1.QuarterRestruct*$fraction
$stubPretax=$stubEbit-$fiscal.QuarterInterest*$fraction
$stubNI=$stubPretax*(1d-.20d)-$assumptions.StubOtherCharges
$stubTaxInvestment=.20d*$assumptions.NondeductibleAcq*$stubAcqAmort
$stubNetInv=$stubCapex-$stubDep-$stubAcqAmort-$stubCommAmort+$assumptions.StubCashWC+$stubCommissionAdds+$stubTaxInvestment
$stubCashFlow=$stubNI-$stubNetInv
$valuationCash=$fiscal.Cash+$stubCashFlow
$minimumValueDate=$assumptions.CashBuffer*$year1.Revenue
$excessAssets=$valuationCash-$minimumValueDate-$assumptions.TrappedCash

$baseRecurring = .82d*($fiscal.Eda-.74d)+.85d*$fiscal.Simulation+.43d*($fiscal.IP-.12d)
$fundingDebt = $fiscal.Debt
$opening = @{
    AR=$fiscal.AR+.05d; Inv=$fiscal.Inventory+.02d; Prepaids=$fiscal.Prepaids+.02d
    AP=$fiscal.AP+.04d; Deferred=$fiscal.DeferredRevenue-$year1.AdvanceUsedByValDate
    PPE=$fiscal.PPE+$stubCapex-$stubDep; Acq=$fiscal.AcquiredIntangibles-$stubAcqAmort
    Commissions=$fiscal.Commissions+$stubCommissionAdds-$stubCommAmort
    Goodwill=$fiscal.Goodwill; NetLeases=$fiscal.LeaseAsset-$fiscal.LeaseLiability
    OperatingCash=$minimumValueDate+$assumptions.TrappedCash
}
$opening.WC=$opening.AR+$opening.Inv+$opening.Prepaids-$opening.AP-$opening.Deferred
$octComponents=$fiscal.AR+$fiscal.Inventory+$fiscal.Prepaids-$fiscal.AP-$fiscal.DeferredRevenue+
    $fiscal.PPE+$fiscal.AcquiredIntangibles+$fiscal.Goodwill+$fiscal.Commissions+
    ($fiscal.LeaseAsset-$fiscal.LeaseLiability)+$minimumOct+$assumptions.TrappedCash
$opening.OtherNet=$octCapital-$octComponents+$stubTaxInvestment
$opening.Capital=$opening.WC+$opening.PPE+$opening.Acq+$opening.Commissions+$opening.Goodwill+
    $opening.NetLeases+$opening.OperatingCash+$opening.OtherNet
$opening.Equity=$opening.Capital-$fundingDebt
$wcBridge=$opening.WC-($fiscal.AR+$fiscal.Inventory+$fiscal.Prepaids-$fiscal.AP-$fiscal.DeferredRevenue)
if ($wcBridge -ne .09d) { throw 'Baseline working capital bridge is internally inconsistent.' }

function Get-Model([hashtable]$P) {
    $changeableWC=$assumptions.StubCashWC-.09d
    $capital=$opening.Capital+$changeableWC
    $wc=$opening.WC+$changeableWC
    $pp=$opening.PPE
    $acqBalance=$opening.Acq
    $commission=$opening.Commissions
    $netLease=$opening.NetLeases
    $operatingCash=$opening.OperatingCash
    $debt=$fundingDebt
    $earningsEquity=$capital-$debt
    $lastAR=$opening.AR+$changeableWC
    $lastInventory=$opening.Inv
    $lastPrepaids=$opening.Prepaids
    $lastAP=$opening.AP
    $lastDeferred=$opening.Deferred
    $present=0d
    $sensitivityCapital=0d
    $taxOperatingAsset=$opening.OtherNet
    $frozen=$null
    $last=$null
    $salesHistory = [System.Collections.Generic.List[object]]::new()
    $rows = for ($n=1; $n -le $P.Years; $n++) {
        $before = $last
        $cycle=0d
        if ($n -eq 3 -or $n -eq 4) { $cycle=-.5d*$assumptions.CycleDepth/.17d }
        if ($n -eq 5 -or $n -eq 6) { $cycle=.36d*$assumptions.CycleDepth/.17d }
        if ($n -in @(13,14)) { $cycle=-.32d*$assumptions.CycleDepth/.17d }
        if ($n -in @(15,16)) { $cycle=.24d*$assumptions.CycleDepth/.17d }
        $fade=0d
        if ($n -gt $P.Fade) { $fade=($n-$P.Fade)/[decimal]($P.Years-$P.Fade) }
        $terminalPace=$P.MatureGrowth+($assumptions.TerminalGrowth-.035d)
        $profileYear=[Math]::Min([int]$n,10)
        if ($n -eq 1) {
            $bridge=($P.EarlyNextQ-$year1.Q1)*$fraction
            $eda=$year1.Eda*(1d+$bridge/$year1.Revenue)
            $sim=$year1.Simulation*(1d+$bridge/$year1.Revenue)
            $ip=$year1.IP*(1d+$bridge/$year1.Revenue)
            $hardware=$year1.Hardware*(1d+$bridge/$year1.Revenue)
            $units=$hardware/$year1.Hardware
            $asp=$year1.Hardware
            $sw=$eda-$hardware
            $recurringSim=$sim*.85d
            $nonrecurringSim=$sim-$recurringSim
            $royalty=$year1.Royalties
            $license=$ip-$royalty
        } else {
            $newEda=(Pace $P.EdaDemand $profileYear)+$assumptions.EdaDemand+.17d*$cycle
            $edaGrowth=$P.EdaRetention*(1d+$P.EdaPrice+$assumptions.NetPrice)-1d+
                (Pace $P.EdaAttach $profileYear)+$newEda
            $simNew=(Pace $P.SimNew $profileYear)+$assumptions.SimulationDemand+.067d*$cycle
            $simGrowth=$P.SimRetention*(1d+$P.SimPrice+$assumptions.NetPrice)-1d+
                (Pace $P.SimExpansion $profileYear)+$simNew
            $hardwareVol=(Pace $P.HardwareVolume $profileYear)+.31d*$cycle
            $hardwarePrice=$P.HardwarePrice+.25d*$assumptions.NetPrice
            $design=(Pace $P.IPDesign $profileYear)+.235d*$cycle
            $attach=(Pace $P.BlockAttach $profileYear)+$assumptions.IPAttach
            $licensePrice=$P.IPPrice+.65d*$assumptions.NetPrice
            $licenseGrowth=(1d+$design)*(1d+$attach)*(1d+$licensePrice)-1d
            $royaltyPace=(Pace $P.RoyaltyGrowth $profileYear)+.11d*$cycle+1.25d*$assumptions.IPAttach
            if ($n -ge 6) {
                $edaGrowth -= $P.PostRecoveryDemand
                $simGrowth -= .85d*$P.PostRecoveryDemand
                $hardwareVol -= .95d*$P.PostRecoveryDemand
                $licenseGrowth -= 1.15d*$P.PostRecoveryDemand
                $royaltyPace -= .75d*$P.PostRecoveryDemand
            }
            if ($P.ID -eq 'D' -and $n -eq 2) {
                $edaGrowth -= .075d; $hardwareVol -= .032d; $simGrowth -= .032d
                $licenseGrowth -= .079d; $royaltyPace -= .036d
            }
            if ($P.ID -eq 'C' -and $n -eq 3) {
                $edaGrowth -= .020d; $licenseGrowth -= .022d
            }
            $sw *= 1d+(Blend $edaGrowth $terminalPace $fade)
            $units *= 1d+(Blend $hardwareVol ($terminalPace-.012d) $fade)
            $asp *= 1d+(Blend $hardwarePrice .012d $fade)
            $hardware=$units*$asp
            $eda=$sw+$hardware
            $recurringSim *= 1d+(Blend $simGrowth ($terminalPace+.001d) $fade)
            $nonrecurringSim *= 1d+(Blend (.62d*$simGrowth) ($terminalPace-.002d) $fade)
            $sim=$recurringSim+$nonrecurringSim
            $license *= 1d+(Blend $licenseGrowth ($terminalPace-.001d) $fade)
            $royalty=$royalty*(1d+(Blend $royaltyPace ($terminalPace+.004d) $fade))+
                $P.RoyaltyAdds*(1d-$fade)
            $ip=$license+$royalty
        }
        $sales=$eda+$sim+$ip
        $salesGrowth=0d
        if ($null -ne $before) { $salesGrowth=$sales/$before.Revenue-1d }
        $recurring=.82d*$sw+$recurringSim+.43d*$license
        $expenseFade=[Math]::Min(1d,($n-1d)/($P.CostMaturity-1d))
        $directUnit=.090d*$sw+.50d*$hardware+.132d*$sim+.176d*$license+.065d*$royalty
        $directRate=Blend ($directUnit/$sales) $P.EndDirect $expenseFade
        $rdRate=.229d
        $smRate=.115d
        $gaRate=.056d
        if ($n -gt 1) {
            $scaleStep=[Math]::Min(1d,($n-2d)/[decimal]($P.CostMaturity-2))
            $rdRate=Blend $P.EarlyRD $P.EndRD $scaleStep
            $smRate=Blend $P.EarlySM $P.EndSM $scaleStep
            $gaRate=Blend $P.EarlyGA $P.EndGA $scaleStep
        }
        $directRate -= .015d*$cycle
        $rdRate -= .022d*$cycle
        $smRate -= .009d*$cycle
        $gaRate -= .008d*$cycle
        $rdRate -= .52d*$assumptions.CostLeverage*$expenseFade
        $smRate -= .31d*$assumptions.CostLeverage*$expenseFade
        $gaRate -= .17d*$assumptions.CostLeverage*$expenseFade
        # A realized price change also affects cost per dollar on semi-fixed costs.
        $directRate -= .15d*$assumptions.NetPrice*$expenseFade
        $rdRate -= .20d*$assumptions.NetPrice*$expenseFade
        $sbcRate=Blend $year1.SBC $P.EndSBC $expenseFade
        $capexRate=(.024d*($sales-$hardware)+.113d*$hardware)/$sales
        if ($P.ID -eq 'B') { $capexRate += .0035d*(1d-$fade)+.002d }
        if ($P.ID -eq 'C') { $capexRate += .0015d }
        if ($n -eq 1) { $capexRate=$year1.Capex/$year1.Revenue }
        if ($n -eq 2) { $capexRate += .004d }
        $capexRate *= $assumptions.CapexFactor
        $capex=$sales*$capexRate
        $dep=.275d*$pp
        $commissionAmort=.58d*$commission
        # December-year acquisition amortization, blending adjacent fiscal years.
        $acqPlan=(1d-$fraction/4d)*$acquiredFiscalRunoff[$n-1]+($fraction/4d)*$acquiredFiscalRunoff[$n]
        $acqAmort=[Math]::Min($acqBalance,$acqPlan)
        $da=$dep+$acqAmort+$commissionAmort
        $commissionAdds=.0132d*$recurring
        $ar=$sales*($fiscal.AR/$fiscal.Revenue)-.13d*$cycle*$sales
        # Annualized 4.5 percentage point cycle-year DSO variance would overstate A/R.
        $ar=$sales*($fiscal.AR/$fiscal.Revenue)-.012d*$cycle*$sales
        $inventory=$fiscal.Inventory*(.35d*$sales/$fiscal.Revenue+.65d*$hardware/.74d)
        $prepaids=($fiscal.Prepaids-$fiscal.Commissions*.27d)*$sales/$fiscal.Revenue+
            $fiscal.Commissions*.27d
        $accountsPayable=$fiscal.AP*$sales/$fiscal.Revenue
        $deferred=($fiscal.DeferredRevenue-$fiscal.DeferredRevenueAdvance)*
            $recurring/$baseRecurring*$assumptions.DeferredFactor*(1d+.07d*$cycle)
        if ($n -eq 1) { $deferred=($deferred+($fiscal.DeferredRevenue-$fiscal.DeferredRevenueAdvance)*$sales/$fiscal.Revenue)/2d }
        $leaseClose=$opening.NetLeases*$sales/$year1.Revenue
        $cashClose=$assumptions.TrappedCash+$assumptions.CashBuffer*$sales
        if ($null -ne $frozen) {
            $directRate=$frozen.Direct; $rdRate=$frozen.RD; $smRate=$frozen.SM; $gaRate=$frozen.GA; $sbcRate=$frozen.SBC
            $capex=$frozen.Capex*$sales
            # Freeze total D&A/revenue. Acquired assets continue to run off.
            # Ordinary D&A absorbs the illustrative difference within the available asset base.
            $dep=[Math]::Min(($pp+$capex),[Math]::Max(0d,$frozen.DA*$sales-$acqAmort-$commissionAmort))
            $da=$frozen.DA*$sales
            $ar=$frozen.AR*$sales; $inventory=$frozen.Inventory*$sales; $prepaids=$frozen.Prepaids*$sales
            $accountsPayable=$frozen.AP*$sales; $deferred=$frozen.Deferred*$sales
        }
        $sbc=$sales*$sbcRate
        $direct=$sales*$directRate
        $rd=$sales*$rdRate
        $sm=$sales*$smRate
        $ga=$sales*$gaRate
        $economicEBIT=$sales-$direct-$rd-$sm-$ga-$sbc
        $cashInterestRate=Blend ($fiscal.QuarterInterest*4d/$fiscal.Debt) $P.FinRate ([Math]::Min(1d,($n-1d)/5d))
        $interest=$debt*($cashInterestRate+$assumptions.InterestSpread)
        $restructuring=0d
        if ($n -eq 1) { $restructuring=.055d }
        if ($n -eq 2 -and $P.ID -eq 'D') { $restructuring=.055d }
        $taxRate=Blend .196d $assumptions.CashTax ([Math]::Min(1d,($n-1d)/4d))
        $ebit=$economicEBIT-$acqAmort-$restructuring
        if ($null -ne $frozen) { $ebit=$sales*$frozen.Margin }
        $tax=[Math]::Max(0d,$ebit-$interest)*$taxRate
        $taxAssetAddition=[Math]::Max(0d,$ebit-$interest+$assumptions.NondeductibleAcq*$acqAmort)*$taxRate-$tax
        $netIncome=$ebit-$interest-$tax
        $newWC=$ar+$inventory+$prepaids-$accountsPayable-$deferred
        $wcInvestment=$newWC-$wc
        $other=$commissionAdds+($leaseClose-$netLease)+($cashClose-$operatingCash)+$taxAssetAddition
        $investment=$capex-$da+$wcInvestment+$other
        $borrowing=$L*$investment
        if ($NoBorrowing) { $borrowing=0d }
        $cashFlow=$netIncome-$investment+$borrowing
        $pv=$cashFlow*(DiscountFactor $discount $n)
        $present+=$pv
        $oldCapital=$capital
        $capital+=$investment
        $debt+=$borrowing
        $earningsEquity+=$netIncome-$cashFlow
        $pp+=$capex-$dep
        $acqBalance-=$acqAmort
        $commission+=$commissionAdds-$commissionAmort
        $wc=$newWC
        $netLease=$leaseClose
        $operatingCash=$cashClose
        $lastAR=$ar; $lastInventory=$inventory; $lastPrepaids=$prepaids; $lastAP=$accountsPayable; $lastDeferred=$deferred
        $taxOperatingAsset+=$taxAssetAddition
        $componentCapital=$wc+$pp+$acqBalance+$commission+$netLease+$operatingCash+$opening.Goodwill+$taxOperatingAsset
        if ($null -ne $frozen) {
            # Track the nonphysical adjustment implied by fixing consolidated D&A.
            $sensitivityCapital-=($da-$dep-$acqAmort-$commissionAmort)
            $componentCapital+=$sensitivityCapital
        }
        if ([Math]::Abs($componentCapital-$capital) -gt .00000001d -or
            [Math]::Abs($capital-$debt-$earningsEquity) -gt .00000001d) { throw "Balance failed for $($P.ID) period $n" }
        $roic=$ebit*(1d-$taxRate)/(($oldCapital+$capital)/2d)
        $last=[pscustomobject]@{
            Year=$n; Revenue=$sales; Growth=$salesGrowth; EDA=$eda; Sim=$sim; IP=$ip; Hardware=$hardware
            Royalty=$royalty; Direct=$direct; RD=$rd; SM=$sm; GA=$ga; SBC=$sbc
            AcqAmort=$acqAmort; Restruct=$restructuring; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; DandA=$da; Capex=$capex
            WCInvestment=$wcInvestment; Other=$other; NetInvestment=$investment; Borrowing=$borrowing
            OCF=$cashFlow; PVCash=$pv; AR=$ar; Inventory=$inventory; Prepaids=$prepaids; AP=$accountsPayable
            Deferred=$deferred; WC=$wc; PPE=$pp; Acquired=$acqBalance; Commissions=$commission
            Lease=$netLease; OpCash=$operatingCash; Capital=$capital; Debt=$debt; Equity=$earningsEquity
            TaxRate=$taxRate; CashTax=$tax+$taxAssetAddition; OtherNet=$taxOperatingAsset; FinRate=$cashInterestRate; ROIC=$roic
        }
        if ($HoldRatios -and $n -eq $P.Fade) {
            $frozen=@{
                Direct=$directRate; RD=$rdRate; SM=$smRate; GA=$gaRate; SBC=$sbcRate; Margin=$last.Margin
                Capex=$capex/$sales; DA=$da/$sales; AR=$ar/$sales; Inventory=$inventory/$sales
                Prepaids=$prepaids/$sales; AP=$accountsPayable/$sales; Deferred=$deferred/$sales
            }
        }
        $last
    }
    $terminalSales=$last.Revenue*(1d+$assumptions.TerminalGrowth)
    $terminalEbit=$terminalSales*$last.Margin
    $terminalInterest=$debt*($last.FinRate+$assumptions.InterestSpread)
    $terminalBookAmortization=$last.AcqAmort*$terminalSales/$last.Revenue
    $terminalTax=[Math]::Max(0d,$terminalEbit-$terminalInterest+$assumptions.NondeductibleAcq*$terminalBookAmortization)*$last.TaxRate
    $terminalNI=$terminalEbit-$terminalInterest-$terminalTax
    $terminalNopat=$terminalEbit-($terminalEbit+$assumptions.NondeductibleAcq*$terminalBookAmortization)*$last.TaxRate
    $terminalROIC=$P.ROIC+$assumptions.TerminalROIC
    if ($terminalROIC -lt $discount) { $terminalROIC=$discount }
    $terminalInvestment=$assumptions.TerminalGrowth/$terminalROIC*$terminalNopat
    $terminalBorrowing=$L*$terminalInvestment
    if ($NoBorrowing) { $terminalBorrowing=0d }
    $terminalFlow=$terminalNI-$terminalInvestment+$terminalBorrowing
    $terminalValue=$terminalFlow/($discount-$assumptions.TerminalGrowth)
    $terminalPV=$terminalValue*(DiscountFactor $discount $P.Years)
    $unfloored=($present+$terminalPV+$excessAssets)/$shares
    [pscustomobject]@{
        ID=$P.ID; Name=$P.Name; Probability=$P.Probability; Rows=$rows; FlowPV=$present
        TerminalPV=$terminalPV; TerminalValue=$terminalValue; TerminalSales=$terminalSales
        TerminalEBIT=$terminalEbit; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNI=$terminalNI
        TerminalNOPAT=$terminalNopat; R=$terminalROIC; TerminalReinvestShare=$assumptions.TerminalGrowth/$terminalROIC
        TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; TerminalFlow=$terminalFlow
        Value=(FloorZero $unfloored); Unfloored=$unfloored; Last=$last
        P5=$rows[4].Revenue; P10=$rows[9].Revenue
        P5Gap=$rows[4].Revenue/$P.P5-1d; P10Gap=$rows[9].Revenue/$P.P10-1d
    }
}
$models = foreach ($p in $paths) { Get-Model $p }
$distressRecovery=$assumptions.DistressAssetSale+$assumptions.DistressCash-$assumptions.DistressSeniorDebt-$assumptions.DistressPriority
$distressUnfloored=$distressRecovery*(DiscountFactor $discount 4)/$shares
$distress=[pscustomobject]@{ ID='E'; Name='Creditor Restructuring'; Probability=.01d; Value=(FloorZero $distressUnfloored); Unfloored=$distressUnfloored }
$weighted=0d
$probability=.01d
foreach ($model in $models) {
    $weighted += $model.Value*$model.Probability
    $probability += $model.Probability
}
$weighted += $distress.Value*$distress.Probability
if ($probability -ne 1d) { throw 'Probabilities do not sum to one.' }
if ($Mode -eq 'Weighted') { return $weighted }
if ($Mode -eq 'Results') { return [pscustomobject]@{ Paths=@($models)+@($distress); Weighted=$weighted; Excess=$excessAssets; L=$L; Rate=$discount } }

function Show-Row([object[]]$Items, [int]$Digits=2) {
    '| '+(($Items | ForEach-Object {
        if ($_ -is [decimal]) { $_.ToString("F$Digits",[System.Globalization.CultureInfo]::InvariantCulture) }
        else { [string]$_ }
    }) -join ' | ')+' |'
}
if ($Mode -in @('All','Compact')) {
    [pscustomobject]@{
        Treasury=$treasury; ERP=$erp; Discount=$discount; G=$assumptions.TerminalGrowth
        Shares=$shares; Excess=$excessAssets; L=$L; ValuationCash=$valuationCash; StubOperatingCash=$stubCashFlow; StubNI=$stubNI; StubReinvestment=$stubNetInv; StubTaxInvestment=$stubTaxInvestment
        OctCapital=$octCapital; ValuationCapital=$opening.Capital; OpeningDebt=$fundingDebt
        OpeningWC=$opening.WC; OpeningOther=$opening.OtherNet; Weighted=$weighted; DistressUnfloored=$distressUnfloored
    } | Format-List
    $models | Select-Object ID,Value,Unfloored,P5,P10,P5Gap,P10Gap,R,TerminalReinvestShare,FlowPV,TerminalPV,TerminalValue,TerminalSales,TerminalEBIT,TerminalInterest,TerminalTax,TerminalNI,TerminalNOPAT,TerminalInvestment,TerminalBorrowing,TerminalFlow | Format-List
}
if ($Mode -eq 'Report') {
    foreach ($m in $models) {
        "### $($m.ID) $($m.Name)"
        '| P | EDA / S&A / IP | Sales | EBIT % | Int. / tax | NI | D&A / capex | Delta WC / other | Borrow | Owner CF / PV | IC / debt / equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($x in $m.Rows) {
            $components='{0:F2} / {1:F2} / {2:F2}' -f $x.EDA,$x.Sim,$x.IP
            $intTax='{0:F2} / {1:F2}' -f $x.Interest,$x.Tax
            $assets='{0:F2} / {1:F2}' -f $x.DandA,$x.Capex
            $otherInv='{0:F2} / {1:F2}' -f $x.WCInvestment,$x.Other
            $cashPair='{0:F2} / {1:F2}' -f $x.OCF,$x.PVCash
            $funding='{0:F2} / {1:F2} / {2:F2}' -f $x.Capital,$x.Debt,$x.Equity
            Show-Row @($x.Year,$components,$x.Revenue,(100d*$x.Margin),$intTax,$x.NetIncome,$assets,$otherInv,$x.Borrowing,$cashPair,$funding)
        }
        ''
    }
}
if ($Mode -in @('All','Schedules')) {
    foreach ($m in $models) {
        "### $($m.ID) $($m.Name)"
        '| P | EDA | S&A | IP | Sales | Direct | R&D | S&M | G&A | SBC | Acq amort | Restruct | EBIT | EBIT % | Interest | Tax | Net income |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($x in $m.Rows) {
            Show-Row @($x.Year,$x.EDA,$x.Sim,$x.IP,$x.Revenue,$x.Direct,$x.RD,$x.SM,$x.GA,$x.SBC,$x.AcqAmort,$x.Restruct,$x.EBIT,(100d*$x.Margin),$x.Interest,$x.Tax,$x.NetIncome)
        }
        ''
        '| P | D&A | Capex | ?WC | Other | Net inv. | Borrow | Owner CF | PV | WC | PP&E | Acq intang. | Commissions | Op. cash | Net leases | IC | Debt | Op. equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($x in $m.Rows) {
            Show-Row @($x.Year,$x.DandA,$x.Capex,$x.WCInvestment,$x.Other,$x.NetInvestment,$x.Borrowing,$x.OCF,$x.PVCash,$x.WC,$x.PPE,$x.Acquired,$x.Commissions,$x.OpCash,$x.Lease,$x.Capital,$x.Debt,$x.Equity)
        }
        ''
    }
}





