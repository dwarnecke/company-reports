param([switch]$WriteSchedules, [switch]$Screen, [switch]$BeforeEvidence)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if ($BeforeEvidence) { $assumptions.SellingErosion = '1' }

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') {
    throw 'Decimal arithmetic check failed'
}

function Get-OpeningBalance($a) {
    $homeCash = [decimal]$august.HomeCash - [decimal]$august.VIECash
    $securityBooks = [decimal]$a.PublicTech + [decimal]$a.PrivateTech + [decimal]$a.OtherSecurities
    $recourseDebt = [decimal]$august.Debt - [decimal]$august.NonrecourseNotes
    $invested = [decimal]$august.Common + [decimal]$august.Minority + $recourseDebt -
        ($homeCash - [decimal]$a.OperatingCash) - $securityBooks
    $debtChange = [decimal]$a.OctoberNotes - [decimal]$a.RevolverRepaid + [decimal]$a.TermDraw
    $depositChange = [decimal]$a.Q4DepositIncrease
    $wipRelease = [decimal]$a.Q4WipRelease
    $ppChange = [decimal]$a.Q4Capex - [decimal]$a.Q4DA
    $cash = $homeCash + [decimal]$a.Q4NetIncome - $ppChange + $wipRelease - $depositChange +
        $debtChange - [decimal]$a.NoteIssueCosts - [decimal]$a.Q4Dividends - [decimal]$a.Q4Buybacks
    $fixedInvestments = ([decimal]$a.PublicTech + [decimal]$a.PrivateTech * [decimal]$a.PrivateRecovery +
        [decimal]$a.OtherSecurities) * (1 - [decimal]$a.SecurityTaxReserve)
    $working = [decimal]$august.Wip - $wipRelease + [decimal]$august.Land +
        [decimal]$august.ControlInventory - [decimal]$august.ControlLiability +
        [decimal]$august.Deposits + $depositChange + [decimal]$august.Receivables -
        [decimal]$august.PayablesOther - [decimal]$august.NonrecourseNotes +
        [decimal]$august.FinanceAssets - [decimal]$august.FinanceLiab +
        [decimal]$august.MultifamilyAssets - [decimal]$august.MultifamilyLiab +
        [decimal]$august.OtherAssets - [decimal]$august.OtherLiab - $securityBooks
    $openingInvested = $invested - $wipRelease + $depositChange + $ppChange
    $openingPPE = [decimal]$august.PPE + $ppChange
    [pscustomobject]@{
        LatestInvested = $invested; L = $recourseDebt / $invested
        Debt = $recourseDebt + $debtChange; NCI = [decimal]$august.Minority
        OpeningInvested = $openingInvested; NWC = $working; PPE = $openingPPE
        OtherFixed = $openingInvested - $working - $openingPPE - [decimal]$a.OperatingCash
        Cash = $cash; Excess = $cash - [decimal]$a.OperatingCash + $fixedInvestments
        Marketable = $fixedInvestments
    }
}

