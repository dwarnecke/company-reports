param([string]$Test = 'Base', [decimal]$Setting = 0, [switch]$Export, [switch]$BeforeEvidence)

$ErrorActionPreference = 'Stop'
# USD billions, shares in billions. Source inputs from Adobe FY26 8-K or research.
[decimal]$Treasury = .0493
[decimal]$ERP = .0462
[decimal]$BaseRate = $Treasury + $ERP
[decimal]$Shares = .385
[decimal]$g = .0275
[decimal]$Cash = 4.726
[decimal]$ShortTerm = 1.221
[decimal]$OperatingCash = 1.250
[decimal]$UnavailableCash = 0
[decimal]$TotalAssets = 31.001
[decimal]$TotalLiabilities = 18.840
[decimal]$OpeningDebt = 6.092
[decimal]$LegacyInterest = .260
[decimal[]]$ScheduledMaturities = @(1.350,.800,.750,2.000,0,0,0,.750,.500)
[decimal]$OpeningPPE = 1.862
[decimal]$OpeningIntangibles = .954
[decimal]$OpeningGoodwill = 14.273
[decimal]$OpeningROU = .337
[decimal]$OpeningLease = .451
[decimal]$DeferredTaxAsset = 1.839
[decimal]$OpeningOtherAssets = 1.751
[decimal]$OpeningLongContractCosts = .400
[decimal]$OpeningOtherLiabilities = .579
[decimal]$TaxPayable = .650
[decimal]$OpeningReceivables = 2.381
[decimal]$OpeningPrepaids = 1.657
[decimal]$OpeningAP = .518
[decimal]$OpeningAccrual = 3.098
[decimal]$OpeningDeferred = 7.452
[decimal]$BaseSales = 26.642
[decimal]$Q127Guidance = 7.325
[decimal]$FY27ExtraWeek = .520
[decimal[]]$FY26Product = @(11.89, 7.49, 6.39, .872)
[decimal[]]$FY26Usage = @(.26, .09, .10)
[decimal[]]$Taxes = @(.205,.210,.215,.215)
[decimal]$CreativeVolumeRevision = -.005
[decimal]$UpsideEndRDRevision = .008
[decimal[]]$SBCMemo = @(.079,.079,.079,.079)
[decimal[]]$BaseUnitCost = @(.056,.070,.180,.60)
[decimal]$DepRate = .3265
[decimal]$IntangAmortRate = .2117
[decimal]$AcqIntangibleShare = .35
$Date = [datetime]'2026-12-11'

