param([decimal]$ForeignReserve=102,[decimal]$ShareDelta=0,[decimal]$ExcessDelta=0,[decimal]$RateDelta=0,[decimal]$CReturnDelta=0,[switch]$WriteTables)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Source anchors from the Q3 SEC exhibit and the prepared remarks. USD millions.
$publishedQuarterCash = [decimal]1869.028 + [decimal]5858.175
$valuationDate = [datetime]'2026-12-04'
$quarterEnd = [datetime]'2027-01-31'
$previousQuarterEnd = [datetime]'2026-10-31'
$stub = [decimal]($quarterEnd - $valuationDate).Days / ($quarterEnd - $previousQuarterEnd).Days
$quarterRevenue = [decimal]3715.5 - [decimal]2764.347
$quarterEbit = [decimal]415 - [decimal]130 - [decimal]4.4
$quarterCashFlow = [decimal]1625 - [decimal]1584.235
$publishedTradeNwc = [decimal]604.824 - [decimal]142.402 - [decimal]951.929
$balanceSheetEquity = [decimal]8128.872
$basicDiluted = [decimal]167.650 + $ShareDelta
$excessAssets = $publishedQuarterCash + ($quarterCashFlow - [decimal]6)*(1-$stub) - $operatingCashFloor - $ForeignReserve + $ExcessDelta
$rate = [decimal]0.0508 + [decimal]0.0462 + $RateDelta
$leverage = [decimal]0 / ($balanceSheetEquity - $publishedQuarterCash - [decimal]246.045 + [decimal]1.926 + $operatingCashFloor)
$names = [ordered]@{A='Vault Standardization';B='Commercial Unbundling';C='Paid Workflow Automation';D='Record Portability';E='Capital Impairment'}
$groups = @((0..2),(3..6))

function Sum-Decimal($items) {
    $total = [decimal]0
    foreach ($item in $items) { $total += [decimal]$item }
    $total
}

function Discount([decimal]$cash,[decimal]$rate,[int]$periods) {
    $factor = [decimal]1
    for ($i=0; $i -lt $periods; $i++) { $factor *= 1+$rate }
    $cash/$factor
}

if ((Discount 121 ([decimal]0.10) 2) -ne 100) { throw 'Known decimal test failed' }
if ($publishedQuarterCash -ne $cashSecuritiesOct) { throw "Liquidity inputs do not tie: $publishedQuarterCash" }
if ($rate -le $g) { throw 'Discount rate must exceed perpetual growth' }

$quarterSub = [decimal[]]@(0)*7
$periodSub = [decimal[]]@(0)*7
$quarterSvc = [decimal[]]@(0)*2
$periodSvc = [decimal[]]@(0)*2
$fy27Groups = [decimal[]]@(1414,1683)
for ($j=0; $j -lt 2; $j++) {
    $quarterFraction = 1-$fy27SubNine[$j]/$fy27Groups[$j]
    foreach ($i in $groups[$j]) {
        $annual = $fy27Subscription[$i]
        $quarterSub[$i] = $annual*$quarterFraction
        $expectedFY28 = $annual*(1+$fy28Volume[$i])*(1+$fy28Yield[$i])
        $periodSub[$i] = $stub*$quarterSub[$i] + (1-$stub*$quarterFraction)*$expectedFY28
    }
    $annualService = $services27*$servicesNine[$j]/(Sum-Decimal $servicesNine)
    $quarterSvc[$j] = $annualService - $servicesNine[$j]
    $periodSvc[$j] = $stub*$quarterSvc[$j] + ($annualService-$stub*$quarterSvc[$j])*(1+$services28ProjectGrowth[$j])*(1+$services28Price)
}
if ([math]::Abs((Sum-Decimal ($quarterSub + $quarterSvc)) - $quarterRevenue) -gt [decimal]0.000000001) { throw 'Fiscal Q4 revenue split does not tie' }

