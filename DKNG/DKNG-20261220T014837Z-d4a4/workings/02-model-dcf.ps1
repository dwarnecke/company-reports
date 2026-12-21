$ErrorActionPreference = 'Stop'

# USD millions unless noted. Rates are decimals. Volume knots are in billions.
# Primary calibration and filing locations are in 02-model-sources.md.
$valuationDate = [datetime]'2026-12-19'
$treasury = 0.0498
$equityPremium = 0.0462
$terminalGrowth = 0.030
$shares = 545.378090
$optionCount = 15.447
$optionStrike = 10.34
$financial = @{
    Cash=1100.921; Restricted=11.402; UserCash=557.020; UserClaims=1029.824
    AR=100.449; Prepaid=121.519; AP=858.953; OtherCurrent=17.997
    PPE=90.734; Intangibles=809.503; Goodwill=1597.647; ROU=76.790
    Affiliate=46.572; Deposits=98.839; BookEquity=179.636
    LeaseCurrent=8.762; LeaseLong=80.965; LegacyIncomeTax=100.079
    OtherLong=141.700; DFSReserve=91.800; EarnoutCurrent=2.903; EarnoutLong=26.090
    Convert=945.0; Term1=591.0; Term2=700.0; CurrentTerm=13.0
    Term1Spot=0.0554; Term2Spot=0.0567; RevolverCommitment=750; RevolverFeeRate=.0030
    '9MRevenue'=4418.374; '9MAdjEBITDA'=-34.449
}
$fiscal26 = @{
    Revenue=6450.0; AdjEBITDA=225.0; Q4Sports=1255.0; Q4Casino=605.0
    Q4Pred=35.0; Q4PlayerYield=5.0; Q4Capex=63.0; Q4VendorAndPlayerCashUse=50.0
    Q4CashTax=8.0; Q4RSUWithholding=24.0
    Q4AdjEBITDAAddbacks=22.0; Q4SBC=88.0; Q4DA=77.0
}
$cutoff = @{
    FY26QuarterDays=92; ElapsedDays=80; FY27TailPct=.041
    OtherOperatingWCMove=50.0; MinimumCashRate=.0675
    AffiliateUnfunded=20.1
}
$tax = @{
    Federal=.21; StateNet=.0395; FederalLegacy=600.0; FederalNew=3700.0
    FederalCap=.80; StateOpening=2200.0; StateCap=.25
    FederalCredit=22.5; StateCredit=7.0; AnnualLegacyExpiry=100.0
    InterestATILimit=.30; CreditUseCap=.25; ForeignAndStateCashFloor=8.0
    StateExpirationYear=2045; StateCreditExpirationYear=2035; FederalCreditExpirationYear=2040
    FiniteShieldMaxYears=30
}
$operations = @{
    TTM=6407.567; ARRate=.0157; PrepaidRate=.0190; APRateStart=.126
    APRateEnd=.122; UserCashRate=.087; PlayerCashYield=.031; FixedRestricted=11.402
    LeaseAnnualGrowth=.020; PropertyCapexRate=.0038
    MaintenanceDA=.022; RecurringSBCStart=.047; RecurringSBCEnd=.029
    CoreTechStart=.061; CoreTechEnd=.052; CorporateStart=.069; CorporateEnd=.058
    SportsDirectStart=.166; SportsDirectEnd=.160; CasinoDirectStart=.231; CasinoDirectEnd=.215
    OtherDirect=.37; PredictionClearingPerContract=.0045; PredictionCashCostRate=.075
    PredictionCollateralPerBillion=.65; CashRefiFeeRate=.01
    AcquisitionDA=@(125,115,105,85,65,40,25,10,5,0)
    Demand=@(1,.914,.940,.970,.990,1,1,1,1,1)
    CostCycle=@(0,.017,.010,.005,.002,0,0,0,.003,.006)
    PromoCycle=@(0,.016,.010,.005,.002,0,0,0,.004,.008)
}
$distress = @{
    DatePeriod=2; UnrestrictedCash=520.0; VentureRecovery=15.0
    TransferableEBITDA=185.0; AppraisedMultiple=5.0; PriorityCost=180.0
    OtherResidualClaims=125.0; NetRevolverDraw=0.0
}