# Arrays are year-on-year core volume growth before price, starting with FY27.
# The three base prices are complements to these supplied volume paths.
# Usage is annual paid AI-native revenue by group, inclusive of credit and contract usage.
# Cost vectors contain: delivery base multiplier, paid AI COGS/revenue, incremental free
# compute/revenue, R&D/revenue, S&M/revenue, G&A/revenue, PPE capex/revenue,
# recurring net acquisition spending/revenue, deferred revenue ratio relative to FY26.
# Three entries in each cost vector locate the near term, transition end and last year.
$cases = @(
    @{
        ID='A'; Prob=[decimal]0.45; N=10; Freeze=4; R=[decimal]0.14; CostDebt=[decimal]0.055
        Creat=@(-4.3,4,5,5.5,5,5,4.5,4,3,2,1.8); Prod=@(4.2,6.5,6.3,6,5.7,5.3,5,4.5,3.7,3,2.5); CXO=@(5.5,10,10,9,8.5,8.3,8,7.5,5.8,3.7,3.2)
        Prices=@(1,1.5,2); EndPrices=@(1,1,1.2)
        Usage1=@(.47,.15,.23); Usage5=@(1.25,.55,.85); Usage10=@(2.4,1.05,1.70); UsageEnd=@(2.4,1.05,1.70)
        ResidualGrowth=@(-4,-4,-4,-4,-4,-3,-3,-2,-2,-2,-2)
        Costs1=@(1,.30,.004,.180,.270,.067,.010,.007,1.00)
        CostsMid=@(1.02,.32,.006,.185,.279,.070,.012,.009,.97)
        CostsEnd=@(1.02,.30,.004,.174,.263,.064,.011,.009,.95)
    },
    @{
        ID='B'; Prob=[decimal]0.25; N=20; Freeze=10; R=[decimal]0.16; CostDebt=[decimal]0.0535
        Creat=@(-2.5,6,7,7,7,6.5,6.5,6,5.5,5,4.8,4.5,4.3,4.0,3.7,3.4,3,2.7,2.5,2.3,2.2)
        Prod=@(5.5,8,8.4,8.4,8.1,8,7.5,7,6.5,6,5.6,5.4,5.1,4.8,4.4,4,3.6,3.2,3,2.6,2.5)
        CXO=@(6.4,12,12,12,11,10,9.5,9,8,7,6.5,6,5.6,5.2,4.8,4.3,4,3.6,3.2,2.8,2.6)
        Prices=@(1.5,1.7,2); EndPrices=@(1,1,1.2)
        Usage1=@(.55,.19,.28); Usage5=@(3.3,1.10,1.70); Usage10=@(9.1,3.75,5.05); UsageEnd=@(16.5,7.2,10.2)
        ResidualGrowth=@(-3,-2,-2,-2,-2,-2,-2,-2,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0)
        Costs1=@(1,.32,.005,.183,.271,.067,.011,.010,1.00)
        CostsMid=@(1.05,.36,.009,.187,.263,.062,.016,.017,.91)
        CostsEnd=@(.97,.28,.005,.165,.245,.058,.014,.014,.86)
    },
    @{
        ID='C'; Prob=[decimal]0.25; N=10; Freeze=4; R=[decimal]0.125; CostDebt=[decimal]0.060
        Creat=@(-4,-6,-8,-9,-7,-7,-6,-5,-4,-2,-1.8); Prod=@(4.0,5.5,5.3,5.2,5.2,5.2,5,4.8,4.7,4.5,4.4); CXO=@(5.5,7.5,6.8,6.5,6.3,6.2,6,5.6,5.2,5,4.8)
        Prices=@(-1.2,1.4,1.6); EndPrices=@(0,1,1.1)
        Usage1=@(.33,.14,.21); Usage5=@(.53,.32,.61); Usage10=@(.60,.68,1.10); UsageEnd=@(.60,.68,1.10)
        ResidualGrowth=@(-5,-5,-5,-5,-5,-4,-4,-3,-3,-2,-2)
        Costs1=@(1.02,.34,.006,.184,.275,.069,.010,.007,.98)
        CostsMid=@(1.12,.42,.011,.202,.294,.080,.010,.006,.86)
        CostsEnd=@(1.13,.38,.007,.198,.285,.077,.011,.005,.89)
    },
    @{
        ID='D'; Prob=[decimal]0.04; N=10; Freeze=4; R=[decimal]0; CostDebt=[decimal]0.070
        Creat=@(-3.8,0,0,0,.5,1.5,1.8,1.8,1.8,1.8,1.8); Prod=@(3.2,-6,-9,-9.5,-8,-6,-5,-4,-3,-1.0,-.5); CXO=@(4.7,-6,-11,-12,-11,-9,-8,-6,-4,-1.0,-.5)
        Prices=@(.5,-.8,-1.2); EndPrices=@(.8,-.1,-.1)
        Usage1=@(.44,.09,.12); Usage5=@(.55,.13,.20); Usage10=@(.66,.15,.24); UsageEnd=@(.66,.15,.24)
        ResidualGrowth=@(-5,-6,-7,-6,-5,-4,-4,-3,-2,-2,-1)
        Costs1=@(1.03,.35,.006,.185,.275,.070,.010,.006,.98)
        CostsMid=@(1.25,.45,.013,.217,.325,.090,.008,.004,.80)
        CostsEnd=@(1.22,.42,.007,.206,.307,.087,.009,.004,.76)
    }
)
[decimal]$DistressProb = .01
[decimal[]]$DistressAssets = @(2.0,1.50,3.0,.45,.15)
[decimal[]]$DistressClaims = @(6.15,2.80,.60)
[int]$DistressYear = 3

