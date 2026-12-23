$ErrorActionPreference = 'Stop'
# Read only editable hypotheses from Model. No projected balances, cash flows or valuation functions are imported.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$printedBase = [ordered]@{ C=63.19; A=89.52; B=26.43; P=43.06; S=47.82; T=38.89; D=0.00 }
$longEarnout = 2.567
$communityHoldback = 2.4
$communityDue = [datetime]'2028-01-15'
$actualSwapNotional = 335.0
$partnerWriteDownPeriod = 3
$guidedQ4Sbc = (57.0+62.0)/2
$cashSeveranceP1 = 0.500

$r = $treasuryYield + $equityPremium
$prefFraction = $preferredShares / ($commonShares + $preferredShares)
$daysStub = ($fiscalEnd - $valuationDate).Days
$daysQuarter = ($fiscalEnd - $quarterStart).Days
$stubWeight = $daysStub / $daysQuarter
$quarterSales = $q4.FYRevenueMid - $q4.NineMonthsRevenue
$quarterSubs = $q4.FYSubscriptionMid - $q4.NineMonthsSubscription
$quarterCapex = $q4.FYCapexMid - $q4.NineMonthsCapex
$quarterFreeCash = $q4.FYFCFMid - $q4.NineMonthsOCF + $q4.NineMonthsCapex
$bridgeCommonIssued = 74.562363 + 9.754538
$usableCash = $september.Cash - $september.Restricted + $quarterFreeCash * (1-$stubWeight) -
    $q4.LoanPayment - $q4.NoteRedemption * (1+$q4.NoteCallPremium) -
    ($bridgeCommonIssued+$preferredShares)*$q4.DividendPerShare - $q4.UnverifiedCashBuyback
$grossDebtNow = $september.GrossDebt - $q4.LoanPayment - $q4.NoteRedemption
$fiveYearRdAsset = 0.0
for ($j=0; $j -lt 5; $j++) { $fiveYearRdAsset += $rdAmounts[$j]*$rdRemainingFractions[$j] }
$baseCoreSales = $q4.FYSubscriptionMid - $native26 - $resold26 - $incrementalAI26
$fiscalBaseMix = @(($baseCoreSales*$coreDirectShare26), ($baseCoreSales*(1-$coreDirectShare26)), $native26,
    $resold26, $incrementalAI26, ($q4.FYRevenueMid-$q4.FYSubscriptionMid))

function Get-StageInputs([string]$Stage) {
    $correctClaims = $Stage -ne 'Original'
    $correctSwap = $Stage -in @('Swap','Partner','Impairment','Guidance','Final')
    $currentClaim = $september.Earnout
    $noncurrentClaim = 0.0
    $holdbackCarry = 0.0
    $holdbackPV = 0.0
    if ($correctClaims) {
        $noncurrentClaim = $longEarnout
        $holdbackCarry = $communityHoldback
        $holdbackPV = $communityHoldback / [math]::Pow(1+$r,($communityDue-$valuationDate).Days/365.25)
    }
    $septemberExcess = $september.Cash-$september.Restricted-$minimumCash
    $capital = $september.GrossDebt + $september.Preferred + $september.CommonEquity - $septemberExcess -
        $september.DTA - $september.HedgeAsset + $currentClaim + $noncurrentClaim + $holdbackCarry + $fiveYearRdAsset
    $accrual = $september.Accrued - $september.ShortLease
    if ($correctClaims) { $accrual -= $currentClaim }
    $longOperating = $september.OtherLiability-$currentClaim
    if ($correctClaims) { $longOperating = $september.OtherLiability-$noncurrentClaim-$holdbackCarry }
    $notional=$swapPrincipal
    if ($correctSwap) { $notional=$actualSwapNotional }
    [pscustomobject]@{
        Accrued=$accrual; OtherLiability=$longOperating; Excess=$usableCash-$minimumCash-$currentClaim-$noncurrentClaim-$holdbackPV
        L=$september.GrossDebt/$capital; Capital=$capital; Swap=$notional; Holdback=$holdbackPV; Claims=$currentClaim+$noncurrentClaim+$holdbackPV
    }
}

