$ErrorActionPreference = 'Stop'
$treasury = [decimal]0.0493
$premium = [decimal]0.0462
$precedingPremium = [decimal]0.0441
$valuationDate = [datetime]'2026-11-30'
$shares = [decimal]0.613125724 # Billions of Class A economic equivalents.
$minimumCash = [decimal]1.5
$reserveRate = [decimal]0.025
$federal = [decimal]0.21
$stateForeign = [decimal]0.03
$cashTaxFloor = [decimal]0.0015
$nolLimit = [decimal]0.80
$interestLimit = [decimal]0.30
$taxLossRecognition = [decimal]0.50
$startingNol = [decimal]4.3
$startingCredit = [decimal]0.0315
$loanAdvance = [decimal]0.85
$preFadePeriod = 5
$legacyDepreciation = [decimal[]]@(.13,.16,.17,.17,.15,.13,.06,.02,.01,0)
$newAssetShares = [decimal[]]@(.70,.20,.10)
$newAssetYears = [int[]]@(6,10,4)
$midperiodConvention = [decimal]0.50
$historical = @{ Ebit2025=-0.046; Debt2025=21.373; Debt2024=7.926; Lease2025=0.254; Lease2024=0.092; Preferred2024=1.722
    Equity2025=3.335; Equity2024=-0.414; Cash2025=3.161; Cash2024=1.361; Strategic2025=0.117; Strategic2024=0.102 }
$adobe = @{ Ebit2025=8.706; Debt2025=6.210; Debt2024=5.628; Equity2025=11.623; Equity2024=14.105 }

# September 30 consolidated filing, USD billions. The debt basis adds back issuance discounts.
$sep = [ordered]@{
    Cash=4.184; Restricted=2.282; Ppe=56.778; Intangibles=0.233; Goodwill=1.101; OtherAssets=2.764
    LeaseAsset=18.922; LeaseLiability=18.697; ReceivablesPrepaids=5.217; TradeAccruals=8.569
    DeferredRevenue=10.002; OtherCurrent=2.015; OtherLong=0.319; DeferredTax=0.332
    FaceDebt=47.505; BookDebt=46.873; FinanceLease=0.649; Equity=4.025; Strategic=0.356
    StrategicVIE=0.098; CIP=9.339; Receivables=4.280; Prepaids=0.937
}
$strategicRecovery = [decimal]0.50

# Q3 slides and call. October and November operating balances are unreported.
$outlook = [ordered]@{
    FiscalRevenue=13.15; NineMonthRevenue=8.314; DecemberArr=20.5; FullYearAdjEbit=1.325
    YtdAdjEbit=0.528; Q4Sbc=0.165; Q4AcquiredAmort=0.011; Q4Transaction=0.001
    Q4Interest=1.10; FullYearCapex=38.0; NineMonthDeployments=30.7; Q4CipAllowance=0.50
    Site=0.300; Engineering=0.075; Sales=0.0175; General=0.040; DecemberOther=0.09
}
$bridge = [ordered]@{
    ReceivablesPrepaids=0.70; TradeAccruals=0.35; DeferredRevenue=1.80; Other=0.18; NetDebt=2.80
}

