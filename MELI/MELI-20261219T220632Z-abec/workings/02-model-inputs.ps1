# USD billions or ratios, population counts and items in billions. Rates are decimals.
$Constants = @{
    Treasury = [decimal]0.0498; ERP = [decimal]0.0462; G = [decimal]0.035
    Shares = [decimal]0.050696914; MoatSpread = [decimal]0.044
    BalanceAssets = [decimal]57.254; Equity = [decimal]8.200; ReportedDebt = [decimal]13.190
    Securitization = [decimal]4.164; BrazilianCertificates = [decimal]3.119
    MexicoDedicated = [decimal]0.207; ArgentinaShortNotes = [decimal]0.325
    EligibleLiquid = [decimal]8.126; MinimumCash = [decimal]2.400; LocationReserve = [decimal]1.200
    RestrictedCash = [decimal]14.559; GrossLoans = [decimal]17.884; NetLoans = [decimal]13.040
    PaymentReceivables = [decimal]9.200; PaymentLiabilities = [decimal]5.629
    CardVehicleDebt = [decimal]1.248; CustodyPayables = [decimal]17.400
    ProductiveAssets = [decimal]3.009; ReceivablesAndInventory = [decimal]1.467
    TaxLossDTA = [decimal]0.184; Q4Days = [decimal]92; StubDays = [decimal]12
}

# Reported cells. The five items are Commerce services, owned merchandise,
# payments/services and eligible financial income, credit, and fintech devices.
$Geography = @(
    @{ Name='Brazil'; FY25=6.859,2.325,2.829,3.158,0.030; Nine25=4.876,1.536,1.997,2.133,0.022; Nine26=7.065,2.750,2.664,3.802,0.024; Q4Growth=0.43,0.60,0.31,0.64,0.08; P1Order=0.252; P1Price=0.018; P1Acq=0.277; P1Wallet=0.227; P1Loans=0.31; Relative=0.006 },
    @{ Name='Mexico'; FY25=3.432,0.753,0.897,1.370,0.023; Nine25=2.334,0.485,0.599,0.945,0.016; Nine26=3.264,0.834,1.041,1.585,0.018; Q4Growth=0.30,0.55,0.62,0.55,0.10; P1Order=0.230; P1Price=0.027; P1Acq=0.335; P1Wallet=0.328; P1Loans=0.38; Relative=0.024 },
    @{ Name='Argentina'; FY25=1.722,0.312,2.609,1.315,0.004; Nine25=1.272,0.217,1.938,0.920,0.003; Nine26=1.590,0.318,2.156,1.288,0.003; Q4Growth=0.28,0.45,0.13,0.28,0.02; P1Order=0.158; P1Price=0.022; P1Acq=0.204; P1Wallet=0.120; P1Loans=0.18; Relative=-0.027 },
    @{ Name='Other'; FY25=0.737,0.154,0.343,0.015,0.006; Nine25=0.505,0.091,0.232,0.009,0.004; Nine26=0.751,0.199,0.371,0.035,0.006; Q4Growth=0.44,0.90,0.50,1.80,0.25; P1Order=0.213; P1Price=0.023; P1Acq=0.264; P1Wallet=0.253; P1Loans=0.30; Relative=0.004 }
)

# Year-end active user estimates in billions, anchored to 93m at September,
# Mexico's 18m-plus, and Argentina's approximately 80% adult penetration.
$WalletBase = @{ Brazil=[decimal]0.041; Mexico=[decimal]0.020; Argentina=[decimal]0.028; Other=[decimal]0.012 }
$WalletCeilings = @{
    A = @{ Brazil=0.130; Mexico=0.083; Argentina=0.036; Other=0.076 }
    B = @{ Brazil=0.150; Mexico=0.105; Argentina=0.039; Other=0.115 }
    C = @{ Brazil=0.110; Mexico=0.066; Argentina=0.035; Other=0.058 }
    D = @{ Brazil=0.118; Mexico=0.075; Argentina=0.036; Other=0.068 }
}

