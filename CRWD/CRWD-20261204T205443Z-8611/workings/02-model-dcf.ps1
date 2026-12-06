[CmdletBinding()]
param(
    [switch]$Export,
    [switch]$Rank,
    [switch]$BeforeEvidence,
    [string]$Assumption,
    [decimal]$Value
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if ($BeforeEvidence) { $Inputs.SalesEfficiency = [decimal]0; $Inputs.MatureSBC = [decimal]0.080 }

function Limit([decimal]$x, [decimal]$low, [decimal]$high) {
    [math]::Min([math]::Max($x,$low),$high)
}
function Mix([decimal]$a,[decimal]$b,[decimal]$weight) {
    $a + ($b - $a) * $weight
}
function Get-NWC($b) {
    [decimal]$b.OpCash + $b.AR + $b.Commissions + $b.OtherOp - $b.Unearned - $b.OtherOL
}
function Get-IC($b) {
    (Get-NWC $b) + [decimal]$b.PPE + $b.Intang + $b.Goodwill
}
function Format-Row($fields) {
    ($fields | ForEach-Object { if ($_ -is [decimal]) { '{0:F2}' -f $_ } else { $_ } }) -join '|'
}

[decimal]$discountCheck = 1
foreach ($period in 1..2) { $discountCheck *= [decimal]1.10 }
if ([decimal]121 / $discountCheck -ne [decimal]100) { throw 'Discount factor check failed.' }

[decimal]$baseRate = $C.Treasury + $C.ERP
[decimal]$openingFiledExcess = $C.FiledCash - $C.StartMinCash - $C.ReservedForeignCash + $C.CRStrategic
[decimal]$filedIC = $C.CREquity + $C.CRBookDebt - $openingFiledExcess
if ([math]::Abs((Get-IC $Open) - $filedIC) -gt [decimal]0.000001) { throw 'Filed opening operating balance sheet is out of balance.' }
[decimal]$baseL = $C.CRDebt / $filedIC
[decimal]$legacyExcess = $openingFiledExcess - $C.NCI - $C.DreadCash + $C.PreDateOrdinaryCash
[decimal]$targetExcess = $C.ZLiquid - $C.ZStartMinCash - $C.ZReservedCash
[decimal]$endFiscal28ARR = $C.FY27EndARR
$crQuarters = for ($q=0; $q -lt 4; $q++) {
    [decimal]$next = $endFiscal28ARR + [decimal]$C.FY28NetAdds[$q]
    $line = [pscustomobject]@{ ARR=$next; Subscription=($endFiscal28ARR+$next)*$C.RevenueARRFactor/8; Services=[decimal]$C.FY28Services[$q] }
    $endFiscal28ARR = $next
    $line
}
[decimal]$period1Subscription = ($C.Q4Rev-$C.Q4Services)*$C.QuarterRemainder
[decimal]$period1Services = $C.Q4Services*$C.QuarterRemainder
foreach ($q in 0..3) {
    [decimal]$fraction = 1
    if ($q -eq 3) { $fraction = $C.QuarterOpening }
    $period1Subscription += $crQuarters[$q].Subscription*$fraction
    $period1Services += $crQuarters[$q].Services*$fraction
}
[decimal]$period1ARR = $crQuarters[2].ARR + [decimal]$C.FY28NetAdds[3]*$C.QuarterOpening
[decimal]$zsCloseARR = $C.TargetYearEndFY27ARR + [decimal]$C.TargetNextQAdds[0]
[decimal]$zsStubEndARR = $zsCloseARR + [decimal]$C.TargetNextQAdds[1]*$C.QuarterOpening
[decimal]$zsStubSales = ($zsCloseARR + $zsStubEndARR)/2 * $C.RevenueARRFactor * $C.TargetStub

function New-WorkingBalance($case,[decimal]$crRun,[decimal]$zRun,[decimal]$joint,[decimal]$deferredRatio) {
    [decimal]$total = $crRun+$zRun+$joint
    @{
        OpCash=([decimal]0.075*$crRun+[decimal]0.070*$zRun+[decimal]0.06*$joint)
        AR=([decimal]0.178*$crRun+[decimal]0.155*$zRun+[decimal]0.130*$joint)
        Commissions=([decimal]0.215*$crRun+[decimal]0.165*$zRun+[decimal]0.12*$joint)
        OtherOp=([decimal]0.100*$crRun+[decimal]0.076*$zRun+[decimal]0.055*$joint+$C.ReservedForeignCash+$(if($case.Buy){$C.ZReservedCash}else{[decimal]0}))
        Unearned=($deferredRatio*$crRun+([decimal]0.735+($deferredRatio-[decimal]$case.WC)/2)*$zRun+[decimal]0.74*$joint)
        OtherOL=([decimal]0.185*$crRun+[decimal]0.158*$zRun+[decimal]0.14*$joint)
    }
}

function Get-CaseValue($case,$inputSet,[decimal]$rate,[decimal]$L,[bool]$freeze) {
    if ($case.Years -eq 0) {
        # Distress midpoint at period 3. Receivables and saleable assets include no going-concern terminal multiple.
        [decimal]$gross = [decimal]0.6 + [decimal]0.55 + [decimal]0.55 + [decimal]0.8
        [decimal]$claims = [decimal]1.15 + [decimal]1.6 + [decimal]1.05 + [decimal]0.4
        [decimal]$denom = 1
        foreach ($j in 1..3) { $denom *= 1+$rate }
        return [pscustomobject]@{Id=$case.Id; Raw=($gross-$claims)/$denom/$C.Shares; Value=[decimal]0; Years=0; Rows=@()}
    }
    [decimal]$g = $inputSet.G
    [decimal]$returnOnNew = $rate
    if ($case.Moat) { $returnOnNew = $inputSet.MoatReturn }
    if ($rate -le $g -or $returnOnNew -le $g) { throw 'Discount/reinvestment spread must be positive.' }
    [decimal]$taxRate = $inputSet.TaxRate
    [decimal]$refi = $inputSet.RefiRate + [decimal]$case.InitialDistress*[decimal]0.013
    [decimal]$ownership = 1
    if ($case.Buy) { $ownership = $inputSet.ClosingOwnership }
    $openBalances = $Open.Clone()
    $openBalances.Intang += $C.DreadCash+$C.DreadAwards
    [decimal]$openingDebt = $C.CRDebt
    [decimal]$openingEquity = (Get-IC $openBalances) - $openingDebt
    [decimal]$openingCRARR = Mix $C.FalconARRLatest $C.FY27EndARR $C.QuarterOpening
    [decimal]$openingZSARR = $zsCloseARR
    [decimal]$lastService = $period1Services
    [decimal]$previousTotal = 0
    [decimal]$preCloseCF = 0
    [decimal]$discount = 1
    [decimal]$pvExplicit = 0
    [decimal]$nol = $inputSet.NOL
    [decimal]$credits = $inputSet.Credits
    [decimal]$boughtIC = 0
    [decimal]$boughtDebt = 0
    [decimal]$effectiveNWC = 0
    [decimal]$priceYield = $case.PriceYield
    [decimal]$jointRun = 0
    [decimal]$postTenLegacy = 0
    [decimal]$postTenTarget = 0
    [decimal]$postTenJoint = 0
    $rows = [System.Collections.Generic.List[object]]::new()

    foreach ($year in 1..$case.Years) {
        [decimal]$legacyRet = 0
        [decimal]$targetRet = 0
        [decimal]$legacyAdds = 0
        [decimal]$targetAdds = 0
        [decimal]$crSub = $period1Subscription
        [decimal]$crSvc = $period1Services
        [decimal]$target = 0
        [decimal]$joint = 0
        [decimal]$nextCRARR = $period1ARR
        [decimal]$nextZSARR = 0
        [decimal]$growthBlend = 0
        [decimal]$endFade = Limit (([decimal]$year-$case.Fade)/($case.Years-$case.Fade)) 0 1
        [decimal]$earlyFade = Limit (([decimal]$year-1)/($case.Fade-1)) 0 1
        [decimal]$deferredRatio = Mix .875 ([decimal]$case.WC+$inputSet.WCDeferredDelta) $earlyFade
        if ($year -eq 1) {
            if ($case.Buy) {
                $target = $zsStubSales
                $nextZSARR = $zsStubEndARR
            }
        }
        else {
            [int]$index = [math]::Min($year-2,8)
            [decimal]$legacyRet = [decimal]$case.CRN[$index]+$inputSet.LegacyRetention
            [decimal]$legacyAdds = [decimal]$case.CRA[$index]*$inputSet.LegacyAdds
            if ($case.Buy) {
                $targetRet = [decimal]$case.ZN[$index]
                $targetAdds = [decimal]$case.ZA[$index]*$inputSet.TargetAdds
                if ($year -le 10) { $jointRun = [decimal]$case.Joint[$year-1]*$inputSet.IntegrationAttach }
            }
            if ($year -eq 10) {
                $postTenLegacy = $legacyRet+$legacyAdds-1
                $postTenTarget = $targetRet+$targetAdds-1
                if ($jointRun -gt 0) { $postTenJoint = $jointRun/([decimal]$case.Joint[8]*$inputSet.IntegrationAttach)-1 }
            }
            if ($year -gt 10) {
                $growthBlend = ([decimal]$year-10)/10
                $legacyAdds = Mix $legacyAdds .020 $growthBlend
                $legacyRet = 1+(Mix $postTenLegacy ($g+[decimal]0.004) $growthBlend)-$legacyAdds
                if ($case.Buy) {
                    $targetAdds = Mix $targetAdds .020 $growthBlend
                    $targetRet = 1+(Mix $postTenTarget ($g+[decimal]0.004) $growthBlend)-$targetAdds
                    $jointRun *= 1+(Mix $postTenJoint ($g+[decimal]0.004) $growthBlend)
                }
            }
            $nextCRARR = $openingCRARR*($legacyRet+$legacyAdds)
            $crSub = ($openingCRARR+$nextCRARR)/2*$priceYield
            $serviceHours = $lastService/$C.ServiceHourlyRate
            $serviceHours *= 1+(Mix ($legacyRet+$legacyAdds-1) $C.ServiceGrowthLong ([decimal]0.30+$growthBlend*[decimal]0.60))
            $crSvc = $serviceHours*$C.ServiceHourlyRate
            if ($case.Buy) {
                $nextZSARR = $openingZSARR*($targetRet+$targetAdds)
                $target = ($openingZSARR+$nextZSARR)/2*[decimal]$case.ZYield
                $joint = ($jointRun + [decimal]$rows[$year-2].JointARR)/2
            }
        }
        [decimal]$legacy = $crSub+$crSvc
        [decimal]$rev = $legacy+$target+$joint
        [decimal]$crRun = $nextCRARR*$priceYield+$crSvc
        [decimal]$zRun = $nextZSARR*[decimal]$case.ZYield
        [decimal]$runJoint = $jointRun
        $balance = New-WorkingBalance $case $crRun $zRun $runJoint $deferredRatio

        [decimal[]]$costs = for ($n=0; $n -lt $Initial.Length; $n++) {
            [decimal]$early = Mix ([decimal]$Initial[$n]) ([decimal]$CostsFadeStart[$case.Id][$n]) $earlyFade
            Mix $early ([decimal]$CostsEnd[$case.Id][$n]) $endFade
        }
        [decimal]$matureScale = $earlyFade*[decimal]0.65+$endFade*[decimal]0.35
        $costs[0] -= $inputSet.GmDelta*$matureScale
        $costs[1] -= $inputSet.GmDelta*$matureScale
        $costs[2] += $inputSet.SalesEfficiency*$matureScale
        $costs[3] += $inputSet.RDDelta*$matureScale
        $costs[5] += ($inputSet.MatureSBC-[decimal]0.08)*$matureScale
        $costs[7] += $inputSet.CapexDelta*$matureScale
        $costs[8] += $inputSet.BoltOnDelta*$matureScale

        [decimal]$distress = 0
        if ($case.InitialDistress -and $year -ge 2 -and $year -le 5) {
            $distress = [decimal](@(.014,.032,.025,.012)[$year-2])
        }
        [decimal]$savings = 0
        if ($case.Id -eq 'A' -or $case.Id -eq 'B') {
            [decimal]$maxSavings = [decimal]0.50
            if ($case.Id -eq 'B') { $maxSavings = [decimal]0.16 }
            $savings = (Mix 0 $maxSavings (Limit (([decimal]$year-1)/2) 0 1))*$inputSet.ZInteroperabilitySavings
            if ($year -gt 4) { $savings *= $rev/[decimal]$rows[3].Revenue }
        }
        [decimal]$integration = 0
        if ($year -le $case.Integration.Count) { $integration = [decimal]$case.Integration[$year-1] }
        [decimal]$legal = 0
        if ($year -le 3) { $legal = $inputSet.Litigation*[decimal](@(.50,.33,.17)[$year-1]) }
        if ($case.InitialDistress -and $year -ge 2 -and $year -le 4) { $legal += [decimal]0.06 }
        [decimal]$delivery = $crSub*($costs[0]+$distress) + $crSvc*$C.ServiceCost + $target*$costs[1] + $joint*[decimal]0.16 - $savings*[decimal]0.68
        [decimal]$sales = $rev*$costs[2] + $target*[decimal]0.045*(1-$earlyFade) - $savings*[decimal]0.22
        [decimal]$rd = $rev*$costs[3] + $target*[decimal]0.020*(1-$earlyFade)
        [decimal]$ga = $rev*$costs[4] + $integration + $legal - $savings*[decimal]0.10
        [decimal]$sbc = $rev*$costs[5]+$target*[decimal]0.055*(1-$earlyFade)
        [decimal]$da = $rev*$costs[6]
        [decimal]$capexRatio = $costs[7] + ($target/$rev)*[decimal]0.035*(1-$earlyFade)
        [decimal]$recurringBolt = $costs[8]*$rev
        [decimal]$other = $recurringBolt
        if ($year -eq 1) { $other += $inputSet.FiddlerCash }
        [decimal]$ebit = $rev-$delivery-$sales-$rd-$ga-$sbc-$da
        [decimal]$margin = $ebit/$rev
        [decimal]$nw = Get-NWC $balance
        [decimal]$constantCashReserve = $C.ReservedForeignCash + $(if($case.Buy){$C.ZReservedCash}else{[decimal]0})
        [decimal]$terminalWC = ($nw-$constantCashReserve)/$rev
        if ($year -gt $case.Fade -and !$freeze) {
            # Align the final investment ratio with the steady-state NOPAT return.
            [decimal]$requiredRatio = $margin*(1-$taxRate)*$g/$returnOnNew
            [decimal]$physicalCapex = $costs[6]+$requiredRatio-$terminalWC*$g/(1+$g)-$costs[8]
            $capexRatio = Mix $capexRatio ([math]::Max($costs[6],$physicalCapex)) $endFade
        }
        if ($freeze -and $year -gt $case.Fade) {
            $anchor = $rows[$case.Fade-1]
            $delivery = $rev*[decimal]$anchor.Delivery/[decimal]$anchor.Revenue
            $sales = $rev*[decimal]$anchor.Sales/[decimal]$anchor.Revenue
            $rd = $rev*[decimal]$anchor.RD/[decimal]$anchor.Revenue
            $ga = $rev*[decimal]$anchor.GA/[decimal]$anchor.Revenue
            $sbc = $rev*[decimal]$anchor.SBC/[decimal]$anchor.Revenue
            $da = $rev*[decimal]$anchor.DA/[decimal]$anchor.Revenue
            $capexRatio = [decimal]$anchor.Capex/[decimal]$anchor.Revenue
            $ebit = $rev*[decimal]$anchor.Margin
            $margin = $ebit/$rev
            $wantedWC = [decimal]$anchor.WCPerSales*$rev
            $balance.Unearned += $nw-$wantedWC
            $nw = Get-NWC $balance
        }
        [decimal]$capex = $rev*$capexRatio
        [decimal]$workingInvestment = $nw - (Get-NWC $openBalances)
        [decimal]$acquiredPPE = 0
        [decimal]$acquiredIntang = 0
        [decimal]$acquiredGoodwill = 0
        [decimal]$addedCapital = 0
        [decimal]$newZSPrincipal = 0
        if ($year -eq 1 -and $case.Buy) {
            $atClose = New-WorkingBalance $case 0 $zRun 0 $deferredRatio
            $atClose.OtherOp -= $C.ReservedForeignCash
            [decimal]$closeWC = Get-NWC $atClose
            $acquiredPPE = [decimal]$ZOpen.PPE+[decimal]0.18
            $acquiredIntang = $ZOpen.Intang
            $acquiredGoodwill = $ZOpen.Goodwill
            $addedCapital = $closeWC + $acquiredPPE + $acquiredIntang + $acquiredGoodwill
            $newZSPrincipal = $C.ZDebt
            $workingInvestment -= $closeWC
        }
        [decimal]$netInvestment = $capex-$da+$workingInvestment+$other
        [decimal]$borrowing = [math]::Max(-($openingDebt+$newZSPrincipal),$L*$netInvestment)
        [decimal]$coupon = $refi
        if ($year -le 2) { $coupon = $C.LegacyCoupon }
        if ($year -eq 3) { $coupon = Mix $refi $C.LegacyCoupon ([decimal]73/365) }
        [decimal]$legacyPrincipal = [math]::Min($openingDebt,$C.CRDebt)
        [decimal]$targetPrincipal = 0
        if ($case.Buy -and $year -ge 2) { $targetPrincipal = Limit ($openingDebt-$legacyPrincipal) 0 $C.ZDebt }
        [decimal]$remainingDebt = $openingDebt-$legacyPrincipal-$targetPrincipal
        [decimal]$interest = $legacyPrincipal*$coupon+$remainingDebt*$refi
        if ($case.Buy -and $year -eq 1) { $interest += $C.ZSwapNotional*$C.ZSwapRate*$C.TargetStub }
        if ($case.Buy -and $year -eq 2) {
            $interest += [math]::Min($C.ZSwapNotional,$targetPrincipal)*$C.ZSwapRate*([decimal]224/365)+$targetPrincipal*$refi*([decimal]141/365)
        }
        if ($case.Buy -and $year -gt 2) { $interest += $targetPrincipal*$refi }
        [decimal]$pretax = $ebit-$interest
        [decimal]$taxEligible = [math]::Max([decimal]0,$pretax)*$C.USShare*$legacy/$rev
        [decimal]$taxBefore = [math]::Max($rev*$C.TaxFloorOnSales,$pretax*$taxRate)
        [decimal]$shelter = [math]::Min($nol,[math]::Min($taxEligible*$C.NOLLimit,($taxBefore-$rev*$C.TaxFloorOnSales)/$C.StatFederal))
        $nol -= $shelter
        [decimal]$creditUsed = Limit ($taxBefore-$rev*$C.TaxFloorOnSales-$shelter*$C.StatFederal) 0 ([math]::Min($credits,$C.CreditAnnualLimit))
        $credits -= $creditUsed
        [decimal]$tax = $taxBefore-$shelter*$C.StatFederal-$creditUsed
        [decimal]$net = $pretax-$tax
        [decimal]$owner = $net-$netInvestment+$borrowing

        [decimal]$amort = [math]::Min([decimal]0.009*$rev,[decimal]$openBalances.Intang+$acquiredIntang+$other*[decimal]0.35)
        $balance.PPE = [decimal]$openBalances.PPE+$acquiredPPE+$capex-($da-$amort)
        $balance.Intang = [decimal]$openBalances.Intang+$acquiredIntang+$other*[decimal]0.35-$amort
        $balance.Goodwill = [decimal]$openBalances.Goodwill+$acquiredGoodwill+$other*[decimal]0.65
        [decimal]$endDebt = $openingDebt+$newZSPrincipal+$borrowing
        [decimal]$endEquity = $openingEquity + $addedCapital-$newZSPrincipal + $net-$owner
        [decimal]$endIC = Get-IC $balance
        if ([math]::Abs($endIC-$endDebt-$endEquity) -gt [decimal]0.0000001) { throw "$($case.Id) $year opening/closing equity does not tie." }

        [decimal]$legacyWeight = $ownership
        [decimal]$holderCF = $owner*$ownership
        if ($case.Buy -and $year -eq 1) {
            [decimal]$targetCosts = $target*($costs[1]+$costs[2]+$costs[3]+$costs[4]+$costs[5]+$costs[6]+[decimal]0.120)
            [decimal]$targetIncome = $target-$targetCosts-$C.ZSwapNotional*$C.ZSwapRate*$C.TargetStub-$target*$C.TaxFloorOnSales
            [decimal]$targetInvestment = $target*($costs[7]+[decimal]0.035-$costs[6]+$costs[8])
            [decimal]$targetPostCF = $targetIncome-(1-$L)*$targetInvestment
            [decimal]$legacyEarlyFiddler = $inputSet.FiddlerCash*(1-$L)
            [decimal]$legacyOrdinary = $owner-$targetPostCF+$integration+$legacyEarlyFiddler
            $preCloseCF = $legacyOrdinary*$C.CRPrecloseSpendFraction-$legacyEarlyFiddler
            $holderCF = $preCloseCF+($owner-$preCloseCF)*$ownership
        }
        $discount *= 1+$rate
        $pvExplicit += $holderCF/$discount
        [decimal]$growth = 0
        if ($previousTotal -gt 0) { $growth = $rev/$previousTotal-1 }
        $rows.Add([pscustomobject][ordered]@{
            Year=$year; Date=('12-04-{0}' -f (2026+$year)); Revenue=$rev; Subscription=$crSub; Service=$crSvc; ZS=$target; Joint=$joint; Growth=$growth
            ServiceHours=$crSvc/$C.ServiceHourlyRate; CRBeginARR=$openingCRARR; CREndARR=$nextCRARR; CRRetention=$legacyRet; CRNewARR=$legacyAdds*$openingCRARR
            ZSBeginARR=$openingZSARR; ZSEndARR=$nextZSARR; ZSRetention=$targetRet; ZSNewARR=$targetAdds*$openingZSARR; JointARR=$jointRun
            Delivery=$delivery; Sales=$sales; RD=$rd; GA=$ga; SBC=$sbc; DA=$da; EBIT=$ebit; Margin=$margin; Interest=$interest; Tax=$tax; Net=$net; LoanShield=$shelter; Credit=$creditUsed
            Capex=$capex; WC=$workingInvestment; Other=$other; NetInvestment=$netInvestment; Borrow=$borrowing; Owner=$owner; Holder=$holderCF; PV=$holderCF/$discount
            OpCash=$balance.OpCash; AR=$balance.AR; CommissionAsset=$balance.Commissions; OtherAssets=$balance.OtherOp; PPE=$balance.PPE
            Intang=$balance.Intang; Goodwill=$balance.Goodwill; DeferredRevenue=$balance.Unearned; OtherOpLiabilities=$balance.OtherOL
            AcquiredIC=$addedCapital; AcquiredDebt=$newZSPrincipal; Debt=$endDebt; Equity=$endEquity; IC=$endIC; WCPerSales=$nw/$rev
        })
        $previousTotal = $rev
        $openingCRARR = $nextCRARR
        $openingZSARR = $nextZSARR
        $lastService = $crSvc
        $openBalances = $balance
        $openingDebt = $endDebt
        $openingEquity = $endEquity
    }
    $last = $rows[$rows.Count-1]
    [decimal]$termSales = $last.Revenue*(1+$g)
    [decimal]$termEbit = $termSales*$last.Margin
    [decimal]$termNOPAT = $termEbit*(1-$taxRate)
    [decimal]$termNet = ($termEbit-$last.Debt*$refi)*(1-$taxRate)
    [decimal]$termInvest = $termNOPAT*$g/$returnOnNew
    [decimal]$termBorrow = $L*$termInvest
    [decimal]$termOwner = $termNet-$termInvest+$termBorrow
    [decimal]$terminal = $termOwner/($rate-$g)
    [decimal]$pvTerminal = $terminal*$ownership/$discount
    [decimal]$equityExcess = $legacyExcess
    if ($case.Buy) {
        $equityExcess = $legacyExcess*$ownership + ($targetExcess+$inputSet.LegacyCashAtClose)*$ownership/(1+$rate)
    }
    [decimal]$raw = ($pvExplicit+$pvTerminal+$equityExcess)/$C.Shares
    [pscustomobject][ordered]@{
        Id=$case.Id; Years=$case.Years; Rows=$rows; Revenue5=$rows[4].Revenue; Revenue10=$rows[9].Revenue; EndMargin=$last.Margin
        R=$returnOnNew; Reinvest=$g/$returnOnNew; TerminalSales=$termSales; TermNOPAT=$termNOPAT; TermNet=$termNet
        TermInvestment=$termInvest; TermBorrow=$termBorrow; TermOwner=$termOwner; Terminal=$terminal
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; Excess=$equityExcess; Raw=$raw; Value=[math]::Max([decimal]0,$raw)
    }
}

function Get-Weighted($inputSet) {
    [decimal]$value = 0
    foreach ($case in $Cases) {
        $caseResult = Get-CaseValue $case $inputSet $baseRate $baseL $false
        $value += $case.Probability*$caseResult.Value
    }
    $value
}

if ($Assumption) {
    if (!$Inputs.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption." }
    $Inputs[$Assumption] = $Value
    '{0}={1}; weighted={2:F6}' -f $Assumption,$Value,(Get-Weighted $Inputs)
    return
}
if ($Rank) {
    $ranking = foreach ($entry in $Ranges.GetEnumerator()) {
        $one = $Inputs.Clone()
        $one[$entry.Key] = [decimal]$entry.Value[0]
        [decimal]$lowPV = Get-Weighted $one
        $one[$entry.Key] = [decimal]$entry.Value[1]
        [decimal]$highPV = Get-Weighted $one
        [pscustomobject]@{Assumption=$entry.Key; Low=$entry.Value[0]; High=$entry.Value[1]; LowPV=$lowPV; HighPV=$highPV; Span=[math]::Abs($highPV-$lowPV)}
    }
    $rankingFile = if ($BeforeEvidence) { '02-model-ranking-before-evidence.csv' } else { '02-model-ranking.csv' }
    $ranking | Sort-Object Span -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot $rankingFile)
    $ranking | Sort-Object Span -Descending | Format-Table Assumption,Low,High,@{n='LowPV';e={'{0:F3}' -f $_.LowPV}},@{n='HighPV';e={'{0:F3}' -f $_.HighPV}},@{n='Span';e={'{0:F3}' -f $_.Span}} -AutoSize
    return
}
'checked 121 / 1.10 / 1.10 = 100'
'r {0:P2}; g {1:P2}; L {2:P6}; filed IC {3:F6}; standalone excess {4:F6}; target excess {5:F6}; diluted shares {6:F9}' -f $baseRate,$Inputs.G,$baseL,$filedIC,$legacyExcess,$targetExcess,$C.Shares
'FY28 modeled quarters:'
$crQuarters | Format-Table ARR,Subscription,Services
'Period 1 subscription / service / ending CR ARR / ZS revenue stub: {0:F4} / {1:F4} / {2:F4} / {3:F4}' -f $period1Subscription,$period1Services,$period1ARR,$zsStubSales
'Historical end invested capital and operating ROIC using average endpoints where available:'
[decimal]$histPrevious = 0
foreach ($h in $History) {
    [decimal]$histIC = $h.Debt + $h.Equity - $h.Cash - $h.Strategic + [decimal]0.078*$h.Revenue
    [decimal]$histAverage = $histIC
    if ($h.Year -ne 'FY24') { $histAverage = ($histPrevious+$histIC)/2 }
    $historyReturn = if ($histAverage -le 0) { 'n/m' } else { '{0:P2}' -f ($h.EBIT/$histAverage) }
    '{0} ending IC={1:F4} denominator={2:F4} NOPAT={3:F4} ROIC={4}' -f $h.Year,$histIC,$histAverage,$h.EBIT,$historyReturn
    $histPrevious = $histIC
}
$summary = foreach ($case in $Cases) {
    $base = Get-CaseValue $case $Inputs $baseRate $baseL $false
    $lowerRate = Get-CaseValue $case $Inputs ($baseRate-[decimal]0.01) $baseL $false
    $higherRate = Get-CaseValue $case $Inputs ($baseRate+[decimal]0.01) $baseL $false
    $noBorrow = Get-CaseValue $case $Inputs $baseRate 0 $false
    $hold = Get-CaseValue $case $Inputs $baseRate $baseL $true
    if ($Export -and $base.Years -gt 0) {
        $base.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$($case.Id).csv")
    }
    [pscustomobject][ordered]@{
        ID=$case.Id; Name=$case.Name; Probability=$case.Probability; Years=$base.Years; Revenue5=$base.Revenue5; Revenue10=$base.Revenue10; LastMargin=$base.EndMargin; R=$base.R; Reinvest=$base.Reinvest
        TermSales=$base.TerminalSales; TermNOPAT=$base.TermNOPAT; TermNI=$base.TermNet; TermInvestment=$base.TermInvestment; TermBorrow=$base.TermBorrow; TermOwner=$base.TermOwner
        Terminal=$base.Terminal; PVExplicit=$base.PVExplicit; PVTerminal=$base.PVTerminal; Excess=$base.Excess; Raw=$base.Raw; Value=$base.Value
        Minus100=$lowerRate.Value; Plus100=$higherRate.Value; NoNewBorrow=$noBorrow.Value; NoFade=$hold.Value
        Weighted=$base.Value*$case.Probability
    }
}
if ($Export) {
    $summary | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-results.csv')
}
$summary | Format-Table ID,Years,@{n='Rev5';e={'{0:F2}' -f $_.Revenue5}},@{n='Rev10';e={'{0:F2}' -f $_.Revenue10}},@{n='Margin';e={'{0:P1}' -f $_.LastMargin}},@{n='Raw';e={'{0:F2}' -f $_.Raw}},@{n='Value';e={'{0:F2}' -f $_.Value}},@{n='Minus100';e={'{0:F2}' -f $_.Minus100}},@{n='Plus100';e={'{0:F2}' -f $_.Plus100}},@{n='NoBorrow';e={'{0:F2}' -f $_.NoNewBorrow}},@{n='NoFade';e={'{0:F2}' -f $_.NoFade}} -AutoSize
[decimal]$totalWeight = 0
[decimal]$weightedValue = 0
foreach ($result in $summary) { $totalWeight += $result.Probability; $weightedValue += $result.Weighted }
if ($totalWeight -ne 1) { throw 'Probabilities must sum to one without scaling.' }
'Weighted per share {0:F6}' -f $weightedValue









