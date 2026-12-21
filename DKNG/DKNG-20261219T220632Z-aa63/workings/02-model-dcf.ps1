param([switch]$Publish, [switch]$Initial, [string]$Test = '', [decimal]$TestValue = 0)
$ErrorActionPreference = 'Stop'

# USD millions, millions of shares or users, and decimal rates. Values per user are USD.
$Treasury = 0.0498d
$ERP = 0.0462d
$Rate = $Treasury + $ERP
$Shares = 545.378090d
$OptionProceeds = 15.447d * 10.34d
$LtmSales = 6407.567d
$NineMonthSales = 4418.374d
$MidpointSales = 6450d
$NineMonthAdjustedEBITDA = -34.449d
$MidpointAdjustedEBITDA = 225d
$CashSeptember = 1100.921d
$MinimumCash = 400d
$EquityInvestment = 46.572d
$BookEquity = 179.636d
$BookLongDebt = 942.139d + 1251.341d
$CurrentDebt = 13d
$FaceDebt = 2236d
$Notes = 945d
$Loan1 = 591d
$Loan2 = 700d
$RefSOFR = .0417d
$WaiverFreeIncrement = 750d * .40d - 11.9d
$Q4 = @{Sports=1335d; Casino=535d; Events=80d; Other=81.626d; Tax=667d; Variable=523d; Marketing=380d; Tech=105d; DA=84d; SBC=95d; CashInterest=20d; CashTax=8d; Capex=65d; WC=35d; OtherCash=95d}
$Q4PortionElapsed = 80d / 92d
$Q4PortionRemaining = 12d / 92d
$Q4Mix = @{Sports=.35d; Casino=.27d; Events=.30d; Other=.27d; Tax=.33d; Variable=.32d; Marketing=.29d; Tech=.25d; GA=.25d; DA=.25d; SBC=.25d; Capex=.26d}
$Q4AdjustedEBITDA = $MidpointAdjustedEBITDA - $NineMonthAdjustedEBITDA
$Q4.GA = $MidpointSales - $NineMonthSales - $Q4AdjustedEBITDA - $Q4.Tax - $Q4.Variable - $Q4.Marketing - $Q4.Tech
$StubCashChange = ($Q4AdjustedEBITDA-$Q4.CashInterest-$Q4.CashTax-$Q4.Capex-$Q4.WC-$Q4.OtherCash) * $Q4PortionElapsed
$ExistingGoodwill = 1597.647d
$DepreciableCapital = 90.734d + 809.503d
$WorkAssets = 100.449d + 121.519d
$Payables = 858.953d
$OtherOperatingAssets = 11.402d + 557.020d + 76.790d + 98.839d
$OtherOperatingLiabs = 1029.824d + 8.762d + (17.997d-$CurrentDebt) + 80.965d + 100.079d + 141.700d
$ExistingFederalNOL = 4300d
$ExistingStateNOL = 4400d
$BookedEarnout = 28.993d
$Distress = @{AssetValue=1200d; Cash=200d; Costs=150d; Claims=2236d; Year=2; Probability=.02d}

# Initial ranges and their test direction were recorded before fresh evidence searches.
$inputs = [ordered]@{
    G=@(0.0275d,0.020d,0.035d)
    Hold=@(0d,-.010d,.014d)
    SportDemand=@(1d,.87d,1.15d)
    CasinoDemand=@(1d,.84d,1.18d)
    SportTax=@(.260d,.225d,.320d)
    CasinoTax=@(.330d,.28d,.40d)
    VariableCost=@(0d,-.018d,.025d)
    CoreMarketing=@(.139d,.112d,.175d)
    SharedOverhead=@(0d,-.013d,.017d)
    SBC=@(.033d,.025d,.05d)
    EventDemand=@(1d,.65d,1.30d)
    EventCost=@(.34d,.25d,.48d)
    CapitalIntensity=@(0d,-.006d,.012d)
    TermExcessReturn=@(.019d,.006d,.037d)
    WC=@(-.079d,-.102d,-.045d)
    StatTax=@(.252d,.228d,.284d)
    NOLUsable=@(.90d,.65d,1d)
    DebtSpread=@(0d,-.012d,.018d)
    OperatingCash=@($MinimumCash,275d,575d)
    StubCash=@($StubCashChange,-75d,145d)
    Ancillary=@(1d,.75d,1.25d)
    FederalAccess=@(.30d,.20d,.40d)
    ExchangeWinner=@(.15d,.10d,.20d)
    CasinoOpening=@(.15d,.10d,.20d)
    RestrictionRisk=@(.08d,.05d,.10d)
    DistressRisk=@(.02d,.01d,.04d)
}
# Revised after independent evidence. Preserve the original inputs for reproducible ranking.
$evidenceRevisions = @{CasinoTax=.320d; CoreMarketing=.150d}

