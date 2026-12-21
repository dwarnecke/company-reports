# USD millions and shares in millions. Ratios are decimals. Scenario assumptions
# are judgment unless explicitly identified as September filings or Q4 guidance.
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]'0.0484'
$premium = [decimal]'0.0462'
$discountRate = $treasury + $premium
$growth = [decimal]'0.035'
$shares = [decimal]'384.045881'
$excessAssets = [decimal]0
$taxShieldOpening = [decimal]47
$riskWeightLoans = [decimal]'0.80'
$riskWeightRevenue = [decimal]'0.26'
$bookAdjustmentFraction = [decimal]'0.45'
$nci = [decimal]231
$annualNciCoupon = [decimal]22
$financeRate = [decimal]'0.062'
$settlementPayment = [decimal]16

# Reported Q3 2026, financial position and Notes 8-10. Adjusted operating
# assets exclude the USD 25m deferred tax asset. Operating liquidity includes
# USD 231m reverse repo; the other USD 287m funds a structured entity.
$q3 = @{
    Loans = [decimal]10001; Liquidity = [decimal]6563; SPV = [decimal]287
    Fixed = [decimal]347; Goodwill = [decimal]659
    WCAssets = [decimal]1057; CoreWCLiabilities = [decimal]1868
    LegalLiability = $settlementPayment; Deposits = [decimal]12733
    AssetFunding = [decimal]860; Debt = [decimal]868
}
$q3IC = $q3.Loans + $q3.Liquidity + $q3.SPV + $q3.Fixed + $q3.Goodwill + $q3.WCAssets - $q3.CoreWCLiabilities - $q3.LegalLiability - $q3.Deposits - $q3.AssetFunding
$debtShare = $q3.Debt / $q3IC

# Q4 midpoint: GMV $43.6bn, revenue $1,057m, TMD $429m, AOI $110m.
# Product, cost and opening-balance splits are modeled, not company guidance.
$q4 = @{
    FullGmv = [decimal]4400; LaterGmv = [decimal]33100; TermGmv = [decimal]6100
    Full = [decimal]59; Later = [decimal]504; Term = [decimal]277
    TermInterest = [decimal]153; TermSold = [decimal]54; TermMerchant = [decimal]70
    Ads = [decimal]51; Fees = [decimal]93; Subs = [decimal]47; InterestLiquidity = [decimal]26
    Processing = [decimal]280; Credit = [decimal]189; Funding = [decimal]159
    Tech = [decimal]100; Marketing = [decimal]92; Service = [decimal]53; Admin = [decimal]74
    DA = [decimal]24; SBC = [decimal]45; Capex = [decimal]9
    Tax = [decimal]16; Payout = [decimal]6
}
$q4Change = @{
    Loans = [decimal]550; Liquidity = [decimal]100; SPV = [decimal]25
    Fixed = [decimal]-15; Goodwill = [decimal]0
    WCAssets = [decimal]55; CoreWCLiabilities = [decimal]105
    LegalLiability = [decimal]0; Deposits = [decimal]520; AssetFunding = [decimal]55
}

# Ratios shared across outcomes unless an explicit change is listed below.
# Rates are on GMV except annual interest, overhead, capex, D&A and tax.
$commonStart = @{
    FullShare=.102; TermShare=.149; CardShare=.122; CardInsideFull=.55
    FullMerchant=.0128; Interchange=.0144; LaterRate=.0180
    TermHold=.57; TermLife=.300; TermApr=.138; TermMerchant=.0122; SoldYield=.027
    LaterHold=.80; LaterLife=.075; TermFundingShare=.030
    AdsRate=.00160; FeeRate=.00258; Subscribers=2.60; SubscriptionArpu=79
    LiquidityRatio=.65; LiquidityYield=.018; SpvRatio=.029
    ProcessingFull=.0068; ProcessingLater=.0065; ProcessingTerm=.0075; CardExtra=.0028
    LaterLoss=.0062; TermLoss=.032; Fraud=.00035; DepositRate=.028
    AssetFundingRate=.054; FundingOther=.00075; LoanExecution=.0036
    Tech=.106; Marketing=.094; Service=.051; Admin=.076; SBC=.039
    DA=.020; Capex=.010; WcRate=-.0054; WcAssetRate=.007
    CET1=.174; Tax=.250; TaxFloor=.006
}