function Interpolate-Series([double[]]$Values,[int]$Period) {
    $right=0
    while ($pathAnchorYears[$right] -lt $Period) { $right++ }
    if ($pathAnchorYears[$right] -eq $Period) { return $Values[$right] }
    $left=$right-1
    $Values[$left]+($Values[$right]-$Values[$left])*($Period-$pathAnchorYears[$left])/($pathAnchorYears[$right]-$pathAnchorYears[$left])
}

function Rebuild-Operations([string]$Scenario,[string]$Stage,[bool]$FreezeDebt=$false,$Peak=$null) {
    $terms = Get-StageInputs $Stage
    $case = $paths[$Scenario]
    $partnerVolumes = $case.Partner.Clone()
    $resoldVolumes = $case.Resold.Clone()
    $partnerRevision = $Scenario -eq 'P' -and $Stage -in @('Partner','Impairment','Guidance','Final')
    if ($partnerRevision) {
        # Keep the endpoint losses as lost sales opportunities, without a P2 exodus of the ACO installed book.
        $partnerVolumes[1] = $partnerVolumes[0] + ($partnerVolumes[2]-$partnerVolumes[0])/4
        $resoldVolumes[1] = $resoldVolumes[0] + ($resoldVolumes[2]-$resoldVolumes[0])/4
    }
    $unitCurves = @($case.Direct,$partnerVolumes,$case.Native,$resoldVolumes,$case.AI)
    $ppAndE = $september.PPESoftware + ($quarterCapex - $q4.NormalDA)*(1-$stubWeight)
    $amortPool = $september.Acquired-$q4.AcquiredDA*(1-$stubWeight)
    $commissionPool = $september.Commissions+($q4.FreshCommissions-$q4.CommissionAmort)*(1-$stubWeight)
    $initialPpe=$ppAndE
    $initialCommission=$commissionPool
    $nonHedgeAsset=$september.OtherAssets-$september.HedgeAsset
    $restricted=$september.Restricted
    $operatingCash=$minimumCash
    $nwc=$september.AR+$september.Prepaids+$nonHedgeAsset+$operatingCash+$restricted-
        $september.AP-$terms.Accrued-$september.DeferredRevenue-$terms.OtherLiability
    $fixedLeaseDifference=$september.LeaseAsset-$september.LeaseLiability
    $capital = $nwc+$ppAndE+$amortPool+$commissionPool+$september.Goodwill+$fixedLeaseDifference
    $debt=$grossDebtNow
    $equity=$capital-$debt
    $fedLoss=$openFederalNol
    $stateLoss=$openStateNol
    $credits=$openFederalCredit
    $prices=[double[]]$unitPrices26.Clone()
    $previousFiscal=[double[]]$fiscalBaseMix.Clone()
    $priorRevenue=$q4.FYRevenueMid
    $capexLedger=@(0.0)*10
    $commissionLedger=@(0.0)*10
    $rows=[Collections.Generic.List[object]]::new()
    for ($p=1; $p -le 10; $p++) {
        $close=$valuationDate.AddYears($p)
        $newYearEnd=[datetime]::new($close.Year,12,31)
        $oldYearEnd=$newYearEnd.AddYears(-1)
        $currentWeight=($close-$oldYearEnd).Days/($newYearEnd-$oldYearEnd).Days
        $priorWeight=($oldYearEnd-$close.AddYears(-1)).Days/($oldYearEnd-$oldYearEnd.AddYears(-1)).Days
        $phase=($p-1)/9.0
        $fiscal=@(0.0)*6
        $product=@(0.0)*6
        $directCosts=0.0
        for ($k=0; $k -lt 6; $k++) {
            if ($k -eq 5) { $fiscal[$k]=Interpolate-Series $case.Other $p }
            else {
                $change = $case.Price[$k]
                if ($p -ge 8) { $change=$case.LatePrice[$k] }
                $prices[$k]*=1+$change
                $fiscal[$k]=(Interpolate-Series $unitCurves[$k] $p)*12*$prices[$k]
            }
            $priorPart=$previousFiscal[$k]*$priorWeight
            if ($p -eq 1) {
                if ($k -eq 5) { $priorPart=($quarterSales-$quarterSubs)*$stubWeight }
                else { $priorPart=$fiscalBaseMix[$k]*$quarterSubs/$q4.FYSubscriptionMid*$stubWeight }
            }
            $product[$k]=$priorPart+$fiscal[$k]*$currentWeight
            $directCosts+=$product[$k]*(($case.CostEnd[$k]-$case.Cost[$k])*$phase+$case.Cost[$k])
        }
        $sales=($product | Measure-Object -Sum).Sum
        $stubSales=0.0
        if ($p -eq 1) { $stubSales=$quarterSales*$stubWeight }
        $capexRatio=$case.Capex[0]+($case.Capex[1]-$case.Capex[0])*$phase
        $commissionRate=$case.Commissions[0]+($case.Commissions[1]-$case.Commissions[0])*$phase
        $spend=@(for ($k=0; $k -lt 4; $k++) { (1-$phase)*$case.Spend[$k]+$phase*$case.SpendEnd[$k] })
        $capex=$capexRatio*($sales-$stubSales)
        $newCommissions=$commissionRate*($sales-$stubSales)
        $sbc=$spend[3]*($sales-$stubSales)
        $stubSbcDifference=0.0
        if ($p -eq 1) {
            $capex+=$quarterCapex*$stubWeight
            $newCommissions+=$q4.FreshCommissions*$stubWeight
            $stubSbc=$q4.SBC
            if ($Stage -in @('Guidance','Final')) { $stubSbc=$guidedQ4Sbc }
            $sbc+=$stubSbc*$stubWeight
            $stubSbcDifference=($q4.SBC-$stubSbc)*$stubWeight
        }
        $capexLedger[$p-1]=$capex
        $commissionLedger[$p-1]=$newCommissions
        $dep=0.0
        $commissionExpense=0.0
        if ($p -le $existingPpeAmort.Count) {
            $dep=$existingPpeAmort[$p-1]*$initialPpe
            $commissionExpense=$existingCommissionAmort[$p-1]*$initialCommission
        }
        for ($vintage=1; $vintage -le $p; $vintage++) {
            $age=$p-$vintage
            if ($age -lt $newPpeAmort.Count) { $dep+=$newPpeAmort[$age]*$capexLedger[$vintage-1] }
            if ($age -lt $freshCommissionAmort.Count) { $commissionExpense+=$freshCommissionAmort[$age]*$commissionLedger[$vintage-1] }
        }
        $acquiredExpense=$existingAcquiredAmort[$p-1]*$currentWeight
        if ($p -eq 1) { $acquiredExpense+=$q4.AcquiredDA*$stubWeight }
        else { $acquiredExpense+=$existingAcquiredAmort[$p-2]*$priorWeight }
        $acquiredExpense=[math]::Min($amortPool,$acquiredExpense)
        $impairment=0.0
        $lossPeriod=$campaignLossYear
        if ($partnerRevision) { $lossPeriod=$partnerWriteDownPeriod }
        if ($Scenario -eq 'P' -and $p -eq $lossPeriod) {
            $impairment=[math]::Min($partnerWriteDown,[math]::Max(0.0,$commissionPool+$newCommissions-$commissionExpense))
        }
        if ($Scenario -eq 'P' -and $p -gt $lossPeriod -and $p -le 5) {
            $commissionExpense-=$partnerWriteDown/(5-$lossPeriod)
        }
        $incident=0.0
        if ($Scenario -eq 'T' -and $p -le $securityCharges.Count) { $incident=$securityCharges[$p-1] }
        $cogs=$directCosts+0.65*$dep+0.38*$acquiredExpense+0.08*$sbc
        $development=$sales*$spend[0]+0.20*$dep+0.27*$sbc
        $distribution=$sales*$spend[1]+0.62*$acquiredExpense+0.34*$sbc+$commissionExpense+$impairment
        $corporate=$sales*$spend[2]+0.15*$dep+0.31*$sbc+$incident
        $ebit=$sales-$cogs-$development-$distribution-$corporate
        if ($p -eq 1) {
            # The Q4 margin is separately guided, so changing a stub expense only reallocates the known total.
            $mixAdjustment=$stubSales*(($ebit-$stubSbcDifference)/$sales-$q4.EBITRatio)+$stubSbcDifference
            $distribution+=$mixAdjustment
            $ebit-=$mixAdjustment
        }

        $wcAdjustment=$case.WcShift*[math]::Min(1.0,$p/4.0)
        $assetReceivable=$sales*($september.AR/$septemberTTMSales+$wcAdjustment/2)
        $assetPrepaid=$sales*$september.Prepaids/$septemberTTMSales
        $assetOther=$sales*$nonHedgeAsset/$septemberTTMSales
        $operatingCash=$sales*$minimumCash/$q4.FYRevenueMid
        $payable=$sales*$september.AP/$septemberTTMSales
        $accrued=$sales*$terms.Accrued/$septemberTTMSales
        $deferred=$sales*($september.DeferredRevenue/$septemberTTMSales-$wcAdjustment/2)
        $otherLiability=$sales*$terms.OtherLiability/$septemberTTMSales
        $newNwc=$assetReceivable+$assetPrepaid+$assetOther+$operatingCash+$restricted-$payable-$accrued-$deferred-$otherLiability
        if ($null -ne $Peak -and $p -ge $Peak.Period) {
            $scale=$sales/$Peak.Revenue
            $capex=$Peak.Capex*$scale
            $dep=$Peak.Dep*$scale
            $acquiredExpense=$Peak.AcquiredDA*$scale
            $newNwc=$Peak.NWC*$scale
            $ebit=$Peak.EBIT*$scale
            $sbc=$Peak.SBC*$scale
        }
        $legacyCharge=[math]::Min($acquiredExpense,$amortPool)
        $ppAndE+=$capex-$dep-($acquiredExpense-$legacyCharge)
        $amortPool-=$legacyCharge
        $commissionFlow=$newCommissions-$commissionExpense-$impairment
        $commissionPool+=$commissionFlow
        $deltaWc=$newNwc-$nwc
        $newCapital=$newNwc+$ppAndE+$amortPool+$commissionPool+$september.Goodwill+$fixedLeaseDifference
        $allAmort=$dep+$acquiredExpense
        $normalizedImpairment=0.0
        if ($Stage -in @('Impairment','Guidance','Final')) { $normalizedImpairment=$impairment }
        $otherInvestment=$commissionFlow+$normalizedImpairment
        $investment=$capex-$allAmort+$deltaWc+$otherInvestment
        if ([math]::Abs($newCapital-$capital-$investment+$normalizedImpairment) -gt 0.00001) { throw "Capital fails $Scenario $p $Stage" }

        $interestRate=$longRate[$Scenario]
        if ($p -eq 1) {
            $interestRate=($sofr30Day+$loanSpread)+$fixedNoteAtOpen/$grossDebtNow*($fixedNoteCoupon-$sofr30Day-$loanSpread)+
                $terms.Swap/$grossDebtNow*($swapFixedBase-$sofr30Day)
        } elseif ($p -lt $creditMaturityYear) {
            $remaining=[math]::Max(0.0,($swapEnd-$close.AddYears(-1)).Days/365.0)
            $interestRate=$normalRatePeriod2-$terms.Swap/$grossDebtNow*[math]::Min(1.0,$remaining)*($sofr30Day-$swapFixedBase)
        }
        $interest=$debt*$interestRate
        $preTax=$ebit+$normalizedImpairment-$interest
        $deduction=0.0
        if ($p -le $legacyResearchDeductions.Count) { $deduction=$legacyResearchDeductions[$p-1] }
        $fedBase=$preTax*$domesticShare-$deduction
        $stateBase=$preTax*$domesticShare-$deduction*$stateResearchConformity
        $fedUsed=[math]::Min($fedLoss,[math]::Max(0.0,$fedBase)*$federalNolLimit)
        $stateUsed=[math]::Min($stateLoss,[math]::Max(0.0,$stateBase)*$stateNolLimit)
        $fedLoss=$fedLoss-$fedUsed+[math]::Max(0.0,-$fedBase)
        $stateLoss=[math]::Max(0.0,$stateLoss-$stateUsed-$stateNolAnnualExpiry)+[math]::Max(0.0,-$stateBase)
        if ($p -ge 2) { $credits=[math]::Max(0.0,$credits-$creditAnnualExpiry) }
        $beforeCredit=$federalRate*[math]::Max(0.0,$fedBase-$fedUsed)
        $creditUsed=[math]::Min($credits,0.75*$beforeCredit)
        $credits-=$creditUsed
        $cashTax=[math]::Max($sales*$minimumCashTaxShare,$beforeCredit-$creditUsed+
            $stateRate*[math]::Max(0.0,$stateBase-$stateUsed)+$foreignRate*[math]::Max(0.0,$preTax*(1-$domesticShare)))
        $investDebt=0.0
        if (-not $FreezeDebt) {
            $investDebt=[math]::Max(-$debt,$terms.L*$investment)
            if ($investDebt -gt 0) {
                $creditEarnings=$ebit+$sbc+$allAmort
                $capacity=[math]::Min($creditLeverageMaximum*$creditEarnings+$operatingCash,$creditEarnings/($creditCoverageMinimum*$interestRate))
                $investDebt=[math]::Min($investDebt,[math]::Max(0.0,$capacity-$debt))
            }
        }
        $oneOffCash=0.0
        if ($Stage -eq 'Final' -and $p -eq 1) { $oneOffCash=$cashSeveranceP1 }
        $totalCash=$preTax-$cashTax-$investment+$investDebt-$oneOffCash
        $commonCash=$totalCash-$prefFraction*[math]::Max(0.0,$totalCash)
        $cashNI=$preTax-$cashTax-($totalCash-$commonCash)-$oneOffCash
        $bookNI=$preTax-[math]::Max(0.0,$preTax)*$normalTaxRate
        $bookNI-=$prefFraction*[math]::Max(0.0,$bookNI)
        $debt+=$investDebt
        $equity+=$preTax-$cashTax-$totalCash-$normalizedImpairment-$oneOffCash
        if ([math]::Abs($newCapital-$debt-$equity) -gt 0.00001) { throw "Balance fails $Scenario $p $Stage" }
        $rows.Add([pscustomobject]@{
            ID=$Scenario; Period=$p; Revenue=$sales; Growth=$sales/$priorRevenue-1; EX=$product[0]+$product[1]
            Native=$product[2]; Resale=$product[3]; AI=$product[4]; Other=$product[5]; COGS=$cogs; RAndD=$development
            SalesMarketing=$distribution; GAndA=$corporate; EBIT=$ebit; Margin=$ebit/$sales; SBC=$sbc; Interest=$interest; Impairment=$impairment
            CashTax=$cashTax; CashNI=$cashNI; BookNI=$bookNI; OneOffCash=$oneOffCash; Capex=$capex; Dep=$dep; AcquiredDA=$acquiredExpense; DA=$allAmort
            NWC=$newNwc; DeltaNWC=$deltaWc; OtherInvestment=$otherInvestment; Investment=$investment; Borrowing=$investDebt
            Debt=$debt; Equity=$equity; Capital=$newCapital; OwnerCash=$commonCash
        })
        $capital=$newCapital
        $nwc=$newNwc
        $priorRevenue=$sales
        $previousFiscal=$fiscal
    }
    $rows.ToArray()
}

