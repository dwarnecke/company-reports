# USD millions except rates, per-share amounts and modeled score prices.
$ValuationDate = [datetime]'2026-12-04'
$Treasury = [decimal]0.0508 # US Treasury, December 3, 2026, 10-year nominal par
$EquityPremium = [decimal]0.0462 # Damodaran, December 1, 2026, adjusted trailing payout
$Shares = [decimal]21.493929

# Sources for the starting balance sheet: FICO FY2026 10-K, balance sheet and Notes 3, 6, 7, 9, 11, 12, 16 and 18.
$Hist = @{
    Revenue=[decimal]2534.873; Scores=[decimal]1652.222; Mortgage=[decimal]950; Consumer=[decimal]230.029
    Software=[decimal]882.651; Saas=[decimal]505.689; License=[decimal]78.099; Services=[decimal]74.533
    PlatformArr=[decimal]452.6; LegacyArr=[decimal]398.3
    ScoresCost=[decimal]162.360; SoftwareCost=[decimal]633.030; Corporate=[decimal]196.039; Sbc=[decimal]185.457
    Cash=[decimal]217.599; FinanceLease=[decimal]2.977; FaceDebt=[decimal]5285; BookDebt=[decimal]5259.104
    Billed=[decimal]396.169; Unbilled=[decimal]240.163; Allowance=[decimal]7.274
    Prepaid=[decimal]91.126; InvestmentReceivable=[decimal]47.927
    AccruedInterest=[decimal]52.269; Settlement=[decimal]65; SettlementTaxAsset=[decimal]15.600
    Separation=[decimal]22.794; BuybackPayable=[decimal]28.162
    Payables=[decimal]34.672; Compensation=[decimal]122.267; OtherAccrued=[decimal]203.181
    DeferredRevenue=[decimal]223.689; NetPpe=[decimal]97.142; Goodwill=[decimal]791.867
    OtherAssets=[decimal]100.547; LongAr=[decimal]26.112; CommissionAsset=[decimal]64.4
    OtherLiabilities=[decimal]88.119; Marketable=[decimal]51.714; LongOperatingLease=[decimal]18.816
    ShortOperatingLease=[decimal]9.107; OperatingLeaseAsset=[decimal]26.418
    DeferredTaxAsset=[decimal]95.663; TaxCarryDta=[decimal]6.658; UncertainTax=[decimal]21.133
    CashCapex=[decimal]37.690; Da=[decimal]16.718; Equity=[decimal](-3873.211)
}

# Market and common inputs. Exposure is in millions of FICO-equivalent quote slots.
$Inputs = @{
    Growth=[decimal]0.0325; Tax=[decimal]0.26; MortgagePrice=[decimal]1; MortgageAttach=[decimal]0
    OtherYield=[decimal](-0.005); SoftwareWins=[decimal]1; SoftwareHosting=[decimal]1
    CorporateIntensity=[decimal]1; SbcIntensity=[decimal]1; CapexIntensity=[decimal]1
    BilledDays=[decimal]0; ReturnPremium=[decimal]0; RefiSpread=[decimal]0; MortgageRecovery=[decimal]1
    MinCash=[decimal]100; StubCash=[decimal]80
}
$Market = [decimal[]](103,105,108,111,115,160,98,61,82,110,115,120,126,176,104,67,89,106,115,119)
$HelocOpportunityWeight = [decimal]0.08
$HelocAttachRelative = [decimal]0.80
$HelocPriceRelative = [decimal]0.75
$SlotsPerApplication = [decimal]10
$FirstLienFundedRate = [decimal]0.55
$ConsumerDirectPortion = [decimal]0.40
$OrigVolume = [decimal[]](1.025,1.025,1.035,1.035,1.035,1.035,1.015,0.973,1.050,1.040,1.030,1.030,1.030,1.035,1.010,0.982,1.043,1.030,1.020,1.018)
$AccountVolume = [decimal[]](1.035,1.035,1.035,1.034,1.032,1.032,1.027,1.020,1.035,1.031,1.031,1.030,1.028,1.027,1.026,1.025,1.030,1.025,1.023,1.022)
$NormalDebtRate = [decimal[]](0.0587,0.0690,0.0710,0.0710,0.0700,0.0690,0.0690,0.0680,0.0680,0.0670,0.0670,0.0665,0.0660,0.0660,0.0660,0.0655,0.0655,0.0650,0.0650,0.0650)
$LegacyMigration = [decimal[]](0.12,0.12,0.12,0.11,0.10,0.10,0.10,0.10,0.09,0.08,0.08,0.08,0.08,0.07,0.07,0.065,0.06,0.06,0.06,0.06)
$LegacyChurn = [decimal[]](0.07,0.07,0.07,0.07,0.07,0.065,0.065,0.065,0.06,0.06,0.06,0.06,0.058,0.055,0.055,0.05,0.05,0.05,0.05,0.05)
$BaseNewArr = [decimal[]](53,54,56,58,61,65,68,66,76,81,88,92,96,100,102,103,109,112,115,118)
$BaseExpansion = [decimal[]](0.125,0.115,0.105,0.098,0.093,0.087,0.079,0.070,0.074,0.071,0.067,0.065,0.063,0.060,0.056,0.052,0.050,0.047,0.045,0.043)
$BreakoutExpansion = [decimal[]](0.160,0.152,0.145,0.138,0.132,0.119,0.112,0.099,0.107,0.100,0.090,0.084,0.075,0.069,0.065,0.059,0.053,0.049,0.046,0.043)
$BreakoutNewArr = [decimal[]](68,82,99,115,139,153,170,172,197,216,229,240,248,254,260,263,270,272,275,280)
$PlatformChurn = [decimal]0.035

