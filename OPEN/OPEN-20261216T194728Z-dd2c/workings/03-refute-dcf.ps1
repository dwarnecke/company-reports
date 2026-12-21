param([ValidateSet('Legacy','Dates','Shares','Title','Credit','Cycle','PreCoupon','Final')][string]$Version = 'Final')
$ErrorActionPreference = 'Stop'

# Reported inputs are the September 10-Q and the November prospectus.
# The copied literal case inputs are the underwriting being tested, not model output.
$valuationDate = [datetime]'2026-12-16'
$treasuryRate = 0.0484d
$impliedPremium = 0.0462d
$r = $treasuryRate + $impliedPremium
$referenceCommon = 930238919d
if ($Version -in @('Shares','Title','Credit','Cycle','PreCoupon','Final')) { $referenceCommon = 929213532d }
$shareCount = ($referenceCommon + 110943804d + 26132159d) / 1000000d
$inputText = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$startInputs = $inputText.IndexOf('$openingBalance = @{')
$endInputs = $inputText.IndexOf('function Get-Min')
if ($startInputs -lt 0 -or $endInputs -le $startInputs) { throw 'Driver literals unavailable.' }
# Verify the extracted input section against an allowlist of literal assignment syntax.
$literals = $inputText.Substring($startInputs,$endInputs-$startInputs)
$literals = ($literals -split '\r?\n' | Where-Object { $_ -notmatch '^\s*#' }) -join "`n"
if ($literals -match '\b(function|invoke|foreach|if|while|return|new-object)\b' -or
    $literals -match '[`<>|&]' -or $literals -match '\$\(') { throw 'Expected only driver literals.' }
. ([scriptblock]::Create($literals))

$titleOwnedAttach = .48d
if ($Version -in @('Title','Credit','Cycle','PreCoupon','Final')) { $titleOwnedAttach = .65d }
$applyNoteDates = $Version -ne 'Legacy'
$extendEligibleCredits = $Version -in @('Credit','Cycle','PreCoupon','Final')
$normalizeCycle = $Version -in @('Cycle','PreCoupon','Final')
$freezeAllWorkingCapital = $Version -in @('PreCoupon','Final')

function Minimum([decimal]$a,[decimal]$b) {
    if ($a -lt $b) { return $a }
    return $b
}
function Maximum([decimal]$a,[decimal]$b) {
    if ($a -gt $b) { return $a }
    return $b
}
function PresentFactor([decimal]$rate,[int]$years) {
    [decimal]$power = 1
    for ($k = 1; $k -le $years; $k++) { $power *= (1d + $rate) }
    return (1d / $power)
}
if ([Math]::Abs([decimal](121d*(PresentFactor .10d 2)-100d)) -gt .00000001d) { throw 'PV control failed.' }
function Roll([decimal]$a,[decimal]$b,[decimal]$fraction) { return ($a*(1d-$fraction) + $b*$fraction) }