function Get-FiscalRows($plan, $a, [string]$id) {
    $beginBacklog = [decimal]$season.AugustBacklog + $season.Q4Orders - $season.Q4Deliveries
    for ($i = 0; $i -lt 10; $i++) {
        $factor = 1 + [decimal]$i * [decimal]'0.023'
        $fade = [decimal]$i / 9
        $pace = [decimal]$plan.Pace[$i]
        $netPrice = [decimal]$plan.ListPrice[$i] - [decimal]$plan.Incentive[$i]
        $buildRate = [decimal]$plan.BuildRate[$i]
        $lot = [decimal]$plan.Site[$i] + [decimal]$plan.Fee[$i]
        $days = [decimal]$plan.Days[$i]
        $lotDeposit = [decimal]$plan.DepositPerSite[$i]
        $sellingFactor = [decimal]1
        if ($i -ge 2) {
            $pace *= [decimal]$a.Absorption
            $netPrice *= [decimal]$a.Pricing
            $buildRate *= [decimal]$a.BuildCost
            $lot *= [decimal]$a.LotCost
            $days *= [decimal]$a.WipDays
            $lotDeposit *= [decimal]$a.DepositDays
            $sellingFactor = [decimal]$a.Selling
            if ($id -eq 'B') { $sellingFactor *= [decimal]$a.SellingErosion }
        }
        $orders = [decimal]$plan.Community[$i] * $pace * 12
        $endBacklog = $orders * [decimal]$plan.BacklogMonths[$i] / 12
        $homes = ($orders + $beginBacklog - $endBacklog) * (1 - [decimal]$season.JVShare)
        $beginBacklog = $endBacklog
        $area = [decimal]2040 - [decimal]35 * $fade - ([decimal]$plan.SouthShift * 500 * $fade)
        $build = $buildRate * $area / 1000
        $homeRevenue = [decimal]0
        $homeCost = [decimal]0
        $regionData = [ordered]@{}
        foreach ($region in $regions) {
            $share = [decimal]$region.Mix
            $shift = [decimal]$plan.SouthShift * $fade
            if ($region.Name -eq 'West') { $share -= $shift }
            if ($region.Name -eq 'South Central') { $share += $shift }
            $closed = $homes * $share
            $revenue = $closed * $netPrice * [decimal]$region.Price / 1000
            $cost = $closed * (($build + $lot) * [decimal]$region.Cost + $plan.OtherUnit[$i]) / 1000
            $sell = ($revenue * [decimal]$narrow.SellingVariable +
                [decimal]$plan.SellingFixed[$i] * $share) * $sellingFactor
            $homeRevenue += $revenue
            $homeCost += $cost
            $regionData[$region.Name + 'Revenue'] = $revenue
            $regionData[$region.Name + 'Operating'] = $revenue - $cost - $sell
        }
        $regionalSelling = ($homeRevenue * [decimal]$narrow.SellingVariable + $plan.SellingFixed[$i]) * $sellingFactor
        $landRevenue = [decimal]$plan.LandRevenue[$i]
        $landMargin = [decimal]'0.08'
        if ($i -eq 4) { $landMargin = [decimal]'-0.10' }
        if ($i -eq 4 -and $id -eq 'B') { $landMargin = [decimal]'-0.15' }
        $urbanRevenue = [decimal]28 * $factor
        $urbanOperating = $urbanRevenue * [decimal]'0.08'
        $jvCash = [decimal]$plan.JVCash[$i]
        $hbOperating = $homeRevenue - $homeCost - $regionalSelling + $landRevenue * $landMargin +
            $urbanOperating + $jvCash

        $originations = $homeRevenue * ([decimal]$narrow.Eligible * [decimal]$a.Capture +
            [decimal]$narrow.ExternalOriginations) * [decimal]$narrow.LoanToPrice
        $loanStock = $originations * [decimal]$narrow.MortgageHoldDays / 365
        $warehouse = $loanStock * [decimal]$narrow.WarehouseAdvance
        $titleVolume = $homes * [decimal]$narrow.TitlePerClose
        $commercialFees = [decimal]$narrow.CommercialProduction * $factor * [decimal]$narrow.CommercialYield
        $fsRevenue = $originations * [decimal]$a.GainOnSale + $titleVolume * [decimal]$narrow.TitlePrice / 1000 +
            $commercialFees + $loanStock * [decimal]$narrow.LoanCarry
        $fsCost = $originations * [decimal]$narrow.MortgageCost +
            $titleVolume * [decimal]$narrow.TitleCost / 1000 + $commercialFees * [decimal]$narrow.CommercialCost +
            [decimal]$narrow.FinanceFixedCost * $factor + $warehouse * [decimal]$narrow.WarehouseCost
        $fsOperating = $fsRevenue - $fsCost
        $fsCapital = $loanStock - $warehouse + [decimal]$narrow.MortgageOtherCapitalFixed * $factor +
            $originations * [decimal]$narrow.MortgageOtherCapitalRate

        $mfSales = [decimal]$plan.MFSales[$i] * [decimal]$narrow.MFUnitPrice * $factor / 1000
        $mfCapital = [decimal]$narrow.MFOperatingBase * $factor + $mfSales * [decimal]$narrow.MFCapitalRate
        $mfRent = [decimal]32 * $factor
        $mfFees = $mfCapital * [decimal]$narrow.MFManageFeeRate
        $mfRevenue = $mfSales + $mfRent + $mfFees
        $saleMargin = [decimal]'0.085'
        if ($i -eq 4) { $saleMargin = [decimal]'-0.045' }
        $mfOperating = $mfSales * $saleMargin + $mfRent * (1 - [decimal]$narrow.MFRentExpense) +
            $mfFees * (1 - [decimal]$narrow.MFManagementExpense) - [decimal]$narrow.MFFixed * $factor
        $otherRevenue = ([decimal]78 - [decimal]36 * $fade) * $factor
        $otherOperating = -[decimal]$narrow.OtherBaseLoss * (1 - $fade * [decimal]'0.73') * $factor
        $totalRevenue = $homeRevenue + $landRevenue + $urbanRevenue + $fsRevenue + $mfRevenue + $otherRevenue
        $deals = [decimal]$plan.Deals[$i] * [decimal]$a.DealSpend
        $dealIntegration = $deals * [decimal]$a.DealCostRate
        $sbc = $totalRevenue * [decimal]$narrow.SBC
        $corporate = [decimal]$narrow.CorporateFixed * $factor +
            $totalRevenue * [decimal]$narrow.CorporateVariable +
            $homes * [decimal]$narrow.FoundationPerHome / 1000 + $sbc + $dealIntegration
        $ebit = $hbOperating + $fsOperating + $mfOperating + $otherOperating - $corporate

        $wip = $orders * ($homeCost / $homes) * [decimal]$narrow.WipExpenseFraction * $days / 365
        $lotBook = $orders * ($lot - [decimal]$plan.Fee[$i]) * [decimal]$plan.LandMonths[$i] / 12000 +
            $homeRevenue * [decimal]$narrow.ControlNetRatio
        $deposit = [decimal]$plan.Community[$i] * [decimal]$plan.SitesPerCommunity[$i] * $lotDeposit / 1000
        $otherWorking = $homeRevenue * ([decimal]$narrow.HBReceivables - [decimal]$narrow.HBPayables) +
            $mfCapital + [decimal]$narrow.OtherNet * $factor
        $line = [ordered]@{
            Community=[decimal]$plan.Community[$i]; Pace=$pace; Orders=$orders; Backlog=$endBacklog; Homes=$homes
            ASP=$homeRevenue * 1000 / $homes; Incentive=[decimal]$plan.ListPrice[$i] - $netPrice
            BuildRate=$buildRate; Area=$area; HardBuild=$build
            LotCost=$lot; OtherUnit=[decimal]$plan.OtherUnit[$i]; HomeRevenue=$homeRevenue
            HomeCost=$homeCost; RegionalSGA=$regionalSelling; HBOperating=$hbOperating
            LandOtherRevenue=$landRevenue + $urbanRevenue; LandOtherOperating=$landRevenue * $landMargin + $urbanOperating + $jvCash
            MortgageOriginations=$originations; LoanStock=$loanStock; Warehouse=$warehouse; Title=$titleVolume
            FSRevenue=$fsRevenue; FSOperating=$fsOperating; MFRevenue=$mfRevenue; MFOperating=$mfOperating
            OtherRevenue=$otherRevenue; OtherOperating=$otherOperating; Corporate=$corporate; SBC=$sbc
            Revenue=$totalRevenue; EBIT=$ebit; Capex=$totalRevenue * [decimal]$a.Capex
            DA=$totalRevenue * [decimal]$a.DA; Deals=$deals; Wip=$wip; LotBook=$lotBook
            Deposits=$deposit; FSCapital=$fsCapital; OtherWorking=$otherWorking
            Credit=[decimal]$incomeTaxCredit[$i] + $taxLossUse[$i]
        }
        foreach ($entry in $regionData.GetEnumerator()) { $line[$entry.Key] = $entry.Value }
        [pscustomobject]$line
    }
}

