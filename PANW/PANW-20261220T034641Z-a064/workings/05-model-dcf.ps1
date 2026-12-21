param([switch] $WriteSchedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '04-model-inputs.ps1')

$r = [double] ($inputs.Treasury + $inputs.ERP)
$g = $inputs.TerminalGrowth
$open = $inputs.Opening
$openAssets = $open.Assets - $open.Liquid + $inputs.MinimumCash - $open.Hedge - $open.TaxAsset - $open.DiscreteTaxReceivable
$opLiabilities = $open.TotalLiabilities - $open.NoteFair - $open.TaxLiability - $open.Contingent - $open.Patent
$openIC = $openAssets - $opLiabilities
$leverage = $open.NotePrincipal / $openIC
$excess = $open.Liquid - $inputs.MinimumCash - $inputs.UnremittedReserve - ($open.NoteFair - $open.NotePrincipal) + $open.Hedge - $open.Contingent - $open.Patent
$openWC = $inputs.MinimumCash + $open.Trade + $open.CustomerFinance + $open.Commissions + $open.OtherWorkingAssets + $open.LeaseAsset - $open.DeferredRevenue - $open.OtherWorkingLiabilities - $open.LeaseLiability
$openEquity = $openIC - $open.NotePrincipal
$startBuildingsAndSoftware = $open.FixedAssets
$openingCheck = $openWC + $open.FixedAssets + $open.AcquiredIntangible + $open.Goodwill - $openIC
if ([math]::Abs($openingCheck) -gt 0.00000001) { throw "Opening balance mismatch $openingCheck" }

$startDates = @([datetime]'2026-11-01',[datetime]'2027-02-01',[datetime]'2027-11-01',[datetime]'2028-02-01')
$remainingQ2 = ($startDates[1] - $inputs.ValueDate.AddDays(1)).Days / ($startDates[1] - $startDates[0]).Days
$includedNextQ2 = ($inputs.ValueDate.AddYears(1).AddDays(1) - $startDates[2]).Days / ($startDates[3] - $startDates[2]).Days
$costYears = @(1,5,10,15,20)
$growthYears = @(2,5,10,15,20)

function Get-Rate($values, [int] $year, $knots) {
    for ($i=1; $i -lt $knots.Count; $i++) {
        if ($year -le $knots[$i]) {
            $share = ($year - $knots[$i-1]) / ($knots[$i] - $knots[$i-1])
            return ($values[$i-1] + $share * ($values[$i] - $values[$i-1])) / 100
        }
    }
    return $values[-1] / 100
}

function Get-FirstPeriod($scenario) {
    $segment = @()
    $bridge = for ($i=0; $i -lt $inputs.FY27.Count; $i++) {
        $currentRemainder = $inputs.FY27[$i] - $inputs.FY27Q1[$i] - $inputs.FY27Q2[$i] + $inputs.FY27Q2[$i] * $remainingQ2
        $nextStart = ($inputs.FY27Q1[$i] + $inputs.FY27Q2[$i] * $includedNextQ2) * (1 + $scenario.FY28Early[$i])
        $segment += $currentRemainder + $nextStart
        [pscustomobject]@{ Segment=@('Network','Cortex','Idira','Other')[$i]; FY27Remainder=$currentRemainder; FY28Start=$nextStart; P1=$currentRemainder+$nextStart }
    }
    return @{ Segment=$segment; Bridge=$bridge }
}

function Get-CapitalAllocation([double] $amount, $segmentRevenue, $weights) {
    $weightedSegment = for ($i=0; $i -lt $segmentRevenue.Count; $i++) { $segmentRevenue[$i]*$weights[$i] }
    $total = ($weightedSegment | Measure-Object -Sum).Sum
    return @($weightedSegment | ForEach-Object { $amount*$_/$total })
}

