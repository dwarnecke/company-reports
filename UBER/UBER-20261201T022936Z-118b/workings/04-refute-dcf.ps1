param(
    [decimal]$IssuedTargetShares = .309639110d,
    [decimal]$OwnedTargetShares = .075911043d,
    [decimal]$TargetOwnership = 0.8713d,
    [decimal]$Refund = 0d,
    [decimal]$ListedRecoveryFraction = .80d
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions; share counts in billions. As of November 30, 2026.
$rate = .0493d + .0441d
$commonShares = 2.041898070d + .011960d
$taxRate = .23d
$taxCash = .10d,.12d,.15d,.17d,.19d,.21d,.225d,.23d,.23d,.23d
$cashMinimum = 2.5d
$cashAndShorts = 10.068d
$collateral0 = 11.372d
$reserves0 = 13.709d
$funded0 = 15.664d + .20d
$minority0 = .388d + .916d
$working0 = 4.427d + 2.758d - 1.479d - 8.631d + .120d - .047d
$assets0 = 1.816d + 1.370d + 10.577d + 3.372d + 1.477d
$deferred0 = 10.118d
$vat0 = 1.900d
$other0 = 5.454d - 1.477d - $vat0 + 1.634d - 2.073d - .548d + .080d
$capital0 = $cashMinimum + $working0 + $collateral0 - $reserves0 + $assets0 + $deferred0 + $vat0 + $other0
$leverage = $funded0 / $capital0
$securityRecoveries = 1.667d*.80d + 2.061d*.65d + 2.297d*.35d + .126d*.50d + .047d*.90d
# Aurora's pledge terminates on settlement. Lime releases are staged under its prospectus.
$auroraFiledFairValue = .870d
$limeHolding = .014859661d
$limeIpoShares = .000800d
$limeFundFairValue = 407958d
$limeFundShares = 14482d
$limeFairValuePerShare = $limeFundFairValue/$limeFundShares
$limeP1Shares = $limeIpoShares + ($limeHolding-$limeIpoShares)/2d
$limeP2Shares = $limeHolding-$limeP1Shares

# Input order is fiscal 2025, nine months 2025, nine months 2026. Source: consolidated
# statements and MD&A, Uber 2025 10-K and September 2026 10-Q.
$reported = [ordered]@{
    Revenue = @(52.017d,37.651d,42.160d); EBIT = @(5.565d,3.791d,5.260d)
    ParentNI = @(10.053d,9.757d,3.169d); DA = @(.747d,.554d,.604d)
    IncomeStatementDA = @(.719d,.534d,.584d); Capex = @(.336d,.261d,.239d)
    SBC = @(1.826d,1.375d,1.614d); CFO = @(10.099d,7.216d,7.852d)
    Acquisitions = @(.815d,.804d,1.555d); PrivateEquity = @(.676d,.286d,.805d)
    RAndD = @(3.402d,2.517d,3.267d); CashTaxes = @(.345d,.274d,.446d)
    Interest = @(.440d,.325d,.387d)
    AR = @(-.466d,-.357d,-.598d); Prepaid = @(-1.028d,-.874d,-1.004d)
    LeaseAsset = @(.177d,.135d,.165d); AP = @(.126d,.232d,.390d)
    Reserve = @(2.660d,2.079d,1.253d); Accrual = @(.967d,.521d,.786d)
    LeaseLiability = @(-.209d,-.161d,-.151d)
}
$ltm = [ordered]@{}
foreach ($name in $reported.Keys) {
    $fiscal, $prior, $current = $reported[$name]
    $ltm[$name] = $fiscal - $prior + $current
}
$ltm.WC = -($ltm.AR + $ltm.Prepaid + $ltm.LeaseAsset + $ltm.AP +
    $ltm.Reserve + $ltm.Accrual + $ltm.LeaseLiability)
$ltm.WCWithoutInsurance = $ltm.WC + $ltm.Reserve
$ltm.CompanyFCF = $ltm.CFO - $ltm.Capex
$ltm.FCFExSBCAndReserves = $ltm.CompanyFCF - $ltm.SBC - $ltm.Reserve

# Reported nine-month bookings and the Model stage's editable forecast inputs.
$q3Ytd = 84.894d,81.994d,4.673d
$q4 = 31.350d,31.080d,1.820d
$q4Take = .2565d,.1935d,1d
$q4Direct = .142d,.093d,.080d
$q4Opex = .014d,.026d,.019d,.0162d
$q4DA = .250d
$q4Capex = .150d
$q4WC = .080d
$q4Investment = .180d
$fyVolume = .13d,.16d,.09d
$fyPrice = .025d,.019d,.02d
$fyTake = .257d,.196d,1d
$fyDirect = .144d,.094d,.080d
$fyOpex = .0145d,.0255d,.0185d,.0155d
$targetOpex = .012d,.023d,.014d,.014d
$ezOpex = .014d,.019d,.009d,.011d
$dollarsPerTargetShare = 41.50d * 1.0894d
$modelTargetShares = .314d
$modelOwned = .245d
$modelOwnership = .8713d
$physicalOptionShares = .022969512d
$ezAnnual = 2.9d
$targetAnnual = 42d*1.08d*1.08d
$targetAcquiredExpenseDA = .005d
$dealFunding = 7.5d
$vendorLoan = 1.30d
$vatPayment = 1.50d
$fundedRate = .04d
$insuranceYield = .035d
$knownQ4Months = 2d

# Reuse only the source file's declared judgment paths. No Model forecast code is executed.
$source = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$syntax = [System.Management.Automation.Language.Parser]::ParseFile($source, [ref]$tokens, [ref]$parseErrors)
if ($parseErrors.Count) { throw 'Unable to read the declared Model assumptions.' }
$declaration = $syntax.Find({
    param($node)
    $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $node.Left.Extent.Text -eq '$scenarios'
}, $false)
if ($null -eq $declaration) { throw 'Missing scenario assumptions.' }
$drivers = & ([scriptblock]::Create($declaration.Right.Extent.Text))

function Sum-Decimal([decimal[]]$Numbers) {
    $sum = 0d
    foreach ($n in $Numbers) { $sum += $n }
    return $sum
}

function Weighted-Sum([decimal[]]$Amounts, [decimal[]]$Weights) {
    $sum = 0d
    for ($row = 0; $row -lt $Amounts.Count; $row++) { $sum += $Amounts[$row] * $Weights[$row] }
    return $sum
}

function Get-ReleaseValue([decimal]$DiscountRate) {
    $p1Factor = 1d+$DiscountRate
    $p2Factor = $p1Factor*$p1Factor
    $aurora = $auroraFiledFairValue*$ListedRecoveryFraction/$p2Factor
    $lime = $ListedRecoveryFraction*$limeFairValuePerShare*($limeP1Shares/$p1Factor+$limeP2Shares/$p2Factor)
    return [pscustomobject]@{ Aurora=$aurora; Lime=$lime; Total=$aurora+$lime }
}

# Table of interpolation weights for P1, P3, P6, P10 anchors.
$weights = @(
    ,(1d,0d,0d,0d)
    ,(.5d,.5d,0d,0d)
    ,(0d,1d,0d,0d)
    ,(0d,(2d/3d),(1d/3d),0d)
    ,(0d,(1d/3d),(2d/3d),0d)
    ,(0d,0d,1d,0d)
    ,(0d,0d,.75d,.25d)
    ,(0d,0d,.50d,.50d)
    ,(0d,0d,.25d,.75d)
    ,(0d,0d,0d,1d)
)

if ((Weighted-Sum @(100d,60d,72d) @(1d,-1d,1d)) -ne 112d -or 1.1d * 1.1d -ne 1.21d) {
    throw 'Known arithmetic check failed.'
}
if ((2d - 1d + .5d) / 1.25d -ne 1.2d) { throw 'Known cash flow discount check failed.' }

$fyBookings = for ($i = 0; $i -lt 3; $i++) {
    ($q3Ytd[$i] + $q4[$i]) * (1d + $fyVolume[$i]) * (1d + $fyPrice[$i])
}
$q4Revenue = Weighted-Sum $q4 $q4Take
$q4EBIT = (Weighted-Sum $q4 $q4Direct) - (Sum-Decimal $q4) * (Sum-Decimal $q4Opex) - $q4DA
$q4Pretax = $q4EBIT + ($collateral0*$insuranceYield - $funded0*$fundedRate)/4d
$q4Common = $q4Pretax*(1d-$taxRate) - .04d
$q4AllowanceUsed = $q4Pretax*($taxRate - $taxCash[0])
$cutoff = $knownQ4Months/3d
$stubCapital = $q4Capex - $q4DA + $q4WC + $q4Investment - $q4AllowanceUsed
$stubCashFlow = ($q4Common - $stubCapital)*$cutoff
$excess = $cashAndShorts - $cashMinimum + $stubCashFlow - .50d + $securityRecoveries
$openingCapital = $capital0 + $stubCapital*$cutoff

# Historic capital equals funded debt, minorities and common equity less treasury assets.
# The September 2025 finance-lease balance is interpolated from the December balances.
$leaseSep25 = .310d + (.222d-.310d)*.75d
$capitalDec24 = 8.347d+1.150d+.310d+22.383d+.093d-(5.893d+1.084d-$cashMinimum)-8.460d-.302d
$capitalDec25 = 10.521d+.222d+27.918d+.165d-(7.105d+.528d-$cashMinimum)-9.178d-.287d
$capitalSep25 = 10.615d+1.150d+$leaseSep25+28.997d+.158d-(8.432d+.654d-$cashMinimum)-10.330d-.315d
$roic2025 = $reported.EBIT[0]*(1d-$taxRate)/(($capitalDec24+$capitalDec25)/2d)
$roicLtm = $ltm.EBIT*(1d-$taxRate)/(($capitalSep25+$capital0)/2d)

function Get-AuditValue {
    param(
        [string]$Key,
        [decimal]$DiscountRate,
        [decimal]$RefundCash,
        [decimal]$IncrementalShares,
        [decimal]$Issued,
        [decimal]$Ownership,
        [switch]$NoDebt,
        [switch]$HoldRatios
    )
    $path = $drivers[$Key]
    $closePrice = $IncrementalShares*$dollarsPerTargetShare - 1.477d + 3.30d + .35d - 1.60d + 2.30d
    $targetNci = $Issued*(1d-$Ownership)*$dollarsPerTargetShare
    $fairReturn = if ($path.R) { $path.R } else { $rate }
    $terminalReturn = if ($path.R) { $path.R } else { $DiscountRate }
    $years = [System.Collections.Generic.List[object]]::new()
    $capital = $openingCapital
    $common = $capital - $funded0 - $minority0
    $nciCapital = $minority0
    $debt = $funded0
    $legacyDebt = $funded0
    $deferred = $deferred0 - $q4AllowanceUsed*$cutoff
    $taxCapacity = 3.5d - $q4AllowanceUsed*$cutoff
    $productive = $assets0 + ($q4Capex-$q4DA+$q4Investment)*$cutoff
    $core = $working0 + $q4WC*$cutoff
    $vat = $vat0
    $vendor = 0d
    $reserve = $reserves0
    $collateral = $collateral0
    $cash = $cashMinimum
    $insuranceBase = 0d
    $lastRevenue = $ltm.Revenue
    $discountFactor = 1d
    $existingEarnings = .15d
    $explicit = 0d
    $runBookings = [decimal[]]$fyBookings.Clone()
    $target = $targetAnnual
    $ez = $ezAnnual

    for ($yr = 1; $yr -le 10; $yr++) {
        $weight = $weights[$yr-1]
        $ratioWeight = $weight
        if ($HoldRatios -and $yr -gt 6) { $ratioWeight = $weights[5] }
        $capRatio = Weighted-Sum $path.Capex $ratioWeight
        $daRatio = Weighted-Sum $path.DA $ratioWeight
        $wcRatio = Weighted-Sum $path.WC $ratioWeight
        $reserveRatio = Weighted-Sum $path.ResRatio $ratioWeight
        $collateralRatio = Weighted-Sum $path.CollRatio $ratioWeight

        $bookingSlices = @()
        if ($yr -eq 1) {
            $bookingSlices += @{ B=$q4; F=(1d/3d); Net=$q4Take; Direct=$q4Direct; Cost=$q4Opex }
            $bookingSlices += @{ B=$fyBookings; F=(11d/12d); Net=$fyTake; Direct=$fyDirect; Cost=$fyOpex }
            $targetBooked = $target/4d
            $ezBooked = $ez*10d/12d
            $insuranceBase = $runBookings[0]+$runBookings[1]+$ez
        } else {
            $quantity = $path.MVol,$path.DVol,$path.FVol
            $price = $path.Fare,$path.Basket,$path.FreightPrice
            for ($i = 0; $i -lt 3; $i++) {
                $runBookings[$i] *= (1d+$quantity[$i][$yr-2])*(1d+(Weighted-Sum $price[$i] $weight))
            }
            $target *= (1d+$path.TargetVol[$yr-2])
            $ez *= (1d+$path.EZVol[$yr-2])
            $targetBooked = $target
            $ezBooked = $ez
            $insuranceBase = $runBookings[0] + $runBookings[1] + $ez
            $segmentTake = @((Weighted-Sum $path.MTake $weight); (Weighted-Sum $path.DTake $weight); 1d)
            $grossTake = @((Weighted-Sum $path.MGross $weight); (Weighted-Sum $path.DGross $weight); (Weighted-Sum $path.FGross $weight))
            $costTake = @((Weighted-Sum $path.Support $weight); (Weighted-Sum $path.Sales $weight); (Weighted-Sum $path.RD $weight); (Weighted-Sum $path.GA $weight))
            $bookingSlices += @{ B=$runBookings; F=1d; Net=$segmentTake; Direct=$grossTake; Cost=$costTake }
        }
        $segment = [decimal[]]@(0d,0d,0d)
        $cost = [decimal[]]@(0d,0d,0d,0d)
        $gross = 0d
        foreach ($slice in $bookingSlices) {
            for ($i = 0; $i -lt 3; $i++) { $segment[$i] += $slice.B[$i]*$slice.Net[$i]*$slice.F }
            $gross += (Weighted-Sum $slice.B $slice.Direct)*$slice.F
            $booked = (Sum-Decimal $slice.B)*$slice.F
            for ($i = 0; $i -lt 4; $i++) { $cost[$i] += $booked*$slice.Cost[$i] }
        }
        $segment[1] += $targetBooked*.28d + $ezBooked*.22d
        $revenue = Sum-Decimal $segment
        $targetGross = $targetBooked*(Weighted-Sum $path.DHGross $weight)
        $gross += $targetGross + $ezBooked*(Weighted-Sum $path.EZGross $weight)
        $saved = Weighted-Sum $path.DHRamp $weight
        for ($i = 0; $i -lt 4; $i++) { $cost[$i] += $targetBooked*$targetOpex[$i] + $ezBooked*$ezOpex[$i] }
        $cost[3] -= $saved
        $targetEbit = $targetGross - $targetBooked*((Sum-Decimal $targetOpex) + $targetAcquiredExpenseDA) + $saved
        $da = $revenue*$daRatio
        $capex = $revenue*$capRatio
        if ($yr -eq 1) {
            $da = $q4DA/3d + (Weighted-Sum $fyBookings $fyTake)*11d/12d*$daRatio +
                ($targetBooked+$ezBooked)*$targetAcquiredExpenseDA
            $capex = ($revenue - $q4Revenue/3d)*$capRatio + $q4Capex/3d
        }
        $ebit = $gross - (Sum-Decimal $cost) - $da
        if ($HoldRatios -and $yr -gt 6) { $ebit = $revenue*$years[5].Margin }
        $yieldOnLegacy = if ($yr -le 2) { $fundedRate } else { $fundedRate+.005d }
        $interest = $legacyDebt*$yieldOnLegacy + ($debt-$legacyDebt)*$path.NewDebtRate
        $investmentIncome = $collateral*$insuranceYield
        $pretax = $ebit - $interest + $investmentIncome
        $taxable = [math]::Max(0d,$pretax)
        $bookTax = $taxable*$taxRate
        $taxShield = [math]::Min($taxCapacity, $bookTax - $taxable*$taxCash[$yr-1])
        $minority = $existingEarnings + [math]::Max(0d,$targetEbit)*(1d-$taxRate)*(1d-$Ownership)
        $income = $pretax - $bookTax - $minority
        $nopat = $ebit*(1d-$taxRate)

        $newCash = $cashMinimum*$revenue/$ltm.Revenue
        $newCore = $core + $wcRatio*($revenue-$lastRevenue) - ($newCash-$cash)
        $newCollateral = $insuranceBase*$collateralRatio
        $newReserve = $insuranceBase*$reserveRatio
        $workCapital = ($newCash+$newCore+$newCollateral-$newReserve) - ($cash+$core+$collateral-$reserve)
        $baseReinvestment = $capex - $da + $workCapital
        $recurring = Weighted-Sum $path.AV $weight
        if ($yr -gt 6) {
            $toward = [decimal]($yr-6)/4d
            $steady = [math]::Max(0d, $path.G/$fairReturn*$nopat - $baseReinvestment)
            $recurring += $toward*($steady-$recurring)
        }
        $deal = 0d
        $newMinorityCapital = 0d
        $vendorCash = 0d
        $vatCash = 0d
        if ($yr -eq 1) {
            $deal = $closePrice
            $newMinorityCapital = $targetNci
            $vendorCash = $vendorLoan
            $vatCash = $vatPayment
        }
        if ($yr -ge 3 -and $yr -le 7) { $vendorCash = -$vendorLoan/5d }
        if ($yr -eq 4) { $vatCash = -$RefundCash }
        $otherInvestment = $recurring + $deal + $vendorCash + $vatCash - $taxShield
        $netInvestment = $baseReinvestment + $otherInvestment
        $netDebt = 0d
        if (!$NoDebt) {
            $scheduledDraws = if ($yr -eq 1) { $dealFunding - $leverage*($deal+$vendorCash) } else { 0d }
            $netDebt = [math]::Max(-$debt, $leverage*$netInvestment + $scheduledDraws)
        }
        $free = $income+$da-$capex-$workCapital-$otherInvestment+$netDebt
        $discountFactor *= 1d+$DiscountRate
        $present = $free/$discountFactor
        $explicit += $present

        $debt += $netDebt
        $legacyDebt = [math]::Min($legacyDebt,$debt)
        # Keep the write-off of the unrecovered asset outside normalized cash flow.
        $vatNoncash = 0d
        if ($yr -eq 1 -and $RefundCash -eq 0d) { $vatNoncash = $vat0+$vatPayment }
        $common += $income-$free-$vatNoncash
        $nciCapital += $newMinorityCapital
        $productive += $capex-$da+$recurring+$deal+$newMinorityCapital
        $deferred -= $taxShield
        $taxCapacity -= $taxShield
        $vat += $vatCash-$vatNoncash
        $vendor += $vendorCash
        $otherAssets = $deferred+$vat+$vendor+$other0
        $balance = $newCash+$newCore+$newCollateral-$newReserve+$productive+$otherAssets
        if ([math]::Abs($balance-$debt-$common-$nciCapital) -gt .0000000001d) { throw "$Key P${yr}: balance sheet failed" }
        if ([math]::Abs($balance-$capital-$netInvestment-$newMinorityCapital+$vatNoncash) -gt .0000000001d) { throw "$Key P${yr}: capital roll-forward failed" }
        $years.Add([pscustomobject]@{
            P=$yr; Revenue=$revenue; Mobility=$segment[0]; Delivery=$segment[1]; Freight=$segment[2]
            Gross=$gross; Support=$cost[0]; Sales=$cost[1]; RD=$cost[2]; GA=$cost[3]; DA=$da; EBIT=$ebit
            Growth=($revenue/$lastRevenue-1d); Margin=$ebit/$revenue; Interest=$interest; CollateralIncome=$investmentIncome
            Tax=$bookTax; CashTax=$bookTax-$taxShield; TaxBenefit=$taxShield; NCI=$minority; NI=$income
            Capex=$capex; WC=$workCapital; Other=$otherInvestment; GrowthSpend=$recurring; NetInvestment=$netInvestment
            Borrow=$netDebt; FCFE=$free; PV=$present; DF=$discountFactor
            Cash=$newCash; CoreWC=$newCore; Collateral=$newCollateral; Reserves=$newReserve; Productive=$productive
            OtherNetAssets=$otherAssets; DTA=$deferred; VAT=$vat; VATNoncash=$vatNoncash; SSW=$vendor
            IC=$balance; Debt=$debt; Common=$common; MinorityCapital=$nciCapital
            CapRate=$capRatio; DARate=$daRatio; WCRate=$wcRatio; ResRate=$reserveRatio; CollRate=$collateralRatio
        })
        $cash,$core,$collateral,$reserve = $newCash,$newCore,$newCollateral,$newReserve
        $lastRevenue,$capital = $revenue,$balance
        $existingEarnings *= 1.03d
    }

    $p10 = $years[9]
    $g = [decimal]$path.G
    $nextEbit = $p10.EBIT*(1d+$g)
    $nextNOPAT = $nextEbit*(1d-$taxRate)
    $int11 = $legacyDebt*($fundedRate+.005d) + ($debt-$legacyDebt)*$path.NewDebtRate
    $pt11 = $nextEbit - $int11 + $p10.Collateral*$insuranceYield
    $ni11 = $pt11 - [math]::Max(0d,$pt11)*$taxRate - $p10.NCI*(1d+$g)
    $inv11 = ($g/$terminalReturn)*$nextNOPAT
    $borrow11 = if ($NoDebt) { 0d } else { $inv11*$leverage }
    $fcfe11 = $ni11-$inv11+$borrow11
    $tv = $fcfe11/($DiscountRate-$g)
    $terminalPV = $tv/$discountFactor
    $raw = ($explicit+$terminalPV+$excess)/$commonShares
    return [pscustomobject]@{
        ID=$Key; Probability=$path.Prob; Raw=$raw; Value=[math]::Max(0d,$raw); Rows=$years
        Explicit=$explicit; Terminal=$tv; PVTerminal=$terminalPV; P11EBIT=$nextEbit; P11NOPAT=$nextNOPAT
        P11NI=$ni11; P11Investment=$inv11; P11Borrow=$borrow11; P11FCFE=$fcfe11
        G=$g; R=$terminalReturn; Reinvestment=$g/$terminalReturn
        GrossIncrementalCost=$IncrementalShares*$dollarsPerTargetShare
        TargetNCI=$targetNci; AllDealCash=$closePrice+$vendorLoan
    }
}

$referenceTender = $modelTargetShares*($modelOwnership-$modelOwned)
$auditTender = $IssuedTargetShares*$TargetOwnership-$OwnedTargetShares
$auditIssued = $IssuedTargetShares
$probabilityTotal = .02d
$openValues = [System.Collections.Generic.List[object]]::new()
$endValues = [System.Collections.Generic.List[object]]::new()
$weighted = 0d
$referenceWeighted = 0d
$refundOnlyWeighted = 0d
$tenderWeighted = 0d
$auroraWeighted = 0d
$baseRelease = Get-ReleaseValue $rate
$downRelease = Get-ReleaseValue ($rate-.01d)
$upRelease = Get-ReleaseValue ($rate+.01d)
$details = [ordered]@{}
$comparisonFile = Get-Content (Join-Path $PSScriptRoot '03-model-results.json') -Raw | ConvertFrom-Json
$fields = 'Revenue','Mobility','Delivery','Freight','Gross','Support','Sales','RD','GA','DA','EBIT','Interest',
    'CollateralIncome','Tax','CashTax','TaxBenefit','NCI','NI','Capex','WC','Other','GrowthSpend','NetInvestment',
    'Borrow','FCFE','PV','Cash','CoreWC','Collateral','Reserves','Productive','OtherNetAssets','DTA','VAT',
    'SSW','IC','Debt','Common','MinorityCapital','CapRate','DARate','WCRate','ResRate','CollRate'
$maxRowDifference = 0d
foreach ($key in $drivers.Keys) {
    $old = Get-AuditValue $key $rate 1.70d $referenceTender $modelTargetShares $modelOwnership
    $refundOnly = Get-AuditValue $key $rate $Refund $referenceTender $modelTargetShares $modelOwnership
    $new = Get-AuditValue $key $rate $Refund $auditTender $auditIssued $TargetOwnership
    $down = Get-AuditValue $key ($rate-.01d) $Refund $auditTender $auditIssued $TargetOwnership
    $up = Get-AuditValue $key ($rate+.01d) $Refund $auditTender $auditIssued $TargetOwnership
    $without = Get-AuditValue $key $rate $Refund $auditTender $auditIssued $TargetOwnership -NoDebt
    $frozen = Get-AuditValue $key $rate $Refund $auditTender $auditIssued $TargetOwnership -HoldRatios
    $reportedRows = $comparisonFile.Schedules.$key.Rows
    for ($j = 0; $j -lt 10; $j++) {
        foreach ($field in $fields) {
            $diff = [math]::Abs($old.Rows[$j].$field - [decimal]($reportedRows[$j].$field))
            $maxRowDifference = [math]::Max($maxRowDifference,$diff)
            if ($diff -gt .00000001d) { throw "$key P$($j+1) recorded field $field differs by $diff" }
        }
    }
    $expected = $comparisonFile.Summary | Where-Object ID -eq $key
    if ([math]::Abs($old.Value-[decimal]$expected.Value) -gt .00000001d) { throw "$key original valuation failed" }
    $terminalFields = @{
        P11NOPAT = 'NOPAT11'; P11NI = 'NI11'; P11Investment = 'Investment11'
        P11Borrow = 'Borrow11'; P11FCFE = 'FCFE11'; Terminal = 'Terminal'
        Explicit = 'PVExplicit'; PVTerminal = 'PVTerminal'
    }
    foreach ($field in $terminalFields.Keys) {
        if ([math]::Abs($old.$field - [decimal]($expected.($terminalFields[$field]))) -gt .00000001d) {
            throw "$key original terminal field $field differs."
        }
    }
    $oldSensitivity = @{
        RateMinus100 = (Get-AuditValue $key ($rate-.01d) 1.70d $referenceTender $modelTargetShares $modelOwnership).Value
        RatePlus100 = (Get-AuditValue $key ($rate+.01d) 1.70d $referenceTender $modelTargetShares $modelOwnership).Value
        NoNewDebt = (Get-AuditValue $key $rate 1.70d $referenceTender $modelTargetShares $modelOwnership -NoDebt).Value
        Freeze = (Get-AuditValue $key $rate 1.70d $referenceTender $modelTargetShares $modelOwnership -HoldRatios).Value
    }
    foreach ($test in $oldSensitivity.Keys) {
        if ([math]::Abs($oldSensitivity[$test] - [decimal]($expected.$test)) -gt .00000001d) {
            throw "$key original sensitivity $test differs."
        }
    }
    $netAurora = [math]::Max(0d,$new.Raw+$baseRelease.Aurora/$commonShares)
    $finalValue = [math]::Max(0d,$new.Raw+$baseRelease.Total/$commonShares)
    $openValues.Add([pscustomobject]@{
        ID=$key; Old=$old.Value; RefundOnly=$refundOnly.Value; TenderCorrected=$new.Value
        WithAurora=$netAurora; Corrected=$finalValue
    })
    $endValues.Add([pscustomobject]@{
        ID=$key; Probability=$new.Probability; Value=$finalValue
        Minus100=[math]::Max(0d,$down.Raw+$downRelease.Total/$commonShares)
        Plus100=[math]::Max(0d,$up.Raw+$upRelease.Total/$commonShares)
        NoDebt=[math]::Max(0d,$without.Raw+$baseRelease.Total/$commonShares)
        Freeze=[math]::Max(0d,$frozen.Raw+$baseRelease.Total/$commonShares)
    })
    $details[$key] = $new
    $probabilityTotal += $new.Probability
    $weighted += $new.Probability*$finalValue
    $referenceWeighted += $old.Probability*$old.Value
    $refundOnlyWeighted += $refundOnly.Probability*$refundOnly.Value
    $tenderWeighted += $new.Probability*$new.Value
    $auroraWeighted += $new.Probability*$netAurora
}
$distressRaw = ((6d + 2d + 3d*6d) - (23d + 3.5d + 2d))/$commonShares
if ($probabilityTotal -ne 1d -or $distressRaw -ge 0d) { throw 'Probability or recovery check failed.' }

[pscustomobject]@{
    Rate=$rate; Shares=$commonShares; SeptemberOperatingCapital=$capital0; SeptemberOtherNetAssets=$other0
    L=$leverage; Excess=$excess; OpeningCapital=$openingCapital; Q4OperatingIncome=$q4EBIT
    Q4Revenue=$q4Revenue; Q4GuideEBITDA=$q4EBIT+$q4DA+.550d; CutoffCash=$stubCashFlow; Q4NetIncome=$q4Common
    Q4GuideEPS=(($q4Pretax-$collateral0*$insuranceYield/4d+.080d+.180d)*(1d-$taxRate)-.040d)/$commonShares
    FY24Capital=$capitalDec24; FY25Capital=$capitalDec25; Sep25Capital=$capitalSep25; FY25ROIC=$roic2025; LTMROIC=$roicLtm
    OldGrossIncrementalCost=$referenceTender*$dollarsPerTargetShare
    GrossIncrementalCost=$auditTender*$dollarsPerTargetShare
    EstimatedNewTenderShares=$auditTender-$physicalOptionShares
    EstimatedCashTender=($auditTender-$physicalOptionShares)*$dollarsPerTargetShare
    AuroraPV=$baseRelease.Aurora; LimeP1Shares=$limeP1Shares; LimeP2Shares=$limeP2Shares
    LimeSnapshotValue=$limeHolding*$limeFairValuePerShare; LimePV=$baseRelease.Lime
    EUnfloored=$distressRaw; OriginalWeighted=$referenceWeighted; RefundWeightedChange=$refundOnlyWeighted-$referenceWeighted
    TenderWeightedChange=$tenderWeighted-$refundOnlyWeighted; AuroraWeightedChange=$auroraWeighted-$tenderWeighted
    LimeWeightedChange=$weighted-$auroraWeighted; CorrectedWeighted=$weighted; MaxOldRowDifference=$maxRowDifference
} | Format-List
[pscustomobject]$ltm | Format-List
$openValues | ForEach-Object {
    '{0} old {1:F6} VAT only {2:F6} plus tender {3:F6} plus Aurora {4:F6} plus Lime {5:F6}' -f
        $_.ID,$_.Old,$_.RefundOnly,$_.TenderCorrected,$_.WithAurora,$_.Corrected
}
$endValues | ForEach-Object {
    '{0} probability {1:F2} value {2:F6} rates {3:F6}/{4:F6} no debt {5:F6} freeze {6:F6}' -f
        $_.ID,$_.Probability,$_.Value,$_.Minus100,$_.Plus100,$_.NoDebt,$_.Freeze
}
foreach ($valuation in $details.Values) {
    $valuation | Select-Object ID,Explicit,PVTerminal,P11NOPAT,P11NI,P11Investment,P11Borrow,P11FCFE,Terminal,G,R,Reinvestment,GrossIncrementalCost,TargetNCI,AllDealCash | Format-List
    $initial = $valuation.Rows[0]
    $six = $valuation.Rows[5]
    $end = $valuation.Rows[9]
    '{0} P1 revenue M/D/F {1:F3}/{2:F3}/{3:F3}, interest {4:F3}, P1 WC {5:F3}' -f
        $valuation.ID,$initial.Mobility,$initial.Delivery,$initial.Freight,$initial.Interest,$initial.WC
    '{0} incremental EBIT for P1 to P6 {1:P2}, P6 to P10 {2:P2}, P10 growth {3:P2}, P6 margin {4:P2}' -f
        $valuation.ID,(($six.EBIT-$initial.EBIT)/($six.Revenue-$initial.Revenue)),
        (($end.EBIT-$six.EBIT)/($end.Revenue-$six.Revenue)),$end.Growth,$six.Margin
    $groups = @(
        ,('P','Revenue','EBIT','Margin','NI','Capex','DA','WC','Other')
        ,('P','NetInvestment','Borrow','FCFE','PV','IC','Debt','Common','MinorityCapital')
    )
    foreach ($group in $groups) {
        $valuation.Rows | ForEach-Object {
            $display = [ordered]@{}
            foreach ($field in $group) { $display[$field] = [decimal]::Round($_.$field,4) }
            [pscustomobject]$display
        } | Format-Table -Property $group -AutoSize | Out-String -Width 220
    }
}
