$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$baseRate = $treasuryYield + $equityPremium
$preferredFraction = $preferredShares / ($commonShares + $preferredShares)
$quarterDays = ($fiscalEnd - $quarterStart).Days
$elapsed = ($valuationDate - $quarterStart).Days / $quarterDays
$stubFraction = 1 - $elapsed
$q4Capex = $q4.FYCapexMid - $q4.NineMonthsCapex
$nineMonthFcf = $q4.NineMonthsOCF - $q4.NineMonthsCapex
$q4Fcf = $q4.FYFCFMid - $nineMonthFcf
$q4Revenue = $q4.FYRevenueMid - $q4.NineMonthsRevenue
$q4Subscription = $q4.FYSubscriptionMid - $q4.NineMonthsSubscription
$openingDebt = $september.GrossDebt - $q4.LoanPayment - $q4.NoteRedemption
$novemberDividend = $q4.DividendPerShare * (74.562363 + 9.754538 + $preferredShares)
$cashAtValuation = $september.Cash - $september.Restricted + $elapsed*$q4Fcf - $q4.LoanPayment - $q4.NoteRedemption - $q4.NoteRedemption*$q4.NoteCallPremium - $novemberDividend - $q4.UnverifiedCashBuyback
$netExcess = [math]::Max(0.0, $cashAtValuation - $minimumCash) + $operatingOtherCash - $september.Earnout

$rdAsset = 0.0
for ($i=0; $i -lt $rdAmounts.Count; $i++) { $rdAsset += $rdAmounts[$i]*$rdRemainingFractions[$i] }
$bookInvested = $september.GrossDebt + $september.Preferred + $september.CommonEquity - ($september.Cash-$september.Restricted-$minimumCash) - $september.DTA - $september.HedgeAsset + $september.Earnout
$invested = $bookInvested + $rdAsset
$L = $september.GrossDebt / $invested

function Get-DotProduct([double[]]$Weights, [double[]]$Values) {
    $total=0.0
    for ($idx=0; $idx -lt $Weights.Count; $idx++) { $total += $Weights[$idx]*$Values[$idx] }
    $total
}

function Get-Keyframe([double[]]$Levels, [int]$Year) {
    for ($idx=1; $idx -lt $pathAnchorYears.Count; $idx++) {
        if ($Year -le $pathAnchorYears[$idx]) {
            $start=$pathAnchorYears[$idx-1]
            $weight=($Year-$start)/($pathAnchorYears[$idx]-$start)
            return $Levels[$idx-1] + $weight*($Levels[$idx]-$Levels[$idx-1])
        }
    }
    $Levels[-1]
}

function Get-Runoff([double[]]$Spending, [double[]]$Weights, [int]$Year) {
    $value=0.0
    for ($offset=0; $offset -lt [math]::Min($Year,$Weights.Count); $offset++) {
        $value += $Spending[$Year-1-$offset]*$Weights[$offset]
    }
    $value
}

function Get-BalanceMetrics($Sheet) {
    $wc=$Sheet.AR+$Sheet.Prepaids+$Sheet.OtherAsset+$Sheet.OpCash+$Sheet.Restricted-$Sheet.AP-$Sheet.Accrued-$Sheet.DefRev-$Sheet.OtherLiab
    $assets=$Sheet.AR+$Sheet.Prepaids+$Sheet.OtherAsset+$Sheet.OpCash+$Sheet.Restricted+$Sheet.PPE+$Sheet.CommissionAsset+$Sheet.Acquired+$Sheet.Goodwill+$Sheet.LeaseAsset
    $liabs=$Sheet.AP+$Sheet.Accrued+$Sheet.DefRev+$Sheet.OtherLiab+$Sheet.LeaseLiab
    [pscustomobject]@{ WC=$wc; Assets=$assets; OpLiabilities=$liabs; NetAssets=$assets-$liabs }
}