# Anchors are periods 1, 3, 5, 7 and 10. Sport/Casino adults are serviceable
# adults in millions. Penetration is the annual active rate on that footprint.
# Event amounts are consumer trading volume, not contract count or total turnover.
$cases = @(
@{Id='A'; Name='State Gatekeeping'; P=.45d; R5=9000d; R10=12000d; Moat=$true; SA=@(157,164,171,178,187); SP=@(.0485d,.050d,.051d,.052d,.0535d); SS=@(8050,8450,8800,9160,9450); SH=@(.0745d,.0755d,.0735d,.073d,.073d); CA=@(34,38,44,49,54); CP=@(.033d,.035d,.037d,.038d,.040d); CS=@(1800,1830,1860,1930,2000); EV=@(6500,2200,2400,2700,3150); ET=@(.045d,.047d,.043d,.042d,.042d); O=@(1,1.12d,1.22d,1.30d,1.41d); Promo=@(.032d,.031d,.030d,.029d,.028d); EM=@(320,90,58,54,55); MC=0d; TR=0d; CR=0d; Cap=.031d; CapTail=.038d; Re=.066d; Inc=1d}
@{Id='B'; Name='Casino Legalization'; P=.15d; R5=10400d; R10=15800d; Moat=$true; SA=@(157,170,183,194,205); SP=@(.0485d,.0502d,.051d,.0516d,.052d); SS=@(8050,8270,8500,8800,9360); SH=@(.0745d,.075d,.074d,.073d,.073d); CA=@(34,45,57,69,79); CP=@(.033d,.035d,.038d,.040d,.043d); CS=@(1800,1840,1940,2050,2160); EV=@(6500,2200,2400,2700,3150); ET=@(.045d,.047d,.043d,.042d,.042d); O=@(1,1.17d,1.35d,1.54d,1.70d); Promo=@(.032d,.033d,.032d,.030d,.029d); EM=@(320,90,58,54,55); MC=.004d; TR=0d; CR=.010d; Cap=.034d; CapTail=.043d; Re=.065d; Inc=1d}
@{Id='C'; Name='Exchange Breakthrough'; P=.15d; R5=10000d; R10=14700d; Moat=$false; SA=@(157,159,166,176,185); SP=@(.0479d,.049d,.050d,.051d,.052d); SS=@(8000,8100,8500,8850,9300); SH=@(.0735d,.073d,.072d,.071d,.071d); CA=@(34,39,44,50,57); CP=@(.035d,.036d,.039d,.040d,.042d); CS=@(1750,1830,1900,1960,2020); EV=@(12900,21000,29000,42000,51500); ET=@(.054d,.052d,.047d,.048d,.051d); O=@(1.05d,1.17d,1.32d,1.47d,1.55d); Promo=@(.034d,.033d,.031d,.030d,.029d); EM=@(670,490,480,530,610); MC=.003d; TR=0d; CR=0d; Cap=.038d; CapTail=.044d; Re=.067d; Inc=1d}
@{Id='D'; Name='Liquidity Concentration'; P=.15d; R5=7800d; R10=9500d; Moat=$false; SA=@(157,160,165,174,185); SP=@(.047d,.0462d,.046d,.0455d,.046d); SS=@(7800,8030,8360,8575,8840); SH=@(.072d,.069d,.067d,.066d,.066d); CA=@(34,38,43,47,52); CP=@(.033d,.034d,.035d,.037d,.038d); CS=@(1740,1830,1870,1910,1940); EV=@(11700,8500,6000,6500,7000); ET=@(.046d,.039d,.035d,.034d,.034d); O=@(1.01d,1.18d,1.28d,1.29d,1.30d); Promo=@(.034d,.036d,.034d,.032d,.031d); EM=@(600,350,135,90,85); MC=.017d; TR=.003d; CR=0d; Cap=.035d; CapTail=.036d; Re=.075d; Inc=.45d}
@{Id='E'; Name='Wagering Restrictions'; P=.08d; R5=6900d; R10=7800d; Moat=$false; SA=@(157,159,164,172,180); SP=@(.047d,.0451d,.0443d,.0439d,.044d); SS=@(7900,7710,7900,8060,8220); SH=@(.0715d,.068d,.065d,.062d,.062d); CA=@(34,37,40,44,48); CP=@(.032d,.033d,.035d,.035d,.037d); CS=@(1750,1770,1810,1850,1870); EV=@(6500,2400,2300,2500,2700); ET=@(.042d,.047d,.045d,.042d,.041d); O=@(.99d,1.10d,1.18d,1.20d,1.21d); Promo=@(.031d,.029d,.026d,.025d,.024d); EM=@(330,75,49,44,44); MC=-.008d; TR=.055d; CR=.025d; Cap=.029d; CapTail=.036d; Re=.080d; Inc=0d}
)

