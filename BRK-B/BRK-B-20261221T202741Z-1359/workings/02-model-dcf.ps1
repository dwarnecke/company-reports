param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$r = $Model.Treasury + $Model.ERP
$g = $Model.Growth
$shares = ($Model.ClassA * $Model.ExchangeRatio + $Model.ClassB) / 1e9
$finDebt = $Model.Debt - $Model.Warehouse
$safetyAssets = $Model.Float + $Model.RetainedSurplus + $Model.MinimumCash
$exBook = $Model.SettledCash + $Model.Bonds + $Model.Listed + $Model.EquityMethodBook - $safetyAssets
$economicTax = $Model.TaxOnGain * ($Model.Listed - $Model.ListedCost) + $Model.AdditionalEquityMethodTax
$exSep = $exBook + ($Model.EquityMethodFair - $Model.EquityMethodBook) - $economicTax
$opAssetsSep = $Model.Assets - $Model.SecuritiesPayable - $exBook
$opLiabsSep = $Model.Liabilities - $Model.SecuritiesPayable - $finDebt - $Model.InvestmentBookDTL - $Model.RepurchasePayable
$investedSep = $opAssetsSep - $opLiabsSep
$L = $finDebt / $investedSep
$issued = $Model.IssuanceYen / $Model.YenPerUSD
$preValuationFreeCash = ($Model.Q4GroupCashOperations - $Model.Q4GroupCashCapex) * $Model.ElapsedQ4
$excess = $exSep + $issued + $preValuationFreeCash - $Model.RepurchasePayable - $Model.PostCloseOctRepurchases
$openDebt = $finDebt + $issued
$productiveOpen = $Model.ProductiveAssets + ($Model.Q4GroupCashCapex - $Model.Q4DA) * $Model.ElapsedQ4
$tradeOpen = $Model.TradeAssets + $Model.TradeStub
$tradePayOpen = $Model.TradePayables
$insuranceOffset = $Model.InsuranceGross - $Model.Float
$opAssetOther = $opAssetsSep - $Model.ProductiveAssets - $Model.TradeAssets - $safetyAssets - $insuranceOffset
$opLiabOther = $opLiabsSep - $Model.InsuranceGross - $Model.TradePayables

function Get-Blend([double]$First,[double]$Last,[double]$Weight) {
    $First + ($Last - $First) * $Weight
}

function Get-Sales([hashtable]$Segment,[int]$Period) {
    $sales = $Segment.FY27
    for ($yr=2; $yr -le $Period; $yr++) {
        $fade = ($yr - 1) / 9.
        $price = Get-Blend $Segment.Price .021 $fade
        $volume = Get-Blend $Segment.Volume (($g - .021) / 1.021) $fade
        $sales *= (1 + $price) * (1 + $volume)
    }
    $sales
}

