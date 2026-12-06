param(
    [hashtable]$Overrides = @{},
    [decimal]$RateShift = 0,
    [switch]$NoNewBorrowing,
    [switch]$HoldPreFade,
    [switch]$ValueOnly,
    [switch]$Objects,
    [switch]$WriteSchedules
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$assumptions = @{
    MatureGrossBp=0; MatureDirectBp=0; LateHomeFactor=1; LateOverheadFactor=1
    HoldDaysShift=0; AdvanceBpShift=0; LateFeeFactor=1; FeeCostBpShift=0
    ResaleFundingRate=$resaleFundingRate; CorporateRate=$corporateRefinanceRate
    NormalGrowth=$g; MoatReturn=$govBenchmarkReturn; CashFloor=$openingMinimum
    InvestmentRecovery=$investmentRecovery; StubCashCost=$stubOperatingCashCost; MatureAcquireShift=0; MatureSbcFactor=1; MatureFeeTakeFactor=1; TroughGrossShift=0
    TaxShieldFactor=1; LatePriceFactor=1; TechCapexFactor=1; TransitionSbcFactor=1
    LiquidationHaircut=$liquidationHaircut; LiquidationBurn=$liquidationBurn
}
foreach ($key in $Overrides.Keys) {
    if (-not $assumptions.ContainsKey($key)) { throw "Unknown model assumption: $key" }
    $assumptions[$key] = [decimal]$Overrides[$key]
}

$discountRate = $treasury + $erp + $RateShift
$longGrowth = [decimal]$assumptions.NormalGrowth
$capital = $bookNotes + $bookEquity - ($bookCash - $assumptions.CashFloor) - $bookInvestments
$debtShare = $bookNotes / $capital
$openingCash = $bookCash - ($openingInventory - $bookInventory) + ($openingWarehouse - $bookWarehousePrincipal) - ($openingRestricted - $bookRestricted) - $assumptions.StubCashCost
$excessAssets = [decimal]$openingCash - $assumptions.CashFloor + $assumptions.InvestmentRecovery

function Get-DiscountFactor([decimal]$Rate, [int]$Years) {
    $growthFactor = [decimal]1
    for ($year = 0; $year -lt $Years; $year++) { $growthFactor *= [decimal]1 + $Rate }
    return [decimal]1 / $growthFactor
}

if ([decimal]121 * (Get-DiscountFactor ([decimal]0.10) 2) -ne [decimal]100) {
    throw 'Discounting check failed.'
}

function Get-Tax([decimal]$Profit, [int]$Year, [hashtable]$TaxPool) {
    # New modeled losses get no tax credit. Only verified carryforwards enter these pools.
    if ($Year -eq 8) {
        $TaxPool.Federal = [Math]::Min([decimal]$TaxPool.Federal, [decimal]2900 * $assumptions.TaxShieldFactor)
        $TaxPool.State = [Math]::Min([decimal]$TaxPool.State, [decimal]803 * $assumptions.TaxShieldFactor)
    }
    if ($Year -ge 9) { $TaxPool.FederalCredit = [decimal]0 }
    if ($Profit -le [decimal]0) { return $taxFloor }
    $allowance = [Math]::Min($Profit * $nolIncomeLimit, $nolUsePerYear * $assumptions.TaxShieldFactor)
    $fedUsed = [Math]::Min([decimal]$TaxPool.Federal, $allowance)
    $stateUsed = [Math]::Min([decimal]$TaxPool.State, $allowance)
    $fedCash = ($Profit - $fedUsed) * $federalTax
    $stateCash = ($Profit - $stateUsed) * $stateTax
    $fedCreditUsed = [Math]::Min([decimal]$TaxPool.FederalCredit, [Math]::Min($fedCash, $creditUsePerYear))
    $stateCreditUsed = [Math]::Min([decimal]$TaxPool.StateCredit, [Math]::Min($stateCash, $creditUsePerYear))
    $TaxPool.Federal -= $fedUsed
    $TaxPool.State -= $stateUsed
    $TaxPool.FederalCredit -= $fedCreditUsed
    $TaxPool.StateCredit -= $stateCreditUsed
    return [Math]::Max($taxFloor, $fedCash + $stateCash - $fedCreditUsed - $stateCreditUsed)
}

function Get-Outcome([string]$Id, [hashtable]$Plan) {
    $cash = [decimal]$assumptions.CashFloor
    $inventory = $openingInventory
    $inventoryHomes = $openingOwnedHomes
    $warehouse = $openingWarehouse
    $restricted = $openingRestricted
    $receivables = $openingReceivables
    $payables = $openingPayables
    $plant = $openingNetPlant
    $debt = $notePrincipal
    $workingCapital = $cash + $inventory + $restricted - $warehouse + $receivables - $payables
    $equity = $workingCapital + $plant + $openingGoodwill - $debt
    $pool = @{
        Federal=$federalNol * $assumptions.TaxShieldFactor
        State=$stateNol * $assumptions.TaxShieldFactor
        FederalCredit=$federalCredits * $assumptions.TaxShieldFactor
        StateCredit=$stateCredits * $assumptions.TaxShieldFactor
    }
    $rows = [Collections.Generic.List[object]]::new()
    $pv = [decimal]0
    $previousRevenue = [decimal]0
    for ($j = 0; $j -lt $Plan.Homes.Count; $j++) {
        $year = $j + 1
        # Alternative mature assumptions phase in from P6 and reach full effect in P9.
        $late = [Math]::Min([decimal]1, [Math]::Max([decimal]0, [decimal]($year - 5) / [decimal]4))
        $principalScale = [decimal]1
        if ($Id -in @('A','B')) { $principalScale += ($assumptions.LateHomeFactor - 1) * $late }
        $homes = [Math]::Round([decimal]$Plan.Homes[$j] * $principalScale, 0)
        $price = [decimal]$Plan.Price[$j] * (1 + ($assumptions.LatePriceFactor - 1) * $late)
        $principal = $homes * $price / [decimal]1000000
        $feeCloses = [Math]::Round([decimal]$Plan.FeeCloses[$j] * (1 + ($assumptions.LateFeeFactor - 1) * $late), 0)
        $earnedFee = [decimal]$Plan.BrokerFee[$j] + $openingFeeAttachRate * $titleFee + $loanAttach * $loanBalance * $loanSaleYield
        $earnedFee *= 1 + ($assumptions.MatureFeeTakeFactor - 1) * $late
        $feeRevenue = $feeCloses * $earnedFee / [decimal]1000000
        $revenue = $principal + $feeRevenue
        $grossRate = ([decimal]$Plan.GrossBp[$j] + $assumptions.MatureGrossBp * $late) / [decimal]10000
        $directRate = ([decimal]$Plan.DirectBp[$j] + $assumptions.MatureDirectBp * $late) / [decimal]10000
        if ($year -eq 5) { $grossRate += $assumptions.TroughGrossShift / [decimal]10000 }
        $gross = $principal * $grossRate
        $direct = $principal * $directRate
        $hold = $principal * [decimal]$Plan.HoldBp[$j] / [decimal]10000
        $feeCost = $feeRevenue * ([decimal]$Plan.FeeCostBp[$j] + $assumptions.FeeCostBpShift * $late) / [decimal]10000
        $overhead = [decimal]$Plan.Overhead[$j] * (1 + ($assumptions.LateOverheadFactor - 1) * $late)
        $sbc = [decimal]$Plan.Sbc[$j]
        if ($year -le 3) { $sbc *= $assumptions.TransitionSbcFactor }
        $sbc *= 1 + ($assumptions.MatureSbcFactor - 1) * $late
        $da = [decimal]$Plan.Da[$j] * (1 + ($assumptions.TechCapexFactor - 1) * $late)
        $capex = [decimal]$Plan.Capex[$j] * (1 + ($assumptions.TechCapexFactor - 1) * $late)
        $funding = $warehouse * $assumptions.ResaleFundingRate
        $inventoryDays = [Math]::Max([decimal]0, [decimal]$Plan.Days[$j] + $assumptions.HoldDaysShift * $late)
        if ($Plan.Days[$j] -gt 0) { $hold *= $inventoryDays / [decimal]$Plan.Days[$j] }
        $endingHomes = [Math]::Round($homes * $inventoryDays / [decimal]365, 0)
        $acquired = $homes + $endingHomes - $inventoryHomes
        if ($acquired -lt 0) { throw "Negative acquisitions for $Id in period $year." }
        $requiredFunnel = $acquired / ($offerRate * $offerAcceptance * $acceptedCloseRate)
        $acquisitionCost = $acquired * ([decimal]$Plan.Acquire[$j] + $assumptions.MatureAcquireShift * $late) / [decimal]1000000
        $ebit = $gross - $direct - $hold - $acquisitionCost + $feeRevenue - $feeCost - $overhead - $sbc - $da - $funding
        $endingInventory = $endingHomes * $price / [decimal]1000000 * (1 - $grossRate)
        $advance = ([decimal]$Plan.AdvanceBp[$j] + $assumptions.AdvanceBpShift * $late) / [decimal]10000
        $endingWarehouse = [Math]::Min([decimal]$Plan.WarehouseLimit[$j], $endingInventory * $advance)
        if ($NoNewBorrowing) { $endingWarehouse = [Math]::Min($warehouse, $endingWarehouse) }
        $endingRestricted = $endingWarehouse * $restrictedPerWarehouse
        $endingCash = [decimal]$Plan.MinimumCash[$j] * $assumptions.CashFloor / $openingMinimum
        $fundedMortgage = $feeCloses * $loanAttach * $loanBalance / [decimal]1000000
        $mortgageFundingShare = if ($NoNewBorrowing) { [decimal]0 } else { $mortgageAdvance }
        $netMortgagePipeline = $fundedMortgage * $loanPipelineDays / [decimal]365 * (1 - $mortgageFundingShare)
        $endingReceivables = $principal * $otherReceivableRate + $feeRevenue * $feeReceivableRate + $netMortgagePipeline
        $endingPayables = $principal * $otherPayableRate + $feeRevenue * $feePayableRate

        if ($HoldPreFade -and $year -gt $Plan.Fade) {
            $anchor = $rows[$Plan.Fade - 1]
            $ratio = $revenue / $anchor.Revenue
            $ebit = $anchor.Ebit * $ratio
            $da = $anchor.Da * $ratio
            $capex = $anchor.Capex * $ratio
            $endingInventory = $anchor.Inventory * $ratio
            $endingHomes = [Math]::Round($anchor.InventoryHomes * $ratio, 0)
            $acquired = $homes + $endingHomes - $inventoryHomes
            $requiredFunnel = $acquired / ($offerRate * $offerAcceptance * $acceptedCloseRate)
            $endingWarehouse = $anchor.Warehouse * $ratio
            $endingRestricted = $anchor.Restricted * $ratio
            $endingCash = $anchor.Cash * $ratio
            $endingReceivables = $anchor.Receivables * $ratio
            $endingPayables = $anchor.Payables * $ratio
        }

        $netWorking = $endingCash + $endingInventory + $endingRestricted - $endingWarehouse + $endingReceivables - $endingPayables
        $investment = $capex - $da + $netWorking - $workingCapital + $otherReinvestment
        $newDebt = [Math]::Min([decimal]$Plan.CorporateLimit[$j], [Math]::Max([decimal]0, $debt + $debtShare * $investment))
        if ($NoNewBorrowing) { $newDebt = [Math]::Min($debt, $newDebt) }
        $borrow = $newDebt - $debt
        $debtRate = $assumptions.CorporateRate
        # Cash coupon blends through the refinancing date. The B notes pay zero coupon until then.
        if ($year -lt 4) { $debtRate = [decimal]0.006 + $assumptions.CorporateRate * [decimal]0.25 }
        if ($year -eq 4) { $debtRate = ($assumptions.CorporateRate + [decimal]0.02475) / [decimal]2 }
        $interest = $debt * $debtRate
        $tax = Get-Tax ($ebit - $interest) $year $pool
        $net = $ebit - $interest - $tax
        $fcfe = $net - $investment + $borrow
        $discounted = $fcfe * (Get-DiscountFactor $discountRate $year)
        $pv += $discounted
        $endingPlant = $plant + $capex - $da + $otherReinvestment
        $endingEquity = $equity + $net - $fcfe
        $assets = $endingCash + $endingRestricted + $endingInventory + $endingReceivables + $endingPlant + $openingGoodwill
        $liabilities = $endingPayables + $endingWarehouse + $newDebt
        if ([Math]::Abs($assets - $liabilities - $endingEquity) -gt [decimal]0.000001) {
            throw "Balance sheet fails for $Id in period $year."
        }

        $growth = if ($previousRevenue -eq 0) { [decimal]0 } else { $revenue / $previousRevenue - 1 }
        $rows.Add([pscustomobject]@{
            Id=$Id; P=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Homes=$homes; Price=$price
            Acquired=$acquired; InventoryHomes=$endingHomes; ImpliedLeads=$requiredFunnel
            FeeCloses=$feeCloses; FeePer=$earnedFee; Principal=$principal; FeeRevenue=$feeRevenue; Revenue=$revenue; Growth=$growth
            Gross=$gross; Direct=$direct; Hold=$hold; Acquire=$acquisitionCost; FeeCost=$feeCost; Overhead=$overhead; Sbc=$sbc
            Funding=$funding; ReportedEbit=$ebit+$funding; Ebit=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; Net=$net
            Da=$da; Capex=$capex; WcChange=$netWorking-$workingCapital; OtherInvestment=$otherReinvestment
            Invest=$investment; Borrow=$borrow; Fcfe=$fcfe; Dcf=$discounted
            Cash=$endingCash; Restricted=$endingRestricted; Inventory=$endingInventory; Receivables=$endingReceivables
            Plant=$endingPlant; Goodwill=$openingGoodwill; Assets=$assets; Payables=$endingPayables; Warehouse=$endingWarehouse
            NetMortgagePipeline=$netMortgagePipeline
            CorporateDebt=$newDebt; Liabilities=$liabilities; Equity=$endingEquity; NetWorking=$netWorking
            FederalNol=$pool.Federal; StateNol=$pool.State; FederalCredit=$pool.FederalCredit; StateCredit=$pool.StateCredit
        })

        $previousRevenue = $revenue
        $inventoryHomes = $endingHomes
        $debt = $newDebt
        $equity = $endingEquity
        $plant = $endingPlant
        $warehouse = $endingWarehouse
        $workingCapital = $netWorking
    }

    $last = $rows[$rows.Count - 1]
    $return = if ($Plan.Moat) { [decimal]$assumptions.MoatReturn } else { $discountRate }
    $terminalEbit = $last.Ebit * (1 + $longGrowth)
    $nopat = $terminalEbit - [Math]::Max([decimal]0,$terminalEbit) * ($federalTax + $stateTax)
    $terminalInterest = $last.CorporateDebt * $assumptions.CorporateRate
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalNet = $terminalPretax - [Math]::Max([decimal]0,$terminalPretax) * ($federalTax + $stateTax)
    $terminalInvestment = $longGrowth / $return * $nopat
    $terminalBorrow = $debtShare * $terminalInvestment
    if ($NoNewBorrowing) { $terminalBorrow = [Math]::Min([decimal]0, $terminalBorrow) }
    $terminalFcfe = $terminalNet - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalFcfe / ($discountRate - $longGrowth)
    $pvTerminal = $terminalValue * (Get-DiscountFactor $discountRate $last.P)
    $unfloored = ($pv + $pvTerminal + $excessAssets) / $shares

    return [pscustomobject]@{
        Id=$Id; Name=$Plan.Name; Probability=$Plan.Probability; Rows=$rows; Pv=$pv; Excess=$excessAssets
        TerminalRevenue=$last.Revenue*(1+$longGrowth); TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest
        TerminalNopat=$nopat; TerminalNet=$terminalNet; TerminalInvest=$terminalInvestment; TerminalBorrow=$terminalBorrow
        TerminalFcfe=$terminalFcfe; TerminalValue=$terminalValue; PvTerminal=$pvTerminal; R=$return; Reinvest=$longGrowth/$return
        Unfloored=$unfloored; Value=[Math]::Max([decimal]0,$unfloored)
    }
}

function Get-Liquidation {
    # VIE cash and other assets are available to collateral claimants first.
    $collateral = [decimal]2552 * (1 - $assumptions.LiquidationHaircut) * (1 - $liquidationSaleCost)
    $vieCashAndOther = [decimal]93 + [decimal]14 + [decimal]7
    $viePriority = [decimal]2367 + [decimal]44 + [decimal]4
    $vieSurplus = [Math]::Max([decimal]0, $collateral + $vieCashAndOther - $viePriority)
    $parentResidual = $openingCash - $assumptions.LiquidationBurn + $liquidationParentOtherRecovery + $assumptions.InvestmentRecovery + $vieSurplus - $notePrincipal - $liquidationParentOtherClaims
    $unfloored = $parentResidual * (Get-DiscountFactor $discountRate $settlementPeriod) / $shares
    return [pscustomobject]@{
        Id='E'; Name=$plans.E.Name; Probability=$plans.E.Probability; Collateral=$collateral; VieSurplus=$vieSurplus
        ParentResidual=$parentResidual; Unfloored=$unfloored; Value=[Math]::Max([decimal]0,$unfloored)
    }
}

$outcomes = foreach ($id in $plans.Keys) {
    if ($id -eq 'E') { Get-Liquidation } else { Get-Outcome $id $plans[$id] }
}
$weighted = [decimal]0
$probabilities = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Value * $outcome.Probability
    $probabilities += $outcome.Probability
}
if ($probabilities -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }

if ($Objects) { return [pscustomobject]@{ Weighted=$weighted; Outcomes=$outcomes; R=$discountRate; L=$debtShare; Excess=$excessAssets; OpeningCash=$openingCash } }
if ($ValueOnly) { return $weighted }

'Inputs: r={0:P2}; g={1:P2}; L={2:P6}; shares={3:N6}m; December 4 cash={4:N0}m; excess={5:N0}m' -f $discountRate,$longGrowth,$debtShare,$shares,$openingCash,$excessAssets
foreach ($outcome in $outcomes) {
    '{0}: unfloored ${1:N6}, floored ${2:N6}; PV explicit ${3:N2}m; PV terminal ${4:N2}m' -f $outcome.Id,$outcome.Unfloored,$outcome.Value,$outcome.Pv,$outcome.PvTerminal
    if ($outcome.Id -ne 'E') {
        $outcome.Rows | Format-Table P,Homes,FeeCloses,Revenue,Ebit,Net,Invest,Borrow,Fcfe -AutoSize
    }
}
'Probability-weighted value: ${0:N6}' -f $weighted

if ($WriteSchedules) {
    foreach ($outcome in $outcomes) {
        if ($outcome.Id -eq 'E') { continue }
        $file = Join-Path $PSScriptRoot ("02-model-schedule-{0}.csv" -f $outcome.Id)
        $outcome.Rows | Export-Csv -LiteralPath $file -NoTypeInformation -Encoding UTF8
    }
}