function Get-Anchor([decimal[]]$Values,[int]$Year) {
    switch ($Year) {
        1 {return $Values[0]}; 2 {return ($Values[0]+$Values[1])/2}; 3 {return $Values[1]}
        4 {return ($Values[1]+$Values[2])/2}; 5 {return $Values[2]}; 6 {return ($Values[2]+$Values[3])/2}
        7 {return $Values[3]}; 8 {return $Values[3]+.42d*($Values[4]-$Values[3])}
        9 {return $Values[3]+.76d*($Values[4]-$Values[3])}; 10 {return $Values[4]}
        default {throw 'Unsupported forecast year.'}
    }
}

function Get-RateFactor([decimal]$Discount,[int]$Years) {
    $factor = 1d
    for($year=1;$year -le $Years;$year++){ $factor *= 1d + $Discount }
    return $factor
}

if ((Get-RateFactor .05d 2) -ne 1.1025d -or (121d / (Get-RateFactor .10d 2)) -ne 100d) { throw 'Decimal check failed.' }

function Get-StartingCapital($Settings) {
    $excessLast = $CashSeptember - $Settings.OperatingCash + $EquityInvestment
    $capitalLast = $BookLongDebt + $CurrentDebt + $BookEquity - $excessLast
    $capitalRoll = ($Q4.Capex-$Q4.DA+$Q4.WC) * $Q4PortionElapsed
    $openingCapital = $capitalLast + $capitalRoll
    $excess = $excessLast + $Settings.StubCash
    return @{LatestIC=$capitalLast; OpeningIC=$openingCapital; L=$FaceDebt/$capitalLast; Excess=$excess; Bridge=$excess+$OptionProceeds; Depreciable=$DepreciableCapital+($Q4.Capex-$Q4.DA)*$Q4PortionElapsed; Work=($WorkAssets-$Payables)+$Q4.WC*$Q4PortionElapsed}
}