$Paths = @{
    A = @{ Name='Ecosystem Compounds'; Probability=[decimal]0.55; Target5=76; Target10=120; Orders=0.152,0.108,0.075,0.058,0.066,0.052,0.041,0.032,0.026; Acq=0.20,0.16,0.13,0.105,0.115,0.099,0.078,0.062,0.044; Wallet=0.17,0.14,0.12,0.09,0.105,0.09,0.07,0.05,0.04; Loans=0.22,0.18,0.14,0.10,0.12,0.105,0.08,0.06,0.045; FeeDelta=0.004; AdsFinal=0.029; ShipCostFinal=0.095; FundingFinal=0.48; FundingCost=0.083; CreditYield=0.415; CreditNimal=0.156; CapexFinal=0.037; TaxFinal=0.293; Moat=$true }
    B = @{ Name='Primary Banking'; Probability=[decimal]0.15; Target5=91; Target10=157; Orders=0.186,0.142,0.106,0.085,0.082,0.067,0.055,0.040,0.028; Acq=0.25,0.23,0.18,0.15,0.145,0.125,0.111,0.082,0.046; Wallet=0.25,0.24,0.20,0.17,0.16,0.14,0.11,0.085,0.045; Loans=0.29,0.28,0.22,0.18,0.18,0.15,0.12,0.08,0.048; FeeDelta=0.004; AdsFinal=0.031; ShipCostFinal=0.091; FundingFinal=0.56; FundingCost=0.059; CreditYield=0.388; CreditNimal=0.172; CapexFinal=0.041; TaxFinal=0.298; Moat=$true }
    C = @{ Name='Marketplace Parity'; Probability=[decimal]0.20; Target5=54; Target10=69; Orders=0.071,0.033,0.018,0.015,0.017,0.017,0.016,0.016,0.016; Acq=0.105,0.086,0.073,0.06,0.069,0.056,0.043,0.037,0.034; Wallet=0.105,0.085,0.065,0.047,0.055,0.045,0.04,0.035,0.033; Loans=0.115,0.080,0.065,0.04,0.063,0.05,0.043,0.038,0.035; FeeDelta=-0.016; AdsFinal=0.025; ShipCostFinal=0.104; FundingFinal=0.46; FundingCost=0.094; CreditYield=0.389; CreditNimal=0.122; CapexFinal=0.034; TaxFinal=0.292; Moat=$false }
    D = @{ Name='Credit Retrenchment'; Probability=[decimal]0.08; Target5=63; Target10=92; Orders=0.110,0.083,0.062,0.052,0.053,0.043,0.033,0.026,0.023; Acq=0.16,0.125,0.093,0.075,0.089,0.075,0.063,0.052,0.039; Wallet=0.135,0.10,0.09,0.07,0.077,0.065,0.053,0.045,0.036; Loans=-0.10,-0.16,0.035,0.075,0.105,0.095,0.075,0.055,0.04; FeeDelta=0.003; AdsFinal=0.028; ShipCostFinal=0.099; FundingFinal=0.43; FundingCost=0.103; CreditYield=0.396; CreditNimal=0.139; CapexFinal=0.036; TaxFinal=0.292; Moat=$true }
    E = @{ Name='Creditor Restructuring'; Probability=[decimal]0.02 }
}

# Central judgments. Ranges are individual perturbations in the same units.
# These are frozen before the independent research on the five most sensitive inputs.
$Assumptions = [ordered]@{
    TerminalGrowth = @{ Value=[decimal]0.035; Low=[decimal]0.0275; High=[decimal]0.0400 }
    OrderGrowth = @{ Value=[decimal]0; Low=[decimal](-0.018); High=[decimal]0.022 }
    CommerceFee = @{ Value=[decimal]0; Low=[decimal](-0.013); High=[decimal]0.009 }
    FulfillmentCost = @{ Value=[decimal]0; Low=[decimal](-0.011); High=[decimal]0.012 }
    CreditNimal = @{ Value=[decimal](-0.008); Low=[decimal](-0.045); High=[decimal]0.035 }
    AcquiringYield = @{ Value=[decimal](-0.001); Low=[decimal](-0.003); High=[decimal]0.0025 }
    PaidMediaYield = @{ Value=[decimal](-0.002); Low=[decimal](-0.005); High=[decimal]0.006 }
    CreditFunding = @{ Value=[decimal]0; Low=[decimal](-0.09); High=[decimal]0.08 }
    LongRunOverhead = @{ Value=[decimal]0; Low=[decimal](-0.007); High=[decimal]0.008 }
    CapexRatio = @{ Value=[decimal]0; Low=[decimal](-0.004); High=[decimal]0.008 }
    TaxRate = @{ Value=[decimal]0; Low=[decimal](-0.026); High=[decimal]0.035 }
    CashReserve = @{ Value=[decimal]3.600; Low=[decimal]2.700; High=[decimal]5.050 }
    MoatReturnSpread = @{ Value=[decimal]0.044; Low=[decimal]0.024; High=[decimal]0.074 }
    CorporateInterest = @{ Value=[decimal]0.064; Low=[decimal]0.056; High=[decimal]0.077 }
    WorkingCapital = @{ Value=[decimal]0; Low=[decimal](-0.006); High=[decimal]0.012 }
    LoanGrowth = @{ Value=[decimal]0; Low=[decimal](-0.030); High=[decimal]0.035 }
    TroughDepth = @{ Value=[decimal]0.11; Low=[decimal]0.075; High=[decimal]0.15 }
    ShippingCharge = @{ Value=[decimal]0.046; Low=[decimal]0.042; High=[decimal]0.050 }
    PaymentProcessing = @{ Value=[decimal]0.017; Low=[decimal]0.0157; High=[decimal]0.0184 }
    WalletRevenuePerUser = @{ Value=[decimal]22; Low=[decimal]18; High=[decimal]26 }
    NominalTicketGrowth = @{ Value=[decimal]0.018; Low=[decimal]0.010; High=[decimal]0.026 }
    MerchandiseMix = @{ Value=[decimal]0.073; Low=[decimal]0.060; High=[decimal]0.088 }
    MatureDepreciation = @{ Value=[decimal]0.244; Low=[decimal]0.218; High=[decimal]0.269 }
    TrafficSpending = @{ Value=[decimal]0.033; Low=[decimal]0.029; High=[decimal]0.038 }
    CreditGrossYield = @{ Value=[decimal]0; Low=[decimal](-0.025); High=[decimal]0.030 }
    DistressedLoanRecovery = @{ Value=[decimal]0.62; Low=[decimal]0.52; High=[decimal]0.85 }
    WalletCeiling = @{ Value=[decimal]1; Low=[decimal]0.92; High=[decimal]1.08 }
}