function Get-Projection($scenario, [double] $discountRate, [bool] $borrow, $peak) {
    $first = Get-FirstPeriod $scenario
    $components = [ordered]@{
        Hardware=$first.Segment[0]*$inputs.HardwareStartShare
        Network=$first.Segment[0]*(1-$inputs.HardwareStartShare)
        Cortex=$first.Segment[1]; Idira=$first.Segment[2]; Other=$first.Segment[3]; Applied=$scenario.AppliedFirst
    }
    $hardwareRecognized = $components.Hardware
    $lastRevenue = 0.0
    $debt = $open.NotePrincipal
    $equity = $openEquity
    $workingCapital = $openWC
    $fixed = $startBuildingsAndSoftware
    $acquired = $open.AcquiredIntangible
    $goodwill = $open.Goodwill
    $prepaid = 0.0
    $growthAssets = 0.0
    $taxPool = 0.0
    $lossPool = 0.0
    $rows = for ($year=1; $year -le $scenario.Horizon; $year++) {
        $priorRevenue = $lastRevenue
        if ($year -gt 1) {
            foreach ($key in @($components.Keys)) {
                $volume = Get-Rate $scenario.Volume[$key] $year $growthYears
                $price = Get-Rate $scenario.Price[$key] $year $growthYears
                $components[$key] *= (1+$volume)*(1+$price)
            }
            if ($scenario.AppliedRunoff -and $year -ge 6) { $components.Applied=0 }
            if ($scenario.Name -eq 'Trust Break' -and $year -eq 3) {
                # Procurement freezes do not instantly lift at the first anniversary.
                $components.Network *= 0.98
                $components.Cortex *= 0.99
            }
        }
        $previousHardware = $hardwareRecognized
        $hardwareRecognized = $components.Hardware
        if ($year -in $inputs.CycleYears) {
            $hardwareRecognized = [math]::Min($hardwareRecognized,$previousHardware)*(1-$inputs.CycleContraction)
        }
        if ($year -ge $scenario.Horizon-1) { $hardwareRecognized *= $inputs.NormalizedHardwareCycle }

        $networkRevenue = $hardwareRecognized + $components.Network + $components.Applied
        $revenue = $networkRevenue + $components.Cortex + $components.Idira + $components.Other
        $networkGross = $hardwareRecognized*(Get-Rate $scenario.Gross.Hardware $year $costYears) + $components.Network*(Get-Rate $scenario.Gross.Network $year $costYears) + $components.Applied*(Get-Rate $scenario.Gross.Applied $year $costYears)
        $cortexGross = $components.Cortex*(Get-Rate $scenario.Gross.Cortex $year $costYears)
        $idiraGross = $components.Idira*(Get-Rate $scenario.Gross.Idira $year $costYears)
        $otherGross = $components.Other*(Get-Rate $scenario.Gross.Other $year $costYears)
        $gross = $networkGross + $cortexGross + $idiraGross + $otherGross
        $engineering = $revenue*(Get-Rate $scenario.Op.Research $year $costYears)
        $selling = $revenue*(Get-Rate $scenario.Op.Selling $year $costYears)
        $admin = $revenue*(Get-Rate $scenario.Op.Admin $year $costYears)
        $sbc = $revenue*(Get-Rate $scenario.Op.SBC $year $costYears)
        $special = if ($year -le $scenario.Special.Count) { $scenario.Special[$year-1] } else { 0.0 }
        $capex = $revenue*(Get-Rate $scenario.Op.Capex $year $costYears)
        $operatingCash = $revenue*0.066
        $trade = $revenue*(Get-Rate $scenario.WC.Trade $year $costYears)
        $fin = $revenue*(Get-Rate $scenario.WC.Finance $year $costYears)
        $commissions = $revenue*(Get-Rate $scenario.WC.Commissions $year $costYears)
        $otherWorking = $revenue*(Get-Rate $scenario.WC.OtherAssets $year $costYears)
        $deferred = $revenue*(Get-Rate $scenario.WC.Deferred $year $costYears)
        $otherLiab = $revenue*(Get-Rate $scenario.WC.OtherLiabilities $year $costYears)
        $leaseAsset = $revenue*0.045
        $leaseLiab = $revenue*0.051

        $existingAmort = if ($year -le $inputs.AcquiredAmortization.Count) { $inputs.AcquiredAmortization[$year-1] } else { 0.0 }
        $dealAmort = if ($year -le $inputs.NewAmortization.Count) { $inputs.NewAmortization[$year-1] } else { 0.0 }
        $intangibleAmort = $existingAmort + $dealAmort
        $fixedDep = $fixed*$inputs.FixedDepreciation + $capex*$inputs.MidyearDepreciation
        $da = $fixedDep + $intangibleAmort
        $ebit = $gross-$engineering-$selling-$admin-$sbc-$special-$da
        $freeze = $null -ne $peak -and $year -ge $peak.Period
        if ($freeze) {
            $scale = $revenue/$peak.Revenue
            $capex=$peak.Capex*$scale; $da=$peak.DA*$scale; $ebit=$peak.EBIT*$scale
            $operatingCash=$peak.OpCash*$scale; $trade=$peak.Trade*$scale; $fin=$peak.FinanceAR*$scale
            $commissions=$peak.CommissionAssets*$scale; $otherWorking=$peak.OtherCurrentOperatingAssets*$scale
            $deferred=$peak.DeferredRevenue*$scale; $otherLiab=$peak.OtherOperatingLiabilities*$scale
            $leaseAsset=$peak.LeaseAsset*$scale; $leaseLiab=$peak.LeaseLiability*$scale
            $intangibleAmort=[math]::Min($intangibleAmort,$da)
            $fixedDep=$da-$intangibleAmort
        }

        $dealOutlay=0.0
        if ($year -eq 1) {
            $dealOutlay=$inputs.PurchaseGross-$inputs.PurchaseCash
            $goodwill+=$inputs.PurchaseGoodwill
            $acquired+=$inputs.PurchaseIntangible
            $prepaid+=$inputs.PurchasePrepaid
        }
        # When the prepayment is expensed in direct hosting costs, add its noncash release back through investment.
        $release = if ($year -le $inputs.PrepaidRelease.Count) { $inputs.PrepaidRelease[$year-1] } else { 0.0 }
        $prepaid-=$release
        $strategic=$revenue*(Get-Rate $scenario.Strategic $year $costYears)
        $otherInvest=$dealOutlay-$release+$strategic
        $growthAssets+=$strategic
        $acquired-=$intangibleAmort
        $fixed+=$capex-$fixedDep
        $nextWC = $operatingCash+$trade+$fin+$commissions+$otherWorking+$leaseAsset-$deferred-$otherLiab-$leaseLiab
        $investment = $capex-$da+($nextWC-$workingCapital)+$otherInvest
        $wcInvest = $nextWC-$workingCapital
        $interest = $debt*$scenario.DebtRate
        $pretax = $ebit-$interest
        if ($year -le $inputs.TaxCredit.Count) { $taxPool+=$inputs.TaxCredit[$year-1] }
        $bookTax=[math]::Max(0.0,$pretax)*$inputs.TaxRate
        if ($pretax -lt 0) { $lossPool+=(-$pretax)*$inputs.TaxRate }
        $lossUse=[math]::Min($lossPool,0.8*$bookTax)
        $lossPool-=$lossUse
        $creditUse=[math]::Min($taxPool,[math]::Max(0.0,$bookTax-$lossUse))
        $taxPool-=$creditUse
        $refund=if ($year -eq 1) { $open.DiscreteTaxReceivable } else { 0.0 }
        $tax=$bookTax-$lossUse-$creditUse-$refund
        $income=$pretax-$tax
        $newDebt=if ($borrow) { [math]::Max(-$debt,$leverage*$investment) } else { 0.0 }
        $debt+=$newDebt
        $ocf=$income-$investment+$newDebt
        $equity+=$income-$ocf
        $operatingAssets=$operatingCash+$trade+$fin+$commissions+$otherWorking+$leaseAsset+$fixed+$acquired+$goodwill+$prepaid+$growthAssets
        $operatingLiabilities=$deferred+$otherLiab+$leaseLiab
        $errorCheck=$operatingAssets-$operatingLiabilities-$debt-$equity
        if ([math]::Abs($errorCheck) -gt 0.00000001) { throw "Balance sheet mismatch in year $year at $errorCheck" }
        $segmentRevenue=@($networkRevenue,$components.Cortex,$components.Idira,$components.Other)
        $segmentCapex=Get-CapitalAllocation $capex $segmentRevenue @((0.80+3.0*$components.Applied/$networkRevenue),1.35,0.70,0.50)
        $segmentTrade=Get-CapitalAllocation $trade $segmentRevenue @(1.20,0.90,0.75,1.08)
        $segmentDeferral=Get-CapitalAllocation $deferred $segmentRevenue @(.95,1.05,1.16,.45)
        $segmentWorking=Get-CapitalAllocation ($nextWC-$trade+$deferred) $segmentRevenue @(1,1,1,1)
        $segmentWC=for($i=0;$i -lt $segmentRevenue.Count;$i++){$segmentWorking[$i]+$segmentTrade[$i]-$segmentDeferral[$i]}
        $workingCapital=$nextWC
        $lastRevenue=$revenue
        [pscustomobject][ordered]@{
            Period=$year; End=$inputs.ValueDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$revenue
            Growth=if($year -gt 1){$revenue/$priorRevenue-1}else{$null}
            Network=$networkRevenue; Hardware=$hardwareRecognized; NetworkSoftware=$components.Network; Applied=$components.Applied; Cortex=$components.Cortex; Idira=$components.Idira; Other=$components.Other
            NetworkDirectCost=$networkRevenue-$networkGross; CortexDirectCost=$components.Cortex-$cortexGross; IdiraDirectCost=$components.Idira-$idiraGross; OtherDirectCost=$components.Other-$otherGross
            GrossBeforeCentral=$gross; RD=$engineering; Sales=$selling; GA=$admin; SBC=$sbc; SpecificCharge=$special; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; NormalizedTax=$tax; TaxCreditsUsed=$creditUse+$lossUse+$refund; NI=$income
            Capex=$capex; DA=$da; AcquiredAmort=$intangibleAmort; WCInvestment=$wcInvest; OtherInvestment=$otherInvest; StrategicInvestment=$strategic; NetInvestment=$investment; NetBorrow=$newDebt; OwnerCF=$ocf; PV=$ocf/[math]::Pow(1+$discountRate,$year)
            OpCash=$operatingCash; Trade=$trade; FinanceAR=$fin; CommissionAssets=$commissions; OtherCurrentOperatingAssets=$otherWorking
            LeaseAsset=$leaseAsset; FixedAssets=$fixed; AcquiredIntangibles=$acquired; Goodwill=$goodwill; DealPrepaid=$prepaid; NetGrowthAssets=$growthAssets; OpAssets=$operatingAssets
            DeferredRevenue=$deferred; OtherOperatingLiabilities=$otherLiab; LeaseLiability=$leaseLiab; OpLiabilities=$operatingLiabilities; NetOperatingAssets=$operatingAssets-$operatingLiabilities
            Debt=$debt; Equity=$equity; Check=$errorCheck
            NetworkCapex=$segmentCapex[0]; CortexCapex=$segmentCapex[1]; IdiraCapex=$segmentCapex[2]; OtherCapex=$segmentCapex[3]
            NetworkWC=$segmentWC[0]; CortexWC=$segmentWC[1]; IdiraWC=$segmentWC[2]; OtherWC=$segmentWC[3]
        }
    }
    $last=$rows[-1]
    $returnOnCapital=$discountRate+$scenario.MoatSpread
    $terminalRevenue=$last.Revenue*(1+$g)
    $terminalEbit=$terminalRevenue*$last.Margin
    $terminalInterest=$last.Debt*$scenario.DebtRate
    $terminalIncome=($terminalEbit-$terminalInterest)*(1-$inputs.TaxRate)
    $nopat=$terminalEbit*(1-$inputs.TaxRate)
    $terminalInvest=$g/$returnOnCapital*$nopat
    $terminalBorrow=if($borrow){$leverage*$terminalInvest}else{0.0}
    $terminalCF=$terminalIncome-$terminalInvest+$terminalBorrow
    $terminalValue=$terminalCF/($discountRate-$g)
    $pvTerminal=$terminalValue/[math]::Pow(1+$discountRate,$scenario.Horizon)
    $pvYears=($rows | Measure-Object -Property PV -Sum).Sum
    $terminalCapex=$last.Capex*(1+$g)
    $terminalDA=$last.DA*(1+$g)
    $terminalWC=($last.OpCash+$last.Trade+$last.FinanceAR+$last.CommissionAssets+$last.OtherCurrentOperatingAssets+$last.LeaseAsset-$last.OpLiabilities)*$g
    return @{
        Rows=$rows; Bridge=$first.Bridge; PVYears=$pvYears; PVTerminal=$pvTerminal; TerminalValue=$terminalValue; Return=$returnOnCapital
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalInterest=$terminalInterest; TerminalIncome=$terminalIncome; TerminalNOPAT=$nopat
        TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWC=$terminalWC; TerminalOther=$terminalInvest-($terminalCapex-$terminalDA+$terminalWC)
        TerminalReinvestment=$terminalInvest; TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF; Price=($pvYears+$pvTerminal+$excess)/$inputs.DilutedShares
    }
}

