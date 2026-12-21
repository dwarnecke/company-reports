param(
    [switch]$KeepInitial, [switch]$Save,
    [string]$Test, [decimal]$Value,
    [switch]$SkipRanges
)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/02-model-inputs.ps1"

function DMin([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function DMax([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function Assert-Near([decimal]$Actual,[decimal]$Expected,[string]$Check) {
    if ([math]::Abs($Actual - $Expected) -gt [decimal]0.00001) {
        throw "$Check failed: $Actual versus $Expected"
    }
}
function Get-Factor([decimal]$Rate,[int]$Years) {
    $factor = [decimal]1
    for ($i=0; $i -lt $Years; $i++) { $factor *= 1 + $Rate }
    return $factor
}
Assert-Near (Get-Factor .10 2) 1.21 'Two-period compounding'
Assert-Near (121 / (Get-Factor .10 2)) 100 'Known present value'
Assert-Near $rBase .0960 'Required rate'
Assert-Near ($cases.A.Probability + $cases.B.Probability + $cases.C.Probability + .05) 1 'Probability total'

function Get-Opening($p) {
    $notes = [decimal]0
    foreach ($balance in $notePrincipal) { $notes += $balance }
    $excessYearbook = DMax 0 ($book.Cash - $domesticMinimum - $foreignCash)
    $bookDebt = [decimal]$book.BookNotes + $financeLeaseOpening
    $filedCapital = $bookDebt + $book.Equity - $book.Easton - $book.OtherEastonBook * $p.CountOtherEaston - $excessYearbook
    $bookL = $bookDebt / $filedCapital
    $cashCFO = ($fy26CFO - $ytd.CFO) * [decimal]$p.CashBridgeShare
    $cashDividend = [decimal]$cashBridge.Dividend * ($valuationShares - 1)
    $cashAtValue = $book.Cash + $cashCFO - $q4CapexElapsed - $cashDividend - $cashBridge.Buyback - $cashBridge.LeasePayment
    $operatingCash = $domesticMinimum + $foreignCash
    $cashExcess = $cashAtValue - $operatingCash
    $openingPPE = $book.PPE + $q4CapexElapsed - $q4DAElapsed
    $financeLease = $financeLeaseOpening - $cashBridge.LeasePayment
    $fixedAssets = [decimal]$book.GoodwillTrade + $book.DTA + $book.OtherAsset - $book.OtherEastonBook * $p.CountOtherEaston
    $fixedLiab = [decimal]$book.DTL + $book.OtherLiab - ($financeLeaseOpening - $financeLeaseCurrent) + $financingAccrual
    $netWC = [decimal]$cashBridge.AR + $cashBridge.Inventory + $cashBridge.Prepaid - $cashBridge.AP - $cashBridge.Accrued
    $assets = $operatingCash + $cashBridge.AR + $cashBridge.Inventory + $cashBridge.Prepaid + $openingPPE + $book.ROU + $fixedAssets
    $liab = [decimal]$cashBridge.AP + $cashBridge.Accrued + $book.OpLease + $fixedLiab + $notes + $financeLease
    return @{
        BookDebt=$bookDebt; BookCapital=$filedCapital; L=$bookL; CashCFO=$cashCFO; Dividend=$cashDividend
        TotalCash=$cashAtValue; OperatingCash=$operatingCash; ExcessCash=$cashExcess
        ExcessNet=$cashExcess + [decimal]$p.Easton + [decimal]$p.OtherEastonCash - $book.Minority
        Notes=$notes; FinanceLease=$financeLease; PPE=$openingPPE; FixedAssets=$fixedAssets
        FixedLiab=$fixedLiab; NetWC=$netWC; Equity=$assets - $liab; Assets=$assets; Liab=$liab
    }
}

function Get-OperatingSchedule($case,$p) {
    $q4Total = $fy25Q4 * (1 + $q4ForecastGrowth)
    $q4Intl = $q4Total - $q4Store - $q4Direct - $q4Wholesale
    $starting = @{
        Store=[decimal]$ytd.Store+$q4Store; Direct=[decimal]$ytd.Direct+$q4Direct
        Wholesale=[decimal]$ytd.Wholesale+$q4Wholesale; Intl=[decimal]$ytd.Intl+$q4Intl
    }
    $q4 = [ordered]@{Store=$q4Store; Direct=$q4Direct; Wholesale=$q4Wholesale; Intl=$q4Intl}
    $q4mix = @{}
    foreach ($channel in $q4.Keys) { $q4mix[$channel] = $q4[$channel] / $starting[$channel] }
    $last = @{ Store=$q4Store; Direct=$q4Direct; Wholesale=$q4Wholesale; Intl=$q4Intl }
    $last.Merch = $q4COGS * $q4Total
    $last.Buying = $q4Buying * $q4Total
    $last.Selling = $q4Selling * $q4Total
    $last.Marketing = $q4Marketing * $q4Total
    $last.GA = $q4GA * $q4Total
    $last.Closing = $q4ExtraCost
    $last.Capex = $fy26Capex - $ytd.Capex
    $last.DA = $fy26DA - $ytd.DA

    $storeTrips = $starting.Store * 1000000 / ($storeBaseCount * $storeBasket)
    $storeUnitsPer = $storeUnits
    $storeUnitPrice = $storeBasket / $storeUnits
    $directVisits = $starting.Direct / ($directBasket * $directConversion)
    $convert = $directConversion
    $directUnitsPer = $directUnits
    $directUnitPrice = $directBasket / $directUnits
    $wholesaleUnits = $starting.Wholesale / $wholesaleUnitPrice
    $unitWholesalePrice = $wholesaleUnitPrice
    $intlMarketPerDoor = $intlRetailPerDoor
    $intlProductPerDoor = ($starting.Intl / $intlBaseCount) - $intlMarketPerDoor * $intlRoyaltyRate

    $prevRevenue= [decimal]($starting.Store+$starting.Direct+$starting.Wholesale+$starting.Intl)
    for ($i=0; $i -lt 10; $i++) {
        $cycle = if ($i -eq 2) { [decimal]$p.CycleDepth - 1 } elseif ($i -eq 3) { -([decimal]$p.CycleDepth - 1) * [decimal]0.90 } else { [decimal]0 }
        # No changes to fulfillment definitions: pickup is in store, visits are ship-to-home.
        $storeTrips *= [decimal]1 + [decimal]$case.StoreTraffic[$i] + [decimal]$p.StoreDemand - $cycle * [decimal]0.085
        $storeUnitsPer *= [decimal]1 + [decimal]$case.StoreItems[$i] - $cycle * [decimal]0.012
        $storeUnitPrice *= [decimal]1 + [decimal]$case.StorePrice[$i] - $cycle * [decimal]0.007
        $directVisits *= [decimal]1 + [decimal]$case.SiteTraffic[$i] - $cycle * [decimal]0.058
        $convert *= [decimal]1 + [decimal]$case.Conversion[$i] - $cycle * [decimal]0.010
        $directUnitsPer *= [decimal]1 + [decimal]$case.DirectItems[$i]
        $directUnitPrice *= [decimal]1 + [decimal]$case.DirectPrice[$i]
        $wholesaleUnits *= [decimal]1 + [decimal]$case.WholesaleUnits[$i] * [decimal]$p.WholesaleAdoption - $cycle * [decimal]0.07
        $unitWholesalePrice *= [decimal]1.012
        $intlMarketPerDoor *= [decimal]1 + [decimal]$case.IntlProductivity[$i] - $cycle * [decimal]0.07
        $intlProductPerDoor *= [decimal]1 + [decimal]$case.IntlProductivity[$i] - $cycle * [decimal]0.065

        $storeCount = [decimal]$case.StoreCount[$i]
        $intlDoors = $intlBaseCount + ([decimal]$case.IntlDoors[$i] - $intlBaseCount) * [decimal]$p.IntlAdoption
        $fy = @{
            Store=$storeCount * $storeTrips * $storeUnitsPer * $storeUnitPrice / 1000000
            Direct=$directVisits * $convert * $directUnitsPer * $directUnitPrice
            Wholesale=$wholesaleUnits * $unitWholesalePrice
            Intl=$intlDoors * ($intlMarketPerDoor * $intlRoyaltyRate + $intlProductPerDoor)
        }
        $fullTotal = $fy.Store+$fy.Direct+$fy.Wholesale+$fy.Intl
        $fy.Merch = ($fy.Store + $fy.Direct) * ([decimal]$case.OwnedCost[$i] + [decimal]$p.GrossCost) +
            $fy.Direct * [decimal]0.043 + $fy.Wholesale * ([decimal]0.61 + [decimal]$p.GrossCost * [decimal]0.5) +
            $fy.Intl * ([decimal]0.52 + [decimal]$p.GrossCost * [decimal]0.5) + $fullTotal * $cycle * [decimal]0.008
        $fy.Buying = [decimal]$case.OccBase[$i] * [decimal]$p.FixedCost + $fullTotal * [decimal]0.062 +
            ($fy.Wholesale+$fy.Intl) * [decimal]0.008
        $fy.Selling = [decimal]$case.StorePayroll[$i] * [decimal]$p.FixedCost +
            ($fy.Store+$fy.Direct) * [decimal]0.083 + ($fy.Wholesale+$fy.Intl) * [decimal]0.032
        $fy.Marketing = $fullTotal * ([decimal]$case.Brand[$i] + [decimal]$p.Marketing)
        $fy.GA = [decimal]$case.OHBase[$i] * [decimal]$p.FixedCost + $fullTotal * [decimal]0.024
        $fy.Closing = [decimal]$case.CloseCost[$i]
        $remodelUnitCost = [decimal]0.041 * (Get-Factor .015 ($i+1))
        $openingUnitCost = [decimal]0.62 * (Get-Factor .018 ($i+1))
        $fy.Capex = ($storeCount * $remodelUnitCost + [decimal]$case.Openings[$i] * $openingUnitCost +
            [decimal]$case.Tech[$i]) * [decimal]$p.CapitalCosts
        $fy.DA = $fullTotal * [decimal]$case.DA[$i] * [decimal]$p.DAndA

        # Forecast period ends in December, including the prior FY stub and the current holiday to date.
        $hol = @{
            Store=$q4mix.Store; Direct=$q4mix.Direct; Wholesale=$q4mix.Wholesale; Intl=$q4mix.Intl
            Merch=[decimal]0.367; Buying=[decimal]0.280; Selling=[decimal]0.320; Marketing=[decimal]0.340
            GA=[decimal]0.275; Closing=[decimal]0.250; Capex=[decimal]0.280; DA=[decimal]0.250
        }
        $annual = @{}
        $fromPriorHoliday = [decimal]0
        $fromCurrentHoliday = [decimal]0
        foreach ($line in $hol.Keys) {
            $newQ4 = $fy[$line] * $hol[$line]
            $annual[$line] = $fy[$line] + (1 - $q4RevenueElapsed) * ($last[$line] - $newQ4)
            if ($line -in @('Store','Direct','Wholesale','Intl')) {
                $fromPriorHoliday += (1 - $q4RevenueElapsed) * $last[$line]
                $fromCurrentHoliday += $q4RevenueElapsed * $newQ4
            }
            $last[$line] = $newQ4
        }

        $revenue = $annual.Store+$annual.Direct+$annual.Wholesale+$annual.Intl
        $annual.Revenue = $revenue
        $annual.PriorHolidayStub = $fromPriorHoliday
        $annual.CurrentHolidayStub = $fromCurrentHoliday
        $annual.FirstThreeQuarters = $revenue - $fromPriorHoliday - $fromCurrentHoliday
        $annual.Growth = $revenue / $prevRevenue - 1
        $annual.StoreCount = $storeCount
        $annual.Openings = [decimal]$case.Openings[$i]
        $annual.StoreTraffic = $storeTrips
        $annual.StoreBasket = $storeUnitsPer*$storeUnitPrice
        $annual.StoreUnits = $storeUnitsPer
        $annual.StorePrice = $storeUnitPrice
        $annual.SiteTraffic = $directVisits
        $annual.Conversion = $convert
        $annual.DirectUnits = $directUnitsPer
        $annual.DirectPrice = $directUnitPrice
        $annual.WholesaleUnits = $wholesaleUnits
        $annual.WholesalePrice = $unitWholesalePrice
        $annual.IntlDoors = $intlDoors
        $annual.IntlRetailDoor = $intlMarketPerDoor
        $annual.IntlWholesaleDoor = $intlProductPerDoor
        $annual.Royalty = $intlRoyaltyRate
        $annual.SBC = $revenue * [decimal]0.0032
        $annual.Rent = $storeCount * [decimal]0.145 * (Get-Factor .019 ($i+1))
        $annual.LeaseLiab = $book.OpLease * $annual.Rent / ($storeBaseCount * [decimal]0.145)
        $annual.ROU = $annual.LeaseLiab + $book.ROU - $book.OpLease
        $annual.AR = ($annual.Store+$annual.Direct) * [decimal]0.018 + ($annual.Wholesale+$annual.Intl) * [decimal]0.163
        $annual.AP = $annual.Merch * [decimal]0.260
        $inventory = $annual.Merch * [decimal]0.338 * [decimal]$case.InventoryTilt[$i]
        $annual.Inventory = $annual.AP + ($inventory - $annual.AP) * [decimal]$p.WorkingCapital
        $annual.Prepaid = $revenue * [decimal]0.019
        $annual.Accrual = $revenue * [decimal]0.073
        $annual.OtherReinvestment = [decimal]0
        $annual.Year = $i + 1
        $annual.PeriodEnd = $valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
        $prevRevenue = $revenue
        $annual
    }
}

function Get-Recovery([decimal]$DiscountRate,$p) {
    $gross = [decimal]$caseCRecovery.Cash + $caseCRecovery.Receivables + $caseCRecovery.Inventory +
        $caseCRecovery.FixturesEtc + $caseCRecovery.IP + $caseCRecovery.Easton
    if ([decimal]$p.DistressGross -gt 0) { $gross = [decimal]$p.DistressGross }
    $claims = [decimal]$caseCRecovery.WindDown + $caseCRecovery.TradeAndEmployee +
        $caseCRecovery.LeaseUnsecured + $caseCRecovery.FundedDebt
    $unfloored = ($gross - $claims) / (Get-Factor $DiscountRate $caseCRecovery.ResYear) / $valuationShares
    return [pscustomobject]@{ID='D'; Probability=[decimal]0.05; Value=(DMax 0 $unfloored); Raw=$unfloored; Gross=$gross; Claims=$claims}
}

function Invoke-Case([string]$ID,$p,[decimal]$DiscountRate,[switch]$NoBorrow,[switch]$HoldRatios) {
    if ($ID -eq 'D') { return (Get-Recovery $DiscountRate $p) }
    $case = $cases[$ID]
    $opening = Get-Opening $p
    $schedule = @(Get-OperatingSchedule $case $p)
    $tranches = @()
    for ($i=0; $i -lt $notePrincipal.Count; $i++) {
        $tranches += @{ Balance=$notePrincipal[$i]; Coupon=$noteCoupon[$i]; Due=$noteMaturity[$i] }
    }
    $fixedLine = @('Merch','Buying','Selling','Marketing','GA','Closing','Capex','DA','AR','Prepaid','Inventory','AP','Accrual')
    $hold = $schedule[6]
    $noteDebt = $opening.Notes
    $ablDraw = [decimal]0
    $securedRate = [decimal]0.060
    $leaseDebt = $opening.FinanceLease
    $leaseFee = $financeLeaseRate
    $refi = [decimal]$case.Refi + [decimal]$p.BorrowRate
    $ppe = $opening.PPE
    $equity = $opening.Equity
    $netWC = $opening.NetWC
    $df = [decimal]1
    $pv = [decimal]0
    $taxRate = [decimal]$p.Tax
    $perpetualR = if ($ID -eq 'A') { DMax $DiscountRate ([decimal]$p.TerminalRA) } else { $DiscountRate }
    $reinvestmentShare = [decimal]$p.Growth / $perpetualR
    $transitionCapex = [decimal[]]@(0,0,0,0,0,0,0,0.30,0.65,1)
    $interestCarry = [decimal]0
    $rows = foreach ($row in $schedule) {
        $year = $row.Year
        if ($HoldRatios -and $year -gt 7) {
            foreach ($line in $fixedLine) { $row[$line] = $hold[$line] * $row.Revenue / $hold.Revenue }
        }
        $newWC = $row.AR + $row.Inventory + $row.Prepaid - $row.AP - $row.Accrual
        $wcInvestment = $newWC - $netWC
        $ebit = $row.Revenue - $row.Merch - $row.Buying - $row.Selling - $row.Marketing - $row.GA - $row.Closing
        $growthRenewal = [decimal]0
        if (-not $HoldRatios) {
            $physicalNet = $row.Capex - $row.DA + $wcInvestment + $row.OtherReinvestment
            $sustainableNet = $reinvestmentShare * $ebit * (1 - $taxRate)
            $growthRenewal = (DMax 0 ($sustainableNet - $physicalNet)) * $transitionCapex[$year-1]
        }
        $totalCapex = $row.Capex + $growthRenewal
        $netInvestment = $totalCapex - $row.DA + $wcInvestment + $row.OtherReinvestment
        $ebitdar = $ebit + $row.DA + $row.Rent
        $interest = $leaseDebt * $leaseFee + $ablDraw * $securedRate + (DMax 0 ($ablFee - $ablDraw * [decimal]0.003))
        $due = [decimal]0
        foreach ($tranche in $tranches) {
            $interest += $tranche.Balance * $tranche.Coupon
            if ($tranche.Due -eq $year) { $due += $tranche.Balance }
        }
        $requiredRepay = [decimal]$case.Paydown[$year-1]
        $interest += (DMax 0 ($due - $requiredRepay)) * $financeRefiCost
        $pretax = $ebit - $interest
        $taxable = $pretax
        if ($p.InterestTaxLimit) {
            # U.S. 163(j) cash tax proxy. The public filing does not provide entity-level ATI.
            $domesticATI = (DMax 0 ($ebit + $row.DA)) * [decimal]0.90
            $availableDeduction = $interestCarry + $interest
            $deductedInterest = DMin $availableDeduction ($domesticATI * [decimal]0.30)
            $interestCarry = $availableDeduction - $deductedInterest
            $taxable = $ebit - $deductedInterest
        }
        $tax = (DMax 0 $taxable) * $taxRate
        $ni = $pretax - $tax
        $statutoryBorrow = $opening.L * $netInvestment
        $collateral = $eligibility * ($row.AR * $securedReceivableAdvance +
            $row.Inventory * $inventoryNOLV * $securedInventoryAdvance)
        $ablRoom = (DMax 0 ((DMin $assetLienCapacityCap $collateral) - $letterOfCredit - $creditCashBuffer)) * [decimal]$p.LenderRoom
        $coverageRoom = DMax 0 ($ebitdar * [decimal]$case.MaxLeverage - $row.LeaseLiab - $noteDebt - $ablDraw)
        $availableNew = DMin (DMax 0 ($ablRoom - $ablDraw)) $coverageRoom
        if ($NoBorrow) { $availableNew = 0 }
        $fundingChange = DMin $statutoryBorrow $availableNew
        if ($fundingChange -gt 0) { $fundingChange = DMin $fundingChange $netInvestment }
        if ($requiredRepay -gt 0) { $fundingChange = DMin $fundingChange (-$requiredRepay) }
        $fundingChange = DMax $fundingChange (-$noteDebt - $ablDraw)
        $ablChange = if ($fundingChange -gt 0) { $fundingChange } else { -(DMin (-$fundingChange) $ablDraw) }
        if ($ablDraw -gt $ablRoom) { $ablChange = DMin $ablChange ($ablRoom - $ablDraw) }
        $noteChange = DMin 0 ($fundingChange - $ablChange)
        $leaseChange = -(DMin $leaseDebt $financeLeaseRunoff[$year-1])
        $netBorrowing = $noteChange + $ablChange + $leaseChange

        # Pay scheduled reductions from the maturing tranche first, then pro rata from ongoing notes.
        $repay = DMax 0 (-$noteChange)
        foreach ($tranche in $tranches) {
            if ($tranche.Due -eq $year) {
                $priority = DMin $repay $tranche.Balance
                $tranche.Balance -= $priority
                $repay -= $priority
                $tranche.Coupon = $refi
                $tranche.Due = $year + 7
            }
        }
        if ($repay -gt 0 -and $noteDebt -gt 0) {
            $stillOutstanding = $noteDebt + (DMin 0 $noteChange) + $repay
            if ($stillOutstanding -gt 0) {
                foreach ($tranche in $tranches) {
                    $tranche.Balance *= 1 - $repay / $stillOutstanding
                }
            }
        }
        $openingDebt = $noteDebt + $leaseDebt + $ablDraw
        $noteDebt += $noteChange
        $ablDraw += $ablChange
        $leaseDebt += $leaseChange
        $trancheTotal = [decimal]0
        foreach ($tranche in $tranches) { $trancheTotal += $tranche.Balance }
        Assert-Near $trancheTotal $noteDebt "$ID period $year principal roll"
        $ocf = $ni + $row.DA - $totalCapex - $wcInvestment - $row.OtherReinvestment + $netBorrowing
        $df /= 1 + $DiscountRate
        $pv += $df * $ocf

        $ppe += $totalCapex - $row.DA
        $equity += $ni - $ocf
        $assets = $opening.OperatingCash + $row.AR + $row.Inventory + $row.Prepaid + $ppe + $row.ROU + $opening.FixedAssets
        $liab = $row.AP + $row.Accrual + $row.LeaseLiab + $opening.FixedLiab + $noteDebt + $leaseDebt + $ablDraw
        Assert-Near $assets ($liab + $equity) "$ID period $year operating balance sheet"
        $netWC = $newWC
        [pscustomobject]@{
            ID=$ID; P=$year; End=$row.PeriodEnd; Revenue=$row.Revenue; Growth=$row.Growth
            PriorHolidayStub=$row.PriorHolidayStub; CurrentHolidayStub=$row.CurrentHolidayStub; FirstThreeQuarters=$row.FirstThreeQuarters
            Stores=$row.Store; Direct=$row.Direct; Wholesale=$row.Wholesale; Intl=$row.Intl
            StoreCount=$row.StoreCount; Openings=$row.Openings; StoreTrips=$row.StoreTraffic; StoreBasket=$row.StoreBasket
            StoreUnits=$row.StoreUnits; StorePrice=$row.StorePrice; SiteVisits=$row.SiteTraffic; Conversion=$row.Conversion
            DirectUnits=$row.DirectUnits; DirectPrice=$row.DirectPrice; WholesaleUnits=$row.WholesaleUnits
            WholesalePrice=$row.WholesalePrice; PartnerDoors=$row.IntlDoors; PartnerRetailPerDoor=$row.IntlRetailDoor
            RoyaltyRate=$row.Royalty; WholesalePerPartnerDoor=$row.IntlWholesaleDoor
            Product=$row.Merch; Buying=$row.Buying; Selling=$row.Selling; Marketing=$row.Marketing
            GA=$row.GA; SBC=$row.SBC; Closing=$row.Closing; EBIT=$ebit; Margin=$ebit/$row.Revenue
            Interest=$interest; Pretax=$pretax; Tax=$tax; InterestCarry=$interestCarry; NI=$ni
            DA=$row.DA; Capex=$totalCapex; PhysicalCapex=$row.Capex; SteadyStateGrowthCapex=$growthRenewal; WCInvestment=$wcInvestment; OtherReinvestment=$row.OtherReinvestment
            NetInvestment=$netInvestment; Borrowing=$netBorrowing; OwnerCF=$ocf; DF=$df; PV=$ocf*$df
            OpeningDebt=$openingDebt; Debt=$noteDebt+$leaseDebt+$ablDraw; ABL=$ablDraw; ABLCapacity=$ablRoom; DebtLeases=$leaseDebt; OperatingCash=$opening.OperatingCash
            AR=$row.AR; Inventory=$row.Inventory; Prepaid=$row.Prepaid; AP=$row.AP; Accrual=$row.Accrual
            WC=$newWC; PPE=$ppe; LeaseROU=$row.ROU; OpLease=$row.LeaseLiab; OtherAssets=$opening.FixedAssets
            OtherLiabilities=$opening.FixedLiab; Assets=$assets; Liabilities=$liab; Equity=$equity
            EBITDAR=$ebitdar; Leverage=($noteDebt+$leaseDebt+$ablDraw+$row.LeaseLiab)/$ebitdar; NewDebtRoom=$availableNew
        }
    }
    $lastRow = $rows[-1]
    $g = [decimal]$p.Growth
    if ($DiscountRate -le $g) { throw 'Invalid terminal discount and growth rates.' }
    $terminalR = $perpetualR
    $terminalRevenue = $lastRow.Revenue * (1 + $g)
    $terminalEBIT = $lastRow.EBIT * (1 + $g)
    $terminalDA = $lastRow.DA * (1 + $g)
    $terminalCapexRunRate = $lastRow.Capex * (1 + $g)
    $terminalNOPAT = $terminalEBIT * (1 - $taxRate)
    $terminalInterest = $ablDraw * $securedRate + (DMax 0 ($ablFee - $ablDraw * [decimal]0.003))
    foreach ($tranche in $tranches) {
        $terminalInterest += $tranche.Balance * $tranche.Coupon
        if ($tranche.Due -eq 11) { $terminalInterest += $tranche.Balance * $financeRefiCost }
    }
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTaxable = $terminalPretax
    if ($p.InterestTaxLimit) {
        $terminalDeduction = DMin $terminalInterest ((DMax 0 ($terminalEBIT + $terminalDA)) * [decimal]0.90 * [decimal]0.30)
        $terminalTaxable = $terminalEBIT - $terminalDeduction
    }
    $terminalNI = $terminalPretax - (DMax 0 $terminalTaxable) * $taxRate
    $reinvestmentShare = $g / $terminalR
    $terminalNet = $reinvestmentShare * $terminalNOPAT
    # The loan portion in perpetuity cannot expand debt/revenue or exceed coverage supported by lenders.
    $terminalBorrow = DMin ($opening.L * $terminalNet) ($lastRow.Debt * $g)
    $terminalCoverageRoom = ($lastRow.EBITDAR * [decimal]$case.MaxLeverage - $lastRow.OpLease) * (1 + $g) - $lastRow.Debt
    $terminalBorrow = DMin $terminalBorrow (DMax 0 $terminalCoverageRoom)
    $terminalBorrow = DMin $terminalBorrow (DMax 0 (($lastRow.ABLCapacity * (1 + $g)) - $lastRow.ABL))
    if ($NoBorrow) { $terminalBorrow = 0 }
    $ownerTerminal = $terminalNI - $terminalNet + $terminalBorrow
    $tv = $ownerTerminal / ($DiscountRate - $g)
    $pvTV = $df * $tv
    $raw = ($pv + $pvTV + $opening.ExcessNet) / $valuationShares
    return [pscustomobject]@{
        ID=$ID; Probability=$case.Probability; Value=(DMax 0 $raw); Raw=$raw; PVForecast=$pv; PVTerminal=$pvTV
        Excess=$opening.ExcessNet; EndGrowth=$lastRow.Growth; R=$terminalR; ReinvestmentShare=$reinvestmentShare
        TRevenue=$terminalRevenue; TEBIT=$terminalEBIT; TDA=$terminalDA; TCapexCheck=$terminalCapexRunRate
        TInterest=$terminalInterest; TNOPAT=$terminalNOPAT; TNI=$terminalNI; TNetInvestment=$terminalNet
        TBorrow=$terminalBorrow; TCF=$ownerTerminal; TV=$tv; Rows=$rows
    }
}

function Get-Weighted($p) {
    $sum = [decimal]0
    foreach ($id in @('A','B','C','D')) {
        $caseValue = Invoke-Case $id $p $rBase
        $sum += $caseValue.Value * $caseValue.Probability
    }
    return $sum
}

$inputs = $initial.Clone()
if (-not $KeepInitial) { foreach ($key in $finalOverride.Keys) { $inputs[$key] = $finalOverride[$key] } }
if ($Test) {
    if (-not $inputs.ContainsKey($Test)) { throw "Unknown sensitivity parameter $Test" }
    $inputs[$Test] = $Value
    [pscustomobject]@{Test=$Test; Input=$Value; Weighted=(Get-Weighted $inputs)}
    return
}

$base = @(foreach ($id in @('A','B','C','D')) { Invoke-Case $id $inputs $rBase })
$weighted = [decimal]0
foreach ($outcome in $base) { $weighted += $outcome.Value * $outcome.Probability }
$open = Get-Opening $inputs
$open | Out-String
$base | Select-Object ID,Probability,Value,Raw,PVForecast,PVTerminal,Excess,TNetInvestment,TBorrow,TCF,EndGrowth | Format-Table -AutoSize
Write-Output "Weighted per share: $weighted"
$sens = foreach ($id in @('A','B','C','D')) {
    $minus = Invoke-Case $id $inputs ($rBase - .01)
    $plus = Invoke-Case $id $inputs ($rBase + .01)
    $noBorrow = Invoke-Case $id $inputs $rBase -NoBorrow
    $held = Invoke-Case $id $inputs $rBase -HoldRatios
    [pscustomobject]@{ID=$id; Minus100bp=$minus.Value; Plus100bp=$plus.Value; NoNewBorrowing=$noBorrow.Value; HoldP7=$held.Value}
}
$sens | Format-Table -AutoSize
$ranges = if (-not $SkipRanges) {
    foreach ($key in $tests.Keys) {
        $parametersLow = $inputs.Clone()
        $parametersHigh = $inputs.Clone()
        $parametersLow[$key] = [decimal]$tests[$key][0]
        $parametersHigh[$key] = [decimal]$tests[$key][1]
        $low = Get-Weighted $parametersLow
        $high = Get-Weighted $parametersHigh
        [pscustomobject]@{
            Key=$key; LowInput=$parametersLow[$key]; HighInput=$parametersHigh[$key]
            LowValue=$low; HighValue=$high; Swing=[math]::Abs($high-$low)
        }
    }
}
$ranges | Sort-Object Swing -Descending | Format-Table -AutoSize

if ($Save) {
    $suffix = if ($KeepInitial) { 'initial' } else { 'final' }
    $base | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation "$PSScriptRoot/02-model-values-$suffix.csv"
    $sens | Export-Csv -NoTypeInformation "$PSScriptRoot/02-model-sensitivities-$suffix.csv"
    if ($ranges) { $ranges | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation "$PSScriptRoot/02-model-ranges-$suffix.csv" }
    ($base | Where-Object ID -ne 'D').Rows | Export-Csv -NoTypeInformation "$PSScriptRoot/02-model-schedules-$suffix.csv"
    $open | ConvertTo-Json | Set-Content -Encoding utf8 "$PSScriptRoot/02-model-opening-$suffix.json"
}