function Get-OwnerValue($plan, $a, [string]$id, [decimal]$discount,
    [switch]$NoBorrow, [switch]$HoldRatios) {
    $opening = Get-OpeningBalance $a
    $debt = $opening.Debt
    $common = $opening.OpeningInvested - $debt - $opening.NCI
    $lev = $opening.L
    if ($NoBorrow) { $lev = 0 }
    $operatingCash = [decimal]$a.OperatingCash
    $nwc = $opening.NWC
    $ppe = $opening.PPE
    $fixed = $opening.OtherFixed
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $operations = @(Get-FiscalRows $plan $a $id)
    $periods = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = [decimal]0
    $fadeIndex = $narrow.DiscountFadeYear - 1
    $freeze = $operations[$fadeIndex]
    $balanceKeys = 'Wip','LotBook','Deposits','FSCapital','OtherWorking','LoanStock','Warehouse','Backlog','Community'
    $perUnitKeys = 'ASP','Pace','Incentive','BuildRate','Area','HardBuild','LotCost','OtherUnit'
    for ($i = 0; $i -lt 10; $i++) {
        $fiscal = $operations[$i]
        $row = [ordered]@{P=$i+1}
        foreach ($property in $fiscal.PSObject.Properties) {
            $key = $property.Name
            $value = [decimal]$property.Value
            if ($i -eq 0) {
                $next = [decimal]$operations[1].$key
                if ($key -in $balanceKeys -or $key -in $perUnitKeys) {
                    $value += ($next - $value) * 4 / 366
                } else {
                    $value = $value * 361 / 365 + $next * 4 / 366
                }
            }
            if ($HoldRatios -and $i -gt $fadeIndex -and
                $key -in @('EBIT','Capex','DA','Wip','LotBook','Deposits','FSCapital','OtherWorking')) {
                $value = [decimal]$freeze.$key / $freeze.Revenue * $fiscal.Revenue
            }
            $row[$key] = $value
        }
        $totalWorking = $row.Wip + $row.LotBook + $row.Deposits + $row.FSCapital + $row.OtherWorking
        $changeWorking = $totalWorking - $nwc
        $netInvest = $row.Capex - $row.DA + $changeWorking + $row.Deals
        $netBorrow = $lev * $netInvest
        if ($netBorrow -lt -$debt) { $netBorrow = -$debt }
        $interestRate = [decimal]$a.DebtRate
        if ($i -eq 0) { $interestRate -= [decimal]'0.003' }
        if ($i -ge 2 -and $id -eq 'B') { $interestRate += [decimal]'0.006' }
        if ($i -ge 2 -and $id -eq 'C') { $interestRate += [decimal]'0.002' }
        $interest = $debt * $interestRate
        $pretax = $row.EBIT - $interest
        $tax = [Math]::Max([decimal]0, $pretax * [decimal]$a.Tax - $row.Credit)
        $afterTax = $pretax - $tax
        $minority = [Math]::Max([decimal]0, $afterTax) * [decimal]$narrow.Nci
        $net = $afterTax - $minority
        $owner = $net - $netInvest + $netBorrow
        $discountFactor /= 1 + $discount
        $pv += $owner * $discountFactor
        $common += $net - $owner
        $debt += $netBorrow
        $ppe += $row.Capex - $row.DA
        $fixed += $row.Deals
        $nwc = $totalWorking
        $assets = $operatingCash + $nwc + $ppe + $fixed
        $claims = $debt + $common + $opening.NCI
        if ([Math]::Abs($assets - $claims) -gt [decimal]'0.000001') {
            throw "Balance sheet mismatch for $id in period $($i+1): $assets versus $claims"
        }
        $revenueGrowth = [decimal]0
        if ($priorRevenue -gt 0) { $revenueGrowth = $row.Revenue / $priorRevenue - 1 }
        $row.Growth = $revenueGrowth
        $row.Margin = $row.EBIT / $row.Revenue
        $row.InterestRate = $interestRate
        $row.Interest = $interest
        $row.Tax = $tax
        $row.NetIncome = $net
        $row.MinorityIncome = $minority
        $row.WorkingChange = $changeWorking
        $row.NWC = $nwc
        $row.Investment = $netInvest
        $row.Borrow = $netBorrow
        $row.Owner = $owner
        $row.PV = $owner * $discountFactor
        $row.PPE = $ppe
        $row.Fixed = $fixed
        $row.Invested = $assets
        $row.Debt = $debt
        $row.Common = $common
        $row.Error = $assets - $claims
        $priorRevenue = $row.Revenue
        $periods.Add([pscustomobject]$row)
    }
    $last = $periods[9]
    $g = [decimal]$a.Growth
    $ret = $discount
    if ($plan.Moat) { $ret = [decimal]$a.MoatReturn }
    if ($discount -le $g) { throw 'Discount rate must exceed terminal growth' }
    $terminalEBIT = $last.EBIT * (1 + $g)
    $terminalCredits = $last.Credit * (1 + $g)
    $terminalInterest = $last.Debt * $last.InterestRate
    $nopat = $terminalEBIT - [Math]::Max([decimal]0, $terminalEBIT * [decimal]$a.Tax - $terminalCredits)
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = [Math]::Max([decimal]0, $terminalPretax * [decimal]$a.Tax - $terminalCredits)
    $terminalNet = ($terminalPretax - $terminalTax) * (1 - [decimal]$narrow.Nci)
    $terminalInvest = $g / $ret * $nopat
    $terminalDA = $last.DA * (1 + $g)
    $terminalCapex = $last.Capex * (1 + $g)
    $terminalWorking = $last.NWC * $g
    $terminalOther = $terminalInvest - ($terminalCapex - $terminalDA + $terminalWorking)
    $terminalBorrow = $lev * $terminalInvest
    $terminalOwner = $terminalNet - $terminalInvest + $terminalBorrow
    $terminalPV = $terminalOwner / ($discount - $g) * $discountFactor
    $unfloored = ($pv + $terminalPV + $opening.Excess) / [decimal]$a.Shares
    [pscustomobject]@{
        Id=$id; Name=$plan.Name; Probability=[decimal]$plan.Probability; Periods=$periods
        PV=$pv; TerminalPV=$terminalPV; Excess=$opening.Excess; Raw=$unfloored
        Value=[Math]::Max([decimal]0,$unfloored); R=$ret; Reinvest=$g/$ret
        TermRevenue=$last.Revenue*(1+$g); TermEBIT=$terminalEBIT; TermInterest=$terminalInterest
        TermNOPAT=$nopat; TermNet=$terminalNet; TermInvest=$terminalInvest
        TermDA=$terminalDA; TermCapex=$terminalCapex; TermWorking=$terminalWorking; TermOther=$terminalOther
        TermBorrow=$terminalBorrow; TermOwner=$terminalOwner
        Balance=$opening
    }
}

