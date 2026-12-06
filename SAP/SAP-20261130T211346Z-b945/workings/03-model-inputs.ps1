# All amounts in the source inputs are EUR millions unless stated otherwise.
$fx = [decimal]'1.0894'
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$equityPremium = [decimal]'0.0441'
$dilutedAdrMillions = [decimal]'1149.609469'

# SAP Q3 2026 Quarterly Statement, p. 10, and liquidity reconciliation on presentation p. 26.
$september = @{
    NetLiquidity = 2213; FaceDebt = 8550; LeaseDebt = 1735; Minority = 513
    TradeReceivables = 7139; OtherOperatingAssets = 7834
    TradePayables = 3003; OtherNonfinancialLiabilities = 4766
    Provisions = 737; ContractLiabilities = 8371
    CurrentAndOtherTaxAssets = 1136; DeferredTaxAssets = 2371
    CurrentAndOtherTaxLiabilities = 2152; DeferredTaxLiabilities = 259
    Goodwill = 31216; Intangibles = 2796; PPE = 4549
    PensionAsset = 19
}
# Pension asset uses the last separately disclosed amount from FY25 Note B.4.
# September lease liabilities use the last separately disclosed amount, from June.
$openingInputs = @{
    OctNovFcfFraction = [decimal]'0.50'
    FY26SapFcfOutlook = [decimal]10000
    NineMonthFcf = [decimal]7968
    NineMonthNetCashInterest = [decimal]152
    DisclosedPostQuarterBuybacks = [decimal]'521.90732230'
    ReserveForUnreportedOutflows = [decimal]250
    UnavailableCashReserve = [decimal]500
    CustomerFunding = [decimal]100
    MinimumCashRatio = [decimal]'0.03'
    FY25EquityInvestments = [decimal]6716
    PortfolioHaircut = [decimal]'0.20'
    OperationalSbcRatio = [decimal]'0.039'
    MinorityProfitShare = [decimal]'0.015'
    PreFadeYear = 5
    SepNovWorkingBalanceChange = [decimal]0
    SepNovNetFixedInvestment = [decimal]0
}
# SAP FY25 Form 20-F, Note C.1, and Q3 2026 statement pp. 3, 9, 18.
$fy25 = @{
    Cloud = [decimal]21023; Support = [decimal]10525; License = [decimal]990
    AtsServices = [decimal]309; CoreServices = [decimal]3953
    GroupRevenue = [decimal]36800; NonIfrsEbit = [decimal]10419
}
$nine25 = @{
    Cloud = [decimal]15413; Support = [decimal]7969; License = [decimal]538
    AtsServices = [decimal]211; CoreServices = [decimal]2985
}
$nine26 = @{
    Cloud = [decimal]18911; Support = [decimal]7342; License = [decimal]395
    AtsServices = [decimal]171; CoreServices = [decimal]2884
    CloudCost = [decimal]4867; LegacyCost = [decimal]822; ServiceCost = [decimal]2304
    Research = [decimal]5411; Sales = [decimal]6738; Admin = [decimal]1174
    OtherOperatingCost = [decimal]58; Teradata = [decimal]29; Ebit = [decimal]8313
}
# 2026 management outlook pp. 4 and 16; Q4 actual-currency composition and expense judgments.
$bridge = @{
    CloudConstantCurrency = [decimal]26150; CloudFxGrowthImpact = [decimal]'-0.015'
    CloudAndSoftwareFxGrowthImpact = [decimal]'-0.01'
    NonIfrsEbitConstantCurrency = [decimal]12000; EbitFxGrowthImpact = [decimal]'-0.02'
    Q4SupportGrowth = [decimal]'-0.07'; Q4LicenseGrowth = [decimal]'-0.20'
    Q4ServiceGrowth = [decimal]'-0.04'; Q4CoreServiceMix = [decimal]'0.94'
    Q4CloudMargin = [decimal]'0.745'; Q4LegacyMargin = [decimal]'0.895'
    Q4ServicesMargin = [decimal]'0.25'
    Q4Research = [decimal]1910; Q4Sales = [decimal]2490
    Q4Admin = [decimal]435; Q4OtherOperatingCost = [decimal]28
    DecemberLicenseOfQ4 = [decimal]'0.50'; DecemberLicenseOfFiscalYear27 = [decimal]'0.25'
}
# Book tax by model year, and recognized tax-credit utilization (EURm) through working capital.
[decimal[]]$taxRates = .29,.285,.28,.275,.275,.27,.27,.27,.27,.27
[decimal[]]$taxUse = 35,25,15,0,0,0,0,0,0,0

