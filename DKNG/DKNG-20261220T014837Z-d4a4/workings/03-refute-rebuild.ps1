$ErrorActionPreference = 'Stop'
# Historical facts and prior driver assumptions only. No prior calculations or outputs are executed.
. (Join-Path $PSScriptRoot '03-refute-inputs.ps1')

$continuationYears = 600
$priorPrinted = [ordered]@{ S=21.69; C=24.36; E=32.00; D=10.30; T=3.66; M=21.62; R=0.00 }
$rate = $treasury + $equityPremium
$debtFace = $financial.Term1 + $financial.Term2 + $financial.Convert
$capitalShare = $debtFace / ($debtFace + $financial.BookEquity)
$regularTax = $tax.Federal + $tax.StateNet
$elapsed = $cutoff.ElapsedDays / $cutoff.FY26QuarterDays
$stub = 1 - $elapsed
$existingCoupon = $financial.Term1*$financial.Term1Spot + $financial.Term2*$financial.Term2Spot
$commitmentFee = $financial.RevolverCommitment*$financial.RevolverFeeRate
$quarterSales = $fiscal26.Revenue - $financial['9MRevenue']
$quarterAdjusted = $fiscal26.AdjEBITDA - $financial['9MAdjEBITDA']
$quarterCashChange = $quarterAdjusted - (($existingCoupon + $commitmentFee)/4 +
    $fiscal26.Q4CashTax + $fiscal26.Q4VendorAndPlayerCashUse + $fiscal26.Q4Capex + $fiscal26.Q4RSUWithholding)
$minimumOpening = $fiscal26.Revenue*$cutoff.MinimumCashRate
$nonOperating = ($financial.Cash + $elapsed*$quarterCashChange - $minimumOpening) +
    ($financial.Affiliate - $cutoff.AffiliateUnfunded) + $optionCount*$optionStrike -
    ($financial.EarnoutCurrent + $financial.EarnoutLong + $financial.LegacyIncomeTax + $financial.DFSReserve)
$userGap = $financial.UserClaims - $financial.UserCash
$otherPayables = $financial.OtherCurrent + $financial.OtherLong - $financial.EarnoutCurrent -
    $financial.EarnoutLong - $financial.CurrentTerm - $financial.DFSReserve
$beginWC = $minimumOpening + $financial.Restricted + $financial.AR + $financial.Prepaid +
    $elapsed*$cutoff.OtherOperatingWCMove - $financial.AP - $userGap - $otherPayables
$beginLongAssets = $financial.PPE + $financial.Intangibles + $financial.Goodwill + $financial.Deposits +
    $elapsed*($fiscal26.Q4Capex + 5 - $fiscal26.Q4DA)
$beginLease = $financial.LeaseCurrent + $financial.LeaseLong
$beginEquity = $beginWC + $beginLongAssets + $financial.ROU - $beginLease - $debtFace
$volumeKnots = @(1,3,5,7,9,10)
$rateKnots = @(1,5,10)
$marketingKnots = @(1,3,5,10)
$costFields = @('Gaming','Delivery','Acquisition','Product','Corporate','SBC','DA')
$maturityByPeriod = @{
    2 = @{Name='Convert'; End=[datetime]'2028-03-15'}
    6 = @{Name='Term1'; End=[datetime]'2032-03-04'}
    7 = @{Name='Term2'; End=[datetime]'2033-08-25'}
}

function Read-Knot {
    param([double[]]$InputValues, [int[]]$Knots, [int]$Year)
    $right = 0
    while ($Knots[$right] -lt $Year) { $right++ }
    if ($Knots[$right] -eq $Year) { return $InputValues[$right] }
    $left = $right - 1
    $width = $Knots[$right] - $Knots[$left]
    return ($InputValues[$left]*($Knots[$right]-$Year) + $InputValues[$right]*($Year-$Knots[$left]))/$width
}

function Read-Nonnegative {
    param([double]$Value, [switch]$FullPrecision)
    if ($FullPrecision -or [math]::Abs($Value) -gt [int]::MaxValue) {
        return [math]::Max(0.0,$Value)
    }
    return [math]::Max(0,$Value)
}