function Get-Recovery($a, [decimal]$discount) {
    # August carrying amounts and recovery rates at a representative year-5 restructuring.
    $sale = [ordered]@{
        Cash = [decimal]$august.HomeCash - [decimal]$august.VIECash
        Receivables = [decimal]$august.Receivables * [decimal]'0.75'
        WIP = ([decimal]$august.Wip - [decimal]$august.VIEWip) * [decimal]$a.RecoveryWip
        OwnedLand = ([decimal]$august.Land - [decimal]$august.VIELand) * [decimal]'0.45'
        ControlledInventory = ([decimal]$august.ControlInventory - [decimal]$august.VIEControl) * [decimal]'0.50'
        Deposits = ([decimal]$august.Deposits - [decimal]$august.VIEDeposits) * [decimal]$a.RecoveryDeposits
        Finance = [decimal]$august.FinanceAssets * [decimal]'0.70'
        MultifamilyAndOther = ([decimal]$august.MultifamilyAssets - [decimal]$august.VIEMultifamily +
            [decimal]$august.OtherAssets) * [decimal]'0.48'
        RemainingHomeAssets = [decimal]'3274.277' * [decimal]'0.28'
    }
    $proceeds = [decimal]0
    foreach ($entry in $sale.GetEnumerator()) { $proceeds += $entry.Value }
    $costs = $proceeds * [decimal]'0.075'
    $claims = [decimal]$august.Liabilities - [decimal]$august.NonrecourseVIELiabilities +
        [decimal]$a.TermDraw + [decimal]$a.DistressDrawUsed + [decimal]$august.Minority
    $residual = $proceeds - $costs - $claims
    $factor = [decimal]1
    for ($i = 0; $i -lt 5; $i++) { $factor /= 1 + $discount }
    $raw = $residual * $factor / [decimal]$a.Shares
    [pscustomobject]@{
        Id='D'; Name='Liquidity-Driven Restructuring'; Probability=[decimal]'0.05'
        Proceeds=$proceeds; Costs=$costs; Claims=$claims; Residual=$residual
        Raw=$raw; Value=[Math]::Max([decimal]0,$raw); Recovery=$sale
    }
}

