param(
    [ValidateSet('Base','Rank','All')] [string]$Mode = 'Base',
    [string]$Assumption = '',
    [decimal]$Value = 0d
)
$ErrorActionPreference = 'Stop'

# USD millions, millions of shares. Filed cash, debt and equity are September 30, 2026.
$Treasury = 0.0508d
$ERP = 0.0462d
$BaseRate = $Treasury + $ERP
$Shares = 155.558399d
$OpeningCash = 735.8d
$OpeningDebt = 4177.7d
$OpeningEquity = 9.5d
$Excess = 0d
$L = $OpeningDebt / ($OpeningDebt + $OpeningEquity - $Excess)
$OpeningReceivables = 1723.1d
$OpeningInventory = 1326.5d
$OpeningPrepaid = 472.6d
$OpeningTradeAP = 723.9d
$OpeningAdvances = 67.8d
$OpeningAccruals = 735.4d
$OpeningRebates = 811.9d
$OpeningGuarantees = 51.6d
$TaxPayable = 105d
$OpeningPlant = 491.9d
$OpeningIntangibles = 1995.9d
$OpeningHeldAssets = 319.4d
$OpeningHeldLiabilities = 36.8d
$OpeningOtherAssets = 388.6d + 435d + 21d
$OtherLiabilities = 44.1d + (560.3d - 200d)
$OpeningPensions = 19.8d
$OpeningEnv = 566d
$OpeningDeposit = 200d
$Quarter4 = @{ Revenue=1090d; EBIT=178d; DA=42d; Capex=24d; SBC=6d; RD=62d; SGA=155d; Launch=72d }
$Quarter4Elapsed = 65d / 92d
$DecemberTail = 27d / 92d
$FutureDecemberFraction = $DecemberTail * 0.32d
$SaleCash = 210d + 105d
$RebateBridge = 210d
$CustomerBridge = 170d
$CashBridge = 0d

# Midpoints and defensible one-variable test bounds. Positive Cost adds expense.
$Base = [ordered]@{ Cost=0.050d; Launch=0.90d; CorePrice=-0.0045d; Growth=0.025d; Refi=0d; WC=0d; Capex=1d; Tax=0.22d; Legacy=1d; Disposals=$SaleCash; Project=1d }
$Ranges = [ordered]@{
    Cost=@(0.030d,0.080d); Launch=@(0.75d,1.22d); CorePrice=@(-0.012d,0.007d)
    Growth=@(0.015d,0.031d); Refi=@(-0.0075d,0.0125d); WC=@(-0.035d,0.045d)
    Capex=@(0.80d,1.30d); Tax=@(0.17d,0.28d); Legacy=@(0.75d,1.25d)
    Disposals=@(200d,355d); Project=@(0.73d,1.28d)
}

