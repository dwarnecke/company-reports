param(
    [ValidateSet('Base','Rank','Evidence')] [string]$Mode = 'Base',
    [switch]$WriteSchedules,
    [switch]$Initial
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Sum-Amount($values) {
    $result = [decimal]0
    foreach ($value in $values) { $result += [decimal]$value }
    $result
}
function To-Usd([decimal]$cnyMillion) { $cnyMillion / $fx / 1000 }
function Blend([decimal]$first,[decimal]$last,[decimal]$progress) {
    $first + ($last - $first) * $progress
}
function Bounded([decimal]$x,[decimal]$low,[decimal]$high) {
    [Math]::Min($high,[Math]::Max($low,$x))
}
function Discount([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    for ($year=1; $year -le $period; $year++) { $factor *= 1 + $rate }
    $factor
}
function Check-Balance([decimal]$assets,[decimal]$liabilities,[decimal]$equity,[string]$label) {
    if ([Math]::Abs($assets-$liabilities-$equity) -gt [decimal]0.0000001) {
        throw "Balance check failed for $label"
    }
}
if ((Discount 0.10 2) -ne [decimal]1.21 -or (To-Usd 6702.69) -ne [decimal]1) {
    throw 'Known discount-factor or currency test failed.'
}
$totalProbability = Sum-Amount @($cases.Values | ForEach-Object { $_.P })
if ($totalProbability -ne [decimal]1) { throw "Probabilities sum to $totalProbability." }

$initialParameters = $parameters.Clone()
$revisionPath = Join-Path $PSScriptRoot '02-model-revisions.ps1'
if (-not $Initial -and (Test-Path -LiteralPath $revisionPath)) { . $revisionPath }
if ($parameters.TaxMature -gt [decimal]0.25 -or (Sum-Amount $taxCredits) -gt $taxLossNoteLimit) {
    throw 'Tax inputs exceed their supported bounds.'
}

$revenue26 = @(for ($line=0; $line -lt 9; $line++) {
    ([decimal]$revenueNineMonths[$line] + [decimal]$revenueFourthQuarter[$line]) / $fx
})
$annual26 = Sum-Amount $revenue26
$baseDebt = To-Usd $latest.Debt
$openingDebt = $baseDebt + $recentIssue
$capexStub = Sum-Amount @($stubFullQuarter.ITCapex,$stubFullQuarter.OtherCapex)
$daStub = Sum-Amount @($stubFullQuarter.ITDA,$stubFullQuarter.OtherDA,$stubFullQuarter.ContentDA,$stubFullQuarter.OtherAssetDA)
$wcStub = Sum-Amount @($stubFullQuarter.TradeChange,$stubFullQuarter.AdvanceChange,$stubFullQuarter.FinanceWCChange)
$otherStub = Sum-Amount @($stubFullQuarter.ContentCash,$stubFullQuarter.Acquisitions)
$incomeStub = [decimal]$stubFullQuarter.EBIT-[decimal]$stubFullQuarter.Interest-[decimal]$stubFullQuarter.Tax
$stubOCF = ($incomeStub+$daStub-$capexStub-$wcStub-$otherStub) / $fx * (1-$nci)
$treasuryAtValuation = (To-Usd $latest.Treasury) + $recentIssue + $stubOCF*$stubDays - $stubBuybacks - $stubStrategicInvestment

function Get-Opening($p) {
    $investmentBook = Sum-Amount @($latest.Associates,$latest.JV,$latest.FVPLStocks,$latest.FVOCIStocks)
    $adjustedCapital = (To-Usd ($latest.Equity+$latest.Debt-$latest.Treasury-$investmentBook-
        $latest.NonOpReceivables+$latest.NetLeaseAdjustment-$latest.TaxLossAsset)) + [decimal]$p.MinimumCash
    $it = (To-Usd $latest.IT)+([decimal]$stubFullQuarter.ITCapex-$stubFullQuarter.ITDA)/$fx*$stubDays
    $plant = (To-Usd $latest.OtherTangible)+([decimal]$stubFullQuarter.OtherCapex-$stubFullQuarter.OtherDA)/$fx*$stubDays
    $content = (To-Usd $latest.ContentAllocation)+([decimal]$stubFullQuarter.ContentCash-$stubFullQuarter.ContentDA)/$fx*$stubDays
    $acquired = (To-Usd ($latest.Intangibles-$latest.ContentAllocation-$latest.GoodwillAllocation))+
        ([decimal]$stubFullQuarter.Acquisitions*(1-$goodwillDealShare)-$stubFullQuarter.OtherAssetDA)/$fx*$stubDays
    $goodwill = (To-Usd $latest.GoodwillAllocation)+[decimal]$stubFullQuarter.Acquisitions*$goodwillDealShare/$fx*$stubDays
    $financeAsset = (To-Usd $latest.FinReceivable)+[decimal]$stubFullQuarter.FinanceWCChange/$fx*$stubDays
    $advances = (To-Usd $latest.ComputeAdvance)+[decimal]$stubFullQuarter.AdvanceChange/$fx*$stubDays
    $trade = (To-Usd $latest.TradeWC)+[decimal]$stubFullQuarter.TradeChange/$fx*$stubDays
    $openingInvestment = $adjustedCapital + ($capexStub-$daStub+$wcStub+$otherStub)/$fx*$stubDays
    $otherOperating = $openingInvestment-($it+$plant+$content+$acquired+$goodwill+$financeAsset+$advances+$trade+[decimal]$p.MinimumCash)
    @{
        Capital = $adjustedCapital; L = $baseDebt/$adjustedCapital; Debt = $openingDebt
        IT = $it; Plant = $plant; Content = $content; Acquired = $acquired; Goodwill = $goodwill
        Trade = $trade; FinanceAsset = $financeAsset; Advances = $advances; OpCash = [decimal]$p.MinimumCash
        OtherNet = $otherOperating; Invested = $openingInvestment; Equity = $openingInvestment-$openingDebt
    }
}

function Get-ExcessAssets($p,[string]$id) {
    $extraRingfence = [decimal]0
    if ($id -eq 'I') { $extraRingfence = $ringfenceAdditionalCash }
    $cash = [Math]::Max([decimal]0,$treasuryAtValuation-[decimal]$p.MinimumCash-$trappedCash-$extraRingfence)
    $listed = (To-Usd $latest.GrossListed)*[decimal]$p.ListedRecovery
    $unlisted = (To-Usd $latest.Unlisted)*[decimal]$p.UnlistedRecovery
    if ($id -eq 'I') { $listed *= [decimal]0.78; $unlisted *= [decimal]0.65 }
    @{
        Cash=$cash; Listed=$listed; Unlisted=$unlisted
        Total=$cash+$listed+$unlisted
    }
}

function Get-Recovery([decimal]$rate,$p) {
    # Recovery two periods out. Onshore access and prices are distressed, and arbitration,
    # leases, remaining service termination and subsidiary claims rank ahead of common.
    $assets = $treasuryAtValuation*[decimal]0.29 + (To-Usd $latest.GrossListed)*[decimal]0.50 +
        (To-Usd $latest.Unlisted)*[decimal]0.15 + [decimal]19
    $claims = $openingDebt + [decimal]13 + [decimal]5
    $net = ($assets-$claims)/(Discount $rate 2)
    @{
        ID='J'; Rows=@(); Raw=$net/$shares; Value=[Math]::Max([decimal]0,$net/$shares)
        PVExplicit=$net; PVTerminal=[decimal]0; Excess=[decimal]0; GrossRecovery=$assets; Claims=$claims
    }
}

function Invoke-Case([string]$id,[decimal]$rate,[string]$sensitivity,$p) {
    if ($id -eq 'J') { return (Get-Recovery $rate $p) }
    $case = $cases[$id]
    $stock = Get-Opening $p
    $debt = $stock.Debt
    $initialEquity = $stock.Equity
    $economicEquity = $initialEquity
    $ringfenceAssets = [decimal]0
    $fundingShare = $stock.L
    if ($sensitivity -eq 'NoDebt') { $fundingShare = [decimal]0 }
    $terminalGrowth = [decimal]$p.LongGrowth
    $return = $rate
    if ($case.Moat -gt 0) {
        $return = [Math]::Max($rate,$baseRate+([decimal]$p.NewCapitalReturn-$baseRate)*[decimal]$case.Moat)
    }
    if ($rate -le $terminalGrowth) { throw 'Discount rate must exceed growth.' }
    $last = [int]$case.Years
    $trend = [decimal[]]$revenue26.Clone()
    $previousRev = $annual26
    $preFade = $null
    $previousRows = [System.Collections.Generic.List[object]]::new()
    $factor = [decimal]1
    $pv = [decimal]0
    for ($year=1; $year -le $last; $year++) {
        $factor *= 1+$rate
        $sales = [decimal[]]::new(9)
        $activity = [decimal[]]::new(9)
        $realYield = [decimal[]]::new(9)
        $shockAdjust = [decimal[]]::new(9)
        $phase = Bounded (([decimal]$year-2)/7) 0 1
        $endFade = Bounded (([decimal]$year-($last-3))/3) 0 1
        $pathBegun = $case.Start -gt 0 -and $year -ge $case.Start
        for ($line=0; $line -lt 9; $line++) {
            $v = Blend ([decimal]$earlyVol[$line]) ([decimal]$lateVol[$line]) $phase
            if ($year -eq 1) { $v = [decimal]$firstVol[$line] }
            $yield = [decimal]$commonYield[$line]
            if ($line -lt 2) { $v = (1+$v)*(1+[decimal]$p.GameConversion)-1 }
            if ($line -eq 3) { $yield = [decimal]$p.MerchantAdYield }
            if ($line -eq 6) { $yield = [decimal]$p.NetCloudYield }
            if ($pathBegun) {
                $v += [decimal]$case.DV[$line]
                $yield += [decimal]$case.DY[$line]
            }
            if ($id -eq 'B' -and $year -gt 10) {
                $toTwenty = Bounded (([decimal]$year-10)/10) 0 1
                $v = Blend $v ([decimal]0.045) $toTwenty
                $yield = Blend $yield ([decimal]0) $toTwenty
            }
            $v = Blend $v ($terminalGrowth+[decimal]0.003) ([decimal]0.86*$endFade)
            $yield = Blend $yield 0 ([decimal]0.86*$endFade)
            $activity[$line] = 1+$v
            $realYield[$line] = 1+$yield
            $trend[$line] *= $activity[$line]*$realYield[$line]
            $eventMultiplier = [decimal]1
            if ($pathBegun) {
                $eventProgress = Bounded (([decimal]$year-$case.Start+1)/3) 0 1
                $eventMultiplier = Blend 1 ([decimal]$case.Step[$line]) $eventProgress
            }
            $sales[$line] = $trend[$line]*$eventMultiplier
            if ($year -eq 1) {
                $seasonShare = ([decimal]$revenueFourthQuarter[$line]/$fx)/$revenue26[$line]
                $sales[$line] = $sales[$line]*(1-$seasonShare*$remainingDays) + [decimal]$revenueFourthQuarter[$line]/$fx*$remainingDays
            }
            if ($year -eq 3 -and $marketStress[$line] -gt 0) {
                $sales[$line] = $previousRows[1].Sales[$line]*(1-[decimal]$marketStress[$line])
            }
            if ($year -eq 4 -and $marketStress[$line] -gt 0) { $sales[$line] *= 1-[decimal]$marketStress[$line]*[decimal]0.36 }
            $shockAdjust[$line] = $sales[$line]/$trend[$line]
        }
        $revenue = Sum-Amount $sales
        $operatingPhase = Bounded (([decimal]$year-1)/($last-1)) 0 1
        $eventCost = Bounded (([decimal]$year-$case.Start+1)/3) 0 1
        if ($case.Start -eq 0) { $eventCost = [decimal]1 }
        $channelCash = [decimal]0
        $staffCash = [decimal]0
        $servingCash = [decimal]0
        $grossParts = [decimal[]]::new(9)
        for ($line=0; $line -lt 9; $line++) {
            $channel = [decimal]$channelCost[$line]
            $staff = [decimal]$contentStaffCost[$line]
            $serving = [decimal]$servingCost[$line]
            switch ($line) {
                { $_ -lt 2 } { $staff += ([decimal]$case.GameCost*$eventCost) - [decimal]0.010*$operatingPhase }
                2 { $staff -= [decimal]0.009*$operatingPhase }
                3 {
                    $channel += [decimal]$case.AdCost*$eventCost
                    $serving += [decimal]0.013*(1-$operatingPhase)
                }
                4 { $channel += [decimal]$case.PayCost*$eventCost }
                5 { $channel += $creditLoss }
                6 {
                    $serving = Blend $serving ([decimal]$p.CloudServingMature) $operatingPhase
                    $serving += [decimal]$case.CloudCost*$eventCost
                }
                8 { $staff -= [decimal]0.17*$operatingPhase }
            }
            if ($year -eq 3 -and $line -in @(0,1,3)) { $staff += [decimal]0.028 }
            if ($year -eq 4 -and $line -in @(0,1,3)) { $staff += [decimal]0.011 }
            $channelCash += $sales[$line]*$channel
            $staffCash += $sales[$line]*$staff
            $servingCash += $sales[$line]*$serving
            $grossParts[$line] = $sales[$line]*(1-$channel-$staff-$serving)
        }
        $matureCostChange = $revenue*[decimal]$p.MatureCashCost*$operatingPhase
        $rdCore = $revenue*$coreResearch
        $earlyResearch = [decimal]0.043+[decimal]$case.AI*$eventCost
        $matureResearch = [decimal]$p.AIResearchMature+[decimal]$case.AI*[decimal]0.70*$eventCost
        $rdAI = $revenue*(Blend $earlyResearch $matureResearch $operatingPhase)
        $selling = $revenue*(Blend $salesEarly ([decimal]$p.SalesCost) $operatingPhase)
        $admin = $revenue*(Blend $adminEarly $adminMature $operatingPhase)
        $sbc = $revenue*(Blend $sbcEarly $sbcMature $operatingPhase)
        $leaseTimingExpense = [decimal]0.10*$revenue/$annual26
        $daIT = $stock.IT/[decimal]$p.InstalledITLife
        $daPlant = $stock.Plant*$otherAssetDepreciationFraction
        $daContent = $stock.Content*$assetContentAmortisation
        $daAcquired = $stock.Acquired*$acquiredAmortisation
        $da = $daIT+$daPlant+$daContent+$daAcquired
        $gross = $revenue-$channelCash-$staffCash-$servingCash-$costOfSalesDAShare*$da-$leaseTimingExpense
        $ebit = $gross-$rdCore-$rdAI-$selling-$admin-$sbc-(1-$costOfSalesDAShare)*$da-$matureCostChange
        $taxRate = Blend ([decimal]0.193) ([decimal]$p.TaxMature) $operatingPhase
        $taxRate += [decimal]$case.TaxPremium*$eventCost
        $interestRate = [decimal]$p.LoanRate+[decimal]$case.DebtPremium*$eventCost
        $interest = $debt*$interestRate
        $taxCredit = [decimal]0
        if ($year -le $taxCredits.Count) { $taxCredit = $taxCredits[$year-1] }
        $otherCapex = $revenue*(Blend ([decimal]0.028) ([decimal]0.021) $operatingPhase)
        $capexIT = [decimal]$case.Compute[[Math]::Min(4,$year-1)]*[decimal]$p.EarlyComputeCapex
        $contentCash = $daContent+(Sum-Amount @($sales[0],$sales[1],$sales[2]))*(Blend ([decimal]0.021) ([decimal]0.015) $operatingPhase)
        $deals = [decimal]$case.Deals
        if ($year -gt 5) {
            $deals = Blend $deals $annualOtherAcquisitionIncrement (Bounded (([decimal]$year-5)/($last-5)) 0 1)
        }
        $creditBalance = $sales[5]*$creditAssetsPerSales
        $cashRequired = [decimal]$p.MinimumCash*(Blend 1 ($revenue/$annual26) ([decimal]0.55))
        $tradeTarget = -$revenue*(Blend ([decimal]0.262) ([decimal]0.203) $operatingPhase) +
            ($sales[3]+$sales[6]+$sales[7])*[decimal]0.045
        $capexPayablesSpread = [decimal]0.10 * ($stock.IT - $revenue*[decimal]0.37)
        $tradeTarget -= $capexPayablesSpread
        $advance = $stock.Advances
        if ($year -le 5) {
            $advance = [Math]::Max([decimal]2.5,$advance+[decimal]$case.Advances[$year-1]*[decimal]$p.AdvancePeak)
        } else {
            $advance = Blend $advance ($sales[6]*[decimal]0.13) ([decimal]0.36)
        }
        $wcBalance = $tradeTarget+$cashRequired+$advance+$creditBalance
        $priorWC = $stock.Trade+$stock.OpCash+$stock.Advances+$stock.FinanceAsset
        $wc = $wcBalance-$priorWC
        $otherReinvestment = $contentCash+$deals
        if ($year -gt 5) {
            $matureInvest = $terminalGrowth/$return*$ebit*(1-$taxRate)
            $targetCapex = [Math]::Max($otherCapex,$da+$matureInvest-$wc-$otherReinvestment)
            $buildoutCapex = $capexIT+$otherCapex
            if ($id -eq 'B' -and $year -le 10) {
                $buildoutCapex += ($sales[6]-$revenue26[6])*[decimal]0.28
            }
            $investmentFade = Bounded (([decimal]$year-5)/($last-5)) 0 1
            $capexIT = [Math]::Max([decimal]0,(Blend $buildoutCapex $targetCapex $investmentFade)-$otherCapex)
        }
        $capex = $capexIT+$otherCapex
        if ($sensitivity -eq 'PreFade' -and $year -gt $case.PreFade) {
            $ebit = $revenue*$preFade.Margin
            $capex = $revenue*$preFade.CapexRatio
            $capexIT = $capex*$preFade.ITCapexShare
            $otherCapex = $capex-$capexIT
            $normalDA = $da
            $da = $revenue*$preFade.DARatio
            $daIT = $da*$daIT/$normalDA
            $daPlant = $da*$daPlant/$normalDA
            $daContent = $da*$daContent/$normalDA
            $daAcquired = $da-$daIT-$daPlant-$daContent
            $wcBalance = $revenue*$preFade.WCRatio
            $tradeTarget = $wcBalance-$cashRequired-$advance-$creditBalance
            $wc = $wcBalance-$priorWC
        }
        $interest = $debt*$interestRate
        $tax = ($ebit-$interest)*$taxRate-$taxCredit
        $net = $ebit-$interest-$tax
        $toCommon = $net*(1-$nci)
        $netInvestment = $capex-$da+$wc+$otherReinvestment
        $borrow = $fundingShare*$netInvestment
        $borrow = [Math]::Max(-$debt,$borrow)
        $sale = [decimal]0
        $saleBook = [decimal]0
        if ($id -eq 'G' -and $year -eq 4) { $sale=$proceedsInG; $saleBook=$foregoneOverseasOperatingAssets }
        $unrestrictedTotalFlow = $net-$netInvestment+$borrow+$sale
        $ownerFlow = $unrestrictedTotalFlow*(1-$nci)
        $restricted = [decimal]0
        if ($id -eq 'I' -and $year -ge 2 -and $ownerFlow -gt 0) {
            $restriction = (1-[decimal]$p.DomesticRemittance)* (Bounded (([decimal]$year-1)/3) 0 1)
            $restricted = $ownerFlow*$restriction
            $ownerFlow -= $restricted
        }
        $pv += $ownerFlow/$factor
        $debtOpening = $debt
        $debt += $borrow
        $stock.IT += $capexIT-$daIT
        $stock.Plant += $otherCapex-$daPlant
        $stock.Content += $contentCash-$daContent
        $stock.Acquired += $deals*(1-$goodwillDealShare)-$daAcquired
        $stock.Goodwill += $deals*$goodwillDealShare-$saleBook
        $stock.Advances = $advance
        $stock.OpCash = $cashRequired
        $stock.Trade = $tradeTarget
        $stock.FinanceAsset = $creditBalance
        $ringfenceAssets += $restricted
        $receivables = $revenue*[decimal]0.106+([decimal]0.016*$sales[3])
        $supplierLiabilities = $receivables-$tradeTarget
        $opAssets = $stock.IT+$stock.Plant+$stock.Content+$stock.Acquired+$stock.Goodwill+$stock.OpCash+
            $stock.Advances+$stock.FinanceAsset+$receivables+[Math]::Max([decimal]0,$stock.OtherNet)+$ringfenceAssets
        $opLiabilities = $supplierLiabilities+[Math]::Max([decimal]0,-$stock.OtherNet)
        $paidDistributions = $unrestrictedTotalFlow-$restricted
        $economicEquity += $net+($sale-$saleBook)-$paidDistributions
        Check-Balance $opAssets ($opLiabilities+$debt) $economicEquity "$id P$year"
        $vasGP = (Sum-Amount $grossParts[0..2]) - $costOfSalesDAShare*$da*[decimal]0.345
        $adsGP = $grossParts[3]-$costOfSalesDAShare*$da*[decimal]0.317
        $fbsGP = (Sum-Amount $grossParts[4..7])-$costOfSalesDAShare*$da*[decimal]0.257
        $residualGP = $gross-$vasGP-$adsGP-$fbsGP
        $row = [pscustomobject]@{
            ID=$id; Period=$year; Year=2026+$year; Sales=$sales; Activity=$activity; Yield=$realYield; Shock=$shockAdjust
            DomesticGames=$sales[0]; InternationalGames=$sales[1]; Social=$sales[2]; Marketing=$sales[3]
            Payments=$sales[4]; Finance=$sales[5]; Cloud=$sales[6]; Enterprise=$sales[7]; Others=$sales[8]
            Revenue=$revenue; Growth=$revenue/$previousRev-1; Gross=$gross; VASGross=$vasGP; AdsGross=$adsGP; FBSGross=$fbsGP; OthersGross=$residualGP
            ChannelCost=$channelCash; ContentStaffCost=$staffCash; ServingCost=$servingCash; LeaseTimingExpense=$leaseTimingExpense
            MatureCostChange=$matureCostChange; CoreRD=$rdCore; AIRD=$rdAI; Selling=$selling; Admin=$admin; SBC=$sbc
            EBIT=$ebit; Margin=$ebit/$revenue; DebtOpening=$debtOpening; Interest=$interest; Tax=$tax; TaxRate=$taxRate
            TaxCredit=$taxCredit; NetIncome=$net; CommonIncome=$toCommon; NCIIncome=$net-$toCommon
            DA=$da; Capex=$capex; CapexIT=$capexIT; CapexOther=$otherCapex; ContentSpend=$contentCash
            Acquisitions=$deals; WCChange=$wc; Reinvestment=$otherReinvestment; Borrowing=$borrow
            LoanRate=$interestRate; NetInvestment=$netInvestment; Sale=$sale; RestrictedFlow=$restricted
            OwnerDA=$da*(1-$nci); OwnerCapex=$capex*(1-$nci); OwnerWC=$wc*(1-$nci); OwnerOther=$otherReinvestment*(1-$nci)
            OwnerBorrow=$borrow*(1-$nci); OwnerFlow=$ownerFlow; PV=$ownerFlow/$factor
            ITAsset=$stock.IT; OtherPlant=$stock.Plant; ContentAsset=$stock.Content; OtherIntangibles=$stock.Acquired; Goodwill=$stock.Goodwill
            OperatingCash=$stock.OpCash; Advances=$advance; FinanceAsset=$creditBalance; Receivables=$receivables
            Payables=$supplierLiabilities; RingfencedAssets=$ringfenceAssets; OtherNetOperating=$stock.OtherNet
            Assets=$opAssets; OperatingLiab=$opLiabilities; Debt=$debt; Equity=$economicEquity; Balance=$opAssets-$opLiabilities-$debt-$economicEquity
        }
        $previousRows.Add($row)
        $previousRev = $revenue
        if ($year -eq $case.PreFade) {
            $preFade = @{
                Margin=$ebit/$revenue; CapexRatio=$capex/$revenue; DARatio=$da/$revenue
                WCRatio=$wcBalance/$revenue; ITCapexShare=$capexIT/$capex
            }
        }
    }
    $close = $previousRows[$previousRows.Count-1]
    $terminalSales = $close.Revenue*(1+$terminalGrowth)
    $terminalEbit = $terminalSales*$close.Margin
    $terminalNopat = $terminalEbit*(1-$close.TaxRate)
    $terminalIncome = ($terminalEbit-$debt*$close.LoanRate)*(1-$close.TaxRate)*(1-$nci)
    $terminalInvestment = $terminalGrowth/$return*$terminalNopat
    $terminalBorrow = $fundingShare*$terminalInvestment
    $terminalFlow = $terminalIncome-($terminalInvestment-$terminalBorrow)*(1-$nci)
    if ($id -eq 'I' -and $terminalFlow -gt 0) { $terminalFlow *= [decimal]$p.DomesticRemittance }
    $terminal = $terminalFlow/($rate-$terminalGrowth)
    $pvTerminal = $terminal/$factor
    $excess = Get-ExcessAssets $p $id
    $netEquity = $pv+$pvTerminal+$excess.Total
    @{
        ID=$id; Rows=$previousRows; Raw=$netEquity/$shares; Value=[Math]::Max([decimal]0,$netEquity/$shares)
        PVExplicit=$pv; PVTerminal=$pvTerminal; Excess=$excess.Total; Terminal=$terminal
        R=$return; TerminalNOPAT=$terminalNopat; TerminalNI=$terminalIncome; TerminalNetInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalFlow=$terminalFlow; ReinvestRate=$terminalInvestment/$terminalNopat
        TerminalSales=$terminalSales; TerminalEBIT=$terminalEbit; PreFade=$preFade; L=$stock.L
    }
}

function Measure-Portfolio($p,[decimal]$rate,[string]$sensitivity) {
    $all = [ordered]@{}
    $weighted = [decimal]0
    foreach ($id in $cases.Keys) {
        $run = Invoke-Case $id $rate $sensitivity $p
        $all.Add($id,$run)
        $weighted += $run.Value*[decimal]$cases[$id].P
    }
    @{ Weighted=$weighted; Cases=$all }
}

if ($Mode -eq 'Rank') {
    $base = (Measure-Portfolio $parameters $baseRate 'Base').Weighted
    $ranking = foreach ($key in $ranges.Keys) {
        $low = $parameters.Clone()
        $high = $parameters.Clone()
        $low[$key] = [decimal]$ranges[$key][0]
        $high[$key] = [decimal]$ranges[$key][1]
        $lo = (Measure-Portfolio $low $baseRate 'Base').Weighted
        $hi = (Measure-Portfolio $high $baseRate 'Base').Weighted
        [pscustomobject]@{ Assumption=$key; Initial=$parameters[$key]; Low=$low[$key]; High=$high[$key]
            ValueAtLow=$lo; ValueAtHigh=$hi; Spread=[Math]::Abs($hi-$lo) }
    }
    $ranked = $ranking | Sort-Object Spread -Descending
    if ($WriteSchedules) {
        $ranked | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv')
    }
    "Weighted base: {0:N4}" -f $base
    $ranked | Format-Table -AutoSize | Out-String -Width 190
    return
}

$base = Measure-Portfolio $parameters $baseRate 'Base'
$open = Get-Opening $parameters
$excessNormal = Get-ExcessAssets $parameters 'A'
"r={0:P4}; g={1:P2}; shares={2:N6}; L={3:P4}; IC={4:N4}; cash at valuation={5:N4}; opening debt={6:N4}; excess={7:N4}" -f
    $baseRate,$parameters.LongGrowth,$shares,$open.L,$open.Capital,$treasuryAtValuation,$openingDebt,$excessNormal.Total
"Opening balance: IT {0:N3}, plant {1:N3}, content {2:N3}, acquired IP {3:N3}, goodwill {4:N3}, cash {5:N3}, advances {6:N3}, finance {7:N3}, trade {8:N3}, other {9:N3}, equity {10:N3}" -f
    $open.IT,$open.Plant,$open.Content,$open.Acquired,$open.Goodwill,$open.OpCash,$open.Advances,$open.FinanceAsset,$open.Trade,$open.OtherNet,$open.Equity
"FY26 construction: {0:N3}; owner Q4 organic cash before borrowing, buybacks and off-DCF investing {1:N3}; source cash/listed/unlisted {2:N3}/{3:N3}/{4:N3}" -f
    $annual26,$stubOCF,$excessNormal.Cash,$excessNormal.Listed,$excessNormal.Unlisted

$previousCapital = $null
foreach ($row in $capitalHistory) {
    $estimatedOperating = (To-Usd ($row.Equity+$row.Debt-$row.Treasury-$row.Portfolio-$row.Benefits))+
        [decimal]$parameters.MinimumCash*[decimal]$row.Revenue/802950
    if ($null -ne $previousCapital) {
        "Historical {0}: ending IC {1:N2}, ROIC {2:P2}" -f $row.Year,$estimatedOperating,
            ((To-Usd $row.EBIT)*(1-[decimal]0.20)/(($estimatedOperating+$previousCapital)/2))
    }
    $previousCapital = $estimatedOperating
}

if ($Mode -eq 'Evidence') {
    $first = Measure-Portfolio $initialParameters $baseRate 'Base'
    "Initial versus final probability weighted: {0:N4} to {1:N4}" -f $first.Weighted,$base.Weighted
    foreach ($id in $cases.Keys) {
        "{0}: {1:N4} to {2:N4}" -f $id,$first.Cases[$id].Value,$base.Cases[$id].Value
    }
    return
}
$minus = Measure-Portfolio $parameters ($baseRate-[decimal]0.01) 'Base'
$plus = Measure-Portfolio $parameters ($baseRate+[decimal]0.01) 'Base'
$zeroDebt = Measure-Portfolio $parameters $baseRate 'NoDebt'
$held = Measure-Portfolio $parameters $baseRate 'PreFade'
$valuations = foreach ($id in $cases.Keys) {
    $summary = $base.Cases[$id]
    $finalMargin = $null
    $fiveRev = $null
    $tenRev = $null
    $lastGrowth = $null
    if ($id -ne 'J') {
        $finalMargin = $summary.Rows[$summary.Rows.Count-1].Margin
        $lastGrowth = $summary.Rows[$summary.Rows.Count-1].Growth
        $fiveRev = $summary.Rows[4].Revenue
        $tenRev = $summary.Rows[9].Revenue
    }
    [pscustomobject]@{
        ID=$id; Name=$cases[$id].Name; Probability=$cases[$id].P; Floors=$summary.Value; Raw=$summary.Raw
        Explicit=$summary.PVExplicit; PVTV=$summary.PVTerminal; Excess=$summary.Excess
        Minus100=$minus.Cases[$id].Value; Plus100=$plus.Cases[$id].Value; NoNewDebt=$zeroDebt.Cases[$id].Value
        HoldRatios=$held.Cases[$id].Value; Years=$cases[$id].Years; Margin=$finalMargin
        TerminalR=$summary.R; TerminalReinvestmentRate=$summary.ReinvestRate
        TerminalSales=$summary.TerminalSales; TerminalEBIT=$summary.TerminalEBIT; TerminalNOPAT=$summary.TerminalNOPAT
        TerminalNI=$summary.TerminalNI; TerminalInvestment=$summary.TerminalNetInvestment; TerminalBorrow=$summary.TerminalBorrow
        TerminalFlow=$summary.TerminalFlow; Five=$fiveRev; Ten=$tenRev; LastGrowth=$lastGrowth; DistressAssets=$summary.GrossRecovery; DistressClaims=$summary.Claims
    }
}
if ($WriteSchedules) {
    $valuations | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
    $forecast = foreach ($id in $cases.Keys) {
        foreach ($row in $base.Cases[$id].Rows) {
            $row | Select-Object * -ExcludeProperty Sales,Activity,Yield,Shock
        }
    }
    $forecast | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
    $drivers = foreach ($id in $cases.Keys) {
        foreach ($row in $base.Cases[$id].Rows) {
            for ($line=0; $line -lt 9; $line++) {
                [pscustomobject]@{ ID=$id; Period=$row.Period; Driver=@('DomesticGames','InternationalGames','Social','Marketing','Payments','Finance','Cloud','Enterprise','Others')[$line]
                    ActivityFactor=$row.Activity[$line]; YieldFactor=$row.Yield[$line]; TimingAndStructuralAdjustment=$row.Shock[$line]; Revenue=$row.Sales[$line] }
            }
        }
    }
    $drivers | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-unit-drivers.csv')
}
$valuations | Format-Table ID,Floors,Raw,Five,Ten,Margin,LastGrowth,Minus100,Plus100,NoNewDebt,HoldRatios -AutoSize | Out-String -Width 240
"Weighted {0:N4}; minus 100 {1:N4}; plus 100 {2:N4}; no new borrowing {3:N4}; held ratios {4:N4}" -f
    $base.Weighted,$minus.Weighted,$plus.Weighted,$zeroDebt.Weighted,$held.Weighted