function Read-Economics {
    param([string]$ID, [hashtable]$Driver, [switch]$FullPrecision)
    $quarterLine = @{
        Sports=$fiscal26.Q4Sports; Casino=$fiscal26.Q4Casino; Events=$fiscal26.Q4Pred
        Other=$quarterSales-$fiscal26.Q4Sports-$fiscal26.Q4Casino-$fiscal26.Q4Pred
        Gaming=690; Delivery=420; Product=95; Corporate=95; SBC=$fiscal26.Q4SBC; DA=$fiscal26.Q4DA
        Capex=$fiscal26.Q4Capex; Access=5
    }
    $quarterLine.Acquisition = $quarterSales - ($quarterAdjusted - $fiscal26.Q4AdjEBITDAAddbacks) -
        ($quarterLine.Gaming + $quarterLine.Delivery + $quarterLine.Product + $quarterLine.Corporate)
    $year27Fraction = 1 - $cutoff.FY27TailPct

    foreach ($year in 1..10) {
        $at = ($year-1)/9
        $demand = $operations.Demand[$year-1]
        $newFraction = Read-Knot @(.015,.035,.01) $rateKnots $year
        $newCasino = $newFraction
        if ($ID -eq 'C') { $newCasino = Read-Knot @(.015,.24,.045) $rateKnots $year }
        $handle = 1000*(Read-Knot $Driver.Handle $volumeKnots $year)*($newFraction+(1-$newFraction)*$demand)
        $casinoGross = 1000*(Read-Knot $Driver.Casino $volumeKnots $year)*($newCasino+(1-$newCasino)*$demand)
        $contracts = 1000*(Read-Knot $Driver.Volume $volumeKnots $year)*$demand
        $grossSports = $handle*(Read-Knot $Driver.Hold $rateKnots $year)
        $promoOverlay = $operations.PromoCycle[$year-1]
        $sportsRevenue = $grossSports*(1-(Read-Knot $Driver.SportPromo $rateKnots $year)-$promoOverlay)
        $casinoRevenue = $casinoGross*(1-(Read-Knot $Driver.CasinoPromo $rateKnots $year)-$promoOverlay)
        $feesPerContract = (Read-Knot $Driver.ExFee $rateKnots $year) +
            (Read-Knot $Driver.BrokerFee $rateKnots $year) + (Read-Knot $Driver.Maker $rateKnots $year)
        $eventRevenue = $contracts*$feesPerContract*(1-(Read-Knot $Driver.PredPromo $rateKnots $year))
        $customerYield = ($sportsRevenue+$casinoRevenue+$eventRevenue)*$operations.UserCashRate*$operations.PlayerCashYield
        $otherRevenue = 1000*(Read-Knot $Driver.Other $rateKnots $year)*(.4+.6*$demand) + $customerYield
        $core = $sportsRevenue + $casinoRevenue + $otherRevenue
        $grossSales = $core + $eventRevenue
        $deliverySport = (1-$at)*$operations.SportsDirectStart + $at*$operations.SportsDirectEnd
        $deliveryCasino = (1-$at)*$operations.CasinoDirectStart + $at*$operations.CasinoDirectEnd
        $exchangeTechnology = if ($FullPrecision) { [math]::Max(28.0,.054*$eventRevenue) } else { [math]::Max(28,.054*$eventRevenue) }
        $line = [ordered]@{
            Sports=$sportsRevenue; Casino=$casinoRevenue; Events=$eventRevenue; Other=$otherRevenue
            Gaming=$grossSports*(Read-Knot $Driver.SportTax $rateKnots $year)+$casinoGross*(Read-Knot $Driver.CasinoTax $rateKnots $year)
            Delivery=$deliverySport*$sportsRevenue+$deliveryCasino*$casinoRevenue+$operations.OtherDirect*$otherRevenue+
                $contracts*$operations.PredictionClearingPerContract+$eventRevenue*$operations.PredictionCashCostRate
            Acquisition=$core*((Read-Knot $Driver.CoreMarketing $rateKnots $year)+$operations.CostCycle[$year-1])+
                (Read-Knot $Driver.PredSpend $marketingKnots $year)
            Product=$core*((1-$at)*$operations.CoreTechStart+$at*$operations.CoreTechEnd)+$exchangeTechnology
            Corporate=$grossSales*((1-$at)*$operations.CorporateStart+$at*$operations.CorporateEnd)
            SBC=$grossSales*((1-$at)*$operations.RecurringSBCStart+$at*$operations.RecurringSBCEnd)
            DA=$grossSales*$operations.MaintenanceDA+$operations.AcquisitionDA[$year-1]
            Capex=$grossSales*($operations.PropertyCapexRate+(Read-Knot $Driver.Software $rateKnots $year))
            Access=$grossSales*(Read-Knot $Driver.OtherCapital $rateKnots $year)
        }
        $fiscalSales = 0.0
        $fiscalAdjusted = 0.0
        if ($year -eq 1) {
            $fiscalSales = $grossSales
            $fiscalAdjusted = $fiscalSales - ($line.Gaming+$line.Delivery+$line.Acquisition+$line.Product+$line.Corporate)
            foreach ($item in @($line.Keys)) {
                $line[$item] = $line[$item]*$year27Fraction + $quarterLine[$item]*$stub
            }
        }
        $sales = $line.Sports+$line.Casino+$line.Events+$line.Other
        $netOperatingCash = $sales*$cutoff.MinimumCashRate
        $reserved = $sales*$operations.UserCashRate
        $workingAssets = $netOperatingCash+$operations.FixedRestricted+$reserved+$sales*($operations.ARRate+$operations.PrepaidRate)
        $workingLiabilities = $reserved+$userGap+$otherPayables+
            $sales*((1-$at)*$operations.APRateStart+$at*$operations.APRateEnd)
        $line['ID'] = $ID
        $line['Year'] = $year
        $line['Revenue'] = $sales
        $line['EBIT'] = $sales - (($costFields | ForEach-Object { $line[$_] }) | Measure-Object -Sum).Sum
        $line['Margin'] = $line.EBIT/$sales
        $line['WCAssets'] = $workingAssets
        $line['WCLiabilities'] = $workingLiabilities
        $line['Collateral'] = $contracts*$operations.PredictionCollateralPerBillion/1000
        $line['FiscalSales'] = $fiscalSales
        $line['FiscalAdjusted'] = $fiscalAdjusted
        [pscustomobject]$line
    }
}

