$ErrorActionPreference = 'Stop'

# USD millions except rates and per-share values. All rates below are decimal
# percentages unless named RiskFree, EquityRiskPremium or BorrowingShare.
$riskFree = [decimal]'0.0493'
$equityRiskPremium = [decimal]'0.0441'
$shares = [decimal]389
$minimumCash = [decimal]1000
$trappedCash = [decimal]0
$preFadePeriod = 5
$preferYearDays = [decimal]364
$firstPeriodDays = [decimal]365
$fiscal27Days = [decimal]371

# August 28, 2026, Form 10-Q, pp. 3-4 and Notes 2, 7 and 14.
$reported = @{
    Cash=4359; ShortInvestments=1280; Debt=6363; DebtPar=6400; Equity=11764
    TradeReceivables=2081; Prepaids=1438; TradePayables=529; Accrued=2516
    CurrentDeferredRevenue=7094; CommissionAsset=815; CurrentCommissionEstimate=290
    Ppe=1870; Goodwill=14037; Intangibles=956
    LeaseAssets=286; DeferredTaxAssets=1928; OtherAssets=1746
    LeaseLiabilities=399; TaxPayables=630; OtherLiabilities=576; LongDeferredRevenue=110
    NineMonthsRevenue=19776; NineMonthsCreative=13577; NineMonthsBusiness=5540
    TtmRevenue=25970; TtmEbit=9271; TtmDa=766; TtmSbc=2071
}
# September Q4 guidance midpoint and August-to-November cash bridge judgments.
$q4 = @{
    Revenue=6825; Creative=4680; Business=1940; GaapEps=[decimal]'4.675'; GaapMargin=34
    Tax=22; Sbc=540; Capex=55; PpeDep=60; AcquiredAmort=67
    CommissionAmort=70; CommissionCash=85; WorkingCapitalRelease=625
    TopazCash=340; TopazIntangibleShare=35; RepurchaseCash=2200; AwardTaxCash=100
    DebtChange=0; PostFiscalNovemberCashChange=0
}
$historical = @{
    FY24Equity=14105; FY24Debt=5628; FY24Liquid=7886
    FY25Equity=11623; FY25Debt=6210; FY25Liquid=6595
    FY25Ebit=8706; FY25Pretax=8734; FY25Tax=1604; FY25CashTax=2219
    NineMonths26CashTax=1529; NineMonths25CashTax=1705; NineMonths26Pretax=7017
    NineMonths25Pretax=6470; PriorQ4CashFlow=3160
}
# Disclosed existing intangible run-off, with years 5-10 allocating the filed
# aggregate thereafter bucket. The first year is prorated to the calendar.
$legacyAmortization = [decimal[]]@(214,153,147,142,55,50,45,38,25,20)
$acquiredIntangibleShare = [decimal]35
$newAcquiredLife = 8
$otherGrossMargin = [decimal]45
$otherGrowth = [decimal[]]@(-3,-3,-2,-2,-1,0,1,1,1,1)

