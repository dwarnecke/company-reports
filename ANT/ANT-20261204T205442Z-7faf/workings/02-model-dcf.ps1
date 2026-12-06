param([switch]$Export, [switch]$Rank, [switch]$UseInitialInputs)
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$cfg.SepOperatingPayables = [decimal]5.313 # Remove finance lease, donation, accrued tax/legal and capex balances.
$owedAtCutoff = [decimal]1.804 # Sep legal and tax accruals plus capex payable; fixed prior claims.
function Get-Greater([decimal]$a, [decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Get-Smaller([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Get-Curve([decimal]$first, [decimal]$last, [decimal]$weight) {
    $first + ($last - $first) * $weight
}
function Get-Sales([decimal]$jobs, [decimal]$yield, [decimal]$channel, [decimal]$seats, [decimal]$seatYield) {
    $direct = $jobs * (1 - $channel) * $yield
    $partner = $jobs * $channel * $yield * (1 - $cfg.DiscountPartner)
    $seat = $seats * $seatYield
    [pscustomobject]@{Direct=$direct; Partner=$partner; Seat=$seat; Total=$direct+$partner+$seat}
}
function Get-Discount([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($i=0; $i -lt $years; $i++) { $factor *= 1 + $rate }
    $factor
}
function Get-Book($w, [decimal]$ppe, [decimal]$other, [decimal]$lease, [decimal]$debt) {
    $assets = $cfg.MinimumCash + $w.AR + $w.Prepay + $ppe + $other + $lease + [decimal]0.029
    $operatingLiab = $w.AP + $w.Def + $lease
    $invested = $assets - $operatingLiab
    [pscustomobject]@{ Assets=$assets; OpLiab=$operatingLiab; IC=$invested; Debt=$debt; Equity=$invested-$debt }
}
function Get-Tax([decimal]$pretax, [decimal]$sales, [decimal]$nol, [decimal]$credits) {
    $positive = Get-Greater 0 $pretax
    $usedNOL = Get-Smaller $nol ($positive * $cfg.NOLTaxableLimit)
    $usTax = ($positive - $usedNOL) * $cfg.FederalTax
    $usedCredits = Get-Smaller $credits $usTax
    $otherTax = Get-Greater ($positive * $cfg.OtherTax) ($sales * $cfg.MinimumCashTaxToSales)
    [pscustomobject]@{
        Taxes = $usTax - $usedCredits + $otherTax
        NOL = $nol - $usedNOL + (Get-Greater 0 (-$pretax))
        Credits = $credits - $usedCredits
    }
}
$rate = $cfg.Treasury + $cfg.ERP
if ((Get-Discount ([decimal]0.10) 2) -ne [decimal]1.21) { throw 'Discount self-test failed' }
if ((Get-Sales 2 5 0 4 1).Total -ne 14) { throw 'Sales self-test failed' }
if ((Get-Tax 10 0 100 0).Taxes -ne [decimal]0.67) { throw 'Tax self-test failed' }
$probabilityTotal = [decimal]$default.Probability
foreach ($id in $raw.Keys) { $probabilityTotal += $raw[$id].Probability }
if ($probabilityTotal -ne 1) { throw 'Probability check failed' }

$workSep = @{AR=$cfg.SepAR; Prepay=$cfg.SepCurrentPrepay; AP=$cfg.SepOperatingPayables; Def=$cfg.SepDeferred}
$bookSep = Get-Book $workSep $cfg.SepPPE $cfg.SepGoodwillIntangiblesAndOtherOperating $cfg.SepOperatingLeaseLiability $cfg.SepFinanceLeaseDebt
$leverage = $cfg.SepFinanceLeaseDebt / $bookSep.IC
$workOpen = @{
    AR=$workSep.AR+$cfg.Q4ARChange; Prepay=$workSep.Prepay+$cfg.Q4PrepayChange
    AP=$workSep.AP+$cfg.Q4APChange; Def=$workSep.Def+$cfg.Q4DefChange
}
$q4 = Get-Sales $cfg.Q4Jobs $cfg.Q4Rate $cfg.Q4Channel $cfg.Q4Seats $cfg.Q4SeatQuarterYield
$startQ4 = [datetime]'2026-09-30'
$endQ4 = [datetime]'2026-12-31'
$pastDays = ($cfg.Date - $startQ4).Days
$q4Days = ($endQ4 - $startQ4).Days
$stubPast = [decimal]$pastDays / [decimal]$q4Days
$stubFuture = 1 - $stubPast
$firstEnd = $cfg.Date.AddYears(1)
$fy27Weight = [decimal](($firstEnd - $endQ4).Days) / [decimal](($endQ4.AddYears(1) - $endQ4).Days)
$stubWc = $cfg.Q4ARChange+$cfg.Q4PrepayChange-$cfg.Q4APChange-$cfg.Q4DefChange
$stubInvest = $cfg.Q4CapexBeforeCutoff-$cfg.Q4DABeforeCutoff+$stubWc+$cfg.Q4OtherBeforeCutoff
$stubBorrow = $stubInvest*$leverage
$stubOcf = $q4.Total*$stubPast*$cfg.Q4CashOperatingMargin-$cfg.Q4CashTax-$cfg.Q4CapexBeforeCutoff-$stubWc-$cfg.Q4OtherBeforeCutoff+$stubBorrow
$cashAsOf = $cfg.SeptemberCash+$cfg.IPOAndPlacementNet-$cfg.RSUWithholding+$stubOcf
$liquidExcess = $cashAsOf-$cfg.MinimumCash-$owedAtCutoff
$openingPPE = $cfg.SepPPE+$cfg.Q4CapexBeforeCutoff-$cfg.Q4DABeforeCutoff
$openingOther = $cfg.SepGoodwillIntangiblesAndOtherOperating+$cfg.Q4OtherBeforeCutoff
$openingLease = [decimal]4.2
$openingDebt = $cfg.SepFinanceLeaseDebt+$stubBorrow
$opening = Get-Book $workOpen $openingPPE $openingOther $openingLease $openingDebt
if ([math]::Abs($opening.IC - $bookSep.IC - $stubInvest) -gt [decimal]0.0000001) { throw 'Opening IC check failed' }

function Get-Case([string]$id, [decimal]$discount, [string]$mode='Base') {
    if ($id -eq 'F') {
        $gross = $default.Cash+$default.Collections+$default.EquipmentAndTransferableIP
        $senior = $default.Secured+$default.Notes+$default.NetLeaseAndVendorClaims+$default.CaseCost
        $rawPV = ($gross-$senior)/(Get-Discount $discount $default.Horizon)
        return [pscustomobject]@{
            ID='F'; Name='Financial Restructuring'; Probability=$default.Probability; Value=0
            Unfloored=$rawPV/$cfg.EconomicDiluted; Years=@(); ExplicitPV=$rawPV; TerminalPV=0; GrossRecovery=$gross; Claims=$senior
        }
    }
    $case = $raw[$id]
    $variationAB = $id -in @('A','B')
    $noBorrow = $mode -eq 'NoBorrow'
    $heldRatios = $mode -eq 'Hold'
    $borrowingShare = if ($noBorrow) { [decimal]0 } else { $leverage }
    $debt = $openingDebt
    $ppe = $openingPPE
    $other = $openingOther
    $lease = $openingLease
    $wcPrev = $workOpen.AR+$workOpen.Prepay-$workOpen.AP-$workOpen.Def
    $prevIC = $opening.IC
    $eq = $opening.Equity
    $nol = $cfg.NOL
    $credit = $cfg.Credits
    $discountFactor = [decimal]1
    $incomePV = [decimal]0
    $priorSales = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $fy = $case.FY27
    $fy27 = Get-Sales $fy[0] $fy[1] $fy[2] $fy[3] $fy[4]
    $lastFunding = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $p = $i+1
        $fadeWeight = (Get-Greater 0 ($p-2))/[decimal]8
        $launchFraction = [decimal]$i/9
        if ($p -eq 1) {
            $coreJobs = $cfg.Q4Jobs*$stubFuture + $fy[0]*$fy27Weight
            $seatCount = $cfg.Q4Seats*$stubFuture + $fy[3]*$fy27Weight
            $direct = $q4.Direct*$stubFuture + $fy27.Direct*$fy27Weight
            $partner = $q4.Partner*$stubFuture + $fy27.Partner*$fy27Weight
            $seats = $q4.Seat*$stubFuture + $fy27.Seat*$fy27Weight
        } else {
            $j = $i-1
            $cycleFactor = [decimal]1
            if ($p -eq 3) { $j = 0; $cycleFactor = 1-$cfg.Shock }
            $coreJobs = $case.Jobs[$j]*$cycleFactor
            $seatCount = $case.Seats[$j]*$cycleFactor
            $directYield = $case.Yield[$j]
            $channel = $case.Partner[$j]
            $seatYield = $case.SeatYield[$j]
            $volumeMultiplier = [decimal]1
            $yieldMultiplier = [decimal]1
            if ($variationAB) {
                $volumeMultiplier = Get-Curve 1 $cfg.WorkflowVolumeAB $fadeWeight
                $yieldMultiplier = Get-Curve 1 $cfg.YieldAB $fadeWeight
            }
            $rawSales = Get-Sales $coreJobs $directYield $channel $seatCount $seatYield
            $actualSales = Get-Sales ($coreJobs*$volumeMultiplier) ($directYield*$yieldMultiplier) $channel ($seatCount*$volumeMultiplier) $seatYield
            $coreJobs *= $volumeMultiplier
            $seatCount *= $volumeMultiplier
            $direct = $actualSales.Direct
            $partner = $actualSales.Partner
            $seats = $actualSales.Seat
        }
        $sales = $direct+$partner+$seats
        $planningSales = if ($p -eq 1) { $sales } else { $rawSales.Total }
        $cohorts = $case.Cohorts[$i]
        $jobsPerCohort = $coreJobs/$cohorts # Million paid jobs per thousand-customer equivalent.
        $blendedUnitYield = ($direct+$partner)/$coreJobs
        $equivalentTokenRate = $blendedUnitYield/$cfg.CostPerEquivalentTokenUnit
        $serve = ($coreJobs*$case.UnitServe[$i]+$seatCount*$cfg.SeatServingCost)*$cfg.ServingScale
        $training = $planningSales*$case.Train[$i]*$cfg.TrainingScale
        $fixedCashFloor = $computeFloor[$id][$i]*$cfg.NonCancelableShare
        $idle = Get-Greater 0 ($fixedCashFloor-$serve-$training)
        $compute = $serve+$training+$idle
        $pay = $sales*$case.Payroll[$i]
        $sbc = $sales*($case.SBC[$i]+$fadeWeight*$cfg.SBCMatureShift)
        $channelCost = $partner*$cfg.PartnerTakeRate
        $gAndA = $sales*$case.OtherCost[$i]
        $capex = $case.Capex[$i]*(Get-Curve 1 $cfg.MatureCapexScale $fadeWeight)
        $oi = $case.OtherInvestment[$i]
        $da = ($ppe+[decimal]0.5*$capex)*$cfg.Depreciation
        $ebitBeforeHold = $sales-$compute-$pay-$sbc-$channelCost-$gAndA-$da
        $ebit = $ebitBeforeHold
        $terms = $capitalTerms[$id]
        $arDays = Get-Curve $terms[0] $terms[4] $launchFraction
        $prepayDays = Get-Curve $terms[1] $terms[5] $launchFraction
        $apDays = Get-Curve $terms[2] $terms[6] $launchFraction
        $defDays = Get-Curve $terms[3] $terms[7] $launchFraction
        $arDays += $cfg.WCShift*[decimal]365*$fadeWeight
        if ($heldRatios -and $p -gt $cfg.RunoffYear) {
            $capex = $sales*$holdCapexRate
            $da = Get-Smaller ($sales*$holdDARate) ($ppe+$capex)
            $ebit = $sales*$holdMargin
            $arDays = $holdAR
            $prepayDays = $holdPrepay
            $apDays = $holdAP
            $defDays = $holdDef
        }
        if ($p -eq $cfg.RunoffYear) {
            $holdCapexRate=$capex/$sales; $holdDARate=$da/$sales; $holdMargin=$ebit/$sales
            $holdAR=$arDays; $holdPrepay=$prepayDays; $holdAP=$apDays; $holdDef=$defDays
        }
        $w = @{AR=$sales*$arDays/365; Prepay=$sales*$prepayDays/365; AP=$sales*$apDays/365; Def=$sales*$defDays/365}
        $wc = $w.AR+$w.Prepay-$w.AP-$w.Def
        $dWC = $wc-$wcPrev
        $investment = $capex-$da+$dWC+$oi
        $borrow = Get-Greater (-$debt) ($borrowingShare*$investment)
        $legacyDebt = Get-Smaller $debt $cfg.SepFinanceLeaseDebt
        if ($p -gt 5) { $legacyDebt = [decimal]0 }
        $int = $legacyDebt*$cfg.LeaseDebtRate+($debt-$legacyDebt)*$case.CostOfDebt
        $pretax = $ebit-$int
        $tax = Get-Tax $pretax $sales $nol $credit
        $nol=$tax.NOL; $credit=$tax.Credits
        $netIncome = $pretax-$tax.Taxes
        $ocf = $netIncome-$investment+$borrow
        $ppe += $capex-$da
        $other += $oi
        $lease = $fixedCashFloor*[decimal]0.30
        $debt += $borrow
        $eq += $netIncome-$ocf
        $b = Get-Book $w $ppe $other $lease $debt
        if ([math]::Abs($b.Assets-$b.OpLiab-$debt-$eq) -gt [decimal]0.0000001 -or
            [math]::Abs($b.IC-$prevIC-$investment) -gt [decimal]0.0000001) { throw "Balance check failed for $id period $p" }
        $discountFactor *= 1+$discount
        $incomePV += $ocf/$discountFactor
        $lastFunding += $ocf
        $growth = if ($priorSales -eq 0) { [decimal]0 } else { $sales/$priorSales-1 }
        $rows.Add([pscustomobject]@{
            ID=$id; P=$p; End=$cfg.Date.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$sales; Growth=$growth
            CohortsK=$cohorts; JobsBn=$coreJobs; JobsMPerCohort=$jobsPerCohort; YieldPerJob=$blendedUnitYield
            PricePerMTokenEquivalent=$equivalentTokenRate; SeatsM=$seatCount; Direct=$direct; Partner=$partner; Subscription=$seats
            Serving=$serve; Training=$training; ConstraintOrIdle=$idle; Compute=$compute
            Payroll=$pay; SBC=$sbc; ChannelFees=$channelCost; OtherCost=$gAndA; DA=$da; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$int; Taxes=$tax.Taxes; NOL=$nol; Credits=$credit; NetIncome=$netIncome; Capex=$capex; DWC=$dWC
            OtherReinvestment=$oi; NetInvestment=$investment; Borrowing=$borrow; OwnerCF=$ocf; PV=$ocf/$discountFactor
            OpCash=$cfg.MinimumCash; AR=$w.AR; Prepay=$w.Prepay; PPandE=$ppe; OtherOpAssets=$other; ROU=$lease+[decimal]0.029
            Payables=$w.AP; Deferred=$w.Def; LeaseLiab=$lease; OpAssets=$b.Assets; OpLiabilities=$b.OpLiab
            Debt=$debt; Equity=$eq; InvestedCapital=$b.IC
        })
        $wcPrev=$wc; $prevIC=$b.IC; $priorSales=$sales
    }
    $final = $rows[9]
    $g = $cfg.G
    $R = $discount
    $termRevenue = $final.Revenue*(1+$g)
    $termEBIT = $termRevenue*$final.Margin
    $termTaxRate = $cfg.FederalTax+$cfg.OtherTax
    $termNopat = $termEBIT*(1-$termTaxRate)
    $termInterest = $debt*$case.CostOfDebt
    $termNetIncome = ($termEBIT-$termInterest)*(1-$termTaxRate)
    $termInvestment = $g/$R*$termNopat
    $termBorrow = $borrowingShare*$termInvestment
    $termOwnerCF = $termNetIncome-$termInvestment+$termBorrow
    $termValue = $termOwnerCF/($discount-$g)
    $termPV = $termValue/$discountFactor
    $optionPV = $cfg.OptionStrikeProceeds/(Get-Discount $discount $cfg.OptionTreatAtYears)
    $termTaxShieldPV = [decimal]0
    $taxableIncome = Get-Greater 0 ($termEBIT-$termInterest)
    $taxDiscountFactor = $discountFactor
    $taxNol = $nol
    $taxCredit = $credit
    for ($j=1; $j -le 50 -and $taxableIncome -gt 0 -and ($taxNol+$taxCredit) -gt 0; $j++) {
        $usedNol = Get-Smaller $taxNol ($taxableIncome*$cfg.NOLTaxableLimit)
        $usedCredit = Get-Smaller $taxCredit (($taxableIncome-$usedNol)*$cfg.FederalTax)
        $taxDiscountFactor *= 1+$discount
        $termTaxShieldPV += ($usedNol*$cfg.FederalTax+$usedCredit)/$taxDiscountFactor
        $taxNol -= $usedNol
        $taxCredit -= $usedCredit
        $taxableIncome *= 1+$g
    }
    $termDA = $final.DA*(1+$g)
    $termWCIncrease = $wcPrev*$g
    $termOther = $final.OtherReinvestment*(1+$g)
    $termImpliedCapex = $termInvestment+$termDA-$termWCIncrease-$termOther
    $rawEquity = $incomePV+$termPV+$termTaxShieldPV+$liquidExcess+$optionPV
    [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Years=$rows; FY27=$fy27.Total; ExplicitPV=$incomePV
        Unfloored=$rawEquity/$cfg.EconomicDiluted; Value=(Get-Greater 0 $rawEquity)/$cfg.EconomicDiluted
        TerminalPV=$termPV; TerminalValue=$termValue; TerminalRevenue=$termRevenue; TerminalEBIT=$termEBIT
        TerminalInterest=$termInterest; TerminalNOPAT=$termNopat; TerminalNI=$termNetIncome; TerminalInvestment=$termInvestment
        TerminalBorrowing=$termBorrow; TerminalOwnerCF=$termOwnerCF; ReturnOnNewCapital=$R; ReinvestmentShare=$g/$R
        TerminalTaxShieldPV=$termTaxShieldPV; TerminalImpliedCapex=$termImpliedCapex; TerminalDA=$termDA; Excess=$liquidExcess+$optionPV; EndingSurplusBeforeDraws=$liquidExcess+$lastFunding; Leverage=$borrowingShare
    }
}
function Get-Values([decimal]$discount, [string]$mode='Base') {
    foreach ($id in @('A','B','C','D','E','F')) { Get-Case $id $discount $mode }
}
function Get-Weighted($results) {
    $value = [decimal]0
    foreach ($item in $results) { $value += $item.Value*$item.Probability }
    $value
}
$initial = @(Get-Values $rate)
if (-not $UseInitialInputs -and (Test-Path (Join-Path $PSScriptRoot '02-model-evidence-inputs.ps1'))) {
    . (Join-Path $PSScriptRoot '02-model-evidence-inputs.ps1')
}
$base = @(Get-Values $rate)
$lowerRate = @(Get-Values ($rate-[decimal]0.01))
$higherRate = @(Get-Values ($rate+[decimal]0.01))
$noNewBorrowing = @(Get-Values $rate 'NoBorrow')
$holdPreFade = @(Get-Values $rate 'Hold')
$summary = for ($i=0; $i -lt $base.Count; $i++) {
    $case = $base[$i]
    [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Value=$case.Value; Unfloored=$case.Unfloored
        InitialValue=$initial[$i].Value; ExplicitPV=$case.ExplicitPV; TerminalPV=$case.TerminalPV
        Down100=$lowerRate[$i].Value; Up100=$higherRate[$i].Value; NoBorrow=$noNewBorrowing[$i].Value; Hold=$holdPreFade[$i].Value
    }
}
[pscustomobject]@{
    Q4=$q4.Total; Q4BeforeCutoff=$q4.Total*$stubPast; Q4AfterCutoff=$q4.Total*$stubFuture
    CatchupOperatingAndInvestment=$stubOcf; OpenCash=$cashAsOf; ExcessCash=$liquidExcess
    EquityStrikePV=$cfg.OptionStrikeProceeds/(Get-Discount $rate $cfg.OptionTreatAtYears)
    Shares=$cfg.EconomicDiluted; SepIC=$bookSep.IC; OpenIC=$opening.IC; OpenDebt=$openingDebt; L=$leverage
    Rate=$rate; G=$cfg.G; Weighted=(Get-Weighted $base); InitialWeighted=(Get-Weighted $initial)
} | Format-List
$summary | Format-Table ID,Value,Unfloored,InitialValue,ExplicitPV,TerminalPV,Down100,Up100,NoBorrow,Hold -AutoSize
if ($Rank) {
    $ranking = foreach ($key in $ranges.Keys) {
        $original = $cfg[$key]
        $cfg[$key]=$ranges[$key][0]
        $low = Get-Weighted @(Get-Values $rate)
        $cfg[$key]=$ranges[$key][1]
        $high = Get-Weighted @(Get-Values $rate)
        $cfg[$key]=$original
        [pscustomobject]@{Assumption=$key; Base=$original; Low=$ranges[$key][0]; High=$ranges[$key][1]; WeightedLow=$low; WeightedHigh=$high; Spread=[math]::Abs($high-$low)}
    }
    $ranking | Sort-Object Spread -Descending | Format-Table -AutoSize
}
if ($Export) {
    $base.Years | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -Encoding UTF8 -NoTypeInformation
    $summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -Encoding UTF8 -NoTypeInformation
    $base | Where-Object ID -NE F | Select-Object ID,FY27,TerminalRevenue,TerminalEBIT,TerminalInterest,TerminalNOPAT,TerminalNI,TerminalInvestment,TerminalBorrowing,TerminalOwnerCF,TerminalValue,TerminalPV,TerminalTaxShieldPV,TerminalImpliedCapex,TerminalDA,ReturnOnNewCapital,ReinvestmentShare,EndingSurplusBeforeDraws |
        Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv') -Encoding UTF8 -NoTypeInformation
    if ($Rank) { $ranking | Sort-Object Spread -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv') -Encoding UTF8 -NoTypeInformation }
}




