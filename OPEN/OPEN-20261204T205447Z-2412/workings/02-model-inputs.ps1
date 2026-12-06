# Amounts in USD millions unless otherwise noted. Percentages are decimals except arrays ending in Bp.
$valuationDate = [datetime]'2026-12-04'
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$shares = [decimal]987.908759
$g = [decimal]0.03
$federalTax = [decimal]0.21
$stateTax = [decimal]0.04
$federalNol = [decimal]3000
$stateNol = [decimal]2400
$federalCredits = [decimal]45
$stateCredits = [decimal]31
$taxFloor = [decimal]1
$creditUsePerYear = [decimal]5
$nolUsePerYear = [decimal]400
$nolIncomeLimit = [decimal]0.80
$otherReceivableRate = [decimal]0.009
$otherPayableRate = [decimal]0.014
$feeReceivableRate = [decimal]0.045
$feePayableRate = [decimal]0.03
$restrictedPerWarehouse = [decimal]0.04
$openingMinimum = [decimal]500
$bookCash = [decimal]910
$bookEquity = [decimal]592
$bookNotes = [decimal]698
$bookInvestments = [decimal]73
$investmentRecovery = [decimal]45
$notePrincipal = [decimal]712
$bookInventory = [decimal]2568
$bookWarehousePrincipal = [decimal]2367
$bookRestricted = [decimal]98
$openingInventory = [decimal]2900
$openingOwnedHomes = [decimal]8600
$openingWarehouse = [decimal]2600
$openingRestricted = [decimal]110
$stubOperatingCashCost = [decimal]82
$openingReceivables = [decimal]44
$openingPayables = [decimal]77
$openingNetPlant = [decimal]29
$openingGoodwill = [decimal]7
$resaleFundingRate = [decimal]0.074
$corporateRefinanceRate = [decimal]0.075
$govBenchmarkReturn = [decimal]0.115
$openingFeeAttachRate = [decimal]0.55
$titleFee = [decimal]1100
$loanAttach = [decimal]0.10
$loanBalance = [decimal]300000
$loanSaleYield = [decimal]0.018
$loanPipelineDays = [decimal]10
$mortgageAdvance = [decimal]0.85
$otherReinvestment = [decimal]0
$offerRate = [decimal]0.55
$offerAcceptance = [decimal]0.12
$acceptedCloseRate = [decimal]0.78
$fullFourthQuarterHomes = [decimal]2800
$fourthQuarterPrice = [decimal]375000
$restFourthQuarterHomes = [Math]::Round($fullFourthQuarterHomes * [decimal]27 / [decimal]92, 0)
$settlementPeriod = 2
$liquidationHaircut = [decimal]0.16
$liquidationSaleCost = [decimal]0.05
$liquidationBurn = [decimal]275
$liquidationParentOtherClaims = [decimal]35
$liquidationParentOtherRecovery = [decimal]32