function Price-Operations($Rows,[string]$Stage,[double]$Discount,[bool]$FreezeDebt=$false,[bool]$UncappedTerminalDebt=$false) {
    $terms=Get-StageInputs $Stage
    $last=$Rows[-1]
    $operatingAfterTax=$last.EBIT*(1+$g)*(1-$normalTaxRate)
    $interestAfterTax=$last.Debt*$longRate[$last.ID]*(1-$normalTaxRate)
    $terminalInvestment=$g/$Discount*$operatingAfterTax
    $terminalBorrowing=0.0
    if (-not $FreezeDebt) {
        $terminalBorrowing=$terms.L*$terminalInvestment
        if (-not $UncappedTerminalDebt) { $terminalBorrowing=[math]::Min($terminalBorrowing,$g*$last.Debt) }
    }
    $terminalCashAll=$operatingAfterTax-$interestAfterTax-$terminalInvestment+$terminalBorrowing
    $terminalCash=$terminalCashAll-$prefFraction*[math]::Max(0.0,$terminalCashAll)
    $terminalValue=$terminalCash/($Discount-$g)
    $todayTerminal=$terminalValue/[math]::Pow(1+$Discount,$last.Period)
    $todayAnnual=0.0
    foreach ($row in $Rows) { $todayAnnual+=$row.OwnerCash/[math]::Pow(1+$Discount,$row.Period) }
    $prefExit=$preferredEventProbability*[math]::Max(0.0,$preferredFace-$terminalValue*$preferredShares/$commonShares)/[math]::Pow(1+$Discount,$preferredEventPeriod)
    $result=[math]::Max(0.0,($todayAnnual+$todayTerminal+$terms.Excess-$prefExit)/$commonShares)
    [pscustomobject]@{ Value=$result; AnnualPV=$todayAnnual; TerminalPV=$todayTerminal; TerminalCash=$terminalCash;
        TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; PreferredPV=$prefExit }
}

