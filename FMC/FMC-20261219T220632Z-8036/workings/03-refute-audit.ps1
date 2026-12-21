param([switch]$Export)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-refute-inputs.ps1')

# Filing anchors verified independently. The stages let each effect use only
# the preceding applied corrections. All amounts are US dollars in millions.
$history = @{
    FCF2026Low=-350; FCF2026High=-150; FCFNineMonths=-288.9
    Env2026Low=80; Env2026High=100; EnvNineContinuing=26.7; EnvNineDiscontinued=25.1
    RQuarterGross=105.9; EBITDAQuarter=-558.8; QuarterlyCommercialSales=639; QuarterlyCommercialEBITDA=671.6
    FY25GAAPRevenue=3467.4; Sep26Revenue=1731.6; Sep25Revenue=2384.1
    FY25CommonNI=-2238.9; Sep26CommonNI=-2534.8; Sep25CommonNI=-518.1
    FY25DA=173.6; Sep26DA=124.0; Sep25DA=130.5; FY25RD=266.1; Sep26RD=183.6; Sep25RD=198.4
    FY25Capex=96.3; Sep26Capex=29.7; Sep25Capex=70.3
    FY25ExIndia=3889.3; Sep26ExIndia=1709.7; Sep25ExIndia=2803.2
    SepDebtCurrent=222.8; SepDebtLong=3954.9; SharesBasic=155.558399; Dilution=0.354
}
$sizeFromResearch = @{ A=@(3500,4250); B=@(4200,5550); C=@(2700,2950); E=@(3650,4450) }
$partnerBreak = @{
    Probability=[decimal]0.05; Name='Partner Refund'; RefundPeriod=3; Refund=150
    Rimisoxafen=@(0,0,12,18,25,27,29,30,32,33)
    Prepay=@(0,0,0,9,12,13,16,0,0,0)
}
$discountRate = [decimal]0.0498+[decimal]0.0462
$valuationShares = [decimal]$history.SharesBasic+[decimal]$history.Dilution
$maturityGrowth = [decimal]0.02
$normalCashTax = [decimal]0.20