$Cases = @(
    @{ID='A'; Name='Portfolio Renewal'; P=0.25d; Hold=$true; Scale=$true; Target5=4005d; Target10=5300d; Fixed=1.00d; Refi=0.000d; Pay=@(120d,220d,300d,180d,80d,140d,150d,140d,120d,100d) }
    @{ID='B'; Name='Launch Replacement'; P=0.10d; Hold=$false; Scale=$true; Target5=3649d; Target10=4750d; Fixed=0.98d; Refi=0.003d; Pay=@(100d,180d,280d,150d,60d,115d,120d,110d,100d,85d) }
    @{ID='C'; Name='Formulation Defense'; P=0.25d; Hold=$true; Scale=$false; Target5=3115d; Target10=3850d; Fixed=0.96d; Refi=0.007d; Pay=@(80d,160d,250d,120d,50d,110d,100d,95d,85d,70d) }
    @{ID='D'; Name='Off Patent'; P=0.25d; Hold=$false; Scale=$false; Target5=2804d; Target10=3200d; Fixed=0.92d; Refi=0.012d; Pay=@(65d,120d,220d,80d,40d,90d,85d,80d,70d,60d) }
    @{ID='E'; Name='Creditor Restructuring'; P=0.15d}
)
# Core cohort dollars at FY26 comparable scale, with price and volume indexes initially 1.
$Cohorts = @(
    @{Name='Solo'; Family='Insect'; Anchor=430d; CashUnitCost=0.49d; Price=@(-0.12d,-0.08d,-0.03d,0d,0.01d,0.012d,0.015d,0.016d,0.017d,0.018d); Volume=@(0.02d,0.015d,0.01d,0.01d,0.01d,0.012d,0.012d,0.009d,0.007d,0.006d)}
    @{Name='Mix'; Family='Insect'; Anchor=270d; CashUnitCost=0.37d; Price=@(0d,0.01d,0.015d,0.018d,0.018d,0.018d,0.018d,0.015d,0.014d,0.014d); Volume=@(0.05d,0.05d,0.045d,0.040d,0.035d,0.030d,0.028d,0.015d,0.012d,0.010d)}
    @{Name='Cyaz'; Family='Insect'; Anchor=280d; CashUnitCost=0.45d; Price=@(-0.02d,-0.005d,0.01d,0.01d,0.015d,0.016d,0.016d,0.016d,0.017d,0.017d); Volume=@(0.035d,0.04d,0.04d,0.04d,0.035d,0.03d,0.025d,0.016d,0.012d,0.008d)}
    @{Name='Partner'; Family='Insect'; Anchor=280d; CashUnitCost=0.76d; Price=@(-0.20d,-0.07d,-0.02d,0d,0.012d,0.012d,0.015d,0.017d,0.017d,0.017d); Volume=@(-0.05d,0d,0.01d,0.012d,0.01d,0.01d,0.01d,0.009d,0.008d,0.008d)}
    @{Name='OtherInsect'; Family='Insect'; Anchor=450d; CashUnitCost=0.49d; Price=@(-0.03d,0d,0.01d,0.012d,0.015d,0.016d,0.017d,0.018d,0.018d,0.018d); Volume=@(0d,0.016d,0.012d,0.012d,0.012d,0.012d,0.012d,0.010d,0.008d,0.007d)}
    @{Name='CoreHerb'; Family='Herb'; Anchor=1030d; CashUnitCost=0.47d; Price=@(-0.025d,0d,0.012d,0.015d,0.017d,0.017d,0.018d,0.018d,0.018d,0.018d); Volume=@(0.016d,0.027d,0.025d,0.019d,0.019d,0.019d,0.018d,0.014d,0.010d,0.008d)}
    @{Name='CoreFung'; Family='Fung'; Anchor=310d; CashUnitCost=0.45d; Price=@(0d,0.008d,0.016d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d); Volume=@(0.025d,0.030d,0.028d,0.025d,0.025d,0.023d,0.021d,0.016d,0.012d,0.009d)}
    @{Name='Plant'; Family='Plant'; Anchor=210d; CashUnitCost=0.50d; Price=@(0.010d,0.016d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d); Volume=@(0.022d,0.030d,0.03d,0.027d,0.025d,0.023d,0.021d,0.016d,0.012d,0.009d)}
)
$LaunchHigh = @(
    @{Name='Fluindapyr'; Family='Fung'; Hectares=@(4.8d,8.5d,14d,18d,22d,27d,31d,33d,34d,35d); Price=25d; Cost=0.43d}
    @{Name='Isoflex'; Family='Herb'; Hectares=@(3.2d,7.8d,12d,15d,18d,21d,24d,26d,27d,28d); Price=16d; Cost=0.46d}
    @{Name='Dodhylex'; Family='Herb'; Hectares=@(0.5d,3.2d,6.5d,10d,14d,16d,19d,21d,22d,23d); Price=15d; Cost=0.47d}
    @{Name='Rimisoxafen'; Family='Herb'; Hectares=@(0d,1.8d,4d,8d,14d,18d,20d,22d,23d,24d); Price=14d; Cost=0.50d}
)
$LaunchLocal = @(
    @{Name='Fluindapyr'; Family='Fung'; Hectares=@(4.0d,4.5d,4.9d,5.2d,5.6d,5.9d,6.1d,6.2d,6.3d,6.4d); Price=23d; Cost=0.48d}
    @{Name='Isoflex'; Family='Herb'; Hectares=@(2.9d,3.6d,4.1d,4.5d,4.9d,5.3d,5.7d,5.9d,6.0d,6.1d); Price=15d; Cost=0.51d}
    @{Name='Dodhylex'; Family='Herb'; Hectares=@(0.4d,0.8d,1.3d,2d,2.9d,3.3d,3.6d,3.8d,3.9d,4d); Price=13d; Cost=0.53d}
    @{Name='Rimisoxafen'; Family='Herb'; Hectares=@(0d,0d,0.8d,1.5d,2.5d,3.9d,4.3d,4.6d,4.8d,4.9d); Price=12d; Cost=0.56d}
)
# Hectares above are modeled equivalent annual treatments, with channel mix embedded in price.
$Cycle = @(1d,1d,1d,1d,0.88d,0.95d,1d,1d,1d,1d)
$CyclePrice = @(1d,1d,1d,1d,0.950d,0.980d,1d,1d,1d,1d)
$UnitCost = @(1.00d,0.963d,0.943d,0.945d,0.955d,0.960d,0.968d,0.993d,1.024d,1.053d)
$Overhead = @(244d,233d,233d,239d,249d,247d,244d,253d,265d,277d)
$FixedSelling = @(369d,367d,369d,376d,383d,388d,393d,406d,422d,438d)
$ResearchFixed = @(224d,229d,233d,237d,240d,244d,248d,256d,265d,273d)
$RestructuringCash = @(117d,45d,15d,10d,10d,10d,10d,10d,10d,10d)
$EnvironmentalCash = @(43d,42d,42d,41d,39d,38d,34d,31d,29d,27d)
$OtherLegacyCash = @(24d,22d,20d,18d,15d,12d,9d,7d,5d,4d)
$PensionCash = @(5d,5d,4d,3d,2d,0.8d,0d,0d,0d,0d)
$CreditAmount = @(6d,11d,15d,14d,11d,8d,4d,0d,0d,0d)
$KnownPositive = @(200d,200d,165d,115d,60d,0d,0d,0d,0d,0d)
$KnownLocal = @(200d,200d,180d,75d,60d,40d,20d,0d,0d,0d)
$CostPhase = @(0.20d,0.40d,0.58d,0.70d,0.80d,0.90d,0.95d,1d,1d,1d)
$BankRate = @(0.0715d,0.0730d,0.0745d,0.0755d,0.0755d,0.0745d,0.0745d,0.0745d,0.0745d,0.0745d)
$PremiumPhase = @(0d,0.5d,1d,1d,1d,1d,1d,1d,1d,1d)
$FadeScaleOverhead = @(0d,4d,12d,20d,28d,36d,42d,54d,65d,75d)
$LeverageCeilings = @(6.75d,4.50d,3.75d,3.75d,3.75d,3.75d,3.75d,3.75d,3.75d,3.75d)
$MinCover = @(2.25d,2.50d,3.5d,3.5d,3.5d,3.5d,3.5d,3.5d,3.5d,3.5d)
$AdvanceRatio = @(0.059d,0.064d,0.067d,0.068d,0.070d,0.070d,0.070d,0.070d,0.070d,0.070d)
$Dso = @(132d,129d,126d,128d,133d,130d,124d,123d,122d,122d)
$Dio = @(195d,190d,184d,193d,206d,194d,181d,180d,179d,179d)
$Dpo = @(108d,108d,107d,105d,102d,104d,106d,106d,106d,106d)
$IntangAmort = @(94d,92d,88d,85d,82d,78d,74d,67d,62d,60d)

