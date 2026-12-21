# Units are USD billions, shares in billions. All rates are decimal fractions.
# Treasury 10-year par yield Dec. 15, 2026; Damodaran adjusted payout Dec. 1, 2026.
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$baseRate = $treasury + $erp
$shares = [decimal]1.045986
$valuationDate = [datetime]'2026-12-16'
$tax = [decimal]0.245
$openingTaxRate = [decimal]0.27
$perpetualGrowth = [decimal]0.035
$moatReturn = [decimal]0.18
$strategicRecovery = [decimal]0.70
$saleServiceFraction = [decimal]0.027
$originalDebtRate = [decimal]0.04128
$openingDeferredTaxUse = [decimal]0.50

# September 30, 2026 10-Q, financial statements and Notes 3, 5, 6 and 11.
$snapshot = @{
    Cash = [decimal]2.393; Securities = [decimal]4.568; Strategic = [decimal]2.050
    OperatingCash = [decimal]0.500; AR = [decimal]2.222; Prepaid = [decimal]1.042
    Commissions = [decimal]1.764; PPE = [decimal]2.145; ROU = [decimal]0.779
    AcquiredIntangible = [decimal]3.594; Goodwill = [decimal]10.012
    TaxAsset = [decimal]0.804; OtherAsset = [decimal]0.457
    AP = [decimal]0.231; Accrued = [decimal]1.760; Deferred = [decimal]7.733
    LeaseLiability = [decimal]0.891; OtherLiability = [decimal]0.595
    CarryingDebt = [decimal]7.524; Debt = [decimal]7.600; Equity = [decimal]13.096
}
# FY26 is 9M actual plus Q4 guide midpoint for subscriptions and service run rate.
$nineMonthRevenue = [decimal]11.863
$nineMonthSubscription = [decimal]11.536
$q4Subscription = [decimal]4.250
$q4Services = [decimal]0.130
$q4Margin = [decimal]0.12
$q4Capex = [decimal]0.200
$q4PPEDep = [decimal]0.190
$q4AcquiredAmort = [decimal]0.197
$q4Interest = [decimal]0.080
$q4TaxUse = [decimal]0.040
$stubFlowFraction = [decimal]77 / 92
$stubBillingFraction = [decimal]0.60
$q4OperatingMovements = @{
    AR = [decimal]0.46; Prepaid = [decimal]0.14; AP = [decimal]0.09
    Accrued = [decimal]0.16; Deferred = [decimal]1.60; Commissions = [decimal]0.130
}
$fiscal26ExitContract = [decimal]17.30
$inYearRecognition = [decimal]0.50
$fiscalAcquiredAmort = [decimal[]]@(0.783, 0.730, 0.702, 0.649, 0.365, 0.140, 0.028)
# The FY2026 self-hosted license share guides the upfront mix. Zero net timing shift for future years.
$licenseShare = [decimal]0.032
# Cost driver book: non-stock delivery and functional expenses. PP&E depreciation,
# acquired intangible amortization and SBC are separate from these costs.
# Each profile is interpolated across its knot years. Rates apply to opening contract value
# for churn/downsells/price/attach/logos, and revenue for forward cost/capital ratios.
$profiles = [ordered]@{
    A = @{ Name='Workflow Expansion'; Probability=[decimal]0.45; Horizon=20; PreFade=10; Moat=$true; Refinance=[decimal]0.055
        Knots=1,2,5,10,15,20
        Churn=.020,.020,.020,.023,.025,.025; Downs=.015,.016,.016,.017,.018,.018; Price=.025,.025,.023,.020,.018,.017
        Attach=.125,.107,.085,.066,.043,.028; Logos=.085,.078,.060,.054,.045,.035; Usage=.008,.012,.024,.035,.038,.040
        Cyber=0,0,0,0,0,0; Exclusion=0,0,0,0,0,0
        Delivery=.166,.167,.166,.165,.165,.165; Sales=.259,.249,.225,.207,.201,.198; RD=.153,.150,.136,.128,.125,.124
        Admin=.059,.055,.048,.044,.043,.043; SBC=.142,.132,.105,.091,.088,.087; ServicesCost=1.14,1.12,1.08,1.05,1.05,1.05
        Event=.008,.005,.003,.002,.002,.002; Capex=.046,.047,.046,.044,.043,.043; Tech=.006,.006,.005,.005,.005,.005
        AR=.174,.176,.180,.181,.180,.180; Deferred=.550,.547,.525,.487,.466,.455; Commission=.113,.112,.107,.102,.101,.100 }
    B = @{ Name='Agent Orchestration Standard'; Probability=[decimal]0.25; Horizon=20; PreFade=10; Moat=$true; Refinance=[decimal]0.054
        Knots=1,2,5,10,15,20
        Churn=.020,.019,.017,.017,.021,.025; Downs=.015,.015,.014,.015,.017,.018; Price=.025,.028,.030,.027,.022,.017
        Attach=.125,.114,.106,.060,.046,.029; Logos=.085,.082,.081,.067,.047,.036; Usage=.008,.025,.088,.180,.210,.220
        Cyber=0,0,0,0,0,0; Exclusion=0,0,0,0,0,0
        Delivery=.168,.182,.198,.191,.183,.179; Sales=.259,.246,.213,.185,.173,.169; RD=.155,.156,.146,.134,.127,.126
        Admin=.059,.055,.045,.040,.039,.039; SBC=.142,.134,.105,.086,.080,.080; ServicesCost=1.14,1.14,1.10,1.06,1.05,1.05
        Event=.009,.006,.003,.002,.002,.002; Capex=.047,.049,.051,.050,.048,.047; Tech=.007,.008,.009,.009,.008,.007
        AR=.174,.177,.185,.191,.189,.187; Deferred=.548,.541,.503,.440,.408,.400; Commission=.113,.111,.104,.093,.087,.085 }
    C = @{ Name='Suite Displacement'; Probability=[decimal]0.15; Horizon=10; PreFade=5; Moat=$false; Refinance=[decimal]0.062
        Knots=1,2,3,5,8,10
        Churn=.021,.037,.050,.046,.034,.030; Downs=.016,.030,.038,.035,.028,.027; Price=.022,.006,.002,.001,.005,.007
        Attach=.118,.079,.057,.059,.052,.047; Logos=.080,.057,.050,.054,.051,.043; Usage=.007,.008,.010,.012,.011,.010
        Cyber=0,0,0,0,0,0; Exclusion=0,0,0,0,0,0
        Delivery=.168,.172,.177,.180,.182,.181; Sales=.262,.271,.270,.252,.242,.237; RD=.154,.154,.151,.140,.136,.134
        Admin=.060,.064,.062,.058,.056,.055; SBC=.143,.139,.131,.112,.100,.094; ServicesCost=1.15,1.17,1.17,1.12,1.08,1.07
        Event=.010,.015,.017,.012,.006,.005; Capex=.045,.042,.039,.038,.038,.039; Tech=.004,.003,.002,.002,.003,.003
        AR=.178,.186,.194,.202,.199,.195; Deferred=.544,.514,.474,.425,.407,.404; Commission=.112,.106,.099,.093,.089,.087 }
    D = @{ Name='Security Platform Consolidation'; Probability=[decimal]0.09; Horizon=20; PreFade=10; Moat=$true; Refinance=[decimal]0.056
        Knots=1,2,5,10,15,20
        Churn=.020,.020,.020,.021,.024,.025; Downs=.015,.015,.015,.016,.017,.018; Price=.025,.025,.024,.022,.020,.017
        Attach=.125,.113,.100,.079,.047,.029; Logos=.085,.080,.067,.059,.043,.035; Usage=.008,.013,.025,.037,.041,.043
        Cyber=0,.014,.065,.130,.137,.140; Exclusion=0,0,0,0,0,0
        Delivery=.167,.170,.178,.178,.174,.171; Sales=.262,.252,.224,.205,.193,.190; RD=.156,.155,.145,.134,.129,.128
        Admin=.059,.055,.047,.044,.042,.042; SBC=.144,.136,.111,.093,.088,.087; ServicesCost=1.14,1.15,1.11,1.06,1.05,1.05
        Event=.010,.008,.005,.003,.002,.002; Capex=.047,.047,.048,.047,.046,.045; Tech=.008,.009,.009,.008,.007,.006
        AR=.175,.178,.184,.185,.185,.183; Deferred=.550,.544,.521,.476,.457,.445; Commission=.113,.112,.107,.100,.098,.097 }
    E = @{ Name='Procurement Restrictions'; Probability=[decimal]0.05; Horizon=20; PreFade=10; Moat=$true; Refinance=[decimal]0.060
        Knots=1,2,5,10,15,20
        Churn=.020,.021,.022,.023,.025,.025; Downs=.015,.018,.019,.018,.018,.018; Price=.025,.022,.021,.020,.018,.017
        Attach=.125,.100,.078,.061,.042,.027; Logos=.085,.071,.055,.050,.042,.034; Usage=.008,.011,.020,.028,.031,.033
        Cyber=0,0,0,0,0,0; Exclusion=0,.073,.110,.065,.035,.010
        Delivery=.166,.172,.172,.170,.169,.169; Sales=.259,.255,.231,.211,.208,.205; RD=.153,.151,.139,.130,.126,.125
        Admin=.059,.059,.055,.050,.048,.047; SBC=.142,.134,.108,.093,.089,.088; ServicesCost=1.14,1.14,1.09,1.06,1.05,1.05
        Event=.008,.019,.010,.004,.003,.003; Capex=.046,.045,.044,.043,.043,.043; Tech=.005,.004,.004,.005,.005,.005
        AR=.174,.186,.192,.186,.183,.180; Deferred=.550,.516,.483,.453,.440,.435; Commission=.113,.111,.106,.101,.099,.098 }
    F = @{ Name='Liquidity Restructuring'; Probability=[decimal]0.01 }
}

