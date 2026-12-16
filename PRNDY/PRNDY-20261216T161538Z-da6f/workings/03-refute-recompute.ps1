[CmdletBinding()]
param([switch]$Save)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-refute-drivers.ps1')

# Filed history and original as-of judgments in EURm. The separate input file contains
# scenario assumptions only. No model schedules or valuation code are used as inputs.
$UsdPerEuro = 1.0704d
$Rate = 0.0484d + 0.0462d
$Growth = 0.020d
$ProposedR = 0.110d
$FiscalSales = @(2584d,3920d,2900d)
$PriorH1 = @(1400d,2181d,1672d)
$PriorQ1 = @(641d,991d,752d)
$CurrentQ1 = @(573d,976d,685d)
$GrossProfit = @(1587d,2172d,1736d)
$GrossAfterPromotion = @(1104d,1679d,1303d)
$RecurringProfit = @(659d,1074d,690d)
$PoolGeography = @(0,0,0,0,1,1,1,1,2,2,1,2)
$PoolAllocation = @(0.59d,0.025d,0.35d,0.035d,0.304d,0.175d,0.453d,0.06d,0.935d,0.057d,0.008d,0.008d)
$FinalVolumesB = @(
    '0.5 1.2 1.3 1.4 2 2 0 12 0.9','56 51 45 40 34 27 0 29 6',
    '0.6 1.4 1.6 1.7 2.2 2.2 0 11.5 0.7','2.5 3.5 3.5 3.5 3.5 3.5 0 14 1.6',
    '6.5 7 7 7 7.2 6.8 0 16.5 2.2','-6 -0.5 2 2.5 4 4 0 13.5 0.3',
    '2.2 2.4 2.5 2.6 3.2 3.2 0 12 1.1','3.5 4.5 4.5 4.5 4.5 4.5 0 16 1.8',
    '0.5 0.7 0.9 1.1 1.7 1.8 0 12 0.8','3.5 4.5 4.5 4.5 4.5 4.5 0 16 1.8'
)
$ExtraFormatVolume = @{
    A=@('7 7 6 5 5 4 0 12 2','6 6 5 5 4 4 0 12 2')
    B=@('43 41 38 34 29 23 0 22 5','48 44 40 35 29 23 0 25 5')
    C=@('3 3 2 2 1.5 1.5 0 5 0.7','3 3 2 2 1.5 1.5 0 5 0.7')
}
$CycleReserve = @{ A=0.0065d; B=0.0075d; C=0.0025d }
$TaxBenefitEur = @(34d,30d,26d,22d,18d,14d,10d,7d,4d,0d)
$PriceAdjustment = -0.0025d
$PromotionAdjustment = 0.003d
$InterestAdjustment = 0.0015d
$MinorityFraction = 0.029d
$StubFreeCash = 440d
$ScripFraction = 0.50d
$ScripMaxOrdinary = 9.730289d
$FiledScripIssue = 6.134142d
$FiledFinalDividendCash = 218.75837864d
$NormalCouponFirst = 750d*0.05625d
$NormalCouponSecond = 750d*0.06125d
$ResetCoupon = 750d*0.06d
$Rounding = 0.000001d

function PvFactor([decimal]$DiscountRate, [int]$Years) {
    $factor = 1d
    for ($p=1; $p -le $Years; $p++) { $factor *= 1d+$DiscountRate }
    return 1d/$factor
}

function AddAmounts($Amounts) {
    $total = 0d
    foreach ($number in $Amounts) { $total += [decimal]$number }
    $total
}

function ReadRate([string]$Path, [int]$Index) {
    [decimal]::Parse($Path.Split(' ')[$Index], [Globalization.CultureInfo]::InvariantCulture)*0.01d
}

