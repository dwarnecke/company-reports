param([switch]$Screen,[switch]$Export,[switch]$Initial)
$ErrorActionPreference = 'Stop'

# USD millions unless specified. Anniversaries on December 4. Decimal literals throughout.
$valuationDate = [datetime]'2026-12-04'
$treasuryYield = 0.0508d
$equityRiskPremium = 0.0462d
$r = $treasuryYield + $equityRiskPremium
$shares = 12.166096d
$quarterEnd = @{
    Cash = 9.695d; Inventory = 80.254d; AR = 14.712d; OtherCurrent = 12.693d
    AP = 16.001d; Accruals = 16.433d; GiftCards = 13.822d; Deferred = 4.360d
    PPE = 80.427d; ROU = 123.877d; Lease = 129.431d
    DTA = 7.153d; OtherAssets = 4.805d; OtherLiability = 1.058d; Debt = 0d
}
$postQuarterBuybacks = 2.9d
$restrictedCashEstimate = 0.40d
$operatingCashFloor = 8d + $restrictedCashEstimate
$openingCash = $quarterEnd.Cash - $postQuarterBuybacks
$excess = [math]::Max(0d, $openingCash - $operatingCashFloor)
$cashAfterExcess = $openingCash - $excess
$openingFilm = 4d
$fixedOtherAssets = $quarterEnd.DTA + $quarterEnd.OtherAssets - $openingFilm
$q4 = @{
    Retail = 120.950d; Commercial = 7.400d; Franchise = 1.046d
    EBIT = 8.876d; DA = 4.975d; Capex = 4.179d; Fraction = 0.65d
    LandedRate = 0.299d; FulfillRate = 0.030d; Rent = 12.35d; RentRate = 0.018d
    Labor = 25.6d; DirectRate = 0.115d; CommercialCost = 0.48d; FranchiseCost = 0.72d
}
$base = @{
    G = 0.025d; IncrementalROIC = 0.16d; BasketGrowth = 0.021d
    MerchandiseShift = 0d; HQShift = 0d; LaborInflation = 0.024d
    RentInflation = 0.021d; PartnerUnitShift = 0d; WebShift = 0d
    InventoryOpening = 0.49d; Maintenance = 0.031d; DAratio = 0.033d; TaxRate = 0.245d
    Trough = 0.08d; DistressBrand = 8d; DistressInventoryRecovery = 0.55d
}
# The initial case is retained for reproducibility when the evidence review changes an input.
if (-not $Initial) {
    $base.LaborInflation = 0.028d
}
$scenarios = [ordered]@{
    A = @{
        Name = 'Durable Workshops'; Probability = 0.55d; Moat = $true
        Shops = @(379,384,390,394,398,402,406,410,414,418)
        VisitsK = @(40d,40.4d,40.6d,40.9d,40d,39.6d,39.3d,39.0d,38.8d,38.7d)
        Conversion = @(0.660d,0.660d,0.662d,0.662d,0.662d,0.662d,0.662d,0.662d,0.662d,0.662d)
        Ticket = 40d; Web = @(57,57,58,60,61,61,62,62,63,64)
        Partners = @(190,205,221,232,241,254,265,277,287,297)
        ReorderUnits = @(9100,9800,10400,10800,11100,11300,11500,11500,11500,11500)
        WholesaleOther = @(9,10,11,12,12,13,15,17,19,21)
        Fran = @(133,143,156,166,176,185,195,204,212,220)
        FranSales = @(0.30d,0.31d,0.32d,0.33d,0.34d,0.36d,0.38d,0.40d,0.42d,0.44d)
        HQ = @(86,88,90,92,94,97,100,102,104,106)
        LandedFrom = 0.294d; LandedTo = 0.284d; DirectFrom = 0.118d; DirectTo = 0.108d
        CommercialFrom = 0.50d; CommercialTo = 0.50d; FranFrom = 0.71d; FranTo = 0.69d
        InventoryTo = 0.46d; LaborScale = 1d
    }
    B = @{
        Name = 'Partner Breakout'; Probability = 0.20d; Moat = $true
        Shops = @(382,391,404,417,430,443,455,466,474,480)
        VisitsK = @(40d,40.5d,41d,41.5d,41d,41.1d,41.4d,41.6d,41.8d,41.85d)
        Conversion = @(0.66d,0.662d,0.663d,0.664d,0.665d,0.666d,0.667d,0.668d,0.669d,0.669d)
        Ticket = 40d; Web = @(60,62,65,66,67,67,68,69,70,71)
        Partners = @(195,231,293,363,423,478,532,580,619,650)
        ReorderUnits = @(10100,11400,13000,14400,14800,15200,15700,16100,16300,16300)
        WholesaleOther = @(11,12,12,13,15,17,21,24,28,30)
        Fran = @(136,156,180,208,229,249,271,291,309,325)
        FranSales = @(0.34d,0.39d,0.45d,0.50d,0.59d,0.64d,0.70d,0.75d,0.81d,0.87d)
        HQ = @(88,94,104,114,124,134,143,151,156,160)
        LandedFrom = 0.294d; LandedTo = 0.280d; DirectFrom = 0.118d; DirectTo = 0.105d
        CommercialFrom = 0.50d; CommercialTo = 0.54d; FranFrom = 0.71d; FranTo = 0.68d
        InventoryTo = 0.49d; LaborScale = 1.015d
    }
    C = @{
        Name = 'Occasion Erosion'; Probability = 0.20d; Moat = $false
        Shops = @(376,367,355,344,335,328,323,319,316,314)
        VisitsK = @(41d,40d,39.2d,38d,38d,36.8d,35.4d,34.8d,34.7d,34.85d)
        Conversion = @(0.630d,0.629d,0.627d,0.626d,0.625d,0.625d,0.625d,0.625d,0.625d,0.625d)
        Ticket = 38d; Web = @(53,49,46,45,43,41,39,38,38,38)
        Partners = @(182,178,175,169,165,160,157,155,155,155)
        ReorderUnits = @(9400,9700,10200,10500,11000,11000,11000,11000,11100,11200)
        WholesaleOther = @(8,8,8,8,8,8,8,8,8,8)
        Fran = @(126,127,128,128,128,127,126,125,125,125)
        FranSales = @(0.32d,0.34d,0.36d,0.37d,0.38d,0.39d,0.40d,0.41d,0.42d,0.43d)
        HQ = @(85,79,73,68,63,59,56,54,53,53)
        LandedFrom = 0.309d; LandedTo = 0.306d; DirectFrom = 0.122d; DirectTo = 0.116d
        CommercialFrom = 0.56d; CommercialTo = 0.56d; FranFrom = 0.73d; FranTo = 0.73d
        InventoryTo = 0.43d; LaborScale = 0.95d
    }
}
# Each range changes one input only. Offsets are applied to all outcomes unless stated.
$ranges = @(
    @{ Key='G'; Low=0.015d; High=0.0325d }
    @{ Key='IncrementalROIC'; Low=0.12d; High=0.22d }
    @{ Key='BasketGrowth'; Low=0.010d; High=0.031d }
    @{ Key='MerchandiseShift'; Low=-0.015d; High=0.022d }
    @{ Key='HQShift'; Low=-8d; High=14d }
    @{ Key='LaborInflation'; Low=0.016d; High=0.039d }
    @{ Key='RentInflation'; Low=0.012d; High=0.032d }
    @{ Key='PartnerUnitShift'; Low=-0.20d; High=0.13d }
    @{ Key='WebShift'; Low=-0.16d; High=0.16d }
    @{ Key='InventoryOpening'; Low=0.43d; High=0.57d }
    @{ Key='Maintenance'; Low=0.024d; High=0.038d }
    @{ Key='DAratio'; Low=0.029d; High=0.036d }
    @{ Key='TaxRate'; Low=0.225d; High=0.265d }
    @{ Key='Trough'; Low=0.05d; High=0.13d }
    @{ Key='DistressBrand'; Low=0d; High=20d }
    @{ Key='DistressInventoryRecovery'; Low=0.40d; High=0.851d }
)
$distress = @{
    Probability=0.05d; Period=4; Cash=3d; Inventory=60d
    AR=12d; ARRecovery=0.75d; OtherCurrent=10d; OtherCurrentRecovery=0.10d
    PPE=65d; PPERecovery=0.40d; SeniorDraw=18d; TradeEtc=29d; Leases=27d; WindDown=13d
}
$openingNWC = $quarterEnd.Inventory + $quarterEnd.AR + $quarterEnd.OtherCurrent -
    $quarterEnd.AP - $quarterEnd.Accruals - $quarterEnd.GiftCards - $quarterEnd.Deferred