function Get-Audit([string]$id,[decimal]$discount,[bool]$frozen,[bool]$noNewDebt) {
    $c = $caseInputs[$id]
    if ($id -eq 'E') {
        $raw = (Discount ($c.CashAtEvent+$c.AssetRecoveries-$c.Claims) $discount $c.End)/$basicDiluted
        return [pscustomobject]@{Id=$id; Prob=$c.Prob; Value=[math]::Max([decimal]0,$raw); Raw=$raw}
    }
    $pool = $periodSub.Clone()
    $svc = $periodSvc.Clone()
    $debt = [decimal]0
    $debtShare = $leverage
    if ($noNewDebt) { $debtShare = [decimal]0 }
    $carriedQuarter = 1-$stub
    $oldTrade = $publishedTradeNwc + $carriedQuarter*(($quarterEbit+$q4InterestAndOther)*(1-$taxRate)+$q4Sbc+$q4DA-$quarterCashFlow)
    $fixedAssets = $fixedOct+$carriedQuarter*($q4Capex-$q4DA+$q4Amort)
    $intangibleAssets = $intangiblesOct-$carriedQuarter*$q4Amort
    $commAssets = $commissionsOct
    $oldCash = $operatingCashFloor
    $operatingEquity = $oldCash+$oldTrade+$fixedAssets+$intangibleAssets+$commAssets+$goodwillOct+$rouOct+$otherAssetsOct-$leasesOct-$otherLiabilitiesOct
    $priorCapital = $operatingEquity
    $costPoints = ,(@(1)+$openingCosts)
    foreach ($point in $c.Costs) { $costPoints += ,$point }
    $pvFlows = [decimal]0
    $preFade = $null
    $maxResidual = [decimal]0
    $schedule = foreach ($year in 1..$c.End) {
        if ($year -gt 1) {
            $phase = @($c.Volume | Where-Object { $_[0] -le $year })[-1]
            for ($j=0; $j -lt 2; $j++) {
                $active = $groups[$j]
                $units = Sum-Decimal @(foreach ($i in $active) {$pool[$i]*[decimal]$phase[$i+1]})
                $svc[$j] *= (1+$units/(Sum-Decimal $pool[$active])*[decimal]$c.ServiceVolumeFactor[$j])*(1+$c.ServicePrice)
            }
            foreach ($i in 0..6) { $pool[$i] *= (1+[decimal]$phase[$i+1])*(1+[decimal]$c.Price[$i]) }
        }

        $yearForCosts = $year
        if ($frozen -and $year -gt $c.Fade) { $yearForCosts = $c.Fade }
        $rightIndex = 1
        while ([int]$costPoints[$rightIndex][0] -lt $yearForCosts) { $rightIndex++ }
        $from = $costPoints[$rightIndex-1]
        $to = $costPoints[$rightIndex]
        $distance = ([decimal]$yearForCosts-[decimal]$from[0])/([decimal]$to[0]-[decimal]$from[0])
        $costs = [decimal[]]@(foreach ($i in 1..10) { (1-$distance)*[decimal]$from[$i]+$distance*[decimal]$to[$i] })
        $agents = [decimal]$c.AI[$year-1]
        $commercialSub = Sum-Decimal $pool[0..2]
        $developmentSub = Sum-Decimal $pool[3..6]
        $services = Sum-Decimal $svc
        $sales = $commercialSub+$developmentSub+$services+$agents
        $capitalSpend = $sales*$costs[7]
        $boughtDA = [math]::Min($fixedAnnualPurchasedAmort,$intangibleAssets)
        $ordinaryDA = [math]::Min($fixedAssets+$capitalSpend,$sales*($costs[8]-[decimal]0.002))
        if ($frozen -and $year -gt $c.Fade) {
            $capitalSpend = $sales*$preFade.Capex/$preFade.Revenue
            $ordinaryDA = $sales*$preFade.DA/$preFade.Revenue-$boughtDA
        }
        $da = $ordinaryDA+$boughtDA
        $engineering = $sales*$costs[3]
        if ($year -eq 1) {
            $quarterCost = (Sum-Decimal $quarterSub[0..2])*$costs[0] +
                (Sum-Decimal $quarterSub[3..6])*$costs[1] + (Sum-Decimal $quarterSvc)*$costs[2] +
                $quarterRevenue*((Sum-Decimal $costs[3..6])+$costs[8]-[decimal]0.002) +
                $fixedAnnualPurchasedAmort*$quarterRevenue/$fiscal27Revenue
            $engineering += $stub*($quarterRevenue-$quarterCost-$quarterEbit)
        }
        $salesCosts = $sales*$costs[4]
        if ($id -in @('A','C') -and $year -le $dedicatedSalesTeamOverlay.Count) {
            $salesCosts += $sales*$dedicatedSalesTeamOverlay[$year-1]
        }
        $sbc = $sales*$costs[6]
        $ebit = $sales-$commercialSub*$costs[0]-$developmentSub*$costs[1]-$services*$costs[2]-$engineering-
            $salesCosts-$sales*$costs[5]-$sbc-$agents*$aiDirectCost-$da
        if ($frozen -and $year -gt $c.Fade) { $ebit = $sales*$preFade.Margin }
        $incomeTaxCredit = [decimal]0
        if ($year -le $earlyStateTaxBenefit.Count) { $incomeTaxCredit = $earlyStateTaxBenefit[$year-1] }
        $interest = $debt*$debtCoupon
        $taxes = ($ebit-$interest)*$taxRate-$incomeTaxCredit
        $earnings = $ebit-$interest-$taxes
        $newCash = $operatingCashFloor*$sales/$fiscal27Revenue
        $newTrade = $sales*$costs[9]
        $workingCapital = $newCash-$oldCash+$newTrade-$oldTrade
        $newCommissions = $sales*$commissionAssetRate
        $other = $newCommissions-$commAssets
        $netInvestment = $capitalSpend-$da+$workingCapital+$other
        $borrowing = $debtShare*$netInvestment
        $ownerCash = $earnings+$da-$capitalSpend-$workingCapital-$other+$borrowing
        $pv = Discount $ownerCash $discount $year
        $pvFlows += $pv
        $debt += $borrowing
        $operatingEquity += $earnings-$ownerCash
        $fixedAssets += $capitalSpend-$ordinaryDA
        $intangibleAssets -= $boughtDA
        $commAssets = $newCommissions
        $oldCash = $newCash
        $oldTrade = $newTrade
        $currentAssets = [decimal]0.165*$sales
        $payables = [decimal]0.039*$sales
        $unearned = $currentAssets-$payables-$newTrade
        $assets = $newCash+$currentAssets+$fixedAssets+$intangibleAssets+$commAssets+$goodwillOct+$rouOct+$otherAssetsOct
        $liabilities = $payables+$unearned+$leasesOct+$otherLiabilitiesOct
        $maxResidual = [math]::Max($maxResidual,[math]::Abs($assets-$liabilities-$debt-$operatingEquity))
        $maxResidual = [math]::Max($maxResidual,[math]::Abs($assets-$liabilities-$priorCapital-$netInvestment))
        $priorCapital = $assets-$liabilities
        $row = [pscustomobject]@{P=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$sales; EBIT=$ebit;
            Margin=$ebit/$sales; SBC=$sbc; NI=$earnings; DA=$da; Capex=$capitalSpend; WC=$workingCapital; Other=$other;
            Borrow=$borrowing; Owner=$ownerCash; PV=$pv; Assets=$assets; Liabilities=$liabilities; Debt=$debt; Equity=$operatingEquity}
        if ($year -eq $c.Fade) { $preFade = $row }
        $row
    }
    if ($maxResidual -gt [decimal]0.000000001) { throw "Balance sheet bridge does not tie for $id" }
    $last = $schedule[-1]
    $newReturn = $discount
    if ($c.R -gt 0) { $newReturn = $c.R }
    if ($id -eq 'C') { $newReturn += $CReturnDelta }
    $terminalNopat = $last.EBIT*(1+$g)*(1-$taxRate)
    $terminalInvestment = $terminalNopat*$g/$newReturn
    $terminalNet = $terminalNopat-$debt*$debtCoupon*(1-$taxRate)
    $terminalOwner = $terminalNet-$terminalInvestment*(1-$debtShare)
    $terminal = $terminalOwner/($discount-$g)
    $pvTerminal = Discount $terminal $discount $c.End
    $raw = ($pvFlows+$pvTerminal+$excessAssets)/$basicDiluted
    [pscustomobject]@{Id=$id; Prob=$c.Prob; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Ledger=$schedule;
        PreFade=$preFade; R=$newReturn; NOPAT=$terminalNopat; Reinvestment=$terminalInvestment; TerminalNI=$terminalNet;
        TerminalOwner=$terminalOwner; Terminal=$terminal; PVTerminal=$pvTerminal; PVFlows=$pvFlows; MaxResidual=$maxResidual}
}

