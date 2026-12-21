param([switch]$ExportSchedules, [switch]$Rank, [switch]$BeforeEvidence, [string]$Change, [decimal]$Value)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-Midpoint([decimal]$a,[decimal]$b) { ($a+$b)/[decimal]2 }

function Get-Drivers($case, [int]$period) {
    $drivers = @{}
    $anchorYears = $case.Anchors.Keys | Sort-Object
    foreach ($key in $commonStart.Keys) {
        $points = [ordered]@{'1'=[decimal]$commonStart[$key]}
        foreach ($anchor in $anchorYears) {
            if ($case.Anchors[$anchor].ContainsKey($key)) {
                $points[[string]$anchor] = [decimal]$case.Anchors[$anchor][$key]
            }
        }
        $prior = 1
        $rate = $points['1']
        foreach ($point in $points.Keys) {
            $year = [int]$point
            if ($year -gt $period) {
                $rate += ($points[$point] - $rate) * [decimal]($period-$prior) / [decimal]($year-$prior)
                break
            }
            $rate = $points[$point]
            $prior = $year
        }
        $drivers[$key] = $rate
    }
    $drivers
}

function Get-OperatingCapital($state) {
    $state.Loans + $state.Liquidity + $state.SPV + $state.Fixed + $state.Goodwill + $state.WCAssets - $state.CoreWCLiabilities - $state.LegalLiability - $state.Deposits - $state.AssetFunding
}

function Get-OpeningState([decimal]$L) {
    $fraction = [decimal]($valuationDate-[datetime]'2026-09-30').Days / [decimal]92
    $state = $q3.Clone()
    foreach ($key in $q4Change.Keys) {
        $state[$key] += $fraction * $q4Change[$key]
    }
    $state.Debt += $L * ((Get-OperatingCapital $state) - $q3IC)
    $state
}

function Get-TerminalValue($last, [decimal]$rate, [decimal]$g, [decimal]$R, [decimal]$L) {
    $nextOperating = $last.OperatingIncome * ([decimal]1+$g)
    $nextInterest = $last.Debt * $financeRate
    $nextTaxes = [math]::Max(($nextOperating-$nextInterest) * $last.TaxRate, $last.Revenue * ([decimal]1+$g) * $last.TaxFloor)
    $nextNetIncome = $nextOperating - $nextInterest - $nextTaxes - $annualNciCoupon
    $nopat = $nextOperating * ([decimal]1-$last.TaxRate)
    $netInvestment = $g/$R * $nopat
    $netBorrowing = $L*$netInvestment
    $fcfe = $nextNetIncome - $netInvestment + $netBorrowing
    [pscustomobject]@{
        Year=$last.Year+1; Revenue=$last.Revenue*([decimal]1+$g); OperatingIncome=$nextOperating
        CorporateInterest=$nextInterest; Tax=$nextTaxes; NCI=$annualNciCoupon; CommonIncome=$nextNetIncome
        NOPAT=$nopat; Investment=$netInvestment; Borrowing=$netBorrowing; FCFE=$fcfe
        TV=$fcfe/($rate-$g); PV=($fcfe/($rate-$g))/$last.DiscountFactor; R=$R; ReinvestShare=$g/$R
        ImpliedCapitalGrowth=$netInvestment/$last.InvestedCapital
    }
}

function Get-RecoveryValue([decimal]$rate,[decimal]$shareCount,[hashtable]$overrides) {
    $realized = [decimal]0
    foreach ($key in @('Loans','Liquidity','SPV','Fixed','Goodwill','WCAssets')) {
        $recoveryRate = [decimal]$recovery[$key]
        if ($key -eq 'Loans' -and $overrides.ContainsKey('RecoveryHaircut')) { $recoveryRate = $overrides.RecoveryHaircut }
        $realized += $q3[$key] * $recoveryRate
    }
    $prior = $q3.Deposits + $q3.AssetFunding + $q3.CoreWCLiabilities + $q3.LegalLiability + $q3.Debt + $nci
    $residual = $realized - $prior - [decimal]$recovery.WindDown
    $factor = [decimal]1
    for ($period=1; $period -le $resolutionPeriod; $period++) { $factor *= [decimal]1+$rate }
    [pscustomobject]@{
        ID='E'; Name=$cases.E.Name; Probability=$cases.E.Probability
        Realization=$realized; PriorClaims=$prior; WindDown=[decimal]$recovery.WindDown
        Residual=$residual; PVPeriods=$residual/$factor; PVTerminal=[decimal]0
        Unfloored=$residual/$factor/$shareCount; PerShare=[math]::Max([decimal]0,$residual/$factor/$shareCount)
    }
}