# Volume knots are for periods 1, 3, 5, 7, 9 and 10, before the demand shock.
# Other vectors are periods 1, 5 and 10, except PredSpend (periods 1, 3, 5, 10).
# Sports gross win = handle x hold; casino gross win is before incentives.
# Prediction brokerage/exchange/market-making rates in dollars per contract.
# Capex rates below are cash software, other is licensed assets and investment.
$cases = [ordered]@{
    S=@{
        Name='State-Led Growth'; P=.35; Research5=9400; Research10=12800
        Handle=@(59.3,70,77,84,89,92); Casino=@(2.67,3.6,4.38,5.30,5.96,6.20)
        Volume=@(20,7,7,7.2,7.5,7.8); Other=@(.382,.455,.517)
        Hold=@(.106,.109,.109); SportPromo=@(.305,.272,.270); CasinoPromo=@(.22,.19,.18)
        SportTax=@(.265,.265,.267); CasinoTax=@(.250,.250,.253)
        ExFee=@(.011,.010,.010); BrokerFee=@(.009,.007,.006); Maker=@(.004,.002,.001)
        PredPromo=@(.145,.12,.10); PredSpend=@(475,82,75,80)
        CoreMarketing=@(.184,.175,.173); Software=@(.029,.030,.032); OtherCapital=@(.0035,.0045,.0060)
        Refi=.066; TerminalDebtCost=.060
    }
    C=@{
        Name='Casino Legalization'; P=.15; Research5=12100; Research10=17000
        Handle=@(59.3,72,80,87,93,96); Casino=@(2.67,4.8,6.74,8.71,10.42,10.86)
        Volume=@(20,7.4,7.8,8.0,8.4,8.8); Other=@(.382,.459,.536)
        Hold=@(.106,.109,.109); SportPromo=@(.305,.272,.270); CasinoPromo=@(.22,.205,.18)
        SportTax=@(.265,.266,.267); CasinoTax=@(.250,.282,.272)
        ExFee=@(.011,.010,.010); BrokerFee=@(.009,.007,.006); Maker=@(.004,.002,.001)
        PredPromo=@(.145,.12,.10); PredSpend=@(475,85,78,84)
        CoreMarketing=@(.186,.187,.171); Software=@(.030,.034,.034); OtherCapital=@(.004,.008,.0085)
        Refi=.064; TerminalDebtCost=.058
    }
    E=@{
        Name='Exchange Breakthrough'; P=.20; Research5=12800; Research10=18800
        Handle=@(59.0,70,79,90,99,102); Casino=@(2.67,3.63,4.7,5.75,6.72,6.99)
        Volume=@(32,65,108,145,183,193); Other=@(.381,.457,.511)
        Hold=@(.106,.110,.111); SportPromo=@(.305,.273,.262); CasinoPromo=@(.22,.19,.18)
        SportTax=@(.265,.265,.267); CasinoTax=@(.250,.251,.253)
        ExFee=@(.0115,.011,.010); BrokerFee=@(.010,.009,.0085); Maker=@(.005,.004,.004)
        PredPromo=@(.15,.10,.08); PredSpend=@(688,640,890,1500)
        CoreMarketing=@(.184,.178,.174); Software=@(.033,.036,.037); OtherCapital=@(.005,.008,.0095)
        Refi=.066; TerminalDebtCost=.060
    }
    D=@{
        Name='Exchange Displacement'; P=.15; Research5=6600; Research10=8500
        Handle=@(58.7,55,58,64,66,68); Casino=@(2.65,2.9,3.25,3.55,3.81,3.95)
        Volume=@(24,17,13,13,13.5,14); Other=@(.372,.462,.568)
        Hold=@(.105,.098,.097); SportPromo=@(.310,.315,.300); CasinoPromo=@(.221,.206,.197)
        SportTax=@(.265,.272,.275); CasinoTax=@(.250,.253,.254)
        ExFee=@(.011,.010,.009); BrokerFee=@(.008,.006,.006); Maker=@(.004,.003,.002)
        PredPromo=@(.16,.13,.12); PredSpend=@(655,238,120,108)
        CoreMarketing=@(.190,.195,.178); Software=@(.032,.028,.028); OtherCapital=@(.0045,.004,.0045)
        Refi=.085; TerminalDebtCost=.070
    }
    T=@{
        Name='Tax Squeeze'; P=.08; Research5=7500; Research10=9600
        Handle=@(58.0,61,63,67,70,72); Casino=@(2.66,3.16,3.65,4.39,4.78,4.98)
        Volume=@(18,8,7.4,7.2,7.3,7.6); Other=@(.372,.430,.505)
        Hold=@(.106,.107,.106); SportPromo=@(.307,.339,.335); CasinoPromo=@(.22,.212,.205)
        SportTax=@(.269,.328,.325); CasinoTax=@(.255,.303,.306)
        ExFee=@(.011,.010,.010); BrokerFee=@(.009,.007,.006); Maker=@(.004,.002,.002)
        PredPromo=@(.15,.12,.10); PredSpend=@(455,87,73,74)
        CoreMarketing=@(.183,.178,.163); Software=@(.029,.028,.030); OtherCapital=@(.0035,.0035,.005)
        Refi=.077; TerminalDebtCost=.065
    }
    M=@{
        Name='Concession Reset'; P=.05; Research5=9300; Research10=12700
        Handle=@(59.3,69,76,82.9,87.9,90.8); Casino=@(2.67,3.6,4.38,5.30,5.96,6.20)
        Volume=@(20,7,7,7.2,7.5,7.8); Other=@(.382,.455,.517)
        Hold=@(.106,.109,.109); SportPromo=@(.305,.272,.270); CasinoPromo=@(.22,.19,.18)
        SportTax=@(.265,.265,.267); CasinoTax=@(.250,.250,.253)
        ExFee=@(.011,.010,.010); BrokerFee=@(.009,.007,.006); Maker=@(.004,.002,.001)
        PredPromo=@(.145,.12,.10); PredSpend=@(475,82,75,80)
        CoreMarketing=@(.184,.1745,.1725); Software=@(.029,.030,.032); OtherCapital=@(.0035,.0045,.0060)
        Refi=.066; TerminalDebtCost=.060
    }
}