# FY27 overrides anchor period 1. Later volumes are annual average billable GW.
# Price is USD bn per GW annually. Workflow is separately monetized revenue only.
# Site is a percentage of compute sales. Other expenses use total revenue.
$paths = [ordered]@{
    W1 = @{
        Name='Workflow Adoption'; Probability=0.10; G=0.03; PremiumReturn=0.13; Eligible=0.72; FirstCredit=12
        GW=@(1.94,2.72,3.52,4.30,4.99,5.55,5.99,6.33,6.60,6.80)
        Price=@(13,14,14.5,14.5,14.4,14.2,14,13.9,13.8,13.75)
        Workflow=@(0.7,2,4,7,10.5,14.2,18,21.5,24.5,27.5)
        Site=@(.325,.310,.302,.296,.293,.290,.289,.288,.288,.288)
        Eng=@(.075,.075,.075,.075,.074,.073,.072,.070,.070,.070)
        Sales=@(.021,.024,.027,.029,.031,.031,.032,.032,.032,.032)
        General=@(.045,.041,.039,.037,.036,.034,.033,.033,.033,.033)
        Sbc=@(.035,.034,.034,.034,.034,.034,.034,.033,.033,.033)
        Capex=@(36,34,33,31,32,34,37,39,40)
        Retirement=@(0,1,2,3,4,4,4,3,2,1)
        AR=@(.28,.27,.26,.25,.24,.235,.23,.225,.22,.22)
        Trade=@(.28,.25,.23,.21,.19,.175,.16,.15,.14,.14)
        Deposits=@(.51,.47,.41,.35,.31,.27,.24,.21,.19,.19)
        Other=@(.035,.035,.030,.027,.023,.020,.017,.014,.012,.010)
        Rate=@(.088,.086,.083,.080,.077,.074,.072,.070,.0685,.0675)
    }
    W2 = @{
        Name='Scarce Capacity'; Probability=0.40; G=0.025; PremiumReturn=0; Eligible=0.75; FirstCredit=14
        GW=@(1.92,2.68,3.40,4.02,4.50,4.84,5.09,5.30,5.49,5.67)
        Price=@(13,14.8,15.6,15.7,15.4,15,14.7,14.45,14.25,14.10)
        Workflow=@(0,0,0,0,0,0,0,0,0,0)
        Site=@(.325,.297,.267,.259,.255,.260,.272,.286,.296,.300)
        Eng=@(.074,.070,.064,.061,.059,.059,.059,.060,.060,.060)
        Sales=@(.020,.020,.019,.018,.018,.018,.019,.020,.020,.020)
        General=@(.044,.039,.035,.033,.033,.033,.034,.034,.035,.035)
        Sbc=@(.035,.032,.030,.027,.026,.025,.025,.025,.025,.025)
        Capex=@(37,34,32,29,27,26,34,39,38)
        Retirement=@(0,2,4,6,8,8,8,5,3,2)
        AR=@(.277,.265,.25,.24,.235,.23,.23,.23,.23,.23)
        Trade=@(.285,.26,.24,.22,.20,.18,.165,.155,.15,.15)
        Deposits=@(.58,.52,.46,.40,.35,.32,.29,.26,.24,.24)
        Other=@(.045,.040,.035,.030,.025,.020,.017,.015,.013,.012)
        Rate=@(.090,.089,.085,.082,.079,.076,.0745,.0735,.0725,.0725)
    }
    W3 = @{
        Name='Competitive Compute'; Probability=0.25; G=0.020; PremiumReturn=0; Eligible=0.55; FirstCredit=8
        GW=@(1.86,2.42,2.85,3.16,3.42,3.64,3.82,3.98,4.11,4.23)
        Price=@(12.8,13.4,13.4,13.2,13,12.75,12.55,12.4,12.3,12.25)
        Workflow=@(0,0,0,0,0,0,0,0,0,0)
        Site=@(.333,.321,.333,.345,.346,.346,.343,.341,.340,.340)
        Eng=@(.073,.070,.067,.063,.061,.059,.058,.057,.057,.057)
        Sales=@(.021,.021,.021,.020,.020,.020,.020,.020,.020,.020)
        General=@(.045,.042,.041,.040,.039,.038,.037,.036,.035,.035)
        Sbc=@(.035,.033,.031,.029,.027,.026,.026,.025,.025,.025)
        Capex=@(31,26,21,20,20,22,26,27,25)
        Retirement=@(0,2,4,6,6,6,4,3,2,1)
        AR=@(.28,.28,.28,.275,.27,.27,.27,.27,.27,.27)
        Trade=@(.275,.24,.215,.195,.175,.16,.147,.14,.14,.14)
        Deposits=@(.49,.40,.33,.27,.23,.19,.165,.15,.14,.14)
        Other=@(.028,.025,.020,.018,.015,.013,.012,.011,.010,.010)
        Rate=@(.0935,.0925,.091,.089,.086,.084,.082,.080,.078,.077)
    }
    W4 = @{
        Name='Delivery Retrenchment'; Probability=0.10; G=0.020; PremiumReturn=0; Eligible=0.35; FirstCredit=4
        GW=@(1.66,1.81,1.99,2.23,2.46,2.64,2.79,2.92,3.03,3.12)
        Price=@(11.8,11.5,11.8,12.3,12.4,12.5,12.45,12.4,12.35,12.28)
        Workflow=@(0,0,0,0,0,0,0,0,0,0)
        Site=@(.398,.415,.405,.385,.370,.359,.352,.347,.345,.345)
        Eng=@(.080,.082,.079,.072,.067,.063,.060,.058,.057,.057)
        Sales=@(.022,.022,.022,.021,.021,.020,.020,.020,.020,.020)
        General=@(.057,.056,.051,.046,.042,.040,.037,.036,.035,.035)
        Sbc=@(.039,.038,.035,.032,.029,.027,.026,.025,.025,.025)
        Capex=@(21,15,13,14,15,16,18,20,20)
        Retirement=@(0,2,4,5,5,4,3,2,1,1)
        AR=@(.27,.275,.28,.275,.27,.265,.26,.255,.25,.25)
        Trade=@(.26,.235,.21,.19,.175,.16,.15,.14,.135,.135)
        Deposits=@(.38,.34,.30,.27,.24,.21,.19,.17,.16,.16)
        Other=@(.018,.014,.012,.010,.010,.010,.010,.010,.010,.010)
        Rate=@(.0965,.102,.101,.097,.093,.090,.087,.085,.083,.082)
    }
}
$defaultProbability = [decimal]0.15
$workflowSiteCost = [decimal]0.16
$otherCurrentRatios = [decimal[]]@(.060,.040,.025,.015,.010,.008,.006,.005,.005,.005)
$rentBook = [decimal[]]@(24,31,36,39,41,42,43,44,45,46)
$rentScale = @{ W1=1.10; W2=1.00; W3=0.90; W4=0.75 }
$distress = @{ WorkingGpuRecovery=0.65; CipRecovery=0.35; ReceivableRecovery=0.82; PrepaidRecovery=0.10
    IntangibleRecovery=0.30; OtherRecovery=0.35; CustomerCureShare=0.25; LeaseRejection=2.50; CostShare=0.04 }