function Read-Tax {
    param([hashtable]$Carry, [int]$Period, [double]$Earnings, [double]$DA, [double]$Interest, [double]$Sales,
        [switch]$FullPrecision)
    if ($Sales -gt 100000000.0) { $FullPrecision = $true }
    $calendar = $valuationDate.Year+$Period
    if ($Period -ge 6) { $Carry.Legacy = Read-Nonnegative ($Carry.Legacy-$tax.AnnualLegacyExpiry) -FullPrecision:$FullPrecision }
    if ($calendar -gt $tax.StateExpirationYear) { $Carry.State=0.0 }
    if ($calendar -gt $tax.StateCreditExpirationYear) { $Carry.StateCredit=0.0 }
    if ($calendar -gt $tax.FederalCreditExpirationYear) { $Carry.FedCredit=0.0 }
    $availableInterest = $Carry.Interest+$Interest
    $interestCapacity = Read-Nonnegative ($tax.InterestATILimit*($Earnings+$DA)) -FullPrecision:$FullPrecision
    $deduction = [math]::Min($availableInterest,$interestCapacity)
    $Carry.Interest = $availableInterest-$deduction
    $profit = $Earnings-$deduction
    if ($profit -lt 0) {
        $Carry.Fed -= $profit
        $Carry.State -= $profit
    }
    $profit = Read-Nonnegative $profit -FullPrecision:$FullPrecision
    $useLegacy = [math]::Min($Carry.Legacy,$profit)
    $useFed = [math]::Min($Carry.Fed,($profit-$useLegacy)*$tax.FederalCap)
    $useState = [math]::Min($Carry.State,$profit*$tax.StateCap)
    $Carry.Legacy -= $useLegacy
    $Carry.Fed -= $useFed
    $Carry.State -= $useState
    $usTax = $tax.Federal*($profit-$useLegacy-$useFed)
    $stateTax = $tax.StateNet*($profit-$useState)
    $creditUS = [math]::Min($Carry.FedCredit,$tax.CreditUseCap*$usTax)
    $creditLocal = [math]::Min($Carry.StateCredit,$tax.CreditUseCap*$stateTax)
    $Carry.FedCredit -= $creditUS
    $Carry.StateCredit -= $creditLocal
    return [math]::Max($usTax+$stateTax-$creditUS-$creditLocal,$tax.ForeignAndStateCashFloor*$Sales/$fiscal26.Revenue)
}

