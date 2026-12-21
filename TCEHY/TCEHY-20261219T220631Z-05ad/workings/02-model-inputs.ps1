# Monetary inputs are USD billion unless marked CNY million or CNY billion.
$fx = [decimal]6.70269
$treasury = [decimal]0.0498
$premium = [decimal]0.0462
$baseRate = $treasury + $premium
$growth = [decimal]0.035
$shares = [decimal]9.122952544
$taxLossNoteLimit = [decimal]2840 / $fx / 1000
$stubDays = [decimal]80 / 92
$remainingDays = [decimal]12 / 92
$nci = [decimal]0.025
$operatingCash = [decimal]20
$trappedCash = [decimal]8
$recentIssue = [decimal]1.8 + [decimal]26 / $fx
$stubBuybacks = [decimal]0.30
$stubStrategicInvestment = [decimal]0.80
$baseTermTax = [decimal]0.22
$taxCredits = @([decimal]0.11,[decimal]0.08,[decimal]0.05)

# For financing-basis operating capital. Open latest reported actuals at September 30.
# All filing inputs in CNY million. Cash and equivalents plus deposits and treasury assets
# are the issuer's definition. Operating lease and separately financed pension-style claims
# are removed from financing debt. Pension contributions remain operating.
$latest = @{
    Equity = 1297944; Debt = 539429; Treasury = 525727; Associates = 313537
    JV = 6397; FVPLStocks = 208394; FVOCIStocks = 328951
    NonOpReceivables = 21884; NetLeaseAdjustment = 1022; TaxLossAsset = 2840
    GrossListed = 505400; Unlisted = 397200
    IT = 213000; OtherTangible = 75342; Intangibles = 199993
    ContentAllocation = 36000; GoodwillAllocation = 152000
    FinReceivable = 23292; ComputeAdvance = 140758; TradeWC = -161320
}
# Financing-basis history. Carrying values, not fair values. Reconstructed from annual notes.
$capitalHistory = @(
    @{ Year = 2023; Equity = 873681; Debt = 348618; Treasury = 403358; Portfolio = 655000; Benefits = 3000; EBIT = 160074; Revenue = 609015 },
    @{ Year = 2024; Equity = 1053896; Debt = 338615; Treasury = 415413; Portfolio = 783991; Benefits = 3000; EBIT = 208099; Revenue = 660257 },
    @{ Year = 2025; Equity = 1241065; Debt = 387733; Treasury = 494878; Portfolio = 881646; Benefits = 4000; EBIT = 241562; Revenue = 751766 }
)

# Domestic games, international games, social, advertising, commercial payments, credit/wealth
# services, cloud, commerce/enterprise tools and other. 9M2026 source rows are CNY billion.
# Payment, credit/wealth, cloud and commerce allocations of the filed combined revenue
# are estimates. FY26 Q4 is a seasonal build using Q3 and prior Q4, not a published forecast.
$revenueNineMonths = @(140.3,56.3,96.25,124.785,100,37,37,9.826,7.118)
$revenueFourthQuarter = @(45.5,19.8,32.0,48.8,35,15,14.9,4.8,2.4)
$stubFullQuarter = @{
    EBIT=59.5; Interest=3.7; Tax=11.2; ITCapex=62; OtherCapex=8
    ITDA=12.5; OtherDA=2.3; ContentDA=6; ContentCash=7.0
    OtherAssetDA=1.0; Acquisitions=2.0; TradeChange=1.5; AdvanceChange=8.0; FinanceWCChange=1.0
}

# Cost lines used per unit of recognized sales. Games costs are shared channel/royalties,
# personnel/live operations and hosting. Social costs reflect content and creator shares.
$channelCost = @(0.151,0.170,0.096,0.185,0.427,0.190,0.044,0.117,0.410)
$contentStaffCost = @(0.091,0.095,0.251,0.073,0.052,0.104,0.145,0.139,0.560)
$servingCost = @(0.028,0.028,0.054,0.099,0.032,0.044,0.290,0.055,0.085)
$salesEarly = [decimal]0.062
$salesMature = [decimal]0.057
$adminEarly = [decimal]0.041
$adminMature = [decimal]0.035
$sbcEarly = [decimal]0.032
$sbcMature = [decimal]0.028
$coreResearch = [decimal]0.075
$costOfSalesDAShare = [decimal]0.75
$creditLoss = [decimal]0.003
$creditAssetsPerSales = [decimal]0.53
$otherAssetDepreciationFraction = [decimal]0.10
$assetContentAmortisation = [decimal]0.62
$acquiredAmortisation = [decimal]0.27
$goodwillDealShare = [decimal]0.70
$annualOtherAcquisitionIncrement = [decimal]0.25
$foregoneOverseasOperatingAssets = [decimal]3.0
$proceedsInG = [decimal]7.5
$ringfenceCashMultiplier = [decimal]0.55
$ringfenceAdditionalCash = [decimal]15

