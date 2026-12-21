param([switch]$Export)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Inputs documented in the audit. Run 0 reconstructs the Model, 1 corrects
# the retained balance, and 2 also removes terminal return premiums.
$retainedTermAtSeptember = [decimal]2752
$oldTermShare = [decimal]'.34'
$cardYieldChange = [decimal]'-.0045'
$depositYieldChange = [decimal]'-.0015'
$termLossChange = [decimal]'.0015'
$tolerance = [decimal]'.000001'
function Assert-Near([decimal]$left, [decimal]$right, [string]$label) {
    if ([math]::Abs($left-$right) -gt $tolerance) {
        throw "$label | independent $left | reference $right"
    }
}
Assert-Near ([decimal]100/(1+[decimal]'.10')/(1+[decimal]'.10')) ([decimal]'82.64462809917355') 'known PV'
function Sum-Values($numbers) {
    $result = [decimal]0
    foreach ($number in $numbers) { $result += [decimal]$number }
    $result
}
function Operating-Assets($s) {
    $s.Loans+$s.Liquidity+$s.SPV+$s.Fixed+$s.Goodwill+$s.WCAssets
}
function Capital($s) {
    (Operating-Assets $s)-$s.Deposits-$s.AssetFunding-$s.CoreWCLiabilities-$s.LegalLiability
}

# Independently regroup the amounts presented on the reported balance sheet.
$reported = @{
    Loans=([decimal]8244+1393+364); Liquidity=([decimal]3536+2796+231)
    SPV=[decimal]287; Fixed=[decimal]347; Goodwill=[decimal]659; WCAssets=[decimal]1057
    CoreWCLiabilities=[decimal]1868; LegalLiability=[decimal]16; Deposits=[decimal]12733
    AssetFunding=([decimal]569+218+73); Debt=([decimal]457+177+100+134)
}
$reportedCapital = Capital $reported
$leverage = $reported.Debt/$reportedCapital
Assert-Near (Operating-Assets $reported) ([decimal]18939-25) 'September operating assets'
Assert-Near $reportedCapital 3437 'September invested capital'
Assert-Near $shares ([decimal]'380.350154'+[decimal]'3.695727') 'diluted denominator'
Assert-Near $discountRate ([decimal]'.0484'+[decimal]'.0462') 'discount rate'
Assert-Near (Sum-Values @($cases.Values | ForEach-Object { $_.Probability })) 1 'probabilities'
Assert-Near (Sum-Values @($q4.FullGmv,$q4.LaterGmv,$q4.TermGmv)) 43600 'Q4 GMV'
Assert-Near (Sum-Values @($q4.Full,$q4.Later,$q4.TermInterest,$q4.TermSold,$q4.TermMerchant,$q4.Ads,$q4.Fees,$q4.Subs,$q4.InterestLiquidity)) 1057 'Q4 revenue'
Assert-Near (1057-$q4.Processing-$q4.Credit-$q4.Funding) 429 'Q4 transaction margin'
Assert-Near (429-$q4.Tech-$q4.Marketing-$q4.Service-$q4.Admin) 110 'Q4 AOI bridge'

$quarterStart = [datetime]'2026-09-30'
$quarterEnd = [datetime]'2026-12-31'
$stub = [decimal]($quarterEnd-$valuationDate).Days/($quarterEnd-$quarterStart).Days
$nextYear = [decimal]($valuationDate.AddYears(1)-$quarterEnd).Days/365
$stateAtDate = $reported.Clone()
foreach ($line in $q4Change.Keys) { $stateAtDate[$line] += (1-$stub)*$q4Change[$line] }
$stateAtDate.Debt += $leverage*((Capital $stateAtDate)-$reportedCapital)

function Interpolate($anchors,[int]$period) {
    $rates = @{}
    foreach ($line in $commonStart.Keys) {
        $years = @($anchors.Keys | Where-Object { $anchors[$_].ContainsKey($line) } | Sort-Object)
        $before = 1
        $start = [decimal]$commonStart[$line]
        foreach ($year in $years) {
            $target = [decimal]$anchors[$year][$line]
            if ($year -gt $period) {
                $start += ($target-$start)*[decimal]($period-$before)/($year-$before)
                break
            }
            $start = $target
            $before = $year
        }
        $rates[$line] = $start
    }
    $rates
}