function Read-CaseValue {
    param([hashtable]$Driver, [object[]]$Economics, [double]$Discount,
        [switch]$NoNewDebt, [switch]$Peak, [switch]$FullPrecision)
    $share = if ($NoNewDebt) { 0.0 } else { $capitalShare }
    $best = $Economics | Sort-Object @{ Expression='Margin'; Descending=$true },Year | Select-Object -First 1
    $loans = [ordered]@{ Replaced=0.0; Term2=$financial.Term2; Term1=$financial.Term1; Convert=$financial.Convert }
    $rates = @{ Replaced=$Driver.Refi; Term1=$financial.Term1Spot; Term2=$financial.Term2Spot; Convert=0.0 }
    $pool = @{
        Legacy=$tax.FederalLegacy; Fed=$tax.FederalNew; State=$tax.StateOpening
        FedCredit=$tax.FederalCredit; StateCredit=$tax.StateCredit; Interest=0.0
    }
    $working = $beginWC
    $fixed = $beginLongAssets
    $equity = $beginEquity
    $collateral = 0.0
    $annualPresentValue = 0.0
    $annual = foreach ($item in $Economics) {
        $j = $item.Year
        $row = $item.PSObject.Copy()
        if ($Peak -and $j -ge $best.Year) {
            $multiple = $row.Revenue/$best.Revenue
            foreach ($field in ($costFields+@('EBIT','Capex','Access','WCAssets','WCLiabilities','Collateral'))) {
                $row.$field = $best.$field*$multiple
            }
            $row.Margin = $best.Margin
        }
        $prevFace = ($loans.Values | Measure-Object -Sum).Sum
        $investmentWC = $row.WCAssets-$row.WCLiabilities-$working
        $working += $investmentWC
        $otherCapital = $row.Access+$row.Collateral-$collateral
        $collateral = $row.Collateral
        $investment = $row.Capex-$row.DA+$investmentWC+$otherCapital
        $fixed += $row.Capex-$row.DA+$otherCapital

        $interest = $commitmentFee
        foreach ($facility in $rates.Keys) { $interest += $loans[$facility]*$rates[$facility] }
        if ($maturityByPeriod.ContainsKey($j)) {
            $renewal = $maturityByPeriod[$j]
            $yearEnd = $valuationDate.AddYears($j)
            $partYear = ($yearEnd-$renewal.End).Days/($yearEnd-$valuationDate.AddYears($j-1)).Days
            $principal = $loans[$renewal.Name]
            $interest += $principal*(($rates.Replaced-$rates[$renewal.Name])*$partYear+$operations.CashRefiFeeRate)
            $loans.Replaced += $principal
            $loans[$renewal.Name] = 0.0
        }
        $borrow = [math]::Max(-$prevFace,$share*$investment)
        if ($borrow -ge 0) {
            $loans.Replaced += $borrow
        } else {
            $toRepay = -$borrow
            foreach ($facility in @($loans.Keys)) {
                $pay = [math]::Min($loans[$facility],$toRepay)
                $loans[$facility] -= $pay
                $toRepay -= $pay
            }
        }
        $endFace = ($loans.Values | Measure-Object -Sum).Sum
        $cashTax = Read-Tax $pool $j $row.EBIT $row.DA $interest $row.Revenue -FullPrecision:$FullPrecision
        $net = $row.EBIT-$interest-$cashTax
        $equityCF = $net-$investment+$borrow
        $equity += $net-$equityCF
        $presentValue = $equityCF/[math]::Pow(1+$Discount,$j)
        $annualPresentValue += $presentValue
        $leaseROU = $financial.ROU*[math]::Pow(1+$operations.LeaseAnnualGrowth,$j)
        $leaseLiab = $beginLease+$leaseROU-$financial.ROU
        $balanceAssets = $row.WCAssets+$fixed+$leaseROU
        $balanceLiabilities = $row.WCLiabilities+$leaseLiab
        if ([math]::Abs($balanceAssets-$balanceLiabilities-$endFace-$equity) -gt .000001) {
            throw "Unbalanced independent schedule for $($row.ID) year $j"
        }
        foreach ($calculation in @{
            Interest=$interest; CashTax=$cashTax; NetIncome=$net; WCInvestment=$investmentWC; OtherCapital=$otherCapital
            NetInvestment=$investment; NetBorrowing=$borrow; ClosingDebt=$endFace; OperatingAssets=$balanceAssets
            OperatingLiabilities=$balanceLiabilities; OperatingEquity=$equity; OwnerCF=$equityCF; PV=$presentValue
        }.GetEnumerator()) { $row | Add-Member -NotePropertyName $calculation.Key -NotePropertyValue $calculation.Value }
        $row
    }
    $end = $annual[-1]
    $growth = $terminalGrowth
    $nextSales = $end.Revenue*(1+$growth)
    $nextOpProfit = $end.EBIT*(1+$growth)
    $nextDA = $end.DA*(1+$growth)
    $nextNopat = $nextOpProfit*(1-$regularTax)
    $nextInvestment = $growth/$Discount*$nextNopat
    $nextBorrow = $share*$nextInvestment
    $nextFee = $commitmentFee*(1+$growth)
    $firstInterest = $end.ClosingDebt*$Driver.TerminalDebtCost+$nextFee

    # Replicate the supplied model's terminal assumption for the audit control.
    $oldPool = $pool.Clone()
    $constantMarginTax = ($nextOpProfit-$firstInterest)*$regularTax
    $oldShieldPV = 0.0
    foreach ($k in 1..$tax.FiniteShieldMaxYears) {
        if (($oldPool.Values | Measure-Object -Sum).Sum -le .000001) { break }
        $factor = [math]::Pow(1+$growth,$k-1)
        $stateCashTax = Read-Tax $oldPool (10+$k) ($nextOpProfit*$factor) ($nextDA*$factor) ($firstInterest*$factor) ($nextSales*$factor) -FullPrecision:$FullPrecision
        $oldShieldPV += ($constantMarginTax*$factor-$stateCashTax)/[math]::Pow(1+$Discount,$k)
    }
    $priorTerminalValue = ($nextOpProfit-$firstInterest-$constantMarginTax-$nextInvestment+$nextBorrow)/($Discount-$growth) + $oldShieldPV

    # Corrected continuation maintains the given g, R and L. Coupons come from each
    # year's actual opening debt, including the borrowing already credited to equity.
    $terminalDebt = $end.ClosingDebt
    $actualDiscountedInterest = 0.0
    $cashTaxPV = 0.0
    $flowPV = 0.0
    $firstTaxCash = 0.0
    $firstOwnerCash = 0.0
    foreach ($k in 1..$continuationYears) {
        $factor = [math]::Pow(1+$growth,$k-1)
        $divisor = [math]::Pow(1+$Discount,$k)
        $realInterest = $terminalDebt*$Driver.TerminalDebtCost + $nextFee*$factor
        $realTax = Read-Tax $pool (10+$k) ($nextOpProfit*$factor) ($nextDA*$factor) $realInterest ($nextSales*$factor) -FullPrecision:$FullPrecision
        $realOwnerCF = ($nextOpProfit-$nextInvestment+$nextBorrow)*$factor-$realInterest-$realTax
        $terminalDebt += $nextBorrow*$factor
        $actualDiscountedInterest += $realInterest/$divisor
        $cashTaxPV += $realTax/$divisor
        $flowPV += $realOwnerCF/$divisor
        if ($k -eq 1) {
            $firstTaxCash = $realTax
            $firstOwnerCash = $realOwnerCF
        }
    }
    $interestClosedForm = ($firstInterest+$Driver.TerminalDebtCost*($nextBorrow-$growth*$end.ClosingDebt)/$Discount)/($Discount-$growth)
    if ([math]::Abs($interestClosedForm-$actualDiscountedInterest) -gt .00001) { throw "Terminal interest identity failed for $($end.ID)" }
    $normalizedInterest = $actualDiscountedInterest*($Discount-$growth)
    $normalizedTax = $cashTaxPV*($Discount-$growth)
    $normalizedIncome = $nextOpProfit-$normalizedInterest-$normalizedTax
    $normalizedOwnerCF = $normalizedIncome-$nextInvestment+$nextBorrow
    $closedFlow = $normalizedOwnerCF/($Discount-$growth)
    if ([math]::Abs($flowPV-$closedFlow) -gt .00001) {
        throw "Terminal FCFE identity failed for $($end.ID) at $Discount (series $flowPV, closed $closedFlow, EBIT $nextOpProfit, net investment $nextInvestment, borrowing $nextBorrow)"
    }
    $explicitFactor = [math]::Pow(1+$Discount,10)
    $control = (Read-Nonnegative ($annualPresentValue+$priorTerminalValue/$explicitFactor+$nonOperating) -FullPrecision:$FullPrecision)/$shares
    $price = (Read-Nonnegative ($annualPresentValue+$flowPV/$explicitFactor+$nonOperating) -FullPrecision:$FullPrecision)/$shares
    [pscustomobject][ordered]@{
        ID=$end.ID; Annual=$annual; PeakPeriod=$best.Year; Discount=$Discount; P1Sales=$annual[0].Revenue
        P1Income=$annual[0].NetIncome; P2Income=$annual[1].NetIncome; P2Sales=$annual[1].Revenue
        P5Sales=$annual[4].Revenue; P10Sales=$end.Revenue; Fiscal27Sales=$annual[0].FiscalSales
        Fiscal27Adjusted=$annual[0].FiscalAdjusted; TerminalSales=$nextSales; TerminalEBIT=$nextOpProfit
        TerminalNOPAT=$nextNopat; TerminalInvestment=$nextInvestment; TerminalBorrow=$nextBorrow
        OpeningDebt=$end.ClosingDebt; FirstInterest=$firstInterest; FirstTaxCash=$firstTaxCash; FirstOwnerCash=$firstOwnerCash
        NormalizedInterest=$normalizedInterest; NormalizedTax=$normalizedTax; NormalizedIncome=$normalizedIncome
        NormalizedOwnerCF=$normalizedOwnerCF; TerminalValue=$flowPV; PVExplicit=$annualPresentValue
        PVTerminal=$flowPV/$explicitFactor; Excess=$nonOperating; PriorTerminalValue=$priorTerminalValue
        Control=$control; Corrected=$price
    }
}

