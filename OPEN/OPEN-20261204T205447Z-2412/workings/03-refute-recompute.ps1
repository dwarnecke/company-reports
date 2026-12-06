param([switch]$WriteSchedules)

$ErrorActionPreference = 'Stop'
# These are the stated independent inputs and physical operating drivers, not the prior results.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$correctedTreasury = $treasury
$couponA = [decimal]0.07
$openingNoteA = [decimal]62
$openingNoteB = [decimal]650
$maturityA = [datetime]'2030-05-15'
$maturityB = [datetime]'2030-08-15'
$taxRate = $federalTax + $stateTax
$startCapital = $bookNotes + $bookEquity - ($bookCash - $openingMinimum) - $bookInvestments
$leverage = $bookNotes / $startCapital
$cashAtDate = $bookCash - ($openingInventory - $bookInventory) + ($openingWarehouse - $bookWarehousePrincipal) - ($openingRestricted - $bookRestricted) - $stubOperatingCashCost
$excess = $cashAtDate - $openingMinimum + $investmentRecovery
$startWc = $openingMinimum + $openingInventory + $openingRestricted + $openingReceivables - $openingPayables - $openingWarehouse
$startAssets = $openingMinimum + $openingInventory + $openingRestricted + $openingReceivables + $openingNetPlant + $openingGoodwill
$startEquity = $startAssets - $openingPayables - $openingWarehouse - $notePrincipal

function Present-Factor([decimal]$Rate,[int]$N) {
    $d = [decimal]1
    for ($i = 1; $i -le $N; $i++) { $d = $d * (1 + $Rate) }
    return [decimal]1 / $d
}
if ([decimal]100 -ne [decimal]121 * (Present-Factor 0.10 2)) { throw 'Known DCF check failed' }

function Cash-Tax([decimal]$Income,[int]$Period,[hashtable]$Carry) {
    if ($Period -eq 8) {
        if ($Carry.FN -gt 2900) { $Carry.FN = [decimal]2900 }
        if ($Carry.SN -gt 803) { $Carry.SN = [decimal]803 }
    }
    if ($Period -ge 9) { $Carry.FC = [decimal]0 }
    if ($Income -le 0) { return $taxFloor }
    $eligible = [Math]::Min([decimal]400, $Income * [decimal]0.80)
    $deductFederal = [Math]::Min([decimal]$Carry.FN, $eligible)
    $deductState = [Math]::Min([decimal]$Carry.SN, $eligible)
    $federal = ($Income - $deductFederal) * $federalTax
    $state = ($Income - $deductState) * $stateTax
    $useFC = [Math]::Min([decimal]$Carry.FC, [Math]::Min($federal, [decimal]5))
    $useSC = [Math]::Min([decimal]$Carry.SC, [Math]::Min($state, [decimal]5))
    $Carry.FN -= $deductFederal
    $Carry.SN -= $deductState
    $Carry.FC -= $useFC
    $Carry.SC -= $useSC
    return [Math]::Max($taxFloor, $federal + $state - $useFC - $useSC)
}

function Fraction-BeforeMaturity([datetime]$Date,[datetime]$From,[datetime]$To) {
    if ($Date -le $From) { return [decimal]0 }
    if ($Date -ge $To) { return [decimal]1 }
    return [decimal]($Date - $From).Days / [decimal]($To - $From).Days
}