function Get-Path([string]$id,[decimal]$rate,[bool]$noDebt,[bool]$freeze,[hashtable]$overrides) {
    $case = $cases[$id]
    $shareCount = $shares
    $g = $growth
    if ($overrides.ContainsKey('ShareCount')) { $shareCount = $overrides.ShareCount }
    if ($overrides.ContainsKey('MatureGrowth')) { $g = $overrides.MatureGrowth }
    if ($id -eq 'E') { return Get-RecoveryValue $rate $shareCount $overrides }

    $start = Get-OpeningState $debtShare
    $opening = $start
    $R = $rate
    if ($case.Return -gt 0) {
        $R = $case.Return
        if ($overrides.ContainsKey('ReturnMoat')) { $R += $overrides.ReturnMoat }
        if ($R -lt $rate) { $R = $rate }
    }
    $L = $debtShare
    if ($noDebt) { $L = [decimal]0 }
    $taxShield = $taxShieldOpening
    $discount = [decimal]1
    $pv = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $oldRevenue = [decimal]4120
    $fixedRatios = $null

    for ($period=1; $period -le $case.End; $period++) {
        $d = $case.DriverBase[$period-1].Clone()
        $volume = $case.Volume[$period-1]
        if ($overrides.ContainsKey("Scale$id")) {
            $scalePhase = [math]::Min([decimal]1, [decimal]($period-1)/[decimal]9)
            $volume *= 1 + ($overrides["Scale$id"]-1)*$scalePhase
        }
        $fullVolume = $volume*$d.FullShare
        $termVolume = $volume*$d.TermShare
        $laterVolume = $volume-$fullVolume-$termVolume
        $phaseYears = 5
        if ($id -eq 'B') { $phaseYears = 9 }
        $phase = [math]::Min([decimal]1,[decimal]($period-1)/[decimal]$phaseYears)
        if ($overrides.ContainsKey('CheckoutYield')) { $d.LaterRate += $overrides.CheckoutYield*$phase }
        if ($overrides.ContainsKey('DepositPrice')) { $d.DepositRate += ($overrides.DepositPrice-[decimal]'.028')*$phase }
        if ($overrides.ContainsKey('CardYield')) { $d.Interchange += $overrides.CardYield*$phase }
        if ($overrides.ContainsKey('TermLossIncrease') -and $id -in @('A','B')) {
            $d.TermLoss += $overrides.TermLossIncrease*$phase
        }
        if ($overrides.ContainsKey('CreditQuality')) {
            $d.LaterLoss *= 1+($overrides.CreditQuality-1)*$phase
            $d.TermLoss *= 1+($overrides.CreditQuality-1)*$phase
        }
        if ($overrides.ContainsKey('LiquidityIncome')) { $d.LiquidityYield += ($overrides.LiquidityIncome-[decimal]'.018')*$phase }
        if ($overrides.ContainsKey('Subscriptions')) { $d.Subscribers *= 1+($overrides.Subscriptions-1)*$phase }
        if ($overrides.ContainsKey('TaxRate')) { $d.Tax += $overrides.TaxRate*$phase }
        if ($overrides.ContainsKey('CapitalBuffer')) { $d.CET1 += $overrides.CapitalBuffer*$phase }
        if ($overrides.ContainsKey('MaintCapex')) { $d.Capex += $overrides.MaintCapex*$phase }
        if ($overrides.ContainsKey('SaleExecution')) { $d.LoanExecution += ($overrides.SaleExecution-[decimal]'.0036')*$phase }
        if ($overrides.ContainsKey('ServiceFee')) { $d.FeeRate *= 1+($overrides.ServiceFee-1)*$phase }
        if ($period -eq $stressPeriod) {
            $d.LaterLoss += $stressLaterLoss
            $d.TermLoss += $stressTermLoss
            $d.DepositRate += $stressDepositRate
        }
        if ($freeze -and $period -gt $case.Fade) {
            $d.DA=$fixedRatios.DA
            $d.Capex=$fixedRatios.Capex
            $d.WcRate=$fixedRatios.WcRate
        }

        $termHeld = $termVolume*$d.TermHold*$d.TermLife
        $laterHeld = $laterVolume*$d.LaterHold*$d.LaterLife
        $loansEnd = $termHeld+$laterHeld
        $liquidityEnd = $loansEnd*$d.LiquidityRatio
        $spvEnd = $loansEnd*$d.SpvRatio
        $assetFundingEnd = $loansEnd*[decimal]'.086'
        $wcEnd = $volume*$d.WcRate
        $wcAssetsEnd = $volume*$d.WcAssetRate
        $wcLiabsEnd = $wcAssetsEnd-$wcEnd
        $full = $fullVolume*((1-$d.CardInsideFull)*$d.FullMerchant+$d.CardInsideFull*$d.Interchange)
        $later = $laterVolume*$d.LaterRate
        $termInterest = (Get-Midpoint ($opening.Loans*[decimal]'.34') $termHeld)*$d.TermApr
        if ($period -gt 1) { $termInterest = (Get-Midpoint $priorTermHeld $termHeld)*$d.TermApr }
        $termSold = $termVolume*(1-$d.TermHold)*$d.SoldYield
        $termMerchant = $termVolume*$d.TermMerchant
        if ($overrides.ContainsKey('TermEconomics')) { $termMerchant += $termVolume*$overrides.TermEconomics*$phase }
        $term = $termInterest+$termSold+$termMerchant
        $ads = $volume*$d.AdsRate
        $fees = $volume*$d.FeeRate
        $subs = $d.Subscribers*$d.SubscriptionArpu
        $liquidityIncome = (Get-Midpoint $opening.Liquidity $liquidityEnd)*$d.LiquidityYield
        $fyRevenue = $full+$later+$term+$ads+$fees+$subs+$liquidityIncome
        $capex = $fyRevenue*$d.Capex
        $DA = [math]::Min($fyRevenue*$d.DA,($opening.Fixed+$capex/[decimal]2)*[decimal]'.26')
        if ($freeze -and $period -gt $case.Fade) { $DA=$fyRevenue*$d.DA }
        $processing = $fullVolume*$d.ProcessingFull+$laterVolume*$d.ProcessingLater+$termVolume*$d.ProcessingTerm+$volume*$d.CardShare*$d.CardExtra
        if ($overrides.ContainsKey('ProcessingRate')) { $processing += $volume*$overrides.ProcessingRate*$phase }
        $credit = $laterVolume*$d.LaterHold*$d.LaterLoss+$termVolume*$d.TermHold*$d.TermLoss+$volume*$d.Fraud
        $tech = $fyRevenue*$d.Tech
        $marketing = $fyRevenue*$d.Marketing
        $service = $fyRevenue*$d.Service
        $admin = $fyRevenue*$d.Admin
        if ($overrides.ContainsKey('OperatingLeverage')) { $admin += $fyRevenue*$overrides.OperatingLeverage*$phase }
        $sbc = $fyRevenue*$d.SBC

        $fracQ4 = [decimal]0
        $fracFY = [decimal]1
        if ($period -eq 1) {
            $stubDays = [decimal]([datetime]'2026-12-31'-$valuationDate).Days
            $fracQ4 = $stubDays/[decimal]92
            $fracFY = [decimal]($valuationDate.AddYears(1)-[datetime]'2026-12-31').Days/[decimal]365
            $DA = $DA*$fracFY+$q4.DA*$fracQ4
            $capex = $capex*$fracFY+$q4.Capex*$fracQ4
        }
        $fixedEnd = $opening.Fixed+$capex-$DA
        if ($fixedEnd -le 0) { throw "Nonpositive net fixed balance in $id P$period" }
        $assets = $loansEnd+$liquidityEnd+$spvEnd+$fixedEnd+$opening.Goodwill+$wcAssetsEnd
        $rwa = $loansEnd*$riskWeightLoans+$fyRevenue*$riskWeightRevenue
        $regCommon = [math]::Max($rwa*$d.CET1,$assets*[decimal]'.057'-$nci)
        $capitalTarget = ($regCommon+$opening.Goodwill+$fixedEnd*$bookAdjustmentFraction+$nci)/(1-$debtShare)
        $depositsEnd = $assets-$assetFundingEnd-$wcLiabsEnd-$capitalTarget
        if ($depositsEnd -le 0) { throw "Nonpositive deposits in $id P$period" }
        $funding = (Get-Midpoint $opening.Deposits $depositsEnd)*$d.DepositRate
        $funding += (Get-Midpoint $opening.AssetFunding $assetFundingEnd)*$d.AssetFundingRate
        $funding += $volume*$d.FundingOther+($laterVolume*(1-$d.LaterHold)+$termVolume*(1-$d.TermHold))*$d.LoanExecution

        if ($period -eq 1) {
            $fullVolume=$fullVolume*$fracFY+$q4.FullGmv*$fracQ4
            $laterVolume=$laterVolume*$fracFY+$q4.LaterGmv*$fracQ4
            $termVolume=$termVolume*$fracFY+$q4.TermGmv*$fracQ4
            $full=$full*$fracFY+$q4.Full*$fracQ4
            $later=$later*$fracFY+$q4.Later*$fracQ4
            $termInterest=$termInterest*$fracFY+$q4.TermInterest*$fracQ4
            $termSold=$termSold*$fracFY+$q4.TermSold*$fracQ4
            $termMerchant=$termMerchant*$fracFY+$q4.TermMerchant*$fracQ4
            $term=$termInterest+$termSold+$termMerchant
            $ads=$ads*$fracFY+$q4.Ads*$fracQ4
            $fees=$fees*$fracFY+$q4.Fees*$fracQ4
            $subs=$subs*$fracFY+$q4.Subs*$fracQ4
            $liquidityIncome=$liquidityIncome*$fracFY+$q4.InterestLiquidity*$fracQ4
            $processing=$processing*$fracFY+$q4.Processing*$fracQ4
            $credit=$credit*$fracFY+$q4.Credit*$fracQ4
            $funding=$funding*$fracFY+$q4.Funding*$fracQ4
            # Q4 funding guidance already includes corporate interest. Move it
            # from transaction funding to the separate opening-debt line.
            $funding-=$opening.Debt*$financeRate*$fracQ4/[decimal]4
            $tech=$tech*$fracFY+$q4.Tech*$fracQ4
            $marketing=$marketing*$fracFY+$q4.Marketing*$fracQ4
            $service=$service*$fracFY+$q4.Service*$fracQ4
            $admin=$admin*$fracFY+$q4.Admin*$fracQ4
            $sbc=$sbc*$fracFY+$q4.SBC*$fracQ4
        }
        $revenue=$full+$later+$term+$ads+$fees+$subs+$liquidityIncome
        $tmd=$revenue-$processing-$credit-$funding
        $operating=$tmd-$tech-$marketing-$service-$admin-$sbc-$DA
        if ($freeze -and $period -gt $case.Fade) {
            $difference=$operating-$fixedRatios.Margin*$revenue
            $admin+=$difference
            $operating-=$difference
        }
        $interest=$opening.Debt*$financeRate
        $payout=$annualNciCoupon
        if ($period -eq 1) {
            $interest=$interest*($fracFY+$fracQ4/[decimal]4)
            $payout=$annualNciCoupon*$fracFY+$q4.Payout*$fracQ4
        }
        $pretax=$operating-$interest
        $taxMinimum=$d.TaxFloor*$revenue
        if ($period -eq 1) { $taxMinimum=$d.TaxFloor*$fyRevenue*$fracFY+$q4.Tax*$fracQ4 }
        $taxBefore=[math]::Max($taxMinimum,$pretax*$d.Tax)
        $shieldUsed=[math]::Min($taxShield,[math]::Max([decimal]0,($taxBefore-$taxMinimum)*[decimal]'.38'))
        $taxShield-=$shieldUsed
        $tax=$taxBefore-$shieldUsed
        $net=$pretax-$tax-$payout

        $end = @{
            Loans=$loansEnd; Liquidity=$liquidityEnd; SPV=$spvEnd; Fixed=$fixedEnd
            Goodwill=$opening.Goodwill; WCAssets=$wcAssetsEnd; CoreWCLiabilities=$wcLiabsEnd
            LegalLiability=[decimal]0; Deposits=$depositsEnd; AssetFunding=$assetFundingEnd; Debt=[decimal]0
        }
        $oldWC=$opening.WCAssets-$opening.CoreWCLiabilities-$opening.LegalLiability
        $wcInvestment=$wcEnd-$oldWC
        $investment=(Get-OperatingCapital $end)-(Get-OperatingCapital $opening)
        $otherInvestment=$investment-($capex-$DA)-$wcInvestment
        $borrowing=[math]::Max(-$opening.Debt,$investment*$L)
        $end.Debt=$opening.Debt+$borrowing
        $owner=$net+$DA-$capex-$wcInvestment-$otherInvestment+$borrowing
        $discount*=1+$rate
        $pv+=$owner/$discount
        $common=$capitalTarget-$end.Debt-$nci
        $beginCommon=(Get-OperatingCapital $opening)-$opening.Debt-$nci
        $liabs=$depositsEnd+$assetFundingEnd+$wcLiabsEnd+$end.Debt
        $balanceError=$assets-$liabs-$nci-$common
        if ([math]::Abs($balanceError) -gt [decimal]'.0000001' -or [math]::Abs($common-$beginCommon-$net+$owner) -gt [decimal]'.0000001') {
            throw "Statement or equity-roll imbalance in $id P$period"
        }
        if ($period -eq $case.Fade) {
            $fixedRatios=@{ DA=$DA/$revenue; Capex=$capex/$revenue; WcRate=$d.WcRate; Margin=$operating/$revenue }
        }
        $rows.Add([pscustomobject]@{
            ID=$id; Period=$period; Year=$valuationDate.Year+$period; Date=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            GMV=$fullVolume+$laterVolume+$termVolume; FullGMV=$fullVolume; LaterGMV=$laterVolume; TermGMV=$termVolume
            FullRevenue=$full; LaterRevenue=$later; TermRevenue=$term
            TermInterest=$termInterest; TermSaleAndService=$termSold; TermMerchant=$termMerchant
            Ads=$ads; ConsumerFees=$fees; Subscription=$subs; LiquidityIncome=$liquidityIncome
            Revenue=$revenue; Growth=$revenue/$oldRevenue-1; Processing=$processing; Credit=$credit; Funding=$funding; TMD=$tmd
            Tech=$tech; Marketing=$marketing; Service=$service; Admin=$admin; SBC=$sbc; DA=$DA; Capex=$capex
            OperatingIncome=$operating; Margin=$operating/$revenue; CorporateInterest=$interest; Pretax=$pretax
            Tax=$tax; ShieldUsed=$shieldUsed; NCI=$payout; CommonIncome=$net; TaxRate=$d.Tax; TaxFloor=$d.TaxFloor
            WorkingCapital=$wcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$investment
            NetBorrowing=$borrowing; FCFE=$owner; DiscountFactor=$discount; PV=$owner/$discount
            Loans=$loansEnd; Liquidity=$liquidityEnd; SPV=$spvEnd; Fixed=$fixedEnd; Goodwill=$opening.Goodwill
            WorkingAssets=$wcAssetsEnd; Assets=$assets; Deposits=$depositsEnd
            AssetFunding=$assetFundingEnd; OperatingWorkingLiabs=$wcLiabsEnd; Debt=$end.Debt
            NCIEquity=$nci; CommonEquity=$common; BalanceError=$balanceError; InvestedCapital=$capitalTarget
            RWA=$rwa; CET1Amount=$regCommon; CET1=$regCommon/$rwa
        })
        $opening=$end
        $priorTermHeld=$termHeld
        $oldRevenue=$revenue
    }
    $last=$rows[$rows.Count-1]
    $terminal=Get-TerminalValue $last $rate $g $R $L
    $raw=($pv+$terminal.PV+$excessAssets)/$shareCount
    [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Schedule=$rows; Terminal=$terminal
        PVPeriods=$pv; PVTerminal=$terminal.PV; Unfloored=$raw; PerShare=[math]::Max([decimal]0,$raw)
        Opening=$start; Ending=$last; PreFade=$rows[$case.Fade-1]
    }
}