function Get-Max([decimal]$A, [decimal]$B) { if ($A -gt $B) { return $A }; return $B }
function Get-Min([decimal]$A, [decimal]$B) { if ($A -lt $B) { return $A }; return $B }
function Get-Pv([decimal]$Amount, [decimal]$DiscountRate, [int]$Years) {
    [decimal]$factor = 1d
    for ($j=0; $j -lt $Years; $j++) { $factor *= (1d + $DiscountRate) }
    return $Amount / $factor
}
if ((Get-Pv 121d 0.10d 2) -ne 100d) { throw 'Decimal discounting check failed.' }

function Get-FiscalOperations($Case, $Inputs) {
    $launchList = $LaunchLocal
    if ($Case.Scale) { $launchList = $LaunchHigh }
    $indexes = @{}
    foreach ($cohort in $Cohorts) { $indexes[$cohort.Name] = @{ Price=1d; Volume=1d } }
    for ($i=0; $i -lt 10; $i++) {
        $sales = @{ Insect=0d; Herb=0d; Fung=0d; Plant=0d; Launch=0d; Variable=0d }
        foreach ($cohort in $Cohorts) {
            $priceGrowth = $cohort.Price[$i]
            $volumeGrowth = $cohort.Volume[$i]
            if (!$Case.Hold) {
                if ($cohort.Name -eq 'Mix' -or $cohort.Name -eq 'Cyaz') {
                    if ($i -lt 3) { $priceGrowth -= 0.066d; $volumeGrowth -= 0.057d }
                    elseif ($i -lt 7) { $priceGrowth -= 0.014d; $volumeGrowth -= 0.024d }
                } elseif ($i -lt 7 -and $cohort.Name -ne 'Partner') {
                    $priceGrowth -= 0.007d
                    $volumeGrowth -= 0.008d
                }
            }
            if ($i -ge 1 -and $i -le 6 -and $cohort.Name -ne 'Partner') { $priceGrowth += $Inputs.CorePrice }
            $state = $indexes[$cohort.Name]
            $state.Price *= (1d + $priceGrowth)
            $state.Volume *= (1d + $volumeGrowth)
            $volume = $state.Volume * $Cycle[$i] / $CyclePrice[$i]
            $revenue = $cohort.Anchor * $state.Price * $volume * $CyclePrice[$i]
            $sales[$cohort.Family] += $revenue
            if ($cohort.Name -eq 'Partner') { $sales.Variable += $revenue * $cohort.CashUnitCost }
            else { $sales.Variable += $cohort.Anchor * $cohort.CashUnitCost * $volume * $UnitCost[$i] }
        }
        foreach ($launch in $launchList) {
            $revenue = $launch.Hectares[$i] * $launch.Price * $Cycle[$i] * $Inputs.Launch
            $sales[$launch.Family] += $revenue
            $sales.Launch += $revenue
            $sales.Variable += $revenue * $launch.Cost / $CyclePrice[$i]
        }
        $revenue = $sales.Insect + $sales.Herb + $sales.Fung + $sales.Plant
        $sbc = 25d + 0.90d * $i
        $rd = ($ResearchFixed[$i] * $Case.Fixed) + $sales.Launch * 0.030d
        $sga = ($FixedSelling[$i] * $Case.Fixed) + $revenue * 0.049d + $sales.Launch * 0.025d
        # Conversion, procurement and freight cost drift net of Foundation savings.
        # As shipment volumes rise, qualification, compliance and selling support need headcount.
        $cashCOGS = $sales.Variable + ($Overhead[$i] + $FadeScaleOverhead[$i]) * $Case.Fixed + $Inputs.Cost * $revenue * $CostPhase[$i]
        $plantDA = 0.017d * $revenue
        $capex = 0.024d * $revenue + 0.030d * $sales.Launch
        [pscustomobject]@{
            Insect=$sales.Insect; Herb=$sales.Herb; Fung=$sales.Fung; Plant=$sales.Plant; Launch=$sales.Launch
            Revenue=$revenue; COGS=$cashCOGS; RDS=$rd; SGA=$sga; SBC=$sbc; PlantDA=$plantDA; IntangDA=$IntangAmort[$i]
            Capex=$capex * $Inputs.Capex; OtherCapex=0.003d * $revenue + 0.005d * $sales.Launch
        }
    }
}