# Four anchors for periods 1, 3, 5, 10, interpolated linearly. Revenue driver
# pairs are percentage-point contributions to annual group growth.
$cases = [ordered]@{
    A = @{
        Name='Workflow Retention'; Probability=[decimal]'0.55'; G=[decimal]'2.75'; Return=16
        CreativeActivity=@(5.5,4,2.9,1.8); CreativeYield=@(3.5,2.5,1.6,1.2)
        BusinessActivity=@(9,6.4,4.8,2.3); BusinessYield=@(3,2.1,1.7,1.2)
        SubscriptionCost=@(10.25,10.5,10.3,10); Rd=@(18.6,18.3,18,17.4)
        Sales=@(27.4,27,26.5,26); Admin=@(7.2,7.25,7.2,7.1)
        Capex=@(.95,.98,1,1); PpeDep=@(.88,.86,.85,.85)
        Nwc=@(-27.8,-27.5,-27.25,-27)
        CommissionCash=@(1.2,1.2,1.2,1.2); CommissionAmort=@(1.13,1.13,1.13,1.13)
        Acquisitions=@(.50,.45,.40,.40); DebtCost=@(4.5,5,5.35,5.5)
        Tax=@(22,22,22,22)
    }
    B = @{
        Name='Paid AI Platform'; Probability=[decimal]'0.20'; G=[decimal]'3.25'; Return=19
        CreativeActivity=@(6,7,6,2); CreativeYield=@(4.5,6,5,2)
        BusinessActivity=@(9.5,10.5,8.5,2.8); BusinessYield=@(3.5,5.5,4.5,1.7)
        SubscriptionCost=@(10.65,11.5,10.85,10.4); Rd=@(19.15,19.35,18.8,17.6)
        Sales=@(27.6,27.4,26.6,25.3); Admin=@(7.25,7.3,7.1,6.8)
        Capex=@(1.1,1.25,1.25,1.10); PpeDep=@(.9,.93,.95,.90)
        Nwc=@(-26.5,-25,-24,-23.5)
        CommissionCash=@(1.35,1.4,1.35,1.25); CommissionAmort=@(1.13,1.15,1.18,1.18)
        Acquisitions=@(.80,.90,.80,.60); DebtCost=@(4.5,5,5.35,5.5)
        Tax=@(22,22,22,22)
    }
    C = @{
        Name='Workflow Displacement'; Probability=[decimal]'0.20'; G=2; Return=$null
        CreativeActivity=@(4,-2,-3,1.2); CreativeYield=@(1,-1,-1,.8)
        BusinessActivity=@(8,3.2,1.5,1.2); BusinessYield=@(2,.8,.5,.8)
        SubscriptionCost=@(10.5,12.2,13.2,12.5); Rd=@(18.75,19.5,19,18)
        Sales=@(28,29.4,30,28.5); Admin=@(7.3,8,8,7.4)
        Capex=@(.95,.93,.9,1.02); PpeDep=@(.9,.88,.85,.9)
        Nwc=@(-26,-23.5,-21.5,-22.5)
        CommissionCash=@(1.05,.98,.95,1.03); CommissionAmort=@(1.13,1.12,1.09,1.03)
        Acquisitions=@(.25,.23,.20,.20); DebtCost=@(4.5,5.3,5.9,6.25)
        Tax=@(22,22.5,22.5,22.5)
    }
    D = @{
        Name='Supplier Squeeze'; Probability=[decimal]'0.04'; G=[decimal]'2.5'; Return=12
        CreativeActivity=@(5.25,4,3,1.8); CreativeYield=@(3.25,2.5,1.5,1.2)
        BusinessActivity=@(8.5,6.3,4.5,2.1); BusinessYield=@(3,2.2,1.5,1.1)
        SubscriptionCost=@(11.2,14.4,16,15.5); Rd=@(19.4,20,20.5,19.2)
        Sales=@(27.4,27.4,27,26.5); Admin=@(7.3,7.4,7.35,7.1)
        Capex=@(1.05,1.2,1.25,1.1); PpeDep=@(.9,.93,.97,.93)
        Nwc=@(-27.6,-27,-26.6,-26.4)
        CommissionCash=@(1.20,1.20,1.20,1.20); CommissionAmort=@(1.13,1.13,1.13,1.13)
        Acquisitions=@(.55,.55,.50,.45); DebtCost=@(4.5,5.15,5.65,6)
        Tax=@(22,22,22,22)
    }
}
$distress = @{
    Probability=[decimal]'0.01'; ReceivableRecovery=70; PpeRecovery=40
    FranchiseProceeds=3000; AvailableCash=0; ProcessCosts=300
}