$opening = @{
    AR=$september.AR; Prepaids=$september.Prepaids; OtherAsset=$september.OtherAssets-$september.HedgeAsset
    OpCash=$minimumCash; Restricted=$september.Restricted; AP=$september.AP
    Accrued=$september.Accrued-$september.ShortLease; DefRev=$september.DeferredRevenue
    OtherLiab=$september.OtherLiability-$september.Earnout
    PPE=$september.PPESoftware+($q4Capex-$q4.NormalDA)*$elapsed
    CommissionAsset=$september.Commissions+($q4.FreshCommissions-$q4.CommissionAmort)*$elapsed
    Acquired=$september.Acquired-$q4.AcquiredDA*$elapsed; Goodwill=$september.Goodwill
    LeaseAsset=$september.LeaseAsset; LeaseLiab=$september.LeaseLiability
}
$openingMetrics = Get-BalanceMetrics $opening
$core26 = $q4.FYSubscriptionMid - $native26 - $resold26 - $incrementalAI26
$fiscal26Products = @(($core26*$coreDirectShare26),($core26*(1-$coreDirectShare26)),$native26,$resold26,$incrementalAI26,($q4.FYRevenueMid-$q4.FYSubscriptionMid))
$q4Products = @(for ($i=0; $i -lt 5; $i++) { $fiscal26Products[$i]*$q4Subscription/$q4.FYSubscriptionMid }) + @($q4Revenue-$q4Subscription)

function Get-OperatingPlan($Id, $Path) {
    $prices=$unitPrices26.Clone()
    $priorFiscal=$fiscal26Products
    for ($year=1; $year -le 10; $year++) {
        $endDate=$valuationDate.AddYears($year)
        $calendarYear=$endDate.Year
        $calendarStart=[datetime]::new($calendarYear-1,12,31)
        $calendarEnd=$calendarStart.AddYears(1)
        $currentWeight=($endDate-$calendarStart).Days/($calendarEnd-$calendarStart).Days
        $priorWeight=($calendarStart-$endDate.AddYears(-1)).Days/($calendarStart-$calendarStart.AddYears(-1)).Days
        $priceGrowth=$Path.Price
        if ($year -ge 8) { $priceGrowth=$Path.LatePrice }
        for ($i=0; $i -lt 5; $i++) { $prices[$i]*=1+$priceGrowth[$i] }
        $units=@((Get-Keyframe $Path.Direct $year),(Get-Keyframe $Path.Partner $year),(Get-Keyframe $Path.Native $year),(Get-Keyframe $Path.Resold $year),(Get-Keyframe $Path.AI $year))
        $currentFiscal=@(for ($i=0; $i -lt 5; $i++) { $units[$i]*$prices[$i]*12 }) + @((Get-Keyframe $Path.Other $year))
        $stubRevenue=0.0
        if ($year -eq 1) {
            $products=@(for ($i=0; $i -lt 6; $i++) { $q4Products[$i]*$stubFraction + $currentFiscal[$i]*$currentWeight })
            $stubRevenue=$q4Revenue*$stubFraction
        } else {
            $products=@(for ($i=0; $i -lt 6; $i++) { $priorFiscal[$i]*$priorWeight + $currentFiscal[$i]*$currentWeight })
        }
        $sales=($products | Measure-Object -Sum).Sum
        $ramp=($year-1)/9.0
        $cost=@(for ($i=0; $i -lt 6; $i++) { $Path.Cost[$i]+$ramp*($Path.CostEnd[$i]-$Path.Cost[$i]) })
        $spend=@(for ($i=0; $i -lt 4; $i++) { $Path.Spend[$i]+$ramp*($Path.SpendEnd[$i]-$Path.Spend[$i]) })
        $capexRatio=$Path.Capex[0]+$ramp*($Path.Capex[1]-$Path.Capex[0])
        $capex=($sales-$stubRevenue)*$capexRatio+$q4Capex*$stubFraction*[int]($year -eq 1)
        $commissionRatio=$Path.Commissions[0]+$ramp*($Path.Commissions[1]-$Path.Commissions[0])
        $commissions=($sales-$stubRevenue)*$commissionRatio+$q4.FreshCommissions*$stubFraction*[int]($year -eq 1)
        $writeDown=0.0
        if ($Id -eq 'P' -and $year -eq $campaignLossYear) { $writeDown=$partnerWriteDown }
        $remediation=0.0
        if ($Id -eq 'T' -and $year -le $securityCharges.Count) { $remediation=$securityCharges[$year-1] }
        $oldAmort=$existingAcquiredAmort[$year-1]*$currentWeight
        if ($year -eq 1) { $oldAmort+=$q4.AcquiredDA*$stubFraction }
        else { $oldAmort+=$existingAcquiredAmort[$year-2]*$priorWeight }
        $wcShift=$Path.WcShift*[math]::Min($year/4.0,1.0)
        [pscustomobject]@{
            Year=$year; Date=$endDate; Products=$products; Units=$units; Prices=$prices.Clone(); FiscalProducts=$currentFiscal; Revenue=$sales
            StubRevenue=$stubRevenue; Costs=$cost; Spend=$spend; Capex=$capex; Commissions=$commissions; AcquiredDA=$oldAmort
            WriteDown=$writeDown; Remediation=$remediation; WCShift=$wcShift
        }
        $priorFiscal=$currentFiscal
    }
}