$water=$inputs.Failure
$distressAssets=$water.Cash+$open.Trade*$water.TradeRecovery+$open.CustomerFinance*$water.FinanceRecovery+$open.FixedAssets*$water.AssetRecovery+$water.IPBid
$distressClaims=$water.Secured+$open.NotePrincipal+$water.CloudClaims+$water.CustomerRefunds+$water.LeaseClaims+$water.Litigation+$water.TaxAndEmployee+$water.Admin
$unfloored=$distressAssets-$distressClaims
$weighted=0.0
$aggregate = foreach ($id in $scenarios.Keys) {
    $scenario=$scenarios[$id]
    $base=Get-Projection $scenario $r $true $null
    $peak=$base.Rows | Sort-Object @{Expression='Margin';Descending=$true},@{Expression='Period';Descending=$false} | Select-Object -First 1
    $lower=Get-Projection $scenario ($r-.01) $true $null
    $upper=Get-Projection $scenario ($r+.01) $true $null
    $noDebt=Get-Projection $scenario $r $false $null
    $hold=Get-Projection $scenario $r $true $peak
    $weighted+=$base.Price*$scenario.Probability
    if ($WriteSchedules) {
        $base.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "05-model-$id.csv") -NoTypeInformation -Encoding UTF8
    }
    [pscustomobject]@{
        ID=$id; Name=$scenario.Name; Probability=$scenario.Probability; Price=$base.Price; Minus100=$lower.Price; Plus100=$upper.Price; NoBorrow=$noDebt.Price; HoldPeak=$hold.Price
        Year5=$base.Rows[4].Revenue; Year10=$base.Rows[9].Revenue; Gap5=$base.Rows[4].Revenue/$scenario.Research[0]-1; Gap10=$base.Rows[9].Revenue/$scenario.Research[1]-1
        FinalMargin=$base.Rows[-1].Margin; FinalGrowth=$base.Rows[-1].Growth; Peak=$peak.Period; PeakMargin=$peak.Margin; Return=$base.Return; ReinvestmentShare=$g/$base.Return
        PVYears=$base.PVYears; PVTerminal=$base.PVTerminal; TerminalValue=$base.TerminalValue; TerminalRevenue=$base.TerminalRevenue; TerminalEBIT=$base.TerminalEBIT
        TerminalInterest=$base.TerminalInterest; TerminalIncome=$base.TerminalIncome; TerminalNOPAT=$base.TerminalNOPAT; TerminalReinvestment=$base.TerminalReinvestment
        TerminalBorrow=$base.TerminalBorrow; TerminalCF=$base.TerminalCF; TerminalCapex=$base.TerminalCapex; TerminalDA=$base.TerminalDA; TerminalWC=$base.TerminalWC; TerminalOther=$base.TerminalOther
        P1=$base.Rows[0]; Rows=$base.Rows; Bridge=$base.Bridge; FourYearCapex=($base.Rows[0..3]|Measure-Object Capex -Sum).Sum
    }
}
'Constants | r={0:P2} | g={1:P2} | L={2:P6} | opening invested capital={3:N3} | excess={4:N3} | shares={5:N3}' -f $r,$g,$leverage,$openIC,$excess,$inputs.DilutedShares
'Period 1 fiscal quarter weights: {0:P4} and {1:P4}' -f $remainingQ2,$includedNextQ2
'Applied Compute reference issue size before adjustments: {0:N2} million shares' -f (1000*$inputs.PurchaseGross/$inputs.PurchaseReferencePrice)
$past=$inputs.Historic
$panwIC=for($i=0;$i -lt $past.PANWEquity.Count;$i++){ $past.PANWEquity[$i]+$past.PANWDebt[$i]-$past.PANWLiquid[$i] }
$ciscoIC=for($i=0;$i -lt $past.CiscoEquity.Count;$i++){ $past.CiscoEquity[$i]+$past.CiscoDebt[$i]-$past.CiscoLiquid[$i] }
'PANW FY26 average capital ROIC: {0:P2}; year-end invested capital FY23 through FY26: {1}' -f ($past.PANWFY26EBIT*(1-$inputs.TaxRate)/(($panwIC[-2]+$panwIC[-1])/2)),(($panwIC|ForEach-Object{'{0:N3}'-f $_})-join ', ')
'Cisco FY26 average capital ROIC: {0:P2}; year-end invested capital FY25 and FY26: {1}' -f ($past.CiscoFY26EBIT*(1-$inputs.TaxRate)/(($ciscoIC[0]+$ciscoIC[1])/2)),(($ciscoIC|ForEach-Object{'{0:N3}'-f $_})-join ', ')
$aggregate | Format-Table ID,Price,Minus100,Plus100,NoBorrow,HoldPeak,Year5,Year10,Gap5,Gap10,FinalMargin,FinalGrowth,Peak,PeakMargin -AutoSize | Out-String -Width 255
$aggregate | Format-Table ID,PVYears,PVTerminal,TerminalValue,TerminalRevenue,TerminalEBIT,TerminalInterest,TerminalIncome,TerminalNOPAT,TerminalReinvestment,TerminalBorrow,TerminalCF,TerminalOther,FourYearCapex -AutoSize | Out-String -Width 350
'F | assets={0:N3} | claims={1:N3} | unfloored={2:N3} | unfloored PV/share={3:N2} | floored=0.00' -f $distressAssets,$distressClaims,$unfloored,($unfloored/[math]::Pow(1+$r,$water.Year)/$inputs.DilutedShares)
'Weighted price: {0:N6}' -f $weighted

