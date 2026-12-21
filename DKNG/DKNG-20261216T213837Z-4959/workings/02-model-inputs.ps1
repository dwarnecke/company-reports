# US$ millions except product-unit inputs and dollar-per-share outputs.
$Treasury = 0.0484d
$Erp = 0.0462d
$Shares = 545.378090d
$TerminalGrowth = 0.035d
$ValuationDate = [datetime]'2026-12-16'

$CashSeptember = 1100.921d
$CashMinimum = 500d
$VentureInvestments = 46.572d
$BookEquitySeptember = 179.636d
$GrossDebtSeptember = 2236d
$Convertible = 945d
$TermB1 = 591d
$TermB2 = 700d
$TermB1Rate = 0.0554d
$TermB2Rate = 0.0567d
$FacilityFees = 2.4d
$LatestGrossCapital = $GrossDebtSeptember + $BookEquitySeptember
$DebtShare = $GrossDebtSeptember / $LatestGrossCapital

# Sep 30 to Dec 16: estimate actual treasury cash rather than equity earnings.
$Fiscal2026Revenue = 6450d
$ReportedNineMonthRevenue = 4418.374d
$Fiscal2026AdjustedEbitda = 225d
$ReportedNineMonthAdjustedEbitda = -34.449d
$ElapsedQ4 = 77d / 92d
$RemainingQ4 = 15d / 92d
$CashCapexToDate = 59d
$CashInterestToDate = 17d
$CashTaxToDate = 5d
$CashWorkingCapitalUse = 47d
$CashOtherToDate = 9d
$StubQ4RevenueMix = @(1410d, 485d, 38d, 98.626d)
$FollowingYearQ4Weights = @(0.355d, 0.278d, 0.340d, 0.325d)
$CashBridge = ($Fiscal2026AdjustedEbitda - $ReportedNineMonthAdjustedEbitda) * $ElapsedQ4 - $CashCapexToDate - $CashInterestToDate - $CashTaxToDate - $CashWorkingCapitalUse - $CashOtherToDate
$CashAtValuation = $CashSeptember + $CashBridge
$ExcessAssets = $CashAtValuation - $CashMinimum + $VentureInvestments

$CoreWcSeptember = 100.449d + 121.519d - 858.953d - 17.997d
$UserAndRestrictedAssets = 557.020d + 11.402d
$UserLiabilities = 1029.824d
$FixedAssetsSeptember = 90.734d + 809.503d + 1597.647d + 76.790d + 98.839d
$ContingentAcquisitionBalance = 28.993d
$OtherOperatingLiabilities = 8.762d + 80.965d + 100.079d + 141.700d - $ContingentAcquisitionBalance
$NetOpeningCoreWc = $CoreWcSeptember + $CashWorkingCapitalUse
$OpeningFixedNet = $FixedAssetsSeptember - $OtherOperatingLiabilities - $ContingentAcquisitionBalance
$OpeningFederalLegacyNol = 600d
$OpeningFederalOtherNol = 3700d
$FederalTax = 0.21d
$StateTax = 0.05d
$UsableStateNol = 1700d
$StateShelterLimit = 0.35d
$TaxLeakage = 0.00135d
$TerminalTax = $FederalTax + $StateTax
$LegacyDa = @(138d, 130d, 117d, 103d, 87d, 66d, 48d, 32d, 16d, 0d)
$PreFadeYear = 7
$AnchorYears = @(1, 3, 5, 7, 9, 10)