function Get-Portfolio($a, [decimal]$shift=0, [switch]$NoBorrow, [switch]$HoldRatios) {
    $rate = [decimal]$a.Treasury + [decimal]$a.ERP + $shift
    $pieces = foreach ($id in $plans.Keys) {
        Get-OwnerValue $plans[$id] $a $id $rate -NoBorrow:$NoBorrow -HoldRatios:$HoldRatios
    }
    $pieces = @($pieces) + @(Get-Recovery $a $rate)
    $total = [decimal]0
    $prob = [decimal]0
    foreach ($piece in $pieces) {
        $total += $piece.Probability * $piece.Value
        $prob += $piece.Probability
    }
    if ($prob -ne 1) { throw 'Probabilities must sum to one' }
    [pscustomobject]@{Pieces=$pieces; Rate=$rate; Total=$total}
}

function Format-Grid($lines, [string]$title, $rows, [string[]]$labels, [string[]]$keys, [string[]]$formats) {
    $lines.Add("### $title")
    $lines.Add('')
    $lines.Add('| ' + ($labels -join ' | ') + ' |')
    $lines.Add('| ' + ((@('---') * $labels.Count) -join ' | ') + ' |')
    foreach ($row in $rows) {
        $cells = for ($j=0; $j -lt $keys.Count; $j++) {
            $formats[$j] -f $row.($keys[$j])
        }
        $lines.Add('| ' + ($cells -join ' | ') + ' |')
    }
    $lines.Add('')
}