if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne [decimal]100) { throw 'Decimal check failed.' }
Write-Output 'Known decimal check: 121 / (1.1 x 1.1) = 100.'
$r = $treasury + $premium
$statutory = $federal + $stateForeign
$freeStrategic = [decimal]$sep.Strategic - [decimal]$sep.StrategicVIE
$sepCapital = [decimal]$sep.BookDebt + [decimal]$sep.FinanceLease + [decimal]$sep.Equity -
    ([decimal]$sep.Cash - $minimumCash) - $freeStrategic
$L = ([decimal]$sep.BookDebt + [decimal]$sep.FinanceLease) / $sepCapital
$sepDebt = [decimal]$sep.FaceDebt + [decimal]$sep.FinanceLease
$fixedOther = [decimal]$sep.OtherAssets - $freeStrategic + [decimal]$sep.Goodwill -
    [decimal]$sep.OtherLong - [decimal]$sep.DeferredTax
$netLeaseAsset = [decimal]$sep.LeaseAsset - [decimal]$sep.LeaseLiability
$sepNwc = $minimumCash + [decimal]$sep.ReceivablesPrepaids - [decimal]$sep.TradeAccruals -
    [decimal]$sep.DeferredRevenue - [decimal]$sep.OtherCurrent
$sepFixed = [decimal]$sep.Ppe + [decimal]$sep.Intangibles
$reconstructedCapital = $sepFixed + $sepNwc + $fixedOther + [decimal]$sep.Restricted + $netLeaseAsset
if (($sepCapital - $reconstructedCapital) -ne 0) { throw 'September operating balance sheet does not reconcile.' }

$q4Revenue = [decimal]$outlook.FiscalRevenue - [decimal]$outlook.NineMonthRevenue
$decRevenue = [decimal]$outlook.DecemberArr / 12
$q4Ebit = [decimal]$outlook.FullYearAdjEbit - [decimal]$outlook.YtdAdjEbit -
    [decimal]$outlook.Q4Sbc - [decimal]$outlook.Q4AcquiredAmort - [decimal]$outlook.Q4Transaction
$q4CoreEbitRate = $q4Ebit / $q4Revenue
$q4SbcRate = [decimal]$outlook.Q4Sbc / $q4Revenue
$q4DaRate = 1 - $q4CoreEbitRate - [decimal]$outlook.Site - [decimal]$outlook.Engineering -
    [decimal]$outlook.Sales - [decimal]$outlook.General - $q4SbcRate