function Recompute([string]$id,[int]$revision,[decimal]$rate,[switch]$Unlevered,[switch]$Frozen) {
    $case = $cases[$id]
    $factor = [decimal]1
    if ($id -eq 'E') {
        $estate = Sum-Values @(foreach ($line in $recovery.Keys) {
            if ($line -ne 'WindDown') { $reported[$line]*[decimal]$recovery[$line] }
        })
        $senior = $reported.Deposits+$reported.AssetFunding+$reported.CoreWCLiabilities+
            $reported.LegalLiability+$reported.Debt+$nci
        $residual = $estate-$senior-[decimal]$recovery.WindDown
        for ($year=1; $year -le $resolutionPeriod; $year++) { $factor *= 1+$rate }
        $pv = $residual/$factor
        return [pscustomobject]@{ ID=$id; PVPeriods=$pv; PVTerminal=[decimal]0
            Raw=$pv/$shares; Value=[math]::Max([decimal]0,$pv/$shares)
            Estate=$estate; Claims=$senior; Residual=$residual }
    }

    $opening = $stateAtDate.Clone()
    $borrowShare = $leverage
    if ($Unlevered) { $borrowShare = [decimal]0 }
    $pv = [decimal]0
    $shieldRemaining = $taxShieldOpening
    $priorTerm = $opening.Loans*$oldTermShare
    if ($revision -ge 1) { $priorTerm = $retainedTermAtSeptember*$opening.Loans/$reported.Loans }
    $records = [System.Collections.Generic.List[object]]::new()
    $phaseEnd = 6
    if ($id -eq 'B') { $phaseEnd=10 }

    for ($year=1; $year -le $case.End; $year++) {
        $d = Interpolate $case.Anchors $year
        $phase = [math]::Min([decimal]1,[decimal]($year-1)/($phaseEnd-1))
        $d.Interchange += $cardYieldChange*$phase
        $d.DepositRate += $depositYieldChange*$phase
        if ($id -in 'A','B') { $d.TermLoss += $termLossChange*$phase }
        if ($year -eq $stressPeriod) {
            $d.DepositRate += $stressDepositRate
            $d.LaterLoss += $stressLaterLoss
            $d.TermLoss += $stressTermLoss
        }
        $holdRatios = $Frozen -and $year -gt $case.Fade
        if ($holdRatios) {
            $d.WcRate = $priorFade.WcRate
            $d.DA = $priorFade.DA/$priorFade.Revenue
            $d.Capex = $priorFade.Capex/$priorFade.Revenue
        }
        $gmv = $case.Volume[$year-1]
        $fullVol = $gmv*$d.FullShare
        $termVol = $gmv*$d.TermShare
        $laterVol = $gmv-$fullVol-$termVol
        $termHeld = $termVol*$d.TermHold*$d.TermLife
        $loanEnd = $termHeld+$laterVol*$d.LaterHold*$d.LaterLife
        $liquidEnd = $loanEnd*$d.LiquidityRatio
        $lines = @{
            FullGmv=$fullVol; LaterGmv=$laterVol; TermGmv=$termVol
            Full=$fullVol*((1-$d.CardInsideFull)*$d.FullMerchant+$d.CardInsideFull*$d.Interchange)
            Later=$laterVol*$d.LaterRate; TermInterest=($priorTerm+$termHeld)*$d.TermApr/2
            TermSold=$termVol*(1-$d.TermHold)*$d.SoldYield; TermMerchant=$termVol*$d.TermMerchant
            Ads=$gmv*$d.AdsRate; Fees=$gmv*$d.FeeRate; Subs=$d.Subscribers*$d.SubscriptionArpu
            InterestLiquidity=($opening.Liquidity+$liquidEnd)*$d.LiquidityYield/2
            Processing=$fullVol*$d.ProcessingFull+$laterVol*$d.ProcessingLater+
                $termVol*$d.ProcessingTerm+$gmv*$d.CardShare*$d.CardExtra
            Credit=$laterVol*$d.LaterHold*$d.LaterLoss+$termVol*$d.TermHold*$d.TermLoss+$gmv*$d.Fraud
        }
        $salesLines = @('Full','Later','TermInterest','TermSold','TermMerchant','Ads','Fees','Subs','InterestLiquidity')
        $fiscalSales = Sum-Values @($salesLines | ForEach-Object { $lines[$_] })
        foreach ($expense in 'Tech','Marketing','Service','Admin','SBC','Capex') {
            $lines[$expense] = $fiscalSales*$d[$expense]
        }
        $lines.DA = $fiscalSales*$d.DA
        if (!$holdRatios) {
            $lines.DA = [math]::Min($lines.DA,($opening.Fixed+$lines.Capex/2)*[decimal]'.26')
        }
        if ($year -eq 1) {
            foreach ($line in @($lines.Keys)) { $lines[$line] = $nextYear*$lines[$line]+$stub*$q4[$line] }
        }

        $closing = @{
            Loans=$loanEnd; Liquidity=$liquidEnd; SPV=$loanEnd*$d.SpvRatio
            Fixed=$opening.Fixed+$lines.Capex-$lines.DA; Goodwill=$opening.Goodwill
            WCAssets=$gmv*$d.WcAssetRate; AssetFunding=$loanEnd*[decimal]'.086'
            CoreWCLiabilities=$gmv*($d.WcAssetRate-$d.WcRate); LegalLiability=[decimal]0
        }
        $assetTotal = Operating-Assets $closing
        $rwa = $loanEnd*$riskWeightLoans+$fiscalSales*$riskWeightRevenue
        $requiredCommon = [math]::Max($rwa*$d.CET1,$assetTotal*[decimal]'.057'-$nci)
        $requiredCapital = ($requiredCommon+$closing.Goodwill+$closing.Fixed*$bookAdjustmentFraction+$nci)/(1-$leverage)
        $closing.Deposits = $assetTotal-$closing.AssetFunding-$closing.CoreWCLiabilities-$requiredCapital
        $fundingCost = ($opening.Deposits+$closing.Deposits)*$d.DepositRate/2+
            ($opening.AssetFunding+$closing.AssetFunding)*$d.AssetFundingRate/2+
            $gmv*$d.FundingOther+($laterVol*(1-$d.LaterHold)+$termVol*(1-$d.TermHold))*$d.LoanExecution
        $financeInterest = $opening.Debt*$financeRate
        $nciDistribution = $annualNciCoupon
        $revenue = Sum-Values @($salesLines | ForEach-Object { $lines[$_] })
        $taxFloor = $d.TaxFloor*$revenue
        if ($year -eq 1) {
            $stubFinance = $financeInterest*$stub/4
            $fundingCost = $nextYear*$fundingCost+$stub*$q4.Funding-$stubFinance
            $financeInterest = $nextYear*$financeInterest+$stubFinance
            $nciDistribution = $nextYear*$nciDistribution+$stub*$q4.Payout
            $taxFloor = $d.TaxFloor*$fiscalSales*$nextYear+$stub*$q4.Tax
        }
        $transactionProfit = $revenue-$lines.Processing-$lines.Credit-$fundingCost
        $overheads = Sum-Values @($lines.Tech,$lines.Marketing,$lines.Service,$lines.Admin,$lines.SBC,$lines.DA)
        $ebit = $transactionProfit-$overheads
        if ($holdRatios) {
            $frozenEbit = $revenue*$priorFade.Margin
            $lines.Admin += $ebit-$frozenEbit
            $ebit = $frozenEbit
        }
        $pretax = $ebit-$financeInterest
        $taxGross = [math]::Max($taxFloor,$pretax*$d.Tax)
        $shieldUsed = [math]::Min($shieldRemaining,($taxGross-$taxFloor)*[decimal]'.38')
        $shieldRemaining -= $shieldUsed
        $tax = $taxGross-$shieldUsed
        $net = $pretax-$tax-$nciDistribution

        $openingCapital = Capital $opening
        $closingCapital = Capital $closing
        $investment = $closingCapital-$openingCapital
        $working = ($closing.WCAssets-$closing.CoreWCLiabilities)-
            ($opening.WCAssets-$opening.CoreWCLiabilities-$opening.LegalLiability)
        $other = ($closing.Loans-$opening.Loans)+($closing.Liquidity-$opening.Liquidity)+
            ($closing.SPV-$opening.SPV)+($closing.Goodwill-$opening.Goodwill)-
            ($closing.Deposits-$opening.Deposits)-($closing.AssetFunding-$opening.AssetFunding)
        $borrowing = [math]::Max(-$opening.Debt,$borrowShare*$investment)
        $closing.Debt = $opening.Debt+$borrowing
        $ownerCash = $net+$lines.DA-$lines.Capex-$working-$other+$borrowing
        $factor *= 1+$rate
        $pv += $ownerCash/$factor
        $common = $closingCapital-$closing.Debt-$nci
        Assert-Near $closingCapital $requiredCapital "$id P$year capital"
        Assert-Near $assetTotal ($closing.Deposits+$closing.AssetFunding+$closing.CoreWCLiabilities+$closing.Debt+$nci+$common) "$id P$year balance"
        Assert-Near $common ($openingCapital-$opening.Debt-$nci+$net-$ownerCash) "$id P$year equity roll"
        Assert-Near $investment ($lines.Capex-$lines.DA+$working+$other) "$id P$year investment"

        $record = [pscustomobject]@{
            ID=$id; Period=$year; Revenue=$revenue; GMV=$lines.FullGmv+$lines.LaterGmv+$lines.TermGmv
            FullRevenue=$lines.Full; LaterRevenue=$lines.Later
            TermRevenue=$lines.TermInterest+$lines.TermSold+$lines.TermMerchant
            TermInterest=$lines.TermInterest; TermSaleAndService=$lines.TermSold; TermMerchant=$lines.TermMerchant
            Ads=$lines.Ads; ConsumerFees=$lines.Fees; Subscription=$lines.Subs; LiquidityIncome=$lines.InterestLiquidity
            Processing=$lines.Processing; Credit=$lines.Credit; Funding=$fundingCost; TMD=$transactionProfit
            Tech=$lines.Tech; Marketing=$lines.Marketing; Service=$lines.Service; Admin=$lines.Admin; DA=$lines.DA; SBC=$lines.SBC
            OperatingIncome=$ebit; Margin=$ebit/$revenue; CorporateInterest=$financeInterest
            Pretax=$pretax; Tax=$tax; ShieldUsed=$shieldUsed; NCI=$nciDistribution; CommonIncome=$net; Capex=$lines.Capex
            WorkingCapital=$working; OtherInvestment=$other; NetInvestment=$investment; NetBorrowing=$borrowing
            FCFE=$ownerCash; DiscountFactor=$factor; PV=$ownerCash/$factor; Assets=$assetTotal; Loans=$closing.Loans
            Liquidity=$closing.Liquidity; SPV=$closing.SPV; Fixed=$closing.Fixed; Goodwill=$closing.Goodwill
            WorkingAssets=$closing.WCAssets; Deposits=$closing.Deposits; AssetFunding=$closing.AssetFunding
            OperatingWorkingLiabs=$closing.CoreWCLiabilities; Debt=$closing.Debt; NCIEquity=$nci; CommonEquity=$common
            InvestedCapital=$closingCapital; RWA=$rwa; CET1Amount=$requiredCommon; CET1=$requiredCommon/$rwa; WcRate=$d.WcRate
        }
        $records.Add($record)
        if ($year -eq $case.Fade) { $priorFade = $record }
        $opening = $closing
        $priorTerm = $termHeld
    }
    $returnOnNew = $rate
    if ($revision -lt 2) { $returnOnNew = [math]::Max($rate,[decimal]$case.Return) }
    $terminalRevenue = $record.Revenue*(1+$growth)
    $terminalEbit = $record.OperatingIncome*(1+$growth)
    $terminalInterest = $record.Debt*$financeRate
    $terminalTax = [math]::Max(($terminalEbit-$terminalInterest)*$d.Tax,$terminalRevenue*$d.TaxFloor)
    $terminalNI = $terminalEbit-$terminalInterest-$terminalTax-$annualNciCoupon
    $nopat = $terminalEbit*(1-$d.Tax)
    $invest = $nopat*$growth/$returnOnNew
    $terminalBorrowing = $borrowShare*$invest
    $terminalOwned = $terminalNI-$invest+$terminalBorrowing
    $terminalVal = $terminalOwned/($rate-$growth)
    $terminalPV = $terminalVal/$factor
    $raw = ($pv+$terminalPV+$excessAssets)/$shares
    $terminal = [pscustomobject]@{
        ID=$id; Year=$valuationDate.Year+$case.End+1; R=$returnOnNew; ReinvestShare=$growth/$returnOnNew
        Revenue=$terminalRevenue; OperatingIncome=$terminalEbit; CorporateInterest=$terminalInterest
        Tax=$terminalTax; NCI=$annualNciCoupon; CommonIncome=$terminalNI; NOPAT=$nopat
        Investment=$invest; Borrowing=$terminalBorrowing; FCFE=$terminalOwned; TV=$terminalVal; PV=$terminalPV
    }
    [pscustomobject]@{ ID=$id; Schedule=$records; Terminal=$terminal; PVPeriods=$pv; PVTerminal=$terminalPV
        Raw=$raw; Value=[math]::Max([decimal]0,$raw) }
}