$base = Get-Portfolio $assumptions
$minus = Get-Portfolio $assumptions ([decimal]'-0.01')
$plus = Get-Portfolio $assumptions ([decimal]'0.01')
$none = Get-Portfolio $assumptions -NoBorrow
$stuck = Get-Portfolio $assumptions -HoldRatios
$opening = $base.Pieces[0].Balance
$summary = for ($i=0; $i -lt 4; $i++) {
    $piece = $base.Pieces[$i]
    [pscustomobject]@{
        ID=$piece.Id; Probability=$piece.Probability; Unfloored=$piece.Raw; Value=$piece.Value
        Minus100=$minus.Pieces[$i].Value; Plus100=$plus.Pieces[$i].Value
        NoBorrow=$none.Pieces[$i].Value; Freeze=$stuck.Pieces[$i].Value
    }
}

'Rate {0:P4}; opening cash {1:N3}; excess {2:N3}; L {3:P6}; weighted value {4:N4}' -f
    $base.Rate, $opening.Cash, $opening.Excess, $opening.L, $base.Total
$summary | Format-Table -AutoSize

if ($Screen) {
    $screening = foreach ($bound in $ranges) {
        $low = [ordered]@{}
        $high = [ordered]@{}
        foreach ($key in $assumptions.Keys) { $low[$key]=$assumptions[$key]; $high[$key]=$assumptions[$key] }
        $low[$bound.Key] = $bound.Low
        $high[$bound.Key] = $bound.High
        $lowValue = (Get-Portfolio $low).Total
        $highValue = (Get-Portfolio $high).Total
        [pscustomobject]@{
            Key=$bound.Key; Driver=$bound.Driver; Low=$bound.Low; High=$bound.High
            LowValue=$lowValue; HighValue=$highValue; Swing=[Math]::Abs($highValue-$lowValue)
        }
    }
    $screening = $screening | Sort-Object Swing -Descending
    $screening | Format-Table -AutoSize
    $screenLines = [System.Collections.Generic.List[string]]::new()
    Format-Grid $screenLines 'One-at-a-time weighted value screen' $screening @('Input','Driver','Low','High','Low value','High value','Swing') @('Key','Driver','Low','High','LowValue','HighValue','Swing') @('{0}','{0}','{0}','{0}','{0:F2}','{0:F2}','{0:F2}')
    $screenFile = '02-model-screen.md'
    if ($BeforeEvidence) { $screenFile = '02-model-screen-before.md' }
    $screenLines | Set-Content -LiteralPath (Join-Path $PSScriptRoot $screenFile) -Encoding UTF8
}