function Get-BorrowingRate($Id,[int]$Year) {
    if ($Year -eq 1) {
        $floating=$sofr30Day+$loanSpread
        return (($openingDebt-$fixedNoteAtOpen-$swapPrincipal)*$floating+$fixedNoteAtOpen*$fixedNoteCoupon+$swapPrincipal*($swapFixedBase+$loanSpread))/$openingDebt
    }
    if ($Year -lt $creditMaturityYear) {
        $hedgeFraction=[math]::Max(0.0,($swapEnd-$valuationDate.AddYears($Year-1)).Days/365.0)
        $hedgeReduction=($swapPrincipal/$openingDebt)*[math]::Min(1.0,$hedgeFraction)*($sofr30Day-$swapFixedBase)
        return $normalRatePeriod2-$hedgeReduction
    }
    $longRate[$Id]
}

function Get-CashTax([double]$EBT,[double]$Revenue,[int]$Year,$TaxPools) {
    $domestic=$EBT*$domesticShare
    $priorResearch=0.0
    if ($Year -le $legacyResearchDeductions.Count) { $priorResearch=$legacyResearchDeductions[$Year-1] }
    $fedBase=$domestic-$priorResearch
    $stateBase=$domestic-$priorResearch*$stateResearchConformity
    $fedClaim=[math]::Min($TaxPools.FederalNol,[math]::Max(0.0,$fedBase)*$federalNolLimit)
    $stateClaim=[math]::Min($TaxPools.StateNol,[math]::Max(0.0,$stateBase)*$stateNolLimit)
    $federalTax=$federalRate*[math]::Max(0.0,$fedBase-$fedClaim)
    if ($Year -ge 2) { $TaxPools.Credits=[math]::Max(0.0,$TaxPools.Credits-$creditAnnualExpiry) }
    $creditClaim=[math]::Min($TaxPools.Credits,0.75*$federalTax)
    $stateTax=$stateRate*[math]::Max(0.0,$stateBase-$stateClaim)
    $foreignTax=$foreignRate*[math]::Max(0.0,$EBT*(1-$domesticShare))
    $TaxPools.FederalNol=$TaxPools.FederalNol-$fedClaim+[math]::Max(0.0,-$fedBase)
    $TaxPools.StateNol=[math]::Max(0.0,$TaxPools.StateNol-$stateClaim-$stateNolAnnualExpiry)+[math]::Max(0.0,-$stateBase)
    $TaxPools.Credits-=$creditClaim
    [math]::Max($Revenue*$minimumCashTaxShare,$federalTax-$creditClaim+$stateTax+$foreignTax)
}