function Get-Operations([string]$Id) {
    $previousSales = @{}
    $previousCRevenue = 0.
    $previousDealRevenue = 0.
    $incrementalEnergyPlant = 0.
    foreach ($year in 1..10) {
        $step = $year - 1
        $maturity = $step / 9.
        $ramp = [math]::Min(1.,[math]::Max(0.,($year - 2.) / 4.))
        $detail = [System.Collections.Generic.List[object]]::new()
        foreach ($seg in $Definitions) {
            $code = $seg.Id
            $trend = Get-Sales $seg $year
            if ($code -eq 'Pilot') {
                # Pump-price pass-through, at unchanged store/handling gross economics per unit.
                $trend *= @(1.,.913,.862,.864,.866,.873,.888,.902,.920,.934)[$step]
            }
            $factor = switch ($seg.Cycle) {
                'Rail' { $Model.RailCycle[$step] }
                'Factory' { $Model.FactoryCycle[$step] }
                'Housing' { $Model.HousingCycle[$step] }
                'Service' { if ($code -eq 'McLane') { 1 - .30*(1-$Model.ServiceCycle[$step]) } else { $Model.ServiceCycle[$step] } }
                default { 1. }
            }
            $pathSales = switch ("$Id/$code") {
                'D/BNSF' { 1 - .085*$ramp }
                'E/PowerGrid' { 1 - .085*$ramp }
                'F/BHRG' { 1 - .28*$ramp }
                default { 1. }
            }
            $rev = $trend * $factor * $pathSales
            if ($code -eq 'PowerGrid') {
                # Forecast the announced Washington perimeter change in each continuing business.
                $removedSales = if ($year -eq 1) { .5*$Model.WashingtonFullYearRevenue } else { $Model.WashingtonFullYearRevenue*[math]::Pow(1+$g,$year-2) }
                $rev -= $removedSales
            }
            $variable = Get-Blend $seg.Direct $seg.MatureDirect $maturity
            $fixed = $seg.Fixed * (1 - .015 * $maturity)
            if ($code -eq 'GEICO') { $variable += $Model.AutoLossShock[$step] }
            if ($code -eq 'BHRG' -and $Id -eq 'F') { $variable += .022*$ramp }
            if ($code -eq 'BNSF') { $fixed += -$Model.RailMarginShock[$step] + $(if ($Id -eq 'D') { .021*$ramp } else { 0. }) }
            if ($seg.Cycle -in @('Factory','Housing','Service') -and $code -notin @('McLane','Pilot')) {
                # Short-run labor, property and plant cost is only partly avoidable at lower volumes.
                $fixed *= 1 + .55*(1/$factor - 1)
            }
            if ($code -eq 'PowerGrid' -and $Id -eq 'E') { $fixed += .027*$ramp }
            if ($code -eq 'Pilot') {
                # Apply spread in dollars before dividing by realized fuel revenue.
                $scale = $trend / (Get-Sales $seg $year)
                $variable = 1 - (1-$seg.Direct)/$scale
                $fixed /= $scale
            }
            $da = $rev * $seg.DA
            $cap = $rev * $seg.Cap
            if ($code -eq 'PowerGrid') {
                $cap = @(10.83,8.75,8.20,7.90,7.80,7.85,8.0,8.18,8.38,8.60)[$step]
                if ($Id -eq 'E') { $cap *= 1 - .125*$ramp }
            }
            if ($code -eq 'EnergyOther') {
                $cap = @(1.27,1.25,1.26,1.27,1.31,1.35,1.39,1.43,1.47,1.51)[$step]
            }
            if ($code -eq 'BNSF' -and $Id -eq 'D') { $cap *= 1 - .065*$ramp }
            if ($seg.Cycle -eq 'Housing') { $cap *= 1-.30*(1-$factor) }
            if ($code -eq 'Pilot') {
                $nonFuelScale = (Get-Sales $seg $year) * $factor
                $da = $nonFuelScale * $seg.DA
                $cap = $nonFuelScale * $seg.Cap
            }
            if ($Model.MatureCapexReserve.ContainsKey($code)) {
                $cap += $Model.MatureCapexReserve[$code] * [math]::Max(0.,($year-7)/3.)
            }
            $variableCost = $rev*$variable
            $fixedCost = $rev*$fixed
            if ($year -eq 1) {
                $q4Variable = $seg.Direct
                if ($code -eq 'GEICO') { $q4Variable = .773 }
                if ($code -eq 'BNSF') { $q4Variable = .250 }
                if ($code -eq 'Housing') { $q4Variable = .739 }
                $q4Cap = $seg.Q4 * $seg.Cap
                if ($code -eq 'BNSF') { $q4Cap = $Model.Q4RailCapex }
                if ($code -eq 'PowerGrid') { $q4Cap = $Model.Q4RegulatedCapex - .32 }
                if ($code -eq 'EnergyOther') { $q4Cap = .32 }
                $variableCost = $seg.Q4*$q4Variable*$Model.Stub26 + $variableCost*$Model.Stub27
                $fixedCost = $seg.Q4*$seg.Fixed*$Model.Stub26 + $fixedCost*$Model.Stub27
                $da = $seg.Q4*$seg.DA*$Model.Stub26 + $da*$Model.Stub27
                $cap = $q4Cap*$Model.Stub26 + $cap*$Model.Stub27
                $rev = $seg.Q4*$Model.Stub26 + $rev*$Model.Stub27
                # Annual run rate on Dec. 21, extending nine months with the Q4 stub estimate.
                $previousSales[$code] = $seg.Opening
            }
            $wc = ($rev - $previousSales[$code]) * $seg.WC
            $previousSales[$code] = $rev
            $detail.Add([pscustomobject]@{
                Id=$Id; Year=$year; Segment=$code; Revenue=$rev; Direct=$variableCost; Fixed=$fixedCost; DA=$da; Capex=$cap
                WC=$wc; Other=0.; Ebit=$rev-$variableCost-$fixedCost-$da
            })
        }
        if ($Id -eq 'C') {
            $sales = $Model.EnergyExtraRevenue[$step]
            $grossCap = $Model.EnergyExtraCapex[$step]
            $runDep = $incrementalEnergyPlant * $Model.EnergyExtraDep
            $incrementalEnergyPlant += $grossCap - $runDep
            $fixedAmount = $sales*(1-.31-$Model.EnergyExtraMargin) - $runDep
            $detail.Add([pscustomobject]@{
                Id=$Id;Year=$year;Segment='ContractedLoad';Revenue=$sales;Direct=$sales*.31;Fixed=$fixedAmount;DA=$runDep
                Capex=$grossCap; WC=($sales-$previousCRevenue)*.06
                Other=-$grossCap*$Model.EnergyEarlyCustomerFundingFraction;Ebit=$sales*$Model.EnergyExtraMargin
            })
            $previousCRevenue = $sales
        }
        if ($Id -in @('B','G')) {
            $deal = if ($Id -eq 'B') { $Model.BSales[$step] } else { $Model.GSales[$step] }
            $cashPaid = if ($Id -eq 'B') { $Model.BSpend[$step] } else { $Model.GSpend[$step] }
            $dealMargin = if ($Id -eq 'B') { .125 + .024*$maturity } else { .051 + .017*$maturity }
            # Opening inventory and receivables acquired in the purchase price are included in Other.
            $purchasedOrSold = if ($cashPaid -ne 0) { $deal-$previousDealRevenue } else { 0. }
            $detail.Add([pscustomobject]@{
                Id=$Id;Year=$year;Segment='NewPlatforms';Revenue=$deal;Direct=$deal*.68
                Fixed=$deal*(1-.68-.032-$dealMargin);DA=$deal*.032;Capex=$deal*.039
                WC=($deal-$previousDealRevenue-$purchasedOrSold)*.18;Other=$cashPaid;Ebit=$deal*$dealMargin
            })
            $previousDealRevenue = $deal
        }
        $boltOnRevenue = .35*($year-.5)
        $detail.Add([pscustomobject]@{
            Id=$Id;Year=$year;Segment='RoutineBoltOns';Revenue=$boltOnRevenue;Direct=$boltOnRevenue*.70
            Fixed=$boltOnRevenue*.15;DA=$boltOnRevenue*.025;Capex=$boltOnRevenue*.025
            WC=0.;Other=.42;Ebit=$boltOnRevenue*.125
        })
        [pscustomobject]@{
            Year=$year; Rows=$detail; Sales=($detail.Revenue | Measure-Object -Sum).Sum
            EBIT=($detail.Ebit | Measure-Object -Sum).Sum
            DA=($detail.DA | Measure-Object -Sum).Sum; Capex=($detail.Capex | Measure-Object -Sum).Sum
            WC=($detail.WC | Measure-Object -Sum).Sum; Other=($detail.Other | Measure-Object -Sum).Sum
            GEICO=$previousSales.GEICO; Primary=$previousSales.Primary; Reinsurance=$previousSales.BHRG
        }
    }
}