if ([decimal]100 / ([decimal]1.25 * [decimal]1.25) -ne 64) { throw 'Decimal check failed.' }
$r = $riskFree + $equityRiskPremium
$retainedCash = $minimumCash + $trappedCash
$augLiquid = [decimal]($reported.Cash + $reported.ShortInvestments)
$augExcess = $augLiquid - $retainedCash
$augCapital = [decimal]($reported.Equity + $reported.Debt) - $augExcess
$borrowingShare = [decimal]$reported.Debt / $augCapital
$q4NetIncome = $q4.GaapEps * $shares
$q4Ebit = [decimal]$q4.Revenue * $q4.GaapMargin / 100
$q4Da = [decimal]($q4.PpeDep + $q4.AcquiredAmort + $q4.CommissionAmort)
$q4Cfo = $q4NetIncome + $q4Da + $q4.Sbc + $q4.WorkingCapitalRelease - $q4.CommissionCash
$startLiquid = $augLiquid + $q4Cfo - $q4.Capex - $q4.TopazCash - $q4.RepurchaseCash - $q4.AwardTaxCash + $q4.DebtChange + $q4.PostFiscalNovemberCashChange
$excess = $startLiquid - $retainedCash
$topazIntangible = [decimal]$q4.TopazCash * $q4.TopazIntangibleShare / 100
$augCurrentAssets = [decimal]($reported.TradeReceivables + $reported.Prepaids - $reported.CurrentCommissionEstimate)
$augCurrentLiab = [decimal]($reported.TradePayables + $reported.Accrued + $reported.CurrentDeferredRevenue)
$otherOpAssets = [decimal]($reported.LeaseAssets + $reported.DeferredTaxAssets + $reported.OtherAssets - $reported.CommissionAsset + $reported.CurrentCommissionEstimate)
$otherOpLiab = [decimal]($reported.LeaseLiabilities + $reported.TaxPayables + $reported.OtherLiabilities + $reported.LongDeferredRevenue)
$otherOpNet = $otherOpAssets - $otherOpLiab
$fy26Rev = [decimal]($reported.NineMonthsRevenue + $q4.Revenue)
$fy26Creative = [decimal]($reported.NineMonthsCreative + $q4.Creative)
$fy26Business = [decimal]($reported.NineMonthsBusiness + $q4.Business)
$fy26Other = $fy26Rev - $fy26Creative - $fy26Business
$currentAssetRatio = $augCurrentAssets / $reported.TtmRevenue
$opening = @{
    Nwc=$augCurrentAssets - $augCurrentLiab - $q4.WorkingCapitalRelease
    Ppe=[decimal]($reported.Ppe + $q4.Capex - $q4.PpeDep)
    Intangibles=[decimal]($reported.Intangibles - $q4.AcquiredAmort) + $topazIntangible
    Goodwill=[decimal]($reported.Goodwill + $q4.TopazCash) - $topazIntangible
    Commissions=[decimal]($reported.CommissionAsset + $q4.CommissionCash - $q4.CommissionAmort)
    Debt=[decimal]($reported.Debt + $q4.DebtChange)
}
$openingIc = $retainedCash + $opening.Nwc + $opening.Ppe + $opening.Intangibles + $opening.Goodwill + $opening.Commissions + $otherOpNet
$openingEquity = $openingIc - $opening.Debt
$augOperatingAssets = $retainedCash + $augCurrentAssets + $reported.Ppe + $reported.Intangibles + $reported.Goodwill + $reported.CommissionAsset + $otherOpAssets
if ($augOperatingAssets - $augCurrentLiab - $otherOpLiab -ne $augCapital) { throw 'Opening filed balance sheet failed.' }
$fy24Ic = [decimal]($historical.FY24Equity + $historical.FY24Debt - $historical.FY24Liquid) + $retainedCash
$fy25Ic = [decimal]($historical.FY25Equity + $historical.FY25Debt - $historical.FY25Liquid) + $retainedCash
$fy25Etr = [decimal]$historical.FY25Tax / $historical.FY25Pretax
$fy25Roic = $historical.FY25Ebit * (1 - $fy25Etr) / (($fy24Ic + $fy25Ic) / 2)
$ttmCashTax = [decimal]($historical.FY25CashTax + $historical.NineMonths26CashTax - $historical.NineMonths25CashTax)
$ttmPretax = [decimal]($historical.FY25Pretax + $historical.NineMonths26Pretax - $historical.NineMonths25Pretax)

function Get-AnchorRate($Values, [int]$Period) {
    $years = @(1,3,5,10)
    for ($index=1; $index -lt $years.Count; $index++) {
        if ($Period -le $years[$index]) {
            $previous = $index - 1
            $fraction = [decimal]($Period - $years[$previous]) / ($years[$index] - $years[$previous])
            $low = [decimal]$Values[$previous]
            return ($low + ([decimal]$Values[$index] - $low) * $fraction) / 100
        }
    }
    throw "Period outside interpolation: $Period"
}