# All growth rates and ratios below are judgment based on the prior research/weighting and filings.
# CostAnchor arrays are cloud, legacy, services gross margin, followed by R&D, S&M and G&A/other
# as shares of group revenue. InvestAnchor arrays are capex incl. ROU, D&A, direct operating
# NWC excluding minimum cash and tax, and separate cash acquisition/other reinvestment.
# At period 10, the fourth ratio is implied by terminal g/R and the first three ratios.
# Opening ratios use FY27 for P1 and model-year endpoints for P5 and P10.
$scenarios = [ordered]@{
    A = @{
        Name = 'Core Cloud Migration'; Probability = [decimal]'.65'
        Cloud = .225,.185,.15,.125,.10,.085,.075,.065,.05,.04
        Support = -.10,-.12,-.14,-.14,-.13,-.10,-.08,-.06,-.04,-.03
        License = -.20,-.20,-.18,-.15,-.13,-.11,-.09,-.07,-.05,-.03
        AtsServices = -.02,-.01,0,.01,.02,.02,.02,.02,.02,.02
        CoreServices = -.02,-.01,0,.01,.015,.02,.02,.02,.02,.02
        ExtraPlatform = 0,0,0,0,0,0,0,0,0,0
        FirstGross = .747,.886,.251; FirstOpexGrowthMultipliers = .88,.66,.65
        Cost5 = .762,.88,.26,.164,.202,.035
        Cost10 = .771,.88,.263,.161,.195,.034
        Invest1 = .030,.032,-.045,.029
        Invest5 = .032,.030,-.055,.031
        Invest10 = .033,.029,-.065
        DebtRate = [decimal]'.04'; G = [decimal]'.025'; R = [decimal]'.16'
    }
    B = @{
        Name = 'Suite Standardization'; Probability = [decimal]'.20'
        Cloud = .23,.19,.16,.14,.12,.10,.085,.07,.055,.045
        Support = -.11,-.14,-.17,-.17,-.14,-.11,-.08,-.06,-.04,-.03
        License = -.20,-.20,-.18,-.15,-.13,-.11,-.09,-.07,-.05,-.03
        AtsServices = -.02,0,.01,.025,.03,.03,.03,.03,.03,.03
        CoreServices = -.02,-.01,0,.01,.02,.025,.025,.025,.025,.025
        ExtraPlatform = .013,.03,.05,.07,.085,.10,.11,.12,.125,.125
        FirstGross = .744,.885,.247; FirstOpexGrowthMultipliers = 1.05,.77,.68
        Cost5 = .761,.875,.25,.176,.197,.033
        Cost10 = .781,.875,.26,.167,.180,.032
        Invest1 = .035,.032,-.050,.045
        Invest5 = .038,.034,-.070,.041
        Invest10 = .037,.030,-.085
        DebtRate = [decimal]'.041'; G = [decimal]'.03'; R = [decimal]'.18'
    }
    C = @{
        Name = 'Independent Maintenance'; Probability = [decimal]'.10'
        Cloud = .145,.115,.09,.075,.065,.055,.05,.042,.035,.033
        Support = -.12,-.16,-.19,-.20,-.19,-.15,-.11,-.08,-.06,-.05
        License = -.25,-.24,-.20,-.20,-.17,-.15,-.12,-.10,-.08,-.06
        AtsServices = -.04,-.03,-.02,-.01,0,.01,.015,.015,.015,.015
        CoreServices = -.04,-.03,-.02,-.01,0,.01,.015,.015,.015,.015
        ExtraPlatform = 0,0,0,0,0,0,0,0,0,0
        FirstGross = .735,.871,.237; FirstOpexGrowthMultipliers = .85,.50,.55
        Cost5 = .733,.84,.226,.173,.212,.041
        Cost10 = .746,.845,.236,.169,.207,.038
        Invest1 = .029,.031,-.035,.022
        Invest5 = .028,.030,-.037,.025
        Invest10 = .029,.027,-.040
        DebtRate = [decimal]'.047'; G = [decimal]'.02'; R = [decimal]'.12'
    }
    D = @{
        Name = 'ERP Displacement'; Probability = [decimal]'.04'
        Cloud = .12,.07,.04,.01,-.02,-.03,-.02,0,.02,.025
        Support = -.12,-.16,-.20,-.24,-.24,-.22,-.18,-.14,-.09,-.05
        License = -.25,-.24,-.20,-.20,-.18,-.15,-.12,-.10,-.07,-.05
        AtsServices = -.06,-.06,-.05,-.04,-.03,-.02,-.01,0,.01,.015
        CoreServices = -.06,-.06,-.05,-.04,-.03,-.02,-.01,0,.01,.015
        ExtraPlatform = 0,0,0,0,0,0,0,0,0,0
        FirstGross = .728,.869,.231; FirstOpexGrowthMultipliers = 1.55,.83,.85
        Cost5 = .692,.81,.193,.199,.232,.047
        Cost10 = .711,.82,.215,.183,.206,.041
        Invest1 = .031,.032,-.030,.020
        Invest5 = .030,.031,-.010,.015
        Invest10 = .027,.025,-.025
        DebtRate = [decimal]'.058'; G = [decimal]'.015'; R = $null
    }
}
$distress = @{
    Name = 'Financial Restructuring'; Probability = [decimal]'.01'; ResolutionYear = 4
    RemainingCash = [decimal]900
    PortfolioRecovery = [decimal]'.45'; TradeReceivablesRecovery = [decimal]'.55'
    OtherOperatingAssetsRecovery = [decimal]'.10'; PpeRecovery = [decimal]'.30'
    GoodwillAndIntangibleRecovery = [decimal]'.10'
    ContractClaimsShare = [decimal]'.35'; Administration = [decimal]500
}

# Historical capital inputs from audited FY25 statement, tax and pension notes, EURm.
# Order: fiscal year, revenue, EBIT, reported effective income tax,
# long-lived operating assets, trade plus other nonfinancial assets, corresponding liabilities,
# net tax assets, recognized net pension asset.
$history = @(
    @(2024,34176,4665,.339,38463,13655,15560,2317,19),
    @(2025,36800,9617,.287,35793,14524,15618,1403,19)
)
$historicalBookTaxExpense = 2944,1614,1741
$historicalCashTax = 2198,2277,2161
$historicalPbt = 10270,4764,5341
