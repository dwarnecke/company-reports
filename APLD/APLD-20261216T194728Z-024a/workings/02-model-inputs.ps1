# APLD valuation inputs. Cash figures in USD billions, shares in billions.
$VDate = [datetime]'2026-12-16'
$Treasury = [decimal]0.0484
$ERP = [decimal]0.0462
$Tax = [decimal]0.24
$NovemberBasic = [decimal]0.321551578
$AugustUnvestedRSU = [decimal]0.007767668
$AugustUnvestedPSU = [decimal]0.007475000
$AugustGrossWarrants = [decimal]0.0281
$NovemberTotalPreferredShares = 75998
$AugustE1Shares = 61831
$IllustrativeSeriesGConversionPrice = 34d
$NovemberSeriesGUnits = $NovemberTotalPreferredShares - $AugustE1Shares
$SeriesGCommon = [decimal]($NovemberSeriesGUnits*1000) / $IllustrativeSeriesGConversionPrice / 1000000000
$Shares = $NovemberBasic + $AugustUnvestedRSU + $AugustUnvestedPSU + $AugustGrossWarrants + $SeriesGCommon
$AugustFaceDebt = [decimal]6.721605
$AugustFinanceLeases = [decimal]0.045947
$AugustPermanentEquity = [decimal]1.608156
$AugustMac = [decimal]2.010873
$AugustE1 = [decimal]0.056373
$AugustG = [decimal]0.124929
$LiquidSecuritiesGross = [decimal]0.0425
$LiquidSecuritiesTaxBasis = [decimal]0.002
$Excess = $LiquidSecuritiesGross - ($LiquidSecuritiesGross - $LiquidSecuritiesTaxBasis) * $Tax
$L = ($AugustFaceDebt + $AugustFinanceLeases) / ($AugustFaceDebt + $AugustFinanceLeases + $AugustPermanentEquity + $AugustMac + $AugustE1 + $AugustG - $LiquidSecuritiesGross)
$AugustCash = [decimal]3.677943
$AugustPP = [decimal]6.330411
$AugustFinROU = [decimal]0.109887
$AugustOrdinaryNCI = [decimal]0.005684
$NewNote = [decimal]1.489
$NewNoteCoupon = [decimal]0.085
$NewNoteIssue = [decimal]0.95607
$NewNoteEscrow = [decimal]0.989
$NewNoteFailurePrincipalCash = $NewNoteEscrow*$NewNoteIssue + ($NewNote-$NewNoteEscrow)*.96607d
$OpenSenior = $AugustFaceDebt + $AugustFinanceLeases - [decimal]0.013 + $NewNote
$OpenInterest = 2.350d * .0925d + 2.150d * .0675d + 1.590d * .070d + .450d * .0275d + (.181605d + .032947d) * .073d + $NewNote * $NewNoteCoupon
$OpenNWC = [decimal]-0.27
$KeepOperatingCash = [decimal]0.62
$FutureCashUse = [decimal[]]@(0.70,0.25,0.05,0,0,0,0,0,0,0)
$StubConstruction = [decimal]1.85
$StubCloudCapex = [decimal]0.06
$StubDepreciation = [decimal]0.08
$StubOperatingCashUse = [decimal]0.18
$StubFeesAndLeases = [decimal]0.038
$PostQuarterSeriesGGross = 1.465d - .815d - .075d - .275d
$PostQuarterSeriesGFees = .0002d
$JVInitialLoan = [decimal]0.220
$ExternalCloudEquity = [decimal]0.153
$CloudPreferred = [decimal]0.010
$OpenProjectCash = $AugustCash + $NewNote * $NewNoteIssue + $ExternalCloudEquity + $CloudPreferred + $PostQuarterSeriesGGross - $PostQuarterSeriesGFees - $StubConstruction - $StubCloudCapex - $StubOperatingCashUse - $StubFeesAndLeases - $JVInitialLoan
$OpenPP = $AugustPP + $AugustFinROU + $StubConstruction + $StubCloudCapex - $StubDepreciation
$OpenMac = $AugustMac * (1 + [decimal]0.1275 * 107 / 365)
$OpenE1 = $AugustE1
$OpenNCI = $AugustOrdinaryNCI + $ExternalCloudEquity + $CloudPreferred
$OpenOther = $JVInitialLoan + [decimal]0.20
$OpenNOL = [decimal]0.55
$OpenDisallowedInterest = [decimal]0.08
$InterestTaxLimit = [decimal]0.30
$TopCoInvestorPct = [decimal]0.135
$MacPaidIn = [decimal]1.825
$MacFloor = [decimal]1.8
$MacRate = [decimal[]]@(0.1275,0.1275,0.1275,0.1275,0.13625,0.145,0,0,0,0)
$MacExitYear = 6
$ExistingRefinanced = [decimal[]]@(0.13,0.24,0.34,2.55,2.25,2.20,0,0,0,0)
$SignedEscalator = [decimal]0.020
$NewEscalator = [decimal]0.019
$HpcLife = [decimal]27
$CloudLife = [decimal]4.5
$FitOutPerMW = [decimal]0.00155
$FitMargin = [decimal]0.046027
$InitialFitFY = [decimal]0.55
$RentWorkingFactor = [decimal]0.045
$FitWorkingFactor = [decimal]0.10
$CloudWorkingFactor = [decimal]0.05
$ConstructionPayableFactor = [decimal]0.10
$CloudGPUCost = [decimal]0.000038
$CloudGPUCount = [decimal[]]@(12000,20000,25900,29500,30300,30600,30800,31500,32300,32950)
$CloudHourlyRate = [decimal[]]@(3.7,3.9,4.04,4.11,4.14,4.14,4.15,4.16,4.17,4.20)
$CloudUtilization = [decimal[]]@(0.74,0.77,0.79,0.80,0.82,0.82,0.82,0.82,0.82,0.82)
$CloudRecovery = [decimal[]]@(0,0.014,0.03,0.044,0.06,0.06,0.04,0.02,0.02,0.02)
$LegacyMW = [decimal[]]@(265,210,180,160,145,128,115,105,95,91)
$CorporateSBC = [decimal[]]@(0.170,0.14,0.115,0.095,0.080,0.070,0.063,0.058,0.055,0.052)
$CashTaxFloor = [decimal]0.003
$LateRefreshStep = [decimal]0.002
$FinalRefresh = [decimal]0.020
$FY25GrossCapital = .869485d + .147055d + .497688d + .136037d
$FY26GrossCapital = 5.306680d + .058316d + 1.724508d + 2.019069d
$FY26OperatingLoss = -.236462d