function Get-Forecast($Id, $Plan, [bool]$NoNew, $Peak) {
    $prev=$opening.Clone()
    $priorMetrics=$openingMetrics
    $debt=$openingDebt
    $totalBookEquity=$priorMetrics.NetAssets-$debt
    $capexHistory=[System.Collections.Generic.List[double]]::new()
    $commHistory=[System.Collections.Generic.List[double]]::new()
    $taxPools=@{ FederalNol=$openFederalNol; StateNol=$openStateNol; Credits=$openFederalCredit }
    $previousRevenue=$q4.FYRevenueMid
    foreach ($line in $Plan) {
        $year=$line.Year
        $sales=$line.Revenue
        $priorDebt=$debt
        $capex=$line.Capex
        $freshComm=$line.Commissions
        $capexHistory.Add($capex)
        $commHistory.Add($freshComm)
        $baseDA=Get-Runoff $capexHistory.ToArray() $newPpeAmort $year
        if ($year -le $existingPpeAmort.Count) { $baseDA+=$opening.PPE*$existingPpeAmort[$year-1] }
        $acquiredDA=[math]::Min($line.AcquiredDA,$prev.Acquired)
        $commAmort=Get-Runoff $commHistory.ToArray() $freshCommissionAmort $year
        if ($year -le $existingCommissionAmort.Count) { $commAmort+=$opening.CommissionAsset*$existingCommissionAmort[$year-1] }
        $writeDown=[math]::Min([math]::Max(0.0,$prev.CommissionAsset+$freshComm-$commAmort),$line.WriteDown)
        # Impaired FY27/28 commission cohorts have no subsequent amortization.
        if ($Id -eq 'P' -and $year -gt $campaignLossYear -and $year -le 5) {
            $commAmort-=$partnerWriteDown/(5-$campaignLossYear)
        }
        $sbc=($sales-$line.StubRevenue)*$line.Spend[3]
        if ($year -eq 1) { $sbc+=$q4.SBC*$stubFraction }
        $cogs=Get-DotProduct $line.Costs $line.Products
        $cogs+=$baseDA*$ppeDaAllocation[0]+$acquiredDA*$acquiredAllocation[0]+$sbc*$sbcAllocation[0]
        $research=$sales*$line.Spend[0]+$baseDA*$ppeDaAllocation[1]+$sbc*$sbcAllocation[1]
        $salesMarketing=$sales*$line.Spend[1]+$acquiredDA*$acquiredAllocation[2]+$commAmort+$writeDown+$sbc*$sbcAllocation[2]
        $general=$sales*$line.Spend[2]+$baseDA*$ppeDaAllocation[3]+$sbc*$sbcAllocation[3]+$line.Remediation
        if ($year -eq 1) {
            $estimatedFY27Margin=1-($cogs+$research+$salesMarketing+$general)/$sales
            $salesMarketing+=($estimatedFY27Margin-$q4.EBITRatio)*$line.StubRevenue
        }
        $balances=@{
            AR=($opening.AR/$septemberTTMSales+$line.WCShift*0.5)*$sales
            Prepaids=$opening.Prepaids/$septemberTTMSales*$sales
            OtherAsset=$opening.OtherAsset/$septemberTTMSales*$sales
            OpCash=$minimumCash/$q4.FYRevenueMid*$sales; Restricted=$opening.Restricted
            AP=$opening.AP/$septemberTTMSales*$sales
            Accrued=$opening.Accrued/$septemberTTMSales*$sales
            DefRev=($opening.DefRev/$septemberTTMSales-$line.WCShift*0.5)*$sales
            OtherLiab=$opening.OtherLiab/$septemberTTMSales*$sales
            LeaseLiab=$opening.LeaseLiab/$septemberTTMSales*$sales
            Goodwill=$opening.Goodwill
        }
        if ($null -ne $Peak -and $year -ge $Peak.Year) {
            $scale=$sales/$Peak.Revenue
            $capex=$Peak.Capex*$scale
            $baseDA=$Peak.BaseDA*$scale
            $acquiredDA=$Peak.AcquiredDA*$scale
            $cogs=$Peak.COGS*$scale
            $research=$Peak.Research*$scale
            $salesMarketing=$Peak.SalesMarketing*$scale
            $general=$Peak.General*$scale
            $sbc=$Peak.SBC*$scale
            foreach ($key in @('AR','Prepaids','OtherAsset','OpCash','Restricted','AP','Accrued','DefRev','OtherLiab')) {
                $balances[$key]=$Peak.Sheet[$key]*$scale
            }
        }
        $balances.LeaseAsset=$balances.LeaseLiab+$opening.LeaseAsset-$opening.LeaseLiab
        $balances.PPE=$prev.PPE+$capex-$baseDA
        $balances.CommissionAsset=$prev.CommissionAsset+$freshComm-$commAmort-$writeDown
        # Peak-case frozen aggregate D&A can include legacy acquired amortization. Keep the remaining acquired basis at a zero floor.
        # An excess beyond that basis is charged to the combined amortizable operating asset pool.
        $legacyCharge=[math]::Min($prev.Acquired,$acquiredDA)
        $balances.Acquired=$prev.Acquired-$legacyCharge
        $balances.PPE-=$acquiredDA-$legacyCharge
        $endMetrics=Get-BalanceMetrics $balances
        $wcInvestment=$endMetrics.WC-$priorMetrics.WC
        $otherInvestment=$freshComm-$commAmort-$writeDown
        $dAndA=$baseDA+$acquiredDA
        $netInvest=$capex-$dAndA+$wcInvestment+$otherInvestment
        $operatingIncome=$sales-$cogs-$research-$salesMarketing-$general
        $debtRate=Get-BorrowingRate $Id $year
        $interest=$priorDebt*$debtRate
        $ebt=$operatingIncome-$interest
        $cashTax=Get-CashTax $ebt $sales $year $taxPools
        $bookTax=[math]::Max(0.0,$ebt)*$normalTaxRate
        $beforePreferred=$ebt-$cashTax
        $bookIncomeCommon=$ebt-$bookTax-$preferredFraction*[math]::Max(0.0,$ebt-$bookTax)
        $borrowing=0.0
        if (-not $NoNew) {
            $borrowing=[math]::Max(-$priorDebt,$L*$netInvest)
            $creditEBITDA=$operatingIncome+$sbc+$dAndA
            $debtCapacity=[math]::Min($creditLeverageMaximum*$creditEBITDA+$balances.OpCash,$creditEBITDA/($creditCoverageMinimum*$debtRate))
            if ($borrowing -gt 0) { $borrowing=[math]::Min($borrowing,[math]::Max(0.0,$debtCapacity-$priorDebt)) }
        }
        $allEquityCash=$beforePreferred-$netInvest+$borrowing
        $preferredAllocation=$preferredFraction*[math]::Max(0.0,$allEquityCash)
        $commonIncome=$beforePreferred-$preferredAllocation
        $ownerCash=$commonIncome-$netInvest+$borrowing
        $debt+=$borrowing
        $totalBookEquity+=$beforePreferred-$allEquityCash
        if ([math]::Abs($endMetrics.Assets-$endMetrics.OpLiabilities-$debt-$totalBookEquity) -gt 0.00001) { throw "Balance sheet fails for $Id period $year." }
        if ([math]::Abs(($endMetrics.NetAssets-$priorMetrics.NetAssets)-$netInvest) -gt 0.00001) { throw "Capital bridge fails for $Id period $year." }
        [pscustomobject]@{
            Year=$year; EndDate=$line.Date; Products=$line.Products; CalendarUnits=$line.Units; CalendarPrice=$line.Prices; Revenue=$sales
            Growth=$sales/$previousRevenue-1; COGS=$cogs; Research=$research; SalesMarketing=$salesMarketing; General=$general
            EBIT=$operatingIncome; Margin=$operatingIncome/$sales; SBC=$sbc; Interest=$interest; InterestRate=$debtRate; CashTax=$cashTax
            NormalBookTax=$bookTax; BookCommonIncome=$bookIncomeCommon; EBT=$ebt; PreferredParticipation=$preferredAllocation; CommonIncome=$commonIncome
            FederalNOL=$taxPools.FederalNol; StateNOL=$taxPools.StateNol; FederalCredits=$taxPools.Credits
            Capex=$capex; DAndA=$dAndA; BaseDA=$baseDA; AcquiredDA=$acquiredDA; WCInvestment=$wcInvestment
            CommAdd=$freshComm; CommAmort=$commAmort; CommWriteDown=$writeDown; OtherInvestment=$otherInvestment
            NetInvestment=$netInvest; NetBorrowing=$borrowing; OpeningDebt=$priorDebt; Debt=$debt; Cash=$ownerCash
            Sheet=$balances; OpAssets=$endMetrics.Assets; OpLiabilities=$endMetrics.OpLiabilities; OpEquity=$totalBookEquity
        }
        $prev=$balances
        $priorMetrics=$endMetrics
        $previousRevenue=$sales
    }
}