$KnowBeforeSearch = @{
    TerminalGrowth='Raise for long-horizon USD real demand and sustainable penetration after maturity. Lower for trade, demography or adoption ceilings and weak nominal USD demand.'
    OrderGrowth='Raise for incremental repeat orders, accelerating cohorts or independent retailer transaction growth without unusual discounting. Lower for slowed same-cohort activity, buyer acquisition concentrated in subsidies, or wide rival share gains.'
    CommerceFee='Raise if observed full-cycle effective seller yield remains higher with strong retention and usable added services. Lower for durable rate cuts, cheaper competing service or fee substitution without added economic value.'
    FulfillmentCost='Raise modeled cost for low utilization, expensive heavy or rural deliveries, fuel-sensitive terms and free-shipping commitments. Lower for measured throughput or cost improvements sustained while service and shipment mix stay comparable.'
    CreditNimal='Raise for lower sustained realized losses and stable funding cost on seasoned comparable unsecured cohorts. Lower for high vintage charge-offs, flattening yield, or higher effective funding through stress.'
    AcquiringYield='Raise for higher net merchant tariffs on value-added services with stable client mix. Lower for low-cost acquiring alternatives, rail mix shift or regulation.'
    PaidMediaYield='Raise for advertising growth and merchant ROI at stable marketplace fees. Lower for inventory saturation or displacement by social/media platforms.'
    CreditFunding='Raise for low-cost rolling collateral facilities and verified stable deployable deposits. Lower for ring-fenced deposits or worsening advance rates.'
    LongRunOverhead='Raise for measured staffing, compute and compliance costs that scale with volume. Lower for comparable businesses showing expense leverage without compromising service.'
    CapexRatio='Raise for new facilities and asset replacement beyond depreciation. Lower for sustained asset turnover and leased capacity already captured in operating costs.'
    TaxRate='Raise for cash tax and statutory mix above effective tax, expired incentives or restrictive local shields. Lower for durable usable credits and cash tax below expense.'
    CashReserve='Raise for documented ring-fences, cash tests, restricted transfer or seasonal settlement requirements. Lower for verified parent cash transfers or reliably small balances.'
    MoatReturnSpread='Raise for mature, comparable incremental returns on new logistics and marketplace capital. Lower for commoditization and low comparable incremental returns.'
    CorporateInterest='Raise for actual new bond coupons and spreads above the weighted refinancing cost. Lower for documented low-cost duration or stronger credit access.'
    WorkingCapital='Raise for increasing unfinanced stock days or card-settlement strain. Lower for observed supplier funding or faster settlement without new concentrations.'
    LoanGrowth='Raise for deepening healthy local borrower cohorts or secured funding with repeat utilization. Lower for originations slowing with maturing customer bases or credit limits.'
    TroughDepth='Raise for independently measured larger real sector declines. Lower for observed online channel resilience across severe downturns.'
    ShippingCharge='Raise for sustained paid delivery use at higher realized charges. Lower for persistent free delivery or rival subsidized pricing shifting the paid mix.'
    PaymentProcessing='Raise for higher card/network mix and stubborn fraud or chargebacks. Lower for verified lower rail and processing cost across the acquiring mix.'
    WalletRevenuePerUser='Raise for more recurring fees and monetizable balances per active user. Lower for lower yields or unremunerated activity gaining share.'
    NominalTicketGrowth='Raise for mix into high-value assortments and rising real baskets in USD. Lower for cheaper order mix or currency depreciation.'
    MerchandiseMix='Raise for more owned inventory in categories where reach improves availability. Lower for marketplace sellers replacing internal inventory.'
    MatureDepreciation='Raise for actual shorter refresh cycles and greater IT mix. Lower for longer useful lives and more long-lived logistics fit-out.'
    TrafficSpending='Raise for persistently high affiliate and performance acquisition prices. Lower for improvement in organic retention and direct audience.'
    CreditGrossYield='Raise for risk-adjusted pricing power documented by contractual borrower rates and cohort profitability. Lower for mix to secured loans and caps or deep competition.'
    DistressedLoanRecovery='Raise for verified household repayment or a discounted portfolio sale with senior bid depth. Lower for correlated borrower defaults and fire-sale funding.'
    WalletCeiling='Raise for documented unique adults using more active products or more reachable geographies. Lower where duplicate accounts, low activity or bank competition limit reachable customers.'
}