$annualAll = @()
$terminalAll = @()
$results = @(
    foreach ($id in $cases.Keys) {
        $case = $cases[$id]
        $priorDrivers = @(Read-Economics $id $case)
        $audit = Read-CaseValue $case $priorDrivers $rate
        $drivers = @(Read-Economics $id $case -FullPrecision)
        $value = Read-CaseValue $case $drivers $rate -FullPrecision
        $lower = Read-CaseValue $case $drivers ($rate-.01) -FullPrecision
        $higher = Read-CaseValue $case $drivers ($rate+.01) -FullPrecision
        $noBorrow = Read-CaseValue $case $drivers $rate -NoNewDebt -FullPrecision
        $peak = Read-CaseValue $case $drivers $rate -Peak -FullPrecision
        $annualAll += $value.Annual
        $terminalAll += ($value | Select-Object * -ExcludeProperty Annual)
        [pscustomobject][ordered]@{
            ID=$id; Name=$case.Name; P=$case.P; PriorPrinted=$priorPrinted[$id]; Control=$audit.Control
            AfterFunding=$audit.Corrected
            Corrected=$value.Corrected; Printed=[math]::Round($value.Corrected,2)
            DeltaWeighted=$case.P*($value.Corrected-$audit.Control)
            FundingWeighted=$case.P*($audit.Corrected-$audit.Control)
            PrecisionWeighted=$case.P*($value.Corrected-$audit.Corrected); Minus100=$lower.Corrected
            Plus100=$higher.Corrected; NoNew=$noBorrow.Corrected; Peak=$peak.Corrected
            Research5=$case.Research5; Research10=$case.Research10
            P1Sales=$value.P1Sales; P1Income=$value.P1Income; P2Sales=$value.P2Sales; P2Income=$value.P2Income
            P5Sales=$value.P5Sales; P10Sales=$value.P10Sales
            Fiscal27Sales=$value.Fiscal27Sales; Fiscal27Adjusted=$value.Fiscal27Adjusted
        }
    }
)
$realization = $distress.UnrestrictedCash+$distress.VentureRecovery+
    $distress.AppraisedMultiple*$distress.TransferableEBITDA