# Group, MW, estimated ready-for-service date, and group MW/TCV/term used for contract pricing.
$SignedSites = @(
    @('PF1',100,'2025-10-01',400,10.71,15),@('PF1',75,'2026-07-01',400,10.71,15),
    @('PF1',75,'2026-10-01',400,10.71,15),@('PF1',150,'2027-06-01',400,10.71,15),
    @('PF2',25,'2026-11-24',200,4.82,15),@('PF2',50,'2027-01-01',200,4.82,15),
    @('PF2',75,'2027-03-01',200,4.82,15),@('PF2',50,'2027-05-01',200,4.82,15),
    @('PF3',150,'2027-11-01',300,7.50,15),@('PF3',150,'2028-09-01',300,7.50,15),
    @('DF1',150,'2027-08-15',300,7.50,15),@('DF1',150,'2028-04-01',300,7.50,15),
    @('DF2',105,'2028-04-01',210,5.20,15),@('DF2',105,'2028-06-01',210,5.20,15),
    @('New150',75,'2028-06-01',150,5.40,18),@('New150',75,'2028-10-01',150,5.40,18)
)
$Plans = [ordered]@{
    A=@{ Name='Campus Buildout'; Probability=.40d; Coupon=.074d; MarketRent=.00156d; Extra=@(@(100,'2029-06-01'),@(120,'2030-07-01'),@(120,'2031-07-01'),@(120,'2032-07-01'),@(120,'2033-07-01'),@(110,'2034-07-01'),@(75,'2035-04-01'),@(55,'2036-04-01')); OpexAdd=.000d; LateOpex=.027d; MacCommon=.52d }
    B=@{ Name='Power Lead'; Probability=.25d; Coupon=.069d; MarketRent=.00167d; Extra=@(@(350,'2029-04-01'),@(400,'2030-06-01'),@(480,'2031-06-01'),@(550,'2032-06-01'),@(530,'2033-06-01'),@(430,'2034-05-01'),@(150,'2035-04-01'),@(90,'2036-04-01')); OpexAdd=-.012d; LateOpex=.018d; MacCommon=.70d }
    C=@{ Name='Power Parity'; Probability=.10d; Coupon=.075d; MarketRent=.00147d; Extra=@(); OpexAdd=.009d; LateOpex=.033d; MacCommon=.43d }
    D=@{ Name='Tenant Reset'; Probability=.10d; Coupon=.084d; MarketRent=.00145d; Extra=@(@(75,'2030-09-01'),@(90,'2031-09-01'),@(85,'2032-09-01'),@(90,'2033-06-01'),@(50,'2034-05-01'),@(35,'2035-04-01'),@(25,'2036-04-01')); OpexAdd=.023d; LateOpex=.019d; MacCommon=.28d }
    E=@{ Name='Parent Restructuring'; Probability=.05d }
    F=@{ Name='Power Approval Failure'; Probability=.10d; Coupon=.080d; MarketRent=.00153d; Extra=@(@(85,'2029-12-01'),@(100,'2030-09-01'),@(125,'2031-09-01'),@(125,'2032-07-01'),@(130,'2033-07-01'),@(110,'2034-06-01'),@(75,'2035-04-01'),@(45,'2036-04-01')); OpexAdd=.012d; LateOpex=.024d; MacCommon=.36d }
}
$RecoveredPF1 = @(@(125,'2031-07-01'),@(80,'2033-02-01'))
$PF1CreditBreak = [datetime]'2028-12-16'
$DF1FailDate = [datetime]'2027-06-30'