$openingAssets = 333.616d - $postQuarterBuybacks - $excess
$openingLiabs = 181.105d
$openingEquity = $openingAssets - $openingLiabs
$openingInvestedCapital = 333.616d - $openingLiabs + $quarterEnd.Debt
$leverage = $quarterEnd.Debt / $openingInvestedCapital
$commitmentFee = 40d * 0.002d
$cashDebtRate = 0.07d
$prefade = 7

if ((121d / (1.1d * 1.1d)) -ne 100d) { throw 'Discount check failed.' }
if (($scenarios.A.Probability + $scenarios.B.Probability + $scenarios.C.Probability + $distress.Probability) -ne 1d) { throw 'Probability check failed.' }

function Value-GoingConcern($s, $p, [decimal]$rate, [switch]$NoBorrow, [switch]$Freeze) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $pv = 0d
    $discount = 1d
    $ticket = [decimal]$s.Ticket
    $wholePrice = 13d
    $unitRent = 0.125d
    $unitLabor = 0.237d
    $oldPPE = $quarterEnd.PPE
    $oldNWC = $openingNWC
    $oldCash = $cashAfterExcess
    $oldFilm = $openingFilm
    $oldEquity = $openingEquity
    $debt = $quarterEnd.Debt
    $prevRevenue = 0d
    $newLossCarry = 0d
    $borrowShare = $leverage
    if ($NoBorrow) { $borrowShare = 0d }
    for ($i = 0; $i -lt 10; $i++) {
        $weight = [decimal]$i / 9d
        $shops = [decimal]$s.Shops[$i]
        $partners = [decimal]$s.Partners[$i]
        $franchisees = [decimal]$s.Fran[$i]
        $lastShops = 380d
        $lastPartners = 180d
        $lastFranchisees = 123d
        if ($i -gt 0) {
            $lastShops = [decimal]$s.Shops[$i - 1]
            $lastPartners = [decimal]$s.Partners[$i - 1]
            $lastFranchisees = [decimal]$s.Fran[$i - 1]
        }

        $shopSales = $shops * $s.VisitsK[$i] * $s.Conversion[$i] * $ticket / 1000d
        $webSales = [decimal]$s.Web[$i] * (1d + $weight * $p.WebShift)
        $repeat = $partners * $s.ReorderUnits[$i] * $wholePrice * (1d + $weight * $p.PartnerUnitShift) / 1000000d
        $fill = [math]::Max(0d, $partners - $lastPartners) * 0.035d
        $commercial = $repeat + $fill + [decimal]$s.WholesaleOther[$i]
        $franchise = $franchisees * ($s.FranSales[$i] * 0.05d + 0.016d) +
            [math]::Max(0d, $franchisees - $lastFranchisees) * 0.02d
        $cycleFactor = 1d
        if ($i -eq 3) { $cycleFactor = 1d - $p.Trough }
        $shopSales *= $cycleFactor
        $webSales *= $cycleFactor
        $retail = $shopSales + $webSales
        $commercial *= $cycleFactor
        $franchise *= $cycleFactor
        $revenue = $retail + $commercial + $franchise

        $landedRate = $s.LandedFrom + $weight * ($s.LandedTo - $s.LandedFrom + $p.MerchandiseShift)
        if ($i -eq 3) { $landedRate += 0.010d }
        $directRate = $s.DirectFrom + $weight * ($s.DirectTo - $s.DirectFrom)
        $commercialRate = $s.CommercialFrom + $weight * ($s.CommercialTo - $s.CommercialFrom)
        $franchiseRate = $s.FranFrom + $weight * ($s.FranTo - $s.FranFrom)
        $cost = [ordered]@{
            Landed=$retail*$landedRate; Fulfill=$retail*0.030d
            Rent=$shops*$unitRent+$retail*0.018d; Labor=$shops*$unitLabor*(1d+$weight*($s.LaborScale-1d))
            Direct=$retail*$directRate; Commercial=$commercial*$commercialRate
            Franchise=$franchise*$franchiseRate; HQ=[decimal]$s.HQ[$i]+$weight*$p.HQShift
        }
        $da = $revenue * $p.DAratio
        $capex = $retail * $p.Maintenance + $revenue * 0.015d +
            [math]::Max(0d, $shops - $lastShops) * 0.46d
        if ($i -eq 3) { $capex *= 0.88d }
        $film = 0.28d + $commercial * 0.003d
        if ($i -eq 0) {
            $nextQ4Retail = $retail * 0.280d
            $nextQ4Comm = $commercial * 0.260d
            $nextQ4Fran = $franchise * 0.280d
            $newQ4Costs = @{
                Landed=$nextQ4Retail*$landedRate; Fulfill=$nextQ4Retail*0.030d
                Rent=($shops*$unitRent/4d)+$nextQ4Retail*0.018d
                Labor=$cost.Labor*0.27d; Direct=$nextQ4Retail*$directRate
                Commercial=$nextQ4Comm*$commercialRate; Franchise=$nextQ4Fran*$franchiseRate
                HQ=$cost.HQ/4d
            }
            $currentQ4Costs = @{
                Landed=$q4.Retail*$q4.LandedRate; Fulfill=$q4.Retail*$q4.FulfillRate
                Rent=$q4.Rent+$q4.Retail*$q4.RentRate; Labor=$q4.Labor; Direct=$q4.Retail*$q4.DirectRate
                Commercial=$q4.Commercial*$q4.CommercialCost; Franchise=$q4.Franchise*$q4.FranchiseCost
            }
            $currentQ4Total = $q4.Retail + $q4.Commercial + $q4.Franchise
            $currentQ4HQ = $currentQ4Total - $q4.EBIT
            foreach ($item in $currentQ4Costs.Values) { $currentQ4HQ -= [decimal]$item }
            $currentQ4Costs.HQ = $currentQ4HQ
            foreach ($key in @($cost.Keys)) {
                $cost[$key] += $q4.Fraction * ($currentQ4Costs[$key] - $newQ4Costs[$key])
            }
            $retail += $q4.Fraction * ($q4.Retail - $nextQ4Retail)
            $commercial += $q4.Fraction * ($q4.Commercial - $nextQ4Comm)
            $franchise += $q4.Fraction * ($q4.Franchise - $nextQ4Fran)
            $revenue = $retail + $commercial + $franchise
            $da += $q4.Fraction * ($q4.DA - 0.25d*$da)
            $capex += $q4.Fraction * ($q4.Capex - 0.25d*$capex)
        }

        $ebit = $revenue
        foreach ($item in $cost.Values) { $ebit -= [decimal]$item }
        # A share of Commercial/Franchise expenses represents merchandise or fixtures.
        $inventoryBasis = $cost.Landed + $cost.Commercial * 0.81d + $cost.Franchise * 0.93d
        $inventoryFactor = $p.InventoryOpening + $weight * ($s.InventoryTo - $base.InventoryOpening)
        $inventory = $inventoryBasis * $inventoryFactor
        if ($i -eq 3) { $inventory += 5d }
        $ar = 0.012d*$retail + 0.26d*$commercial + 0.22d*$franchise
        $otherCurrent = 0.025d*$revenue
        $ap = 0.105d*$inventoryBasis
        $accruals = 0.038d*$revenue
        $gifts = 0.029d*$retail + 0.008d*$commercial
        $deferred = 0.0092d*$revenue
        $nwc = $inventory + $ar + $otherCurrent - $ap - $accruals - $gifts - $deferred
        if ($Freeze -and $i -ge $prefade) {
            $f = $rows[$prefade - 1]
            $ebit = $f.EBIT / $f.Revenue * $revenue
            $capex = $f.Capex / $f.Revenue * $revenue
            $da = $f.DA / $f.Revenue * $revenue
            $wcAdjustment = $f.NWC / $f.Revenue * $revenue - $nwc
            $inventory += $wcAdjustment
            $nwc += $wcAdjustment
        }
        $cash = $operatingCashFloor
        $deltaWC = $nwc - $oldNWC + $cash - $oldCash
        $netInvestment = $capex - $da + $deltaWC + $film
        $newBorrowing = $borrowShare * $netInvestment
        $interest = $debt * $cashDebtRate + $commitmentFee
        $pretax = $ebit - $interest
        $taxable = [math]::Max(0d, $pretax)
        $lossUsed = [math]::Min($newLossCarry, 0.8d*$taxable)
        $tax = ($taxable - $lossUsed)*$p.TaxRate
        $newLossCarry += [math]::Max(0d, -$pretax) - $lossUsed
        $netIncome = $pretax - $tax
        $owner = $netIncome - $netInvestment + $newBorrowing
        $discount *= 1d + $rate
        $pv += $owner / $discount

        $ppe = $oldPPE + $capex - $da
        $filmAssets = $oldFilm + $film
        $lease = $quarterEnd.Lease * $shops / 380d * $unitRent / 0.125d
        $rou = $lease + $quarterEnd.ROU - $quarterEnd.Lease
        $debt += $newBorrowing
        $assets = $cash + $inventory + $ar + $otherCurrent + $ppe + $filmAssets + $fixedOtherAssets + $rou
        $liabilities = $ap + $accruals + $gifts + $deferred + $lease + $quarterEnd.OtherLiability + $debt
        # Owner cash flow is paid out or, if negative, contributed. SBC is a cash-equivalent owner charge.
        $equity = $oldEquity + $netIncome - $owner
        $balanceCheck = $assets - $liabilities - $equity
        if ([math]::Abs($balanceCheck) -gt 0.000001d) { throw "Balance sheet residual $balanceCheck" }

        $growth = 0d
        if ($prevRevenue -gt 0d) { $growth = $revenue/$prevRevenue - 1d }
        $rows.Add([pscustomobject]@{
            P=$i+1; Date=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Shops=$shops; Partners=$partners; Franchisees=$franchisees; VisitsK=$s.VisitsK[$i]
            Conversion=$s.Conversion[$i]; Ticket=$ticket; WebRunRate=$webSales
            Retail=$retail; Commercial=$commercial; Franchise=$franchise; Revenue=$revenue; Growth=$growth
            Landed=$cost.Landed; Fulfill=$cost.Fulfill; Rent=$cost.Rent; Labor=$cost.Labor
            Direct=$cost.Direct; CommercialCost=$cost.Commercial; FranchiseCost=$cost.Franchise; HQ=$cost.HQ
            EBIT=$ebit; Margin=$ebit/$revenue; SBCMemo=0.0055d*$revenue; Interest=$interest; Pretax=$pretax; Tax=$tax
            TaxLossUsed=$lossUsed; EndingNewLoss=$newLossCarry; NetIncome=$netIncome; DA=$da; Capex=$capex; DeltaWC=$deltaWC; Film=$film; Borrow=$newBorrowing
            NetInvestment=$netInvestment; Owner=$owner; DiscountFactor=1d/$discount; PV=$owner/$discount
            Cash=$cash; Inventory=$inventory; AR=$ar; OtherCurrent=$otherCurrent; PPE=$ppe; ROU=$rou
            FilmAssets=$filmAssets; OtherAssets=$fixedOtherAssets; Assets=$assets
            AP=$ap; Accruals=$accruals; GiftCards=$gifts; Deferred=$deferred; Lease=$lease
            OtherLiability=$quarterEnd.OtherLiability; NWC=$nwc; Debt=$debt
            Liabilities=$liabilities; Equity=$equity; Check=$balanceCheck
        })

        $oldNWC = $nwc
        $oldPPE = $ppe
        $oldFilm = $filmAssets
        $oldCash = $cash
        $oldEquity = $equity
        $prevRevenue = $revenue
        $ticket *= 1d + $p.BasketGrowth
        $wholePrice *= 1.018d
        $unitRent *= 1d + $p.RentInflation
        $unitLabor *= 1d + $p.LaborInflation
    }
    $last = $rows[9]
    $growthMultiplier = 1d+$p.G
    $return = $rate
    if ($s.Moat) { $return = $p.IncrementalROIC }
    $termEBIT = $last.EBIT * $growthMultiplier
    $termNOPAT = $termEBIT * (1d-$p.TaxRate)
    $termInterest = $debt*$cashDebtRate + $commitmentFee*$growthMultiplier
    $termNet = ($termEBIT-$termInterest)*(1d-$p.TaxRate)
    $termInvestment = $p.G/$return*$termNOPAT
    $termOwner = $termNet-$termInvestment+$borrowShare*$termInvestment
    $terminal = $termOwner/($rate-$p.G)
    $pvTerm = $terminal/$discount
    $unfloored = ($pv+$pvTerm+$excess)/$shares
    return @{
        Rows=$rows; PVExplicit=$pv; PVTerminal=$pvTerm; Terminal=$terminal
        TermRevenue=$last.Revenue*$growthMultiplier; TermEBIT=$termEBIT; TermNOPAT=$termNOPAT
        TermNet=$termNet; TermInvestment=$termInvestment; TermOwner=$termOwner
        R=$return; ReinvestmentShare=$p.G/$return; Unfloored=$unfloored
        Value=[math]::Max(0d,$unfloored)
    }
}
function Value-Distress($p,[decimal]$rate,[switch]$NoBorrow) {
    $recoveries = $distress.Cash + $distress.Inventory*$p.DistressInventoryRecovery +
        $distress.AR*$distress.ARRecovery + $distress.OtherCurrent*$distress.OtherCurrentRecovery +
        $distress.PPE*$distress.PPERecovery + $p.DistressBrand
    $claims = $distress.SeniorDraw+$distress.TradeEtc+$distress.Leases+$distress.WindDown
    if ($NoBorrow) {
        $recoveries -= $distress.SeniorDraw
        $claims -= $distress.SeniorDraw
    }
    $discount = 1d
    for ($n = 0; $n -lt $distress.Period; $n++) { $discount *= 1d+$rate }
    $unfloored = ($recoveries-$claims)/$discount/$shares
    return @{ Recoveries=$recoveries; Claims=$claims; Unfloored=$unfloored; Value=[math]::Max(0d,$unfloored) }
}
function Value-Weighted($p) {
    $sum = (Value-Distress $p $r).Value * $distress.Probability
    foreach ($s in $scenarios.Values) { $sum += (Value-GoingConcern $s $p $r).Value * $s.Probability }
    return $sum
}