# Rebuild the opening balance, independently using the cash identity and gross claims.
$cashReserve = 500d
$septTrade = $openingBalance.Escrow + $openingBalance.Current - $openingBalance.Payables - $openingBalance.WarehouseAccrual
$septNetPropertyCapital = $openingBalance.Inventory+$openingBalance.Restricted-$openingBalance.Warehouse
$septFixed = $openingBalance.Ppe+$openingBalance.Intangible+$openingBalance.Goodwill+$openingBalance.RightOfUse-$openingBalance.Lease
$septOperatingCapital = $cashReserve+$septTrade+$septNetPropertyCapital+$septFixed
$L = $openingBalance.ParentDebt/$septOperatingCapital
$elapsed = [decimal](($valuationDate - [datetime]'2026-09-30').Days)/92d
$stub = 1d-$elapsed
$fyPart = [decimal](($valuationDate.AddYears(1) - [datetime]'2026-12-31').Days)/365d
$quarterHomeRevenue = $q4.Units*$q4.Price/1000000d
$quarterFees = $q4.Agency+$q4.Title+$q4.Mortgage
$quarterAdjOperating = $quarterHomeRevenue+$quarterFees-($q4.Buy+$q4.Rehab+$q4.Sell+$q4.Hold+$q4.Variable+$q4.FeeCost+$q4.Fixed)
$quarterPropertyInterest = $openingBalance.Warehouse*$warehouseCashRateStart/4d
$quarterNoteInterest = 62d*.07d/4d
$quarterEndTrade = $q4.EndEscrow+$q4.EndCurrent-$q4.EndPayables-$openingBalance.WarehouseAccrual
$propertyInventoryCash = $q4.EndInventory-$openingBalance.Inventory
$propertyDebtCash = $q4.EndWarehouse-$openingBalance.Warehouse
$pledgeCash = $q4.EndRestricted-$openingBalance.Restricted
$quarterCash = $quarterAdjOperating-$q4.Marks-$quarterPropertyInterest-$quarterNoteInterest+$q4.InterestIncome-$q4.Tax-$q4.Capex-$propertyInventoryCash+$propertyDebtCash-$pledgeCash-($quarterEndTrade-$septTrade)
$openingCash = $openingBalance.Cash+$elapsed*$quarterCash-$openingBalance.ParentAccrual
if ($Version -eq 'Final') {
    # Prorate operating flows, then recognize the one scheduled coupon as a cash transaction.
    $openingCash = $openingBalance.Cash+$elapsed*($quarterCash+$quarterNoteInterest)-62d*.07d/2d
}
$excess = $openingCash-$cashReserve+50d
$opening = @{
    Inventory = Roll $openingBalance.Inventory $q4.EndInventory $elapsed
    Warehouse = Roll $openingBalance.Warehouse $q4.EndWarehouse $elapsed
    Restricted = Roll $openingBalance.Restricted $q4.EndRestricted $elapsed
    Trade = Roll $septTrade $quarterEndTrade $elapsed
    Fixed = $septFixed + $elapsed*($q4.Capex-$q4.Da)
    Parent = $openingBalance.ParentDebt
}
$opening.WC = $opening.Inventory-$opening.Warehouse+$opening.Restricted+$opening.Trade+$cashReserve
$opening.Equity = $opening.WC+$opening.Fixed-$opening.Parent