function Get-Value([object[]]$Operations,[string]$Id,[double]$Discount,[string]$Case,[int]$PeakYear=0) {
    $debt = $openDebt
    $productive = $productiveOpen
    $trade = $tradeOpen
    $tradePayables = $tradePayOpen
    $float = $Model.Float
    $surplus = $Model.RetainedSurplus
    $minCash = $Model.MinimumCash
    $bookMinority = $Model.Minority
    $otherLiabs = $opLiabOther
    $offset = $insuranceOffset
    $equity = $productive+$trade+$opAssetOther+$float+$offset+$surplus+$minCash-($float+$offset+$tradePayables+$otherLiabs)-$debt-$bookMinority
    $pv = 0.
    $last = $null
    $schedule = [System.Collections.Generic.List[object]]::new()
    $lastSales = ($Definitions.Opening | Measure-Object -Sum).Sum
    $peak = $null
    foreach ($op in $Operations) {
        $year = $op.Year
        $maturity = ($year-1)/9.
        $growingBase = [math]::Pow(1+$g,$year-1)
        $rev = $op.Sales
        $assetYield = Get-Blend $Model.RetainedYieldOpen $Model.RetainedYieldMature $maturity
        $retainedProfit = ($float+$surplus) * $assetYield
        $corp = $Model.Corporate * $growingBase
        $wildfireCash = if ($Id -eq 'E') { $Model.Wildfire[$year-1] } else { 0. }
        $netEbit = $op.EBIT+$retainedProfit+$corp-$wildfireCash
        $interestRate = Get-Blend $Model.InterestOpen $Model.InterestMature $maturity
        if ($Id -eq 'E' -and $year -in 2..6) { $interestRate += .0025 }
        $interest = $debt*$interestRate
        $credits = Get-Blend $Model.OpeningCredits $Model.ClosingCredits $maturity
        if ($Id -eq 'C') { $credits += .07*[math]::Min($year-1,5) }
        $capex = $op.Capex
        $da = $op.DA
        $wc = $op.WC
        if ($Case -eq 'Peak' -and $year -eq $PeakYear) {
            $peak = @{ Ebit=$netEbit/$rev; Capex=$capex/$rev; DA=$da/$rev; WC=$wc/$rev }
        }
        if ($Case -eq 'Peak' -and $null -ne $peak) {
            $netEbit = $peak.Ebit*$rev
            $capex = $peak.Capex*$rev
            $da = $peak.DA*$rev
            $wc = $peak.WC*$rev
        }
        $tax = ($netEbit-$interest)*$Model.BookTax-$credits
        $ni = $netEbit-$interest-$tax-$Model.MinorityEarnings*$growingBase
        $nextFloat = [math]::Max(130.,$Model.Float + .44*($op.GEICO-45.612) + 1.45*($op.Primary-18.566) + 2.80*($op.Reinsurance-25.797) - .50*$year)
        $nextSurplus = $Model.RetainedSurplus + .79*($op.GEICO+$op.Primary+$op.Reinsurance-89.975)
        $nextMinCash = $Model.MinimumCash * [math]::Pow(1+$g,$year)
        $pooledInvestment = $nextSurplus-$surplus + $nextMinCash-$minCash
        $settleAccrued = $Model.CashClaimsAlreadyAccrued[$year-1]
        $divest = if ($year -eq 1) { $Model.WashingtonNetCash } else { 0. }
        $requiredFunding = $op.Other
        $other = $requiredFunding + $pooledInvestment + $settleAccrued - $divest
        $netInvestment = $capex-$da+$wc+$other
        $lendingShare = $L
        if ($Id -eq 'B' -and $Model.BSpend[$year-1] -gt 0) { $lendingShare = $L-.035 }
        if ($Id -eq 'E' -and $year -in 2..5) { $lendingShare = $L*.65 }
        if ($Id -eq 'G' -and $year -eq 2) { $lendingShare = .12 }
        $borrow = if ($Case -eq 'NoBorrow') { 0. } else { $lendingShare*$netInvestment }
        $ocf = $ni-$netInvestment+$borrow
        $pvYear = $ocf / [math]::Pow(1+$Discount,$year)
        $pv += $pvYear
        $debt += $borrow
        $equity += $ni-$ocf
        $customerFunding = if ($Id -eq 'C') { $Model.EnergyExtraCapex[$year-1]*$Model.EnergyEarlyCustomerFundingFraction } else { 0. }
        $acquiredWorkingCapital = 0.
        if ($Id -in @('B','G')) {
            $dealSales = if ($Id -eq 'B') { $Model.BSales } else { $Model.GSales }
            $dealSpending = if ($Id -eq 'B') { $Model.BSpend } else { $Model.GSpend }
            if ($year -gt 1 -and $dealSpending[$year-1] -ne 0) {
                $acquiredWorkingCapital = .18*($dealSales[$year-1]-$dealSales[$year-2])
            }
        }
        $productive += $capex-$da+$requiredFunding-$divest+$customerFunding-$acquiredWorkingCapital
        $payablesChange = .088*($rev-$lastSales)
        $tradePayables += $payablesChange
        $trade += $wc+$payablesChange+$acquiredWorkingCapital
        $otherLiabs += $customerFunding-$settleAccrued
        $offset *= $nextFloat/$float
        $float = $nextFloat
        $surplus = $nextSurplus
        $minCash = $nextMinCash
        $assets = $productive+$trade+$opAssetOther+$float+$offset+$surplus+$minCash
        $liabs = $float+$offset+$tradePayables+$otherLiabs
        $invested = $assets-$liabs
        $difference = $invested-$debt-$equity-$bookMinority
        if ([math]::Abs($difference) -gt .000001) { throw "Operating balance sheet does not balance for $Id in P$year, $Case" }
        $last = [pscustomobject]@{
            Id=$Id; Year=$year; Revenue=$rev; Growth=$rev/$lastSales-1; EBIT=$netEbit; Margin=$netEbit/$rev
            RetainedIncome=$retainedProfit; Corp=$corp; Wildfire=$wildfireCash; Interest=$interest; Tax=$tax; NI=$ni
            DandA=$da; Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment; Borrow=$borrow; OCF=$ocf; PV=$pvYear
            Productive=$productive; TradeAssets=$trade; RequiredCashAndInvestments=$float+$surplus+$minCash
            Float=$float; Surplus=$surplus; MinCash=$minCash; InsuranceOffsets=$offset; GrossInsurance=$float+$offset
            OtherOpAssets=$opAssetOther; OpPayables=$tradePayables; OtherOpLiabilities=$otherLiabs
            Assets=$assets; OperatingLiabilities=$liabs; Invested=$invested; Debt=$debt; Common=$equity; Minority=$bookMinority; Check=$difference
            Rate=$interestRate; Credits=$credits
        }
        $lastSales = $rev
        $schedule.Add($last)
    }
    $terminalEbit = $last.EBIT*(1+$g)
    $terminalCredits = $last.Credits*(1+$g)
    $terminalNOPAT = $terminalEbit*(1-$Model.BookTax)+$terminalCredits
    $terminalInterest = $debt*$last.Rate
    $terminalNI = $terminalNOPAT - $terminalInterest*(1-$Model.BookTax) - $Model.MinorityEarnings*[math]::Pow(1+$g,10)
    $terminalInv = ($g/$Model.MoatReturn)*$terminalNOPAT
    $terminalBorrow = if ($Case -eq 'NoBorrow') { 0. } else { $L*$terminalInv }
    $terminalOCF = $terminalNI-$terminalInv+$terminalBorrow
    $terminalValue = $terminalOCF/($Discount-$g)
    $pvTV = $terminalValue/[math]::Pow(1+$Discount,10)
    [pscustomobject]@{
        Id=$Id;Rows=$schedule; PVExplicit=$pv; PVTerminal=$pvTV; Excess=$excess; EquityValue=$pv+$pvTV+$excess
        ShareValue=[math]::Max(0.,($pv+$pvTV+$excess)/$shares); TerminalNI=$terminalNI; TerminalNOPAT=$terminalNOPAT
        TerminalInvestment=$terminalInv; TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOCF; TerminalValue=$terminalValue
        TerminalEBIT=$terminalEbit; TerminalInterest=$terminalInterest; TerminalRevenue=$last.Revenue*(1+$g); PeakYear=$PeakYear
    }
}