function Get-Knot {
    param([double[]]$Values, [int[]]$Years, [int]$Period)
    for ($i = 1; $i -lt $Years.Count; $i++) {
        if ($Period -le $Years[$i]) {
            $fraction = ($Period - $Years[$i-1]) / ($Years[$i] - $Years[$i-1])
            return $Values[$i-1] + $fraction * ($Values[$i] - $Values[$i-1])
        }
    }
    return $Values[-1]
}

$requiredReturn = $treasury + $equityPremium
$debt0 = $financial.Convert + $financial.Term1 + $financial.Term2
$bookCapital = $debt0 + $financial.BookEquity
$debtShare = $debt0 / $bookCapital
$taxOrdinary = $tax.Federal + $tax.StateNet
$stubPct = ($cutoff.FY26QuarterDays - $cutoff.ElapsedDays) / $cutoff.FY26QuarterDays
$elapsedPct = $cutoff.ElapsedDays / $cutoff.FY26QuarterDays
$q4Revenue = $fiscal26.Revenue - $financial['9MRevenue']
$q4AdjEBITDA = $fiscal26.AdjEBITDA - $financial['9MAdjEBITDA']
$cashTermInterest = $financial.Term1 * $financial.Term1Spot + $financial.Term2 * $financial.Term2Spot
$revolverFee = $financial.RevolverCommitment*$financial.RevolverFeeRate
$q4Interest = ($cashTermInterest+$revolverFee) / 4
$q4CashChange = $q4AdjEBITDA - $q4Interest - $fiscal26.Q4CashTax -
    $fiscal26.Q4VendorAndPlayerCashUse - $fiscal26.Q4Capex - $fiscal26.Q4RSUWithholding
$cutoffCash = $financial.Cash + $elapsedPct*$q4CashChange
$minimumCash0 = $fiscal26.Revenue*$cutoff.MinimumCashRate
$optionsValue = $optionCount*$optionStrike
$grossExcess = $cutoffCash - $minimumCash0 + $financial.Affiliate
$legacyDeduction = $cutoff.AffiliateUnfunded + $financial.EarnoutCurrent +
    $financial.EarnoutLong + $financial.LegacyIncomeTax + $financial.DFSReserve
$excess = $grossExcess - $legacyDeduction + $optionsValue
$q4Other = $q4Revenue - $fiscal26.Q4Sports - $fiscal26.Q4Casino - $fiscal26.Q4Pred
$q4EBIT = $q4AdjEBITDA - $fiscal26.Q4SBC - $fiscal26.Q4DA - $fiscal26.Q4AdjEBITDAAddbacks
$q4Portion = @{
    Sports=$fiscal26.Q4Sports; Casino=$fiscal26.Q4Casino; Pred=$fiscal26.Q4Pred; Other=$q4Other
    GamingTax=690; Direct=420; SBC=$fiscal26.Q4SBC; DA=$fiscal26.Q4DA
    CoreTech=95; Corporate=95; Capex=$fiscal26.Q4Capex; OtherInv=5
}
$q4Portion.Marketing = $q4Revenue - $q4EBIT - $q4Portion.GamingTax - $q4Portion.Direct -
    $q4Portion.SBC - $q4Portion.DA - $q4Portion.CoreTech - $q4Portion.Corporate
$fundingGap = $financial.UserClaims - $financial.UserCash
$otherOperatingLiability = $financial.OtherCurrent - $financial.EarnoutCurrent - $financial.CurrentTerm +
    $financial.OtherLong - $financial.DFSReserve - $financial.EarnoutLong
$openingNWC = $minimumCash0 + $financial.Restricted + $financial.AR + $financial.Prepaid -
    $financial.AP - $fundingGap - $otherOperatingLiability + $elapsedPct*$cutoff.OtherOperatingWCMove
$openingFixed = $financial.PPE + $financial.Intangibles + $financial.Goodwill + $financial.Deposits +
    $elapsedPct*($fiscal26.Q4Capex + $q4Portion.OtherInv - $fiscal26.Q4DA)
$openingROU = $financial.ROU
$openingLease = $financial.LeaseCurrent + $financial.LeaseLong
$openingEquity = $openingNWC+$openingFixed+$openingROU-$openingLease-$debt0