function Get-Portfolio([decimal]$rate,[bool]$noDebt,[bool]$freeze,[hashtable]$overrides) {
    $results=[System.Collections.Generic.List[object]]::new()
    $weighted=[decimal]0
    $sumProbability=[decimal]0
    foreach ($id in $cases.Keys) {
        $result=Get-Path $id $rate $noDebt $freeze $overrides
        $results.Add($result)
        $weighted+=$result.Probability*$result.PerShare
        $sumProbability+=$result.Probability
    }
    if ($sumProbability -ne [decimal]1) { throw 'Probability total is not 1.' }
    [pscustomobject]@{ Outcomes=$results; Weighted=$weighted }
}

$adjustments=@{}
if (-not $BeforeEvidence) {
    # Changes supported by new credit, interchange and deposit evidence.
    $adjustments.TermLossIncrease=[decimal]'.0015'
    $adjustments.CardYield=[decimal]'-.0045'
    $adjustments.DepositPrice=[decimal]'.0265'
}
if ($Change) { $adjustments[$Change]=$Value }
foreach ($id in $cases.Keys) {
    if ($id -eq 'E') { continue }
    $case=$cases[$id]
    $case.DriverBase=@(for ($period=1; $period -le $case.End; $period++) { Get-Drivers $case $period })
}
$portfolio=Get-Portfolio $discountRate $false $false $adjustments
$portfolio.Outcomes | Select-Object ID,Name,Probability,PVPeriods,PVTerminal,Unfloored,PerShare | Format-Table -AutoSize
"Discount rate $discountRate | L $debtShare | denominator $shares | weighted $($portfolio.Weighted)"
foreach ($outcome in $portfolio.Outcomes) {
    if ($outcome.ID -eq 'E') { continue }
    $year5=$outcome.Schedule[4]
    $year10=$outcome.Schedule[9]
    $end=$outcome.Ending
    "Case $($outcome.ID) | year 5 rev $([decimal]::Round($year5.Revenue,1)) | year 10 rev $([decimal]::Round($year10.Revenue,1)) | end margin $([decimal]::Round(100*$end.Margin,2))% | end growth $([decimal]::Round(100*$end.Growth,2))% | terminal FCFE $([decimal]::Round($outcome.Terminal.FCFE,2))"
}

