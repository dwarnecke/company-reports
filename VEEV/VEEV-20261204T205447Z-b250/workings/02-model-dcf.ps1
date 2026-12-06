param([switch]$Schedules, [switch]$Screen, [switch]$WriteTables)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-DiscountDivisor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($year = 1; $year -le $period; $year++) { $factor *= [decimal]1+$rate }
    return $factor
}

$knownRate = [decimal]0.10
$knownDivisor = Get-DiscountDivisor -rate $knownRate -period 2
if ($knownDivisor -ne [decimal]1.21) { throw "Decimal discount test failed: $knownDivisor" }
if (([decimal]121 / $knownDivisor) -ne 100) { throw 'Known PV test failed' }
if ($commercialAIShare -le 0 -or $aiDirectCost -le 0 -or $commissionAssetRate -le 0) {
    throw 'Positive input check for AI mix, agent delivery and deferred commissions'
}

function Get-Sum($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

function Get-Setting($overrides, [string]$key, [decimal]$base) {
    if ($overrides.ContainsKey($key)) { return [decimal]$overrides[$key] }
    return $base
}

function Get-Phase($phases, [int]$period) {
    $selected = $phases[0]
    foreach ($phase in $phases) {
        if ([int]$phase[0] -le $period) { $selected = $phase }
    }
    return ,$selected
}

function Get-CostRatios($phases, [int]$period) {
    $left = @(1) + $openingCosts
    foreach ($right in $phases) {
        if ($period -le [int]$right[0]) {
            $fraction = ([decimal]$period-[decimal]$left[0])/([decimal]$right[0]-[decimal]$left[0])
            return ,([decimal[]]@(for ($i = 1; $i -lt $right.Count; $i++) {
                [decimal]$left[$i] + $fraction*([decimal]$right[$i]-[decimal]$left[$i])
            }))
        }
        $left = $right
    }
    throw 'Missing cost phase'
}

function Get-Opening([decimal]$minimumCash, [decimal]$cashAdjustment) {
    $tradeOct = $grossCurrentOperatingAssetsOct-$tradeLiabilitiesOct-$deferredRevenueOct
    $q4GAAPEbit = $nonGaapOpQ4-$q4Sbc-$q4Amort
    $q4NetIncome = ($q4GAAPEbit+$q4InterestAndOther)*([decimal]1-$taxRate)
    $tradeIncrease = ($q4NetIncome+$q4Sbc+$q4DA-$q4Cfo)*$elapsedWeight
    $marketAssets = $cashSecuritiesOct+($q4Cfo-$q4Capex)*$elapsedWeight+$cashAdjustment
    $capital = $minimumCash+$tradeOct+$tradeIncrease+$fixedOct+($q4Capex-$q4DA+$q4Amort)*$elapsedWeight+
        $commissionsOct+$goodwillOct+$intangiblesOct-$q4Amort*$elapsedWeight+$legacyLeaseNet+$openingOtherNet
    [pscustomobject]@{
        Capital=$capital
        Trade=$tradeOct+$tradeIncrease
        Fixed=$fixedOct+($q4Capex-$q4DA+$q4Amort)*$elapsedWeight
        Intangibles=$intangiblesOct-$q4Amort*$elapsedWeight
        Excess=$marketAssets-$minimumCash-$foreignCashReserve
        MarketAssets=$marketAssets
    }
}

function Get-PeriodOne {
    $q4Sub = [decimal[]]@(for ($i = 0; $i -lt 7; $i++) {
        $group = 0
        $fy27Group = [decimal]1414
        if ($i -ge 3) { $group=1; $fy27Group=[decimal]1683 }
        $fy27Subscription[$i]*($fy27Group-$fy27SubNine[$group])/$fy27Group
    })
    $q4Services = [decimal[]]@(for ($i = 0; $i -lt 2; $i++) {
        ($services27-(Get-Sum $servicesNine))*$servicesNine[$i]/(Get-Sum $servicesNine)
    })
    $subscriptions = [decimal[]]@(for ($i = 0; $i -lt 7; $i++) {
        $fy28Pool = $fy27Subscription[$i]*([decimal]1+$fy28Volume[$i])*([decimal]1+$fy28Yield[$i])
        $fy28BeforeCutoff = $fy28Pool*([decimal]1-$afterDateWeight*$q4Sub[$i]/$fy27Subscription[$i])
        $afterDateWeight*$q4Sub[$i]+$fy28BeforeCutoff
    })
    $services = [decimal[]]@(for ($i = 0; $i -lt 2; $i++) {
        $fy28Pool = ($servicesNine[$i]+$q4Services[$i])*([decimal]1+$services28ProjectGrowth[$i])*([decimal]1+$services28Price)
        $afterDateWeight*$q4Services[$i]+$fy28Pool*([decimal]1-$afterDateWeight*$q4Services[$i]/($servicesNine[$i]+$q4Services[$i]))
    })
    [pscustomobject]@{ Subscription=$subscriptions; Services=$services; Q4Sub=$q4Sub; Q4Services=$q4Services }
}

function Invoke-Outcome([string]$id, [decimal]$discount, $overrides, [bool]$noBorrow, [bool]$holdRatios) {
    $case = $caseInputs[$id]
    if ($id -eq 'E') {
        $claims = Get-Setting $overrides 'InsolvencyClaims' $case.Claims
        $residual = $case.CashAtEvent+$case.AssetRecoveries-$claims
        $raw = $residual/(Get-DiscountDivisor $discount $case.End)/$shares
        return [pscustomobject]@{ Id=$id; Prob=$case.Prob; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Residual=$residual; End=$case.End }
    }
    $terminalGrowth = Get-Setting $overrides 'TerminalGrowth' $g
    if ($terminalGrowth -ge $discount) { throw 'Terminal growth must be below discount rate' }
    $tax = Get-Setting $overrides 'Tax' $taxRate
    $minimum = Get-Setting $overrides 'CashFloor' $operatingCashFloor
    $cashAdjustment = Get-Setting $overrides 'RecentCash' 0
    $opening = Get-Opening $minimum $cashAdjustment
    $openingCapital = $opening.Capital
    $debtFraction = $fundingShare
    if ($noBorrow) { $debtFraction=[decimal]0 }
    $debt = $debtOct
    $investedEquity = $openingCapital-$debt
    $oldCapital = $openingCapital
    $oldTrade = $opening.Trade
    $oldCash = $minimum
    $fixed = $opening.Fixed
    $intangibles = $opening.Intangibles
    $commissions = $commissionsOct
    $rows = @()
    $p1 = Get-PeriodOne
    $previousRevenue = $fiscal27Revenue
    $previousSubscription = $p1.Subscription
    $previousService = $p1.Services
    $commercial = [decimal]0
    $development = [decimal]0
    $pvFlows = [decimal]0
    $discountDivisor = [decimal]1
    $peakRatios = $null
    for ($period=1; $period -le $case.End; $period++) {
        $ran = Get-CostRatios $case.Costs $period
        if ($period -eq $case.Fade) { $peakRatios = $ran }
        if ($holdRatios -and $period -gt $case.Fade) { $ran=$peakRatios }
        $build = [math]::Min(([decimal]$period-1)/9,[decimal]1)
        $subscription = $p1.Subscription
        $service = $p1.Services
        if ($period -gt 1) {
            $volume = Get-Phase $case.Volume $period
            $subscription = [decimal[]]@(for ($i=0; $i -lt 7; $i++) {
                $previousSubscription[$i]*(1+[decimal]$volume[$i+1])*(1+[decimal]$case.Price[$i])
            })
            $service = [decimal[]]@(for ($group=0; $group -lt 2; $group++) {
                $first=0; $last=2
                if ($group -eq 1) { $first=3; $last=6 }
                $volumeWeighted = [decimal]0
                for ($i=$first; $i -le $last; $i++) { $volumeWeighted += $previousSubscription[$i]*[decimal]$volume[$i+1] }
                $deploymentGrowth = $volumeWeighted/(Get-Sum $previousSubscription[$first..$last])
                $previousService[$group]*([decimal]1+$deploymentGrowth*[decimal]$case.ServiceVolumeFactor[$group])*([decimal]1+$case.ServicePrice)
            })
        }
        $previousSubscription = $subscription.Clone()
        $previousService = $service.Clone()
        $subscription[0] *= [decimal]1+$build*((Get-Setting $overrides 'CRMSeats' 1)-1)
        for ($i=1; $i -le 2; $i++) { $subscription[$i] *= [decimal]1+$build*((Get-Setting $overrides 'ContentDataUsage' 1)-1) }
        for ($i=3; $i -lt 7; $i++) { $subscription[$i] *= [decimal]1+$build*((Get-Setting $overrides 'RDQDeployments' 1)-1) }
        $service[0] *= [decimal]1+$build*((Get-Setting $overrides 'CRMSeats' 1)-1)*[decimal]0.45
        $service[1] *= [decimal]1+$build*((Get-Setting $overrides 'RDQDeployments' 1)-1)*[decimal]0.65
        $ai = [decimal]$case.AI[$period-1]*(Get-Setting $overrides 'AIRevenue' 1)
        $commercialSub = Get-Sum $subscription[0..2]
        $developmentSub = Get-Sum $subscription[3..6]
        $commercial = $commercialSub+$service[0]+$ai*$commercialAIShare
        $development = $developmentSub+$service[1]+$ai*([decimal]1-$commercialAIShare)
        $revenue = $commercial+$development

        $deliveryAdj=(Get-Setting $overrides 'SubscriptionDelivery' 0)*$build
        $comCost=$commercialSub*($ran[0]+$deliveryAdj)
        $devCost=$developmentSub*($ran[1]+$deliveryAdj)
        $serviceCost=(Get-Sum $service)*($ran[2]+(Get-Setting $overrides 'ServiceEffort' 0)*$build)
        $engineering=$revenue*($ran[3]+(Get-Setting $overrides 'Engineering' 0)*$build)
        $selling=$revenue*($ran[4]+(Get-Setting $overrides 'SellingOverhead' 0)*$build)
        if ($id -in @('A','C') -and $period -le $dedicatedSalesTeamOverlay.Count) {
            $selling+=$revenue*$dedicatedSalesTeamOverlay[$period-1]
        }
        $ga=$revenue*$ran[5]
        $sbc=$revenue*($ran[6]+(Get-Setting $overrides 'SBC' 0)*$build)
        $aiCost=$ai*(Get-Setting $overrides 'AIDelivery' $aiDirectCost)

        $capex=$revenue*($ran[7]+(Get-Setting $overrides 'GrossCapex' 0)*$build)
        $ordinaryRate=[decimal]$ran[8]-[decimal]0.002
        $ordinaryRate+=(Get-Setting $overrides 'OrdinaryDA' 0)*$build
        $amort=[math]::Min($intangibles,$fixedAnnualPurchasedAmort)
        $ordinaryDA=[math]::Min($fixed+$capex,$revenue*$ordinaryRate)
        if ($holdRatios -and $period -gt $case.Fade) {
            $peak=$rows[$case.Fade-1]
            $capex=$revenue*$peak.Capex/$peak.Revenue
            $ordinaryDA=$revenue*$peak.DA/$peak.Revenue-$amort
            if ($ordinaryDA -gt ($fixed+$capex)) { throw "Frozen D&A exhausts fixed assets in $id P$period" }
        }
        $da=$ordinaryDA+$amort
        if ($period -eq 1) {
            # Quarter 4 cost guidance anchors the stub. The difference in operating
            # costs is applied to engineering and transition effort in this quarter.
            $stubSubscription = Get-Sum $p1.Q4Sub
            $stubCom = Get-Sum $p1.Q4Sub[0..2]
            $stubDev = Get-Sum $p1.Q4Sub[3..6]
            $stubSimplifiedEbit = $q4Revenue-$stubCom*$ran[0]-$stubDev*$ran[1]-
                (Get-Sum $p1.Q4Services)*$ran[2]-$q4Revenue*($ran[3]+$ran[4]+$ran[5]+$ran[6]+$ordinaryRate)-
                $fixedAnnualPurchasedAmort*$q4HistoricalWeight
            $engineering+=($stubSimplifiedEbit-($nonGaapOpQ4-$q4Sbc-$q4Amort))*$afterDateWeight
        }
        $ebit=$revenue-$comCost-$devCost-$serviceCost-$engineering-$selling-$ga-$sbc-$aiCost-$da
        if ($holdRatios -and $period -gt $case.Fade) {
            $heldEbit=$revenue*$peak.Margin
            $engineering+=$ebit-$heldEbit
            $ebit=$heldEbit
        }
        $interest=$debt*$debtCoupon
        $stateTaxBenefit=[decimal]0
        if ($period -le $earlyStateTaxBenefit.Count) { $stateTaxBenefit=$earlyStateTaxBenefit[$period-1] }
        $nopat=$ebit*([decimal]1-$tax)+$stateTaxBenefit
        $ni=($ebit-$interest)*([decimal]1-$tax)+$stateTaxBenefit

        $newCash=$revenue*$minimum/$fiscal27Revenue
        $tradeRatio=$ran[9]+(Get-Setting $overrides 'TradeNwc' 0)*$build
        $newTrade=$revenue*$tradeRatio
        $wc=$newCash+$newTrade-$oldCash-$oldTrade
        $otherReinvestment=$revenue*$commissionAssetRate-$commissions
        $commissions+=$otherReinvestment
        $fixed+=$capex-$ordinaryDA
        $intangibles-=$amort
        $netInvestment=$capex-$da+$wc+$otherReinvestment
        $borrow=$debtFraction*$netInvestment
        $debt+=$borrow
        $owner=$ni-$netInvestment+$borrow
        $investedEquity+=$ni-$owner
        $netOperatingCapital=$newCash+$newTrade+$fixed+$intangibles+$commissions+$goodwillOct+$legacyLeaseNet+$openingOtherNet
        if ([math]::Abs($netOperatingCapital-$debt-$investedEquity) -gt [decimal]0.00001) {
            throw "Unbalanced $id P$period capital=$netOperatingCapital debt=$debt equity=$investedEquity open=$openingCapital investment=$netInvestment"
        }
        if ([math]::Abs($netOperatingCapital-$oldCapital-$netInvestment) -gt [decimal]0.00001) { throw "Broken investment bridge $id P$period" }
        # Present an operating balance sheet on a gross basis. Total gross trade
        # assets and trade payables are display estimates; net is the model driver.
        $tradeAssets=$revenue*[decimal]0.165
        $tradeTradePayables=$revenue*[decimal]0.039
        $deferredRevenue=$tradeAssets-$tradeTradePayables-$newTrade
        $grossAssets=$newCash+$tradeAssets+$fixed+$intangibles+$commissions+$goodwillOct+$rouOct+$otherAssetsOct
        $operatingLiabilities=$tradeTradePayables+$deferredRevenue+$leasesOct+$otherLiabilitiesOct
        if ([math]::Abs($grossAssets-$operatingLiabilities-$debt-$investedEquity) -gt [decimal]0.00001) { throw "Unbalanced gross BS $id P$period" }
        $discountDivisor*=[decimal]1+$discount
        $pv=$owner/$discountDivisor
        $pvFlows+=$pv
        $rows+=[pscustomobject]@{
            P=$period; CRM=$subscription[0]; Content=$subscription[1]; Data=$subscription[2]
            ClinOps=$subscription[3]; ClinData=$subscription[4]; RegSafety=$subscription[5]; Quality=$subscription[6]
            ComSvc=$service[0]; DevSvc=$service[1]; AI=$ai; Commercial=$commercial; Development=$development
            Revenue=$revenue; Growth=$revenue/$previousRevenue-1; CommercialDelivery=$comCost
            DevelopmentDelivery=$devCost; ServiceDelivery=$serviceCost; AIDelivery=$aiCost
            Engineering=$engineering; Sales=$selling; GA=$ga; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Taxes=($ebit-$interest)*$tax-$stateTaxBenefit; NI=$ni; NOPAT=$nopat; DA=$da; Capex=$capex; WC=$wc
            Other=$otherReinvestment; NetInvestment=$netInvestment; Borrow=$borrow; Owner=$owner; PV=$pv
            Cash=$newCash; TradeAssets=$tradeAssets; TradeLiabilities=$tradeTradePayables; DeferredRevenue=$deferredRevenue
            Fixed=$fixed; Intangibles=$intangibles; Commissions=$commissions; Trade=$newTrade
            Assets=$grossAssets; OpLiabilities=$operatingLiabilities; Capital=$netOperatingCapital; Debt=$debt; Equity=$investedEquity
        }
        $oldCash=$newCash
        $oldTrade=$newTrade
        $oldCapital=$netOperatingCapital
        $previousRevenue=$revenue
    }
    $last=$rows[-1]
    $terminalNopat=$last.NOPAT*([decimal]1+$terminalGrowth)
    $terminalNI=$terminalNopat-$debt*$debtCoupon*([decimal]1-$tax)
    $returnOnCapital=$discount
    if ($case.R -gt 0) {
        $returnOnCapital=$case.R
        if ($overrides.ContainsKey('TerminalROIC')) {
            $returnOnCapital=[decimal]$overrides.TerminalROIC+($case.R-[decimal]0.16)
        }
    }
    $terminalInvest=$terminalGrowth/$returnOnCapital*$terminalNopat
    $terminalBorrow=$debtFraction*$terminalInvest
    $terminalOwner=$terminalNI-$terminalInvest+$terminalBorrow
    $termValue=$terminalOwner/($discount-$terminalGrowth)
    $pvTerminal=$termValue/$discountDivisor
    $raw=($pvFlows+$pvTerminal+$opening.Excess)/$shares
    [pscustomobject]@{
        Id=$id; Prob=$case.Prob; End=$case.End; LateGrowth=$last.Growth; Opening=$opening
        Discount=$discount; Growth=$terminalGrowth; R=$returnOnCapital; ReinvestRate=$terminalGrowth/$returnOnCapital
        Rows=$rows; P5=$rows[4].Revenue; P10=$rows[9].Revenue; TerminalRevenue=$last.Revenue*([decimal]1+$terminalGrowth)
        TerminalNopat=$terminalNopat; TerminalNI=$terminalNI; TerminalInvest=$terminalInvest
        TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; TV=$termValue; PVTerminal=$pvTerminal; PVFlows=$pvFlows
        Raw=$raw; Value=[math]::Max([decimal]0,$raw)
    }
}

function Invoke-Model($overrides) {
    $values=@(foreach ($id in $caseInputs.Keys) { Invoke-Outcome $id $r $overrides $false $false })
    $weighted=Get-Sum @($values | ForEach-Object {$_.Value*$_.Prob})
    [pscustomobject]@{ Outcomes=$values; Weighted=$weighted }
}

function Format-Schedule($rows,$columns,$percentColumns) {
    '| '+($columns -join ' | ')+' |'
    '| '+(@($columns | ForEach-Object { '---:' }) -join ' | ')+' |'
    foreach ($row in $rows) {
        $cells=@(foreach ($property in $columns) {
            if ($property -eq 'P') { $row.P }
            elseif ($property -in $percentColumns) { '{0:P1}' -f $row.$property }
            else { '{0:F1}' -f $row.$property }
        })
        '| '+($cells -join ' | ')+' |'
    }
}

$model=Invoke-Model @{}
if ((Get-Sum @($model.Outcomes | ForEach-Object {$_.Prob})) -ne 1) { throw 'Probabilities must sum to 1' }
$opening=Get-Opening $operatingCashFloor 0
$capCheck=$reportedOperatingCapitalOct-($operatingCashFloor+$grossCurrentOperatingAssetsOct-$tradeLiabilitiesOct-
   $deferredRevenueOct+$fixedOct+$commissionsOct+$goodwillOct+$intangiblesOct+$legacyLeaseNet+$openingOtherNet)
if ([math]::Abs($capCheck) -gt [decimal]0.0001) { throw "Reported balance sheet bridge $capCheck" }
'r={0:P4}; g={1:P2}; operating capital Oct={2:F3}; Dec cash={3:F3}; Excess={4:F3}; L={5:P3}; Weighted={6:F4}' -f $r,$g,$reportedOperatingCapitalOct,$opening.MarketAssets,$opening.Excess,$fundingShare,$model.Weighted
'Dec opening capital {0:F3}; trade NWC {1:F3}; fixed assets {2:F3}; intangibles {3:F3}' -f $opening.Capital,$opening.Trade,$opening.Fixed,$opening.Intangibles
$sensitivityRows=@()
foreach ($result in $model.Outcomes) {
    $id=$result.Id
    if ($id -eq 'E') {
        'E unallocated residual at year {0}: {1:F2}; raw={2:F4}; floor={3:F4}' -f $result.End,$result.Residual,$result.Raw,$result.Value
    } else {
        '{0}: {1} years P5={2:F2} P10={3:F2} Last={4:F2} Growth={5:P2} EBIT={6:P2} R={7:P2} Reinvest={8:P2} NOPATterm={9:F2} Investmentterm={10:F2} Ownerterm={11:F2} TV={12:F2} PV explicit={13:F2} PV TV={14:F2} Raw={15:F4} Floor={16:F4}' -f $id,$result.End,$result.P5,$result.P10,$result.Rows[-1].Revenue,$result.LateGrowth,$result.Rows[-1].Margin,$result.R,$result.ReinvestRate,$result.TerminalNopat,$result.TerminalInvest,$result.TerminalOwner,$result.TV,$result.PVFlows,$result.PVTerminal,$result.Raw,$result.Value
        if ($Schedules -or $WriteTables) {
            $table=@(
                "## $id annual operating and cash flow schedules"
                ''
                Format-Schedule $result.Rows @('P','CRM','Content','Data','ClinOps','ClinData','RegSafety','Quality','ComSvc','DevSvc','AI','Commercial','Development','Revenue','Growth') @('Growth')
                ''
                Format-Schedule $result.Rows @('P','CommercialDelivery','DevelopmentDelivery','ServiceDelivery','AIDelivery','Engineering','Sales','GA','SBC','DA','EBIT','Margin','Interest','Taxes','NI') @('Margin')
                ''
                Format-Schedule $result.Rows @('P','NI','DA','Capex','WC','Other','Borrow','Owner','PV') @()
                ''
                Format-Schedule $result.Rows @('P','Cash','TradeAssets','Fixed','Intangibles','Commissions','Assets','TradeLiabilities','DeferredRevenue','OpLiabilities','Capital','Debt','Equity') @()
            )
            if ($Schedules) { $table }
            if ($WriteTables) { $table | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-$id.md") }
        }
    }
    $minus=Invoke-Outcome $id ($r-[decimal]0.01) @{} $false $false
    $plus=Invoke-Outcome $id ($r+[decimal]0.01) @{} $false $false
    $noBorrow=Invoke-Outcome $id $r @{} $true $false
    $noFade=Invoke-Outcome $id $r @{} $false $true
    $sensitivityRows+= '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $id,$minus.Value,$plus.Value,$noBorrow.Value,$noFade.Value
}
$sensitivityTable=@('| ID | r - 100 bp | r + 100 bp | No new borrowing | Pre-fade ratios |','|---|---:|---:|---:|---:|')+$sensitivityRows
$sensitivityTable
if ($WriteTables) { $sensitivityTable | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-sensitivities.md') }

if ($Screen) {
    $screeningResults=foreach ($key in $tests.Keys) {
        $spec=$tests[$key]
        $lower=Invoke-Model @{$key=[decimal]$spec[0]}
        $upper=Invoke-Model @{$key=[decimal]$spec[1]}
        [pscustomobject]@{ Assumption=$key; Cases=$spec[2]; Low=$spec[0]; High=$spec[1]
            LowPV=$lower.Weighted; HighPV=$upper.Weighted; Swing=[math]::Abs($upper.Weighted-$lower.Weighted); EvidenceTest=$spec[3] }
    }
    $screeningResults | Sort-Object Swing -Descending | ForEach-Object {
        '{0} | {1} | {2}..{3} | {4:F3} | {5:F3} | {6:F3} | {7}' -f $_.Assumption,$_.Cases,$_.Low,$_.High,$_.LowPV,$_.HighPV,$_.Swing,$_.EvidenceTest
    }
    if ($WriteTables) {
        $screeningResults | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '02-model-screen.csv')
    }
}