# Evidence sweeps are one-input reruns in the model's original units.
$Base = @{ SignedRent=1d; NewRent=1d; SiteCost=.135d; BuildCost=.012d; Refresh=$FinalRefresh; RefiSpread=0d; TerminalGrowth=.035d; Financing=$L; ExtraMW=1d; MacExit=1d; CloudRate=1d; NOL=$OpenNOL; Runway=$StubConstruction; Working=.045d; FitOut=$FitOutPerMW; TaxRate=$Tax; DeliveryMonths=0d; CloudCost=$CloudGPUCost; UsefulLife=$HpcLife; DF1Stranded=1d; InterestTaxLimit=$InterestTaxLimit; LateRefresh=$LateRefreshStep }
$Ranges = [ordered]@{
    SignedRent=@(.94d,1.035d); NewRent=@(.84d,1.15d); SiteCost=@(.108d,.165d)
    BuildCost=@(.011d,.013d); Refresh=@(.018d,.040d); RefiSpread=@(-.0075d,.0125d)
    TerminalGrowth=@(.025d,.040d); Financing=@(.54d,.75d); ExtraMW=@(.75d,1.20d)
    MacExit=@(.6d,1.50d); CloudRate=@(.87d,1.12d); NOL=@(.30d,.80d); Runway=@(1.50d,2.15d)
    Working=@(.025d,.075d); FitOut=@(.0011d,.0021d); TaxRate=@(.21d,.265d)
    DeliveryMonths=@(-2d,5d); CloudCost=@(.000032d,.000048d); UsefulLife=@(23d,32d); DF1Stranded=@(.7d,1.3d)
    InterestTaxLimit=@(.30d,1d); LateRefresh=@(0d,.004d)
}