$stages=[ordered]@{}
foreach ($stage in @('Original','Claims','Swap','Partner','Impairment','Guidance','Final')) {
    $byID=[ordered]@{}
    foreach ($id in $paths.Keys) {
        $rows=@(Rebuild-Operations $id $stage)
        $value=Price-Operations $rows $stage $r
        $entry=[ordered]@{ ID=$id; Name=$paths[$id].Name; Probability=$paths[$id].Probability; Rows=$rows; Value=$value.Value; Valuation=$value }
        if ($stage -eq 'Final') {
            $peak=$rows | Sort-Object @{ Expression='Margin';Descending=$true },Period | Select-Object -First 1
            $entry.Minus=(Price-Operations $rows $stage ($r-$pointShock)).Value
            $entry.Plus=(Price-Operations $rows $stage ($r+$pointShock)).Value
            $entry.NoDebt=(Price-Operations @(Rebuild-Operations $id $stage $true) $stage $r $true).Value
            $entry.Peak=(Price-Operations @(Rebuild-Operations $id $stage $false $peak) $stage $r).Value
            $entry.PeakPeriod=$peak.Period
        }
        if ($stage -in @('Partner','Impairment','Guidance','Final') -and $id -eq 'P') { $entry.Name='Partner Pipeline Loss' }
        $byID[$id]=[pscustomobject]$entry
    }
    $eventResidual=$default.SaleEBITDA*$default.Multiple+$default.CashReleased-$default.Secured-$default.Unsecured-$default.OtherPriority-$default.Costs-$preferredFace
    $byID.D=[pscustomobject]@{ID='D';Name=$default.Name;Probability=$default.Probability;Rows=@();Value=[math]::Max(0.0,$eventResidual)/[math]::Pow(1+$r,$default.EventPeriod)/$commonShares}
    $stages[$stage]=$byID
}