function Get-GoingValue($Id,$Rows,[double]$Rate,[bool]$NoNew,[bool]$UnrestrictedTerminalL=$false) {
    $last=$Rows[-1]
    $unitReturn=$Rate
    $termEbit=$last.EBIT*(1+$g)
    $termNOPAT=$termEbit*(1-$normalTaxRate)
    $termInvest=$termNOPAT*$g/$unitReturn
    $termBorrowing=0.0
    $fixedLTerminalBorrowing=$L*$termInvest
    if (-not $NoNew) {
        $termBorrowing=[math]::Min($fixedLTerminalBorrowing,$last.Debt*$g)
        if ($UnrestrictedTerminalL) { $termBorrowing=$fixedLTerminalBorrowing }
    }
    $termInterest=$last.Debt*$longRate[$Id]
    $termEBT=$termEbit-$termInterest
    $termPretaxCashIncome=$termEBT*(1-$normalTaxRate)
    $termAllEquityCash=$termPretaxCashIncome-$termInvest+$termBorrowing
    $termPreferred=$preferredFraction*[math]::Max(0.0,$termAllEquityCash)
    $termIncome=$termPretaxCashIncome-$termPreferred
    $termCash=$termIncome-$termInvest+$termBorrowing
    $termValue=$termCash/($Rate-$g)
    $pvCash=0.0
    foreach ($row in $Rows) { $pvCash+=$row.Cash/[math]::Pow(1+$Rate,$row.Year) }
    $pvTerminal=$termValue/[math]::Pow(1+$Rate,$last.Year)
    $participationValue=$termValue*$preferredShares/$commonShares
    $contingentPreferred=$preferredEventProbability*[math]::Max(0.0,$preferredFace-$participationValue)/[math]::Pow(1+$Rate,$preferredEventPeriod)
    $raw=($pvCash+$pvTerminal+$netExcess-$contingentPreferred)/$commonShares
    [pscustomobject]@{
        Rate=$Rate; R=$unitReturn; ReinvestmentRate=$g/$unitReturn; TerminalEBIT=$termEbit; TerminalNOPAT=$termNOPAT
        TerminalInterest=$termInterest; TerminalTax=$termEBT*$normalTaxRate; TerminalIncome=$termIncome
        TerminalInvest=$termInvest; TerminalBorrow=$termBorrowing; TerminalCash=$termCash; TerminalValue=$termValue
        TerminalFundingShare=$termBorrowing/$termInvest; FixedLImpliedOpeningDebt=$fixedLTerminalBorrowing/$g
        PVCash=$pvCash; PVTerminal=$pvTerminal; ContingentPreferred=$contingentPreferred
        Unfloored=$raw; PerShare=[math]::Max(0.0,$raw)
    }
}