function Get-RevenueAndCosts($Case,$S,[int]$Year) {
    $fade = ($Year-1d)/9d
    $sportsAdult = Get-Anchor $Case.SA $Year
    $sportsPenetration = (Get-Anchor $Case.SP $Year)*(1d+($S.SportDemand-1d)*$fade)
    $sportsStake = Get-Anchor $Case.SS $Year
    $handle = $sportsAdult*$sportsPenetration*$sportsStake
    $netHold = (Get-Anchor $Case.SH $Year) + $S.Hold*$fade
    $promoRate = Get-Anchor $Case.Promo $Year
    $sportRevenue = $handle*$netHold
    $casinoAdult = Get-Anchor $Case.CA $Year
    $casinoPenetration = (Get-Anchor $Case.CP $Year)*(1d+($S.CasinoDemand-1d)*$fade)
    $casinoSpend = Get-Anchor $Case.CS $Year
    $casinoRevenue = $casinoAdult*$casinoPenetration*$casinoSpend
    $consumerVolume = (Get-Anchor $Case.EV $Year)*(1d+($S.EventDemand-1d)*$fade)
    $eventTake = Get-Anchor $Case.ET $Year
    $eventRevenue = $consumerVolume*$eventTake
    $otherScale = (Get-Anchor $Case.O $Year)*(1d+($S.Ancillary-1d)*$fade)
    $otherRevenue = (2.8d*68d+34d*4.5d+85d)*$otherScale
    $revenue = $sportRevenue+$casinoRevenue+$eventRevenue+$otherRevenue
    $core = $revenue-$eventRevenue
    $sportsTaxRate = .255d + ($S.SportTax-.255d)*$fade + $Case.TR*(.20d+.80d*$fade)
    $casinoTaxRate = .322d + ($S.CasinoTax-.322d)*$fade + $Case.CR*(.20d+.80d*$fade)
    # Removing 35% of sportsbook promotions and 25% of casino promotions from
    # weighted taxable bases is a simplifying jurisdiction-mix assumption.
    $stateGrossBase = $handle*($netHold+.65d*$promoRate)
    $sportsTax = $stateGrossBase*$sportsTaxRate + $handle*.0025d
    if ($Case.Id -eq 'E') {
        # Move three points of E's incremental policy stress from GGR to wagers.
        # Illustrative later coverage is 30% of wagers at a $0.30 blended fee.
        $phase = .20d+.80d*$fade
        $sportsTax += ($handle/40d)*.30d*.30d*$phase - $stateGrossBase*.030d*$phase
    }
    $casinoTax = $casinoRevenue*(1d+.75d*.22d)*$casinoTaxRate
    $gamingTax = $sportsTax+$casinoTax+$otherRevenue*.10d
    $variable = $sportRevenue*(.184d-.012d*$fade+$S.VariableCost*$fade) + $casinoRevenue*(.225d-.020d*$fade+$S.VariableCost*$fade) + $eventRevenue*(.40d+($S.EventCost-.40d)*$fade) + $otherRevenue*.38d
    $coreMarketing = Get-Anchor @(.174d,.155d,.142d,.132d,$S.CoreMarketing) $Year
    $marketing = $core*($coreMarketing+$Case.MC*(.4d+.6d*$fade))+(Get-Anchor $Case.EM $Year)
    $tech = $core*(.057d-.012d*$fade+$S.SharedOverhead*$fade*.55d) + $eventRevenue*.045d
    $ga = $core*(.052d-.013d*$fade+$S.SharedOverhead*$fade*.45d) + $eventRevenue*.027d
    $da = $revenue * (Get-Anchor @(.043d,.036d,.030d,.026d,.025d) $Year)
    $sbc = $revenue*(.047d+($S.SBC-.047d)*$fade)
    $capex = $revenue*($Case.Cap+($Case.CapTail-$Case.Cap)*$fade+$S.CapitalIntensity*$fade)
    $otherInvestment = $core*(.0025d+.0005d*$fade) + $eventRevenue*.026d
    if ($Year -eq 1) {
        $sportRevenue += $Q4PortionRemaining*($Q4.Sports-$sportRevenue*$Q4Mix.Sports)
        $casinoRevenue += $Q4PortionRemaining*($Q4.Casino-$casinoRevenue*$Q4Mix.Casino)
        $eventRevenue += $Q4PortionRemaining*($Q4.Events-$eventRevenue*$Q4Mix.Events)
        $otherRevenue += $Q4PortionRemaining*($Q4.Other-$otherRevenue*$Q4Mix.Other)
        $gamingTax += $Q4PortionRemaining*($Q4.Tax-$gamingTax*$Q4Mix.Tax)
        $variable += $Q4PortionRemaining*($Q4.Variable-$variable*$Q4Mix.Variable)
        $marketing += $Q4PortionRemaining*($Q4.Marketing-$marketing*$Q4Mix.Marketing)
        $tech += $Q4PortionRemaining*($Q4.Tech-$tech*$Q4Mix.Tech)
        $ga += $Q4PortionRemaining*($Q4.GA-$ga*$Q4Mix.GA)
        $da += $Q4PortionRemaining*($Q4.DA-$da*$Q4Mix.DA)
        $sbc += $Q4PortionRemaining*($Q4.SBC-$sbc*$Q4Mix.SBC)
        $capex += $Q4PortionRemaining*($Q4.Capex-$capex*$Q4Mix.Capex)
        $revenue = $sportRevenue+$casinoRevenue+$eventRevenue+$otherRevenue
    }
    $ebit=$revenue-$gamingTax-$variable-$marketing-$tech-$ga-$da-$sbc
    return @{Sports=$sportRevenue; Casino=$casinoRevenue; Events=$eventRevenue; Other=$otherRevenue; Sales=$revenue; Tax=$gamingTax; Variable=$variable; Marketing=$marketing; Tech=$tech; GA=$ga; DA=$da; SBC=$sbc; Capex=$capex; EBIT=$ebit; OtherI=$otherInvestment; Handle=$handle; SportsAdults=$sportsAdult; SportsPenetration=$sportsPenetration; SportsStake=$sportsStake; Hold=$netHold; CasinoAdults=$casinoAdult; CasinoPenetration=$casinoPenetration; CasinoSpend=$casinoSpend; EventVolume=$consumerVolume; EventTake=$eventTake}
}