function Get-PrintedWeighted($Cases) {
    $sum=[decimal]0
    foreach ($case in $Cases.Values) {
        $sum+=[decimal]$case.Probability*[decimal][math]::Round($case.Value,2,[MidpointRounding]::AwayFromZero)
    }
    $sum
}

foreach ($case in $stages.Original.Values) {
    if ([math]::Abs([math]::Round($case.Value,2)-$printedBase[$case.ID]) -ge 0.001) {
        throw "Independent replay failed to match $($case.ID): $($case.Value)"
    }
}

foreach ($stage in $stages.Keys) { '{0} weighted from printed prices: {1:F4}' -f $stage,(Get-PrintedWeighted $stages[$stage]) }
foreach ($case in $stages.Final.Values) {
    if ($case.ID -eq 'D') { continue }
    $prior=$stages.Original[$case.ID]
    $afterClaims=$stages.Claims[$case.ID].Value
    $afterSwap=$stages.Swap[$case.ID].Value
    '{0} | {1:F4} | {2:F4} | {3:F4} | {4:F4} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | Rev 1/2/5/10 {9:F2}/{10:F2}/{11:F2}/{12:F2} | P10 EBIT% {13:F4}' -f `
        $case.ID,$prior.Value,$afterClaims,$afterSwap,$case.Value,$case.Minus,$case.Plus,$case.NoDebt,$case.Peak,`
        $case.Rows[0].Revenue,$case.Rows[1].Revenue,$case.Rows[4].Revenue,$case.Rows[9].Revenue,$case.Rows[9].Margin
}
$terms=Get-StageInputs 'Final'
'Excess={0:F6}; L={1:F8}; holdbackPV={2:F6}; gross bridge cash={3:F6}; underlying recovery={4:F6}' -f $terms.Excess,$terms.L,$terms.Holdback,$usableCash,($eventResidual/[math]::Pow(1+$r,$default.EventPeriod)/$commonShares)