# Gross basis points are after normal repair costs and inventory losses and before selling, hold and funding costs.
# Fee activity counts unique outside fee closings or incremental services on owned closings.
# Overhead dollars exclude D&A and SBC. Acquisition cost per home excludes direct selling and holding.
$plans = [ordered]@{
    A = @{
        Name='National Resale Scale'; Probability=[decimal]0.15; Moat=$true
        Homes=($restFourthQuarterHomes+16178),24000,36000,50800,30000,39000,49000,57000,63000,65000
        Price=((($restFourthQuarterHomes*$fourthQuarterPrice)+(16178*[decimal]364500))/17000),383000,400000,420000,330000,365000,390000,415000,454000,460000
        FeeCloses=3000,5000,7500,10500,6000,8500,10800,12600,13500,14000
        BrokerFee=2450,2550,2550,2550,2000,2300,2500,2650,2750,2855
        GrossBp=770,855,899,920,380,755,875,930,937,930
        DirectBp=290,285,275,268,340,300,279,267,265,265
        HoldBp=156,143,132,123,216,162,133,120,118,120
        Acquire=5400,4900,4550,4250,4400,4100,3950,3800,3750,3750
        FeeCostBp=5700,5600,5450,5350,6400,5800,5450,5350,5300,5300
        Overhead=184,196,210,230,215,224,245,260,270,278
        Sbc=340,315,160,94,89,88,93,99,104,108
        Da=28,31,36,43,46,46,50,54,58,61
        Capex=30,44,55,62,36,48,60,68,73,76
        Days=124,116,107,100,146,121,109,102,98,97
        AdvanceBp=8800,8600,8500,8400,7200,7800,8250,8400,8500,8500
        MinimumCash=500,500,550,600,570,570,600,650,675,700
        CorporateLimit=900,1000,1300,1600,1600,1600,1800,1900,2000,2100
        WarehouseLimit=3300,4700,6000,7200,5700,6000,6900,7600,8000,8200
        Fade=8
    }
    B = @{
        Name='Selective Home Resale'; Probability=[decimal]0.30; Moat=$false
        Homes=($restFourthQuarterHomes+12478),16000,17800,18650,11000,13000,15500,17200,19300,20000
        Price=((($restFourthQuarterHomes*$fourthQuarterPrice)+(12478*[decimal]364350))/13300),382000,400000,420000,330000,365000,390000,415000,454000,460000
        FeeCloses=2400,3150,4150,4550,2800,3300,4150,4900,5550,5800
        BrokerFee=2405,2455,2505,2555,1955,2255,2455,2555,2705,2755
        GrossBp=760,820,864,886,400,708,805,864,872,870
        DirectBp=294,290,285,278,345,320,300,280,279,280
        HoldBp=153,144,135,125,218,173,143,132,134,134
        Acquire=5400,5050,4750,4500,4650,4600,4400,4280,4200,4200
        FeeCostBp=5800,5750,5700,5600,6500,6050,5750,5550,5500,5500
        Overhead=171,143,128,121,108,108,110,114,120,123
        Sbc=330,300,130,57,40,35,36,37,39,40
        Da=26,25,25,25,24,23,24,24,25,25
        Capex=24,26,28,28,17,22,26,28,29,30
        Days=122,112,108,103,150,126,116,110,110,110
        AdvanceBp=8700,8500,8450,8350,7200,7800,8150,8300,8400,8400
        MinimumCash=500,475,450,450,425,405,405,415,425,440
        CorporateLimit=760,790,820,550,525,475,425,370,320,275
        WarehouseLimit=2900,3500,3800,4000,3000,3200,3400,3800,4000,4100
        Fade=8
    }
    C = @{
        Name='Regulated Fee Pivot'; Probability=[decimal]0.35; Moat=$false
        Homes=($restFourthQuarterHomes+7678),350,0,0,0,0,0,0,0,0
        Price=((($restFourthQuarterHomes*$fourthQuarterPrice)+(7678*[decimal]352850))/8500),342000,0,0,0,0,0,0,0,0
        FeeCloses=5000,10000,17000,25400,15000,22000,27800,31000,34000,35000
        BrokerFee=2505,2805,3155,3355,2855,3255,3505,3655,3805,3855
        GrossBp=400,-100,0,0,0,0,0,0,0,0
        DirectBp=318,390,0,0,0,0,0,0,0,0
        HoldBp=174,290,0,0,0,0,0,0,0,0
        Acquire=2900,500,0,0,0,0,0,0,0,0
        FeeCostBp=6600,6400,6150,5950,6900,6150,5950,5825,5725,5700
        Overhead=120,58,39,41,37,37,39,41,42,43
        Sbc=230,76,24,10,7,6,7,8,8,8
        Da=20,11,7,5,5,5,5,5,5,5
        Capex=10,7,6,6,5,6,6,7,7,7
        Days=13,0,0,0,0,0,0,0,0,0
        AdvanceBp=5500,0,0,0,0,0,0,0,0,0
        MinimumCash=370,240,175,95,75,55,45,40,35,35
        CorporateLimit=712,640,550,125,125,125,125,125,125,125
        WarehouseLimit=300,0,0,0,0,0,0,0,0,0
        Fade=8
    }
    D = @{
        Name='Voluntary Fee Pivot'; Probability=[decimal]0.10; Moat=$false
        Homes=($restFourthQuarterHomes+12478),9000,3900,650,100,120,135,140,145,150
        Price=((($restFourthQuarterHomes*$fourthQuarterPrice)+(12478*[decimal]364350))/13300),380000,396000,420000,330000,365000,390000,415000,444000,460000
        FeeCloses=3000,7500,23000,33900,20000,28000,35000,40000,43700,45000
        BrokerFee=2405,2605,3155,3455,3355,3505,3705,3755,3805,3855
        GrossBp=745,700,720,760,450,770,800,835,835,835
        DirectBp=298,305,313,320,350,315,305,295,295,295
        HoldBp=159,175,155,148,210,167,145,132,132,132
        Acquire=5500,5300,3900,3000,2000,2500,2800,3000,3000,3000
        FeeCostBp=6550,6400,6200,6000,6800,6150,5910,5775,5700,5700
        Overhead=172,115,69,47,40,43,45,47,49,50
        Sbc=325,181,73,26,12,10,10,11,12,12
        Da=26,19,11,7,6,6,6,6,6,6
        Capex=22,12,9,8,7,8,8,8,9,9
        Days=121,107,71,70,95,75,72,72,72,72
        AdvanceBp=8650,8200,7900,7500,6500,7300,7500,7700,7700,7700
        MinimumCash=500,330,220,115,85,65,55,50,45,45
        CorporateLimit=755,700,560,150,150,150,150,150,150,150
        WarehouseLimit=2900,1750,650,65,20,25,35,45,45,45
        Fade=8
    }
    E = @{ Name='Distressed Resolution'; Probability=[decimal]0.10 }
}