function Get-Opening {
    $elapsedEbit = $Quarter4.EBIT * $Quarter4Elapsed
    $elapsedDA = $Quarter4.DA * $Quarter4Elapsed
    $elapsedCapex = $Quarter4.Capex * $Quarter4Elapsed
    $elapsedInterest = $OpeningDebt * $BankRate[0] * 65d / 365d
    $elapsedTax = 11d
    $elapsedProject = 35d
    $elapsedLegacy = 12d
    $elapsedMinority = 0.5d
    $elapsedEarnings = $elapsedEbit - $elapsedInterest - $elapsedTax - $elapsedProject - $elapsedMinority
    # Unobserved YTD tag: collect the implied net amount with no assertion of interim cash generation.
    $measuredTiming = $RebateBridge - $CustomerBridge
    $elapsedNWC = $elapsedEarnings + $elapsedDA - $elapsedCapex - $elapsedLegacy - $CashBridge
    $receivables = $OpeningReceivables + $elapsedNWC - $measuredTiming
    $wc = $receivables + $OpeningInventory + $OpeningPrepaid - $OpeningTradeAP - ($OpeningAdvances + $CustomerBridge) - $OpeningAccruals - ($OpeningRebates - $RebateBridge) - $OpeningGuarantees - $TaxPayable
    return @{
        Cash=$OpeningCash + $CashBridge; Receivables=$receivables; Inventory=$OpeningInventory; TradeAP=$OpeningTradeAP
        Rebates=$OpeningRebates - $RebateBridge; Advances=$OpeningAdvances + $CustomerBridge; WC=$wc
        Plant=$OpeningPlant + $elapsedCapex - $elapsedDA * 0.38d
        Intang=$OpeningIntangibles - $elapsedDA * 0.62d; OtherAssets=$OpeningOtherAssets
        Env=$OpeningEnv - $elapsedLegacy; OtherLiab=$OtherLiabilities; Pension=$OpeningPensions
        Held=$OpeningHeldAssets - $OpeningHeldLiabilities; Deposit=$OpeningDeposit
        Debt=$OpeningDebt; Equity=$OpeningEquity + $elapsedEarnings
    }
}