$q4Capex = [decimal]$outlook.FullYearCapex - [decimal]$outlook.NineMonthDeployments + [decimal]$outlook.Q4CipAllowance
$preDateRevenue = $q4Revenue - $decRevenue
$preDateDA = $preDateRevenue * $q4DaRate
$preDateCapex = $q4Capex * 2 / 3
$preDateEbit = $preDateRevenue * $q4CoreEbitRate
$preDateInterest = [decimal]$outlook.Q4Interest * 2 / 3
$preDateIncome = $preDateEbit - $preDateInterest - $preDateRevenue * $cashTaxFloor
$preDateNwc = [decimal]$bridge.ReceivablesPrepaids - [decimal]$bridge.TradeAccruals - [decimal]$bridge.DeferredRevenue
$preDateOwnerCash = $preDateIncome + $preDateDA - $preDateCapex - $preDateNwc -
    [decimal]$bridge.Other + [decimal]$bridge.NetDebt
$openingCash = [decimal]$sep.Cash + $preDateOwnerCash
$excess = $openingCash - $minimumCash + $freeStrategic * $strategicRecovery
$opening = @{
    Ppe=$sepFixed + $preDateCapex - $preDateDA
    Nwc=$sepNwc + $preDateNwc
    Other=$fixedOther + [decimal]$bridge.Other
    Debt=$sepDebt + [decimal]$bridge.NetDebt
    Reserve=$minimumCash
}
$openingCapital = $opening.Ppe + $opening.Nwc + $opening.Other + [decimal]$sep.Restricted + $netLeaseAsset
$opening.Equity = $openingCapital - $opening.Debt
$openingCheck = $sepCapital - $sepDebt + $preDateIncome - $preDateOwnerCash
if ([math]::Abs($openingCheck - $opening.Equity) -gt [decimal]0.00000001) { throw 'Valuation-date bridge does not balance.' }