function Get-CaseValue($Case, [decimal]$DiscountRate, [bool]$NoBorrowing=$false, $Frozen=$null) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $acquiredLayers = [System.Collections.Generic.List[decimal]]::new()
    $creative = $fy26Creative
    $business = $fy26Business
    $other = $fy26Other
    $growthBase = $fy26Rev
    $prior = $opening.Clone()
    $priorEquity = $openingEquity
    $pvCash = [decimal]0
    $denominator = [decimal]1
    $debtShare = $borrowingShare
    if ($NoBorrowing) { $debtShare = [decimal]0 }
    for ($year=1; $year -le 10; $year++) {
        $creative *= 1 + (Get-AnchorRate $Case.CreativeActivity $year) + (Get-AnchorRate $Case.CreativeYield $year)
        $business *= 1 + (Get-AnchorRate $Case.BusinessActivity $year) + (Get-AnchorRate $Case.BusinessYield $year)
        $other *= 1 + $otherGrowth[$year-1] / 100
        # Maintain a 52-week revenue base between growth steps. Statements are
        # on the valuation anniversary, with a first-year daily normalization.
        $dayFactor = [decimal]1
        if ($year -eq 1) { $dayFactor = $firstPeriodDays / $preferYearDays }
        $creativeSales = $creative * $dayFactor
        $businessSales = $business * $dayFactor
        $otherSales = $other * $dayFactor
        $revenue = $creativeSales + $businessSales + $otherSales
        $growth = $revenue / $growthBase - 1
        $gross = ($creativeSales + $businessSales) * (1 - (Get-AnchorRate $Case.SubscriptionCost $year)) + $otherSales * $otherGrossMargin / 100
        $rd = $revenue * (Get-AnchorRate $Case.Rd $year)
        $sales = $revenue * (Get-AnchorRate $Case.Sales $year)
        $admin = $revenue * (Get-AnchorRate $Case.Admin $year)
        $capex = $revenue * (Get-AnchorRate $Case.Capex $year)
        $ppeDep = $revenue * (Get-AnchorRate $Case.PpeDep $year)
        $nwc = $revenue * (Get-AnchorRate $Case.Nwc $year)
        $commissionAmort = $revenue * (Get-AnchorRate $Case.CommissionAmort $year)
        $commissionCash = $revenue * (Get-AnchorRate $Case.CommissionCash $year)
        $acquisitionCash = $revenue * (Get-AnchorRate $Case.Acquisitions $year)
        $newIntangibles = $acquisitionCash * $acquiredIntangibleShare / 100
        $acquiredLayers.Add($newIntangibles)
        $intangibleAmort = $legacyAmortization[$year-1]
        if ($year -eq 1) { $intangibleAmort *= $firstPeriodDays / $fiscal27Days }
        if ($year -eq 2) { $intangibleAmort += $legacyAmortization[0] * ($fiscal27Days - $firstPeriodDays) / $fiscal27Days }
        if ($year -le $newAcquiredLife) { $intangibleAmort += $topazIntangible / $newAcquiredLife }
        for ($vintage=0; $vintage -lt $acquiredLayers.Count; $vintage++) {
            $age = $year - $vintage - 1
            if ($age -gt $newAcquiredLife) { continue }
            $portion = [decimal]1
            if ($age -eq 0 -or $age -eq $newAcquiredLife) { $portion = [decimal]0.5 }
            $intangibleAmort += $portion * $acquiredLayers[$vintage] / $newAcquiredLife
        }
        if ($null -ne $Frozen -and $year -gt $preFadePeriod) {
            $admin = $gross - $rd - $sales - $Frozen.Ebit / $Frozen.Revenue * $revenue
            $capex = $Frozen.Capex / $Frozen.Revenue * $revenue
            $nwc = $Frozen.Nwc / $Frozen.Revenue * $revenue
            $ppeDep = $Frozen.PpeDep / $Frozen.Revenue * $revenue
            # Keep total D&A at the pre-fade ratio. Allocate the residual to
            # the combined amortizable assets without letting either run below zero.
            $amortPool = $Frozen.Da / $Frozen.Revenue * $revenue - $ppeDep
            $intangibleCap = $prior.Intangibles + $newIntangibles
            if ($intangibleAmort -gt $intangibleCap) { $intangibleAmort = $intangibleCap }
            $commissionAmort = $amortPool - $intangibleAmort
            $commissionCap = $prior.Commissions + $commissionCash
            if ($commissionAmort -gt $commissionCap) {
                $commissionAmort = $commissionCap
                $intangibleAmort = $amortPool - $commissionAmort
            }
        }
        $da = $ppeDep + $intangibleAmort + $commissionAmort
        $ebit = $gross - $rd - $sales - $admin
        $debtCost = Get-AnchorRate $Case.DebtCost $year
        $taxRate = Get-AnchorRate $Case.Tax $year
        $interest = $prior.Debt * $debtCost
        $tax = ($ebit - $interest) * $taxRate
        $ni = $ebit - $interest - $tax
        $workingInvestment = $nwc - $prior.Nwc
        $otherInvestment = $commissionCash + $acquisitionCash
        $netInvestment = $capex - $da + $workingInvestment + $otherInvestment
        $newDebt = $debtShare * $netInvestment
        $ownerCash = $ni - $netInvestment + $newDebt
        $denominator *= 1 + $DiscountRate
        $pvCash += $ownerCash / $denominator

        $currentAssets = $revenue * $currentAssetRatio
        $currentLiab = $currentAssets - $nwc
        $ppe = $prior.Ppe + $capex - $ppeDep
        $intangibles = $prior.Intangibles + $newIntangibles - $intangibleAmort
        $commissions = $prior.Commissions + $commissionCash - $commissionAmort
        $goodwill = $prior.Goodwill + $acquisitionCash - $newIntangibles
        $endDebt = $prior.Debt + $newDebt
        $endEquity = $priorEquity + $ni - $ownerCash
        $assets = $retainedCash + $currentAssets + $ppe + $intangibles + $commissions + $goodwill + $otherOpAssets
        $claims = $currentLiab + $otherOpLiab + $endDebt + $endEquity
        $balanceError = $assets - $claims
        if ($balanceError -gt [decimal]'0.000001' -or $balanceError -lt [decimal]'-0.000001' -or $ppe -lt 0 -or $intangibles -lt 0 -or $commissions -lt 0 -or $endDebt -lt 0) {
            throw "Invalid roll-forward for $($Case.Name), year $year : $balanceError."
        }
        $row = [pscustomobject]@{
            Year=$year; Creative=$creativeSales; Business=$businessSales; Other=$otherSales; Revenue=$revenue; Growth=$growth
            Gross=$gross; Rd=$rd; Sales=$sales; Admin=$admin; Ebit=$ebit; Margin=$ebit/$revenue
            OpeningDebt=$prior.Debt; Interest=$interest; Tax=$tax; NetIncome=$ni; TaxRate=$taxRate; DebtCost=$debtCost
            PpeDep=$ppeDep; AcquiredAmort=$intangibleAmort; CommissionAmort=$commissionAmort; Da=$da; Capex=$capex
            WorkingInvestment=$workingInvestment; CommissionCash=$commissionCash; Acquisitions=$acquisitionCash
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; NewDebt=$newDebt; OwnerCash=$ownerCash; Pv=$ownerCash/$denominator
            CurrentAssets=$currentAssets; CurrentLiab=$currentLiab; Nwc=$nwc; Ppe=$ppe; Intangibles=$intangibles
            Commissions=$commissions; Goodwill=$goodwill; Ic=$assets-$currentLiab-$otherOpLiab; Debt=$endDebt; Equity=$endEquity
            Assets=$assets; Claims=$claims; BalanceError=$balanceError
        }
        $rows.Add($row)
        $growthBase = $revenue
        $prior = @{ Nwc=$nwc; Ppe=$ppe; Intangibles=$intangibles; Commissions=$commissions; Goodwill=$goodwill; Debt=$endDebt }
        $priorEquity = $endEquity
    }
    $last = $rows[$rows.Count-1]
    $g = [decimal]$Case.G / 100
    $terminalReturn = $DiscountRate
    if ($null -ne $Case.Return) { $terminalReturn = [decimal]$Case.Return / 100 }
    if ($DiscountRate -le $g -or $terminalReturn -lt $DiscountRate) { throw 'Terminal rate spread is invalid.' }
    $terminalEbit = $last.Ebit * (1 + $g)
    $terminalNopat = $terminalEbit * (1 - $last.TaxRate)
    $terminalInterest = $last.Debt * $last.DebtCost
    $terminalNi = $terminalNopat - $terminalInterest * (1 - $last.TaxRate)
    $terminalInvestment = $g / $terminalReturn * $terminalNopat
    $terminalCapex = $last.Capex * (1 + $g)
    $terminalDa = $last.Da * (1 + $g)
    $terminalWorkingInvestment = $last.Nwc * $g
    $terminalOtherEconomicInvestment = $terminalInvestment - $terminalCapex + $terminalDa - $terminalWorkingInvestment
    $terminalDebt = $debtShare * $terminalInvestment
    $terminalOwnerCash = $terminalNi - $terminalInvestment + $terminalDebt
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    $pvTerminal = $terminalValue / $denominator
    $equityValue = $pvCash + $pvTerminal + $excess
    $floored = $equityValue
    if ($floored -lt 0) { $floored = [decimal]0 }
    return [pscustomobject]@{
        Rows=$rows; G=$g; R=$terminalReturn; ReinvestmentRate=$g/$terminalReturn
        TerminalRevenue=$last.Revenue*(1+$g); TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalNi=$terminalNi; TerminalInvestment=$terminalInvestment
        TerminalCapex=$terminalCapex; TerminalDa=$terminalDa; TerminalWorkingInvestment=$terminalWorkingInvestment
        TerminalOtherEconomicInvestment=$terminalOtherEconomicInvestment
        TerminalDebt=$terminalDebt; TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue
        PvCash=$pvCash; PvTerminal=$pvTerminal; Unfloored=$equityValue; Equity=$floored
        UnflooredPerShare=$equityValue/$shares; PerShare=$floored/$shares
    }
}