function Resolve-OperatingCase([string]$id,[decimal]$rate,[switch]$NoBorrow,[switch]$Freeze) {
    $driver = $profiles[$id]
    $old = $opening
    $schedule = @()
    [decimal]$explicitPv = 0
    $fedPool = [decimal]$tax.FedNol
    $statePool = [decimal]$tax.StateNol
    $fedCredit = [decimal]$tax.FedCredit
    $stateCredit = [decimal]$tax.StateCredit
    for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        $duration = 1d
        if ($year -eq 1) { $duration = $fyPart }
        $homeCount = [decimal]$driver.Units[$i]*$duration
        $feeCount = [decimal]$driver.Sides[$i]*$duration
        $price = [decimal]$housePrice[$i]
        $propertySales = $homeCount*$price/1000000d
        $agencyFees = $feeCount*$price*.021d/1000000d
        $titleFees = ($homeCount*$titleOwnedAttach+$feeCount*.48d)*1600d*$price/400000d/1000000d
        $mortgageFees = ($homeCount+$feeCount)*.075d*$price*.78d*.022d/1000000d
        $buyRate = [decimal]$driver.Buy[$i]-.003d*(Minimum 1d ([decimal]$i/4d))
        $repairRate = [decimal]$driver.Rehab[$i]
        $propertyCost = $propertySales*($buyRate+$repairRate+[decimal]$driver.Marks[$i])
        $saleCostRate = .0275d
        if ($year -eq 1) { $saleCostRate = .0315d }
        if ($year -in @(2,7)) { $saleCostRate = .0295d }
        $saleCost = $propertySales*$saleCostRate
        $holdDays = [decimal]$driver.Days[$i]
        if ($id -eq 'D' -and $year -eq 1) { $holdDays = 105d }
        if ($id -eq 'D' -and $year -eq 2) { $holdDays = 30d }
        $holding = $homeCount*$holdDays*[decimal]$driver.Hold[$i]/1000000d
        $variable = $homeCount*[decimal]$driver.Variable[$i]/1000000d
        $feeCost = .74d*$agencyFees+.60d*$titleFees+.81d*$mortgageFees
        $fixedCost = [decimal]$driver.Fixed[$i]*$duration
        $stockCost = [decimal]$driver.Sbc[$i]*$duration
        $marketAwards = [decimal]$driver.MarketSbc[$i]*$duration
        $da = [decimal]$driver.Da[$i]*$duration
        $capex = [decimal]$driver.Capex[$i]*$duration
        $otherInvestment = [decimal]$driver.Other[$i]*$duration
        if ($year -eq 1) {
            $homeCount += $stub*$q4.Units
            $feeCount += $stub*$q4.FeeSides
            $propertySales += $stub*$quarterHomeRevenue
            $agencyFees += $stub*$q4.Agency
            $titleFees += $stub*$q4.Title
            $mortgageFees += $stub*$q4.Mortgage
            $propertyCost += $stub*($q4.Buy+$q4.Rehab+$q4.Marks)
            $saleCost += $stub*$q4.Sell
            $holding += $stub*$q4.Hold
            $variable += $stub*$q4.Variable
            $feeCost += $stub*$q4.FeeCost
            $fixedCost += $stub*$q4.Fixed
            $stockCost += $stub*$q4.Sbc
            $marketAwards += $stub*$q4.MarketSbc
            $da += $stub*$q4.Da
            $capex += $stub*$q4.Capex
            $otherInvestment += $stub*$q4.Other
        }
        $revenue = $propertySales+$agencyFees+$titleFees+$mortgageFees
        $inventory = [decimal]$driver.Units[$i]*[decimal]$driver.Days[$i]*$price*($buyRate+$repairRate)/365000000d
        $loanAdvance = .83d
        $pledgeRate = .04d
        if ($year -eq 7) { $loanAdvance = .75d; $pledgeRate = .065d }
        if ($year -eq 1 -and $id -in @('A','B')) { $loanAdvance = .855d }
        if ($year -eq 1 -and $id -eq 'D') { $loanAdvance = .71d }
        $warehouse = $inventory*$loanAdvance
        $restricted = $inventory*$pledgeRate
        $reserve = [decimal]$driver.Reserve[$i]
        $trade = -.0035d*$propertySales+.002d*$agencyFees-.008d*$titleFees+1.467d*$mortgageFees-.0017d*$warehouse
        $wc = $inventory-$warehouse+$restricted+$reserve+$trade
        $leftLoan = $old.Warehouse
        $propertyInterest = 0d
        if ($year -eq 1) {
            $leftLoan = $q4.EndWarehouse
            $propertyInterest = $opening.Warehouse*.074d*$stub/4d
        }
        for ($quarter = 0; $quarter -le 3; $quarter++) {
            $quarterLoan = Roll $leftLoan $warehouse ([decimal]$quarter/4d)
            $propertyInterest += $quarterLoan*.074d*$duration/4d
        }
        $absorption = 0d
        if ($normalizeCycle -and $year -eq 10 -and -not $Freeze) {
            # Use a full recovery-to-recovery window, with P10 cost structure and ordinary scale.
            $cycle = @($schedule[5..8]) + @([pscustomobject]@{
                Revenue=$revenue; Home=$propertySales; PropertyCost=$propertyCost; Sell=$saleCost
                Hold=$holding; Variable=$variable; PropertyInterest=$propertyInterest
                Inventory=$inventory; Warehouse=$warehouse; Restricted=$restricted; Capex=$capex; DA=$da
            })
            $cycleTotals = @{}
            foreach ($field in @('Revenue','Home','PropertyCost','Sell','Hold','Variable','PropertyInterest','Inventory','Warehouse','Restricted','Capex','DA')) {
                $cycleTotals[$field] = 0d
                foreach ($cyclePeriod in $cycle) { $cycleTotals[$field] += $cyclePeriod.$field }
            }
            $undisturbedThroughput = 2d*($cycle[0].Revenue+$cycle[3].Revenue)+$revenue
            $absorption = ($fixedCost+$stockCost)*($undisturbedThroughput/$cycleTotals.Revenue-1d)
            $capex = $revenue*$cycleTotals.Capex/$cycleTotals.Revenue
            $da = $revenue*$cycleTotals.DA/$cycleTotals.Revenue
            if ($cycleTotals.Home -gt 0d) {
                $scale = $propertySales/$cycleTotals.Home
                $propertyCost = $cycleTotals.PropertyCost*$scale
                $saleCost = $cycleTotals.Sell*$scale
                $holding = $cycleTotals.Hold*$scale
                $variable = $cycleTotals.Variable*$scale
                $propertyInterest = $cycleTotals.PropertyInterest*$scale
                $inventory = $cycleTotals.Inventory*$scale
                $warehouse = $cycleTotals.Warehouse*$scale
                $restricted = $cycleTotals.Restricted*$scale
                $trade = -.0035d*$propertySales+.002d*$agencyFees-.008d*$titleFees+1.467d*$mortgageFees-.0017d*$warehouse
                $wc = $inventory-$warehouse+$restricted+$reserve+$trade
            }
        }
        $gaapEbit = $revenue-$propertyCost-$saleCost-$holding-$variable-$feeCost-$fixedCost-$stockCost-$da
        $operatingEarnings = $gaapEbit-$propertyInterest-$absorption
        if ($Freeze -and $year -gt 6) {
            $preFade = $schedule[5]
            $operatingEarnings = $revenue*$preFade.Margin
            if (-not $freezeAllWorkingCapital -and $year -eq 7) { $operatingEarnings -= $propertySales*.012d }
            $capex = $revenue*$preFade.Capex/$preFade.Revenue
            $da = $revenue*$preFade.Da/$preFade.Revenue
            if ($freezeAllWorkingCapital) {
                $wc = $revenue*$preFade.WC/$preFade.Revenue
            } else {
                $wc = $reserve+$revenue*($preFade.WC-$preFade.Reserve)/$preFade.Revenue
            }
            $trade += $wc-($inventory-$warehouse+$restricted+$reserve+$trade)
        }
        $wcDelta = $wc-$old.WC
        $netInvestment = $wcDelta+$capex+$otherInvestment-$da
        $availableBorrow = $L*$netInvestment
        $caseCap = [decimal]$driver.DebtCap[$i]
        if ($NoBorrow) { $availableBorrow = 0d; $caseCap = Minimum $old.Parent $caseCap }
        $debtBalance = $old.Parent+$availableBorrow
        if ($year -lt 4) { $debtBalance = Maximum 712d $debtBalance }
        $debtBalance = Maximum 0d (Minimum $caseCap $debtBalance)
        $interest = $old.Parent*.085d
        if ($year -le 4) {
            $replacementBalance = Maximum 0d ($old.Parent-712d)
            switch ($year) {
                1 { $interest = (62d*.07d+$replacementBalance*.085d)*($duration+$stub/4d) }
                2 { $interest = 62d*.07d+$replacementBalance*.085d }
                3 { $interest = (62d+$replacementBalance)*.085d }
                4 { $interest = ((62d+$replacementBalance)*2d+$debtBalance)*.085d/3d }
            }
            if ($applyNoteDates -and $year -eq 2) {
                # December 16 to May 15, under the note's twelve 30-day months.
                $fractionBefore = 149d/360d
                $interest = $replacementBalance*.085d+62d*(.07d*$fractionBefore+.085d*(1d-$fractionBefore))
            }
            if ($applyNoteDates -and $year -eq 4) {
                # August 15 to December 16, on the same modeled coupon basis.
                $fractionAfter = 121d/360d
                $interest = .085d*((62d+$replacementBalance)*(1d-$fractionAfter)+$debtBalance*$fractionAfter)
            }
        }
        $feeRefinance = 0d
        if ($year -eq 4) { $feeRefinance = .018d*$debtBalance }
        $preTax = $operatingEarnings-$interest-$feeRefinance
        $taxBase = $preTax+$marketAwards
        # Even the entire $11m federal pool reported in 2020 could not exhaust $45m by 2036.
        if ($extendEligibleCredits -and $year -eq 9) { $fedCredit = Minimum $fedCredit 34d }
        $taxPaid = 1d
        if ($taxBase -gt 0d) {
            $fedOffset = Minimum $fedPool (Minimum ($taxBase*.80d) 160d)
            $stateOffset = Minimum $statePool ($taxBase*.60d)
            $federal = ($taxBase-$fedOffset)*.21d
            $state = ($taxBase-$stateOffset)*.04d
            if ($year -lt 9 -or $extendEligibleCredits) {
                $availableFedCredit = Minimum $fedCredit ($federal*.50d)
                $federal -= $availableFedCredit
                $fedCredit -= $availableFedCredit
            }
            $availableStateCredit = Minimum $stateCredit ($state*.50d)
            $state -= $availableStateCredit
            $stateCredit -= $availableStateCredit
            $fedPool -= $fedOffset
            $statePool -= $stateOffset
            $taxPaid = Maximum 1d ($federal+$state)
        } else {
            $fedPool -= $taxBase
            $statePool -= $taxBase
        }
        $netIncome = $preTax-$taxPaid
        $netBorrowing = $debtBalance-$old.Parent
        $cashToOwner = $netIncome+$da-$capex-$wcDelta-$otherInvestment+$netBorrowing
        $fixedAssets = $old.Fixed+$capex+$otherInvestment-$da
        $equity = $old.Equity+$netIncome-$cashToOwner
        $balanceError = $inventory+$restricted+$reserve+$trade+$fixedAssets-$warehouse-$debtBalance-$equity
        if ([Math]::Abs([decimal]$balanceError) -gt .00000001d) { throw "$id P$year balance error $balanceError" }
        $pv = $cashToOwner*(PresentFactor $rate $year)
        $explicitPv += $pv
        $old = [pscustomobject]@{
            ID=$id; Period=$year; HomeCount=$homeCount; FeeCount=$feeCount; Home=$propertySales; Agency=$agencyFees
            Title=$titleFees; Mortgage=$mortgageFees; Revenue=$revenue; PropertyCost=$propertyCost
            Sell=$saleCost; Hold=$holding; Variable=$variable; FeeCost=$feeCost; FixedCost=$fixedCost; SBC=$stockCost
            GAAP=$gaapEbit; EBIT=$operatingEarnings; Margin=$operatingEarnings/$revenue; PropertyInterest=$propertyInterest; CycleAbsorption=$absorption
            ParentInterest=$interest; RefiFee=$feeRefinance; Tax=$taxPaid; NI=$netIncome; DA=$da; Capex=$capex
            WCDelta=$wcDelta; Other=$otherInvestment; NewDebt=$netBorrowing; Owner=$cashToOwner; PV=$pv
            Inventory=$inventory; Warehouse=$warehouse; Restricted=$restricted; Reserve=$reserve; Trade=$trade
            WC=$wc; Fixed=$fixedAssets; Parent=$debtBalance; Equity=$equity; FedCredit=$fedCredit
        }
        $schedule += $old
    }
    $growth = .025d
    $terminalEBIT = $old.EBIT*(1d+$growth)
    $terminalOperatingIncome = $terminalEBIT*.75d
    $terminalInterest = .085d*$old.Parent
    $terminalPreTax = $terminalEBIT-$terminalInterest
    $terminalNetIncome = $terminalPreTax-.25d*(Maximum 0d $terminalPreTax)
    $terminalInvestment = $growth*$terminalOperatingIncome/$rate
    $terminalFinancing = $L*$terminalInvestment
    if ($NoBorrow) { $terminalFinancing = 0d }
    $terminalOwnerCF = $terminalNetIncome-$terminalInvestment+$terminalFinancing
    $terminalValue = $terminalOwnerCF/($rate-$growth)
    $terminalPv = $terminalValue*(PresentFactor $rate 10)
    $unfloored = $explicitPv+$terminalPv+$excess
    return [pscustomobject]@{
        Id=$id; Name=$driver.Name; Weight=$driver.Weight; Raw=$unfloored
        PerShare=(Maximum 0d $unfloored)/$shareCount; ExplicitPV=$explicitPv; TerminalPV=$terminalPv
        TerminalRevenue=$old.Revenue*(1d+$growth); TerminalNOPAT=$terminalOperatingIncome; TerminalInvestment=$terminalInvestment
        TerminalEBIT=$terminalEBIT; TerminalNI=$terminalNetIncome; TerminalBorrow=$terminalFinancing
        TerminalOwner=$terminalOwnerCF; TerminalValue=$terminalValue; Schedule=$schedule
    }
}