function Get-CaseValue($Case, $Inputs, [decimal]$Rate, [bool]$NoBorrow, [bool]$NoFade) {
    if ($Case.ID -eq 'E') {
        # Asset monetizations against carrying balances, then priority and estate costs.
        $recovery = $OpeningCash + 0.80d*$OpeningReceivables + 0.55d*$OpeningInventory + 0.45d*$OpeningPrepaid + 0.65d*$OpeningPlant + 0.65d*$OpeningIntangibles + $Inputs.Disposals + 0.20d*$OpeningOtherAssets
        $claims = $OpeningDebt + $OpeningTradeAP + $OpeningAdvances + $OpeningDeposit + 0.55d*($OpeningAccruals + $OpeningRebates) + $OpeningGuarantees + $TaxPayable + $OpeningPensions + 0.75d*$OpeningEnv + 0.40d*$OtherLiabilities + 165d + 28.9d
        $raw = (Get-Pv ($recovery - $claims) $Rate 2) / $Shares
        return [pscustomobject]@{ID='E'; Raw=$raw; Value=(Get-Max 0d $raw); Recovery=$recovery; Claims=$claims}
    }
    $start = Get-Opening
    $fiscal = @(Get-FiscalOperations $Case $Inputs)
    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$pv = 0d
    $deposits = $KnownLocal
    if ($Case.Scale) { $deposits = $KnownPositive }
    $priorRow = $start
    [decimal]$priorRevenue = 3460.6d
    for ($i=0; $i -lt 10; $i++) {
        $current = $fiscal[$i]
        $op = @{}
        foreach ($property in $current.PSObject.Properties) {
            $name = $property.Name
            $op[$name] = $current.$name * (1d - $FutureDecemberFraction)
            if ($i -gt 0) { $op[$name] += $fiscal[$i-1].$name * $FutureDecemberFraction }
        }
        if ($i -eq 0) {
            $stubRevenue = $Quarter4.Revenue * $DecemberTail
            $op.Revenue += $stubRevenue
            $op.Insect += $stubRevenue * 0.465d
            $op.Herb += $stubRevenue * 0.360d
            $op.Fung += $stubRevenue * 0.110d
            $op.Plant += $stubRevenue * 0.065d
            $op.Launch += $Quarter4.Launch * $DecemberTail
            $op.COGS += ($Quarter4.Revenue - $Quarter4.EBIT - $Quarter4.DA - $Quarter4.RD - $Quarter4.SGA - $Quarter4.SBC) * $DecemberTail
            $op.RDS += $Quarter4.RD*$DecemberTail
            $op.SGA += $Quarter4.SGA*$DecemberTail
            $op.SBC += $Quarter4.SBC*$DecemberTail
            $op.PlantDA += $Quarter4.DA*$DecemberTail*0.38d
            $op.IntangDA += $Quarter4.DA*$DecemberTail*0.62d
            $op.Capex += $Quarter4.Capex*$DecemberTail*$Inputs.Capex
            $op.OtherCapex += 4d*$DecemberTail
        }
        $sales = $op.Revenue
        $depn = $op.PlantDA + $op.IntangDA
        $otherCapex = $op.OtherCapex
        $drawdown = $RestructuringCash[$i]
        if ($i -lt 3) { $drawdown *= $Inputs.Project }
        $ebit = $sales - $op.COGS - $op.RDS - $op.SGA - $op.SBC - $depn - $drawdown
        $legacy = $OtherLegacyCash[$i]*$Inputs.Legacy
        $env = $EnvironmentalCash[$i]*$Inputs.Legacy
        $benefits = $PensionCash[$i]
        $receivables = $sales * ($Dso[$i] / 365d + $Inputs.WC * $CostPhase[$i])
        $inventory = $op.COGS * $Dio[$i] / 365d
        $prepaid = $sales * 0.110d
        $tradeAP = $op.COGS * $Dpo[$i] / 365d
        $advances = $sales * $AdvanceRatio[$i]
        $rebates = $sales * 0.078d
        if ($i -eq 0) { $rebates += 100d }
        $currentAccruals = $sales * 0.144d
        $guarantees = $sales * 0.014d
        $operatingCash = Get-Max 440d ($sales*0.122d)
        if ($i -eq 0) { $operatingCash += 90d }
        if ($i -eq 1) { $operatingCash += 40d }
        $wc = $receivables + $inventory + $prepaid - $tradeAP - $advances - $rebates - $currentAccruals - $guarantees - $TaxPayable
        if ($NoFade -and $i -ge 7) {
            $hold = $rows[6]
            $ebit = $hold.Margin * $sales
            $depn = $hold.DA / $hold.Sales * $sales
            $op.PlantDA = $depn * 0.54d
            $op.IntangDA = $depn - $op.PlantDA
            $op.Capex = $hold.Capex / $hold.Sales * $sales
            $heldWC = $hold.WC / $hold.Sales * $sales
            $receivables += $heldWC - $wc
            $wc = $heldWC
            $operatingCash = $hold.Cash / $hold.Sales * $sales
        }
        $interestRate = $BankRate[$i] + $Case.Refi * $PremiumPhase[$i] + $Inputs.Refi * $CostPhase[$i]
        $discountableInterest = $priorRow.Debt * $interestRate
        $pbt = $ebit - $discountableInterest
        $tax = Get-Max 7d ((Get-Max 0d $pbt) * $Inputs.Tax - (Get-Min $CreditAmount[$i] ((Get-Max 0d $pbt)*0.10d)))
        $minority = $sales * 0.0006d
        $ni = $pbt - $tax - $minority
        $wcInvestment = $wc + $operatingCash - $deposits[$i] - ($priorRow.WC + $priorRow.Cash - $priorRow.Deposit)
        $sale = 0d
        if ($i -eq 0) { $sale = $Inputs.Disposals }
        $otherInvestment = $otherCapex + $legacy + $env + $benefits - $sale
        $netInv = $op.Capex - $depn + $wcInvestment + $otherInvestment
        # Leverage tests and rating pressure override mechanical near-100% financing.
        # Negative issuance is debt retirement; the matched sale cash is included above.
        $newBorrowing = 0d
        if (!$NoBorrow -and $i -ge 5) {
            $newBorrowing = Get-Min ($L * (Get-Max 0d $netInv)) (0.15d * (Get-Max 0d $netInv))
        }
        $netBorrowing = $newBorrowing - $Case.Pay[$i] - $sale
        $maxLeverage = $LeverageCeilings[$i]
        $minCoverage = $MinCover[$i]
        if ($Case.ID -eq 'C' -and $i -ge 2 -and $i -le 5) { $maxLeverage = 4.50d; $minCoverage = 3d }
        if ($Case.ID -eq 'D' -and $i -ge 1 -and $i -le 6) { $maxLeverage = 5.50d; $minCoverage = 2.30d }
        $runRateEbitda = $ebit + $depn + $drawdown
        $eligibleCash = Get-Max 0d ($operatingCash - 150d - 100d)
        $debtCeiling = Get-Min ($runRateEbitda * $maxLeverage + $eligibleCash) ($runRateEbitda / ($interestRate * $minCoverage))
        # The debt ceiling is a capacity proxy, not the technical covenant reconciliation.
        # Cure with asset-sale cash, cash retention or cash from existing owners at fixed share count.
        $netBorrowing = Get-Min $netBorrowing ((Get-Max 0d $debtCeiling) - $priorRow.Debt)
        $fcfe = $ni - $netInv + $netBorrowing
        $debt = $priorRow.Debt + $netBorrowing
        $plant = $priorRow.Plant + $op.Capex - $op.PlantDA
        $intang = $priorRow.Intang + $otherCapex - $op.IntangDA
        $envLiab = $priorRow.Env - $env
        $otherLiab = $priorRow.OtherLiab - $legacy
        $pensionLiab = $priorRow.Pension - $benefits
        $bookSaleGain = 0d
        if ($sale -gt 0d) { $bookSaleGain = $sale - $priorRow.Held }
        $equity = $priorRow.Equity + $ni + $bookSaleGain - $fcfe
        $assets = $operatingCash + $receivables + $inventory + $prepaid + $plant + $intang + $priorRow.OtherAssets
        $opLiab = $tradeAP + $advances + $rebates + $currentAccruals + $guarantees + $TaxPayable + $deposits[$i] + $envLiab + $otherLiab + $pensionLiab
        $gap = $assets - $opLiab - $debt - $equity
        if ($gap -gt 0.00001d -or $gap -lt (-0.00001d)) { throw "Unbalanced $($Case.ID) period $($i+1): $gap" }
        $flowPV = Get-Pv $fcfe $Rate ($i+1)
        $pv += $flowPV
        $rpt = [pscustomobject]@{
            P=($i+1); Sales=$sales; Growth=$sales/$priorRevenue-1d; Insect=$op.Insect; Herb=$op.Herb; Fung=$op.Fung; PlantHealth=$op.Plant; NewSales=$op.Launch
            CashCOGS=$op.COGS; SGA=$op.SGA; RD=$op.RDS; SBC=$op.SBC; Project=$drawdown; EBIT=$ebit; Margin=$ebit/$sales
            EBITDA=$runRateEbitda; Interest=$discountableInterest; DebtCeiling=$debtCeiling; Tax=$tax; Minority=$minority; NI=$ni; DA=$depn; Capex=$op.Capex
            WCInvestment=$wcInvestment; OtherInvest=$otherInvestment; NetInvestment=$netInv; Borrow=$netBorrowing; FCFE=$fcfe; PV=$flowPV
            Cash=$operatingCash; Receivables=$receivables; Inventory=$inventory; TradeAP=$tradeAP; Rebates=$rebates; Advances=$advances; WC=$wc; Deposit=$deposits[$i]
            Plant=$plant; Intang=$intang; Env=$envLiab; OtherLiab=$otherLiab; Pension=$pensionLiab; OtherAssets=$priorRow.OtherAssets; Held=0d
            OpLiab=$opLiab; Debt=$debt; Equity=$equity; Assets=$assets; Gap=$gap
        }
        $rows.Add($rpt)
        $priorRow = $rpt
        $priorRevenue = $sales
    }
    $last = $rows[9]
    $g = $Inputs.Growth
    $return = $Rate
    $terminalRevenue = $last.Sales * (1d + $g)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalInterest = $last.Debt * ($BankRate[9] + $Case.Refi + $Inputs.Refi)
    $terminalPbt = $terminalEBIT - $terminalInterest
    $terminalTax = Get-Max 7d ((Get-Max 0d $terminalPbt)*$Inputs.Tax)
    $terminalLegacyCash = ($EnvironmentalCash[9] + $OtherLegacyCash[9]) * $Inputs.Legacy * (1d + $g)
    $terminalNI = $terminalPbt - $terminalTax - $terminalRevenue*0.0006d - $terminalLegacyCash
    $terminalNOPAT = $terminalEBIT*(1d-$Inputs.Tax)
    $terminalInvestment = ($g/$return) * $terminalNOPAT
    $terminalDebtShare = $L
    if ($NoBorrow) { $terminalDebtShare = 0d }
    $terminalBorrow = $terminalDebtShare*$terminalInvestment
    $terminalFlow = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminal = $terminalFlow / ($Rate - $g)
    $pvTerminal = Get-Pv $terminal $Rate 10
    $raw = ($pv + $pvTerminal + $Excess) / $Shares
    return [pscustomobject]@{
        ID=$Case.ID; Raw=$raw; Value=(Get-Max 0d $raw); PV=$pv; PVTerminal=$pvTerminal; Terminal=$terminal; R=$return; Reinvestment=$g/$return
        TermSales=$terminalRevenue; TermEBIT=$terminalEBIT; TermInterest=$terminalInterest; TermTax=$terminalTax; TermNI=$terminalNI
        NOPAT=$terminalNOPAT; TermLegacy=$terminalLegacyCash; TermInvest=$terminalInvestment; TermBorrow=$terminalBorrow; TermFlow=$terminalFlow; Rows=$rows; Open=$start
    }
}