function Dec($value) { [decimal]$value }
function Smaller([decimal]$left,[decimal]$right) { if ($left -le $right) { $left } else { $right } }
function Larger([decimal]$left,[decimal]$right) { if ($left -ge $right) { $left } else { $right } }
function Discount([decimal]$rate,[int]$count) {
    $denominator = [decimal]1
    foreach ($n in 1..$count) { if ($count -gt 0) { $denominator *= 1+$rate } }
    return $denominator
}
function Check([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([math]::Abs($actual-$expected) -gt [decimal]0.0000001) { throw "${label}: $actual vs $expected" }
}
Check ((Dec 121)/(Discount .10 2)) 100 'Discount known-result check'
Check $valuationShares $shares 'Share count'
Check ((Dec $history.SepDebtCurrent)+(Dec $history.SepDebtLong)) $sep.Debt 'Filed debt'
$normalizedTTM = (Dec $history.FY25ExIndia)+(Dec $history.Sep26ExIndia)-(Dec $history.Sep25ExIndia)+
    (Dec $history.QuarterlyCommercialSales)
Check $normalizedTTM 3434.8 'Normalized revenue'
$reportedTTM = (Dec $history.FY25GAAPRevenue)+(Dec $history.Sep26Revenue)-(Dec $history.Sep25Revenue)
$ttmNetIncome = (Dec $history.FY25CommonNI)+(Dec $history.Sep26CommonNI)-(Dec $history.Sep25CommonNI)
Check $reportedTTM 2814.9 'Reported revenue'
Check $ttmNetIncome -4255.6 'Reported net income'
Check ((Dec $history.FY25DA)+(Dec $history.Sep26DA)-(Dec $history.Sep25DA)) 167.1 'Reported D&A'
Check ((Dec $history.FY25RD)+(Dec $history.Sep26RD)-(Dec $history.Sep25RD)) 251.3 'Reported R&D'
Check ((Dec $history.FY25Capex)+(Dec $history.Sep26Capex)-(Dec $history.Sep25Capex)) 55.7 'Reported capex'

function StartingState([int]$stage) {
    $elapsed = (Dec $quarter.Elapsed)/(Dec $quarter.Days)
    $q4Weight = 1-$elapsed
    $forecastFraction = 1-(Dec ($quarter.Days-$quarter.Elapsed))/365
    $q4Fcf = ((Dec $history.FCF2026Low)+(Dec $history.FCF2026High))/2-(Dec $history.FCFNineMonths)
    $envFiscal = Dec $quarter.Environmental
    if ($stage -ge 3) {
        $envFiscal = ((Dec $history.Env2026Low)+(Dec $history.Env2026High))/2-
            (Dec $history.EnvNineContinuing)-(Dec $history.EnvNineDiscontinued)
    }
    $openingCash = (Dec $sep.CashMinimum)+(Dec $sep.ForeignCash)
    $initialExcess = (Dec $sep.Cash)+(Dec $sep.NonOperatingInvestment)-$openingCash
    $excess = $initialExcess + $q4Fcf*$elapsed - (Dec $quarter.DividendPaid)
    $fundedCapital = (Dec $sep.Debt)+(Dec $sep.Equity)+(Dec $sep.Pension)+(Dec $sep.Env)-
        $initialExcess-(Dec $sep.DeferredTaxAssets)
    $historicalTrade = (Dec $sep.AR)+(Dec $sep.Inventory)-(Dec $sep.Payables)-
        (Dec $sep.Advances)-(Dec $sep.Rebates)-(Dec $sep.CreditGuarantees)
    $otherNetOperating = $fundedCapital-$historicalTrade-(Dec $sep.Property)-(Dec $sep.Intangibles)-
        (Dec $sep.HeldForSale)-$openingCash+(Dec $sep.CortevaAdvance)
    $quarterWorking = (Dec $quarter.EBITDA)-(Dec $quarter.Interest)-(Dec $quarter.Tax)-
        (Dec $quarter.Restructuring)-(Dec $quarter.Capex)-$envFiscal-$q4Fcf
    $openingTrade = $historicalTrade+$quarterWorking*$elapsed+$creditSettlement
    $netProperty = (Dec $sep.Property)+((Dec $quarter.Capex)-21)*$elapsed
    $netIntangibles = (Dec $sep.Intangibles)-18*$elapsed
    $netEnv = (Dec $sep.Env)-$envFiscal*$elapsed
    $netPension = (Dec $sep.Pension)-[decimal]1.8
    $openingOperatingAssets = $openingTrade+$netProperty+$netIntangibles+$openingCash+
        (Dec $sep.HeldForSale)+$otherNetOperating
    $openingFunding = (Dec $sep.Debt)+$netEnv+$netPension+$creditSettlement+(Dec $sep.CortevaAdvance)
    return @{
        Excess=$excess; Cash=$openingCash; L=(Dec $sep.Debt)/$fundedCapital; Capital=$fundedCapital;
        WC=$openingTrade; PPE=$netProperty; Intangible=$netIntangibles; OtherOperating=$otherNetOperating;
        Env=$netEnv; Pension=$netPension; OwnerCapital=$openingOperatingAssets-$openingFunding;
        CaseYearFraction=$forecastFraction; QuarterFraction=$q4Weight; QuarterEnv=$envFiscal
    }
}

function RevenueAndCost($rules,$opening,[int]$i,[int]$stage,[string]$id) {
    $cycleMultiplier = 1-(Dec $cycle[$i])
    $franchiseUnits = (Dec $rules.Branded[$i])*$cycleMultiplier
    $partner = (Dec $rules.Partner[$i])*$cycleMultiplier*(Dec $pricePartner[$i])
    $brand = $franchiseUnits*(Dec $priceBranded[$i])
    $newPrice = $cycleMultiplier*(Dec $priceNew[$i])
    $f = (Dec $rules.Fluindapyr[$i])*$newPrice
    $x = (Dec $rules.Isoflex[$i])*$newPrice
    $h = (Dec $rules.Dodhylex[$i])*$newPrice
    $rim = if ($id -eq 'F') { (Dec $partnerBreak.Rimisoxafen[$i])*$newPrice } else { (Dec $rules.Rimisoxafen[$i])*$newPrice }
    $launchSales = $f+$x+$h+$rim
    $other = (Dec $rules.Other[$i])*$cycleMultiplier
    $india = (Dec $rules.India[$i])*$cycleMultiplier
    $revenue = $brand+$partner+$launchSales+$other+$india
    $costOnBrand = if ($stage -ge 2) { $franchiseUnits } else { $brand }
    $manufacturing = [decimal]0.532*$costOnBrand+[decimal]0.685*$partner+
        $launchSales*([decimal]0.405+[decimal]0.110*(Dec $licenseFade[$i])-(Dec $rules.Ramp))+
        [decimal]0.60*$other+[decimal]0.68*$india+139+(Dec $rules.FixedPenalty)+2*$i-
        105*(Dec $savingRamp[$i])+$revenue*(Dec $rules.PricePenalty)
    $selling = ((Dec $rules.SGFixed)*(Discount .016 $i)+[decimal]0.043*$revenue)*[decimal]1.15
    $research = (Dec $rules.RD)*(Discount .017 $i)+$launchSales*[decimal]0.027
    $sbc = 25*(Discount .02 $i)
    $yearEndAR = $revenue*([decimal]0.405-[decimal]0.05*(Dec $phase[$i]))
    $yearEndInventory = $manufacturing*([decimal]0.61-[decimal]0.14*(Dec $phase[$i]))
    $yearEndAP = $manufacturing*[decimal]0.34
    $annualAdvance = $revenue*[decimal]0.063
    $netBeforeRebates = $yearEndAR+$yearEndInventory-$yearEndAP-$annualAdvance
    $netTrade = Smaller ($netBeforeRebates-$revenue*[decimal]0.026) ($revenue*(Dec $rules.WC))
    if ($i -eq 0) {
        $p = $opening.CaseYearFraction
        $q = $opening.QuarterFraction
        $brand = $p*$brand+$q*(Dec $quarter.Branded)
        $partner = $p*$partner+$q*(Dec $quarter.Partner)
        $launchSales = $p*$launchSales+$q*(Dec $quarter.New)
        $rim *= $p
        $other = $p*$other+$q*(Dec $quarter.Other)
        if ($stage -ge 1) { $india *= $p }
        $revenue = $brand+$partner+$launchSales+$other+$india
        $manufacturing = $p*$manufacturing+$q*(Dec $quarter.ManufacturingCash)
        $selling = $p*$selling+$q*(Dec $quarter.SellingCash)
        $research = $p*$research+$q*(Dec $quarter.ResearchCash)
        $sbc = $p*$sbc+$q*(Dec $quarter.SBC)
        if ($id -eq 'E') { $netTrade += 23 }
    }
    return @{
        Revenue=$revenue; Brand=$brand; Partner=$partner; New=$launchSales; Rim=$rim; India=$india; Other=$other;
        Cost=$manufacturing; SGA=$selling; RD=$research; SBC=$sbc; WC=$netTrade
    }
}

function IndependentlyValue([string]$id,[decimal]$rate,[string]$variant,[int]$stage) {
    $initial = StartingState $stage
    if ($id -eq 'D') {
        $estateRecovery = 3050+(Dec $estate.Cash)-(Dec $sep.Debt)-(Dec $estate.PriorityRefund)-
            (Dec $estate.Fees)-(Dec $estate.Environmental)-(Dec $estate.PriorityAndOperating)
        $raw = $estateRecovery/(Discount $rate $estate.ResolutionPeriod)/$valuationShares
        return [pscustomobject]@{ ID=$id; Raw=$raw; Value=(Larger 0 $raw); Estate=$estateRecovery }
    }
    $sourceId = if ($id -eq 'F') { 'A' } else { $id }
    $rules = $cases[$sourceId]
    $stock = @{
        Cash=$initial.Cash; WC=$initial.WC; PPE=$initial.PPE; IP=$initial.Intangible;
        Held=(Dec $sep.HeldForSale); Other=$initial.OtherOperating; Debt=(Dec $sep.Debt);
        Env=$initial.Env; Pension=$initial.Pension; Credit=$creditSettlement;
        Prepaid=(Dec $sep.CortevaAdvance); Capital=$initial.OwnerCapital;
    }
    $explicitPV = [decimal]0
    $schedule = foreach ($year in 1..10) {
        $i = $year-1
        $flows = RevenueAndCost $rules $initial $i $stage $id
        $physicalDA = Dec $assetDA[$i]
        if ($id -eq 'B') { $physicalDA += [decimal]1.9*$i }
        if ($id -eq 'C') { $physicalDA -= [decimal]1.1*$i }
        $intangibleDA = Dec $purchasedAmortization[$i]
        $investmentCapex = Dec $rules.Capex[$i]
        $boughtIP = Dec $rules.IP[$i]
        $deferredSale = [decimal]0
        $bookSold = [decimal]0
        $transferToOperations = [decimal]0
        if ($year -eq 1) {
            $p = $initial.CaseYearFraction
            $q = $initial.QuarterFraction
            $physicalDA = $p*$physicalDA+21*$q
            $intangibleDA = $p*$intangibleDA+18*$q
            $investmentCapex = $p*$investmentCapex+$q*(Dec $quarter.Capex)
            $bookSold = $stock.Held
            if ($id -eq 'E') { $transferToOperations = 75 } else { $deferredSale = [decimal]125.8 }
        }
        if ($year -eq 2 -and $id -ne 'E') { $deferredSale = [decimal]59.2 }
        if ($variant -eq 'PreFade' -and $year -gt 7) {
            foreach ($field in @('Cost','SGA','RD','SBC','WC')) { $flows[$field] = $anchor[$field]*$flows.Revenue }
            $physicalDA = $anchor.Dep*$flows.Revenue
            $intangibleDA = $anchor.Amort*$flows.Revenue
            $investmentCapex = $anchor.Capex*$flows.Revenue
        }
        if ($year -eq 7) {
            $anchor = @{ Dep=$physicalDA/$flows.Revenue; Amort=$intangibleDA/$flows.Revenue; Capex=$investmentCapex/$flows.Revenue }
            foreach ($field in @('Cost','SGA','RD','SBC','WC')) { $anchor[$field] = $flows[$field]/$flows.Revenue }
        }
        $da = $physicalDA+$intangibleDA
        $EBITDA = $flows.Revenue-$flows.Cost-$flows.SGA-$flows.RD-$flows.SBC
        $EBIT = $EBITDA-$da
        if ($year -gt 7 -and $variant -ne 'PreFade') {
            $targetNet = $maturityGrowth/$rate*$EBIT*(1-$normalCashTax)
            $targetWC = $flows.WC*$maturityGrowth/(1+$maturityGrowth)
            $blend = (Dec ($year-7))/3
            $investmentCapex = $investmentCapex+$blend*($targetNet-$targetWC-$boughtIP+$da-$investmentCapex)
        }
        $restructuring = Dec $transition[$i]
        if ($year -eq 1) { $restructuring += (Dec $quarter.Restructuring)*$initial.QuarterFraction }
        if ($id -eq 'C' -and $year -lt 5) { $restructuring += (Dec @(10,28,30,16)[$i]) }
        $annualEnv = Dec $remediation[$i]
        if ($stage -ge 3 -and $year -eq 1) { $annualEnv = $annualEnv*$initial.CaseYearFraction+$initial.QuarterEnv*$initial.QuarterFraction }
        $remediationPaid = Smaller $stock.Env $annualEnv
        $pensionPaid = Smaller $stock.Pension (Dec $pensionRunoff[$i])
        $commercialCredit = Smaller $stock.Credit (Dec $creditCollectionExposure[$i])
        $deliveries = if ($id -eq 'F') { Dec $partnerBreak.Prepay[$i] } else { Dec $rules.Prepay[$i] }
        if ($stage -ge 4) { $deliveries = Smaller $deliveries $flows.Rim }
        $offsetUsed = Smaller $stock.Prepaid $deliveries
        $refund = [decimal]0
        if ($id -eq 'F' -and $year -eq $partnerBreak.RefundPeriod) { $refund = Dec $partnerBreak.Refund }
        $wcUse = $flows.WC-$stock.WC
        $productiveNetInvestment = $wcUse+$investmentCapex+$boughtIP-$da
        $interest = $stock.Debt*(Dec $rules.CashCostOfDebt[$i])
        $pretax = $EBIT-$interest
        $taxable = Larger 0 $pretax
        $tax = $normalCashTax*$taxable-(Smaller (Dec $rules.Credit[$i]) ($taxable/[decimal]10))
        $minority = 2*(Discount .02 $i)
        $commonIncome = $pretax-$tax-$minority
        $creditCeiling = (Larger 0 $EBITDA)*(Dec $rules.Refi[$i])+300
        if ($id -eq 'C' -and $year -le 3) { $creditCeiling += 125 }
        $desiredDebtMovement = $initial.L*$productiveNetInvestment-$deferredSale
        if ($variant -eq 'NoBorrow') { $desiredDebtMovement = Smaller 0 $desiredDebtMovement }
        $endDebt = Larger 0 (Smaller $creditCeiling ($stock.Debt+$desiredDebtMovement))
        $borrowed = $endDebt-$stock.Debt
        $otherCash = $boughtIP+$restructuring+$remediationPaid+$pensionPaid+$commercialCredit+
            $offsetUsed+$refund-$deferredSale
        $netOwner = $commonIncome+$da-$investmentCapex-$wcUse-$otherCash+$borrowed
        $periodPV = $netOwner/(Discount $rate $year)
        $explicitPV += $periodPV
        $stock.Capital += $commonIncome-$netOwner-$restructuring+$deferredSale-$bookSold+$transferToOperations
        $stock.Prepaid -= $offsetUsed+$refund
        $stock.Credit -= $commercialCredit
        $stock.Pension -= $pensionPaid
        $stock.Env -= $remediationPaid
        $stock.WC = $flows.WC
        $stock.PPE += $investmentCapex-$physicalDA
        $stock.IP += $boughtIP-$intangibleDA
        $stock.Held -= $bookSold
        $stock.Other += $transferToOperations
        $stock.Debt = $endDebt
        $operatingAssets = $stock.Cash+$stock.WC+$stock.PPE+$stock.IP+$stock.Held+$stock.Other
        $claims = $stock.Debt+$stock.Env+$stock.Pension+$stock.Prepaid+$stock.Credit
        Check $operatingAssets ($claims+$stock.Capital) "$id/$stage/$variant P$year balance"
        [pscustomobject][ordered]@{
            ID=$id; Period=$year; Revenue=$flows.Revenue; Branded=$flows.Brand; Partner=$flows.Partner;
            NewActives=$flows.New; Rim=$flows.Rim; India=$flows.India; OtherRevenue=$flows.Other;
            Manufacturing=$flows.Cost; Selling=$flows.SGA; RD=$flows.RD; SBC=$flows.SBC;
            EBIT=$EBIT; Margin=$EBIT/$flows.Revenue; EBITDA=$EBITDA;
            DA=$da; CashTax=$tax; Interest=$interest; NCI=$minority; NI=$commonIncome;
            Capex=$investmentCapex; WorkingInvestment=$wcUse; OtherInvestment=$otherCash; IPInvestment=$boughtIP;
            AnnualEnv=$remediationPaid; PrepaymentUse=$offsetUsed; Refund=$refund; Borrowing=$borrowed; OwnerCF=$netOwner; PV=$periodPV;
            EndDebt=$stock.Debt; EndWC=$stock.WC; EndPPE=$stock.PPE; EndIP=$stock.IP;
            Assets=$operatingAssets; Claims=$claims; PrepaymentBalance=$stock.Prepaid; OwnerCapital=$stock.Capital;
        }
    }
    $p10 = $schedule[9]
    $gFactor = 1+$maturityGrowth
    $lastEBIT = $p10.EBIT*$gFactor
    $lastInterest = $stock.Debt*(Dec $rules.CashCostOfDebt[-1])
    $effectiveTax = $normalCashTax*(Larger 0 ($lastEBIT-$lastInterest))
    $afterTaxOperations = $lastEBIT*(1-$normalCashTax)
    $matureNetIncome = $lastEBIT-$lastInterest-$effectiveTax-$p10.NCI*$gFactor-12
    $retention = ($maturityGrowth/$rate)*$afterTaxOperations
    $workingCapitalAtMaturity = $stock.WC*$maturityGrowth
    $capexAtMaturity = $p10.Capex*$gFactor
    $DAAtMaturity = $p10.DA*$gFactor
    $intangibleAtMaturity = $p10.IPInvestment*$gFactor
    if ($variant -eq 'PreFade') { $intangibleAtMaturity = $retention-$capexAtMaturity+$DAAtMaturity-$workingCapitalAtMaturity }
    Check ($capexAtMaturity-$DAAtMaturity+$workingCapitalAtMaturity+$intangibleAtMaturity) $retention "$id/$variant terminal capital"
    $incrementalDebt = Smaller ($stock.Debt*$maturityGrowth) ($initial.L*$retention)
    if ($variant -eq 'NoBorrow') { $incrementalDebt = 0 }
    $futureOwner = $matureNetIncome-$retention+$incrementalDebt
    $continuingValue = $futureOwner/($rate-$maturityGrowth)
    $terminalPV = $continuingValue/(Discount $rate 10)
    # Any still-unearned advance is a finite cash claim. It cannot sit in a
    # growing perpetuity, so settle it once in period 11.
    $advancePV = if ($stage -ge 4) { $stock.Prepaid/(Discount $rate 11) } else { [decimal]0 }
    $raw = ($explicitPV+$terminalPV+$initial.Excess-$advancePV)/$valuationShares
    return [pscustomobject]@{
        ID=$id; Value=(Larger 0 $raw); Raw=$raw; ExplicitPV=$explicitPV; TerminalPV=$terminalPV;
        TerminalPVBeforeFiniteClaim=$terminalPV; AdvancePV=$advancePV; TerminalNI=$matureNetIncome; TerminalNOPAT=$afterTaxOperations;
        TerminalInvest=$retention; TerminalBorrow=$incrementalDebt; TerminalCash=$futureOwner; TerminalValue=$continuingValue;
        TerminalRevenue=$p10.Revenue*$gFactor; TerminalEBIT=$lastEBIT; TerminalCapex=$capexAtMaturity;
        TerminalDA=$DAAtMaturity; TerminalWC=$workingCapitalAtMaturity; TerminalIP=$intangibleAtMaturity; Schedule=$schedule;
    }
}

function EvaluateStage([int]$stage,[decimal]$rate,[string]$variant='Base') {
    $stageCases = [ordered]@{}
    $running = [decimal]0
    $totalProbability = [decimal]0
    $ids = @('A','B','C','D','E')
    if ($stage -ge 5) { $ids += 'F' }
    foreach ($id in $ids) {
        $p = if ($id -eq 'F') { $partnerBreak.Probability } else { Dec $cases[$id].Probability }
        if ($id -eq 'A' -and $stage -ge 5) { $p -= $partnerBreak.Probability }
        if ($p -ne ([decimal]0.05*[math]::Round($p/[decimal]0.05,0))) { throw "Invalid probability $p" }
        $totalProbability += $p
        $calculated = IndependentlyValue $id $rate $variant $stage
        $calculated | Add-Member -NotePropertyName Probability -NotePropertyValue $p
        $stageCases[$id] = $calculated
        $running += $p*$calculated.Value
    }
    if ([math]::Abs($totalProbability-1) -gt [decimal]0.000000001) { throw 'Published probabilities do not sum to 1.' }
    return @{ Cases=$stageCases; Weighted=$running }
}

$stages = foreach ($step in 0..5) { EvaluateStage $step $discountRate }
$prior = $stages[0]
$final = $stages[-1]
$discountLow = EvaluateStage 5 ($discountRate-[decimal]0.01)
$discountHigh = EvaluateStage 5 ($discountRate+[decimal]0.01)
$noDebt = EvaluateStage 5 $discountRate 'NoBorrow'
$noFade = EvaluateStage 5 $discountRate 'PreFade'
$oldNoFade = EvaluateStage 0 $discountRate 'PreFade'
foreach ($id in $prior.Cases.Keys) {
    $exported = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv') | Where-Object ID -eq $id
    Check $prior.Cases[$id].Raw ([decimal]$exported.Unfloored) "$id original unfloored value"
    Check $oldNoFade.Cases[$id].Value ([decimal]$exported.PreFade) "$id original pre-fade value"
    if ($id -ne 'D') {
        $sourceTerminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv') | Where-Object ID -eq $id
        Check $prior.Cases[$id].TerminalInvest ([decimal]$sourceTerminal.TerminalInvestment) "$id original terminal reinvestment"
        Check $prior.Cases[$id].Schedule[4].Revenue ([decimal]$exported.PeriodFive) "$id original P5 sales"
        Check $prior.Cases[$id].Schedule[9].Revenue ([decimal]$exported.PeriodTen) "$id original P10 sales"
    }
}

$comparison = foreach ($id in $final.Cases.Keys) {
    $baseCase = $final.Cases[$id]
    [pscustomobject][ordered]@{
        ID=$id; Earlier=$prior.Cases[$id].Value; OriginalIndependent=$prior.Cases[$id].Value;
        Final=$baseCase.Value; Raw=$baseCase.Raw; Probability=$baseCase.Probability;
        Less100=$discountLow.Cases[$id].Value; Plus100=$discountHigh.Cases[$id].Value;
        NoBorrow=$noDebt.Cases[$id].Value; PreFade=$noFade.Cases[$id].Value;
        P5=$(if ($baseCase.Schedule) { $baseCase.Schedule[4].Revenue });
        P10=$(if ($baseCase.Schedule) { $baseCase.Schedule[9].Revenue });
    }
}
$stepRows = foreach ($number in 0..($stages.Count-1)) {
    $step = $stages[$number]
    [pscustomobject][ordered]@{ Stage=$number; Weighted=$step.Weighted; A=$step.Cases.A.Value;
        B=$step.Cases.B.Value; C=$step.Cases.C.Value; D=$step.Cases.D.Value; E=$step.Cases.E.Value;
        F=$step.Cases.F.Value; CRaw=$step.Cases.C.Raw }
}
$grade = [decimal]0
$objects = foreach ($id in $final.Cases.Keys) {
    $result = $final.Cases[$id]
    $name = if ($id -eq 'F') { $partnerBreak.Name } else { $cases[$id].Name }
    $printed = [math]::Round($result.Value,2,[MidpointRounding]::AwayFromZero)
    $grade += $result.Probability*$printed
    [ordered]@{ name=$name; probability=$result.Probability; fair_value=$printed }
}
$outcomeJson = ConvertTo-Json -InputObject @($objects) -Depth 3
if ([math]::Round($grade,2) -ne [math]::Round($final.Weighted,2)) { throw 'Weighted printed-table and model values differ at the cent.' }
$decoded = ConvertFrom-Json -InputObject $outcomeJson
$roundTrip = @($decoded)
Check $roundTrip.Count $objects.Count 'JSON object count'
for ($index=0; $index -lt $objects.Count; $index++) {
    $item = $roundTrip[$index]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $item.name -ne $objects[$index].name) { throw 'JSON table mismatch' }
    Check ([decimal]$item.probability) $objects[$index].probability 'JSON probability'
    Check ([decimal]$item.fair_value) $objects[$index].fair_value 'JSON value'
}
$comparison | Format-List | Out-String
$stepRows | Format-Table -AutoSize | Out-String
'Printed-table weight {0:F6}, weighted fair value {1:F2}, underlying unrounded {2:F6}' -f $grade,$grade,$final.Weighted
$outcomeJson
if ($Export) {
    $comparison | Export-Csv '03-refute-values.csv' -NoTypeInformation
    $stepRows | Export-Csv '03-refute-steps.csv' -NoTypeInformation
    $prior.Cases.Values | ForEach-Object { $_.Schedule } | Where-Object { $_ } | Export-Csv '03-refute-original-annual.csv' -NoTypeInformation
    $final.Cases.Values | ForEach-Object { $_.Schedule } | Where-Object { $_ } | Export-Csv '03-refute-annual.csv' -NoTypeInformation
    $final.Cases.Values | Select-Object -Property * -ExcludeProperty Schedule | Export-Csv '03-refute-terminal.csv' -NoTypeInformation
    $outcomeJson | Set-Content -LiteralPath '03-refute-validated-outcomes.json' -Encoding utf8
}