function Get-DefaultValue([double]$Rate) {
    $sale=$default.SaleEBITDA*$default.Multiple
    $net=$sale+$default.CashReleased-$default.Secured-$default.Unsecured-$default.OtherPriority-$default.Costs-$preferredFace
    $raw=$net/[math]::Pow(1+$Rate,$default.EventPeriod)/$commonShares
    [pscustomobject]@{ SaleEV=$sale; UnflooredAtEvent=$net; Unfloored=$raw; PerShare=[math]::Max(0.0,$raw) }
}

$cases=[ordered]@{}
foreach ($id in $paths.Keys) {
    $plan=@(Get-OperatingPlan $id $paths[$id])
    $rows=@(Get-Forecast $id $plan $false $null)
    $peak=($rows | Sort-Object @{Expression='Margin';Descending=$true},Year | Select-Object -First 1)
    $caseValue=Get-GoingValue $id $rows $baseRate $false
    $cases[$id]=[pscustomobject]@{
        ID=$id; Name=$paths[$id].Name; Probability=$paths[$id].Probability; Rows=$rows; Peak=$peak.Year; Value=$caseValue
        Minus=(Get-GoingValue $id $rows ($baseRate-$pointShock) $false).PerShare
        Plus=(Get-GoingValue $id $rows ($baseRate+$pointShock) $false).PerShare
        NoNew=(Get-GoingValue $id @(Get-Forecast $id $plan $true $null) $baseRate $true).PerShare
        PeakValue=(Get-GoingValue $id @(Get-Forecast $id $plan $false $peak) $baseRate $false).PerShare
        FixedLValue=(Get-GoingValue $id $rows $baseRate $false $true).PerShare
    }
}
$cases['D']=[pscustomobject]@{
    ID='D'; Name=$default.Name; Probability=$default.Probability; Rows=@(); Peak=0
    Value=(Get-DefaultValue $baseRate); Minus=(Get-DefaultValue ($baseRate-$pointShock)).PerShare
    Plus=(Get-DefaultValue ($baseRate+$pointShock)).PerShare; NoNew=(Get-DefaultValue $baseRate).PerShare
    PeakValue=(Get-DefaultValue $baseRate).PerShare
}
$probabilityTotal=($cases.Values | Measure-Object Probability -Sum).Sum
if ([math]::Abs($probabilityTotal-1) -gt 0.0000001) { throw 'Probabilities do not sum to one.' }
$weighted=0.0
foreach ($case in $cases.Values) { $weighted+=$case.Probability*$case.Value.PerShare }