function Get-CaseValue($Case,$S,[decimal]$Discount,[bool]$NoDebt,[bool]$Freeze) {
    $start = Get-StartingCapital $S
    $return = $Discount
    if ($Case.Moat) { $return += $S.TermExcessReturn }
    $debt = $FaceDebt
    $cash = $S.OperatingCash
    $equipment = $start.Depreciable
    $work = $start.Work
    $additionalCapital = 0d
    $remainingOtherLiabs = $OtherOperatingLiabs
    $equity = $start.OpeningIC-$debt
    $fhNOL = $ExistingFederalNOL*$S.NOLUsable - ($Q4AdjustedEBITDA-$Q4.DA-$Q4.SBC-$Q4.CashInterest)*$Q4PortionElapsed
    $stNOL = $ExistingStateNOL*$S.NOLUsable*.60d
    $stateRate = $S.StatTax-.21d
    $pv = 0d
    $rows = [System.Collections.Generic.List[object]]::new()
    $anchor = Get-RevenueAndCosts $Case $S 7
    $anchorNwcRate = $S.WC-.004d
    for ($year=1;$year -le 10;$year++) {
        $o = Get-RevenueAndCosts $Case $S $year
        $rev = $o.Sales
        $nwcRatio = $S.WC-.004d*[math]::Max(0d,(10d-$year)/3d)
        if ($year -eq 1) { $nwcRatio = $S.WC-.012d }
        if ($Freeze -and $year -gt 7) {
            foreach($line in @('Tax','Variable','Marketing','Tech','GA','DA','SBC','Capex')) { $o[$line]=$rev*$anchor[$line]/$anchor.Sales }
            $o.EBIT=$rev-$o.Tax-$o.Variable-$o.Marketing-$o.Tech-$o.GA-$o.DA-$o.SBC
            $nwcRatio=$anchorNwcRate
        }
        $newCash = $S.OperatingCash*$rev/$MidpointSales
        $newWork = $nwcRatio*$rev
        $deltaWC = $newWork-$work+$newCash-$cash
        $capex = $o.Capex
        $earnoutPayment = 0d
        if ($year -eq 2) { $earnoutPayment=$BookedEarnout }
        $otherInvestment = $o.OtherI+$earnoutPayment
        # Fade owner reinvestment to the economic replacement/expansion level.
        # At P10 this puts net capex plus license and working-capital investment
        # on the same NOPAT/reinvestment policy used for perpetual growth.
        if ($year -gt 7 -and -not $Freeze) {
            $fade = ($year-7d)/3d
            $sustainableCapex = $o.DA + ($S.G/$return)*$o.EBIT*(1d-$S.StatTax) - $deltaWC - $otherInvestment
            $capex = [math]::Max($o.DA*.85d,$capex+($sustainableCapex-$capex)*$fade)
        }
        $netInv = $capex-$o.DA+$deltaWC+$otherInvestment
        $rolledRate = $Case.Re+$S.DebtSpread
        $interest = $debt*$rolledRate
        $firstYearInterest = $Loan1*($RefSOFR+.0175d)+$Loan2*($RefSOFR+.020d)+2.4d
        if ($year -eq 1) { $interest=$firstYearInterest }
        if ($year -eq 2) { $interest=$firstYearInterest+($debt-$Loan1-$Loan2)*$rolledRate*(279d/366d) }
        if ($year -ge 3 -and $year -le 5) { $interest=($Loan1+$Loan2)*($RefSOFR+.019d)+($debt-$Loan1-$Loan2)*$rolledRate+2.4d }
        $pretax = $o.EBIT-$interest
        $federal = 0d
        $state = 0d
        $cashFloor = [math]::Max(7d,$rev*.0015d)
        if ($pretax -gt 0d) {
            $federalOffset = [math]::Min($fhNOL,$pretax*.80d)
            $stateOffset = [math]::Min($stNOL,$pretax*.50d)
            $fhNOL -= $federalOffset
            $stNOL -= $stateOffset
            $federal = ($pretax-$federalOffset)*.21d
            $state = ($pretax-$stateOffset)*$stateRate
        } else {
            $fhNOL -= $pretax
            $stNOL -= $pretax*.60d
        }
        $incomeTax = [math]::Max($cashFloor,$federal+$state)
        $ni = $pretax-$incomeTax
        # Available lender commitment constrains net debt additions. Debt already
        # outstanding rolls at maturity. Positive owner distributions sweep cash.
        # E retains its existing balance, D uses only a portion of the headroom.
        $maxDebt = $FaceDebt + $WaiverFreeIncrement*$Case.Inc
        $borrow = 0d
        if ($netInv -lt 0d) {
            $borrow=[math]::Max($start.L*$netInv,-($debt-$FaceDebt*.85d))
        } elseif (-not $NoDebt) {
            $borrow=[math]::Min($start.L*$netInv,[math]::Max(0d,$maxDebt-$debt))
        }
        $fcfe = $ni-$netInv+$borrow
        $pvYear=$fcfe/(Get-RateFactor $Discount $year)
        $pv += $pvYear
        $openingDebt=$debt
        $debt+=$borrow
        $equity+=$ni-$fcfe
        $equipment+=$capex-$o.DA
        $additionalCapital+=$o.OtherI
        $remainingOtherLiabs-=$earnoutPayment
        $work=$newWork
        $cash=$newCash
        $workingAssets = $rev*.035d
        $tradeLiabs = $workingAssets-$work
        $assets = $cash+$workingAssets+$equipment+$ExistingGoodwill+$additionalCapital+$OtherOperatingAssets
        $liabs = $tradeLiabs+$remainingOtherLiabs+$debt
        if ([math]::Abs($assets-$liabs-$equity) -gt .00001d) { throw "Balance check failed in $($Case.Id) period $year. Assets=$assets liabilities=$liabs equity=$equity" }
        $rows.Add([pscustomobject]@{Id=$Case.Id; Y=$year; Sales=$rev; Sports=$o.Sports; Casino=$o.Casino; Events=$o.Events; Other=$o.Other; GamingTax=$o.Tax; Variable=$o.Variable; Marketing=$o.Marketing; Tech=$o.Tech; GA=$o.GA; DA=$o.DA; SBC=$o.SBC; EBIT=$o.EBIT; Margin=$o.EBIT/$rev; OpeningDebt=$openingDebt; Interest=$interest; Tax=$incomeTax; NI=$ni; Capex=$capex; WC=$deltaWC; OtherI=$otherInvestment; NetI=$netInv; Borrow=$borrow; FCFE=$fcfe; PV=$pvYear; Cash=$cash; WorkAssets=$workingAssets; PPE=$equipment; Goodwill=$ExistingGoodwill; OtherCapital=$additionalCapital; FixedAssets=$OtherOperatingAssets; A=$assets; TradeLiabs=$tradeLiabs; FixedLiabs=$remainingOtherLiabs; Debt=$debt; Eq=$equity; NOL=$fhNOL; StateNOL=$stNOL; Handle=$o.Handle; Hold=$o.Hold; SportsAdults=$o.SportsAdults; SportsPen=$o.SportsPenetration; SportsStake=$o.SportsStake; CasinoAdults=$o.CasinoAdults; CasinoPen=$o.CasinoPenetration; CasinoSpend=$o.CasinoSpend; EventVolume=$o.EventVolume; EventTake=$o.EventTake})
    }
    $last=$rows[9]
    $grow=1d+$S.G
    $terminalEBIT=$last.EBIT*$grow
    $terminalNOPAT=$terminalEBIT*(1d-$S.StatTax)
    $terminalInvest=($S.G/$return)*$terminalNOPAT
    if ($Freeze) {
        # Preserve pre-fade gross and net capital ratios as requested in this
        # sensitivity. Working capital grows with revenue at the frozen ratios.
        $terminalInvest=($last.Capex-$last.DA+$last.OtherI)*$grow+($last.Cash+$work)*$S.G
    }
    $termInterest=$debt*($Case.Re+$S.DebtSpread)
    $termNet=($terminalEBIT-$termInterest)*(1d-$S.StatTax)
    # At maturity lenders refinance existing debt and can grow it with revenue
    # in A/B/C, with partial headroom in D and no incremental credit in E.
    $termBorrow=0d
    if (-not $NoDebt) { $termBorrow=[math]::Min($start.L*$terminalInvest,$debt*$S.G*$Case.Inc) }
    $termFCFE=$termNet-$terminalInvest+$termBorrow
    $tv=$termFCFE/($Discount-$S.G)
    $pvt=$tv/(Get-RateFactor $Discount 10)
    $equityValue=$pv+$pvt+$start.Bridge
    return [pscustomobject]@{Id=$Case.Id; Name=$Case.Name; P=$Case.P; Raw=$equityValue/$Shares; Price=[math]::Max(0d,$equityValue/$Shares); Rows=$rows; Return=$return; IR=$terminalInvest/$terminalNOPAT; TerminalSales=$last.Sales*$grow; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalNI=$termNet; TerminalInterest=$termInterest; TerminalInvest=$terminalInvest; TerminalBorrow=$termBorrow; TerminalFCFE=$termFCFE; TV=$tv; PV10=$pv; PVTV=$pvt; Gap5=$rows[4].Sales/$Case.R5-1d; Gap10=$last.Sales/$Case.R10-1d; Growth10=$last.Sales/$rows[8].Sales-1d; Rates=$start}
}