function Get-OperatingRows {
    param([hashtable]$Case, [string]$ID, [switch]$NoCycle)
    $volumeYears = @(1,3,5,7,9,10)
    $rateYears = @(1,5,10)
    $spendYears = @(1,3,5,10)
    $previousRevenue = $fiscal26.Revenue
    for ($p = 1; $p -le 10; $p++) {
        $fraction = ($p - 1) / 9
        $demand = if ($NoCycle) { 1 } else { $operations.Demand[$p-1] }
        $promoCycle = if ($NoCycle) { 0 } else { $operations.PromoCycle[$p-1] }
        $marketingCycle = if ($NoCycle) { 0 } else { $operations.CostCycle[$p-1] }
        $handlePotential = Get-Knot $Case.Handle $volumeYears $p
        $newJurisdictionPct = Get-Knot @(0.015,0.035,0.01) $rateYears $p
        $newHandle = $handlePotential*$newJurisdictionPct
        $oldHandle = ($handlePotential - $newHandle)*$demand
        $handle = $oldHandle + $newHandle
        $sportHold = Get-Knot $Case.Hold $rateYears $p
        $sportPromo = (Get-Knot $Case.SportPromo $rateYears $p) + $promoCycle
        $casinoPotential = Get-Knot $Case.Casino $volumeYears $p
        $newCasinoPct = if ($ID -eq 'C') { Get-Knot @(.015,.24,.045) $rateYears $p } else { $newJurisdictionPct }
        $casinoNewGross = $casinoPotential*$newCasinoPct
        $casinoOldGross = ($casinoPotential-$casinoNewGross)*$demand
        $casinoGross = $casinoNewGross + $casinoOldGross
        $casinoPromo = (Get-Knot $Case.CasinoPromo $rateYears $p) + $promoCycle
        $predVolume = (Get-Knot $Case.Volume $volumeYears $p)*$demand
        $exchange = $predVolume*1000*(Get-Knot $Case.ExFee $rateYears $p)
        $brokerage = $predVolume*1000*(Get-Knot $Case.BrokerFee $rateYears $p)
        $marketMaker = $predVolume*1000*(Get-Knot $Case.Maker $rateYears $p)
        $predIncentives = ($exchange+$brokerage+$marketMaker)*(Get-Knot $Case.PredPromo $rateYears $p)
        $sportsGross = $handle*1000*$sportHold
        $sports = $sportsGross*(1-$sportPromo)
        $casino = $casinoGross*1000*(1-$casinoPromo)
        $pred = $exchange+$brokerage+$marketMaker-$predIncentives
        $otherService = 1000*(Get-Knot $Case.Other $rateYears $p)*($demand*.6+.4)
        $playerYield = ($sports+$casino+$pred)*$operations.UserCashRate*$operations.PlayerCashYield
        $other = $otherService+$playerYield
        $revenue = $sports + $casino + $pred + $other
        $core = $sports + $casino + $other

        $gamingTax = $sportsGross*(Get-Knot $Case.SportTax $rateYears $p) +
            $casinoGross*1000*(Get-Knot $Case.CasinoTax $rateYears $p)
        $sportsDirect = $sports*($operations.SportsDirectStart+($operations.SportsDirectEnd-$operations.SportsDirectStart)*$fraction)
        $casinoDirect = $casino*($operations.CasinoDirectStart+($operations.CasinoDirectEnd-$operations.CasinoDirectStart)*$fraction)
        $otherDirect = $other*$operations.OtherDirect
        $predictionDirect = $predVolume*1000*$operations.PredictionClearingPerContract + $pred*$operations.PredictionCashCostRate
        $predSpend = Get-Knot $Case.PredSpend $spendYears $p
        $direct = $sportsDirect+$casinoDirect+$otherDirect+$predictionDirect
        $marketing = $core*((Get-Knot $Case.CoreMarketing $rateYears $p)+$marketingCycle) + $predSpend
        $coreTech = $core*($operations.CoreTechStart+($operations.CoreTechEnd-$operations.CoreTechStart)*$fraction)+
            [math]::Max(28,0.054*$pred)
        $corporate = $revenue*($operations.CorporateStart+($operations.CorporateEnd-$operations.CorporateStart)*$fraction)
        $sbc = $revenue*($operations.RecurringSBCStart+($operations.RecurringSBCEnd-$operations.RecurringSBCStart)*$fraction)
        $da = $revenue*$operations.MaintenanceDA+$operations.AcquisitionDA[$p-1]
        $capex = $revenue*($operations.PropertyCapexRate+(Get-Knot $Case.Software $rateYears $p))
        $otherInv = $revenue*(Get-Knot $Case.OtherCapital $rateYears $p)
        $fiscal27Revenue = 0.0
        $fiscal27Adj = 0.0
        if ($p -eq 1) {
            $fiscal27Revenue = $revenue
            $fiscal27Adj = $revenue-$gamingTax-$direct-$marketing-$coreTech-$corporate
            $fiscalFraction = 1-$cutoff.FY27TailPct
            $sports = $sports*$fiscalFraction + $q4Portion.Sports*$stubPct
            $casino = $casino*$fiscalFraction + $q4Portion.Casino*$stubPct
            $pred = $pred*$fiscalFraction + $q4Portion.Pred*$stubPct
            $other = $other*$fiscalFraction + $q4Portion.Other*$stubPct
            $playerYield = $playerYield*$fiscalFraction+$fiscal26.Q4PlayerYield*$stubPct
            $revenue = $sports+$casino+$pred+$other
            $gamingTax = $gamingTax*$fiscalFraction + $q4Portion.GamingTax*$stubPct
            $direct = $direct*$fiscalFraction + $q4Portion.Direct*$stubPct
            $marketing = $marketing*$fiscalFraction + $q4Portion.Marketing*$stubPct
            $coreTech = $coreTech*$fiscalFraction + $q4Portion.CoreTech*$stubPct
            $corporate = $corporate*$fiscalFraction + $q4Portion.Corporate*$stubPct
            $sbc = $sbc*$fiscalFraction + $q4Portion.SBC*$stubPct
            $da = $da*$fiscalFraction + $q4Portion.DA*$stubPct
            $capex = $capex*$fiscalFraction + $q4Portion.Capex*$stubPct
            $otherInv = $otherInv*$fiscalFraction + $q4Portion.OtherInv*$stubPct
        }
        $ebit = $revenue-$gamingTax-$direct-$marketing-$coreTech-$corporate-$sbc-$da
        $userCash = $revenue*$operations.UserCashRate
        $minCash = $revenue*$cutoff.MinimumCashRate
        $wcAssets = $minCash+$operations.FixedRestricted+$userCash+$revenue*($operations.ARRate+$operations.PrepaidRate)
        $wcLiabs = ($userCash+$fundingGap) +
            $revenue*($operations.APRateStart+($operations.APRateEnd-$operations.APRateStart)*$fraction) +
            $otherOperatingLiability
        [pscustomobject][ordered]@{
            ID=$ID; Period=$p; Date=$valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Revenue=$revenue; Growth=$revenue/$previousRevenue-1
            Sports=$sports; Casino=$casino; Predictions=$pred; Other=$other; PlayerYield=$playerYield
            HandleB=$handle; NewHandleB=$newHandle; SportsGrossHold=$sportHold; SportsPromoPctOfGross=$sportPromo
            CasinoGrossB=$casinoGross; CasinoNewGrossB=$casinoNewGross; CasinoPromoPctOfGross=$casinoPromo
            PredVolumeB=$predVolume; Exchange=$exchange; Brokerage=$brokerage; Maker=$marketMaker; PredIncentives=$predIncentives
            GamingTax=$gamingTax; Direct=$direct; Marketing=$marketing; Tech=$coreTech; Corporate=$corporate; SBC=$sbc; DA=$da
            EBIT=$ebit; Margin=$ebit/$revenue; Capex=$capex; OtherInv=$otherInv
            WCA=$wcAssets; WCL=$wcLiabs; MinCash=$minCash; ReservedUser=$userCash
            PredCollateral=$operations.PredictionCollateralPerBillion*$predVolume
            Fiscal27Revenue=$fiscal27Revenue; Fiscal27Adj=$fiscal27Adj
        }
        $previousRevenue = $revenue
    }
}