function Get-Recovery([double]$Discount) {
    $market = ($Model.Listed+$Model.EquityMethodFair)*$Model.MarketRecovery
    $productive = $Model.PhysicalProperty*$Model.PhysicalRecovery + ($Model.ProductiveAssets-$Model.PhysicalProperty)*$Model.IntangibleRecovery
    $trade = $Model.TradeAssets*$Model.TradeRecovery
    $other = $opAssetOther*$Model.OtherRecovery
    $nonInsuranceOpLiabs = $opLiabOther+$tradePayOpen
    # Remove deferred operating tax from book claims, replace with realization/wind-down tax.
    $remainingOperatingTax = $Model.ConsolidatedDeferredTax-$Model.InvestmentBookDTL
    $claims = $Model.Float + $Model.DistressClaims
    $access = $Model.RestrictedSurvivalValue
    $grossAssets = $Model.DistressCash+$Model.Bonds+$market+$productive+$trade+$other
    $creditors = $claims+$nonInsuranceOpLiabs-$remainingOperatingTax+$openDebt+$Model.DistressTaxes+$Model.WindDownCosts+$Model.Minority
    $unfloored = $grossAssets-$creditors-$access
    $pv = $unfloored/[math]::Pow(1+$Discount,$Model.RecoveryYear)
    [pscustomobject]@{
        Cash=$Model.DistressCash; Bonds=$Model.Bonds; Market=$market; Productive=$productive; Trade=$trade; Other=$other
        Gross=$grossAssets; Insurance=$claims; OtherOperating=$nonInsuranceOpLiabs-$remainingOperatingTax
        Debt=$openDebt; Tax=$Model.DistressTaxes; WindDown=$Model.WindDownCosts; Minority=$Model.Minority
        Restricted=$access; Unfloored=$unfloored; PVUnfloored=$pv; PerShareUnfloored=$pv/$shares
        ShareValue=[math]::Max(0.,$pv/$shares)
    }
}