'Base decimal r={0:0.0000}; g={1:P2}; common shares={2:N6}; L={3:P5}; economic IC={4:N3}; book IC={5:N3}; R&D asset={6:N3}' -f $baseRate,$g,$commonShares,$L,$invested,$bookInvested,$rdAsset
'Q4 Rev {0:N3}; Q4 sub {1:N3}; Q4 FCF {2:N3}; elapsed {3:P3}; cash {4:N3}; net excess {5:N3}; opening debt {6:N3}; open NWC {7:N3}; open op assets {8:N3}; open op liabilities {9:N3}' -f $q4Revenue,$q4Subscription,$q4Fcf,$elapsed,$cashAtValuation,$netExcess,$openingDebt,$openingMetrics.WC,$openingMetrics.Assets,$openingMetrics.OpLiabilities
'ID | P1 Revenue | P5 Revenue | P10 Revenue | P1 Margin | P10 Margin | P10 Growth | PV Cash | PV TV | Pref contingent | Value | r-1pp | r+1pp | no borrowing | peak value | Peak year | Fixed L comparator'
foreach ($case in $cases.Values) {
    if ($case.ID -eq 'D') { continue }
    $rows=$case.Rows
    '{0} | {1:N1} | {2:N1} | {3:N1} | {4:P2} | {5:P2} | {6:P2} | {7:N1} | {8:N1} | {9:N1} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2} | {15} | {16:N2}' -f $case.ID,$rows[0].Revenue,$rows[4].Revenue,$rows[9].Revenue,$rows[0].Margin,$rows[9].Margin,$rows[9].Growth,$case.Value.PVCash,$case.Value.PVTerminal,$case.Value.ContingentPreferred,$case.Value.PerShare,$case.Minus,$case.Plus,$case.NoNew,$case.PeakValue,$case.Peak,$case.FixedLValue
}
'D EV {0:N2}; event equity unfloored {1:N2}; raw/share {2:N2}; common/share {3:N2}' -f $cases.D.Value.SaleEV,$cases.D.Value.UnflooredAtEvent,$cases.D.Value.Unfloored,$cases.D.Value.PerShare
'Probability-weighted common value: ${0:N2}' -f $weighted
