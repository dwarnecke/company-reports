[CmdletBinding()]
param(
    [ValidateRange(0,4)][int]$Stage=4,
    [decimal]$RateShift=0d,
    [switch]$NoBorrowing,
    [switch]$HoldRatios
)
$ErrorActionPreference='Stop'
# Calculation rebuilt from the driver's literal input data. None of its calculation
# statements or schedules are used. Reconciliation against the old model is separate.
$path=Join-Path $PSScriptRoot '02-model-dcf.ps1'
$driverText=Get-Content -LiteralPath $path -Raw
function Read-DriverData([string]$Name) {
    $pattern='(?ms)^\$'+[regex]::Escape($Name)+' = ([@][({].*?^[)}])\r?$'
    $match=[regex]::Match($driverText,$pattern)
    if (!$match.Success) { throw "Missing literal input $Name" }
    & ([scriptblock]::Create($match.Groups[1].Value))
}
$caseData=@(Read-DriverData 'paths')
$base=Read-DriverData 'fiscal'
$y1=Read-DriverData 'year1'
$runoff=@(Read-DriverData 'acquiredFiscalRunoff')
$runoff[-1]=$base.AcquiredIntangibles
for($i=0;$i -lt $runoff.Count-1;$i++) { $runoff[-1]-=$runoff[$i] }

$publishedTreasury=.0493d
$monthlyPremium=.0462d
$discount=$publishedTreasury+$monthlyPremium+$RateShift
$perpetual=.035d
$shares=.191179d
$time=[decimal](([datetime]'2026-12-11')-([datetime]'2026-10-31')).Days /
    [decimal](([datetime]'2027-01-31')-([datetime]'2026-10-31')).Days
if ($time -ne $y1.DaysElapsed/$y1.DaysQuarter) { throw 'Valuation day count differs.' }
$opCashReserve=.06d
$regionalReserve=.15d
$softwareExitAsset=0d
$marketableEquity=0d
if ($Stage -ge 3) { $softwareExitAsset=.022202d; $marketableEquity=.000684d }
$financialAssets=$softwareExitAsset+$marketableEquity
$operatingPrepaids=$base.Prepaids-$softwareExitAsset
$bookDebt=$base.Debt
$octCashRequired=$regionalReserve+$opCashReserve*$base.Revenue
$octBookCapital=$bookDebt+$base.Equity-($base.Cash-$octCashRequired)-$financialAssets
$financeShare=$bookDebt/$octBookCapital
$quarterCashInterest=$base.QuarterInterest
if ($Stage -ge 2) {
    $coupon=(1d*.0455d)+(1d*.0465d)+(2d*.0485d)+(1.5d*.05d)+(2.4d*.0515d)+(2.1d*.057d)
    $treasuryLockInterest=.099526d*.0345d
    $localDebtInterest=.0109d*(.035d+.0074d)
    $quarterCashInterest=($coupon+$treasuryLockInterest+$localDebtInterest)/4d
}
$stubRevenue=$time*$y1.Q1
$stubAcquired=$time*$y1.QuarterAcqAmort
$stubRecurringEBIT=$stubRevenue*.353d-$stubAcquired-$time*$y1.QuarterRestruct
if ($Stage -ge 1) { $stubRecurringEBIT=$time*($y1.Q1-2.1475d) }
$stubEarnings=.80d*($stubRecurringEBIT-$quarterCashInterest*$time)-.007d
$stubTaxDistinction=.20d*.90d*$stubAcquired
$initialCommission=$base.Commissions+.033d*$time-.098d*$time/4d
$initialPPE=$base.PPE+.10d*$time-.22d*$time/4d
$initialIntangible=$base.AcquiredIntangibles-$stubAcquired
$initialNetLease=$base.LeaseAsset-$base.LeaseLiability
$initialWC=($base.AR+.05d)+($base.Inventory+.02d)+($operatingPrepaids+.02d)-
    ($base.AP+.04d)-($base.DeferredRevenue-.04d)