function Get-MaxDecimal([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function Get-MinDecimal([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }

$historicCapital2024 = [decimal]$historical.Debt2024 + [decimal]$historical.Lease2024 + [decimal]$historical.Equity2024 -
    [decimal]$historical.Strategic2024 - (Get-MaxDecimal 0 ([decimal]$historical.Cash2024 - $minimumCash)) +
    [decimal]$historical.Preferred2024
$historicCapital2025 = [decimal]$historical.Debt2025 + [decimal]$historical.Lease2025 + [decimal]$historical.Equity2025 -
    [decimal]$historical.Strategic2025 - (Get-MaxDecimal 0 ([decimal]$historical.Cash2025 - $minimumCash))
$historicRoic = ([decimal]$historical.Ebit2025 * (1 - $statutory)) / (($historicCapital2024 + $historicCapital2025) / 2)
$adobeRoic = ([decimal]$adobe.Ebit2025 * (1 - $statutory)) /
    (([decimal]$adobe.Debt2024 + [decimal]$adobe.Debt2025 + [decimal]$adobe.Equity2024 + [decimal]$adobe.Equity2025) / 2)

# The three owned-asset cohorts use straight-line depreciation with a half-year first and last year.
$yearOfAcquisitionDA = [decimal]0
for ($j = 0; $j -lt $newAssetYears.Count; $j++) {
    $yearOfAcquisitionDA += $newAssetShares[$j] / $newAssetYears[$j] * $midperiodConvention
}

function Get-Outcome($id, $path, [decimal]$discountRate, [string]$mode) {
    $last = $opening
    $nol = $startingNol
    $credit = $startingCredit
    $interestCarry = [decimal]0
    $discount = [decimal]1
    $pv = [decimal]0
    $priorRevenue = [decimal]0
    $return = $discountRate
    if ([decimal]$path.PremiumReturn -gt 0) { $return = [decimal]$path.PremiumReturn }
    $g = [decimal]$path.G
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $compute = [decimal]$path.GW[$i] * [decimal]$path.Price[$i]
        $workflow = [decimal]$path.Workflow[$i]
        $revenue = $compute + $workflow
        $site = $compute * [decimal]$path.Site[$i] + $workflow * $workflowSiteCost
        $da = [decimal]0
        $eng = $revenue * [decimal]$path.Eng[$i]
        $selling = $revenue * [decimal]$path.Sales[$i]
        $ga = $revenue * [decimal]$path.General[$i]
        $sbc = $revenue * [decimal]$path.Sbc[$i]
        $capex = [decimal]0
        if ($i -lt $path.Capex.Count) { $capex = [decimal]$path.Capex[$i] }
        $other = $revenue * [decimal]$path.Other[$i]
        if ($i -eq 0) {
            $fyShare = [decimal]11 / 12
            $compute = $compute * $fyShare + $decRevenue
            $workflow *= $fyShare
            $revenue = $compute + $workflow
            $site = $site * $fyShare + $decRevenue * [decimal]$outlook.Site
            $eng = $eng * $fyShare + $decRevenue * [decimal]$outlook.Engineering
            $selling = $selling * $fyShare + $decRevenue * [decimal]$outlook.Sales
            $ga = $ga * $fyShare + $decRevenue * [decimal]$outlook.General
            $sbc = $sbc * $fyShare + $decRevenue * $q4SbcRate
            $capex = $capex * $fyShare + $q4Capex / 3
            $other = $other * $fyShare + [decimal]$outlook.DecemberOther
        }
        $reserve = Get-MaxDecimal $minimumCash ($reserveRate * $revenue)
        $receivables = $revenue * [decimal]$path.AR[$i]
        $trade = $revenue * [decimal]$path.Trade[$i]
        $deferred = $revenue * [decimal]$path.Deposits[$i]
        $otherCurrent = $revenue * $otherCurrentRatios[$i]
        $fixedEarlierDA = $opening.Ppe * $legacyDepreciation[$i]
        for ($j = 0; $j -lt $i; $j++) {
            $assetAge = $i - $j
            for ($k = 0; $k -lt $newAssetYears.Count; $k++) {
                $life = $newAssetYears[$k]
                $annualDA = $rows[$j].Capex * $newAssetShares[$k] / $life
                if ($assetAge -lt $life) { $fixedEarlierDA += $annualDA }
                if ($assetAge -eq $life) { $fixedEarlierDA += $annualDA * $midperiodConvention }
            }
        }
        if ($mode -eq 'Hold' -and $period -gt $preFadePeriod) {
            $anchor = $rows[$preFadePeriod - 1]
            $scale = $revenue / $anchor.Revenue
            $site = $anchor.Site * $scale
            $da = $anchor.DA * $scale
            $eng = $anchor.Engineering * $scale
            $selling = $anchor.Sales * $scale
            $ga = $anchor.General * $scale
            $sbc = $anchor.SBC * $scale
            $capex = $anchor.Capex * $scale
            $reserve = $anchor.Reserve * $scale
            $receivables = $anchor.Receivables * $scale
            $trade = $anchor.Trade * $scale
            $deferred = $anchor.Deferred * $scale
            $otherCurrent = $anchor.OtherCurrent * $scale
        } else {
            $da = $fixedEarlierDA + $yearOfAcquisitionDA * $capex
        }
        $workingCapital = $reserve + $receivables - $trade - $deferred - $otherCurrent
        $changeWC = $workingCapital - $last.Nwc
        $cashOperatingProfit = $revenue - $site - $eng - $selling - $ga - $sbc
        if ($period -eq 10 -and $mode -ne 'Hold') {
            # Solve the year-10 capex equation with current-vintage depreciation included.
            $reinvestmentFactor = $g / $return * (1 - $statutory)
            $oldAssetFactor = 1 - $reinvestmentFactor
            $capex = ($oldAssetFactor * $fixedEarlierDA + $reinvestmentFactor * $cashOperatingProfit - $changeWC - $other) /
                (1 - $oldAssetFactor * $yearOfAcquisitionDA)
            $da = $fixedEarlierDA + $yearOfAcquisitionDA * $capex
        }
        $ebit = $cashOperatingProfit - $da
        $investment = $capex - $da + $changeWC + $other
        $borrowing = $L * $investment
        $retirement = [decimal]$path.Retirement[$i]
        if ($investment -gt 0) {
            $eligibleSpend = Get-MaxDecimal 0 ($capex - $da)
            $creditLimit = $loanAdvance * [decimal]$path.Eligible * $eligibleSpend
            if ($period -eq 1) { $creditLimit = Get-MinDecimal $creditLimit ([decimal]$path.FirstCredit) }
            $borrowing = Get-MinDecimal $borrowing $creditLimit
            if ($mode -eq 'NoDebt') { $borrowing = [decimal]0 }
        }
        $borrowing = Get-MaxDecimal ($borrowing - $retirement) (-$last.Debt)
        $interest = $last.Debt * [decimal]$path.Rate[$i]
        $pretax = $ebit - $interest
        $deductibleCapacity = $interestLimit * (Get-MaxDecimal 0 ($ebit + $da))
        $eligibleInterest = $interest + $interestCarry
        $deductibleInterest = Get-MinDecimal $deductibleCapacity $eligibleInterest
        $interestCarry = $eligibleInterest - $deductibleInterest
        $taxable = $ebit - $deductibleInterest
        $nolUsed = Get-MinDecimal $nol ($nolLimit * (Get-MaxDecimal 0 $taxable))
        $nol = $nol - $nolUsed + $taxLossRecognition * (Get-MaxDecimal 0 (-$taxable))
        $fedDue = $federal * (Get-MaxDecimal 0 ($taxable - $nolUsed))
        $creditUsed = Get-MinDecimal $credit $fedDue
        $credit -= $creditUsed
        $tax = Get-MaxDecimal ($cashTaxFloor * $revenue) ($fedDue - $creditUsed + $stateForeign * (Get-MaxDecimal 0 $pretax))
        $income = $pretax - $tax
        $cash = $income - $investment + $borrowing
        $discount *= 1 + $discountRate
        $cashPv = $cash / $discount
        $pv += $cashPv
        $ppe = $last.Ppe + $capex - $da
        $otherNet = $last.Other + $other
        $debt = $last.Debt + $borrowing
        $equity = $last.Equity + $income - $cash
        $lease = [decimal]$rentBook[$i] * [decimal]$rentScale[$id]
        $rou = $lease + $netLeaseAsset
        $operatingAssetsNet = $ppe + $workingCapital + $otherNet + [decimal]$sep.Restricted + $rou
        $funding = $lease + $debt + $equity
        if ([math]::Abs($operatingAssetsNet - $funding) -gt [decimal]0.00000001) { throw "$id period $period does not balance." }
        if ($ppe -lt 0 -or $debt -lt 0) { throw "$id period $period has a negative operating asset or debt balance." }
        $growth = [decimal]0
        if ($priorRevenue -gt 0) { $growth = $revenue / $priorRevenue - 1 }
        $row = [pscustomobject]@{
            P=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd'); Compute=$compute; Workflow=$workflow
            Revenue=$revenue; Growth=$growth; Site=$site; Engineering=$eng; Sales=$selling; General=$ga; SBC=$sbc
            DA=$da; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; NI=$income
            Capex=$capex; DeltaWC=$changeWC; OtherInvestment=$other; NetInvestment=$investment; NetBorrow=$borrowing
            OwnerCash=$cash; PV=$cashPv; Ppe=$ppe; Nwc=$workingCapital; OtherNet=$otherNet
            Reserve=$reserve; Receivables=$receivables; Trade=$trade; Deferred=$deferred; OtherCurrent=$otherCurrent
            Restricted=[decimal]$sep.Restricted; ROU=$rou; Lease=$lease; Debt=$debt; Equity=$equity
            Assets=$operatingAssetsNet; Funding=$funding; NOL=$nol; InterestCarry=$interestCarry
        }
        $rows.Add($row)
        $priorRevenue = $revenue
        $last = @{ Ppe=$ppe; Nwc=$workingCapital; Other=$otherNet; Debt=$debt; Equity=$equity }
    }
    $year10 = $rows[9]
    $growthFactor = 1 + $g
    $revenue11 = $year10.Revenue * $growthFactor
    $ebit11 = $year10.EBIT * $growthFactor
    $nopat11 = $ebit11 * (1 - $statutory)
    $interest11 = $year10.Debt * [decimal]$path.Rate[9]
    $preTax11 = $ebit11 - $interest11
    $tax11 = Get-MaxDecimal ($cashTaxFloor * $revenue11) ($statutory * (Get-MaxDecimal 0 $preTax11))
    $ni11 = $preTax11 - $tax11
    $reinvestShare = $g / $return
    $investment11 = $reinvestShare * $nopat11
    $da11 = $year10.DA * $growthFactor
    $other11 = $year10.OtherInvestment * $growthFactor
    $deltaWC11 = $g * $year10.Nwc
    if ($mode -eq 'Hold') {
        $investment11 = $year10.Capex * $growthFactor - $da11 + $deltaWC11 + $other11
        $reinvestShare = $investment11 / $nopat11
    }
    $capex11 = $da11 + $investment11 - $deltaWC11 - $other11
    $borrow11 = $L * $investment11
    if ($mode -eq 'NoDebt' -and $borrow11 -gt 0) { $borrow11 = [decimal]0 }
    $owner11 = $ni11 - $investment11 + $borrow11
    $terminal = $owner11 / ($discountRate - $g)
    $pvTerminal = $terminal / $discount
    $unfloored = ($pv + $pvTerminal + $excess) / $shares
    return [pscustomobject]@{
        Rows=$rows; R=$return; G=$g; ReinvestShare=$reinvestShare; Y11Revenue=$revenue11; Y11EBIT=$ebit11
        Y11NOPAT=$nopat11; Y11Interest=$interest11; Y11Tax=$tax11; Y11NI=$ni11; Y11Capex=$capex11
        Y11DA=$da11; Y11DeltaWC=$deltaWC11; Y11Other=$other11; Y11Investment=$investment11
        Y11Borrow=$borrow11; Y11Owner=$owner11; Terminal=$terminal; PV10=$pv; PVTerminal=$pvTerminal
        EquityValue=$unfloored*$shares; Unfloored=$unfloored; Price=(Get-MaxDecimal 0 $unfloored)
    }
}

# Workout uses the latest reported asset inventory plus the same modeled two-month bridge.
$installed = ([decimal]$sep.Ppe - [decimal]$sep.CIP) * [decimal]$distress.WorkingGpuRecovery
$construction = ([decimal]$sep.CIP + $preDateCapex - $preDateDA) * [decimal]$distress.CipRecovery
$distressedAr = ([decimal]$sep.Receivables + [decimal]$bridge.ReceivablesPrepaids) * [decimal]$distress.ReceivableRecovery
$distressedPrepaid = [decimal]$sep.Prepaids * [decimal]$distress.PrepaidRecovery
$distressedTechnology = [decimal]$sep.Intangibles * [decimal]$distress.IntangibleRecovery
$distressedOther = ([decimal]$sep.OtherAssets - $freeStrategic + [decimal]$bridge.Other) * [decimal]$distress.OtherRecovery
$distressedAssets = $openingCash + [decimal]$sep.Restricted + $installed + $construction + $distressedAr +
    $distressedPrepaid + $distressedTechnology + $distressedOther + $freeStrategic * $strategicRecovery
$distressedTrade = [decimal]$sep.TradeAccruals + [decimal]$bridge.TradeAccruals
$distressedCustomer = [decimal]$sep.OtherCurrent +
    ([decimal]$sep.DeferredRevenue + [decimal]$bridge.DeferredRevenue) * [decimal]$distress.CustomerCureShare
$distressedFees = $distressedAssets * [decimal]$distress.CostShare
$distressedClaims = $opening.Debt + $distressedTrade + $distressedCustomer + [decimal]$sep.OtherLong +
    [decimal]$distress.LeaseRejection + $distressedFees
$floorRecovery = Get-MaxDecimal 0 ($distressedAssets - $distressedClaims)
$assetsForBreakeven = ($distressedClaims - $distressedFees) / (1 - [decimal]$distress.CostShare)
$ppeRecoveryForBreakeven = ($assetsForBreakeven - $distressedAssets + $installed) /
    ([decimal]$sep.Ppe - [decimal]$sep.CIP)

function Write-MarkdownRow($values) {
    $cells = foreach ($value in $values) {
        if ($value -is [decimal]) { '{0:F2}' -f $value } else { [string]$value }
    }
    Write-Output ('| ' + ($cells -join ' | ') + ' |')
}
Write-Output "Constants r=$r; L=$L; SepIC=$sepCapital; SepDebtFace=$sepDebt; shares=$shares; excess=$excess"
Write-MarkdownRow @('Benchmarks', $historicCapital2024, $historicCapital2025, ($historicRoic * 100), ($adobeRoic * 100))
Write-MarkdownRow @('Opening', $q4Revenue, $decRevenue, $q4Ebit, $q4DaRate, $q4Capex, $preDateRevenue,
    $preDateIncome, $preDateDA, $preDateCapex, $preDateNwc, $preDateOwnerCash, $openingCash)
Write-MarkdownRow @('Opening BS', $opening.Ppe, $opening.Nwc, $opening.Other, $sep.Restricted, $sep.LeaseAsset,
    $sep.LeaseLiability, $opening.Debt, $opening.Equity, $openingCapital)
$totalProbability = $defaultProbability
$weighted = $defaultProbability * $floorRecovery / $shares
$weightedAtPriorErp = $weighted
foreach ($id in $paths.Keys) {
    $path = $paths[$id]
    $base = Get-Outcome $id $path $r 'Base'
    $low = Get-Outcome $id $path ($r - [decimal]0.01) 'Base'
    $high = Get-Outcome $id $path ($r + [decimal]0.01) 'Base'
    $noDebt = Get-Outcome $id $path $r 'NoDebt'
    $hold = Get-Outcome $id $path $r 'Hold'
    $previousERP = Get-Outcome $id $path ($treasury + $precedingPremium) 'Base'
    $totalProbability += [decimal]$path.Probability
    $weighted += [decimal]$path.Probability * $base.Price
    $weightedAtPriorErp += [decimal]$path.Probability * $previousERP.Price
    Write-Output $id
    foreach ($x in $base.Rows) {
        Write-MarkdownRow @($x.P, $x.Compute, $x.Workflow, $x.Revenue, ($x.Growth*100), $x.Site,
            $x.Engineering, $x.Sales, $x.General, $x.SBC, $x.DA, $x.EBIT, ($x.Margin*100), $x.Interest,
            $x.Tax, $x.NI, $x.Capex, $x.DeltaWC, $x.OtherInvestment, $x.NetBorrow, $x.OwnerCash)
    }
    Write-Output 'Compact cash flow statement by period with SBC included in EBIT.'
    foreach ($x in $base.Rows) {
        Write-MarkdownRow @($x.P, $x.Compute, $x.Workflow, $x.Revenue, ($x.Margin*100), $x.SBC, $x.DA, $x.EBIT,
            $x.Interest, $x.Tax, $x.NI, $x.Capex, $x.DeltaWC, $x.OtherInvestment, $x.NetBorrow, $x.OwnerCash)
    }
    Write-Output 'Balance sheet by period: net PPE and intangibles, operating WC, other operating assets net, lease ROU, lease debt, finance debt, and book equity.'
    foreach ($x in $base.Rows) {
        Write-MarkdownRow @($x.P, $x.Ppe, $x.Nwc, $x.OtherNet, $x.ROU, $x.Lease, $x.Debt, $x.Equity)
    }
    Write-MarkdownRow @('Terminal', ($base.G*100), ($base.R*100), ($base.ReinvestShare*100), $base.Y11Revenue,
        $base.Y11EBIT, $base.Y11NOPAT, $base.Y11Interest, $base.Y11Tax, $base.Y11NI, $base.Y11DA, $base.Y11Capex,
        $base.Y11DeltaWC, $base.Y11Other, $base.Y11Investment, $base.Y11Borrow, $base.Y11Owner,
        $base.Terminal, $base.PV10, $base.PVTerminal, $base.EquityValue, $base.Unfloored, $base.Price)
    Write-MarkdownRow @('Sens floored', $low.Price, $high.Price, $noDebt.Price, $hold.Price, $previousERP.Price)
    Write-MarkdownRow @('Sens raw', $low.Unfloored, $high.Unfloored, $noDebt.Unfloored, $hold.Unfloored, $previousERP.Unfloored)
    $preFadeRow = $base.Rows[$preFadePeriod-1]
    Write-MarkdownRow @('Pre-fade ratios', (100*$preFadeRow.Margin), (100*$preFadeRow.Capex/$preFadeRow.Revenue),
        (100*$preFadeRow.DA/$preFadeRow.Revenue), (100*$preFadeRow.Nwc/$preFadeRow.Revenue))
    Write-MarkdownRow @('Terminal diagnostics', (100*$base.Rows[9].Growth),
        (100*$base.Rows[9].Capex/$base.Rows[9].Revenue), (100*$base.Y11Capex/$base.Y11Revenue),
        (100*$base.Rows[9].DA/$base.Rows[9].Revenue), ($base.Y11Borrow/$base.G), $base.Rows[9].Debt)
}
Write-MarkdownRow @('Distress', $openingCash, $installed, $construction, $distressedAr, $distressedPrepaid,
    $distressedTechnology, $distressedOther, $distressedAssets, $opening.Debt, $distressedTrade,
    $distressedCustomer, $distressedFees, $distressedClaims, ($distressedAssets-$distressedClaims),
    (($distressedAssets-$distressedClaims)/$shares), ($floorRecovery/$shares))
Write-MarkdownRow @('In-service PPE breakeven recovery %', ($ppeRecoveryForBreakeven*100))
if ($totalProbability -ne 1) { throw 'Outcome weights do not sum to 1.' }
Write-MarkdownRow @('Weighted value', $weighted)
Write-MarkdownRow @('Weighted value with preceding monthly ERP', $weightedAtPriorErp)