$recovery = [decimal]$distress.AvailableCash + $distress.FranchiseProceeds + [decimal]$reported.TradeReceivables*$distress.ReceivableRecovery/100 + [decimal]$reported.Ppe*$distress.PpeRecovery/100
$seniorClaims = [decimal]($reported.DebtPar + $reported.TradePayables + $reported.TaxPayables + $distress.ProcessCosts)
$unflooredDistress = ($recovery - $seniorClaims)/(1+$r)
$distressPerShare = [decimal]0
if ($unflooredDistress -gt 0) { $distressPerShare = $unflooredDistress / $shares }

function Show-Schedule($Rows, [string[]]$Columns) {
    $Columns -join '|'
    foreach ($row in $Rows) {
        $cells = foreach ($name in $Columns) {
            $number = $row.$name
            if ($name -eq 'Year') { $number }
            elseif ($name -in @('Growth','Margin')) { '{0:0.00}' -f (100*$number) }
            else { '{0:0.000}' -f ($number/1000) }
        }
        $cells -join '|'
    }
}
'CONST r={0}; L={1}; August capital={2}; August excess={3}; opening liquidity={4}; excess={5}; shares={6}' -f $r,$borrowingShare,$augCapital,$augExcess,$startLiquid,$excess,$shares
'Q4 EBIT={0}; NI={1}; D&A={2}; OCF={3}; FY26 Creative={4}; Business={5}; Other={6}; Total={7}' -f $q4Ebit,$q4NetIncome,$q4Da,$q4Cfo,$fy26Creative,$fy26Business,$fy26Other,$fy26Rev
'Q4 prior-year CFO={0}; implied current Q4 pretax={1:N2}; minimum cash days of trailing cash costs={2:N2}' -f $historical.PriorQ4CashFlow,($q4NetIncome/(1-[decimal]$q4.Tax/100)),($minimumCash*$firstPeriodDays/($reported.TtmRevenue-$reported.TtmEbit-$reported.TtmDa-$reported.TtmSbc))
'OPEN NWC={0}; PP&E={1}; acquired intangibles={2}; commissions={3}; goodwill={4}; other net={5}; invested capital={6}; debt={7}; op equity={8}; current assets={9}; current liabilities={10}' -f $opening.Nwc,$opening.Ppe,$opening.Intangibles,$opening.Commissions,$opening.Goodwill,$otherOpNet,$openingIc,$opening.Debt,$openingEquity,($currentAssetRatio*$fy26Rev),($currentAssetRatio*$fy26Rev-$opening.Nwc)
'HISTORICAL IC FY24={0}; FY25={1}; ROIC FY25={2}; cash tax rates FY25/TTM/9M26={3}/{4}/{5}' -f $fy24Ic,$fy25Ic,$fy25Roic,([decimal]$historical.FY25CashTax/$historical.FY25Pretax),($ttmCashTax/$ttmPretax),([decimal]$historical.NineMonths26CashTax/$historical.NineMonths26Pretax)
$weighted = $distress.Probability * $distressPerShare
$probabilityTotal = $distress.Probability
foreach ($entry in $cases.GetEnumerator()) {
    $case = $entry.Value
    $base = Get-CaseValue $case $r
    $down = Get-CaseValue $case ($r - [decimal]'.01')
    $up = Get-CaseValue $case ($r + [decimal]'.01')
    $noDebt = Get-CaseValue $case $r $true
    $freeze = Get-CaseValue $case $r $false $base.Rows[$preFadePeriod-1]
    $weighted += $case.Probability * $base.PerShare
    $probabilityTotal += $case.Probability
    ''
    'CASE {0} {1}' -f $entry.Key,$case.Name
    Show-Schedule $base.Rows @('Year','Creative','Business','Other','Revenue','Growth','Gross','Rd','Sales','Admin','Ebit','Margin','Interest','Tax','NetIncome')
    Show-Schedule $base.Rows @('Year','Da','Capex','WorkingInvestment','CommissionCash','Acquisitions','NetInvestment','NewDebt','OwnerCash','Pv')
    Show-Schedule $base.Rows @('Year','Nwc','Ppe','Intangibles','Commissions','Goodwill','Ic','Debt','Equity')
    'TERMINAL g={0}; R={1}; reinvest={2}; revenue={3:N2}; EBIT={4:N2}; NOPAT={5:N2}; Interest={6:N2}; NI={7:N2}; NetInv={8:N2}; NetBorrow={9:N2}; Cash={10:N2}; TV={11:N2}' -f $base.G,$base.R,$base.ReinvestmentRate,$base.TerminalRevenue,$base.TerminalEbit,$base.TerminalNopat,$base.TerminalInterest,$base.TerminalNi,$base.TerminalInvestment,$base.TerminalDebt,$base.TerminalOwnerCash,$base.TerminalValue
    'TERMINAL economics (included in net investment) capex={0:N2}; DA={1:N2}; net WC change={2:N2}; other economic investment={3:N2}' -f $base.TerminalCapex,$base.TerminalDa,$base.TerminalWorkingInvestment,$base.TerminalOtherEconomicInvestment
    'VALUE PV10={0:N2}; PVTerm={1:N2}; raw equity={2:N2}; raw ps={3:N4}; floored ps={4:N4}; lower r={5:N4}; higher r={6:N4}; no new debt={7:N4}; pre-fade={8:N4}' -f $base.PvCash,$base.PvTerminal,$base.Unfloored,$base.UnflooredPerShare,$base.PerShare,$down.PerShare,$up.PerShare,$noDebt.PerShare,$freeze.PerShare
    $preFade = $base.Rows[$preFadePeriod-1]
    'PREFADE op margin={0:P2}; capex={1:P2}; DA={2:P2}; net WC={3:P2}; FY27 53-week comparable revenue={4:N2}' -f $preFade.Margin,($preFade.Capex/$preFade.Revenue),($preFade.Da/$preFade.Revenue),($preFade.Nwc/$preFade.Revenue),($base.Rows[0].Revenue*$fiscal27Days/$firstPeriodDays)
}
if ($probabilityTotal -ne 1) { throw 'Outcome probability total differs from 1.' }
'E proceeds={0:N2}; claims={1:N2}; raw PV equity={2:N2}; raw PV/share={3:N4}; floored/share={4:N4}' -f $recovery,$seniorClaims,$unflooredDistress,($unflooredDistress/$shares),$distressPerShare
'PROBABILITY-WEIGHTED per share={0:N4}; sum of probabilities={1}' -f $weighted,$probabilityTotal