$SharedMortgageShare = [decimal[]](0.88,0.80,0.74,0.69,0.65,0.62,0.59,0.56,0.52,0.50,0.49,0.49,0.49,0.49,0.49,0.49,0.49,0.49,0.49,0.49)
$SharedMortgagePrice = [decimal[]](9.25,8.8,8.45,8.15,8,7.8,7.6,7.4,7.15,6.75,6.78,6.84,6.96,7.08,7.20,7.33,7.47,7.61,7.76,7.92)
$Cases = [ordered]@{
    A=@{ Name='Premium Persists'; P=[decimal]0.30; Years=20; Freeze=12; Return=[decimal]0.20; DebtTarget=[decimal]1.85; RiskSpread=[decimal]0
        MortgageShare=[decimal[]](0.90,0.87,0.86,0.84,0.82,0.82,0.81,0.81,0.80,0.80,0.80,0.80,0.80,0.80,0.795,0.79,0.79,0.79,0.79,0.79)
        Price=[decimal[]](9.8,10.3,11.3,12.2,13,13.6,14.1,14.7,15.2,16,16.8,17.4,17.8,18.2,18.5,18.9,19.3,19.7,20.15,20.60)
        OrigYield=[decimal]0.052; AcctYield=[decimal]0.043; ConsumerGrowth=[decimal]0.048; SoftwareScale=[decimal]1; SwBreakout=$false
        PayDown=[decimal[]](550,650); Fy28Q1=@(241,135,64,236) }
    B=@{ Name='Price Convergence'; P=[decimal]0.40; Years=20; Freeze=12; Return=[decimal]0.15; DebtTarget=[decimal]1.65; RiskSpread=[decimal]0.0030
        MortgageShare=$SharedMortgageShare
        Price=$SharedMortgagePrice
        OrigYield=[decimal]0.053; AcctYield=[decimal]0.044; ConsumerGrowth=[decimal]0.049; SoftwareScale=[decimal]1; SwBreakout=$false
        PayDown=[decimal[]](600,725); Fy28Q1=@(202,130,63,235) }
    C=@{ Name='Rival Standard'; P=[decimal]0.20; Years=10; Freeze=5; Return=[decimal]0; DebtTarget=[decimal]1.35; RiskSpread=[decimal]0.0090
        MortgageShare=[decimal[]](0.83,0.68,0.54,0.40,0.30,0.27,0.25,0.23,0.205,0.20)
        Price=[decimal[]](8.65,8,7.25,6.5,6,5.7,5.25,4.75,4.1,3.55)
        OrigYield=[decimal](-0.007); AcctYield=[decimal](-0.004); ConsumerGrowth=[decimal]0.032; SoftwareScale=[decimal]0.87; SwBreakout=$false
        PayDown=[decimal[]](575,775); Fy28Q1=@(153,126,61,229) }
    D=@{ Name='Platform Breakout'; P=[decimal]0.08; Years=20; Freeze=12; Return=[decimal]0.175; DebtTarget=[decimal]1.65; RiskSpread=[decimal]0.0030
        MortgageShare=$SharedMortgageShare
        Price=$SharedMortgagePrice
        OrigYield=[decimal]0.053; AcctYield=[decimal]0.044; ConsumerGrowth=[decimal]0.049; SoftwareScale=[decimal]1; SwBreakout=$true
        PayDown=[decimal[]](500,650); Fy28Q1=@(202,130,63,247) }
    E=@{ Name='Debt Restructuring'; P=[decimal]0.02 }
}

# Latest filed Q4 was $241m mortgage, $115m other B2B, $58m B2C and $243m Software.
# Complete Q1 FY27 forecasts anchored to actual Q1 FY26 ($127m/$122m/$56m/$207m), with Q1 FY27 pricing and timing.
$Fy27Q1 = [decimal[]](222,120,59,225)
$StubFraction = [decimal]65/[decimal]92
$Distress = @{ RecoveryYear=2; AnnualUnleveredCash=[decimal]300; LongGrowth=[decimal]0.01; WindDown=[decimal]225; RecoverableExtra=[decimal]125 }

# Pre-search evidence ranges. These are standalone stresses. Final figures can overwrite a named input from the command line.
$Ranges = [ordered]@{
    Growth=@([decimal]0.0225,[decimal]0.0400)
    MortgagePrice=@([decimal]0.72,[decimal]1.25)
    MortgageAttach=@([decimal](-0.15),[decimal]0.12)
    OtherYield=@([decimal](-0.030),[decimal]0.020)
    SoftwareWins=@([decimal]0.65,[decimal]1.40)
    SoftwareHosting=@([decimal]0.80,[decimal]1.35)
    CorporateIntensity=@([decimal]0.85,[decimal]1.20)
    SbcIntensity=@([decimal]0.78,[decimal]1.20)
    CapexIntensity=@([decimal]0.75,[decimal]1.45)
    BilledDays=@([decimal](-12),[decimal]14)
    ReturnPremium=@([decimal](-0.035),[decimal]0.045)
    RefiSpread=@([decimal](-0.008),[decimal]0.014)
    MortgageRecovery=@([decimal]0.81,[decimal]1.20)
    Tax=@([decimal]0.238,[decimal]0.281)
    StubCash=@([decimal]25,[decimal]125)
}