$openingSales = @(45.612,18.566,25.797,26.062,21.6,6.916,11.60,14.62,23.6,21.0,14.0,14.479,13.65,33.832,48.561,55.442)
for ($segmentNo=0; $segmentNo -lt $Definitions.Count; $segmentNo++) {
    $Definitions[$segmentNo].Opening = $openingSales[$segmentNo]
}
$opening = [pscustomobject]@{
    ValuationDate=$Model.AsOf; Treasury=$Model.Treasury; ERP=$Model.ERP; Rate=$r; Growth=$g; SharesBn=$shares
    SeptemberOpAssets=$opAssetsSep; SeptemberOpLiabilities=$opLiabsSep; SeptemberInvestedCapital=$investedSep
    SeptemberFinancingDebt=$finDebt; SeptemberExcess=$exSep; GrossExcessBook=$exBook
    OperatingCapitalPool=$safetyAssets; InvestmentTax=$economicTax; ValuationExcess=$excess
    GrossNewDebt=$issued; StubSurplusCash=$preValuationFreeCash; ValuationDebt=$openDebt; Leverage=$L
}
$historicalCapital = foreach ($financial in $Model.Historical) {
    $required = $financial.Float+$Model.RetainedSurplus+$Model.MinimumCash
    $historicalExcess = $financial.Cash+$financial.Bonds+$financial.Listed+$financial.EquityMethod-$required-$financial.DTL
    [pscustomobject]@{
        Year=$financial.Year
        Capital=$financial.Equity+$financial.Debt-$historicalExcess
        OperatingNOPAT=($financial.EBIT+($required-$Model.MinimumCash)*$Model.RetainedYieldOpen)*(1-$Model.BookTax)+$financial.Credits
    }
}
$history = [pscustomobject]@{
    IC2024=$historicalCapital[0].Capital; IC2025=$historicalCapital[1].Capital
    NOPAT2025=$historicalCapital[1].OperatingNOPAT
    ROIC2025=$historicalCapital[1].OperatingNOPAT/(($historicalCapital[0].Capital+$historicalCapital[1].Capital)/2.)
}
$baseResults = [System.Collections.Generic.List[object]]::new()
$resultRows = [System.Collections.Generic.List[object]]::new()
$segmentRows = [System.Collections.Generic.List[object]]::new()
foreach ($outcome in $Outcomes) {
    $id = $outcome.Id
    if ($id -eq 'H') {
        $recovery = Get-Recovery $r
        $resultRows.Add([pscustomobject]@{
            Id=$id;Name=$outcome.Name;Probability=$outcome.Probability;Base=$recovery.ShareValue
            Minus100=(Get-Recovery ($r-.01)).ShareValue;Plus100=(Get-Recovery ($r+.01)).ShareValue
            NoBorrow=$recovery.ShareValue;PeakMargins=$recovery.ShareValue;PeakPeriod=0
        })
        continue
    }
    $ops = @(Get-Operations $id)
    foreach ($line in $ops) { $segmentRows.AddRange([object[]]$line.Rows.ToArray()) }
    $base = Get-Value $ops $id $r 'Base'
    $peakPeriod = ($base.Rows | Sort-Object @{Expression='Margin';Descending=$true}, Year | Select-Object -First 1).Year
    $base.PeakYear = $peakPeriod
    $baseResults.Add($base)
    $resultRows.Add([pscustomobject]@{
        Id=$id;Name=$outcome.Name;Probability=$outcome.Probability;Base=$base.ShareValue
        Minus100=(Get-Value $ops $id ($r-.01) 'Base').ShareValue
        Plus100=(Get-Value $ops $id ($r+.01) 'Base').ShareValue
        NoBorrow=(Get-Value $ops $id $r 'NoBorrow').ShareValue
        PeakMargins=(Get-Value $ops $id $r 'Peak' $peakPeriod).ShareValue;PeakPeriod=$peakPeriod
    })
}
$weighted = ($resultRows | ForEach-Object { $_.Base * $_.Probability } | Measure-Object -Sum).Sum
if ([math]::Abs(($resultRows.Probability | Measure-Object -Sum).Sum-1.) -gt .000001) { throw 'Outcome weights must sum to one' }
foreach ($base in $baseResults) {
    $anchor = $Outcomes | Where-Object Id -eq $base.Id
    if ([math]::Abs($base.Rows[4].Revenue/$anchor.P5-1) -gt .25 -or [math]::Abs($base.Rows[9].Revenue/$anchor.P10-1) -gt .25) {
        throw "Research size gate failed for $($base.Id)"
    }
    if ([math]::Abs($base.Rows[9].Growth-$g) -gt .02) { throw "Terminal growth gate failed for $($base.Id)" }
}

