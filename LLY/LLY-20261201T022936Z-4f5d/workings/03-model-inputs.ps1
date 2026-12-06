# USD billions except dollars per share, billions of shares, and rates.
$treasury = [decimal]0.0493
$premium = [decimal]0.0462
$previousPremium = [decimal]0.0441
$shares = [decimal]0.892245031
$date = [datetime]'2026-11-30'
$startCash = [decimal]4.885
$minimumCash = [decimal]2.500
$trappedCash = [decimal]0
$marketable = [decimal]0.074 + [decimal]0.355 + [decimal]0.760
$bookAssets = [decimal]148.072
$bookEquity = [decimal]40.271
$bookDebt = [decimal]49.503
$bookTradeAssets = [decimal]22.089 + [decimal]3.142 + [decimal]18.194 + [decimal]16.862 + [decimal]0.091 - [decimal]0.074
$bookTradeLiabilities = [decimal]46.996 - [decimal]2.517 - [decimal]0.818
$bookPlant = [decimal]32.188
$bookIntangibles = [decimal]9.874 + [decimal]18.084
$bookDeferredTaxAsset = [decimal]10.955
$bookTaxPayable = [decimal]6.070
$bookEarnouts = [decimal]2.888
$bookOtherLiabilities = [decimal]5.679
$octNovWcUse = [decimal]0.900
$octNovMeridaUpfront = [decimal]1.000
$octNovExternalInvestment = [decimal]0.300
$octNovRepurchases = [decimal]0.250
$dividendPerShare = [decimal]1.73
$quarterCapex = [decimal]3.100
$quarterDA = [decimal]0.600
$quarterGrossMargin = [decimal]0.835
$quarterResearch = [decimal]0.180
$quarterSelling = [decimal]0.140
$quarterTax = [decimal]0.195
$quarterAnnualDebtCost = [decimal]0.032
$plantAllocationOfDA = [decimal]0.76
$tradeAssetRatio = [decimal]0.65
$taxPayableSettlement = [decimal]1.100
$cashTaxCreditUse = @(0.100d, 0.100d, 0.053d, 0d, 0d, 0d, 0d, 0d, 0d, 0d)
$earnoutSettlement = @(0.818d, 0.450d, 0.500d, 0.550d, 0.570d, 0d, 0d, 0d, 0d, 0d)
$sbcAsPercentSales = [decimal]0.008

# 9M 2026 reported, 9M revenue to remove, and calendar Q4 2026 forecast.
# Minor product/geographic sums reconcile to consolidated revenue after a rounding residual.
$products = [ordered]@{
    TirzepatideUS = @(28.295d, 0.390d, 10.600d)
    TirzepatideInternational = @(15.473d, 0d, 6.000d)
    Foundayo = @(0.282d, 0d, 0.300d)
    Jardiance = @(3.924d, 0.910d, 0.900d)
    Trulicity = @(3.042d, 0.050d, 0.900d)
    OtherCardio = @(2.861d, 0.050d, 0.850d)
    Verzenio = @(4.286d, 0d, 1.500d)
    OtherOncology = @(3.151d, 0d, 1.150d)
    Immunology = @(4.055d, 0d, 1.450d)
    Neuroscience = @(1.254d, 0d, 0.450d)
    Other = @(0.547d, 0d, 0.230d)
    Successors = @(0d, 0d, 0d)
}
# Calendar-year net-sales growth inputs in percent, for 2027 through 2036.
$commonProductGrowth = @{
    Jardiance    = @(2, -4, -35, -22, -13, -7, -3, 0, 1, 2)
    Trulicity    = @(-8, -25, -20, -12, -8, -5, -2, 0, 1, 2)
    OtherCardio  = @(5, 5, 5, 4, 4, 4, 3, 3, 3, 3)
    Verzenio     = @(5, -5, 5, 4, -18, -22, -9, -4, 0, 1)
    OtherOncology = @(18, 16, 14, 12, 10, 8, 6, 5, 4, 4)
    Immunology   = @(11, 10, 8, 2, 2, 4, 5, 4, 4, 4)
    Neuroscience = @(24, 20, 15, 12, 10, 8, 7, 6, 5, 4)
    Other        = @(0, 1, 2, 2, 2, 2, 2, 2, 2, 2)
}

