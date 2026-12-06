[CmdletBinding()]
param(
    [hashtable]$Override = @{},
    [switch]$Sensitivity,
    [switch]$Save
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Round for display only. Discount factors use repeated decimal multiplication.
$knownFactor = [decimal]1.1 * [decimal]1.1
if ([decimal]::Round([decimal]100 / $knownFactor, 2) -ne [decimal]82.64) { throw 'Decimal control failed.' }

function Setting($Name) {
    if ($Override.ContainsKey($Name)) { return [decimal]$Override[$Name] }
    return [decimal]0
}
function Anchor($Values, [int]$Period) {
    for ($index = 1; $index -lt $phasePeriods.Count; $index++) {
        if ($Period -le $phasePeriods[$index]) {
            $left = [decimal]$Values[$index - 1]
            $right = [decimal]$Values[$index]
            $fraction = [decimal]($Period - $phasePeriods[$index - 1]) / ($phasePeriods[$index] - $phasePeriods[$index - 1])
            return ($left + ($right - $left) * $fraction) / 100
        }
    }
    throw 'Period outside model.'
}
function DemandFactor($Name, $Values, [int]$Period) {
    $weight = [decimal]1
    if ($Period -eq 1 -or $Period -eq 10) { $weight = 0 }
    if ($Period -eq 9) { $weight = [decimal]0.5 }
    return 1 + ([decimal]$Values[$Period-1] + (Setting $Name) * $weight) / 100
}

$baseRate = $treasury + $premium
$growth = $longGrowth + (Setting 'LongGrowth')
$marginalReturn = $moatReturn + (Setting 'MoatReturn')
$minimumCash = $operatingCash + (Setting 'MinimumCash')
$cashTaxRate = $incomeTax + (Setting 'Tax')
$refinancingShift = Setting 'DebtRate'
$commissionRate = $commissionSpend + (Setting 'Commissions')
$loanShare = [decimal]0
$swapReserve = [decimal]$balance.CurrentSwapLiability + [decimal]$balance.OtherSwapLiability - [decimal]$balance.CurrentSwapAsset - [decimal]$balance.OtherSwapAsset
$latestExcess = [decimal]$balance.Cash - $minimumCash - $trappedCash - $swapReserve
$latestCapital = [decimal]$balance.Equity + [decimal]$balance.DebtBook - $latestExcess
$loanShare = [decimal]$balance.DebtBook / $latestCapital

$q4Revenue = ([decimal]$bridge.Q4RevenueLow + [decimal]$bridge.Q4RevenueHigh) / 2
$q4Income = ([decimal]$bridge.Q4EPSLow + [decimal]$bridge.Q4EPSHigh) / 2 * [decimal]$bridge.Q4WeightedShares
$fy26Revenue = [decimal]$bridge.YTDRevenue + $q4Revenue
$baseCreative = [decimal]$bridge.Creative
$baseDocs = [decimal]$bridge.Documents
$baseCX = [decimal]$bridge.Experience
$baseLegacy = [decimal]$bridge.Legacy
if ($baseCreative + $baseDocs + $baseCX + $baseLegacy -ne $fy26Revenue) { throw 'FY26 revenue bridge does not sum.' }

$liquidity = [decimal]$balance.Cash + [decimal]$bridge.Q4CFO - [decimal]$bridge.Q4Capex - [decimal]$bridge.Topaz - [decimal]$bridge.Q4CapitalizedIP - [decimal]$bridge.Q4NetRepurchases
$liquidity += [decimal]$bridge.WeekCFO - [decimal]$bridge.WeekCapex - [decimal]$bridge.WeekReinvestment - [decimal]$bridge.WeekRepurchase + (Setting 'Liquidity')
$excessAssets = $liquidity - $minimumCash - $trappedCash - $swapReserve

$openingAR = [decimal]$balance.AR
$openingPrepaid = [decimal]$balance.Prepaid - [decimal]$balance.CurrentCommEstimate - [decimal]$balance.CurrentSwapAsset
$openingPayable = [decimal]$balance.Payables
$openingAccrued = [decimal]$balance.Accrued - [decimal]$balance.CurrentSwapLiability
$openingDeferred = [decimal]$balance.DefRevenue + [decimal]$bridge.Q4CFO - $q4Income - [decimal]$bridge.Q4DA - [decimal]$bridge.Q4SBC + [decimal]$bridge.WeekWCRelease
$openingWC = $minimumCash + $openingAR + $openingPrepaid - $openingPayable - $openingAccrued - $openingDeferred
$openingPlant = [decimal]$balance.Plant + [decimal]$bridge.Q4Capex - [decimal]$bridge.Q4PPEDep + [decimal]$bridge.WeekCapex - [decimal]$bridge.WeekPPEDep
$openingComm = [decimal]$balance.Commissions + [decimal]$bridge.Q4CommissionAdd - [decimal]$bridge.Q4CommissionAmort
$legacyAmortization = @([decimal]0.210,.153,.147,.142,.075,.065,.042,.032,.019,0)
$openingLegacyIP = [decimal]$balance.Intangibles - [decimal]$bridge.Q4AcquiredAmort - [decimal]0.004
$openingNewIP = [decimal]$bridge.TopazIdentifiableIP + [decimal]$bridge.Q4CapitalizedIP + [decimal]$bridge.WeekReinvestment - [decimal]0.005
$fixedGoodwill = [decimal]$balance.Goodwill + [decimal]$bridge.Topaz - [decimal]$bridge.TopazIdentifiableIP
$openingOther = [decimal]$balance.OtherAssets - ([decimal]$balance.Commissions - [decimal]$balance.CurrentCommEstimate) - [decimal]$balance.OtherSwapAsset + [decimal]$balance.TaxAsset + [decimal]$balance.LeaseAssets
$fixedLiabilities = [decimal]$balance.TaxLiabilities + [decimal]$balance.OtherLiabilities - [decimal]$balance.OtherSwapLiability + [decimal]$balance.LeaseLiabilities
$openingDebt = [decimal]$balance.DebtPar
$openingOperatingAssets = $minimumCash + $openingAR + $openingPrepaid + $openingPlant + $openingComm + $openingLegacyIP + $openingNewIP + $fixedGoodwill + $openingOther
$openingOperatingLiabilities = $openingPayable + $openingAccrued + $openingDeferred + $fixedLiabilities
$openingEquity = $openingOperatingAssets - $openingOperatingLiabilities - $openingDebt

$stats = [pscustomobject]@{
    Rate=$baseRate; Treasury=$treasury; TreasuryDate=$treasuryDate; ERP=$premium; Growth=$growth; Shares=$shares
    Cash=$liquidity; Excess=$excessAssets; Capital=$latestCapital; L=$loanShare; GuidedQ4=$q4Revenue
    FY26=$fy26Revenue; Q4NI=$q4Income; OpeningWC=$openingWC; OpeningEquity=$openingEquity
    OpeningAssets=$openingOperatingAssets; OpeningOpLiabilities=$openingOperatingLiabilities; OpeningDebt=$openingDebt
}

function Measure-Outcome($Id, $Path, [decimal]$Rate, [switch]$NoBorrow, [switch]$FreezeRatios) {
    if ($Rate -le $growth) { throw 'Terminal growth must be below discount rate.' }
    $borrowingFraction = $loanShare
    if ($NoBorrow) { $borrowingFraction = [decimal]0 }
    $discount = [decimal]1
    $pv = [decimal]0
    $debt = $openingDebt
    $equity = $openingEquity
    $plant = $openingPlant
    $commAsset = $openingComm
    $legacyIP = $openingLegacyIP
    $newIP = $openingNewIP
    $otherAssets = $openingOther
    $workingCapital = $openingWC
    $creativeUnits = [decimal]$bridge.CreativeUnits
    $creativePrice = $baseCreative / $creativeUnits
    $documentUnits = [decimal]$bridge.DocumentUnits
    $documentPrice = $baseDocs / $documentUnits
    $logos = [decimal]$bridge.CXLogoEquivalents
    $workloads = [decimal]1
    $cxPrice = $baseCX / $logos
    $referenceCreativePrice = $creativePrice
    $referenceDocumentPrice = $documentPrice
    $referenceCXPrice = $cxPrice
    $legacy = $baseLegacy
    $previousRevenue = $fy26Revenue
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($period=1; $period -le 10; $period++) {
        $creativeChurn = Anchor $churnAssumptions[$Id].Creative $period
        $documentChurn = Anchor $churnAssumptions[$Id].Documents $period
        $cxChurn = Anchor $churnAssumptions[$Id].CX $period
        $creativeAdds = $creativeUnits * ((DemandFactor 'CreativeSeats' $Path.CreativeSeats $period) - 1 + $creativeChurn)
        $documentAdds = $documentUnits * ((DemandFactor 'DocumentSeats' $Path.DocumentSeats $period) - 1 + $documentChurn)
        $cxAdds = $logos * ((DemandFactor 'CXLogos' $Path.CXLogos $period) - 1 + $cxChurn)
        $creativeUnits = $creativeUnits * (1 - $creativeChurn) + $creativeAdds
        $documentUnits = $documentUnits * (1 - $documentChurn) + $documentAdds
        $logos = $logos * (1 - $cxChurn) + $cxAdds
        $pricingShift = [decimal]0
        if ((Setting 'PriorPricing') -eq 0 -and $period -ge 2 -and $period -le 9) {
            $pricingShift = [decimal]$competitivePricingShift[$Id] / 100
            if ($period -eq 9) { $pricingShift /= 2 }
        }
        $creativePrice *= (DemandFactor 'CreativeYield' $Path.CreativeYield $period) + $pricingShift
        $documentPrice *= DemandFactor 'DocumentYield' $Path.DocumentYield $period
        $workloads *= DemandFactor 'CXUsage' $Path.CXUsage $period
        $cxPrice *= DemandFactor 'CXYield' $Path.CXYield $period
        $referenceCreativePrice *= 1 + [decimal]$Path.CreativeYield[$period-1] / 100
        $referenceDocumentPrice *= 1 + [decimal]$Path.DocumentYield[$period-1] / 100
        $referenceCXPrice *= 1 + [decimal]$Path.CXYield[$period-1] / 100
        $legacy *= 1 - $legacyDecline - (Setting 'LegacyDecline')
        $creative = $creativeUnits * $creativePrice
        $docs = $documentUnits * $documentPrice
        $cx = $logos * $workloads * $cxPrice
        $legacyRevenue = $legacy

        # Rates are year-on-year for 52-week revenue. Remove FY27's first seven
        # days from the 53-week fiscal projection and add Dec 4, 2027 (FY28 day 1).
        if ($period -eq 1) {
            $creative += $creative * (DemandFactor 'CreativeSeats' $Path.CreativeSeats 2) * (DemandFactor 'CreativeYield' $Path.CreativeYield 2) / 364
            $docs += $docs * (DemandFactor 'DocumentSeats' $Path.DocumentSeats 2) * (DemandFactor 'DocumentYield' $Path.DocumentYield 2) / 364
            $cx += $cx * (DemandFactor 'CXLogos' $Path.CXLogos 2) * (DemandFactor 'CXUsage' $Path.CXUsage 2) * (DemandFactor 'CXYield' $Path.CXYield 2) / 364
            $legacyRevenue += $legacyRevenue * (1 - $legacyDecline) / 364
        }

        $revenue = $creative + $docs + $cx + $legacyRevenue
        # Unit delivery budgets use the base price and observed gross cost anchors.
        # A pure net price test does not mechanically lower the cost to deliver a unit.
        $creativeCost = ($creative / $creativePrice) * $referenceCreativePrice * ((Anchor $Path.CreativeDelivery $period) + (Setting 'CreativeDelivery'))
        $docCost = ($docs / $documentPrice) * $referenceDocumentPrice * ((Anchor $Path.DocDelivery $period) + (Setting 'DocDelivery'))
        $cxCost = ($cx / $cxPrice) * $referenceCXPrice * ((Anchor $Path.CXDelivery $period) + (Setting 'CXDelivery'))
        $legacyDelivery = $legacyRevenue * $legacyCost
        $rd = $revenue * ((Anchor $Path.RD $period) + (Setting 'RD'))
        $baseSales = $revenue * ((Anchor $Path.Sales $period) + (Setting 'Sales'))
        $ga = $revenue * ((Anchor $Path.GA $period) + (Setting 'GA'))
        $capex = $revenue * ((Anchor $Path.Capex $period) + (Setting 'Capex'))
        $depreciation = $revenue * ($ppDepRatio + (Setting 'Depreciation'))
        $commissionAmort = $commAsset * $commissionAmortization
        $oldAmort = [decimal]$legacyAmortization[$period-1]
        $newAmort = $newIP * $boltOnAmortization
        $ipSpend = $revenue * ((Anchor $Path.IP $period) + (Setting 'IP'))
        $commAdd = $revenue * $commissionRate
        $cash = $minimumCash * $revenue / $fy26Revenue
        $ar = $revenue * ($tradeReceivableRatio + (Setting 'ReceivableRatio'))
        $prepaid = $revenue * $prepaidRatio
        $payable = $revenue * $tradePayableRatio
        $accrued = $revenue * $accrualRatio
        $deferred = $revenue * ((Anchor $Path.Deferral $period) + (Setting 'Deferral'))
        $freeze = $FreezeRatios -and $period -gt 5
        if ($freeze) {
            $capex = $revenue * $rows[4].Capex / $rows[4].Revenue
            $depreciation = $revenue * $rows[4].Depreciation / $rows[4].Revenue
            $targetDA = $revenue * $rows[4].DA / $rows[4].Revenue
            $commissionAmort *= ($targetDA - $depreciation - $oldAmort) / ($commissionAmort + $newAmort)
            $newAmort = $targetDA - $depreciation - $oldAmort - $commissionAmort
            $deferred = $revenue * $rows[4].Deferred / $rows[4].Revenue
        }
        $sales = $baseSales + $commissionAmort
        $intangiblesAmortization = $oldAmort + $newAmort
        $delivery = $creativeCost + $docCost + $cxCost + $legacyDelivery + $intangiblesAmortization * [decimal]0.45
        $standaloneAmort = $intangiblesAmortization * [decimal]0.55
        $ebit = $revenue - $delivery - $rd - $sales - $ga - $standaloneAmort
        if ($freeze) {
            $ebit = $revenue * $rows[4].Margin
            $ga = $revenue - $delivery - $rd - $sales - $standaloneAmort - $ebit
        }
        $interest = $debt * ((Anchor $Path.Rate $period) + $refinancingShift)
        $pretax = $ebit - $interest
        $credits = [decimal]0
        if ($period -le 3) { $credits = $incomeTaxCredit + (Setting 'ExistingCredits') }
        $tax = $pretax * $cashTaxRate - $credits
        $income = $pretax - $tax
        $da = $depreciation + $commissionAmort + $intangiblesAmortization
        $newWC = $cash + $ar + $prepaid - $payable - $accrued - $deferred
        $wcInvestment = $newWC - $workingCapital
        $otherInvestment = $ipSpend + $commAdd
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $borrow = $borrowingFraction * $netInvestment
        $owner = $income - $netInvestment + $borrow
        $discount *= 1 + $Rate
        $pv += $owner / $discount

        $plant += $capex - $depreciation
        $commAsset += $commAdd - $commissionAmort
        $legacyIP -= $oldAmort
        $newIP += $ipSpend - $newAmort
        $otherAssets -= $credits
        $debt += $borrow
        # NI uses cash taxes for owner cash flow. Use book tax for equity and
        # debit the existing deferred tax asset as those finite credits are utilized.
        $equity += $income - $credits - $owner
        $workingCapital = $newWC
        $assets = $cash + $ar + $prepaid + $plant + $commAsset + $legacyIP + $newIP + $fixedGoodwill + $otherAssets
        $operatingLiabilities = $payable + $accrued + $deferred + $fixedLiabilities
        $errorBalance = $assets - $operatingLiabilities - $debt - $equity
        if ([math]::Abs($errorBalance) -gt [decimal]0.00000001) { throw "Balance fails for $Id year $($period): $errorBalance" }
        if ($plant -lt 0 -or $commAsset -lt 0 -or $newIP -lt 0 -or $debt -lt 0) { throw "Invalid asset or debt in $Id year $period." }
        $rows.Add([pscustomobject]@{
            ID=$Id; P=$period; Date=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Revenue=$revenue; RevenueGrowth=$revenue/$previousRevenue-1
            Creative=$creative; Docs=$docs; CX=$cx; Legacy=$legacyRevenue; CreativeUnits=$creativeUnits
            CreativePrice=$creativePrice*1000; DocumentUnits=$documentUnits; DocumentPrice=$documentPrice*1000
            CreativeChurn=$creativeChurn; CreativeAdds=$creativeAdds; DocumentChurn=$documentChurn; DocumentAdds=$documentAdds
            CXChurn=$cxChurn; CXLogoAdds=$cxAdds
            SBCMemo=$revenue*(Anchor $sbcShare[$Id] $period)
            CXLogoEquivalentThousands=$logos; CXWorkloadsPerLogo=$workloads; CXYieldPerWorkloadThousands=$cxPrice*1000
            CreativeDelivery=$creativeCost; DocDelivery=$docCost; CXDelivery=$cxCost; LegacyDelivery=$legacyDelivery
            Delivery=$delivery; RD=$rd; Sales=$sales; GA=$ga; StandaloneAmort=$standaloneAmort
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Taxes=$tax; NI=$income
            DA=$da; Depreciation=$depreciation; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment
            IPSpend=$ipSpend; CommissionAdd=$commAdd; NetInvestment=$netInvestment; Borrow=$borrow; Owner=$owner; PV=$owner/$discount
            Cash=$cash; AR=$ar; Prepaids=$prepaid; Payables=$payable; Accruals=$accrued; Deferred=$deferred; WC=$workingCapital
            PPENet=$plant; CommissionAsset=$commAsset; Intangibles=$legacyIP+$newIP; Goodwill=$fixedGoodwill; OtherAssets=$otherAssets
            Assets=$assets; OperatingLiabilities=$operatingLiabilities; Debt=$debt; Equity=$equity; Check=$errorBalance
        })
        $previousRevenue = $revenue
    }

    $last = $rows[9]
    $return = $Rate
    if ($Path.Moat) { $return = $marginalReturn }
    $terminalRevenue = $last.Revenue * (1 + $growth)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalInterest = $debt * ((Anchor $Path.Rate 10) + $refinancingShift)
    $terminalNI = ($terminalEBIT - $terminalInterest) * (1 - $cashTaxRate)
    $terminalNOPAT = $terminalEBIT * (1 - $cashTaxRate)
    $terminalReinvestment = $growth / $return * $terminalNOPAT
    $terminalBorrowing = $borrowingFraction * $terminalReinvestment
    $terminalCash = $terminalNI - $terminalReinvestment + $terminalBorrowing
    $terminalValue = $terminalCash / ($Rate - $growth)
    $pvTerminal = $terminalValue / $discount
    $raw = ($pv + $pvTerminal + $excessAssets) / $shares
    return [pscustomobject]@{
        ID=$Id; Name=$Path.Name; Probability=[decimal]$Path.Prob; Rows=$rows
        Value=[math]::Max([decimal]0,$raw); Unfloored=$raw; PVExplicit=$pv; PVT=$pvTerminal; Excess=$excessAssets; TV=$terminalValue
        R=$return; ReinvestPct=$growth/$return; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest
        TerminalNI=$terminalNI; TerminalNOPAT=$terminalNOPAT; TerminalReinvestment=$terminalReinvestment
        TerminalBorrowing=$terminalBorrowing; TerminalOwner=$terminalCash; LastMargin=$last.Margin
        P5=$rows[4].Revenue; P10=$last.Revenue; GrowthAtEnd=$last.RevenueGrowth; P1=$rows[0].Revenue
        Gap5=$rows[4].Revenue/[decimal]$researchSize[$Id][0]-1; Gap10=$last.Revenue/[decimal]$researchSize[$Id][1]-1
    }
}

function Measure-Recovery([decimal]$Rate) {
    $generation = [decimal]$recovery.RemainingCash + [decimal]$balance.AR * [decimal]$recovery.ARRealization + [decimal]$balance.Plant * [decimal]$recovery.PPERealization + [decimal]$recovery.IP + (Setting 'DistressedIP')
    $claims = $openingDebt + [decimal]$recovery.TradeEmploymentTaxClaims + [decimal]$recovery.LeaseRefundAndWindDown
    $discount = [decimal]1
    for ($period=1; $period -le $recovery.Year; $period++) { $discount *= 1+$Rate }
    $unfloored = ($generation - $claims) / $discount / $shares
    return [pscustomobject]@{
        ID='F'; Name='Creditor Restructuring'; Probability=[decimal]$recovery.Prob; Value=[math]::Max([decimal]0,$unfloored)
        Unfloored=$unfloored; RecoveryAssets=$generation; Claims=$claims; RecoveryYear=$recovery.Year
    }
}

$results = foreach ($entry in $outcomes.GetEnumerator()) { Measure-Outcome $entry.Key $entry.Value $baseRate }
$results += Measure-Recovery $baseRate
$weighted = [decimal]0
$probabilities = [decimal]0
foreach ($result in $results) {
    $weighted += $result.Probability * $result.Value
    $probabilities += $result.Probability
}
if ($probabilities -ne 1) { throw 'Probabilities do not sum to one.' }
$sensitivities = @()
if ($Sensitivity) {
    $sensitivities = foreach ($entry in $outcomes.GetEnumerator()) {
        [pscustomobject]@{
            ID=$entry.Key
            Minus100=(Measure-Outcome $entry.Key $entry.Value ($baseRate - [decimal]0.01)).Value
            Plus100=(Measure-Outcome $entry.Key $entry.Value ($baseRate + [decimal]0.01)).Value
            NoBorrow=(Measure-Outcome $entry.Key $entry.Value $baseRate -NoBorrow).Value
            Freeze=(Measure-Outcome $entry.Key $entry.Value $baseRate -FreezeRatios).Value
        }
    }
    $sensitivities += [pscustomobject]@{ ID='F'; Minus100=(Measure-Recovery ($baseRate-[decimal]0.01)).Value; Plus100=(Measure-Recovery ($baseRate+[decimal]0.01)).Value; NoBorrow=$results[-1].Value; Freeze=$results[-1].Value }
}
if ($Save) {
    $results | Select-Object -First 5 | ForEach-Object { $_.Rows } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-schedules.csv') -NoTypeInformation
    $results | Select-Object * -ExcludeProperty Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    $stats | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-constants.csv') -NoTypeInformation
    if ($Sensitivity) { $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation }
}
[pscustomobject]@{ Constants=$stats; Outcomes=$results; Weighted=$weighted; Sensitivities=$sensitivities }