# Evidence ranges listed before sensitivity studies and new evidence search.
# Early ranges retain historical and competitor bounds. Ratios are level deltas unless noted.
$parameters = @{
    MerchantAdYield = [decimal]0.020
    EarlyComputeCapex = [decimal]1.00
    InstalledITLife = [decimal]4.50
    AIResearchMature = [decimal]0.023
    ListedRecovery = [decimal]0.91
    UnlistedRecovery = [decimal]0.65
    AdvancePeak = [decimal]1.00
    TaxMature = $baseTermTax
    NewCapitalReturn = [decimal]0.135
    GameConversion = [decimal]0.010
    NetCloudYield = [decimal]-0.040
    LongGrowth = $growth
    LoanRate = [decimal]0.038
    CloudServingMature = [decimal]0.250
    MinimumCash = $operatingCash
    MatureCashCost = [decimal]0
    SalesCost = $salesMature
    DomesticRemittance = $ringfenceCashMultiplier
}
$ranges = [ordered]@{
    MerchantAdYield = @(-0.005,0.05)
    EarlyComputeCapex = @(0.74,1.32)
    InstalledITLife = @(3.2,6.0)
    AIResearchMature = @(0.012,0.046)
    ListedRecovery = @(0.82,0.98)
    UnlistedRecovery = @(0.43,0.88)
    AdvancePeak = @(0.60,1.45)
    TaxMature = @(0.178,0.25)
    NewCapitalReturn = @(0.110,0.178)
    GameConversion = @(-0.004,0.027)
    NetCloudYield = @(-0.115,0.005)
    LongGrowth = @(0.025,0.044)
    LoanRate = @(0.027,0.055)
    CloudServingMature = @(0.165,0.320)
    MinimumCash = @(15,27)
    MatureCashCost = @(-0.027,0.028)
    SalesCost = @(0.050,0.066)
    DomesticRemittance = @(0.28,0.76)
}

# Growth rates for activity volume and yield by line. The existing games user index is
# split between active participants and payer conversion. Premium releases are modeled
# as part of the activity index. Ads use billable impressions; cloud uses effective usage.
$firstVol = @(0.065,0.060,0.028,0.108,0.062,0.077,0.286,0.154,0.050)
$earlyVol = @(0.027,0.040,0.014,0.064,0.042,0.053,0.172,0.101,0.042)
$lateVol = @(0.022,0.032,0.014,0.037,0.033,0.037,0.111,0.062,0.032)
$commonYield = @(0.018,0.023,0.019,0.000,-0.004,0.008,0.000,0.001,0.000)
$marketStress = @(0.1033,0.1243,0,0.118,0,0,0,0,0)