function Value-Path {
    param([string]$Id,[decimal]$Rate,[bool]$StripMoat,[bool]$UseCoupons,[bool]$Freeze,[bool]$NoNew)
    $plan = $plans[$Id]
    if ($Id -eq 'E') {
        # Ring-fenced property gives no distributable equity after priority claims.
        $propertySale = [decimal]2552 * (1 - $liquidationHaircut) * (1 - $liquidationSaleCost)
        $propertyResidual = [Math]::Max([decimal]0,$propertySale + [decimal]114 - [decimal]2415)
        $parent = $cashAtDate + $investmentRecovery + $liquidationParentOtherRecovery + $propertyResidual - $liquidationBurn - $notePrincipal - $liquidationParentOtherClaims
        $raw = $parent * (Present-Factor $Rate $settlementPeriod) / $shares
        return [pscustomobject]@{ Id=$Id; Name=$plan.Name; Prob=$plan.Probability; Raw=$raw; Value=[Math]::Max([decimal]0,$raw); Residual=$parent }
    }
    $lastHomes = $openingOwnedHomes
    $lastFunds = $openingWarehouse
    $lastDebt = $notePrincipal
    $lastA = $openingNoteA
    $lastB = $openingNoteB
    $lastWc = $startWc
    $lastPlant = $openingNetPlant
    $lastEquity = $startEquity
    $carry = @{FN=$federalNol;SN=$stateNol;FC=$federalCredits;SC=$stateCredits}
    $pv = [decimal]0
    $rows = [Collections.Generic.List[object]]::new()
    for ($period = 1; $period -le 10; $period++) {
        $i = $period-1
        $closeCount = [decimal]$plan.Homes[$i]
        $endingHomes = [Math]::Round($closeCount * [decimal]$plan.Days[$i] / [decimal]365,0)
        $purchaseCount = $endingHomes - $lastHomes + $closeCount
        $proceeds = $closeCount * [decimal]$plan.Price[$i] / [decimal]1000000
        $feeCount = [decimal]$plan.FeeCloses[$i]
        $serviceRevenue = $feeCount * ([decimal]$plan.BrokerFee[$i] + $openingFeeAttachRate*$titleFee + $loanAttach*$loanBalance*$loanSaleYield) / [decimal]1000000
        $sales = $proceeds + $serviceRevenue
        $margin = [decimal]$plan.GrossBp[$i] / [decimal]10000
        $salesAndHolding = $proceeds * ([decimal]$plan.DirectBp[$i] + [decimal]$plan.HoldBp[$i]) / [decimal]10000
        $purchaseCost = $purchaseCount * [decimal]$plan.Acquire[$i] / [decimal]1000000
        $feeCost = $serviceRevenue * [decimal]$plan.FeeCostBp[$i] / [decimal]10000
        $da = [decimal]$plan.Da[$i]
        $capex = [decimal]$plan.Capex[$i]
        $sbc = [decimal]$plan.Sbc[$i]
        $ebit = $proceeds*$margin - $salesAndHolding - $purchaseCost + $serviceRevenue - $feeCost - [decimal]$plan.Overhead[$i] - $sbc - $da - $lastFunds*$resaleFundingRate
        $stock = $endingHomes * [decimal]$plan.Price[$i] / [decimal]1000000 * (1 - $margin)
        $funds = [Math]::Min([decimal]$plan.WarehouseLimit[$i],$stock * [decimal]$plan.AdvanceBp[$i]/[decimal]10000)
        if ($NoNew) { $funds = [Math]::Min($lastFunds,$funds) }
        $restricted = $funds*$restrictedPerWarehouse
        $cash = [decimal]$plan.MinimumCash[$i]
        $loanMatched = if ($NoNew) { [decimal]0 } else { $mortgageAdvance }
        $mortWc = $feeCount*$loanAttach*$loanBalance/[decimal]1000000 * $loanPipelineDays/[decimal]365 * (1-$loanMatched)
        $rec = $proceeds*$otherReceivableRate + $serviceRevenue*$feeReceivableRate + $mortWc
        $ap = $proceeds*$otherPayableRate + $serviceRevenue*$feePayableRate
        if ($Freeze -and $period -gt $plan.Fade) {
            $freezeRow = $rows[$plan.Fade-1]
            $ratio = $sales/$freezeRow.Revenue
            $ebit=$freezeRow.Ebit*$ratio; $da=$freezeRow.Da*$ratio; $capex=$freezeRow.Capex*$ratio
            $stock=$freezeRow.Inventory*$ratio; $funds=$freezeRow.PropertyDebt*$ratio; $restricted=$freezeRow.Restricted*$ratio
            $cash=$freezeRow.Cash*$ratio; $rec=$freezeRow.Receivables*$ratio; $ap=$freezeRow.Payables*$ratio
            $endingHomes=[Math]::Round($freezeRow.InventoryHomes*$ratio,0)
        }
        $wc = $cash+$restricted+$stock+$rec-$ap-$funds
        $deltaWc = $wc-$lastWc
        $reinvest = $capex-$da+$deltaWc+$otherReinvestment
        $debt = [Math]::Min([decimal]$plan.CorporateLimit[$i],[Math]::Max([decimal]0,$lastDebt+$leverage*$reinvest))
        if ($NoNew) { $debt=[Math]::Min($lastDebt,$debt) }
        $netBorrow = $debt-$lastDebt
        $openingMarketDebt = $lastDebt-$lastA-$lastB
        $from = $valuationDate.AddYears($i)
        $to = $valuationDate.AddYears($period)
        if ($UseCoupons) {
            $fracA = Fraction-BeforeMaturity $maturityA $from $to
            $fracB = Fraction-BeforeMaturity $maturityB $from $to
            $interest = $openingMarketDebt*$corporateRefinanceRate + $lastA*($couponA*$fracA+$corporateRefinanceRate*(1-$fracA)) + $lastB*$corporateRefinanceRate*(1-$fracB)
        } else {
            $priorRate = $corporateRefinanceRate
            if ($period -le 3) { $priorRate = [decimal]0.006 + $corporateRefinanceRate*[decimal]0.25 }
            if ($period -eq 4) { $priorRate = ($corporateRefinanceRate+[decimal]0.02475)/[decimal]2 }
            $interest = $lastDebt*$priorRate
        }
        $tax = Cash-Tax ($ebit-$interest) $period $carry
        $ni = $ebit-$interest-$tax
        $owner = $ni+$da-$capex-$deltaWc-$otherReinvestment+$netBorrow
        $discounted = $owner*(Present-Factor $Rate $period)
        $pv += $discounted
        $plant = $lastPlant+$capex-$da+$otherReinvestment
        $assets = $cash+$restricted+$stock+$rec+$plant+$openingGoodwill
        $liabilities = $ap+$funds+$debt
        $equity = $lastEquity+$ni-$owner
        if ([Math]::Abs($assets-$liabilities-$equity) -gt [decimal]0.00000001) { throw "Balance error $Id P$period" }
        if ($period -lt 4 -and $lastA+$lastB -gt 0) {
            # Hold existing coupons on surviving principal. Pay incremental financing first.
            $retained = [Math]::Min($debt,$lastA+$lastB)/($lastA+$lastB)
            $lastA *= $retained
            $lastB *= $retained
        } else { $lastA=[decimal]0; $lastB=[decimal]0 }
        $rows.Add([pscustomobject]@{
            P=$period; Date=$to.ToString('yyyy-MM-dd'); Revenue=$sales; Resales=$closeCount; InventoryHomes=$endingHomes
            Ebit=$ebit; Interest=$interest; Tax=$tax; NI=$ni; Da=$da; Capex=$capex; DeltaWc=$deltaWc; Borrow=$netBorrow
            OwnerCf=$owner; Pv=$discounted; Cash=$cash; Restricted=$restricted; Inventory=$stock; Receivables=$rec
            PropertyDebt=$funds; ParentDebt=$debt; Payables=$ap; Equity=$equity; Assets=$assets; Liabilities=$liabilities
        })
        $lastFunds=$funds; $lastDebt=$debt; $lastWc=$wc; $lastEquity=$equity; $lastPlant=$plant; $lastHomes=$endingHomes
    }
    $termReturn = if ($plan.Moat -and -not $StripMoat) { $govBenchmarkReturn } else { $Rate }
    $termEbit = $rows[9].Ebit*(1+$g)
    $termNopat = $termEbit - $taxRate*[Math]::Max([decimal]0,$termEbit)
    $termPretax = $termEbit-$rows[9].ParentDebt*$corporateRefinanceRate
    $termNet = $termPretax - $taxRate*[Math]::Max([decimal]0,$termPretax)
    $termInvestment = $termNopat*$g/$termReturn
    $termBorrowing = $termInvestment*$leverage
    if ($NoNew) { $termBorrowing=[Math]::Min([decimal]0,$termBorrowing) }
    $terminalOwner = $termNet-$termInvestment+$termBorrowing
    $termPv = $terminalOwner/($Rate-$g)*(Present-Factor $Rate 10)
    $raw = ($excess+$pv+$termPv)/$shares
    return [pscustomobject]@{
        Id=$Id;Name=$plan.Name;Prob=$plan.Probability;Rows=$rows;Raw=$raw;Value=[Math]::Max([decimal]0,$raw)
        ExplicitPv=$pv;TerminalPv=$termPv;Nopat=$termNopat;TermNet=$termNet;TermInvestment=$termInvestment
        TermBorrowing=$termBorrowing;TermOwner=$terminalOwner;ROnNew=$termReturn
    }
}