# Screening ranges, chosen before targeted evidence. Units match the named input.
$Screens = @(
    @{Key='Growth'; Low=[decimal]0.02; High=[decimal]0.0375},
    @{Key='SalesEfficiency'; Low=[decimal](-.035); High=[decimal]0.025},
    @{Key='CreativeVolume'; Low=[decimal](-.025); High=[decimal]0.020},
    @{Key='Expansion'; Low=[decimal](-.020); High=[decimal]0.020},
    @{Key='Usage'; Low=[decimal]0.60; High=[decimal]1.65},
    @{Key='ResearchIntensity'; Low=[decimal](-.020); High=[decimal]0.024},
    @{Key='Delivery'; Low=[decimal](-.010); High=[decimal]0.023},
    @{Key='Overhead'; Low=[decimal](-.012); High=[decimal]0.017},
    @{Key='ContractCosts'; Low=[decimal]0; High=[decimal]0.815},
    @{Key='Tax'; Low=[decimal](-.025); High=[decimal]0.0225},
    @{Key='Return'; Low=[decimal](-.030); High=[decimal]0.045},
    @{Key='Deferred'; Low=[decimal]0.76; High=[decimal]1.13},
    @{Key='Capex'; Low=[decimal]0.75; High=[decimal]1.75},
    @{Key='Reinvestment'; Low=[decimal]0.40; High=[decimal]2},
    @{Key='CreditCost'; Low=[decimal](-.010); High=[decimal]0.023},
    @{Key='CashReserve'; Low=[decimal]0.75; High=[decimal]2.2},
    @{Key='Dilution'; Low=[decimal]0.380; High=[decimal]0.391},
    @{Key='CreativePricing'; Low=[decimal](-.012); High=[decimal]0.015},
    @{Key='DistressRecovery'; Low=[decimal]5.6; High=[decimal]9.8}
)