function Get-Results($Settings,[decimal]$Discount,$NoDebt=$false,$Freeze=$false) {
    $winners = $Settings.ExchangeWinner+($Settings.FederalAccess-.30d)/2d
    $probabilities = @{
        A=1d-$Settings.FederalAccess-$Settings.CasinoOpening-$Settings.RestrictionRisk-$Settings.DistressRisk
        B=$Settings.CasinoOpening; C=$winners; D=$Settings.FederalAccess-$winners
        E=$Settings.RestrictionRisk; F=$Settings.DistressRisk
    }
    $values=@(foreach($case in $cases){
        $result = Get-CaseValue $case $Settings $Discount $NoDebt $Freeze
        $result.P = $probabilities[$case.Id]
        $result
    })
    $defaultRaw=($Distress.AssetValue+$Distress.Cash-$Distress.Costs-$Distress.Claims)/(Get-RateFactor $Discount $Distress.Year)/$Shares
    $values += [pscustomobject]@{Id='F';Name='Debt Restructuring';P=$probabilities.F;Raw=$defaultRaw;Price=[math]::Max(0d,$defaultRaw)}
    $weight=0d
    $probability=0d
    foreach($caseValue in $values){
        if ($caseValue.P -lt 0d -or $caseValue.P -gt 1d) {throw 'Outcome probability out of range.'}
        $weight+=$caseValue.P*$caseValue.Price
        $probability+=$caseValue.P
    }
    if ($probability -ne 1d){throw 'Probabilities do not sum to 1.'}
    return @{Cases=$values;Weighted=$weight}
}

