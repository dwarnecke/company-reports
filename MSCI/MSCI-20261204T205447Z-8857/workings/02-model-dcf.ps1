param([ValidateSet('Full','Rank','Summary','Objects')][string]$Mode = 'Full', [switch]$Original)
$ErrorActionPreference = 'Stop'

# USD millions except AUM in USD billions, yields in basis points, shares in millions.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$shareCount = [decimal]71.7
$valuationDate = [datetime]'2026-12-04'
$cashBalance = [decimal]261
$restrictedCash = [decimal]3.6
$operatingCash = [decimal]250
$filedAssets = [decimal]5595.3
$filedLiabilities = [decimal]8611.7
$filedBookDebt = [decimal]6716.9
$filedPrincipal = [decimal]6760
$fy25InvestedCapital = [decimal]3547.8
$ltmOperatingIncome = [decimal]1910.167
$property = [decimal]99.1
$software = [decimal]178.5
$purchased = [decimal]720.6
$goodwill = [decimal]3047.8
$assetResidual = [decimal]341.2 # ROU assets, prepaid income tax and other noncurrent, incl. DTA
$leaseCurrent = [decimal]24.4 # 10-Q Note 8, included in other accrued liabilities
$liabilityResidual = [decimal]402.2 # current lease, long-term lease, tax payable, DTL, other long-term
$sepAr = [decimal]860.1
$sepOtherWcAssets = [decimal]87.0
$sepAccrued = [decimal]480.3 - $leaseCurrent
$sepDeferred = [decimal]1036.7
$q4NonRecurring = [decimal[]](18,4,2,1)
$q4Subs = [decimal[]](280.5,194,96,78)
$q4EtfAum = [decimal]2940
$q4EtfBps = [decimal]2.28
$q4NonEtf = [decimal]65
$q4Derivatives = [decimal]19
$fy26DecemberRunRate = [decimal[]](1137,809,394,322)
$fy26NineMoRevenue = [decimal[]](1539.9,570.4,277.5,222.0)
$fy26CashOpCostBySegment = [decimal[]](474.5,417.9,227.7,234.9) # sum equals adjusted cost guidance midpoint, includes SBC
$fy26Q4EbitdaExpenses = [decimal]343.2
$fy26Q4Da = [decimal]50.5
$fy26Q4Capex = [decimal]41.1
$fy26Q4PpeCapex = [decimal]12.1
$fy26Q4Interest = [decimal]74.6
$fy26Q4Cfo = [decimal]566.3
$earlyRepurchases = [decimal]75.2
$novemberDividend = [decimal]2.05
$baseArRate = [decimal]0.29
$prepaidRate = [decimal]0.025
$baseAccrualRate = [decimal]0.139
$baseDeferredRate = [decimal]0.369
$fy26EtfClosing = [decimal]3010
$cycle = [decimal[]](1,1,.85,.90,.95,1,1,1,1,.97)
$pricePath = [decimal[]](.060,.059,.057,.055,.052,.050,.048,.045,.042,.039)
$baseChurn = [decimal[]](.041,.057,.068,.087)
$baseUplift = [decimal[]](.030,.025,.020,.020)
$normalIncentives = [decimal[]](.11,.06,.035,.04)
$notes = @(
    @{Year=2029; Face=[decimal]1000; Coupon=[decimal]0.04000}
    @{Year=2030; Face=[decimal]900; Coupon=[decimal]0.03625}
    @{Year=2031; Face=[decimal]1000; Coupon=[decimal]0.03875}
    @{Year=2031; Face=[decimal]600; Coupon=[decimal]0.03625}
    @{Year=2033; Face=[decimal]700; Coupon=[decimal]0.03250}
    @{Year=2035; Face=[decimal]1250; Coupon=[decimal]0.05250}
    @{Year=2036; Face=[decimal]500; Coupon=[decimal]0.05150}
)
$cases = [ordered]@{
    A=@{Probability=[decimal]0.60; Id='A'; Name='Benchmark Compounding'; G5=5100; G10=7500
        Index=[decimal[]](.105,.105,.08,.09,.09,.085,.075,.068,.06,.053)
        Ana=[decimal[]](.080,.079,.058,.071,.070,.065,.062,.055,.05,.046)
        Sustain=[decimal[]](.055,.063,.045,.065,.066,.065,.06,.055,.05,.044)
        Private=[decimal[]](.085,.10,.09,.104,.101,.093,.086,.076,.069,.052)
        Flow=[decimal[]](.078,.078,.075,.079,.065,.065,.06,.05,.04,.028)
        Fee=[decimal[]](2.21,2.12,2.04,1.92,1.83,1.81,1.79,1.77,1.75,1.73)
        Switch=[decimal[]](1,1,1,1,1,1,1,1,1,1); NonEtfSwitch=[decimal[]](1,1,1,1,1,1,1,1,1,1)
        Mix=[decimal[]](0,0,0,0,0,0,0,0,0,0)
        Pressure=[decimal[]](.055,.045,.05,.035); TuckIn=[decimal]0.010; Soft=[decimal]0.034
        Lev=[decimal]3.25; Spread=[decimal]0.0145; Return=[decimal]0.16; Fade=6}
    B=@{Probability=[decimal]0.15; Id='B'; Name='Portfolio Standard'; G5=6000; G10=10100
        Index=[decimal[]](.111,.132,.125,.15,.14,.132,.116,.095,.075,.043)
        Ana=[decimal[]](.095,.125,.132,.155,.151,.14,.123,.101,.075,.043)
        Sustain=[decimal[]](.065,.092,.099,.114,.107,.10,.093,.089,.069,.043)
        Private=[decimal[]](.105,.145,.165,.184,.175,.155,.143,.125,.092,.047)
        Flow=[decimal[]](.085,.105,.101,.108,.108,.097,.092,.075,.056,.031)
        Fee=[decimal[]](2.22,2.13,2.05,1.94,1.88,1.86,1.85,1.83,1.82,1.80)
        Switch=[decimal[]](1,1,1,1,1,1,1,1,1,1); NonEtfSwitch=[decimal[]](1,1.015,1.04,1.08,1.13,1.20,1.23,1.265,1.29,1.30)
        Mix=[decimal[]](0,.010,.025,.042,.045,.036,.026,.018,.010,0)
        Pressure=[decimal[]](.025,.014,.015,.015); TuckIn=[decimal]0.026; Soft=[decimal]0.043
        Lev=[decimal]3.25; Spread=[decimal]0.0135; Return=[decimal]0.18; Fade=6}
    C=@{Probability=[decimal]0.15; Id='C'; Name='Benchmark Substitution'; G5=3900; G10=5000
        Index=[decimal[]](.088,.058,.025,.032,.047,.048,.046,.045,.042,.041)
        Ana=[decimal[]](.075,.065,.056,.067,.061,.054,.052,.049,.046,.044)
        Sustain=[decimal[]](.051,.057,.045,.058,.059,.057,.051,.049,.044,.040)
        Private=[decimal[]](.082,.080,.070,.080,.077,.073,.069,.064,.059,.045)
        Flow=[decimal[]](.060,.058,.048,.052,.050,.035,.029,.024,.020,.018)
        Fee=[decimal[]](2.17,1.98,1.72,1.56,1.49,1.43,1.39,1.35,1.32,1.30)
        Switch=[decimal[]](1,.95,.83,.75,.71,.695,.68,.665,.654,.65); NonEtfSwitch=[decimal[]](1,.95,.80,.70,.66,.65,.64,.63,.62,.62)
        Mix=[decimal[]](0,.010,.026,.036,.033,.025,.014,.008,.003,0)
        Pressure=[decimal[]](.23,.13,.12,.10); TuckIn=[decimal]0.004; Soft=[decimal]0.033
        Lev=[decimal]2.75; Spread=[decimal]0.0210; Return=[decimal]0; Fade=5}
    D=@{Probability=[decimal]0.08; Id='D'; Name='Workflow Unbundling'; G5=4500; G10=6000
        Index=[decimal[]](.099,.095,.070,.074,.077,.073,.070,.064,.058,.049)
        Ana=[decimal[]](.060,.005,-.036,-.020,.012,.027,.03,.031,.033,.033)
        Sustain=[decimal[]](.049,.026,.007,.009,.017,.025,.029,.030,.030,.031)
        Private=[decimal[]](.082,.061,.036,.044,.049,.046,.045,.044,.042,.041)
        Flow=[decimal[]](.073,.074,.073,.075,.065,.061,.054,.046,.037,.025)
        Fee=[decimal[]](2.20,2.11,2.02,1.89,1.81,1.78,1.75,1.73,1.71,1.69)
        Switch=[decimal[]](1,1,1,1,1,1,1,1,1,1); NonEtfSwitch=[decimal[]](1,.998,.994,.99,.986,.98,.975,.97,.967,.965)
        Mix=[decimal[]](0,.012,.020,.028,.031,.024,.015,.011,.005,0)
        Pressure=[decimal[]](.09,.18,.13,.11); TuckIn=[decimal]0.006; Soft=[decimal]0.035
        Lev=[decimal]3.0; Spread=[decimal]0.0175; Return=[decimal]0.15; Fade=5}
}
$defaultProbability = [decimal]0.02
$distressedProceeds = [decimal]5000
$distressedCosts = [decimal]250
$defaultYear = 4
$inputs = @{
    G=[decimal]0.035
    FlowDelta=[decimal]0
    SubscriptionDelta=[decimal]0
    EndFeeDelta=[decimal]0
    CostDelta=[decimal]0
    Tax=[decimal]0.195
    SoftDelta=[decimal]0
    DealFactor=[decimal]1
    WcDelta=[decimal]0
    FundingDelta=[decimal]0
    ReturnDelta=[decimal]0
    DebtSpreadDelta=[decimal]0
    CreditUse=[decimal]4
    Sweep=[decimal]1
    ShockScale=[decimal]1
    Contract=$false
    MarketDelta=[decimal]0
    SwitchSeverity=[decimal]1
}
# One-variable ranges are grounded in observed differences or limits, with evidence notes in the report.
$ranges = @(
    @{Key='G'; Low=[decimal]0.025; High=[decimal]0.040}
    @{Key='FlowDelta'; Low=[decimal]-0.030; High=[decimal]0.023}
    @{Key='SubscriptionDelta'; Low=[decimal]-0.028; High=[decimal]0.022}
    @{Key='EndFeeDelta'; Low=[decimal]-0.32; High=[decimal]0.35}
    @{Key='CostDelta'; Low=[decimal]-0.038; High=[decimal]0.055}
    @{Key='Tax'; Low=[decimal]0.18; High=[decimal]0.23}
    @{Key='SoftDelta'; Low=[decimal]-0.008; High=[decimal]0.012}
    @{Key='DealFactor'; Low=[decimal]0; High=[decimal]2.4}
    @{Key='WcDelta'; Low=[decimal]-0.045; High=[decimal]0.068}
    @{Key='FundingDelta'; Low=[decimal]-0.65; High=[decimal]0.25}
    @{Key='ReturnDelta'; Low=[decimal]-0.035; High=[decimal]0.055}
    @{Key='DebtSpreadDelta'; Low=[decimal]-0.0035; High=[decimal]0.012}
    @{Key='CreditUse'; Low=[decimal]0; High=[decimal]10}
    @{Key='Sweep'; Low=[decimal]0; High=[decimal]1}
    @{Key='ShockScale'; Low=[decimal]0.80; High=[decimal]1.52}
    @{Key='MarketDelta'; Low=[decimal]-0.018; High=[decimal]0.013}
    @{Key='SwitchSeverity'; Low=[decimal]0.75; High=[decimal]1.25}
)
# Any post-research revisions go here. Original inputs remain available to rerun the ranking.
$updates = @{SubscriptionDelta=[decimal]-0.003; Contract=$true}
$postContractEtf = [decimal[]](1,.980,.953,.930,.901,.875,.850,.825,.68,.65)
$postContractFee = [decimal[]](2.17,2.09,2.01,1.92,1.84,1.75,1.67,1.58,1.39,1.30)
$earlyFeeStep = [decimal[]](.06,.03,.01,0,0,0,0,0,0,0)