if ($Rank) {
    $ranking=foreach ($test in $tests) {
        $lowArgs=$adjustments.Clone()
        $highArgs=$adjustments.Clone()
        $lowArgs[$test.Key]=[decimal]$test.Low
        $highArgs[$test.Key]=[decimal]$test.High
        $lowRisk=Get-Portfolio $discountRate $false $false $lowArgs
        $highRisk=Get-Portfolio $discountRate $false $false $highArgs
        [pscustomobject]@{
            Key=$test.Key; Low=$test.Low; High=$test.High; LowValue=$lowRisk.Weighted; HighValue=$highRisk.Weighted
            Spread=[math]::Abs($highRisk.Weighted-$lowRisk.Weighted); Rule=$test.Rule
        }
    }
    $ranking | Sort-Object Spread -Descending | Format-Table Key,Low,High,LowValue,HighValue,Spread -AutoSize
    if ($ExportSchedules) {
        $testFile='02-model-assumption-tests.csv'
        if ($BeforeEvidence) { $testFile='02-model-assumption-tests-before-evidence.csv' }
        $ranking | Sort-Object Spread -Descending | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot $testFile)
    }
}

if ($ExportSchedules) {
    $ratesMinus=Get-Portfolio ($discountRate-[decimal]'.01') $false $false $adjustments
    $ratesPlus=Get-Portfolio ($discountRate+[decimal]'.01') $false $false $adjustments
    $noDebt=Get-Portfolio $discountRate $true $false $adjustments
    $constant=Get-Portfolio $discountRate $false $true $adjustments
    $suffix=''
    if ($BeforeEvidence) { $suffix='-before-evidence' }
    $summary=for ($index=0; $index -lt $portfolio.Outcomes.Count; $index++) {
        $outcome=$portfolio.Outcomes[$index]
        if ($outcome.ID -ne 'E' -and -not $BeforeEvidence) {
            $outcome.Schedule | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-schedule-$($outcome.ID).csv")
            $outcome.Terminal | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-terminal-$($outcome.ID).csv")
        } elseif ($outcome.ID -eq 'E' -and -not $BeforeEvidence) {
            $outcome | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '02-model-recovery-E.csv')
        }
        [pscustomobject]@{
            ID=$outcome.ID; Name=$outcome.Name; Probability=$outcome.Probability
            PVPeriods=$outcome.PVPeriods; PVTerminal=$outcome.PVTerminal; Unfloored=$outcome.Unfloored; PerShare=$outcome.PerShare
            Minus100bp=$ratesMinus.Outcomes[$index].PerShare; Plus100bp=$ratesPlus.Outcomes[$index].PerShare
            WithoutBorrowing=$noDebt.Outcomes[$index].PerShare; PreFadeRatios=$constant.Outcomes[$index].PerShare
        }
    }
    $summary | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-valuation$suffix.csv")
    $summary | Format-Table ID,PerShare,Minus100bp,Plus100bp,WithoutBorrowing,PreFadeRatios -AutoSize
    "Weighted checks | minus100 $($ratesMinus.Weighted) | plus100 $($ratesPlus.Weighted) | no borrowing $($noDebt.Weighted) | pre-fade $($constant.Weighted)"
}