$settings=@{}
foreach($key in $inputs.Keys) {$settings[$key]=$inputs[$key][0]}
if (-not $Initial) {foreach($key in $evidenceRevisions.Keys){$settings[$key]=$evidenceRevisions[$key]}}
if ($Test) {
    if (-not $settings.ContainsKey($Test)) {throw 'Unknown assumption.'}
    $settings[$Test]=$TestValue
}
$base = Get-Results $settings $Rate
$minus = Get-Results $settings ($Rate-.01d)
$plus = Get-Results $settings ($Rate+.01d)
$unfunded = Get-Results $settings $Rate $true
$frozen = Get-Results $settings $Rate $false $true
$sensitivity = for($i=0;$i -lt $base.Cases.Count;$i++){
    [pscustomobject]@{Id=$base.Cases[$i].Id; Base=$base.Cases[$i].Price; Minus=$minus.Cases[$i].Price; Plus=$plus.Cases[$i].Price; NoDebt=$unfunded.Cases[$i].Price; PreFade=$frozen.Cases[$i].Price}
}
$ranges = foreach($key in $inputs.Keys){
    $otherSettings=$settings.Clone()
    $otherSettings[$key]=$inputs[$key][1]
    $low=(Get-Results $otherSettings $Rate).Weighted
    $otherSettings[$key]=$inputs[$key][2]
    $high=(Get-Results $otherSettings $Rate).Weighted
    [pscustomobject]@{Key=$key;Input=$settings[$key];Low=$inputs[$key][1];High=$inputs[$key][2];ValueLow=$low;ValueHigh=$high;Swing=[math]::Abs($high-$low)}
}
$capital = Get-StartingCapital $settings
$cap2025 = 1259.096d+576.544d+6d+631.461d-(1127.545d-$settings.OperatingCash+18.938d)
$cap2024 = 1256.429d+1010.626d-(788.287d-$settings.OperatingCash+13.200d)
$capSep2025 = 1258.424d+577.522d+6d+7.367d+732.286d-(1228.275d-$settings.OperatingCash+19.388d)
$constants=[pscustomobject]@{R=$Rate;G=$settings.G;StartIC=$capital.LatestIC;L=$capital.L;Shares=$Shares;CashBridge=$settings.StubCash;Excess=$capital.Excess;OptionProceeds=$OptionProceeds;EquityBridge=$capital.Bridge;FY25ROIC=-15.817d*(1d-$settings.StatTax)/(($cap2024+$cap2025)/2d);LtmROIC=-403.696d*(1d-$settings.StatTax)/(($capSep2025+$capital.LatestIC)/2d);Weighted=$base.Weighted}
$constants | Format-List
$base.Cases | Select-Object Id,P,Raw,Price,Gap5,Gap10,Growth10,PV10,PVTV,Return,IR,TerminalInvest,TerminalBorrow | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
$ranges | Sort-Object Swing -Descending | Format-Table -AutoSize

if ($Publish) {
    $document=[ordered]@{Constants=$constants;Cases=$base.Cases;Sensitivity=@($sensitivity);Ranges=@($ranges | Sort-Object Swing -Descending);Portfolio=@($base.Weighted,$minus.Weighted,$plus.Weighted,$unfunded.Weighted,$frozen.Weighted)}
    $suffix = if ($Initial) {'initial'} else {'final'}
    $document | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath (Join-Path $PSScriptRoot "02-model-$suffix.json") -Encoding UTF8
}