$octWC=$base.AR+$base.Inventory+$operatingPrepaids-$base.AP-$base.DeferredRevenue
$initialOperatingCash=$regionalReserve+$opCashReserve*$y1.Revenue
$stubInvestment=($initialWC-$octWC)+($initialPPE-$base.PPE)+($initialIntangible-$base.AcquiredIntangibles)+
    ($initialCommission-$base.Commissions)+$stubTaxDistinction
$excess=$base.Cash+$stubEarnings-$stubInvestment-$initialOperatingCash+$financialAssets
$initialCapital=$octBookCapital+$stubInvestment+($initialOperatingCash-$octCashRequired)
$initialUnderlyingOther=$initialCapital-
    ($initialWC+$initialPPE+$initialIntangible+$initialCommission+$initialNetLease+$initialOperatingCash+$base.Goodwill)
$pastRecurring=.82d*($base.Eda-.74d)+.85d*$base.Simulation+.43d*($base.IP-.12d)

function Mix([decimal]$start,[decimal]$finish,[decimal]$weight) {
    (1d-$weight)*$start+$weight*$finish
}
function Cohort([object[]]$rates,[int]$period) {
    if ($period -le 6) { Mix $rates[0] $rates[1] (($period-2)/4d) }
    else { Mix $rates[1] $rates[2] (([Math]::Min($period,10)-6)/4d) }
}
function ValFloor([decimal]$x) { if ($x -gt 0d) { $x } else { 0d } }
# Independent discount uses a running divisor. Check 100 due in two periods at 10%.
$test=1d
foreach ($n in 1..2) { $test*=1.10d }
if ($test -ne 1.21d -or [decimal]::Round(121d/$test,12) -ne 100d) { throw 'Discount test failed.' }