$outcomes = @(foreach ($id in $names.Keys) { Get-Audit $id $rate $false $false })
if ((Sum-Decimal $outcomes.Prob) -ne 1) { throw 'Invalid probability total' }
foreach ($outcome in $outcomes) {
    $p = $outcome.Prob
    if ($p -ne [math]::Round($p,2) -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0)) { throw 'Invalid probability step' }
    if ($outcome.Id -ne 'E') {
        $open = $outcome.Ledger[0]
        $next = $outcome.Ledger[1]
        $last = $outcome.Ledger[-1]
        $inc = ($last.EBIT-$outcome.Ledger[-2].EBIT)/($last.Revenue-$outcome.Ledger[-2].Revenue)
        '{0} P1 rev/EBIT/NI/owner={1:F4}/{2:F4}/{3:F4}/{4:F4} P2 rev/NI/SBC={5:F4}/{6:F4}/{7:F4} P5/P10 rev={8:F4}/{9:F4} Last growth={10:P2} last EBIT margin={11:P2} last incremental EBIT={12:P2} last capex/D&A={13:F2}/{14:F2} min owner CF={15:F2} max BS residual={16}' -f
            $outcome.Id,$open.Revenue,$open.EBIT,$open.NI,$open.Owner,$next.Revenue,$next.NI,$next.SBC,$outcome.Ledger[4].Revenue,
            $outcome.Ledger[9].Revenue,($last.Revenue/$outcome.Ledger[-2].Revenue-1),$last.Margin,$inc,$last.Capex,$last.DA,
            (($outcome.Ledger.Owner | Measure-Object -Minimum).Minimum),$outcome.MaxResidual
        '{0} Terminal R={1:P2} NOPAT={2:F4} investment={3:F4} owner={4:F4} TV={5:F4} PV term={6:F4} PV forecast={7:F4}' -f
            $outcome.Id,$outcome.R,$outcome.NOPAT,$outcome.Reinvestment,$outcome.TerminalOwner,$outcome.Terminal,$outcome.PVTerminal,$outcome.PVFlows
    }
    $minus = Get-Audit $outcome.Id ($rate-[decimal]0.01) $false $false
    $plus = Get-Audit $outcome.Id ($rate+[decimal]0.01) $false $false
    $unfunded = Get-Audit $outcome.Id $rate $false $true
    $noFade = Get-Audit $outcome.Id $rate $true $false
    '{0} Raw {1:F6} value {2:F2} sens {3:F2}/{4:F2}/{5:F2}/{6:F2}' -f $outcome.Id,$outcome.Raw,$outcome.Value,$minus.Value,$plus.Value,$unfunded.Value,$noFade.Value
}
foreach($i in 0..1) {
    $operatingCases = @($outcomes | Where-Object Id -ne 'E')
    foreach($field in 'Revenue','NI','SBC','DA') {
        $weighted = Sum-Decimal @(foreach($o in $operatingCases) {$o.Prob*$o.Ledger[$i].$field})
        'Weighted modeled contribution P{0} {1} {2:F5}, survival conditional {3:F5}' -f ($i+1),$field,$weighted,($weighted/([decimal]1-$caseInputs.E.Prob))
    }
}
$weightedPrinted = Sum-Decimal @(foreach ($o in $outcomes) {$o.Prob*[math]::Round($o.Value,2)})
$weightedFull = Sum-Decimal @(foreach ($o in $outcomes) {$o.Prob*$o.Value})
'Excess={0:F6} Shares={1:F6} r={2:P2} L={3:P2} Weighted printed={4:F2} Unrounded weighted={5:F6}' -f $excessAssets,$basicDiluted,$rate,$leverage,$weightedPrinted,$weightedFull
$jsonLines = @(foreach ($item in $outcomes) {
    '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $names[$item.Id],$item.Prob,$item.Value
})
$json = '[' + [Environment]::NewLine + ($jsonLines -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $outcomes.Count) { throw 'JSON outcome count mismatch' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].psobject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -ne $names[$outcomes[$i].Id] -or [decimal]$parsed[$i].probability -ne $outcomes[$i].Prob -or
        [decimal]$parsed[$i].fair_value -ne [math]::Round($outcomes[$i].Value,2)) { throw 'JSON outcome mismatch' }
}
if ($WriteTables) {
    $json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json')
    foreach($outcome in $outcomes | Where-Object Id -ne 'E') {
        $outcome.Ledger | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot ('03-refute-{0}-check.csv' -f $outcome.Id))
    }
}
$json