if ($Screen) {
    $results = foreach ($range in $ranges) {
        $candidate = $base.Clone()
        $candidate[$range.Key] = $range.Low
        $lowValue = Value-Weighted $candidate
        $candidate[$range.Key] = $range.High
        $highValue = Value-Weighted $candidate
        [pscustomobject]@{
            Key=$range.Key; Low=$range.Low; High=$range.High;
            LowValue=$lowValue; HighValue=$highValue; Span=[math]::Abs($highValue-$lowValue)
        }
    }
    $ordered = $results | Sort-Object Span -Descending
    if ($Export) { $ordered | Export-Csv -LiteralPath 02-model-assumption-screen.csv -NoTypeInformation }
    $ordered | Format-Table -AutoSize
    return
}

$summary = foreach ($id in $scenarios.Keys) {
    $s = $scenarios[$id]
    $value = Value-GoingConcern $s $base $r
    if ($Export) { $value.Rows | Export-Csv -LiteralPath "02-model-outcome-$id.csv" -NoTypeInformation }
    [pscustomobject]@{
        ID=$id; Name=$s.Name; Probability=$s.Probability; Value=$value.Value; Unfloored=$value.Unfloored
        PVExplicit=$value.PVExplicit; PVTerminal=$value.PVTerminal; Terminal=$value.Terminal
        P1=$value.Rows[0].Revenue; P5=$value.Rows[4].Revenue; P10=$value.Rows[9].Revenue
        P10Growth=$value.Rows[9].Growth; P10Margin=$value.Rows[9].Margin
        TermRevenue=$value.TermRevenue; TermEBIT=$value.TermEBIT; TermNOPAT=$value.TermNOPAT
        TermNet=$value.TermNet; TermInvestment=$value.TermInvestment; TermOwner=$value.TermOwner
        R=$value.R; ReinvestShare=$value.ReinvestmentShare
        Minus100=(Value-GoingConcern $s $base ($r-0.01d)).Value
        Plus100=(Value-GoingConcern $s $base ($r+0.01d)).Value
        NoBorrow=(Value-GoingConcern $s $base $r -NoBorrow).Value
        Freeze=(Value-GoingConcern $s $base $r -Freeze).Value
    }
}
$d = Value-Distress $base $r
$summary += [pscustomobject]@{
    ID='D'; Name='Financial Restructuring'; Probability=$distress.Probability; Value=$d.Value; Unfloored=$d.Unfloored
    Minus100=(Value-Distress $base ($r-0.01d)).Value
    Plus100=(Value-Distress $base ($r+0.01d)).Value; NoBorrow=(Value-Distress $base $r -NoBorrow).Value; Freeze=$d.Value
}
$weighted = 0d
foreach ($row in $summary) { $weighted += $row.Value*$row.Probability }
if ($Export) { $summary | Export-Csv -LiteralPath 02-model-valuations.csv -NoTypeInformation }
"r=$r g=$($base.G) shares=$shares L=$leverage excess=$excess cash=$openingCash NWC=$openingNWC investedCapital=$openingInvestedCapital"
"Distress proceeds=$($d.Recoveries) claims=$($d.Claims)"
$summary | Format-List
"Weighted value = $weighted"