function CheckClose([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([Math]::Abs($Actual-$Expected) -gt $Rounding) { throw "$Label failed: $Actual versus $Expected" }
}

CheckClose (121d*(PvFactor 0.10d 2)) 100d 'Known compound-discount check'

$IssuedOrdinary = 252.269195d
$TreasuryProxy = 0.397608d
$AwardDilution = 0.578172d
$ExistingDilutedOrdinary = $IssuedOrdinary-$TreasuryProxy+$AwardDilution
$OriginalADRs = 5d*($ExistingDilutedOrdinary+$ScripMaxOrdinary*$ScripFraction)
$DilutedADRs = 5d*($ExistingDilutedOrdinary+$FiledScripIssue)
$CashBeforeFinalDividend = 1993d+$StubFreeCash-592d+(742.695d+740.9325d-1221d-286d)
$OriginalCash = $CashBeforeFinalDividend-592d*(1d-$ScripFraction)
$TreasuryCash = $CashBeforeFinalDividend-$FiledFinalDividendCash
$MinimumCash = 9404d*0.04d
$TrappedCash = 371d
$FinancialHoldings = 694d+63d
$PensionClaim = 216d
$PensionSurplus = 138d
$StartDebt = 12217d+449d-1219.4d-280.6d
$JuneBorrowings = 12217d+449d
$JuneCapital = (16540d+$JuneBorrowings)+(592d+$PensionClaim)-(1993d-$MinimumCash+$FinancialHoldings+$PensionSurplus)
$DebtFraction = $JuneBorrowings/$JuneCapital
$Bridge = $TreasuryCash-$MinimumCash-$TrappedCash+$FinancialHoldings-$PensionClaim
$OriginalBridge = $OriginalCash-$MinimumCash-$TrappedCash+$FinancialHoldings-$PensionClaim
$JuneTrade = (8470d-7204d)+1372d+476d-2578d-(1522d-592d)
$StartAging = 7204d+100d
$StartPPE = 4187d+50d
$StartOther = $JuneCapital-$JuneTrade-7204d-4187d
$IssueDate = [datetime]'2026-10-28'
$FirstPayment = [datetime]'2027-01-28'
$ReferenceStart = [datetime]'2026-01-28'
$ShortPeriodDays = [decimal]($FirstPayment-$IssueDate).Days
$ReferenceDays = [decimal]($FirstPayment-$ReferenceStart).Days
$ShortCoupon = $NormalCouponFirst*$ShortPeriodDays/$ReferenceDays

function Reconstruct($Case, [decimal]$DiscountRate, [bool]$CouponTiming, [bool]$RemoveReturnPremium, [string]$Sensitivity, [bool]$UseFiledScrip) {
    $caseId = $Case.Id
    $start = [datetime]'2026-12-16'
    $firstQ2Close = [datetime]'2026-12-31'
    $daysInFourthCalendarQuarter = 92d
    $lateDays = [decimal]($firstQ2Close-$start).Days
    $earlyDays = $daysInFourthCalendarQuarter-$lateDays
    $lastSixMonths = [decimal[]]::new(3)
    $wholeFY27 = [decimal[]]::new(3)
    $bridgeSales = [decimal[]]::new(3)
    for ($region=0; $region -lt 3; $region++) {
        $priorQuarter2 = $PriorH1[$region]-$PriorQ1[$region]
        $currentQuarter2 = $priorQuarter2*(1d+$Case.Q2Vol[$region])*(1d+$Case.Q2Price[$region])
        $lastSixMonths[$region] = ($FiscalSales[$region]-$PriorH1[$region])*(1d+$Case.H2Vol[$region])*(1d+$Case.H2Price[$region])
        $wholeFY27[$region] = $CurrentQ1[$region]+$currentQuarter2+$lastSixMonths[$region]
        $nextQ1 = $CurrentQ1[$region]*(1d+$Case.Q128Vol[$region])*(1d+$Case.H128Price[$region])
        $nextQ2 = $currentQuarter2*(1d+$Case.Q228Vol[$region])*(1d+$Case.H128Price[$region])
        $bridgeSales[$region] = $lastSixMonths[$region]+$nextQ1+
            ($lateDays*$currentQuarter2+$earlyDays*$nextQ2)/$daysInFourthCalendarQuarter
    }
    $volumeRows = @($Case.Vol)
    if ($caseId -eq 'B') { $volumeRows = @($FinalVolumesB) }
    $volumeRows += $ExtraFormatVolume[$caseId]
    $bucketSales = [decimal[]]::new(12)
    for ($bucket=0; $bucket -lt $bucketSales.Length; $bucket++) {
        $bucketSales[$bucket] = $bridgeSales[$PoolGeography[$bucket]]*$PoolAllocation[$bucket]
    }

    $debt = $StartDebt
    $trade = $JuneTrade
    $aging = $StartAging
    $fixedAssets = $StartPPE
    $otherAssets = $StartOther
    $capital = $trade+$aging+$fixedAssets+$otherAssets
    $equity = $capital-$debt
    $revenueYearBefore = 0d
    $inflationIndex = 1d
    $priceEffect = 1d
    $preFade = $null
    $periodRows = foreach ($year in 1..10) {
        $i = $year-1
        $inflationIndex *= 1.02d
        if ($year -ge 2) {
            if ($year -eq 8) {
                for ($bucket=0; $bucket -lt 12; $bucket++) { $bucketSales[$bucket] *= 0.92d }
            } else {
                $priceOffset = $PriceAdjustment
                if ($year -eq 10) { $priceOffset *= 0.60d }
                $priceEffect *= 1d+$priceOffset
                $price = (ReadRate $Case.Price ($i-1))+$priceOffset
                $tradeFill = ReadRate $Case.Trade ($i-1)
                for ($bucket=0; $bucket -lt 12; $bucket++) {
                    $bucketPrice = $price
                    if ($bucket -in @(1,10,11)) { $bucketPrice -= 0.0075d }
                    if ($bucket -in @(3,4,7,9)) { $bucketPrice += 0.004d }
                    if ($bucket -eq 5 -and $caseId -eq 'C') { $bucketPrice -= 0.010d }
                    $volume = ReadRate $volumeRows[$bucket] ($i-1)
                    $bucketSales[$bucket] = $bucketSales[$bucket]*(1d+$bucketPrice)*(1d+$volume)*(1d+$tradeFill)
                }
            }
        }
        $sales = [decimal[]]::new(3)
        for ($bucket=0; $bucket -lt 12; $bucket++) { $sales[$PoolGeography[$bucket]] += $bucketSales[$bucket] }
        $revenue = AddAmounts $sales
        if ($year -eq 8) { CheckClose ($revenue/$revenueYearBefore) 0.92d "$caseId P8 sales contraction" }

        $groupGross = $groupPromotion = $groupStructure = 0d
        $annualRecovery = ReadRate $Case.Gross $i
        if ($year -eq 10) { $annualRecovery -= $CycleReserve[$caseId] }
        $grossLift = $annualRecovery+(1d-1d/$priceEffect)*0.25d
        $promoLift = (ReadRate $Case.Promo $i)+$PromotionAdjustment*$year/10d
        $fixedUplift = ReadRate $Case.FixedUplift $i
        $retainedSaving = 0.047d
        if ($caseId -eq 'C') { $retainedSaving -= 0.010d }
        $remainingStructure = 1d-$retainedSaving*[Math]::Min(1d,$year/3d)
        for ($region=0; $region -lt 3; $region++) {
            $promoBase = $GrossProfit[$region]-$GrossAfterPromotion[$region]
            $structureBase = $GrossAfterPromotion[$region]-$RecurringProfit[$region]-13d*$FiscalSales[$region]/9404d
            $formatIndex = @(1,10,11)[$region]
            $formatDilution = 0.14d*($bucketSales[$formatIndex]-$PoolAllocation[$formatIndex]*$sales[$region])
            $groupGross += ($GrossProfit[$region]/$FiscalSales[$region]+$grossLift)*$sales[$region]-$formatDilution
            if ($region -eq 0 -and $year -eq 1) { $groupGross -= $sales[$region]*0.0015d }
            $groupPromotion += ($promoBase/$FiscalSales[$region]+$promoLift)*$sales[$region]
            $groupStructure += $remainingStructure*$structureBase*(0.55d*$inflationIndex+0.45d*$sales[$region]/$FiscalSales[$region])+
                $fixedUplift*$sales[$region]
        }
        $sbc = 0.0022d*$revenue
        $reorg = (ReadRate $Case.Restructure $i)*$revenue
        $operatingProfit = $groupGross-$groupPromotion-$groupStructure-$sbc-$reorg
        $capex = $revenue*(ReadRate $Case.Capex $i)
        $da = $revenue*(ReadRate $Case.Da $i)
        $newTrade = $revenue*(ReadRate $Case.TradeWC $i)
        $newAging = $aging+$revenue*(ReadRate $Case.Aging $i)
        $extraInvestment = $revenue*(ReadRate $Case.Other $i)
        if ($year -eq 5) {
            $preFade = @($operatingProfit,$capex,$da,$newTrade,$newAging | ForEach-Object { $_/$revenue })
        }
        if ($year -gt 5 -and $Sensitivity -eq 'HoldP5') {
            $operatingProfit = $revenue*$preFade[0]
            $capex = $revenue*$preFade[1]
            $da = $revenue*$preFade[2]
            $newTrade = $revenue*$preFade[3]
            $newAging = $revenue*$preFade[4]
        }
        $borrowingRate = (ReadRate $Case.Interest $i)+$InterestAdjustment
        $interest = $debt*$borrowingRate
        $taxRate = ReadRate $Case.Tax $i
        $cashTax = ($operatingProfit-$interest)*$taxRate-$TaxBenefitEur[$i]
        $netToAll = $operatingProfit-$interest-$cashTax
        $minority = [Math]::Max(0d,$netToAll*$MinorityFraction)
        $firstCoupon = if ($year -ge 7) { $ResetCoupon } else { $NormalCouponFirst }
        $secondCoupon = if ($year -ge 9) { $ResetCoupon } else { $NormalCouponSecond }
        $hybridAccrual = $firstCoupon+$secondCoupon
        $cashCoupon = $hybridAccrual
        if ($year -eq 1 -and $CouponTiming) { $cashCoupon = $ShortCoupon+$secondCoupon }
        $common = $netToAll-$minority-$hybridAccrual
        $normalizedCashEarnings = $common+$hybridAccrual-$cashCoupon

        $wcCash = $newTrade+$newAging-$trade-$aging
        $investment = $capex-$da+$wcCash+$extraInvestment
        $principalFlow = $DebtFraction*$investment
        if ($Sensitivity -eq 'NoBorrow') { $principalFlow = 0d }
        $cashToOwner = $normalizedCashEarnings-$investment+$principalFlow
        $debt += $principalFlow
        $fixedAssets += $capex-$da
        $otherAssets += $extraInvestment
        $trade = $newTrade
        $aging = $newAging
        $capital = $fixedAssets+$otherAssets+$trade+$aging
        $equity += $normalizedCashEarnings-$cashToOwner
        CheckClose $capital ($equity+$debt) "$caseId balance sheet at P$year"
        $discountFactor = PvFactor $DiscountRate $year
        $revenueYearBefore = $revenue
        [pscustomobject]@{
            ID=$caseId; Period=$year; Revenue=$revenue*$UsdPerEuro; EBIT=$operatingProfit*$UsdPerEuro
            Margin=$operatingProfit/$revenue; DA=$da*$UsdPerEuro; Capex=$capex*$UsdPerEuro
            TradeWC=$trade*$UsdPerEuro; Aging=$aging*$UsdPerEuro; WCInvestment=$wcCash*$UsdPerEuro
            OtherInvestment=$extraInvestment*$UsdPerEuro; NetInvestment=$investment*$UsdPerEuro
            Interest=$interest*$UsdPerEuro; InterestRate=$borrowingRate; TaxRate=$taxRate; Tax=$cashTax*$UsdPerEuro
            HybridAccrual=$hybridAccrual*$UsdPerEuro; HybridCash=$cashCoupon*$UsdPerEuro; NCI=$minority*$UsdPerEuro
            CommonEarnings=$common*$UsdPerEuro; CashNI=$normalizedCashEarnings*$UsdPerEuro
            Borrowing=$principalFlow*$UsdPerEuro; Debt=$debt*$UsdPerEuro
            Capital=$capital*$UsdPerEuro; Equity=$equity*$UsdPerEuro
            Discount=$discountFactor; OwnerCF=$cashToOwner*$UsdPerEuro; PV=$cashToOwner*$UsdPerEuro*$discountFactor
        }
    }
    $last = $periodRows[-1]
    $nextSales = $last.Revenue*(1d+$Growth)
    $nextOperating = $nextSales*$last.Margin
    $nextNOPAT = $nextOperating*(1d-$last.TaxRate)
    $incrementalReturn = $DiscountRate
    if ($caseId -in @('A','B') -and !$RemoveReturnPremium) { $incrementalReturn = $ProposedR }
    $terminalInterest = $last.Debt*$last.InterestRate
    $terminalIncome = ($nextOperating-$terminalInterest)*(1d-$last.TaxRate)*(1d-$MinorityFraction)-$last.HybridCash
    $totalTerminalInvestment = $nextNOPAT*$Growth/$incrementalReturn
    $terminalLoan = $totalTerminalInvestment*$DebtFraction
    if ($Sensitivity -eq 'NoBorrow') { $terminalLoan = 0d }
    $terminalOwnerCF = $terminalIncome-$totalTerminalInvestment+$terminalLoan
    $exitValue = $terminalOwnerCF/($DiscountRate-$Growth)
    $exitPV = $exitValue*(PvFactor $DiscountRate 10)
    $explicitPV = AddAmounts $periodRows.PV
    $bridgeUsed = if ($UseFiledScrip) { $Bridge } else { $OriginalBridge }
    $sharesUsed = if ($UseFiledScrip) { $DilutedADRs } else { $OriginalADRs }
    $rawValue = ($explicitPV+$exitPV+$bridgeUsed*$UsdPerEuro)/$sharesUsed
    [pscustomobject]@{
        ID=$caseId; Name=$Case.Name; Probability=$Case.Probability; R=$incrementalReturn
        Value=[Math]::Max(0d,$rawValue); Unfloored=$rawValue; FY27=(AddAmounts $wholeFY27)*$UsdPerEuro
        Target5=$Case.Target5; Target10=$Case.Target10; Revenue5=$periodRows[4].Revenue; Revenue10=$last.Revenue
        ExplicitPV=$explicitPV; TerminalPV=$exitPV; TerminalValue=$exitValue; TerminalNOPAT=$nextNOPAT
        TerminalCommonNI=$terminalIncome; TerminalNetInvestment=$totalTerminalInvestment; TerminalLoan=$terminalLoan
        TerminalOwnerCF=$terminalOwnerCF; Schedule=$periodRows
    }
}

function Reconstruct-Distress([decimal]$DiscountRate, [bool]$UseFiledScrip) {
    $recoveringAssets = @(
        @(7204d,0.65d),@(1266d,0.58d),@(1372d,0.82d),@(476d,0.40d),
        @(3846d,0.50d),@(18000d,0.33d),@(1523d,0d),@(138d,0d),
        @(242d,0.50d),@(757d,0.65d),@(139d,0.25d)
    )
    $cashUsed = if ($UseFiledScrip) { $TreasuryCash } else { $OriginalCash }
    $sharesUsed = if ($UseFiledScrip) { $DilutedADRs } else { $OriginalADRs }
    $recovered = $cashUsed-$TrappedCash
    foreach ($asset in $recoveringAssets) { $recovered += $asset[0]*$asset[1] }
    $claim = 2578d+930d+194d+125d+216d+330d
    $shortfall = $recovered*(1d-0.055d)-$claim-$StartDebt-1500d
    $unfloored = $shortfall*$UsdPerEuro*(PvFactor $DiscountRate 5)/$sharesUsed
    [pscustomobject]@{
        ID='D'; Name='Creditor Restructuring'; Probability=0.05d; Value=[Math]::Max(0d,$unfloored)
        Unfloored=$unfloored; DistressProceeds=$recovered*$UsdPerEuro; DistressResidual=$shortfall*$UsdPerEuro
    }
}

function Portfolio([decimal]$DiscountRate,[bool]$CouponTiming,[bool]$RemoveReturnPremium,[string]$Sensitivity,[bool]$UseFiledScrip) {
    $results = @(foreach ($case in $Cases) { Reconstruct $case $DiscountRate $CouponTiming $RemoveReturnPremium $Sensitivity $UseFiledScrip })
    $results += Reconstruct-Distress $DiscountRate $UseFiledScrip
    $probability = AddAmounts $results.Probability
    if ([Math]::Abs($probability-1d) -gt 0.000000001d) { throw 'Unbalanced probabilities.' }
    foreach ($result in $results) {
        $p = $result.Probability
        if ($p -lt 0d -or $p -gt 1d -or
            ($p -ge 0.10d -and ($p*20d)%1d -ne 0d) -or ($p*100d)%1d -ne 0d) { throw 'Invalid probability step.' }
    }
    $weighted = AddAmounts $(foreach ($result in $results) { $result.Probability*$result.Value })
    [pscustomobject]@{ Results=$results; Weighted=$weighted }
}

$reproduced = Portfolio $Rate $false $false 'Base' $false
$timing = Portfolio $Rate $true $false 'Base' $false
$terminalChange = Portfolio $Rate $true $true 'Base' $false
$corrected = Portfolio $Rate $true $true 'Base' $true
$minus = Portfolio ($Rate-0.01d) $true $true 'Base' $true
$plus = Portfolio ($Rate+0.01d) $true $true 'Base' $true
$noBorrow = Portfolio $Rate $true $true 'NoBorrow' $true
$holdRatios = Portfolio $Rate $true $true 'HoldP5' $true

# The old published values enter only at the comparison stage.
$Published = @(15.794689186283788473597919232d,16.75909783996753635427185709d,5.8792218822172339039671897229d,0d)
$reconciliation = for ($i=0; $i -lt 4; $i++) {
    $base = $reproduced.Results[$i]
    $new = $corrected.Results[$i]
    CheckClose $base.Value $Published[$i] "$($new.ID) reproduced value"
    [pscustomobject]@{
        ID=$new.ID; Name=$new.Name; Probability=$new.Probability; Published=$Published[$i]
        Recomputed=$base.Value; CouponOnly=$timing.Results[$i].Value; WithTerminalChange=$terminalChange.Results[$i].Value
        Corrected=$new.Value; Unfloored=$new.Unfloored
        Minus100=$minus.Results[$i].Value; Plus100=$plus.Results[$i].Value
        NoBorrow=$noBorrow.Results[$i].Value; HoldRatios=$holdRatios.Results[$i].Value
    }
}
$printedWeighted = AddAmounts $(foreach ($row in $reconciliation) {
    $row.Probability*[decimal]::Round($row.Corrected,2)
})
# These consecutive runs isolate each finding before rounding any outcome.
$changeRuns = @(
    @{ Finding='F1'; Before=$reproduced; After=$timing }
    @{ Finding='F2'; Before=$timing; After=$terminalChange }
    @{ Finding='F3'; Before=$terminalChange; After=$corrected }
)
$changeLog = foreach ($change in $changeRuns) {
    foreach ($index in 0..3) {
        $before = $change.Before.Results[$index]
        $after = $change.After.Results[$index]
        if ($before.Unfloored -ne $after.Unfloored -or $before.Probability -ne $after.Probability) {
            [pscustomobject]@{
                Finding=$change.Finding; ID=$after.ID; ProbabilityBefore=$before.Probability
                ProbabilityAfter=$after.Probability; Before=$before.Value; After=$after.Value
                UnflooredBefore=$before.Unfloored; UnflooredAfter=$after.Unfloored
            }
        }
    }
}
foreach ($row in $reconciliation | Where-Object { $_.Published -ne $_.Corrected }) {
    if ($row.ID -notin $changeLog.ID) { throw "$($row.ID) is missing from the change log." }
}
# The requested conclusion is computed from the cent-rounded outcome table.
# Print the full-precision result separately so a cent of rounding can be traced.
$weightedEarly = foreach ($period in 1..2) {
    $revenue = $earnings = $cashEarnings = 0d
    foreach ($case in $corrected.Results | Where-Object ID -ne 'D') {
        $row = $case.Schedule[$period-1]
        $revenue += $case.Probability*$row.Revenue
        $earnings += $case.Probability*$row.CommonEarnings
        $cashEarnings += $case.Probability*$row.CashNI
    }
    [pscustomobject]@{
        Period=$period; Series='Weighted contribution, excluding unmodeled D'; Revenue=$revenue; NetIncome=$earnings; EPS=$earnings/$DilutedADRs
        CashBasisNI=$cashEarnings
    }
    [pscustomobject]@{
        Period=$period; Series='Conditional on going concern'; Revenue=$revenue/0.95d
        NetIncome=$earnings/0.95d; EPS=$earnings/(0.95d*$DilutedADRs); CashBasisNI=$cashEarnings/0.95d
    }
    $a = $corrected.Results[0].Schedule[$period-1]
    [pscustomobject]@{
        Period=$period; Series='Brand Recovery'; Revenue=$a.Revenue
        NetIncome=$a.CommonEarnings; EPS=$a.CommonEarnings/$DilutedADRs; CashBasisNI=$a.CashNI
    }
}

$historical = @(
    [pscustomobject]@{ FY=2022; BookCapital=16253d+8657d; RecurringEBIT=3024d; Tax=0.25d }
    [pscustomobject]@{ FY=2023; BookCapital=16715d+10273d; RecurringEBIT=3348d; Tax=0.22d }
)
$peakEndBook = $historical[1].RecurringEBIT*(1d-$historical[1].Tax)/$historical[1].BookCapital
$peakAverageBook = $historical[1].RecurringEBIT*(1d-$historical[1].Tax)/(($historical[0].BookCapital+$historical[1].BookCapital)/2d)

'Known calculation 121 / 1.10 / 1.10 = 100'
[pscustomobject]@{
    DiscountRate=$Rate; Shares=$DilutedADRs; OriginalShares=$OriginalADRs; LatestDebtFraction=$DebtFraction
    OpenCash=$TreasuryCash*$UsdPerEuro
    OpenDebt=$StartDebt*$UsdPerEuro; NetBridge=$Bridge*$UsdPerEuro; FY23ReturnEnd=$peakEndBook; FY23ReturnAverage=$peakAverageBook
    CouponDays=$ShortPeriodDays; ReferenceDays=$ReferenceDays; ShortCouponEUR=$ShortCoupon
    P1HybridAccrual=($NormalCouponFirst+$NormalCouponSecond)*$UsdPerEuro
    P1HybridCash=($ShortCoupon+$NormalCouponSecond)*$UsdPerEuro
    ReproducedWeighted=$reproduced.Weighted; TimingWeighted=$timing.Weighted; TerminalChangeWeighted=$terminalChange.Weighted
    CorrectedWeighted=$corrected.Weighted
    WeightedFromPrinted=$printedWeighted
} | Format-List | Out-String
$reconciliation | Format-List | Out-String
$changeRuns | ForEach-Object {
    [pscustomobject]@{ Finding=$_.Finding; WeightedEffect=$_.After.Weighted-$_.Before.Weighted }
} | Format-Table -AutoSize | Out-String
$corrected.Results | Select-Object * -ExcludeProperty Schedule | Format-List | Out-String
$weightedEarly | Format-Table -AutoSize | Out-String -Width 200

if ($Save) {
    $reconciliation | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $changeLog | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv') -NoTypeInformation
    $weightedEarly | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-early-model.csv') -NoTypeInformation
    $corrected.Results | Select-Object * -ExcludeProperty Schedule |
        Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
    $(foreach ($result in $corrected.Results | Where-Object ID -ne 'D') { $result.Schedule }) |
        Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-forecast.csv') -NoTypeInformation
}