# Revenue arrays refer to calendar years. Expense, investment, tax and interest
# ratios refer to the November-ended model periods. Percent figures are divided by 100.
$cases = [ordered]@{
    A = @{
        Name='Protected Franchise'; Probability=0.40d; G=2.50d; TerminalReturn=0d; PreFade=4
        USVolume=@(34,24,19,14,10,7,5,4,3,-3); USPrice=@(-11,-10,-8,-7,-6,-5,-4,-3,-3,-5)
        IntVolume=@(55,34,24,18,15,12,10,8,6,5); IntPrice=@(-14,-11,-8,-7,-6,-5,-5,-4,-3,-3)
        PillVolume=@(315,82,50,34,24,18,14,11,9,7); PillPrice=@(-8,-8,-7,-6,-5,-4,-4,-3,-3,-3)
        Successors=@(0,0.5d,1.5d,3.5d,5,6.5d,8,10.5d,13,16.5d)
        Gross=@(84,84.3d,84.2d,83.8d,83.1d,82.4d,81.6d,80.8d,80,79.3d)
        Research=@(17.5d,17,17,17,17.1d,17.3d,17.5d,17.7d,18,18)
        Selling=@(13.5d,13.3d,13.2d,13.2d,13.4d,13.6d,13.9d,14.1d,14.4d,14.8d)
        Capex=@(12.8d,12.3d,11.7d,11,9.9d,8.7d,8.3d,7.95d,7.45d,7.0d)
        DA=@(3.2d,3.8d,4.2d,4.6d,4.9d,5.1d,5.2d,5.2d,5.2d,5.1d)
        WC=@(17.2d,17,16.8d,16.6d,16.3d,16,15.7d,15.5d,15.3d,15.3d)
        External=@(5.2d,4.8d,4.4d,4.2d,4.3d,4.6d,5.2d,5.8d,6.7d,7.4d)
        Interest=@(3.2d,3.4d,3.6d,3.8d,4,4.15d,4.25d,4.35d,4.45d,4.5d)
        Tax=@(20,20,20.2d,20.4d,20.6d,20.8d,21,21,21,21)
    }
    B = @{
        Name='Successor Franchise'; Probability=0.20d; G=3.00d; TerminalReturn=14d; PreFade=5
        USVolume=@(34,24,18,12,7,4,2,0,-2,-6); USPrice=@(-11,-10,-8,-7,-6,-5,-4,-4,-4,-6)
        IntVolume=@(55,34,24,16,13,10,7,5,3,2); IntPrice=@(-14,-11,-8,-7,-6,-5,-5,-4,-3,-3)
        PillVolume=@(315,88,58,40,27,20,16,12,10,8); PillPrice=@(-8,-7,-6,-5,-4,-4,-3,-3,-3,-3)
        Successors=@(0,2.4d,7,15,27,39,50,58,65,73)
        Gross=@(84,84.6d,85.1d,85.5d,85.8d,85.8d,85.5d,85.1d,84.7d,84.2d)
        Research=@(18,18,18,17.8d,17.6d,17.5d,17.5d,17.4d,17.4d,17.4d)
        Selling=@(13.8d,14,14,13.8d,13.4d,13.1d,13,13,13.1d,13.3d)
        Capex=@(13.2d,13.6d,13.1d,12.4d,11.3d,10.2d,9.7d,9.2d,8.6d,8.0d)
        DA=@(3.2d,3.8d,4.3d,4.8d,5.2d,5.4d,5.6d,5.7d,5.7d,5.7d)
        WC=@(17.4d,17.5d,17.5d,17.2d,17,16.8d,16.5d,16.2d,16,16)
        External=@(6,5.6d,5.2d,4.8d,4.6d,4.8d,5.1d,5.7d,6.2d,6.5d)
        Interest=@(3.2d,3.4d,3.6d,3.8d,4,4.15d,4.25d,4.35d,4.4d,4.5d)
        Tax=@(19.8d,19.8d,20,20,20.2d,20.4d,20.5d,20.5d,20.5d,20.5d)
    }
    C = @{
        Name='Durable Coverage'; Probability=0.15d; G=2.75d; TerminalReturn=0d; PreFade=5
        USVolume=@(34,48,34,24,15,9,6,4,3,0); USPrice=@(-11,-17,-12,-9,-7,-5,-4,-4,-3,-5)
        IntVolume=@(55,40,30,23,18,14,11,8,6,5); IntPrice=@(-14,-13,-10,-9,-7,-6,-5,-4,-4,-4)
        PillVolume=@(315,115,72,49,30,22,17,13,11,9); PillPrice=@(-8,-15,-10,-8,-6,-6,-4,-4,-4,-3)
        Successors=@(0,0.5d,1.25d,2.5d,4,5.4d,7,9,11,14)
        Gross=@(83.8d,82.8d,82,81.8d,81.3d,80.8d,80.1d,79.6d,79.1d,78.5d)
        Research=@(17.7d,17.5d,17.2d,17,17,17,17.1d,17.2d,17.4d,17.5d)
        Selling=@(13.5d,14,14,13.8d,13.7d,13.6d,13.6d,13.8d,14,14.3d)
        Capex=@(13,13.6d,13.4d,12.5d,11.4d,10.1d,9.5d,9.1d,8.9d,8.7d)
        DA=@(3.2d,3.7d,4.1d,4.6d,5,5.3d,5.4d,5.5d,5.5d,5.5d)
        WC=@(17.5d,17.8d,17.9d,17.6d,17.3d,17,16.7d,16.4d,16.1d,16)
        External=@(5.3d,4.9d,4.5d,4.2d,4.3d,4.7d,5.2d,5.9d,6.6d,7.1d)
        Interest=@(3.2d,3.45d,3.7d,3.9d,4.1d,4.2d,4.35d,4.45d,4.55d,4.6d)
        Tax=@(20,20.1d,20.4d,20.6d,20.8d,21,21.2d,21.3d,21.5d,21.5d)
    }
    D = @{
        Name='Branded Displacement'; Probability=0.15d; G=2.00d; TerminalReturn=0d; PreFade=3
        USVolume=@(31,12,1,-9,-6,-3,0,2,2,2); USPrice=@(-12,-12,-12,-10,-7,-5,-4,-3,-2,-2)
        IntVolume=@(51,29,16,8,4,3,3,3,4,4); IntPrice=@(-15,-13,-11,-9,-7,-6,-5,-4,-3,-3)
        PillVolume=@(285,64,36,22,15,10,9,7,6,6); PillPrice=@(-10,-12,-10,-9,-7,-6,-5,-4,-4,-4)
        Successors=@(0,0.3d,0.8d,1.4d,2,2.6d,3.3d,3.9d,4.4d,4.8d)
        Gross=@(83.5d,82,80,78,76,75,74.4d,74.3d,74.4d,74.5d)
        Research=@(18,18.2d,18.7d,19.1d,19.3d,19.2d,19,18.8d,18.6d,18.5d)
        Selling=@(14,14.3d,15,15.7d,16.2d,16,15.7d,15.4d,15.1d,15)
        Capex=@(12.7d,11.8d,10.4d,8.8d,7.4d,6.3d,5.7d,5.5d,5.5d,5.5d)
        DA=@(3.4d,4.1d,5,5.5d,5.9d,6,5.9d,5.5d,5.2d,4.9d)
        WC=@(17.2d,17.3d,17.4d,17.3d,16.8d,16.3d,15.8d,15.4d,15.2d,15)
        External=@(5,4.4d,3.6d,3,2.7d,2.7d,3.4d,4.2d,5.1d,6.0d)
        Interest=@(3.25d,3.6d,4,4.4d,4.7d,4.9d,5.1d,5.2d,5.2d,5.2d)
        Tax=@(20.2d,20.4d,20.7d,21,21.2d,21.4d,21.5d,21.5d,21.5d,21.5d)
    }
    E = @{
        Name='Early Generics'; Probability=0.06d; G=2.00d; TerminalReturn=0d; PreFade=3
        USVolume=@(34,24,19,-41,-23,-11,-5,-1,1,2); USPrice=@(-11,-10,-8,-24,-17,-10,-6,-4,-3,-3)
        IntVolume=@(55,34,24,14,10,8,7,6,5,4); IntPrice=@(-14,-11,-8,-9,-8,-7,-6,-5,-4,-4)
        PillVolume=@(315,82,50,31,20,15,12,10,8,7); PillPrice=@(-8,-8,-7,-10,-8,-7,-6,-5,-4,-4)
        Successors=@(0,0.5d,1.5d,2.8d,3.6d,4.3d,5.1d,5.8d,6.4d,7)
        Gross=@(84,84.3d,84.2d,77,74,73,72.6d,72.4d,72.6d,72.8d)
        Research=@(17.5d,17,17,18.6d,19.2d,19.2d,18.8d,18.5d,18.3d,18.1d)
        Selling=@(13.5d,13.3d,13.2d,15.9d,16.7d,16.4d,16,15.6d,15.3d,15.2d)
        Capex=@(12.8d,12.3d,11.7d,9.1d,7.5d,6.1d,5.6d,5.4d,5.4d,5.4d)
        DA=@(3.2d,3.8d,4.2d,5.7d,6.3d,6.4d,6.2d,5.7d,5.2d,4.8d)
        WC=@(17.2d,17,16.8d,18.0d,17.5d,16.6d,15.9d,15.4d,15.1d,15)
        External=@(5.2d,4.8d,4.4d,3.1d,2.7d,2.6d,3.3d,4.1d,5,5.9d)
        Interest=@(3.2d,3.4d,3.6d,4.5d,4.9d,5.15d,5.3d,5.4d,5.4d,5.4d)
        Tax=@(20,20,20.2d,20.6d,21,21.5d,21.5d,21.5d,21.5d,21.5d)
    }
    F = @{
        Name='Safety Fracture'; Probability=0.03d; G=1.75d; TerminalReturn=0d; PreFade=2
        USVolume=@(34,20,-48,-17,-7,0,2,3,3,3); USPrice=@(-11,-10,-13,-9,-7,-5,-4,-3,-3,-3)
        IntVolume=@(55,31,-33,-15,-4,2,3,4,4,4); IntPrice=@(-14,-11,-11,-8,-6,-5,-4,-4,-3,-3)
        PillVolume=@(315,70,-32,-8,3,7,7,7,6,6); PillPrice=@(-8,-8,-12,-10,-7,-6,-5,-4,-4,-4)
        Successors=@(0,0.3d,0.4d,0.6d,0.9d,1.4d,2,2.6d,3.2d,3.8d)
        Gross=@(84,84,75.5d,72,71.5d,71.6d,72,72.2d,72.3d,72.5d)
        Research=@(17.5d,17.4d,19.8d,20.7d,20.3d,19.9d,19.4d,19.1d,18.9d,18.8d)
        Selling=@(13.5d,13.5d,18.4d,19.5d,18.3d,17.1d,16.5d,16.1d,15.7d,15.5d)
        Capex=@(12.8d,12.3d,9.1d,7.2d,6.3d,5.6d,5.2d,5.1d,5.1d,5.1d)
        DA=@(3.3d,4,5.7d,6.5d,6.8d,6.4d,5.9d,5.4d,5.0d,4.7d)
        WC=@(17.2d,17.3d,19,18.4d,17.2d,16.1d,15.4d,15,14.8d,14.7d)
        External=@(5.2d,4.8d,3.2d,2.6d,2.4d,2.5d,3,3.6d,4.3d,4.9d)
        Interest=@(3.2d,3.45d,4.65d,5.2d,5.6d,5.8d,5.9d,5.9d,5.8d,5.7d)
        Tax=@(20,20.3d,21,21.5d,22,22,22,22,22,22)
        IncidentCost=@(0d,0d,3d,1.6d,0.8d,0.4d,0.2d,0d,0d,0d)
    }
}

$distressProbability = [decimal]0.01
$distressPeriod = 3
# Pairs of filed assets and scenario recovery rates.
$distressAssets = [ordered]@{
    Cash = @(4.885d, 0.50d); Receivables = @(25.231d, 0.75d)
    Inventory = @(18.194d, 0.40d); Prepaids = @(16.862d, 0.25d)
    Plant = @(32.188d, 0.45d); Goodwill = @(9.874d, 0d)
    Intangibles = @(18.084d, 0.35d); Investments = @(4.087d, 0.75d)
    DeferredTaxAssets = @(10.955d, 0d); Other = @(7.712d, 0.20d)
}
$distressOperatingClaimsFraction = [decimal]0.70
$distressNewClaims = [decimal]10
$distressProcessCosts = [decimal]3

# AbbVie FY2025 earnings and 2024/2025 balance sheets, USD billions.
$peerOperatingIncome = [decimal]15.075
$peerPretax = [decimal]6.597
$peerTaxes = [decimal]2.364
$peerDebt = @(67.144d, 67.496d)
$peerEquity = @(3.364d, -3.228d)
$peerCash = @(5.524d, 5.229d)