$results=foreach ($spec in $caseData) {
    $id=$spec.ID
    $asset=@{ WC=$initialWC; PPE=$initialPPE; IP=$initialIntangible; Comm=$initialCommission
        Lease=$initialNetLease; Cash=$initialOperatingCash; Other=$initialUnderlyingOther }
    $common=$initialCapital-$bookDebt
    $openingDebt=$bookDebt
    $priorCapital=$initialCapital
    $factor=1d
    $sumPV=0d
    $freeze=$null
    $sensitivityAllowance=0d
    $series=foreach($n in 1..$spec.Years) {
        $risk=0d
        switch ($n) {
            {$_ -in @(3,4)} { $risk=-.50d }
            {$_ -in @(5,6)} { $risk=.36d }
            {$_ -in @(13,14)} { $risk=-.32d }
            {$_ -in @(15,16)} { $risk=.24d }
        }
        $fade=[Math]::Max(0d,($n-$spec.Fade)/[decimal]($spec.Years-$spec.Fade))
        $opsFade=($n-1d)/($spec.CostMaturity-1d)
        $mature=$spec.MatureGrowth
        if ($n -eq 1) {
            $added=$time*($spec.EarlyNextQ-$y1.Q1)
            $ratio=1d+$added/$y1.Revenue
            $hardware=$y1.Hardware*$ratio
            $hardwareUnitPrice=$y1.Hardware
            $hardwareUnitIndex=$ratio
            $software=($y1.Eda-$y1.Hardware)*$ratio
            $simulationRecurring=$y1.Simulation*$ratio*.85d
            $simulationOther=$y1.Simulation*$ratio*.15d
            $royalties=$y1.Royalties
            $license=$y1.IP*$ratio-$royalties
        } else {
            $softwareGrowth=$spec.EdaRetention*(1d+$spec.EdaPrice)-1d+
                (Cohort $spec.EdaDemand $n)+(Cohort $spec.EdaAttach $n)+.17d*$risk
            $simulationGrowth=$spec.SimRetention*(1d+$spec.SimPrice)-1d+
                (Cohort $spec.SimNew $n)+(Cohort $spec.SimExpansion $n)-.0075d+.067d*$risk
            $indexGrowth=(Cohort $spec.HardwareVolume $n)+.31d*$risk
            $designRate=(Cohort $spec.IPDesign $n)+.235d*$risk
            $licenseGrowth=(1d+$designRate)*(1d+(Cohort $spec.BlockAttach $n))*(1d+$spec.IPPrice)-1d
            $royaltyGrowth=(Cohort $spec.RoyaltyGrowth $n)+.11d*$risk
            if ($n -ge 6) {
                $taper=$spec.PostRecoveryDemand
                $softwareGrowth-=$taper; $simulationGrowth-=.85d*$taper; $indexGrowth-=.95d*$taper
                $licenseGrowth-=1.15d*$taper; $royaltyGrowth-=.75d*$taper
            }
            if ($id -eq 'D' -and $n -eq 2) {
                $softwareGrowth-=.075d; $indexGrowth-=.032d; $simulationGrowth-=.032d
                $licenseGrowth-=.079d; $royaltyGrowth-=.036d
            }
            if ($id -eq 'C' -and $n -eq 3) { $softwareGrowth-=.020d; $licenseGrowth-=.022d }
            $software*=1d+(Mix $softwareGrowth $mature $fade)
            $hardwareUnitIndex*=1d+(Mix $indexGrowth ($mature-.012d) $fade)
            $hardwareUnitPrice*=1d+(Mix $spec.HardwarePrice .012d $fade)
            $hardware=$hardwareUnitIndex*$hardwareUnitPrice
            $simulationRecurring*=1d+(Mix $simulationGrowth ($mature+.001d) $fade)
            $simulationOther*=1d+(Mix (.62d*$simulationGrowth) ($mature-.002d) $fade)
            $license*=1d+(Mix $licenseGrowth ($mature-.001d) $fade)
            $royalties=$royalties*(1d+(Mix $royaltyGrowth ($mature+.004d) $fade))+$spec.RoyaltyAdds*(1d-$fade)
        }

        $eda=$software+$hardware
        $sim=$simulationRecurring+$simulationOther
        $ip=$license+$royalties
        $sales=$eda+$sim+$ip
        $recurring=.82d*$software+$simulationRecurring+.43d*$license
        $resourceCost=.090d*$software+.50d*$hardware+.132d*$sim+.176d*$license+.065d*$royalties
        $direct=Mix ($resourceCost/$sales) $spec.EndDirect $opsFade
        if ($n -eq 1) { $rd=.229d; $sm=.115d; $admin=.056d }
        else {
            $ratioStep=($n-2d)/($spec.CostMaturity-2d)
            $rd=Mix $spec.EarlyRD $spec.EndRD $ratioStep
            $sm=Mix $spec.EarlySM $spec.EndSM $ratioStep
            $admin=Mix $spec.EarlyGA $spec.EndGA $ratioStep
        }
        $direct-=.015d*$risk
        $rd+=.52d*.016d*$opsFade-.022d*$risk
        $sm+=.31d*.016d*$opsFade-.009d*$risk
        $admin+=.17d*.016d*$opsFade-.008d*$risk
        $sbc=Mix $y1.SBC $spec.EndSBC $opsFade
        $restruct=0d
        if ($n -eq 1) { $restruct=.055d }
        if ($n -eq 2 -and $id -eq 'D') { $restruct=.055d }
        $bookAmort=Mix $runoff[$n-1] $runoff[$n] ($time/4d)
        if ($n -eq 1 -and $Stage -ge 1) {
            $nextQuarterCost=1.500d/$y1.Q1 * $spec.EarlyNextQ
            $guidanceOpCost=6.245d+$time*($nextQuarterCost-1.500d)
            $costScale=($guidanceOpCost/$sales)/($direct+$rd+$sm+$admin)
            $direct*=$costScale; $rd*=$costScale; $sm*=$costScale; $admin*=$costScale
            $nextQuarterSBC=.245d/$y1.Q1 * $spec.EarlyNextQ
            $sbc=(.970d+$time*($nextQuarterSBC-.245d))/$sales
            $restruct=.075d
            $bookAmort=1.545d-$stubAcquired+$time*$runoff[1]/4d
        }
        $bookAmort=[Math]::Min($asset.IP,$bookAmort)
        $depreciation=.275d*$asset.PPE
        $commissionAmort=.58d*$asset.Comm
        $totalAmort=$bookAmort+$depreciation+$commissionAmort
        $capex=.024d*($sales-$hardware)+.113d*$hardware
        if ($id -eq 'B') { $capex+=(.0035d*(1d-$fade)+.002d)*$sales }
        if ($id -eq 'C') { $capex+=.0015d*$sales }
        if ($n -eq 1) { $capex=$sales*$y1.Capex/$y1.Revenue }
        if ($n -eq 2) { $capex+=.004d*$sales }
        $ar=$sales*($base.AR/$base.Revenue-.012d*$risk)
        $inventory=$base.Inventory*(.35d*$sales/$base.Revenue+.65d*$hardware/.74d)
        $prepaid=($operatingPrepaids-.27d*$base.Commissions)*$sales/$base.Revenue+.27d*$base.Commissions
        $ap=$base.AP*$sales/$base.Revenue
        $deferred=($base.DeferredRevenue-.4d)*$recurring/$pastRecurring*(1d+.07d*$risk)
        if ($n -eq 1) { $deferred=($deferred+($base.DeferredRevenue-.4d)*$sales/$base.Revenue)/2d }
        $netLease=$initialNetLease*$sales/$y1.Revenue
        $cashReserve=$regionalReserve+$opCashReserve*$sales
        if ($null -ne $freeze) {
            $capex=$freeze.Capex*$sales
            $totalAmort=$freeze.DA*$sales
            $depreciation=[Math]::Min(($asset.PPE+$capex),[Math]::Max(0d,$totalAmort-$bookAmort-$commissionAmort))
            $ar=$freeze.AR*$sales; $inventory=$freeze.Inventory*$sales; $prepaid=$freeze.Prepaid*$sales
            $ap=$freeze.AP*$sales; $deferred=$freeze.Deferred*$sales
        }
        $margin=1d-$direct-$rd-$sm-$admin-$sbc-($bookAmort+$restruct)/$sales
        if ($null -ne $freeze) { $margin=$freeze.Margin }
        $ebit=$margin*$sales
        $interestRate=Mix ($quarterCashInterest*4d/$bookDebt) $spec.FinRate ([Math]::Min(1d,($n-1d)/5d))
        $interest=$openingDebt*$interestRate
        $taxRate=Mix .196d .215d ([Math]::Min(1d,($n-1d)/4d))
        $bookTax=$taxRate*[Math]::Max(0d,$ebit-$interest)
        $currentTax=$taxRate*[Math]::Max(0d,$ebit-$interest+.90d*$bookAmort)
        $profit=$ebit-$interest-$bookTax
        $workingCapital=$ar+$inventory+$prepaid-$ap-$deferred
        $wcUse=$workingCapital-$asset.WC
        $taxReinvest=$currentTax-$bookTax
        $commissionAdd=.0132d*$recurring
        $otherReinvest=$commissionAdd+($netLease-$asset.Lease)+($cashReserve-$asset.Cash)+$taxReinvest
        $asset.WC=$workingCapital
        $asset.PPE+=$capex-$depreciation
        $asset.IP-=$bookAmort
        $asset.Comm+=$commissionAdd-$commissionAmort
        $asset.Lease=$netLease
        $asset.Cash=$cashReserve
        $asset.Other+=$taxReinvest
        $sensitivityAllowance+=($bookAmort+$depreciation+$commissionAmort)-$totalAmort
        $closingCapital=$base.Goodwill+$asset.WC+$asset.PPE+$asset.IP+$asset.Comm+$asset.Lease+$asset.Cash+$asset.Other+$sensitivityAllowance
        $reinvest=$closingCapital-$priorCapital
        $debtFlow=$financeShare*$reinvest
        if ($NoBorrowing) { $debtFlow=0d }
        $owner=$profit+$totalAmort-$capex-$wcUse-$otherReinvest+$debtFlow
        $closingDebt=$openingDebt+$debtFlow
        $common+=$profit-$owner
        $balanceError=$closingCapital-$closingDebt-$common
        $investmentError=$reinvest-($capex-$totalAmort+$wcUse+$otherReinvest)
        if ([Math]::Abs($balanceError) -gt .000000001d -or [Math]::Abs($investmentError) -gt .000000001d) {
            throw "Failed balance or cash flow $id period $n."
        }
        $factor*=1d+$discount
        $sumPV+=$owner/$factor
        if ($HoldRatios -and $n -eq $spec.Fade) {
            $freeze=@{ Margin=$margin; Capex=$capex/$sales; DA=$totalAmort/$sales; AR=$ar/$sales
                Inventory=$inventory/$sales; Prepaid=$prepaid/$sales; AP=$ap/$sales; Deferred=$deferred/$sales }
        }
        $openingDebt=$closingDebt
        $priorCapital=$closingCapital
        $last=[pscustomobject]@{ Period=$n; Revenue=$sales; EDA=$eda; Sim=$sim; IP=$ip; Margin=$margin
            EBIT=$ebit; Interest=$interest; Tax=$bookTax; CurrentTax=$currentTax; NetIncome=$profit; DandA=$totalAmort
            AcqAmort=$bookAmort; Restruct=$restruct; SBC=$sbc*$sales; COGS=$direct*$sales; RD=$rd*$sales; SM=$sm*$sales; GA=$admin*$sales
            Capex=$capex; WCUse=$wcUse; Other=$otherReinvest; DebtFlow=$debtFlow; OCF=$owner; PV=$owner/$factor
            Capital=$closingCapital; Debt=$closingDebt; Equity=$common; NetInvestment=$reinvest
            BalanceError=$balanceError; TaxRate=$taxRate; InterestRate=$interestRate }
        $last
    }
    $roc=$spec.ROIC
    if ($Stage -ge 4 -and $id -eq 'C') { $roc=.104d }
    $roc=[Math]::Max($roc,$discount)
    $terminalEBIT=(1d+$perpetual)*$last.EBIT
    $terminalTaxable=$terminalEBIT+(1d+$perpetual)*$last.AcqAmort*.90d
    $terminalInterest=$last.InterestRate*$openingDebt
    $nopat=$terminalEBIT-$terminalTaxable*$last.TaxRate
    $terminalNetIncome=$terminalEBIT-$terminalInterest-($terminalTaxable-$terminalInterest)*$last.TaxRate
    $terminalInvestment=$nopat*$perpetual/$roc
    $terminalBorrow=$financeShare*$terminalInvestment
    if ($NoBorrowing) { $terminalBorrow=0d }
    $terminalCF=$terminalNetIncome-$terminalInvestment+$terminalBorrow
    $terminalPV=$terminalCF/($discount-$perpetual)/$factor
    $raw=($sumPV+$terminalPV+$excess)/$shares
    [pscustomobject]@{ ID=$id; Name=$spec.Name; Probability=$spec.Probability; Value=ValFloor $raw; Raw=$raw
        Rows=$series; P5=$series[4].Revenue; P10=$series[9].Revenue; P5Reference=$spec.P5; P10Reference=$spec.P10
        TerminalNOPAT=$nopat; TerminalNI=$terminalNetIncome; TerminalInvest=$terminalInvestment
        TerminalCF=$terminalCF; TerminalPV=$terminalPV; ExplicitPV=$sumPV; R=$roc }
}
$divisor=1d
foreach($i in 1..4) { $divisor*=1d+$discount }
$recovery=(6.2d+.8d-9.5d-1.0d)/$divisor/$shares
$final=@($results)+@([pscustomobject]@{ID='E';Name='Creditor Restructuring';Probability=.01d;Value=ValFloor $recovery;Raw=$recovery})
$probabilities=0d
$total=0d
foreach ($line in $final) { $probabilities+=$line.Probability; $total+=$line.Probability*$line.Value }
if ([Math]::Abs($probabilities-1d) -gt .000000001d) { throw 'Probability validation failed.' }
[pscustomobject]@{ Paths=$final; Weighted=$total; Discount=$discount; Excess=$excess; L=$financeShare
    OpeningCapital=$initialCapital; OpeningDebt=$bookDebt; StubCash=$stubEarnings-$stubInvestment; Shares=$shares }