$cases = [ordered]@{
    A = @{
        Name='Embedded Installments'; Probability=[decimal]'.45'; End=10; Fade=7
        Research5=7600; Research10=12000; Return=[decimal]'.125'
        Volume=[decimal[]]@(174000,198000,217000,239000,260000,291000,325000,351000,377000,396000)
        Anchors=@{
            5=@{ FullShare=.116; TermShare=.228; CardShare=.19; LaterRate=.0190; TermApr=.142; TermMerchant=.013; TermHold=.58; TermLife=.323; Subscribers=4.6; SubscriptionArpu=85; LaterLoss=.0057; TermLoss=.030; Tech=.087; Marketing=.083; Service=.043; Admin=.063; SBC=.033; DA=.017; Capex=.017; LiquidityRatio=.59; FeeRate=.00205; SpvRatio=.033 }
            7=@{ LaterRate=.0191; Marketing=.075; Tech=.081; Service=.039; Admin=.057; SBC=.031; DA=.016; Capex=.017; WcRate=-.0051 }
            10=@{ FullShare=.13; TermShare=.27; CardShare=.23; LaterRate=.0183; TermApr=.138; TermMerchant=.013; TermHold=.56; TermLife=.320; Subscribers=7.0; SubscriptionArpu=90; LaterLoss=.0057; TermLoss=.029; Tech=.078; Marketing=.073; Service=.038; Admin=.055; SBC=.030; DA=.015; Capex=.016; LiquidityRatio=.58; FeeRate=.0017; SpvRatio=.034; WcRate=-.0049 }
        }
    }
    B = @{
        Name='Primary Wallet'; Probability=[decimal]'.20'; End=20; Fade=14
        Research5=10000; Research10=19000; Return=[decimal]'.135'
        Volume=[decimal[]]@(182000,216000,249000,286000,331000,380000,433000,490000,548000,612000,676000,738000,800000,858000,914000,967000,1019000,1070000,1120000,1166000)
        Anchors=@{
            1=@{ FullShare=.113; CardShare=.16; Subscribers=3.10; Marketing=.103; Tech=.112; Capex=.015 }
            5=@{ FullShare=.20; TermShare=.205; CardShare=.34; LaterRate=.0188; TermMerchant=.013; TermApr=.149; TermLife=.320; Subscribers=9.0; SubscriptionArpu=94; AdsRate=.00185; FeeRate=.00170; Tech=.093; Marketing=.090; Service=.041; Admin=.056; SBC=.037; DA=.022; Capex=.024; LiquidityRatio=.60; CardExtra=.0030; WcRate=-.0044 }
            10=@{ FullShare=.29; TermShare=.245; CardShare=.51; LaterRate=.0184; TermApr=.149; TermLife=.327; TermMerchant=.013; TermHold=.55; Subscribers=20; SubscriptionArpu=103; AdsRate=.00200; LaterLoss=.0054; TermLoss=.030; Tech=.082; Marketing=.076; Service=.038; Admin=.046; SBC=.033; DA=.020; Capex=.022; LiquidityRatio=.56; FeeRate=.0013; CardExtra=.0030; SpvRatio=.035; WcRate=-.0039 }
            14=@{ FullShare=.32; TermShare=.24; CardShare=.55; LaterRate=.0185; Subscribers=28; SubscriptionArpu=109; Tech=.077; Marketing=.071; Service=.037; Admin=.043; SBC=.031; DA=.019; Capex=.021; WcRate=-.0036 }
            20=@{ FullShare=.35; TermShare=.235; CardShare=.58; CardInsideFull=.69; LaterRate=.0173; TermApr=.137; TermMerchant=.0126; TermHold=.53; TermLife=.322; Subscribers=39; SubscriptionArpu=120; AdsRate=.00195; FeeRate=.0012; LaterLoss=.0054; TermLoss=.030; Tech=.077; Marketing=.071; Service=.036; Admin=.044; SBC=.030; DA=.018; Capex=.019; LiquidityRatio=.56; CardExtra=.0029; SpvRatio=.031; WcRate=-.0035 }
        }
    }
    C = @{
        Name='Open Checkout'; Probability=[decimal]'.20'; End=10; Fade=6
        Research5=5000; Research10=6200; Return=[decimal]0
        Volume=[decimal[]]@(156000,164000,170000,188000,200000,212000,225000,238000,251000,263000)
        Anchors=@{
            1=@{ TermHold=.515; LaterHold=.735; Tech=.098; Marketing=.078; Service=.048; Admin=.069; SBC=.034 }
            2=@{ LaterRate=.0167; FullMerchant=.0122; TermHold=.51; LaterHold=.73; Marketing=.067; Tech=.088; Service=.044; Admin=.061; SBC=.031; Capex=.013; CardShare=.14; FeeRate=.00230; ProcessingLater=.00615; LaterLoss=.0054; TermLoss=.029 }
            5=@{ FullShare=.121; TermShare=.152; CardShare=.15; FullMerchant=.0113; Interchange=.0130; LaterRate=.0156; TermApr=.132; TermMerchant=.0117; TermHold=.51; LaterHold=.73; TermLife=.298; Subscribers=3.0; SubscriptionArpu=76; AdsRate=.00152; FeeRate=.00205; LaterLoss=.00525; TermLoss=.028; Tech=.084; Marketing=.066; Service=.044; Admin=.059; SBC=.030; DA=.017; Capex=.015; LiquidityRatio=.61; WcRate=-.0052; ProcessingLater=.00605 }
            6=@{ Marketing=.066; Tech=.082; Service=.043; Admin=.058; SBC=.030; DA=.017; Capex=.015 }
            10=@{ FullShare=.13; TermShare=.15; CardShare=.17; FullMerchant=.0109; Interchange=.0128; LaterRate=.0151; TermApr=.132; TermMerchant=.0113; TermHold=.51; TermLife=.296; Subscribers=3.4; SubscriptionArpu=78; AdsRate=.00150; FeeRate=.00195; LaterLoss=.00505; TermLoss=.0275; ProcessingLater=.00585; ProcessingTerm=.0070; Tech=.078; Marketing=.066; Service=.042; Admin=.055; SBC=.028; DA=.016; Capex=.017; LiquidityRatio=.60; WcRate=-.0050 }
        }
    }
    D = @{
        Name='Mandated Retrenchment'; Probability=[decimal]'.10'; End=10; Fade=6
        Research5=3700; Research10=4400; Return=[decimal]0
        Volume=[decimal[]]@(145000,139000,145000,155000,165000,175000,184000,193000,201000,209000)
        Anchors=@{
            1=@{ CET1=.183; Tax=.270; LaterRate=.0172; FeeRate=.0016; Tech=.096; Marketing=.059; Service=.062; Admin=.072; SBC=.031; Capex=.016; TermShare=.133; TermHold=.49; LaterHold=.69; TaxFloor=.008 }
            2=@{ FullShare=.155; TermShare=.114; LaterRate=.0158; TermApr=.118; FeeRate=.00075; Tech=.093; Marketing=.052; Service=.061; Admin=.074; SBC=.028; Capex=.021; LiquidityRatio=.69; DepositRate=.030; CET1=.190; TermHold=.49; LaterHold=.68; LaterLoss=.0051; TermLoss=.027; ProcessingLater=.0061 }
            5=@{ FullShare=.197; TermShare=.12; CardShare=.155; FullMerchant=.0116; Interchange=.0122; LaterRate=.01565; TermApr=.115; TermMerchant=.011; TermHold=.51; LaterHold=.70; TermLife=.285; Subscribers=2.65; SubscriptionArpu=73; AdsRate=.00150; FeeRate=.00065; LaterLoss=.00465; TermLoss=.025; Tech=.088; Marketing=.057; Service=.054; Admin=.065; SBC=.028; DA=.020; Capex=.020; LiquidityRatio=.645; DepositRate=.028; CET1=.178; WcRate=-.0045; ProcessingLater=.00585 }
            6=@{ Tech=.086; Admin=.062; Service=.050; Capex=.018; DA=.019; WcRate=-.0043 }
            10=@{ FullShare=.218; TermShare=.13; CardShare=.18; FullMerchant=.0116; Interchange=.0122; LaterRate=.01545; TermApr=.114; TermMerchant=.0105; TermHold=.55; TermLife=.287; Subscribers=3.1; SubscriptionArpu=75; AdsRate=.00155; FeeRate=.00060; LaterLoss=.0045; TermLoss=.023; ProcessingLater=.00565; ProcessingTerm=.0070; Tech=.076; Marketing=.054; Service=.047; Admin=.055; SBC=.027; DA=.017; Capex=.018; LiquidityRatio=.63; DepositRate=.028; CET1=.177; WcRate=-.0042 }
        }
    }
    E = @{ Name='Funding Resolution'; Probability=[decimal]'.05' }
}