if ($WriteSchedules) {
    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.Add(('# Lennar schedules. Weighted value ${0:F2} per share' -f $base.Total))
    $lines.Add('')
    $lines.Add(('Opening cash {0:F3}, excess assets {1:F3}, invested capital {2:F3}, working capital {3:F3}, PP&E {4:F3}, long-lived other {5:F3}, debt {6:F3}, noncontrolling interests {7:F3}' -f $opening.Cash,$opening.Excess,$opening.OpeningInvested,$opening.NWC,$opening.PPE,$opening.OtherFixed,$opening.Debt,$opening.NCI))
    $lines.Add('')
    foreach ($piece in $base.Pieces[0..2]) {
        $lines.Add(('## {0}. {1}' -f $piece.Id,$piece.Name))
        $lines.Add('')
        $lines.Add(('PV explicit {0:F2}, PV terminal {1:F2}, raw value and floored value {2:F2} and {3:F2}, R {4:P2}, terminal reinvestment rate {5:P2}' -f $piece.PV,$piece.TerminalPV,$piece.Raw,$piece.Value,$piece.R,$piece.Reinvest))
        $marginSum = [decimal]0
        foreach ($period in $piece.Periods) { $marginSum += $period.Margin }
        $lines.Add(('Final growth {0:P2}, A10 average operating margin {1:P2}, P4 to P5 revenue change {2:P2}.' -f $piece.Periods[9].Growth,($marginSum / 10),($piece.Periods[4].Revenue / $piece.Periods[3].Revenue - 1)))
        $lines.Add('')
        Format-Grid $lines 'Volumes, pricing and revenue' $piece.Periods @('P','Communities','Pace','Closings','Net ASP','Revenue E','Central','South C','West','Other HB and lots','FS','MF','Other','Total') @('P','Community','Pace','Homes','ASP','EastRevenue','CentralRevenue','South CentralRevenue','WestRevenue','LandOtherRevenue','FSRevenue','MFRevenue','OtherRevenue','Revenue') @('{0}','{0:F0}','{0:F2}','{0:F0}','{0:F1}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}')
        Format-Grid $lines 'Operating costs and income' $piece.Periods @('P','Hard build per home','Lot per home','Other per home','Home SG&A','HB EBIT','FS EBIT','MF EBIT','Other EBIT','Corporate','SBC in corporate','EBIT','Margin','Interest','Tax','NCI income','NI common') @('P','HardBuild','LotCost','OtherUnit','RegionalSGA','HBOperating','FSOperating','MFOperating','OtherOperating','Corporate','SBC','EBIT','Margin','Interest','Tax','MinorityIncome','NetIncome') @('{0}','{0:F1}','{0:F1}','{0:F1}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:P2}','{0:F0}','{0:F0}','{0:F0}','{0:F0}')
        Format-Grid $lines 'Cash flows and operating balance sheet' $piece.Periods @('P','WIP','Lot inventory','Deposits','FS net','Other WC net','NWC','PP&E','Other LT','IC','Debt','Common','WC use','D&A','Capex','M&A','Net borrowing','Owner CF','PV') @('P','Wip','LotBook','Deposits','FSCapital','OtherWorking','NWC','PPE','Fixed','Invested','Debt','Common','WorkingChange','DA','Capex','Deals','Borrow','Owner','PV') @('{0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}','{0:F0}')
        $lines.Add(('P11 revenue {0:F0}, EBIT {1:F0}, interest {2:F0}, NOPAT {3:F0}, net to common {4:F0}, reinvestment {5:F0}, borrowing {6:F0}, owner cash {7:F0}.' -f $piece.TermRevenue,$piece.TermEBIT,$piece.TermInterest,$piece.TermNOPAT,$piece.TermNet,$piece.TermInvest,$piece.TermBorrow,$piece.TermOwner))
        $lines.Add(('P11 capex {0:F0}, D&A {1:F0}, working capital use {2:F0}, other reinvestment {3:F0}.' -f $piece.TermCapex,$piece.TermDA,$piece.TermWorking,$piece.TermOther))
        $lines.Add('')
    }
    $d=$base.Pieces[3]
    $lines.Add(('D gross realizations {0:F2}, costs {1:F2}, claims {2:F2}, shortfall {3:F2}, unfloored PV/share {4:F2}, floored {5:F2}.' -f $d.Proceeds,$d.Costs,$d.Claims,$d.Residual,$d.Raw,$d.Value))
    $recoveryRows = foreach ($entry in $d.Recovery.GetEnumerator()) {
        [pscustomobject]@{Bucket=$entry.Key; Recovery=$entry.Value}
    }
    Format-Grid $lines 'Distressed realizations' $recoveryRows @('Bucket','Gross recovery') @('Bucket','Recovery') @('{0}','{0:F2}')
    $lines.Add('')
    Format-Grid $lines 'Sensitivities' $summary @('ID','Probability','Raw','Base','Minus 100 bp','Plus 100 bp','No borrowing','Pre-fade ratios') @('ID','Probability','Unfloored','Value','Minus100','Plus100','NoBorrow','Freeze') @('{0}','{0:F2}','{0:F2}','{0:F2}','{0:F2}','{0:F2}','{0:F2}','{0:F2}')
    $fileName = '02-model-schedules.md'
    if ($BeforeEvidence) { $fileName = '02-model-schedules-before.md' }
    $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot $fileName) -Encoding UTF8
}