function Get-MdRow([object[]]$Values) {
    '| ' + (($Values | ForEach-Object { if ($_ -is [double] -or $_ -is [decimal]) { $_.ToString('F2',[cultureinfo]::InvariantCulture) } else { $_ } }) -join ' | ') + ' |'
}

$opening | Format-List
$history | Format-List
$resultRows | Format-Table Id,Name,Probability,Base,Minus100,Plus100,NoBorrow,PeakMargins,PeakPeriod
$recovery | Format-List
"Probability-weighted value per B share: {0:F2}" -f $weighted
if ($WriteSchedules) {
    $baseResults | ForEach-Object { $_.Rows } | Export-Csv (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
    $segmentRows | Export-Csv (Join-Path $PSScriptRoot '02-model-segments.csv') -NoTypeInformation
    $resultRows | Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    $opening | Export-Csv (Join-Path $PSScriptRoot '02-model-opening.csv') -NoTypeInformation
    $history | Export-Csv (Join-Path $PSScriptRoot '02-model-historical-roic.csv') -NoTypeInformation
    $recovery | Export-Csv (Join-Path $PSScriptRoot '02-model-recovery.csv') -NoTypeInformation
    $scheduleText = foreach ($base in $baseResults) {
        "### $($base.Id)"
        ''
        '| P | Sales | EBIT (margin) / interest / tax / NI | Capex / D&A / WC / other | Net investment / new debt / OCF | Operating assets / operating liabilities / debt / common |'
        '|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $base.Rows) {
            Get-MdRow @(
                $row.Year, $row.Revenue,
                ('{0:F1} ({1:P1}) / {2:F1} / {3:F1} / {4:F1}' -f $row.EBIT,$row.Margin,$row.Interest,$row.Tax,$row.NI),
                ('{0:F1} / {1:F1} / {2:F1} / {3:F1}' -f $row.Capex,$row.DandA,$row.WC,$row.Other),
                ('{0:F1} / {1:F1} / {2:F1}' -f $row.NetInvestment,$row.Borrow,$row.OCF),
                ('{0:F1} / {1:F1} / {2:F1} / {3:F1}' -f $row.Assets,$row.OperatingLiabilities,$row.Debt,$row.Common)
            )
        }
        ''
    }
    $scheduleText | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
    $terminalText = @(
        '| ID | Revenue | EBIT | NOPAT | NI | Net investment | Borrow | OCF | Unadjusted TV | PV explicit | PV TV | Equity |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($base in $baseResults) {
            Get-MdRow @($base.Id,$base.TerminalRevenue,$base.TerminalEBIT,$base.TerminalNOPAT,$base.TerminalNI,$base.TerminalInvestment,$base.TerminalBorrow,$base.TerminalOCF,$base.TerminalValue,$base.PVExplicit,$base.PVTerminal,$base.EquityValue)
        }
    )
    $terminalText | Set-Content (Join-Path $PSScriptRoot '02-model-terminal.md') -Encoding UTF8
    $sizeText = @(
        '| ID | P5 modeled / research | Gap | P10 modeled / research | Gap | P10 growth | P10 EBIT margin |'
        '|---|---:|---:|---:|---:|---:|---:|'
        foreach ($base in $baseResults) {
            $anchor = $Outcomes | Where-Object Id -eq $base.Id
            $p5 = $base.Rows[4]
            $p10 = $base.Rows[9]
            Get-MdRow @($base.Id,('{0:F1} / {1:F0}' -f $p5.Revenue,$anchor.P5),('{0:P1}' -f ($p5.Revenue/$anchor.P5-1)),
                ('{0:F1} / {1:F0}' -f $p10.Revenue,$anchor.P10),('{0:P1}' -f ($p10.Revenue/$anchor.P10-1)),
                ('{0:P2}' -f $p10.Growth),('{0:P2}' -f $p10.Margin))
        }
    )
    $sizeText | Set-Content (Join-Path $PSScriptRoot '02-model-size.md') -Encoding UTF8
    $recoveryText = @(
        '| Item | USD bn |'
        '|---|---:|'
        foreach ($line in $recovery.PSObject.Properties) { Get-MdRow @($line.Name,$line.Value) }
    )
    $recoveryText | Set-Content (Join-Path $PSScriptRoot '02-model-recovery.md') -Encoding UTF8
    $valueText = @(
        '| ID | Minus 100 bp | Plus 100 bp | No net new borrowing | Peak ratios |'
        '|---|---:|---:|---:|---:|'
        foreach ($result in $resultRows) { Get-MdRow @($result.Id,$result.Minus100,$result.Plus100,$result.NoBorrow,$result.PeakMargins) }
        ''
        '| ID | Name | Probability | Per-share value |'
        '|---|---|---:|---:|'
        foreach ($result in $resultRows) { Get-MdRow @($result.Id,$result.Name,$result.Probability,$result.Base) }
        Get-MdRow @('','Probability weighted',1.,$weighted)
    )
    $valueText | Set-Content (Join-Path $PSScriptRoot '02-model-values.md') -Encoding UTF8
}