# Common temporary stress overlay in period 3. GMV path already includes the
# scenario-specific slowdown. These loss, funds and processing inputs are extra.
$stressPeriod = 3
$stressLaterLoss = [decimal]'.0016'
$stressTermLoss = [decimal]'.007'
$stressDepositRate = [decimal]'.0025'

# Recovery case: a stressed mark on already-net receivables and estate costs.
$resolutionPeriod = 2
$recovery = @{ Loans=.82; Liquidity=.995; SPV=.78; Fixed=.32; WCAssets=.75; Goodwill=0; WindDown=430 }

# Sensitivity ranges were defined from research and starting-period evidence.
# Perturbations to long-run price/cost inputs phase in to P6 (P10 for B).
$tests = @(
    @{ Key='CheckoutYield'; Scope='A,B,C,D'; Base=0; Low=-.0015; High=.0012; Rule='Residual Pay Later yield. Raise for realized merchant pricing after partner fees. Lower for mix-controlled fee compression and multi-routing.' }
    @{ Key='TermEconomics'; Scope='A,B,C,D'; Base=0; Low=-.0040; High=.0060; Rule='Lifetime Fair Financing revenue spread on GMV. Raise for seasoned spread and better bids. Lower for retained risk, promotional APR or weaker execution.' }
    @{ Key='OperatingLeverage'; Scope='A,B,C,D'; Base=0; Low=-.025; High=.032; Rule='Late non-SBC cash opex per revenue. Raise costs for weak incremental scaling or servicing mandates. Lower costs for measured self-serve productivity or channel savings.' }
    @{ Key='DepositPrice'; Scope='A,B,C,D'; Base=.028; Low=.023; High=.035; Rule='Mature effective deposit yield. Raise for rate-sensitive or wholesale replacement funding. Lower for structural access and low-beta deposits across markets.' }
    @{ Key='CreditQuality'; Scope='A,B,C,D'; Base=1; Low=.86; High=1.24; Rule='Multiplier on retained vintage losses. Raise for comparable vintages with higher seasoning losses. Lower for verified stable loss under comparable approval and tenor.' }
    @{ Key='MatureGrowth'; Scope='A,B,C,D'; Base=.035; Low=.027; High=.041; Rule='Nominal perpetuity growth. Raise for durable real household consumption and inflation. Lower for mature-market demographics and slower nominal spending.' }
    @{ Key='ScaleA'; Scope='A'; Base=1; Low=.84; High=1.18; Rule='Embedded volume at P10, scaled after P1. Raise for verified merchant utilization and renewal. Lower for capacity without use or pricing cuts.' }
    @{ Key='ScaleB'; Scope='B'; Base=1; Low=.79; High=1.16; Rule='Wallet GMV at P10/P20. Raise for repeat primary payment volumes. Lower for low active frequency, churn after rewards, or competing wallet routing.' }
    @{ Key='ScaleC'; Scope='C'; Base=1; Low=.875; High=1.08; Rule='Commercial survivor volume. Raise for retention without pricing support. Lower for neutrality across intermediaries and larger lost renewals.' }
    @{ Key='ScaleD'; Scope='D'; Base=1; Low=.905; High=1.072; Rule='Regulated survivor volume. Raise if compliant alternatives preserve baskets, lower if eligibility and permitted charges shrink the core offering further.' }
    @{ Key='Subscriptions'; Scope='A,B,C,D'; Base=1; Low=.65; High=1.18; Rule='Paying members, through retention and paid conversion. Raise for controls-backed cohort behavior. Lower for free-adoption mix or churn.' }
    @{ Key='CapitalBuffer'; Scope='A,B,C,D'; Base=0; Low=-.012; High=.019; Rule='Incremental CET1 over anchor. Raise for binding guidance or retained seasoning. Lower for externally validated capital relief and less risky assets.' }
    @{ Key='ReturnMoat'; Scope='A,B'; Base=0; Low=-.020; High=.025; Rule='Return on new operating capital above base benchmark. Raise for achieved regulated net earnings relative to comparable invested capital. Lower for deposits repricing and lender/processor competition.' }
    @{ Key='TaxRate'; Scope='A,B,C,D'; Base=0; Low=-.025; High=.035; Rule='Mature tax rate. Higher if profit concentrates in high-tax operations. Lower with more profit in lower-rate jurisdictions.' }
    @{ Key='MaintCapex'; Scope='A,B,C,D'; Base=0; Low=-.004; High=.007; Rule='Late capex/revenue. Raise for capitalizable servicing systems at scale. Lower if investment remains expensed and cloud commitments stay in overhead.' }
    @{ Key='ShareCount'; Scope='A,B,C,D'; Base=384.045881; Low=380.350154; High=394; Rule='Economic dilution in millions. Raise for realized awards or economically exercisable options. Lower for forfeitures and higher strikes.' }
    @{ Key='LiquidityIncome'; Scope='A,B,C,D'; Base=.018; Low=.013; High=.024; Rule='Yield on operating liquidity. Raise for observed short carry without duration risk. Lower for non-interest-bearing settlement cash or weaker eligible liquidity yields.' }
    @{ Key='ProcessingRate'; Scope='A,B,C,D'; Base=0; Low=-.0006; High=.00055; Rule='GMV-level processing, sponsorship and card cost. Raise for scheme mix and payment servicing fees. Lower for validated bank rails savings or PSP volume discounts.' }
    @{ Key='CardYield'; Scope='A,B,C,D'; Base=-.0045; Low=-.0065; High=-.0015; Rule='Interchange impact for direct Pay in Full portion. Raise for greater exempt U.S. volumes or higher evidenced net receipts. Lower for capped European consumer debit mix or less favorable sponsor economics.' }
    @{ Key='SaleExecution'; Scope='A,B,C,D'; Base=.0036; Low=.0025; High=.0060; Rule='Execution allowance on sold loans. Raise for lower transfer price or strong prepayment. Lower for documented firm purchase prices, risk transfer and more stable buyer access.' }
    @{ Key='ServiceFee'; Scope='A,B,C,D'; Base=1; Low=.72; High=1.12; Rule='Collected consumer charges against volumes. Raise for sustained collections and compliant service price. Lower for caps, refunds and removals.' }
    @{ Key='RecoveryHaircut'; Scope='E'; Base=.82; Low=.76; High=.90; Rule='Recovery on recorded net loans. Raise for short realized runoff at par. Lower for unseasoned receivables, buyer discounts and collection expense.' }
)