function Sum-Decimal([decimal[]]$Values) {
    [decimal]$sum = 0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

function Interpolate([decimal]$Start, [decimal]$End, [int]$At, [int]$From, [int]$To) {
    if ($From -eq $To) { return $End }
    return $Start + ($End - $Start) * ($At - $From) / ($To - $From)
}

function Get-FiscalClose([int]$Year) {
    $novemberEnd = [datetime]::new($Year,11,30)
    foreach ($offset in -3..3) {
        $candidate = $novemberEnd.AddDays($offset)
        if ($candidate.DayOfWeek -eq 'Friday') { return $candidate }
    }
}

function Get-DiscountFactor([decimal]$Rate, [int]$Years) {
    [decimal]$factor = 1
    foreach ($year in 1..$Years) { $factor *= 1 + $Rate }
    return $factor
}

function Get-OperatingBalances([decimal]$Revenue, [decimal]$CashFloor, [decimal]$DeferredFactor, [decimal]$LongContractCosts) {
    [decimal]$scale = $Revenue / $BaseSales
    return @{
        Cash=$CashFloor*$scale;
        AR=$OpeningReceivables*$scale;
        Prepaids=$OpeningPrepaids*$scale;
        LongContractCosts=$LongContractCosts*$scale;
        AP=$OpeningAP*$scale;
        Accruals=$OpeningAccrual*$scale;
        Deferred=$OpeningDeferred*$scale*$DeferredFactor
    }
}

function Get-NWC($balances) {
    return $balances.Cash + $balances.AR + $balances.Prepaids + $balances.LongContractCosts - $balances.AP - $balances.Accruals - $balances.Deferred
}

function Get-AnnualSales($case, [string]$ScenarioTest, [decimal]$Amount) {
    [decimal[]]$core = @(
        ($FY26Product[0]-$FY26Usage[0]), ($FY26Product[1]-$FY26Usage[1]), ($FY26Product[2]-$FY26Usage[2])
    )
    [decimal]$residual = $FY26Product[3]
    $volumes = @($case.Creat,$case.Prod,$case.CXO)
    $annual = foreach ($period in 1..($case.N+1)) {
        [decimal[]]$next = @(0,0,0,0)
        [decimal[]]$usage = @(0,0,0)
        for ($j=0; $j -lt 3; $j++) {
            [decimal]$ramp = 1
            if ($period -lt 4) { $ramp = [decimal]($period-1)/3 }
            [decimal]$volumeRate = [decimal]$volumes[$j][$period-1] / 100
            [decimal]$priceRate = (Interpolate $case.Prices[$j] $case.EndPrices[$j] ([Math]::Min($period,$case.N)) 1 $case.N) / 100
            if (-not $BeforeEvidence -and $j -eq 0 -and $case.ID -in @('A','C')) { $volumeRate += $CreativeVolumeRevision * $ramp }
            if ($ScenarioTest -eq 'CreativeVolume' -and $j -eq 0) { $volumeRate += $Amount * $ramp }
            if ($ScenarioTest -eq 'CreativePricing' -and $j -eq 0) { $priceRate += $Amount * $ramp }
            if ($ScenarioTest -eq 'Expansion' -and $j -gt 0) { $volumeRate += $Amount * $ramp }
            $core[$j] *= (1+$volumeRate)*(1+$priceRate)

            if ($period -le 5) {
                $usage[$j] = Interpolate $case.Usage1[$j] $case.Usage5[$j] $period 1 5
            } elseif ($period -le 10) {
                $usage[$j] = Interpolate $case.Usage5[$j] $case.Usage10[$j] $period 5 10
            } elseif ($case.N -gt 10) {
                $usage[$j] = Interpolate $case.Usage10[$j] $case.UsageEnd[$j] $period 10 $case.N
            } else {
                $usage[$j] = $case.UsageEnd[$j] * [decimal]1.03
            }
            if ($ScenarioTest -eq 'Usage') { $usage[$j] *= 1 + ($Amount-1)*$ramp }
            $next[$j] = $core[$j]+$usage[$j]
        }
        $residual *= 1 + [decimal]$case.ResidualGrowth[$period-1]/100
        $next[3] = $residual
        [decimal]$organicSales = Sum-Decimal $next
        $currentClose = Get-FiscalClose (2026+$period)
        $priorClose = Get-FiscalClose (2025+$period)
        [int]$quarterDays = 91
        [decimal]$extra = 0
        if (($currentClose-$priorClose).Days -eq 371) {
            $quarterDays = 98
            $extra = $organicSales/52
            if ($period -eq 1) { $extra = $FY27ExtraWeek }
        }
        for ($j=0; $j -lt 4; $j++) { $next[$j] += $extra * $next[$j] / $organicSales }
        for ($j=0; $j -lt 3; $j++) { $usage[$j] *= 1 + $extra / $organicSales }
        [decimal]$fiscalSales = Sum-Decimal $next
        [decimal]$quarterOne = $organicSales * ($Q127Guidance-$FY27ExtraWeek)/([decimal]28-$FY27ExtraWeek) + $extra
        if ($period -eq 1) { $quarterOne = $Q127Guidance * $fiscalSales / [decimal]28 }
        [pscustomobject]@{ Products=$next; Usage=$usage; Total=$fiscalSales; QuarterOne=$quarterOne; QuarterDays=$quarterDays; PriorClose=$priorClose; Close=$currentClose }
    }
    return $annual
}

function Get-AcquisitionSpend([decimal]$Sales, [decimal]$Ratio) {
    return $Sales * $Ratio
}

function Get-Valuation([string]$ScenarioTest, [decimal]$Amount) {
    [decimal]$rate = $BaseRate
    [decimal]$growth = $g
    [decimal]$shareCount = $Shares
    [decimal]$cashFloor = $OperatingCash
    [decimal]$contractCosts = $OpeningLongContractCosts
    switch ($ScenarioTest) {
        'Rate' { $rate += $Amount }
        'Growth' { $growth = $Amount }
        'CashReserve' { $cashFloor = $Amount }
        'Dilution' { $shareCount = $Amount }
        'ContractCosts' { $contractCosts = $Amount }
    }
    if ($growth -ge $rate) { throw 'Terminal growth must be less than the discount rate.' }

    [decimal]$excess = $Cash + $ShortTerm - $cashFloor - $UnavailableCash
    [decimal]$initialIC = $TotalAssets - $excess - $UnavailableCash - ($TotalLiabilities - $OpeningDebt)
    [decimal]$leverage = $OpeningDebt / $initialIC
    [decimal]$newDebtShare = $leverage
    if ($ScenarioTest -eq 'NoBorrow') { $newDebtShare = 0 }

    [decimal]$weighted = 0
    $results = foreach ($case in $cases) {
        $annual = @(Get-AnnualSales $case $ScenarioTest $Amount)
        $forecast = [System.Collections.Generic.List[object]]::new()
        [decimal]$property = $OpeningPPE
        [decimal]$intangibles = $OpeningIntangibles
        [decimal]$goodwill = $OpeningGoodwill
        [decimal]$debt = $OpeningDebt
        [decimal]$operatingEquity = $initialIC - $OpeningDebt
        [decimal]$initialOperatingEquity = $operatingEquity
        [decimal]$previousSales = $BaseSales
        [decimal]$previousNWC = Get-NWC (Get-OperatingBalances $BaseSales $cashFloor 1 $contractCosts)
        [decimal]$fixedNet = $OpeningROU + $DeferredTaxAsset + $OpeningOtherAssets - $contractCosts - $OpeningLease - $OpeningOtherLiabilities - $TaxPayable
        [decimal]$pvFlows = 0
        [decimal]$costDebt = $case.CostDebt
        if ($ScenarioTest -eq 'CreditCost') { $costDebt += $Amount }
        [decimal]$legacyPar = Sum-Decimal $ScheduledMaturities
        [decimal]$legacyParLeft = $legacyPar

        for ($period=1; $period -le $case.N; $period++) {
            $fiscal = $annual[$period-1]
            $nextFiscal = $annual[$period]
            [decimal[]]$lineSales = $fiscal.Products.Clone()
            [int]$daysOut = ($Date.AddYears($period-1)-$fiscal.PriorClose).Days
            [int]$daysIn = ($Date.AddYears($period)-$fiscal.Close).Days
            [decimal]$startingStub = $fiscal.QuarterOne*$daysOut/$fiscal.QuarterDays
            [decimal]$endingStub = $nextFiscal.QuarterOne*$daysIn/$nextFiscal.QuarterDays
            [decimal]$exclude = $startingStub/$fiscal.Total
            [decimal]$include = $endingStub/$nextFiscal.Total
            for ($j=0;$j -lt 4;$j++) {
                $lineSales[$j] = $fiscal.Products[$j]*(1-$exclude) + $nextFiscal.Products[$j]*$include
            }
            [decimal[]]$lineUsage = @(0,0,0)
            for ($j=0;$j -lt 3;$j++) {
                $lineUsage[$j] = $fiscal.Usage[$j]*(1-$exclude) + $nextFiscal.Usage[$j]*$include
            }

            [decimal]$sales = Sum-Decimal $lineSales
            [decimal]$ai = Sum-Decimal $lineUsage
            [decimal[]]$cost = New-Object 'decimal[]' 9
            for ($index=0;$index -lt $cost.Length;$index++) {
                if ($period -le $case.Freeze) {
                    $cost[$index] = Interpolate $case.Costs1[$index] $case.CostsMid[$index] $period 1 $case.Freeze
                } else {
                    $cost[$index] = Interpolate $case.CostsMid[$index] $case.CostsEnd[$index] $period $case.Freeze $case.N
                }
            }
            [decimal]$ramp = 1
            if ($period -lt 4) { $ramp = [decimal]($period-1)/3 }
            if ($ScenarioTest -eq 'SalesEfficiency') { $cost[4] += $ramp*$Amount }
            if (-not $BeforeEvidence -and $case.ID -eq 'B' -and $period -gt 10) {
                $cost[3] += Interpolate 0 $UpsideEndRDRevision $period 10 $case.N
            }
            if ($ScenarioTest -eq 'ResearchIntensity') { $cost[3] += $ramp*$Amount }
            if ($ScenarioTest -eq 'Delivery') { $cost[2] += $ramp*$Amount }
            if ($ScenarioTest -eq 'Overhead') { $cost[5] += $ramp*$Amount }
            if ($ScenarioTest -eq 'Capex') { $cost[6] *= $Amount }
            if ($ScenarioTest -eq 'Reinvestment') { $cost[7] *= $Amount }
            if ($ScenarioTest -eq 'Deferred') { $cost[8] *= 1+($Amount-1)*$ramp }
            [decimal]$tax = $Taxes[[Math]::Min($period-1,$Taxes.Length-1)]
            if ($ScenarioTest -eq 'Tax') { $tax += $Amount }

            [decimal]$cogs = $cost[1]*$ai + $cost[2]*$sales
            for ($j=0;$j -lt 4;$j++) {
                [decimal]$groupUsage = 0
                if ($j -lt 3) { $groupUsage = $lineUsage[$j] }
                $cogs += ($lineSales[$j]-$groupUsage)*$BaseUnitCost[$j]*$cost[0]
            }
            [decimal]$rd = $sales*$cost[3]
            [decimal]$selling = $sales*$cost[4]
            [decimal]$ga = $sales*$cost[5]
            [decimal]$capex = $sales*$cost[6]
            [decimal]$other = Get-AcquisitionSpend $sales $cost[7]
            [decimal]$dep = $property*$DepRate
            [decimal]$amort = $intangibles*$IntangAmortRate
            [decimal]$ebit = $sales-$cogs-$rd-$selling-$ga-$amort
            $balances = Get-OperatingBalances $sales $cashFloor $cost[8] $contractCosts
            [decimal]$wc = Get-NWC $balances
            [decimal]$wci = $wc-$previousNWC

            if ($ScenarioTest -eq 'Freeze' -and $period -gt $case.Freeze) {
                $freeze = $forecast[$case.Freeze-1]
                $cogs = $sales*$freeze.COGS/$freeze.Revenue
                $rd = $sales*$freeze.RD/$freeze.Revenue
                $selling = $sales*$freeze.SalesCost/$freeze.Revenue
                $ga = $sales*$freeze.GA/$freeze.Revenue
                $capex = $sales*$freeze.Capex/$freeze.Revenue
                $dep = $sales*$freeze.Dep/$freeze.Revenue
                $amort = $sales*$freeze.Amort/$freeze.Revenue
                [decimal]$availableProperty = $property+$capex
                if ($dep -gt $availableProperty) {
                    $amort += $dep-$availableProperty
                    $cogs -= $dep-$availableProperty
                    $dep = $availableProperty
                }
                $ebit = $sales*$freeze.Margin
                $balances = Get-OperatingBalances $sales $cashFloor $freeze.DeferredFactor $contractCosts
                $wc = Get-NWC $balances
                $wci = $wc-$previousNWC
            }
            [decimal]$da = $dep+$amort
            [decimal]$legacyCarry = [math]::Min($debt, $OpeningDebt*$legacyParLeft/$legacyPar)
            [decimal]$interest = $legacyCarry*$LegacyInterest/$OpeningDebt + ($debt-$legacyCarry)*$costDebt
            [decimal]$taxCharge = ($ebit-$interest)*$tax
            [decimal]$netIncome = $ebit-$interest-$taxCharge
            [decimal]$investment = $capex-$da+$wci+$other
            [decimal]$borrowing = $newDebtShare*$investment
            [decimal]$fcfe = $netIncome-$investment+$borrowing
            $debt += $borrowing
            $property += $capex-$dep
            [decimal]$acquiredIntangibles = $other*$AcqIntangibleShare
            if ($ScenarioTest -eq 'Freeze') {
                # Preserve the frozen amortization ratio by assigning enough of the existing
                # acquisition cash budget to replacement technology before allocating goodwill.
                $acquiredIntangibles = [math]::Max($acquiredIntangibles, $amort-$intangibles)
                if ($acquiredIntangibles -gt $other) { throw "Insufficient replacement budget in $($case.ID) year $period" }
            }
            $intangibles += $acquiredIntangibles-$amort
            $goodwill += $other-$acquiredIntangibles
            $operatingEquity += $netIncome-$fcfe

            [decimal]$assets = $balances.Cash + $balances.AR + $balances.Prepaids + $balances.LongContractCosts + $property + $intangibles + $goodwill + $OpeningROU + $DeferredTaxAsset + $OpeningOtherAssets - $contractCosts
            [decimal]$liabilities = $balances.AP + $balances.Accruals + $balances.Deferred + $OpeningLease + $OpeningOtherLiabilities + $TaxPayable
            [decimal]$balanceDifference = $assets-$liabilities-$debt-$operatingEquity
            if ([math]::Abs($balanceDifference) -gt .0000001) { throw "Balance error in $($case.ID) year $period" }
            if ($property -lt -.0000001 -or $intangibles -lt -.0000001 -or $debt -lt 0) { throw "Negative modeled asset/debt in $($case.ID) year $period, PPE=$property, intangibles=$intangibles, debt=$debt" }

            [decimal]$df = Get-DiscountFactor $rate $period
            $pvFlows += $fcfe/$df
            $forecast.Add([pscustomobject]@{
                ID=$case.ID; Period=$period; CalendarEnd=$Date.AddYears($period).ToString('yyyy-MM-dd'); Creative=$lineSales[0]; Productivity=$lineSales[1]; CXO=$lineSales[2]; Residual=$lineSales[3]; Revenue=$sales; FiscalRevenue=$fiscal.Total; Growth=$sales/$previousSales-1; AIIncluded=$ai; SBCMemo=$sales*$SBCMemo[[Math]::Min($period-1,$SBCMemo.Length-1)]; COGS=$cogs; RD=$rd; SalesCost=$selling; GA=$ga; OperatingAmort=$amort; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$taxCharge; TaxRate=$tax; NetIncome=$netIncome; Dep=$dep; Amort=$amort; DA=$da; Capex=$capex; WCInvestment=$wci; Other=$other; Investment=$investment; Borrowing=$borrowing; FCFE=$fcfe; Cash=$balances.Cash; Receivables=$balances.AR; Prepaids=$balances.Prepaids; LongContractCosts=$balances.LongContractCosts; AP=$balances.AP; Accruals=$balances.Accruals; Deferred=$balances.Deferred; DeferredFactor=$cost[8]; NWC=$wc; PPE=$property; Intangibles=$intangibles; Goodwill=$goodwill; OtherNet=$fixedNet; Assets=$assets; OperatingLiabilities=$liabilities; Debt=$debt; OperatingEquity=$operatingEquity; BalanceCheck=$balanceDifference; StubOut=$startingStub; StubIn=$endingStub; PV=$fcfe/$df
            })
            $previousNWC = $wc
            $previousSales = $sales
            if ($period -le $ScheduledMaturities.Length) { $legacyParLeft -= $ScheduledMaturities[$period-1] }
        }
        $last = $forecast[-1]
        [decimal]$return = $case.R
        if ($return -eq 0) { $return = $rate }
        elseif ($ScenarioTest -eq 'Return') { $return += $Amount }
        [decimal]$terminalSales = $last.Revenue*(1+$growth)
        [decimal]$terminalEBIT = $terminalSales*$last.Margin
        [decimal]$termNetIncome = ($terminalEBIT-$last.Debt*$costDebt)*(1-$last.TaxRate)
        [decimal]$termNOPAT = $terminalEBIT*(1-$last.TaxRate)
        [decimal]$termInvestment = ($growth/$return)*$termNOPAT
        [decimal]$termBorrowing = $newDebtShare*$termInvestment
        [decimal]$termFlow = $termNetIncome-$termInvestment+$termBorrowing
        [decimal]$termValue = $termFlow/($rate-$growth)
        [decimal]$pvTerminal = $termValue/(Get-DiscountFactor $rate $case.N)
        [decimal]$raw = ($pvFlows+$pvTerminal+$excess)/$shareCount
        [decimal]$price = [Math]::Max([decimal]0,$raw)
        $weighted += $case.Prob*$price

        [pscustomobject]@{
            ID=$case.ID; Prob=$case.Prob; Rate=$rate; Growth=$growth; N=$case.N; Freeze=$case.Freeze; Return=$return; ReinvestmentShare=$growth/$return; TermRevenue=$terminalSales; TermEBIT=$terminalEBIT; TermNOPAT=$termNOPAT; TermNI=$termNetIncome; TermInvestment=$termInvestment; TermBorrowing=$termBorrowing; TermFCFE=$termFlow; TermValue=$termValue; PVTerminal=$pvTerminal; PVFlows=$pvFlows; Excess=$excess; Leverage=$leverage; Raw=$raw; Price=$price; Period5=$forecast[4].Revenue; Period10=$forecast[9].Revenue; LastGrowth=$last.Growth; LastMargin=$last.Margin; LastCapexRatio=$last.Capex/$last.Revenue; LastNWC=$last.NWC; Forecast=$forecast
        }
    }

    [decimal]$assetsInDistress = Sum-Decimal $DistressAssets
    if ($ScenarioTest -eq 'DistressRecovery') { $assetsInDistress = $Amount }
    [decimal]$claims = Sum-Decimal $DistressClaims
    [decimal]$rawDistress = ($assetsInDistress-$claims)/(Get-DiscountFactor $rate $DistressYear)/$shareCount
    [decimal]$flooredDistress = [Math]::Max([decimal]0,$rawDistress)
    $weighted += $DistressProb*$flooredDistress
    return [pscustomobject]@{
        Weighted=$weighted; Results=$results; DistressRaw=$rawDistress; DistressPrice=$flooredDistress; Excess=$excess; InitialCapital=$initialIC; L=$leverage; R=$rate
    }
}

if ((Get-DiscountFactor ([decimal]0.05) 2) * 100 -ne [decimal]110.25) { throw 'Decimal check failed' }
[decimal]$probSum = $DistressProb
foreach ($case in $cases) { $probSum += $case.Prob }
if ($probSum -ne 1) { throw 'Probabilities must sum to one' }

$base = Get-Valuation 'Base' 0
if ($Test -eq 'Screen') {
    $screenValues = foreach ($screen in $Screens) {
        $low = Get-Valuation $screen.Key $screen.Low
        $high = Get-Valuation $screen.Key $screen.High
        [pscustomobject]@{Assumption=$screen.Key; Low=$screen.Low; High=$screen.High; LowValue=$low.Weighted; HighValue=$high.Weighted; Span=[math]::Abs($high.Weighted-$low.Weighted)}
    }
    $screenValues | Sort-Object Span -Descending | Format-Table -AutoSize
    if ($Export) { $screenValues | Sort-Object Span -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/02-model-screen.csv" }
} elseif ($Test -eq 'Sensitivities') {
    $minus = Get-Valuation 'Rate' ([decimal](-.01))
    $plus = Get-Valuation 'Rate' ([decimal]0.01)
    $noBorrow = Get-Valuation 'NoBorrow' 0
    $freeze = Get-Valuation 'Freeze' 0
    $sensitivity = for ($j=0;$j -lt $cases.Count;$j++) {
        [pscustomobject]@{ID=$cases[$j].ID; Minus=$minus.Results[$j].Price; Plus=$plus.Results[$j].Price; NoBorrow=$noBorrow.Results[$j].Price; Freeze=$freeze.Results[$j].Price}
    }
    $sensitivity += [pscustomobject]@{ID='E'; Minus=$minus.DistressPrice; Plus=$plus.DistressPrice; NoBorrow=$noBorrow.DistressPrice; Freeze=$freeze.DistressPrice}
    $sensitivity += [pscustomobject]@{ID='Weighted'; Minus=$minus.Weighted; Plus=$plus.Weighted; NoBorrow=$noBorrow.Weighted; Freeze=$freeze.Weighted}
    $sensitivity | Format-Table -AutoSize
    if ($Export) { $sensitivity | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/02-model-sensitivities.csv" }
} else {
    $run = $base
    if ($Test -ne 'Base') { $run = Get-Valuation $Test $Setting }
    'r={0}; excess={1}; operating capital={2}; L={3}; weighted={4:F4}; distress raw={5:F4}; distress floor={6:F4}' -f $run.R,$run.Excess,$run.InitialCapital,$run.L,$run.Weighted,$run.DistressRaw,$run.DistressPrice
    $run.Results | Select-Object ID,Prob,N,Period5,Period10,LastGrowth,LastMargin,PVFlows,PVTerminal,Raw,Price | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
    if ($Export) {
        $run.Results | Select-Object -Property * -ExcludeProperty Forecast | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/02-model-terminal.csv"
        $run.Results.Forecast | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/02-model-forecast.csv"
    }
}