function Resolve-Workout([decimal]$rate) {
    $recovery = $opening.Inventory*.994d*(1d-.20d-.045d)
    $vieEquity = $recovery+$opening.Restricted*93d/98d+21d*.75d-$opening.Warehouse-48d
    $parentAssets = $openingCash+18d+35d+(Maximum 0d $vieEquity)
    $parentClaims = 712d+38d+190d+70d+9d
    $raw = ($parentAssets-$parentClaims)*(PresentFactor $rate 2)
    return [pscustomobject]@{
        Id='E'; Name='Creditor Led Workout'; Weight=.10d; Raw=$raw
        PerShare=(Maximum 0d $raw)/$shareCount; ParentAssets=$parentAssets
        ParentClaims=$parentClaims; CollateralCash=$recovery; VIEResidual=$vieEquity
    }
}
$results = @()
$variants = @()
$rows = @()
foreach ($id in @('A','B','C','D')) {
    $base = Resolve-OperatingCase $id $r
    $results += $base
    $rows += $base.Schedule
    $lower = Resolve-OperatingCase $id ($r-.01d)
    $higher = Resolve-OperatingCase $id ($r+.01d)
    $flatDebt = Resolve-OperatingCase $id $r -NoBorrow
    $flatRatios = Resolve-OperatingCase $id $r -Freeze
    $variants += [pscustomobject]@{
        ID=$id; Minus100=$lower.PerShare; Plus100=$higher.PerShare
        NoBorrow=$flatDebt.PerShare; PreFade=$flatRatios.PerShare
    }
}
$results += Resolve-Workout $r
$variants += [pscustomobject]@{
    ID='E'; Minus100=(Resolve-Workout ($r-.01d)).PerShare
    Plus100=(Resolve-Workout ($r+.01d)).PerShare; NoBorrow=0d; PreFade=0d
}
$weighted = 0d
$weight = 0d
foreach ($result in $results) {
    $weighted += $result.PerShare*$result.Weight
    $weight += $result.Weight
}
if ([Math]::Abs([decimal]($weight-1d)) -gt .000000001d) { throw 'Weight control failed.' }
[pscustomobject]@{
    Version=$Version; Rate=$r; Shares=$shareCount; Weighted=$weighted; L=$L; Excess=$excess;
    Q4Revenue=$quarterHomeRevenue+$quarterFees; Q4Adjusted=$quarterAdjOperating; Q4Cash=$quarterCash
    OpeningCash=$openingCash; Opening=$opening; Results=$results
    Sensitivities=$variants; Rows=$rows
} | ConvertTo-Json -Depth 8