if ($WriteSchedules) {
    $failureRow=[pscustomobject]@{ ID='F'; Name='Formal Restructuring'; Probability=.01; Price=0.0; Minus100=0.0; Plus100=0.0; NoBorrow=0.0; HoldPeak=0.0 }
    @($aggregate)+@($failureRow) | Select-Object * -ExcludeProperty Rows,Bridge,P1 | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '05-model-value.csv') -NoTypeInformation -Encoding UTF8
    $schedules = foreach ($outcome in $aggregate) {
        "## $($outcome.ID). $($outcome.Name)"
        ''
        '| Year | NA / CX / ID / Other revenues | Gross | RD / S&M / G&A / SBC / charges | EBIT / % | Int / tax / NI | Capex / D&A / WC / other | Net debt issued / Owner CF | Op Assets / Op Liab / Debt / Equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($y in $outcome.Rows) {
            '| {0} | {1:N2} / {2:N2} / {3:N2} / {4:N2} | {5:N2} | {6:N2}/{7:N2}/{8:N2}/{9:N2}/{10:N2} | {11:N2} / {12:P1} | {13:N2}/{14:N2}/{15:N2} | {16:N2}/{17:N2}/{18:N2}/{19:N2} | {20:N2}/{21:N2} | {22:N2}/{23:N2}/{24:N2}/{25:N2} |' -f $y.Period,$y.Network,$y.Cortex,$y.Idira,$y.Other,$y.GrossBeforeCentral,$y.RD,$y.Sales,$y.GA,$y.SBC,$y.SpecificCharge,$y.EBIT,$y.Margin,$y.Interest,$y.NormalizedTax,$y.NI,$y.Capex,$y.DA,$y.WCInvestment,$y.OtherInvestment,$y.NetBorrow,$y.OwnerCF,$y.OpAssets,$y.OpLiabilities,$y.Debt,$y.Equity
        }
        ''
    }
    $schedules | Set-Content -LiteralPath (Join-Path $PSScriptRoot '05-model-schedules.md') -Encoding UTF8
    $compact = foreach($outcome in $aggregate) {
        "### $($outcome.ID). $($outcome.Name)"
        ''
        '| P | Revenue by segment | EBIT / margin | Interest / tax / net income | Capex / D&A / WC / other investment | Net debt issued / owner CF | Assets / op liabilities / debt / equity |'
        '|---:|---|---|---|---|---|---|'
        foreach($y in $outcome.Rows) {
            '| {0} | {1:N2}/{2:N2}/{3:N2}/{4:N2} | {5:N2}/{6:P1} | {7:N2}/{8:N2}/{9:N2} | {10:N2}/{11:N2}/{12:N2}/{13:N2} | {14:N2}/{15:N2} | {16:N2}/{17:N2}/{18:N2}/{19:N2} |' -f $y.Period,$y.Network,$y.Cortex,$y.Idira,$y.Other,$y.EBIT,$y.Margin,$y.Interest,$y.NormalizedTax,$y.NI,$y.Capex,$y.DA,$y.WCInvestment,$y.OtherInvestment,$y.NetBorrow,$y.OwnerCF,$y.OpAssets,$y.OpLiabilities,$y.Debt,$y.Equity
        }
        ''
    }
    $compact | Set-Content -LiteralPath (Join-Path $PSScriptRoot '05-model-compact.md') -Encoding UTF8
    $aggregate | ForEach-Object { $case=$_; $case.Bridge | Select-Object @{Name='ID';Expression={$case.ID}},* } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '05-model-fiscal-bridge.csv') -NoTypeInformation -Encoding UTF8
}