function Sum-Decimal($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

function Get-Opening($settings) {
    $q4Etf = $q4EtfAum * $q4EtfBps / 40
    $q4Revenue = [decimal[]]::new(4)
    for ($s=0; $s -lt 4; $s++) { $q4Revenue[$s] = $q4Subs[$s] + $q4NonRecurring[$s] }
    $q4Revenue[0] += $q4Etf + $q4NonEtf + $q4Derivatives
    $fy26 = [decimal[]]::new(4)
    for ($s=0; $s -lt 4; $s++) { $fy26[$s] = $fy26NineMoRevenue[$s] + $q4Revenue[$s] }
    $before = [decimal]65/92
    $after = [decimal]27/92
    $year = Sum-Decimal $fy26
    $estimatedCash = $cashBalance + ($fy26Q4Cfo - $fy26Q4Capex) * $before - $earlyRepurchases - [decimal]71.5 * $novemberDividend
    $available = [math]::Max([decimal]0, $estimatedCash - $restrictedCash - $operatingCash)
    $paydown = $settings.Sweep * $available
    $assetsOp = $operatingCash + $restrictedCash
    $liabs = $liabilityResidual
    $startAr = $sepAr + ($year * $baseArRate - $sepAr) * $before
    $startPrepaid = $sepOtherWcAssets + ($year * $prepaidRate - $sepOtherWcAssets) * $before
    $startAccrued = $sepAccrued + ($year * $baseAccrualRate - $sepAccrued) * $before
    $startDeferred = $sepDeferred + ($year * $baseDeferredRate - $sepDeferred) * $before
    $credits = $settings.CreditUse*3
    return [pscustomobject]@{
        Q4Revenue=$q4Revenue; Q4Etf=$q4Etf; Fy26=$fy26; Fy26Revenue=$year; After=$after
        GrossCash=$estimatedCash; Paydown=$paydown; Excess=$available-$paydown; Cash=$assetsOp; LiabOther=$liabs
        Ar=$startAr; Prepaid=$startPrepaid; Accrued=$startAccrued; Deferred=$startDeferred
        Debt=$filedPrincipal-$paydown
        Ppe=$property + ($fy26Q4PpeCapex-[decimal]6.5)*$before
        Software=$software + ($fy26Q4Capex-$fy26Q4PpeCapex-[decimal]24.0)*$before
        Intang=$purchased - [decimal]20*$before
        Goodwill=$goodwill; OtherOp=$assetResidual; Credits=$credits
    }
}

function Invoke-Case($case,$settings,[decimal]$r,[bool]$noNew,[bool]$holdRatios) {
    $start = Get-Opening $settings
    $cash = $start.Cash
    $opexBase = $fy26CashOpCostBySegment
    $lastWc = $start.Ar+$start.Prepaid-$start.Accrued-$start.Deferred
    $debt=$start.Debt
    $ppe=$start.Ppe
    $soft=$start.Software
    $intang=$start.Intang
    $good=$start.Goodwill
    $creditRemaining=$start.Credits
    $otherA=$start.OtherOp
    $lastTotal=$start.Fy26Revenue
    $fixedExpenseIndex=[decimal]1
    $nonEtfTrend=[decimal]260
    $derivativeUnits=[decimal]1
    $derivativeRate=[decimal]76
    $trendAum=$fy26EtfClosing
    $lastAum=$fy26EtfClosing
    $lastSub=[decimal[]]($fy26DecemberRunRate.Clone())
    $netPaths=@($case.Index,$case.Ana,$case.Sustain,$case.Private)
    $rows=[System.Collections.Generic.List[object]]::new()
    $growthFactor=[decimal]1
    $pv=[decimal]0
    $prob=$case.Probability
    if ($settings.Contract) {
        if ($case.Id -eq 'A') { $prob += [decimal]0.05 }
        if ($case.Id -eq 'C') { $prob -= [decimal]0.05 }
    }
    $liabilityOther=$start.LiabOther
    $equity=$cash+$lastWc+$ppe+$soft+$intang+$good+$otherA-$liabilityOther-$debt
    $refiRate=$treasury+$case.Spread+$settings.DebtSpreadDelta
    $lev=$case.Lev+$settings.FundingDelta
    for ($j=0; $j -lt 10; $j++) {
        $year=2027+$j
        $yr=$j+1
        $phase=[decimal]$yr/10
        $new=$reprice=$cancels=[decimal]0
        $rev=[decimal[]]::new(4)
        $recognized=[decimal[]]::new(4)
        $cycleFactor=1-(1-$cycle[$j])*$settings.ShockScale
        $marketGrowth=$pricePath[$j]+$settings.MarketDelta*(1-[decimal]0.55*$phase)
        $organicFlow=$case.Flow[$j]+$settings.FlowDelta*(1-[decimal]0.55*$phase)
        $switchFactor=$case.Switch[$j]
        $fee=$case.Fee[$j]+$settings.EndFeeDelta*$phase
        if ($settings.Contract -and $case.Id -eq 'C') {
            $switchFactor=$postContractEtf[$j]
            $fee=$postContractFee[$j]+$settings.EndFeeDelta*$phase
        }
        if ($settings.Contract) { $fee-=$earlyFeeStep[$j] }
        $switchFactor=1-(1-$switchFactor)*$settings.SwitchSeverity
        $nonEtfSwitch=1-(1-$case.NonEtfSwitch[$j])*$settings.SwitchSeverity
        $aumGrowth=$marketGrowth+$organicFlow
        $trendAum *= 1+$aumGrowth
        $closeAum=$trendAum*$switchFactor
        $avgAum=($lastAum+$closeAum)/2*$cycleFactor
        $lastAum=$closeAum
        $etf=$avgAum*$fee/10
        $nonEtfTrend *= 1+$marketGrowth+$case.Flow[$j]*[decimal]0.45+$settings.FlowDelta*[decimal]0.45-[decimal]0.016
        $nonEtf=$nonEtfTrend*$nonEtfSwitch*(1-(1-$cycleFactor)*[decimal]0.65)
        $derivativeUnits *= 1+[decimal]0.047+$case.Flow[$j]*[decimal]0.43+$settings.FlowDelta*[decimal]0.30-[decimal]0.019*$phase
        $derivativeRate *= 1+[decimal]0.005
        $derivs=$derivativeUnits*$derivativeRate*$nonEtfSwitch*(1+(1-$cycleFactor)*[decimal]0.50)
        for ($s=0; $s -lt 4; $s++) {
            $net=$netPaths[$s][$j]+$settings.SubscriptionDelta*(1-[decimal]0.55*$phase)
            $churn=$baseChurn[$s]
            $uplift=$baseUplift[$s]
            if ($case.Id -eq 'C' -and $s -eq 0) { $churn += [decimal]0.035 * (1-$switchFactor); $uplift *= [decimal]0.75 }
            if ($case.Id -eq 'D' -and $s -gt 0) { $churn += [decimal]0.025; $uplift *= [decimal]0.65 }
            $gross=$lastSub[$s]*($net+$churn-$uplift)
            $new += $gross*[decimal]0.45
            $reprice += $gross*[decimal]0.55+$lastSub[$s]*$uplift
            $cancels += $lastSub[$s]*$churn
            $recognized[$s]=$lastSub[$s]*(1+$net/2)
            $lastSub[$s]*=1+$net
            $rev[$s]=$recognized[$s] + $q4NonRecurring[$s]*4*(1+[decimal]0.030*$yr)
        }
        $rev[0]+=$etf+$nonEtf+$derivs
        $total=Sum-Decimal $rev
        $fiscalTotal=$total
        $fiscalRevenue=[decimal[]]($rev.Clone())
        $futureShare=[decimal]1
        if ($j -eq 0) {
            $futureShare=[decimal]338/365
            for ($s=0; $s -lt 4; $s++) {
                $rev[$s]=$rev[$s]*$futureShare+$start.Q4Revenue[$s]*$start.After
                $recognized[$s]=$recognized[$s]*$futureShare+$q4Subs[$s]*$start.After
            }
            $etf=$etf*$futureShare+$start.Q4Etf*$start.After
            $nonEtf=$nonEtf*$futureShare+$q4NonEtf*$start.After
            $derivs=$derivs*$futureShare+$q4Derivatives*$start.After
            $total=Sum-Decimal $rev
        }

        # Inputs are anchored to 2026 adjusted segment expenses. SBC is inside operating expense.
        $fixedExpenseIndex *= [decimal]1.033
        $labor=$tech=$service=$sbc=[decimal]0
        for ($s=0; $s -lt 4; $s++) {
            $scale=$fiscalRevenue[$s]/$start.Fy26[$s]
            if ($s -eq 0) { $scale *= 1+(1-$cycleFactor)*$normalIncentives[$s] }
            $p=1+$case.Pressure[$s]*$phase+$case.Mix[$j]+$settings.CostDelta*$phase
            $labor += $opexBase[$s]*[decimal]0.55*([decimal]0.28*$fixedExpenseIndex+[decimal]0.72*$scale)*$p
            $tech += $opexBase[$s]*[decimal]0.23*([decimal]0.15*$fixedExpenseIndex+[decimal]0.85*$scale)*($p+[decimal]0.018*$phase)
            $service += $opexBase[$s]*[decimal]0.12*([decimal]0.49*$fixedExpenseIndex+[decimal]0.51*$scale)*$p
            $sbc += $opexBase[$s]*[decimal]0.10*([decimal]0.20*$fixedExpenseIndex+[decimal]0.80*$scale)*$p
        }
        if ($j -eq 0) {
            $raw=$labor+$tech+$service+$sbc
            $blended=$raw*$futureShare+$fy26Q4EbitdaExpenses*$start.After
            $labor *= $blended/$raw
            $tech *= $blended/$raw
            $service *= $blended/$raw
            $sbc *= $blended/$raw
        }
        $capPpe=$fiscalTotal*([decimal]0.0116-[decimal]0.0016*$phase)
        $capSoft=$fiscalTotal*($case.Soft+$settings.SoftDelta+[decimal]0.003*$case.Mix[$j])
        $deal=$total*$case.TuckIn*$settings.DealFactor
        $useCredit=[math]::Min($creditRemaining,$settings.CreditUse)
        $creditRemaining-=$useCredit
        $daPpe=$ppe*[decimal]0.23+$capPpe*[decimal]0.10
        $daSoft=$soft*[decimal]0.37+$capSoft*[decimal]0.12
        $daInt=$intang*[decimal]0.105+$deal*[decimal]0.025
        if ($j -eq 0) {
            $capPpe=$capPpe*$futureShare+$fy26Q4PpeCapex*$start.After
            $capSoft=$capSoft*$futureShare+($fy26Q4Capex-$fy26Q4PpeCapex)*$start.After
            $daPpe=$daPpe*$futureShare+[decimal]6.5*$start.After
            $daSoft=$daSoft*$futureShare+[decimal]24.0*$start.After
            $daInt=$daInt*$futureShare+[decimal]20.0*$start.After
        }
        $da=$daPpe+$daSoft+$daInt
        $ar=$total*($baseArRate+($settings.WcDelta+[decimal]0.010*($case.Pressure[0]-[decimal]0.055))*$phase)
        $prepaid=$total*$prepaidRate
        $accrued=$total*$baseAccrualRate
        $deferred=$total*($baseDeferredRate-[decimal]0.047*$case.Pressure[1]*$phase)
        $wc=$ar+$prepaid-$accrued-$deferred
        $ebitda=$total-$labor-$tech-$service-$sbc
        if ($holdRatios -and $yr -gt $case.Fade) {
            $anchor=$rows[$case.Fade-1]
            $multiple=$total/$anchor.Revenue
            $capPpe=$anchor.CapPpe*$multiple
            $capSoft=$anchor.CapSoft*$multiple
            $daPpe=$anchor.DaPpe*$multiple
            $daSoft=$anchor.DaSoft*$multiple
            $daInt=$anchor.DaInt*$multiple
            $da=$daPpe+$daSoft+$daInt
            $ar=$anchor.Ar*$multiple
            $prepaid=$anchor.Prepaid*$multiple
            $accrued=$anchor.Accrued*$multiple
            $deferred=$anchor.Deferred*$multiple
            $wc=$ar+$prepaid-$accrued-$deferred
            $labor=$anchor.Labor*$multiple
            $tech=$anchor.Tech*$multiple
            $service=$anchor.Service*$multiple
            $sbc=$anchor.Sbc*$multiple
            $ebitda=$total-$labor-$tech-$service-$sbc
        }
        $deltaWc=$wc-$lastWc
        $otherInvestment=$deal-$useCredit
        $netInvestment=$capPpe+$capSoft-$da+$deltaWc+$otherInvestment
        $ebit=$ebitda-$da
        $original=[decimal]0
        $coupon=[decimal]0
        $floor=[decimal]0
        foreach ($note in $notes) {
            if ($note.Year -ge $year) { $original+=$note.Face; $coupon+=$note.Face*$note.Coupon }
            if ($note.Year -gt $year) { $floor+=$note.Face }
        }
        $otherDebt=$debt-$original
        $rate=$refiRate
        if ($year -le 2029) { $rate=[decimal]0.053+$settings.DebtSpreadDelta }
        $interest=$coupon+$otherDebt*$rate+$debt*[decimal]0.0008
        if ($j -eq 0) { $interest=$interest*$futureShare+$fy26Q4Interest*$start.After }
        $taxRate=[decimal]0.1875+($settings.Tax-[decimal]0.1875)*[math]::Min(1,[decimal]$j/4)
        $pretax=$ebit-$interest
        $tax=[math]::Max([decimal]0,$pretax*$taxRate)
        $ni=$pretax-$tax
        # Use marginal capacity where it binds. Limits use normalized EBITDA during a temporary market drawdown.
        $underlyingEbitda=$ebitda+($etf+$nonEtf)*(1-$cycleFactor)*[decimal]0.70
        $creditCap=[math]::Max($floor,$lev*$underlyingEbitda)
        $newDebt=[math]::Max($floor,[math]::Min($creditCap,$debt+$script:L*$netInvestment))
        if ($noNew) { $newDebt=$debt }
        $borrowing=$newDebt-$debt
        $owner=$ni-$netInvestment+$borrowing
        $growthFactor*=1+$r
        $pv+=$owner/$growthFactor
        $ppe+=$capPpe-$daPpe
        $soft+=$capSoft-$daSoft
        $intang+=$deal*[decimal]0.43-$daInt
        $good+=$deal*[decimal]0.57
        $otherA-=$useCredit
        $assets=$cash+$ar+$prepaid+$ppe+$soft+$intang+$good+$otherA
        $liabilities=$accrued+$deferred+$liabilityOther+$newDebt
        $equity+=$ni-$owner
        if ([math]::Abs($assets-$liabilities-$equity) -gt [decimal]0.000001) {
            throw "Balance sheet failed $($case.Id) period $yr."
        }
        $rows.Add([pscustomobject]@{
            ID=$case.Id; P=$yr; Year=$year; Revenue=$total; Growth=$total/$lastTotal-1; Index=$rev[0]
            Analytics=$rev[1]; Sustainability=$rev[2]; Private=$rev[3]; Etf=$etf; Aum=$avgAum; Fee=$fee; NonEtf=$nonEtf; Derivatives=$derivs
            Subs=(Sum-Decimal $recognized); New=$new; Expansion=$reprice; Cancels=$cancels
            Labor=$labor; Tech=$tech; Service=$service; Sbc=$sbc; Ebitda=$ebitda; Ebit=$ebit; Margin=$ebit/$total
            Da=$da; DaPpe=$daPpe; DaSoft=$daSoft; DaInt=$daInt; Interest=$interest; Tax=$tax; NI=$ni
            CapPpe=$capPpe; CapSoft=$capSoft; Capex=$capPpe+$capSoft; WCInv=$deltaWc; Deal=$deal; Credit=$useCredit
            NetInv=$netInvestment; Borrow=$borrowing; Owner=$owner; PV=$owner/$growthFactor; Ar=$ar; Prepaid=$prepaid
            Accrued=$accrued; Deferred=$deferred; WC=$wc; Cash=$cash; Ppe=$ppe; SoftAsset=$soft; Intang=$intang; Goodwill=$good
            Other=$otherA; OtherLiab=$liabilityOther; Assets=$assets; Liab=$liabilities; Debt=$newDebt; Equity=$equity
        })
        $lastWc=$wc
        $debt=$newDebt
        $lastTotal=$total
    }
    $last=$rows[9]
    $termRev=$last.Revenue*(1+$settings.G)
    $termEbit=$last.Margin*$termRev
    $termNopat=$termEbit*(1-$settings.Tax)
    $termR=$r
    if ($case.Return -gt 0) { $termR=$case.Return+$settings.ReturnDelta }
    $reinvest=$settings.G/$termR
    $termInvest=$reinvest*$termNopat
    $termInterest=$debt*($refiRate+[decimal]0.0008)
    $termNI=($termEbit-$termInterest)*(1-$settings.Tax)
    # L times net investment subject to refinancing policy and debt growing no faster than earnings.
    $termBorrow=[math]::Min($script:L*$termInvest,$debt*$settings.G)
    if ($noNew) { $termBorrow=0 }
    $termOwner=$termNI-$termInvest+$termBorrow
    $termVal=$termOwner/($r-$settings.G)
    $termPV=$termVal/$growthFactor
    $unfloored=($pv+$termPV+$start.Excess)/$shareCount
    return [pscustomobject]@{
        ID=$case.Id; Name=$case.Name; Probability=$prob; Open=$start; Rows=$rows; PV=$pv; TermRev=$termRev
        TermEbit=$termEbit; Nopat=$termNopat; R=$termR; Rate=$r; g=$settings.G; Reinvest=$reinvest; TermNI=$termNI
        TermInvest=$termInvest; TermBorrow=$termBorrow; TermOwner=$termOwner; TermVal=$termVal; TermPV=$termPV
        Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored); Last=$last
    }
}