$baseRate = $treasury+$erp
$newRate = $correctedTreasury+$erp
$cases = @(
    @{Name='Independent baseline';Rate=$baseRate;Moat=$false;Coupons=$false;Freeze=$false;NoNew=$false}
    @{Name='Treasury verification';Rate=$newRate;Moat=$false;Coupons=$false;Freeze=$false;NoNew=$false}
    @{Name='Correct coupons';Rate=$newRate;Moat=$false;Coupons=$true;Freeze=$false;NoNew=$false}
    @{Name='Correct R';Rate=$newRate;Moat=$true;Coupons=$true;Freeze=$false;NoNew=$false}
    @{Name='Rate minus 100 bp';Rate=$newRate-[decimal]0.01;Moat=$true;Coupons=$true;Freeze=$false;NoNew=$false}
    @{Name='Rate plus 100 bp';Rate=$newRate+[decimal]0.01;Moat=$true;Coupons=$true;Freeze=$false;NoNew=$false}
    @{Name='No new borrowing';Rate=$newRate;Moat=$true;Coupons=$true;Freeze=$false;NoNew=$true}
    @{Name='P8 ratios';Rate=$newRate;Moat=$true;Coupons=$true;Freeze=$true;NoNew=$false}
    @{Name='Original P8 ratios';Rate=$baseRate;Moat=$false;Coupons=$false;Freeze=$true;NoNew=$false}
)
$all = foreach ($case in $cases) {
    $outcomes = foreach ($id in $plans.Keys) { Value-Path $id $case.Rate $case.Moat $case.Coupons $case.Freeze $case.NoNew }
    $totalProb=[decimal]0; $weighted=[decimal]0
    foreach ($item in $outcomes) { $totalProb+=$item.Prob; $weighted+=$item.Prob*$item.Value }
    if ($totalProb -ne [decimal]1) { throw 'Probability error' }
    [pscustomobject]@{ Case=$case.Name; Rate=$case.Rate; Weighted=$weighted; Outcomes=$outcomes }
}
if ($WriteSchedules) {
    foreach ($o in $all[3].Outcomes) {
        if ($o.Id -eq 'E') { continue }
        $o.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot ("03-refute-schedule-{0}.csv" -f $o.Id)) -Encoding UTF8 -NoTypeInformation
    }
}
$all