function Get-CashTax {
    param([hashtable]$Pool, [int]$Period, [double]$EBIT, [double]$DA, [double]$Interest, [double]$Revenue)
    $calendarYear = $valuationDate.AddYears($Period).Year
    if ($Period -ge 6) { $Pool.Legacy = [math]::Max(0,$Pool.Legacy-$tax.AnnualLegacyExpiry) }
    if ($calendarYear -gt $tax.StateExpirationYear) { $Pool.State = 0.0 }
    if ($calendarYear -gt $tax.StateCreditExpirationYear) { $Pool.StateCredit = 0.0 }
    if ($calendarYear -gt $tax.FederalCreditExpirationYear) { $Pool.FederalCredit = 0.0 }
    $atiCapacity = [math]::Max(0,$tax.InterestATILimit*($EBIT+$DA))
    $allowedInterest = [math]::Min($Interest+$Pool.InterestCarry,$atiCapacity)
    $Pool.InterestCarry += $Interest-$allowedInterest
    $taxableBeforeNol = $EBIT-$allowedInterest
    if ($taxableBeforeNol -lt 0) {
        $Pool.Federal -= $taxableBeforeNol
        $Pool.State -= $taxableBeforeNol
    }
    $base = [math]::Max(0,$taxableBeforeNol)
    $usedLegacy = [math]::Min($base,$Pool.Legacy)
    $Pool.Legacy -= $usedLegacy
    $usedFederal = [math]::Min($Pool.Federal,$tax.FederalCap*($base-$usedLegacy))
    $Pool.Federal -= $usedFederal
    $usedState = [math]::Min($Pool.State,$tax.StateCap*$base)
    $Pool.State -= $usedState
    $federalDue = ($base-$usedLegacy-$usedFederal)*$tax.Federal
    $stateDue = ($base-$usedState)*$tax.StateNet
    $usedFedCredit = [math]::Min($Pool.FederalCredit,$federalDue*$tax.CreditUseCap)
    $usedStateCredit = [math]::Min($Pool.StateCredit,$stateDue*$tax.CreditUseCap)
    $Pool.FederalCredit -= $usedFedCredit
    $Pool.StateCredit -= $usedStateCredit
    return [math]::Max($tax.ForeignAndStateCashFloor*$Revenue/$fiscal26.Revenue,
        $federalDue+$stateDue-$usedFedCredit-$usedStateCredit)
}