function Invoke-Port($settings,[decimal]$r,[bool]$noNew=$false,[bool]$hold=$false) {
    $paths=@(foreach ($case in $cases.Values) { Invoke-Case $case $settings $r $noNew $hold })
    $distressedDebt=$paths[0].Open.Debt
    $waterfall=$distressedProceeds+$operatingCash-$distressedCosts-$distressedDebt
    $df=[decimal]1
    for ($year=0; $year -lt $defaultYear; $year++) { $df*=1+$r }
    $defaultUnfloored=$waterfall/$df/$shareCount
    $defaultRecovery=[math]::Max([decimal]0,$defaultUnfloored)
    $value=$defaultProbability*$defaultRecovery
    foreach ($path in $paths) { $value+=$path.Value*$path.Probability }
    if ((Sum-Decimal $paths.Probability)+$defaultProbability -ne 1) { throw 'Final probabilities do not sum to 1.' }
    return [pscustomobject]@{Paths=$paths; Weighted=$value; DefaultUnfloored=$defaultUnfloored; DefaultValue=$defaultRecovery; DefaultShortfall=$waterfall}
}

$discountRate=$treasury+$erp
$L=$filedBookDebt/($filedAssets-($filedLiabilities-$filedBookDebt))
$sepCapital=$filedAssets-$filedLiabilities+$filedBookDebt
$known=[decimal]100 / ([decimal]1.10*[decimal]1.10)
if ([math]::Abs($known-[decimal]82.64462809917) -gt [decimal]0.000000001) { throw 'Discount check failed.' }
if (([decimal]1.1 * [decimal]1.1) -ne [decimal]1.21) { throw 'Decimal calculation check failed.' }
if ((Sum-Decimal @($cases.Values.Probability))+$defaultProbability -ne 1) { throw 'Probability sum failed.' }
$active=$inputs.Clone()
if (-not $Original) { foreach ($key in $updates.Keys) { $active[$key]=$updates[$key] } }