function Get-Results($Inputs, [decimal]$Rate, [bool]$NoBorrow=$false, [bool]$NoFade=$false) {
    foreach ($case in $Cases) { Get-CaseValue $case $Inputs $Rate $NoBorrow $NoFade }
}
function Get-Weighted($Results) {
    [decimal]$total = 0d
    for ($i=0; $i -lt $Cases.Count; $i++) { $total += $Cases[$i].P * $Results[$i].Value }
    return $total
}
function Write-RoundedTable($Rows, $Names) {
    foreach ($row in $Rows) {
        ($Names | ForEach-Object { $v = $row.$_; if ($v -is [decimal]) { [decimal]::Round($v,5) } else { $v } }) -join '|'
    }
}
if ($Assumption -ne '') {
    if (!$Base.Contains($Assumption)) { throw "Unknown assumption $Assumption" }
    $Base[$Assumption] = $Value
}
$results = @(Get-Results $Base $BaseRate)
'Rate={0}; L={1}; Shares={2}; Excess={3}; Weighted={4:N4}' -f $BaseRate,$L,$Shares,$Excess,(Get-Weighted $results)
foreach ($result in $results) {
    if ($result.ID -eq 'E') {
        'E Recovery={0:N2}; Claims={1:N2}; Unfloored={2:N4}; Value={3:N4}' -f $result.Recovery,$result.Claims,$result.Raw,$result.Value
        continue
    }
    '{0} Raw={1:N4}; Value={2:N4}; PV10={3:N2}; PVTV={4:N2}; TV={5:N2}; R={6}; Reinv%={7:P3}; TNi={8:N2}; TNOPAT={9:N2}; TInv={10:N2}; TBorrow={11:N2}; TFCFE={12:N2}' -f $result.ID,$result.Raw,$result.Value,$result.PV,$result.PVTerminal,$result.Terminal,$result.R,$result.Reinvestment,$result.TermNI,$result.NOPAT,$result.TermInvest,$result.TermBorrow,$result.TermFlow
    'P|Sales|Growth|Insect|Herb|Fung|PlantHealth|NewSales|CashCOGS|SGA|RD|SBC|Project|EBIT|Margin|Interest|Tax|NI|DA|Capex|WCInvestment|OtherInvest|Borrow|FCFE|PV|EBITDA|DebtCeiling'
    Write-RoundedTable $result.Rows @('P','Sales','Growth','Insect','Herb','Fung','PlantHealth','NewSales','CashCOGS','SGA','RD','SBC','Project','EBIT','Margin','Interest','Tax','NI','DA','Capex','WCInvestment','OtherInvest','Borrow','FCFE','PV','EBITDA','DebtCeiling')
    'P|Cash|Receivables|Inventory|TradeAP|Advances|Rebates|WC|Plant|Intang|Env|Pension|Deposit|Assets|OpLiab|Debt|Equity|Gap'
    Write-RoundedTable $result.Rows @('P','Cash','Receivables','Inventory','TradeAP','Advances','Rebates','WC','Plant','Intang','Env','Pension','Deposit','Assets','OpLiab','Debt','Equity','Gap')
    'Open: cash {0:N2}; AR {1:N2}; inventory {2:N2}; trade AP {3:N2}; advances {4:N2}; rebates {5:N2}; core WC {6:N2}; equity {7:N2}' -f $result.Open.Cash,$result.Open.Receivables,$result.Open.Inventory,$result.Open.TradeAP,$result.Open.Advances,$result.Open.Rebates,$result.Open.WC,$result.Open.Equity
    'Terminal: sales {0:N2}; EBIT {1:N2}; interest {2:N2}; tax {3:N2}; legacy {4:N2}' -f $result.TermSales,$result.TermEBIT,$result.TermInterest,$result.TermTax,$result.TermLegacy
}
if ($Mode -ne 'Base') {
    'Assumption|Low|High|WeightedLow|WeightedHigh|Span'
    $ranking = foreach ($key in $Ranges.Keys) {
        $saved = $Base[$key]
        $low = $Ranges[$key][0]; $high = $Ranges[$key][1]
        $Base[$key] = $low
        $vLow = Get-Weighted @(Get-Results $Base $BaseRate)
        $Base[$key] = $high
        $vHigh = Get-Weighted @(Get-Results $Base $BaseRate)
        $Base[$key] = $saved
        $span = Get-Max ($vLow-$vHigh) ($vHigh-$vLow)
        [pscustomobject]@{ Assumption=$key; Low=$low; High=$high; WeightedLow=$vLow; WeightedHigh=$vHigh; Span=$span }
    }
    Write-RoundedTable ($ranking | Sort-Object Span -Descending) @('Assumption','Low','High','WeightedLow','WeightedHigh','Span')
}
if ($Mode -eq 'All') {
    'ID|RateDown|RateUp|NoNewFunds|NoFade'
    $rateDown = @(Get-Results $Base ($BaseRate - 0.01d))
    $rateUp = @(Get-Results $Base ($BaseRate + 0.01d))
    $noNew = @(Get-Results $Base $BaseRate $true)
    $noFade = @(Get-Results $Base $BaseRate $false $true)
    for ($k=0; $k -lt $Cases.Count; $k++) { '{0}|{1:N4}|{2:N4}|{3:N4}|{4:N4}' -f $Cases[$k].ID,$rateDown[$k].Value,$rateUp[$k].Value,$noNew[$k].Value,$noFade[$k].Value }
    'Weighted|{0:N4}|{1:N4}|{2:N4}|{3:N4}' -f (Get-Weighted $rateDown),(Get-Weighted $rateUp),(Get-Weighted $noNew),(Get-Weighted $noFade)
}