$modelExport = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$printed = [ordered]@{}
$summary = foreach ($id in $cases.Keys) {
    $old = Recompute $id 0 $discountRate
    $correctOpening = Recompute $id 1 $discountRate
    $final = Recompute $id 2 $discountRate
    $modelRow = $modelExport | Where-Object ID -eq $id
    Assert-Near $old.Value $modelRow.PerShare "$id base value"
    Assert-Near $old.PVPeriods $modelRow.PVPeriods "$id explicit PV"
    Assert-Near $old.PVTerminal $modelRow.PVTerminal "$id terminal PV"
    Assert-Near $old.Raw $modelRow.Unfloored "$id raw value"
    $oldMinus = Recompute $id 0 ($discountRate-[decimal]'.01')
    $oldPlus = Recompute $id 0 ($discountRate+[decimal]'.01')
    $oldNoBorrowing = Recompute $id 0 $discountRate -Unlevered
    $oldFrozen = Recompute $id 0 $discountRate -Frozen
    Assert-Near $oldMinus.Value $modelRow.Minus100bp "$id original minus 100bp"
    Assert-Near $oldPlus.Value $modelRow.Plus100bp "$id original plus 100bp"
    Assert-Near $oldNoBorrowing.Value $modelRow.WithoutBorrowing "$id original no borrowing"
    Assert-Near $oldFrozen.Value $modelRow.PreFadeRatios "$id original pre-fade"
    if ($id -ne 'E') {
        $reference = @(Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv"))
        $terminalReference = Import-Csv (Join-Path $PSScriptRoot "02-model-terminal-$id.csv")
        for ($i=0; $i -lt $old.Schedule.Count; $i++) {
            foreach ($column in $old.Schedule[$i].PSObject.Properties.Name) {
                if ($column -in 'ID','WcRate') { continue }
                Assert-Near $old.Schedule[$i].$column $reference[$i].$column "$id P$($i+1) $column"
            }
        }
        foreach ($column in $old.Terminal.PSObject.Properties.Name) {
            if ($column -ne 'ID') { Assert-Near $old.Terminal.$column $terminalReference.$column "$id terminal $column" }
        }
        if ($Export) {
            $final.Schedule | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
            $final.Terminal | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "03-refute-terminal-$id.csv")
        }
    }
    $rounded = [decimal]::Round($final.Value,2,[MidpointRounding]::AwayFromZero)
    $printed[$id] = $rounded
    [pscustomobject]@{
        ID=$id; Name=$cases[$id].Name; Probability=$cases[$id].Probability
        Modeled=$old.Value; AfterOpening=$correctOpening.Value; Final=$final.Value; Printed=$rounded; Raw=$final.Raw
        PVPeriods=$final.PVPeriods; PVTerminal=$final.PVTerminal
        Minus100bp=(Recompute $id 2 ($discountRate-[decimal]'.01')).Value
        Plus100bp=(Recompute $id 2 ($discountRate+[decimal]'.01')).Value
        WithoutBorrowing=(Recompute $id 2 $discountRate -Unlevered).Value
        PreFade=(Recompute $id 2 $discountRate -Frozen).Value
    }
}
if ($Export) { $summary | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv') }
$summary | Format-Table ID,Probability,Modeled,AfterOpening,Final,Minus100bp,Plus100bp,WithoutBorrowing,PreFade
"Opening date assets $(Operating-Assets $stateAtDate) | capital $(Capital $stateAtDate) | debt $($stateAtDate.Debt) | L $leverage"
"Opening retained term proxy $($oldTermShare*$stateAtDate.Loans) | corrected $($retainedTermAtSeptember*$stateAtDate.Loans/$reported.Loans)"
foreach ($column in 'Modeled','AfterOpening','Final','Printed') {
    $weighted = Sum-Values @($summary | ForEach-Object { $_.Probability*$_.$column })
    "$column weighted $weighted"
}