# One assumption per experiment. Positive shifts are an increase in the named input.
$ranges = [ordered]@{
    Attach=@{ Low=-.018; High=.023 }; Logos=@{ Low=-.014; High=.018 }
    CommercialPrice=@{ Low=-.008; High=.009 }; ChurnDowns=@{ Low=-.009; High=.013 }
    AIUsage=@{ Low=.55; High=1.60 }; Security=@{ Low=.60; High=1.35 }; Federal=@{ Low=.65; High=1.35 }
    Delivery=@{ Low=-.028; High=.036 }; CommercialCost=@{ Low=-.040; High=.038 }
    RD=@{ Low=-.020; High=.025 }; Admin=@{ Low=-.009; High=.010 }; SBC=@{ Low=-.024; High=.036 }
    TerminalGrowth=@{ Low=.025; High=.040 }; NewCapitalReturn=@{ Low=.115; High=.25 }
    Deferred=@{ Low=-.105; High=.070 }; Receivables=@{ Low=-.027; High=.045 }; Commission=@{ Low=-.022; High=.025 }
    Capex=@{ Low=-.012; High=.018 }; EquipmentDep=@{ Low=.24; High=.36 }; Tech=@{ Low=.40; High=2.00 }
    Tax=@{ Low=.22; High=.29 }; TaxUse=@{ Low=.25; High=.70 }; Refinancing=@{ Low=-.008; High=.014 }
    PrivateValue=@{ Low=.45; High=1.00 }; CashFloor=@{ Low=.30; High=.85 }; StubReceipts=@{ Low=.40; High=.82 }
    P1Contract=@{ Low=16.8; High=18.0 }; ServiceMix=@{ Low=.020; High=.033 }
    ServiceCost=@{ Low=.95; High=1.25 }; IntegrationCost=@{ Low=.50; High=1.65 }
    EarlyRecognition=@{ Low=.43; High=.57 }
}
# Workday and Datadog customer evidence, the Adobe/Workday commercial cost bridge,
# and Adobe/Workday compensation plus the issuer's unrecognized awards.
$finalChanges = @{ Logos=[decimal](-0.004); CommercialCost=[decimal]0.012; SBC=[decimal]0.006 }