if ($Mode -eq 'Rank') {
    $rank=@(foreach ($check in $ranges) {
        $lower=$inputs.Clone()
        $upper=$inputs.Clone()
        $key=$check.Key
        $lower[$key]=$check.Low
        $upper[$key]=$check.High
        $lowVal=(Invoke-Port $lower $discountRate).Weighted
        $highVal=(Invoke-Port $upper $discountRate).Weighted
        [pscustomobject]@{Key=$key; Low=$check.Low; High=$check.High; LowValue=$lowVal; HighValue=$highVal; Span=[math]::Abs($lowVal-$highVal)}
    })
    $rank | Sort-Object Span -Descending | Format-Table -AutoSize
    exit
}
$base=Invoke-Port $active $discountRate
if ($Mode -eq 'Objects') { return $base }
$minus=Invoke-Port $active ($discountRate-[decimal]0.01)
$plus=Invoke-Port $active ($discountRate+[decimal]0.01)
$none=Invoke-Port $active $discountRate $true
$frozen=Invoke-Port $active $discountRate $false $true
'Rate {0:P2}, L {1:P4}, excess {2:F1}, normalized trailing ROIC {3:P2}, weighted {4:F2}' -f $discountRate,$L,$base.Paths[0].Open.Excess,($ltmOperatingIncome*(1-$active.Tax)/(($sepCapital+$fy25InvestedCapital)/2)),$base.Weighted
$start=$base.Paths[0].Open
'Opening FY26 {0:F1}; Q4 {1:F1}; unswept cash {2:F1}; opening debt {3:F1}; swept {4:F1}' -f $start.Fy26Revenue,(Sum-Decimal $start.Q4Revenue),$start.GrossCash,$start.Debt,$start.Paydown
'ID | PV explicit | PV final | R | reinvest % | TermRev | TermEBIT | TermNI | TermInvest | TermBorrow | TermOwner | TV | Base | r-100 | r+100 | no debt | pre-fade'
for ($k=0; $k -lt 4; $k++) {
    $p=$base.Paths[$k]
    '{0} | {1:F1} | {2:F1} | {3:P2} | {4:P2} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} | {12:F2} | {13:F2} | {14:F2} | {15:F2} | {16:F2}' -f $p.ID,$p.PV,$p.TermPV,$p.R,$p.Reinvest,$p.TermRev,$p.TermEbit,$p.TermNI,$p.TermInvest,$p.TermBorrow,$p.TermOwner,$p.TermVal,$p.Unfloored,$minus.Paths[$k].Value,$plus.Paths[$k].Value,$none.Paths[$k].Value,$frozen.Paths[$k].Value
}
'E | 0 | 0 | -- | -- | -- | -- | -- | -- | -- | -- | -- | {0:F2} | {1:F2} | {2:F2} | {3:F2} | {4:F2}' -f $base.DefaultUnfloored,$minus.DefaultValue,$plus.DefaultValue,$none.DefaultValue,$frozen.DefaultValue
'Weighted | {0:F2} | {1:F2} | {2:F2} | {3:F2} | {4:F2}' -f $base.Weighted,$minus.Weighted,$plus.Weighted,$none.Weighted,$frozen.Weighted
if ($Mode -eq 'Full') {
    $base.Paths.Rows | Format-Table ID,P,Index,Analytics,Sustainability,Private,Revenue,Margin,Ebit,NI,Da,Capex,WCInv,Deal,Borrow,Owner -AutoSize
}