# Rows contain P1/P3/P5/P7/P9/P10 anchors. P1 revenue gets a fiscal stub bridge.
# Sport: monthly payers (m), annual handle per payer ($), net hold.
# Casino: monthly payers (m), annual stakes per payer ($), net win rate.
# Predictions: monthly traders (m), single-counted annual volume per trader ($),
# captured fee after incentives, and market-making contribution to revenue ($m).
# Other: annual paid fantasy entries (m), annual courier orders (m), ancillary revenue ($m).
$Cases = [ordered]@{
    A = @{
        Name='State-Led Gaming'; P=0.50d; Price=0.066d; P5=11000d; P10=16000d
        SportUsers=@(3.10d,3.40d,3.75d,4.05d,4.40d,4.50d); SportSpend=@(19700d,20800d,22000d,23500d,24400d,24800d); SportHold=@(.073d,.077d,.079d,.0815d,.0802d,.0805d)
        CasinoUsers=@(.96d,1.16d,1.45d,1.71d,2.035d,2.10d); CasinoSpend=@(50500d,53500d,57000d,61000d,64500d,65500d); CasinoHold=@(.043d,.044d,.0455d,.0455d,.045d,.045d)
        PredUsers=@(.45d,.20d,.20d,.23d,.25d,.26d); PredSpend=@(15000d,11000d,13000d,14500d,16500d,17000d); PredFee=@(.038d,.040d,.044d,.042d,.041d,.041d); Maker=@(37d,19d,36d,23d,20d,20d)
        Fantasy=@(111d,130d,147d,151d,157d,162d); Lottery=@(41d,47d,52d,54d,55d,56d); Misc=@(75d,100d,120d,104d,91d,79d)
        SportTax=@(.262d,.267d,.274d,.280d,.295d,.302d); CasinoTax=@(.351d,.355d,.360d,.364d,.372d,.375d)
        CoreMarketing=@(.181d,.162d,.144d,.126d,.140d,.144d); PredMarketing=@(310d,112d,75d,79d,83d,85d)
        Tech=@(425d,490d,580d,685d,780d,825d); Admin=@(384d,428d,490d,550d,620d,653d)
        Capex=@(.034d,.031d,.030d,.028d,.029d,.030d); DAratio=@(.026d,.027d,.028d,.028d,.027d,.027d); Wc=@(-.088d,-.095d,-.098d,-.100d,-.092d,-.090d)
        Collateral=@(50d,30d,35d,40d,43d,44d); Earnout=@(12d,17d,0d)
    }
    B = @{
        Name='Direct Exchange'; P=0.25d; Price=0.068d; P5=13500d; P10=21500d
        SportUsers=@(3.10d,3.43d,3.80d,3.98d,4.05d,4.14d); SportSpend=@(19700d,20900d,22200d,23100d,23900d,24400d); SportHold=@(.073d,.077d,.0805d,.081d,.0795d,.0795d)
        CasinoUsers=@(.97d,1.14d,1.38d,1.78d,2.18d,2.25d); CasinoSpend=@(51000d,53500d,55000d,59500d,65000d,66500d); CasinoHold=@(.043d,.044d,.045d,.0455d,.0455d,.0455d)
        PredUsers=@(.72d,1.30d,1.80d,2.55d,3.20d,3.30d); PredSpend=@(21500d,24100d,28000d,32800d,37000d,38000d); PredFee=@(.044d,.046d,.048d,.046d,.044d,.044d); Maker=@(44d,160d,280d,355d,455d,480d)
        Fantasy=@(115d,135d,149d,159d,176d,182d); Lottery=@(43d,48d,54d,58d,62d,64d); Misc=@(79d,104d,111d,109d,112d,111d)
        SportTax=@(.262d,.268d,.274d,.280d,.293d,.299d); CasinoTax=@(.351d,.355d,.361d,.365d,.372d,.375d)
        CoreMarketing=@(.176d,.158d,.142d,.125d,.136d,.142d); PredMarketing=@(740d,765d,830d,1000d,1200d,1325d)
        Tech=@(465d,620d,785d,945d,1110d,1190d); Admin=@(410d,490d,590d,690d,790d,840d)
        Capex=@(.040d,.041d,.037d,.034d,.034d,.034d); DAratio=@(.028d,.029d,.031d,.031d,.030d,.030d); Wc=@(-.085d,-.088d,-.091d,-.094d,-.089d,-.086d)
        Collateral=@(120d,220d,330d,445d,540d,565d); Earnout=@(12d,17d,35d,30d)
    }
    C = @{
        Name='Broker-Led Markets'; P=0.15d; Price=0.070d; P5=10500d; P10=14500d
        SportUsers=@(3.08d,3.28d,3.57d,3.78d,4.02d,4.13d); SportSpend=@(19550d,20500d,21600d,22200d,22900d,23400d); SportHold=@(.072d,.074d,.078d,.078d,.0770d,.0765d)
        CasinoUsers=@(.96d,1.15d,1.41d,1.60d,1.83d,1.90d); CasinoSpend=@(50000d,53300d,56000d,60200d,63800d,65000d); CasinoHold=@(.043d,.044d,.0444d,.0454d,.0455d,.0455d)
        PredUsers=@(.62d,.54d,.60d,.76d,1.02d,1.08d); PredSpend=@(19000d,20800d,23000d,25200d,29100d,30000d); PredFee=@(.043d,.028d,.026d,.024d,.023d,.023d); Maker=@(45d,32d,40d,47d,97d,105d)
        Fantasy=@(110d,129d,145d,153d,166d,173d); Lottery=@(41d,48d,53d,56d,61d,63d); Misc=@(76d,98d,115d,100d,79d,80d)
        SportTax=@(.264d,.270d,.277d,.284d,.297d,.302d); CasinoTax=@(.351d,.357d,.362d,.367d,.375d,.378d)
        CoreMarketing=@(.183d,.165d,.150d,.138d,.152d,.157d); PredMarketing=@(565d,213d,117d,164d,210d,237d)
        Tech=@(450d,525d,560d,640d,715d,755d); Admin=@(400d,442d,475d,531d,590d,622d)
        Capex=@(.037d,.032d,.029d,.028d,.029d,.030d); DAratio=@(.027d,.028d,.028d,.028d,.027d,.027d); Wc=@(-.086d,-.091d,-.096d,-.097d,-.091d,-.088d)
        Collateral=@(100d,90d,100d,118d,140d,150d); Earnout=@(12d,17d,0d)
    }
    D = @{
        Name='Binding Gaming Limits'; P=0.08d; Price=0.080d; P5=7500d; P10=9500d
        SportUsers=@(3.05d,2.91d,2.68d,2.69d,2.75d,2.85d); SportSpend=@(19300d,19500d,21100d,21300d,22000d,22200d); SportHold=@(.070d,.068d,.069d,.071d,.071d,.0713d)
        CasinoUsers=@(.93d,1.05d,1.27d,1.39d,1.52d,1.56d); CasinoSpend=@(49000d,53000d,56000d,59000d,62000d,63000d); CasinoHold=@(.041d,.042d,.0435d,.044d,.0437d,.0438d)
        PredUsers=@(.35d,.18d,.17d,.19d,.25d,.26d); PredSpend=@(13000d,10500d,12400d,14600d,17500d,18000d); PredFee=@(.036d,.036d,.038d,.039d,.040d,.040d); Maker=@(28d,19d,20d,18d,14d,14d)
        Fantasy=@(105d,104d,108d,115d,124d,128d); Lottery=@(39d,39d,41d,43d,47d,48d); Misc=@(72d,55d,38d,47d,62d,72d)
        SportTax=@(.273d,.286d,.307d,.311d,.314d,.315d); CasinoTax=@(.355d,.369d,.381d,.385d,.390d,.391d)
        CoreMarketing=@(.181d,.158d,.140d,.134d,.142d,.144d); PredMarketing=@(275d,80d,49d,52d,57d,58d)
        Tech=@(425d,465d,485d,499d,547d,568d); Admin=@(392d,405d,420d,447d,486d,504d)
        Capex=@(.034d,.030d,.028d,.027d,.028d,.029d); DAratio=@(.026d,.027d,.027d,.027d,.027d,.027d); Wc=@(-.088d,-.089d,-.089d,-.091d,-.088d,-.087d)
        Collateral=@(52d,38d,31d,31d,34d,36d); Earnout=@(12d,17d,0d)
    }
    E = @{Name='Creditor Restructuring'; P=.02d; EventYear=2; Sale=1050d; Cash=350d; OtherAssets=125d; FinancialClaims=2236d; PriorityClaims=180d}
}