function Get-Valuation {
    param([hashtable]$Case, [object[]]$Rows, [double]$Discount, [switch]$NoNewDebt, [switch]$Peak)
    $peakRow = $Rows | Sort-Object @{Expression='Margin';Descending=$true},@{Expression='Period';Descending=$false} | Select-Object -First 1
    $lenderFraction = if ($NoNewDebt) { 0.0 } else { $debtShare }
    $prevDebt = $debt0
    $prevNWC = $openingNWC
    $prevFixed = $openingFixed
    $prevEquity = $openingEquity
    $taxPool = @{
        Legacy=$tax.FederalLegacy; Federal=$tax.FederalNew; State=$tax.StateOpening
        FederalCredit=$tax.FederalCredit; StateCredit=$tax.StateCredit; InterestCarry=0.0
    }
    $prevCollateral = 0.0
    $pvAnnual = 0.0
    $tranches = @{
        Incremental=0.0; Term2=$financial.Term2; Term1=$financial.Term1; Convert=$financial.Convert
    }
    $maturities = @{
        2=@{ Tranche='Convert'; Date=[datetime]'2028-03-15'; Rate=0.0 }
        6=@{ Tranche='Term1'; Date=[datetime]'2032-03-04'; Rate=$financial.Term1Spot }
        7=@{ Tranche='Term2'; Date=[datetime]'2033-08-25'; Rate=$financial.Term2Spot }
    }
    $diagnostics = @()
    $yearResults = foreach ($inputRow in $Rows) {
        $row = $inputRow.PSObject.Copy()
        $p = $row.Period
        $revenue = $row.Revenue
        if ($Peak -and $p -ge $peakRow.Period) {
            foreach ($name in @('GamingTax','Direct','Marketing','Tech','Corporate','SBC','DA','EBIT','Capex','OtherInv','WCA','WCL','PredCollateral')) {
                $row.$name = $peakRow.$name/$peakRow.Revenue*$revenue
            }
            $row.Margin = $row.EBIT/$revenue
        }
        $wcNet = $row.WCA-$row.WCL
        $wcInvest = $wcNet-$prevNWC
        $otherInvest = $row.OtherInv+$row.PredCollateral-$prevCollateral
        $netInvestment = $row.Capex - $row.DA + $wcInvest + $otherInvest
        $newBorrowing = [math]::Max(-$prevDebt,$lenderFraction*$netInvestment)
        $endDebt = $prevDebt + $newBorrowing
        $interest = $tranches.Term1*$financial.Term1Spot + $tranches.Term2*$financial.Term2Spot +
            $tranches.Incremental*$Case.Refi + $revolverFee
        if ($maturities.ContainsKey($p)) {
            $maturity = $maturities[$p]
            $maturing = $tranches[$maturity.Tranche]
            $endDate = $valuationDate.AddYears($p)
            $refiFraction = ($endDate-$maturity.Date).Days / ($endDate-$valuationDate.AddYears($p-1)).Days
            $interest += $maturing*(($Case.Refi-$maturity.Rate)*$refiFraction+$operations.CashRefiFeeRate)
            $tranches.Incremental += $maturing
            $tranches[$maturity.Tranche] = 0.0
        }
        if ($newBorrowing -ge 0) {
            $tranches.Incremental += $newBorrowing
        } else {
            $remainingRepayment = -$newBorrowing
            foreach ($tranche in @('Incremental','Term2','Term1','Convert')) {
                $repayment = [math]::Min($tranches[$tranche],$remainingRepayment)
                $tranches[$tranche] -= $repayment
                $remainingRepayment -= $repayment
            }
        }
        $scheduledDebt = ($tranches.Values | Measure-Object -Sum).Sum
        if ([math]::Abs($scheduledDebt-$endDebt) -gt .000001) {
            throw "Debt schedule is out of balance for $($row.ID) period $p"
        }

        $ebit = $row.EBIT
        $normalizedPretax = $ebit - $interest
        $taxCash = Get-CashTax -Pool $taxPool -Period $p -EBIT $ebit -DA $row.DA -Interest $interest -Revenue $revenue
        $netIncome = $normalizedPretax-$taxCash
        $cashToOwners = $netIncome-$netInvestment+$newBorrowing
        $pv = $cashToOwners/[math]::Pow(1+$Discount,$p)
        $pvAnnual += $pv
        $fixed = $prevFixed+$row.Capex-$row.DA+$otherInvest
        $rou = $openingROU*[math]::Pow(1+$operations.LeaseAnnualGrowth,$p)
        $lease = $openingLease+($rou-$openingROU)
        $operatingAssets = $row.WCA+$fixed+$rou
        $operatingLiabs = $row.WCL+$lease
        $equity = $prevEquity+$netIncome-$cashToOwners
        $difference = $operatingAssets-$operatingLiabs-$endDebt-$equity
        if ([math]::Abs($difference) -gt .000001) { throw "Out-of-balance case $($row.ID) period $p ($difference)" }
        $adjProxy = $ebit+$row.DA+$row.SBC
        $diagnostics += [pscustomobject]@{
            Period=$p; EBITDARatio=$adjProxy
            GrossLeverage=if($adjProxy -gt 0){$endDebt/$adjProxy}else{[double]::PositiveInfinity}
            FirstLienLeverage=if($adjProxy -gt 0){[math]::Max(0,$endDebt-$row.MinCash-$tranches.Convert)/$adjProxy}else{[double]::PositiveInfinity}
        }

        $prevNWC = $wcNet
        $prevFixed = $fixed
        $prevDebt = $endDebt
        $prevEquity = $equity
        $prevCollateral = $row.PredCollateral
        foreach ($entry in ([ordered]@{
            Interest=$interest; CashTax=$taxCash; NetIncome=$netIncome; WCInvest=$wcInvest
            OtherInvest=$otherInvest; NetInvestment=$netInvestment; Borrow=$newBorrowing
            FixedCapital=$fixed; OpAssets=$operatingAssets; OpLiabs=$operatingLiabs
            Debt=$endDebt; OperatingEquity=$equity; BalanceCheck=$difference
            OwnerCF=$cashToOwners; PV=$pv; FederalNol=$taxPool.Legacy+$taxPool.Federal
            StateNol=$taxPool.State; InterestCarry=$taxPool.InterestCarry
        }).GetEnumerator()) { $row | Add-Member -NotePropertyName $entry.Key -NotePropertyValue $entry.Value }
        $row
    }
    $last = $yearResults[-1]
    $terminalRevenue = $last.Revenue*(1+$terminalGrowth)
    $terminalEbit = $last.Margin*$terminalRevenue
    $newCapitalReturn = $Discount
    $terminalNopat = $terminalEbit*(1-$taxOrdinary)
    $terminalReinvestment = $terminalGrowth/$newCapitalReturn*$terminalNopat
    $terminalBorrowing = $lenderFraction*$terminalReinvestment
    $terminalInterest = $last.Debt*$Case.TerminalDebtCost + $revolverFee*(1+$terminalGrowth)
    $terminalDA = $last.DA*(1+$terminalGrowth)
    $terminalStatutoryTaxes = ($terminalEbit-$terminalInterest)*$taxOrdinary
    $terminalTaxShieldPV = 0.0
    $actualFirstTerminalTax = $terminalStatutoryTaxes
    # Finite carryforwards enter Gordon as a first-year-equivalent tax reduction.
    # Do not apply a transient NOL-assisted tax rate to every year in perpetuity.
    for ($k = 1; $k -le $tax.FiniteShieldMaxYears; $k++) {
        if (($taxPool.Values | Measure-Object -Sum).Sum -le .000001) { break }
        $growthFactor = [math]::Pow(1+$terminalGrowth,$k-1)
        $actualTax = Get-CashTax -Pool $taxPool -Period ($last.Period+$k) -EBIT ($terminalEbit*$growthFactor) -DA ($terminalDA*$growthFactor) -Interest ($terminalInterest*$growthFactor) -Revenue ($terminalRevenue*$growthFactor)
        if ($k -eq 1) { $actualFirstTerminalTax = $actualTax }
        $terminalTaxShieldPV += ($terminalStatutoryTaxes*$growthFactor-$actualTax)/[math]::Pow(1+$Discount,$k)
    }
    $terminalTaxes = $terminalStatutoryTaxes - $terminalTaxShieldPV*($Discount-$terminalGrowth)
    $terminalNI = $terminalEbit-$terminalInterest-$terminalTaxes
    $terminalOwnerCF = $terminalNI-$terminalReinvestment+$terminalBorrowing
    $terminalCapex = $last.Capex*(1+$terminalGrowth)
    $terminalWC = $terminalGrowth*($last.WCA-$last.WCL)
    $terminalOtherCapital = $terminalReinvestment-($terminalCapex-$terminalDA+$terminalWC)
    $terminalDebtEnd = $last.Debt+$terminalBorrowing
    $terminalEquityEnd = $last.OperatingEquity+$terminalNI-$terminalOwnerCF
    # Terminal WC buckets and operating lease ROU/payable grow at g. The prior net
    # difference in the lease pair is carried inside net operating capital.
    $terminalLiabs = $last.OpLiabs*(1+$terminalGrowth)
    $terminalAssets = $last.OpAssets+($terminalLiabs-$last.OpLiabs)+$terminalReinvestment
    if ([math]::Abs($terminalAssets-$terminalLiabs-$terminalDebtEnd-$terminalEquityEnd) -gt .000001) {
        throw "Unbalanced terminal operating balance sheet for $($last.ID)"
    }
    $tv = $terminalOwnerCF/($Discount-$terminalGrowth)
    $pvTerminal = $tv/[math]::Pow(1+$Discount,$last.Period)
    $rawEquity = $pvAnnual+$pvTerminal+$excess
    if ($terminalNI -le 0) { throw "Terminal net income is nonpositive for $($last.ID)" }
    return [pscustomobject][ordered]@{
        ID=$last.ID; Rows=$yearResults; Diagnostics=$diagnostics; Discount=$Discount; NewReturn=$newCapitalReturn
        PeakPeriod=$peakRow.Period; P5=$yearResults[4].Revenue; P10=$last.Revenue
        P10Growth=$last.Growth; P10Margin=$last.Margin; PVAnnual=$pvAnnual
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalNOPAT=$terminalNopat
        ReinvestShare=$terminalGrowth/$newCapitalReturn; TerminalReinvestment=$terminalReinvestment
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC
        TerminalOtherCapital=$terminalOtherCapital; TerminalAssets=$terminalAssets; TerminalLiabs=$terminalLiabs
        TerminalDebtEnd=$terminalDebtEnd; TerminalEquityEnd=$terminalEquityEnd
        TerminalDebtOpen=$last.Debt; TerminalInterest=$terminalInterest; TerminalTax=$terminalTaxes
        TerminalTaxCashActual=$actualFirstTerminalTax; TerminalStatutoryTax=$terminalStatutoryTaxes
        TerminalTaxShieldAtP10=$terminalTaxShieldPV
        TerminalIncome=$terminalNI; TerminalBorrow=$terminalBorrowing; TerminalCF=$terminalOwnerCF
        TV=$tv; PVTerminal=$pvTerminal; Excess=$excess
        EquityUnfloored=$rawEquity; Equity=[math]::Max(0,$rawEquity)
        PerShare=[math]::Max(0,$rawEquity)/$shares
        ImpliedDebtGrowth=$terminalBorrowing/$last.Debt
    }
}