# Independently specified volume and price differences from the common track,
# absolute compute spending trajectory, mature operating cost deviations and channel events.
# Scenarios without documented access to inexpensive funding get a documented-channel cap.
# A to H and I, in forecast order. J is a recovery waterfall.
$cases = [ordered]@{
    A = @{ Name='Core Compounding'; P=0.40; Years=10; PreFade=5; Start=0; Moat=1.00; Target5=162; Target10=202;
        DV=@(0,0,0,0,0,0,0,0,0); DY=@(0,0,0,0,0,0,0,0,0); Step=@(1,1,1,1,1,1,1,1,1)
        Compute=@(25,22,18,16,15); Advances=@(3,0,-5,-6,-4); AI=0; GameCost=0; AdCost=0; PayCost=0; CloudCost=0; DebtPremium=0; TaxPremium=0; Deals=0.35 }
    B = @{ Name='Paid AI Platform'; P=0.20; Years=20; PreFade=10; Start=2; Moat=1.15; Target5=195; Target10=282;
        DV=@(0.010,0.014,0.012,0.027,0.016,0.018,0.101,0.084,0.010); DY=@(0.000,0,0,0.013,0,0,0.011,0.015,0); Step=@(1,1,1,1,1,1,1,1,1)
        Compute=@(31,32,30,29,28); Advances=@(6,4,0,-4,-5); AI=0.023; GameCost=-0.006; AdCost=0.005; PayCost=0; CloudCost=-0.037; DebtPremium=0.003; TaxPremium=0.002; Deals=0.65 }
    C = @{ Name='Global Games Network'; P=0.10; Years=10; PreFade=5; Start=2; Moat=1.20; Target5=183; Target10=232;
        DV=@(0.005,0.115,0.006,0.008,0,0.003,0.006,0.004,0); DY=@(0,0.020,0,0.003,0,0,0,0,0); Step=@(1,1.12,1,1,1,1,1,1,1)
        Compute=@(26,23,19,17,16); Advances=@(3,0,-5,-6,-4); AI=0.002; GameCost=0.014; AdCost=0; PayCost=0; CloudCost=0; DebtPremium=0.003; TaxPremium=0.012; Deals=2.0 }
    D = @{ Name='Merchant Gateway Loss'; P=0.10; Years=10; PreFade=5; Start=2; Moat=0; Target5=130; Target10=147;
        DV=@(-0.013,-0.009,-0.031,-0.037,-0.030,-0.015,-0.023,-0.053,0); DY=@(-0.005,-0.002,-0.015,-0.032,-0.010,-0.002,-0.001,-0.018,0); Step=@(0.99,1,0.92,0.80,0.90,0.95,0.95,0.82,1)
        Compute=@(24,20,15,12,11); Advances=@(2,-1,-6,-6,-4); AI=-0.006; GameCost=0.017; AdCost=0.049; PayCost=0.035; CloudCost=0.013; DebtPremium=0.006; TaxPremium=0.004; Deals=0.25 }
    E = @{ Name='Domestic Game Reset'; P=0.05; Years=10; PreFade=5; Start=2; Moat=0.68; Target5=140; Target10=170;
        DV=@(-0.038,0.001,-0.007,-0.009,-0.002,-0.003,-0.007,-0.011,0); DY=@(-0.038,-0.002,-0.004,-0.007,0,0,0,0,0); Step=@(0.66,0.98,0.97,0.95,1,0.99,1,0.98,1)
        Compute=@(25,21,17,14,13); Advances=@(3,0,-5,-6,-5); AI=-0.002; GameCost=0.052; AdCost=0.014; PayCost=0.004; CloudCost=0.005; DebtPremium=0.005; TaxPremium=-0.003; Deals=0.60 }
    F = @{ Name='Compute Supply Ceiling'; P=0.04; Years=10; PreFade=5; Start=1; Moat=0.65; Target5=143; Target10=170;
        DV=@(-0.018,-0.022,-0.007,-0.036,-0.010,-0.007,-0.100,-0.035,0); DY=@(-0.007,-0.006,-0.003,-0.017,-0.004,0.001,0.024,-0.006,0); Step=@(0.97,0.96,0.99,0.93,1,1,0.76,0.95,1)
        Compute=@(22,17,12,10,10); Advances=@(4,-2,-6,-6,-5); AI=-0.005; GameCost=0.018; AdCost=0.034; PayCost=0.008; CloudCost=0.093; DebtPremium=0.013; TaxPremium=0.002; Deals=0.2 }
    G = @{ Name='Overseas Asset Separation'; P=0.03; Years=10; PreFade=5; Start=2; Moat=0.78; Target5=145; Target10=180;
        DV=@(-0.005,-0.033,-0.009,-0.004,-0.008,-0.002,-0.018,-0.014,0); DY=@(0,-0.010,-0.006,0,-0.002,0,0,0,0); Step=@(0.98,0.55,0.98,0.97,0.98,1,0.90,0.96,1)
        Compute=@(25,21,17,14,13); Advances=@(3,0,-5,-6,-5); AI=-0.002; GameCost=0.032; AdCost=0.012; PayCost=0.015; CloudCost=0.026; DebtPremium=0.010; TaxPremium=-0.006; Deals=0.2 }
    H = @{ Name='Franchise Migration'; P=0.05; Years=10; PreFade=5; Start=2; Moat=0.73; Target5=143; Target10=175;
        DV=@(-0.045,-0.045,-0.009,-0.010,-0.004,-0.003,-0.005,-0.010,0); DY=@(-0.023,-0.022,-0.006,-0.005,-0.001,0,0,0,0); Step=@(0.78,0.75,0.96,0.97,0.99,0.99,0.99,0.96,1)
        Compute=@(25,21,16,13,12); Advances=@(3,0,-5,-6,-5); AI=-0.002; GameCost=0.056; AdCost=0.012; PayCost=0.007; CloudCost=0.006; DebtPremium=0.006; TaxPremium=-0.003; Deals=0.4 }
    I = @{ Name='Onshore Cash Ringfence'; P=0.02; Years=10; PreFade=5; Start=2; Moat=0.75; Target5=156; Target10=193;
        DV=@(-0.007,-0.012,-0.007,-0.006,-0.006,-0.002,-0.008,-0.009,0); DY=@(-0.002,-0.004,-0.003,-0.002,0,0,0,0,0); Step=@(0.97,0.96,0.98,0.98,0.98,0.99,0.97,0.98,1)
        Compute=@(25,22,18,15,14); Advances=@(3,0,-5,-6,-5); AI=0; GameCost=0.016; AdCost=0.012; PayCost=0.012; CloudCost=0.014; DebtPremium=0.014; TaxPremium=-0.004; Deals=0.4 }
    J = @{ Name='Funding Restructuring'; P=0.01 }
}