$Settings = @{
    Growth=$TerminalGrowth; SportsHold=0d; SportsTax=0d; CasinoScale=1d; Marketing=0d
    ExchangeFee=0d; SportsScale=1d; CasinoTax=0d; FixedOpex=1d; Sbc=.027d
    Capex=0d; CashMinimum=$CashMinimum; Refi=0d; FederalNol=1d; DirectAcquisition=1d
}

# Judgment ranges used in the pre-research one-at-a-time screen.
$Ranges = [ordered]@{
    SportsHold=@(-.009d,.006d); SportsTax=@(-.025d,.040d); CasinoScale=@(.80d,1.24d)
    Marketing=@(-.025d,.035d); ExchangeFee=@(-.016d,.013d); SportsScale=@(.87d,1.14d)
    CasinoTax=@(-.040d,.055d); FixedOpex=@(.89d,1.17d); Sbc=@(.020d,.038d)
    Growth=@(.028d,.040d); Capex=@(-.004d,.009d); CashMinimum=@(410d,650d)
    Refi=@(-.010d,.019d); FederalNol=@(.79d,1.09d); DirectAcquisition=@(.80d,1.30d)
}

# Changes after the initial screen and primary-source checks. Both phase in
# after P1, reaching their full adjustment in P7.
$ResearchKeys = @('Marketing','SportsTax','ExchangeFee','CasinoTax','SportsHold')
$ResearchChanges = @{ ExchangeFee=-.004d; CasinoTax=-.015d }