function Get-Distress {
    param([double]$Discount)
    $sale = $distress.TransferableEBITDA*$distress.AppraisedMultiple
    $gross = $distress.UnrestrictedCash+$distress.VentureRecovery+$sale
    $residual = $gross-$debt0-$distress.NetRevolverDraw-$distress.PriorityCost-$distress.OtherResidualClaims
    $pv = $residual/[math]::Pow(1+$Discount,$distress.DatePeriod)
    $breakEvenSale = $sale-$residual
    return [pscustomobject][ordered]@{
        Sale=$sale; Gross=$gross; BreakEvenSale=$breakEvenSale
        BreakEvenMultiple=$breakEvenSale/$distress.TransferableEBITDA; UnflooredAtRecovery=$residual; UnflooredPV=$pv
        UnflooredPerShare=$pv/$shares; PerShare=[math]::Max(0,$pv)/$shares
    }
}

$baseResults = [ordered]@{}
$summaries = foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $operating = @(Get-OperatingRows -Case $case -ID $id)
    $withoutCycle = @(Get-OperatingRows -Case $case -ID $id -NoCycle)
    $base = Get-Valuation -Case $case -Rows $operating -Discount $requiredReturn
    $baseResults[$id] = $base
    $low = Get-Valuation -Case $case -Rows $operating -Discount ($requiredReturn-.01)
    $high = Get-Valuation -Case $case -Rows $operating -Discount ($requiredReturn+.01)
    $noDebt = Get-Valuation -Case $case -Rows $operating -Discount $requiredReturn -NoNewDebt
    $peak = Get-Valuation -Case $case -Rows $operating -Discount $requiredReturn -Peak
    [pscustomobject][ordered]@{
        ID=$id; Name=$case.Name; Probability=$case.P
        Fiscal27Revenue=$operating[0].Fiscal27Revenue; Fiscal27AdjustedProxy=$operating[0].Fiscal27Adj
        Period5=$base.P5; P5vsResearch=$base.P5/$case.Research5-1
        Period10=$base.P10; P10vsResearch=$base.P10/$case.Research10-1
        P2RevenueShock=$operating[1].Revenue/$withoutCycle[1].Revenue-1
        P2MarginShock=$operating[1].Margin-$withoutCycle[1].Margin
        P10Growth=$base.P10Growth; P10Margin=$base.P10Margin
        P2GrossLeverage=$base.Diagnostics[1].GrossLeverage; P2FirstLienLeverage=$base.Diagnostics[1].FirstLienLeverage
        PeakPeriod=$base.PeakPeriod; PVAnnual=$base.PVAnnual; PVTerminal=$base.PVTerminal
        Unfloored=$base.EquityUnfloored; PerShare=$base.PerShare
        Minus100=$low.PerShare; Plus100=$high.PerShare; NoNewBorrow=$noDebt.PerShare; PeakMargin=$peak.PerShare
    }
}
$defaultResult = Get-Distress -Discount $requiredReturn
$summaries = @($summaries) + [pscustomobject][ordered]@{
    ID='R'; Name='Debt Restructuring'; Probability=.02
    Unfloored=$defaultResult.UnflooredPV; PerShare=$defaultResult.PerShare
    Minus100=(Get-Distress ($requiredReturn-.01)).PerShare
    Plus100=(Get-Distress ($requiredReturn+.01)).PerShare
    NoNewBorrow=$defaultResult.PerShare; PeakMargin=$defaultResult.PerShare
}
if ([math]::Abs(($summaries.Probability | Measure-Object -Sum).Sum-1) -gt .000001) { throw 'Outcome probabilities must sum to one' }