$balanceAfterClaims = $realization-($debtFace+$distress.PriorityCost+$distress.OtherResidualClaims+$distress.NetRevolverDraw)
$unfloored = $balanceAfterClaims/[math]::Pow(1+$rate,$distress.DatePeriod)/$shares
$recoveryValue = [math]::Max(0.0,$unfloored)
$results += [pscustomobject][ordered]@{
    ID='R'; Name='Debt Restructuring'; P=.02; PriorPrinted=$priorPrinted.R; Control=$recoveryValue
    Corrected=$recoveryValue; Printed=[math]::Round($recoveryValue,2); AfterFunding=$recoveryValue
    DeltaWeighted=0; FundingWeighted=0; PrecisionWeighted=0
    Minus100=0; Plus100=0; NoNew=0; Peak=0
    Research5=$null; Research10=$null; P1Sales=0; P1Income=0; P2Sales=0; P2Income=0
    P5Sales=$null; P10Sales=$null; Fiscal27Sales=$null; Fiscal27Adjusted=$null
}
foreach ($row in $results) {
    if ([math]::Abs($row.Control-$row.PriorPrinted) -gt .005001) { throw "Audit control did not reproduce reported value for $($row.ID)" }
}
$probability = ($results.P | Measure-Object -Sum).Sum
if ([math]::Abs(1-$probability) -gt .00000001 -or $annualAll.Count -ne 60) { throw 'Incomplete cohort or annual schedule' }
$priorValue = ($results | ForEach-Object { $_.Control*$_.P } | Measure-Object -Sum).Sum
$correctedValue = ($results | ForEach-Object { $_.Corrected*$_.P } | Measure-Object -Sum).Sum
$printedValue = ($results | ForEach-Object { [decimal]$_.Printed*[decimal]$_.P } | Measure-Object -Sum).Sum
$delta = ($results.DeltaWeighted | Measure-Object -Sum).Sum
if ([math]::Round($correctedValue,2) -ne [math]::Round($printedValue,2) -or
    [math]::Abs(($correctedValue-$priorValue)-$delta) -gt .00000001) { throw 'Value and change log disagree' }