$targetDirectory = $PSScriptRoot
$annualRows = foreach ($key in $baseResults.Keys) { $baseResults[$key].Rows }
$terminalRows = foreach ($key in $baseResults.Keys) { $baseResults[$key] | Select-Object * -ExcludeProperty Rows,Diagnostics }
$annualRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $targetDirectory '02-model-annual.csv')
$terminalRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $targetDirectory '02-model-terminal.csv')
$summaries | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $targetDirectory '02-model-summary.csv')
$defaultResult | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $targetDirectory '02-model-recovery.csv')
$weighted = ($summaries | ForEach-Object { $_.PerShare*$_.Probability } | Measure-Object -Sum).Sum
[pscustomobject][ordered]@{
    ValuationDate=$valuationDate.ToString('yyyy-MM-dd'); Treasury=$treasury; ERP=$equityPremium
    RequiredReturn=$requiredReturn; LongRunGrowth=$terminalGrowth; Shares=$shares
    OpeningDebt=$debt0; BookInvestedCapital=$bookCapital; DebtShare=$debtShare
    Q4Revenue=$q4Revenue; Q4AdjEBITDA=$q4AdjEBITDA; Q4EBITProxy=$q4EBIT
    Q4CashChange=$q4CashChange; CutoffCash=$cutoffCash; MinCash=$minimumCash0
    GrossExcessAssets=$grossExcess; LegacyDeductions=$legacyDeduction
    OptionsProceeds=$optionsValue; NetExcessAssets=$excess; OpeningNWC=$openingNWC
    OpeningFixed=$openingFixed; OpeningOperatingEquity=$openingEquity; WeightedPerShare=$weighted
} | Format-List | Out-String -Width 200
$summaries | Format-Table ID,Period5,Period10,P10Growth,P10Margin,P2GrossLeverage,PeakPeriod,PerShare,Minus100,Plus100,NoNewBorrow,PeakMargin -AutoSize | Out-String -Width 220
$defaultResult | Format-List | Out-String -Width 180