$results | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$terminalAll | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
$annualAll | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv')
$jsonRows = foreach ($row in $results) {
    [string]::Format([cultureinfo]::InvariantCulture,'  {{ "name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00} }}',$row.Name,$row.P,$row.Printed)
}
$jsonText = '['+[environment]::NewLine+($jsonRows -join (','+[environment]::NewLine))+[environment]::NewLine+']'
$checked = ConvertFrom-Json -InputObject $jsonText
if ($checked.Count -ne $results.Count) { throw 'JSON outcome count differs' }
$checkValue = ($checked | ForEach-Object { [decimal]$_.probability*[decimal]$_.fair_value } | Measure-Object -Sum).Sum
if ([math]::Round($checkValue,2) -ne [math]::Round($printedValue,2)) { throw 'JSON fair value differs' }
$jsonText | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')

$results | Format-Table ID,P,PriorPrinted,Control,Corrected,DeltaWeighted,Minus100,Plus100,NoNew,Peak -AutoSize | Out-String -Width 240
"Held constant: r=$rate, L=$capitalShare, excess=$nonOperating, shares=$shares"
"Prior weighted=$priorValue; corrected full precision=$correctedValue; printed-table weighted=$printedValue; probabilities=$probability; distress unfloored/share=$unfloored"
$jsonText
