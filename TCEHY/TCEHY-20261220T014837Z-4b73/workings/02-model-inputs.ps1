# Monetary inputs use USD billions unless the field name or comment says RMB billions.
# TCEHY research snapshot, Tencent Sep. 2026 review, and economic sources are documented
# in 02-model-evidence.md. Sourced figures and modeling estimates are kept distinct here.
$fx = 6.70269
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$baseRate = [double]($treasury + $erp)
$terminalGrowth = 0.03
$moatReturn = 0.16
$adsBillions = 9.124333544
$valueDate = [datetime]'2026-12-19'

# September 30 2026 filed balance sheet, RMB billions.
$latest = @{
    Assets=2346.717; CurrentAssets=708.144; CurrentLiabilities=543.416
    TotalLiabilities=1048.773; Equity=1297.944; Minority=86.363
    Loans=380.101; Notes=159.328; Lease=20.210; CurrentDebt=88.722; CurrentLease=5.623
    ReportedCash=525.727; CashEquivalents=231.717; CurTerm=215.944
    CurTreasuryFvpl=28.290; CurTreasuryFvoci=9.866; LongTreasuryFvpl=24.208; LongTreasuryFvoci=8.483; LongTermDeposits=41.215; RestrictedCash=8.406
    Associates=313.537; JVs=6.397; StrategicFvpl=208.394; StrategicFvoci=328.951
    ListedFair=505.4; UnlistedBook=397.2
    PPE=242.500; Land=21.881; ROU=19.188; CIP=23.003; Property=0.958; Intangibles=199.993
    Receivable=50.062; Inventory=0.727; TradePayable=199.176; DeferredRevenue=131.394
    CurFinancialLiabilities=3.270; LongFinancialLiabilities=5.636
}

# Book capital history, RMB billions. Strategic portfolio carrying values follow FY25 MD&A.
$fy24 = @{ Equity=1053.896; LoansAndNotes=338.615; Lease=19.497; CashAndTermOnly=(132.519+192.977+77.601); Portfolio=817.687; Revenue=660.257; Ebit=208.099 }
$fy25 = @{ Equity=1241.065; LoansAndNotes=387.733; Lease=18.666; CashAndTermOnly=(141.041+236.801+70.302); Portfolio=957.219; Revenue=751.766; Ebit=241.562 }
$reportedTtm = @{ Revenue=802.950; Ebit=254.136; Interest=13.341 }
$metaBook = @{ Equity24=182.637; Equity25=217.243; Debt24=28.826; Debt25=58.744; Cash24=77.815; Cash25=81.592; Private24=6.070; Private25=27.524; Ebit25=83.276 }

# September capital classification and modeled valuation-date transaction bridge.
$minimumCashRmb = 150.0
$excludedMainlandCashRmb = 165.0  # FY25 note disclosed RMB164.736bn subject to controls. September location split unavailable.
$sepComputeAdvancesRmb = 100.0  # RMB86bn Q3 flow plus a limited remaining June balance.
$sepOtherIntangibleRmb = 23.0  # RMBbn modeled amortizable content in the total intangibles line.
# Carry forward the last audited liability mix where the September review gives totals only.
$acquisitionShareOfOtherFinancial = (5.473+0.963)/6.871
$separateCurrentClaimsRmb = $latest.CurFinancialLiabilities*$acquisitionShareOfOtherFinancial+2.844+1.423
$separateLongClaimsRmb = $latest.LongFinancialLiabilities*$acquisitionShareOfOtherFinancial+0.066
$listedRealization = 0.85
$unlistedRealization = 0.55
$otherTreasuryRealization = 0.80
$octoberFaceUsd = 1.8 + 26.0 / $fx
$octBuybackHkd = 1.64  # Approximate sum of published October returns.
$cnyPerHkd = 0.85591
$ubisoftReserve = 0.448 * 7.1905 / $fx  # Signed but conditional. Reserve on valuation date.
$daysQ4 = 92.0
$daysFromSepToValue = 80.0
$daysAfterValueInQ4 = $daysQ4 - $daysFromSepToValue

# Filed 9M2026 inputs and Q4 mid-case judgments, RMB billions.
$nineMonthsRevenue = [ordered]@{
    Domestic=140.3; International=56.3; Social=96.25
    Ads=124.785; Payments=112; Financial=30; Cloud=33; AI=2.6; Merchant=6.226; Other=7.118
}
$q4Revenue = [ordered]@{
    Domestic=43.5; International=20.5; Social=32.3
    Ads=48.0; Payments=39.4; Financial=11.5; Cloud=13.2; AI=1.7; Merchant=2.2; Other=2.4
}
$q4Forecast = @{
    OperatingMargin=0.278; InterestRmb=4.1; Tax=0.183; NciShare=0.027
    CapexRmb=62.0; DaRmb=21.5; ContentRmb=6.0; CoreWcRmb=2.0; ComputeWcRmb=5.0
}

# First year growth from estimated FY26 (P1 itself is calendar-stub adjusted);
# years 2 and 6 volume/yield run rates, and mature year 10 volume/yield.
# The combined factors are multiplied. Payments yield is net take-rate *mix*, which
# is indexed due to private transaction volume and partnerships, not the rack fee.
$driverRates = [ordered]@{
    Domestic      = @{ First=.095; Vol2=.041; Yield2=.035; Vol6=.029; Yield6=.031; Vol10=.018; Yield10=.020 }
    International = @{ First=.095; Vol2=.062; Yield2=.039; Vol6=.045; Yield6=.034; Vol10=.022; Yield10=.020 }
    Social        = @{ First=.035; Vol2=.018; Yield2=.030; Vol6=.015; Yield6=.028; Vol10=.013; Yield10=.019 }
    Ads           = @{ First=.150; Vol2=.060; Yield2=.073; Vol6=.039; Yield6=.055; Vol10=.019; Yield10=.027 }
    Payments      = @{ First=.065; Vol2=.067; Yield2=-.006; Vol6=.059; Yield6=-.004; Vol10=.031; Yield10=-.002 }
    Financial     = @{ First=.090; Vol2=.071; Yield2=.014; Vol6=.048; Yield6=.013; Vol10=.032; Yield10=.006 }
    Cloud         = @{ First=.260; Vol2=.240; Yield2=-.062; Vol6=.170; Yield6=-.045; Vol10=.071; Yield10=-.017 }
    AI            = @{ First=.660; Vol2=.470; Yield2=-.145; Vol6=.310; Yield6=-.110; Vol10=.135; Yield10=-.065 }
    Merchant      = @{ First=.185; Vol2=.225; Yield2=-.025; Vol6=.147; Yield6=-.015; Vol10=.058; Yield10=-.009 }
    Other         = @{ First=.035; Vol2=.043; Yield2=.004; Vol6=.041; Yield6=.003; Vol10=.029; Yield10=.002 }
}

# Each vector is the revenue level relative to the unshocked common business in
# P1/P3/P5/P10/P14/P20. The P2 cyclical shock overlays these structural changes.
# Missing fields have unit multipliers. G and D lose control at the start of P3.
$cases = [ordered]@{
    A=@{Name='Core Platforms Compound'; P=.40; Years=10; Size5=175; Size10=240; Moat=$true}
    B=@{Name='Enterprise AI Scales'; P=.20; Years=20; Size5=210; Size10=310; Moat=$true
        Ads=@(1.015,1.045,1.11,1.17,1.21,1.23); Cloud=@(1.08,1.25,1.54,1.93,2.53,2.83)
        AI=@(1.30,1.67,2.18,2.75,3.50,3.85); Merchant=@(1.08,1.21,1.47,1.75,2.00,2.15)
        Financial=@(1,1.02,1.04,1.09,1.11,1.13); Social=@(1,1.013,1.04,1.09,1.10,1.11)}
    C=@{Name='Rival Agents Intercept'; P=.10; Years=10; Size5=150; Size10=187; Moat=$false
        Ads=@(.98,.84,.72,.61,.61,.61); Merchant=@(.975,.83,.68,.60,.60,.60)
        Payments=@(.997,.93,.85,.84,.84,.84); AI=@(.89,.76,.68,.65,.65,.65); Social=@(1,.98,.95,.93,.93,.93)}
    D=@{Name='External Market Separation'; P=.08; Years=10; Size5=150; Size10=195; Moat=$true
        International=@(1,.45,.50,.53,.53,.53); Cloud=@(.98,.81,.76,.74,.74,.74)
        AI=@(.92,.72,.67,.64,.64,.64); Domestic=@(1,.94,.94,.94,.94,.94); Other=@(1,.86,.88,.89,.89,.89)}
    E=@{Name='Platform Access Mandated'; P=.07; Years=10; Size5=145; Size10=175; Moat=$false
        Ads=@(1,.82,.76,.67,.67,.67); Payments=@(1,.82,.73,.68,.68,.68); Merchant=@(1,.67,.55,.49,.49,.49)
        Financial=@(1,.93,.87,.83,.83,.83); Social=@(1,.96,.94,.92,.92,.92)}
    F=@{Name='Game Spending Curbed'; P=.07; Years=10; Size5=158; Size10=210; Moat=$true
        Domestic=@(1,.72,.70,.68,.68,.68); International=@(1,1.03,1.06,1.11,1.11,1.11)
        Social=@(1,.91,.89,.89,.89,.89); Ads=@(1,.95,.93,.92,.92,.92)}
    G=@{Name='Contractual Control Breaks'; P=.02; Years=10; Size5=35; Size10=53; Moat=$false
        Domestic=@(1,.085,.09,.094,.094,.094); International=@(1,.88,.96,1.00,1.00,1.00)
        Social=@(1,.15,.17,.21,.21,.21); Ads=@(1,.064,.076,.090,.090,.090)
        Payments=@(1,.082,.10,.13,.13,.13); Financial=@(1,.15,.17,.21,.21,.21)
        Cloud=@(1,.25,.31,.36,.36,.36); AI=@(1,.21,.27,.31,.31,.31)
        Merchant=@(1,.10,.15,.18,.18,.18); Other=@(1,.44,.49,.52,.52,.52)}
    H=@{Name='Parent Debt Restructuring'; P=.01; Years=0}
    I=@{Name='Game Communities Migrate'; P=.05; Years=10; Size5=155; Size10=203; Moat=$true
        Domestic=@(.99,.85,.72,.67,.67,.67); International=@(.99,.78,.67,.62,.62,.62)
        Social=@(1,.89,.86,.82,.82,.82); Ads=@(1,.96,.94,.93,.93,.93)
        AI=@(1,.98,.95,.95,.95,.95)}
}
$caseKnots = @(1,3,5,10,14,20)

# Cash direct product costs, exclusive of separately modeled D&A and SBC.
# Rates interpolate P1 to the mature rate. A unit cost decline reflects growing
# native volumes, a larger internal title mix, or infrastructure utilization.
$directStart = @{Domestic=.282; International=.335; Social=.382; Ads=.353; Payments=.477; Financial=.288; Cloud=.544; AI=.726; Merchant=.363; Other=.883}
$directMature = @{Domestic=.266; International=.332; Social=.373; Ads=.327; Payments=.463; Financial=.283; Cloud=.507; AI=.561; Merchant=.346; Other=.871}
$costPressure = @{
    A=@{}; B=@{Cloud=-.028;AI=-.075;Ads=-.012;Merchant=-.015}
    C=@{Ads=.062;Merchant=.071;AI=.035;Payments=.021}
    D=@{International=.077;Cloud=.047;AI=.022}
    E=@{Ads=.068;Merchant=.077;Payments=.047;Financial=.018}
    F=@{Domestic=.054;International=.013;Social=.017}
    G=@{Domestic=.056;Ads=.105;Payments=.065;Cloud=.060;Other=.055}
    I=@{Domestic=.045;International=.053;Social=.030}
}
# R&D excludes D&A and SBC. Marketing, administration and SBC are separate ledger lines.
# Arrays: cash R&D start/end, sales expense start/end, administration start/end, SBC start/end.
$central = @{
    A=@(.090,.077,.048,.045,.045,.039,.033,.031)
    B=@(.101,.088,.050,.046,.047,.041,.035,.032)
    C=@(.093,.076,.053,.047,.044,.041,.033,.030)
    D=@(.092,.078,.049,.046,.046,.044,.033,.031)
    E=@(.090,.078,.050,.046,.047,.043,.033,.031)
    F=@(.090,.077,.048,.046,.045,.041,.033,.031)
    G=@(.091,.081,.049,.050,.047,.068,.033,.034)
    I=@(.092,.081,.050,.048,.046,.043,.033,.032)
}

# Per-dollar tangible capex requirements before additional central capacity and
# lease additions. Cash content purchases are accounted for separately.
$capitalRate = @{Domestic=.042; International=.054; Social=.064; Ads=.121; Payments=.031; Financial=.026; Cloud=.53; AI=.70; Merchant=.061; Other=.048}
$capitalNeedByScenario = @{
    A=@(1.0,14.0,.017); B=@(1.12,18.3,.021); C=@(.93,13.0,.015); D=@(.94,13.2,.016)
    E=@(.96,13.2,.016); F=@(.95,13.2,.016); G=@(.87,13.0,.018); I=@(.95,13.2,.016)
}
$cashContentRate = .030
$newLeaseCapexRate = .014
$fixedDaRate = .184
$contentDaRate = .56
$otherIntangibleDaRate = .034
$taxCreditPerYear = .10
$taxCreditYears = 4
# Opening-debt yields reflect the RMB-weighted existing coupon/wire hedge costs and refinance mix.
# Tax arrays are pre-credit modeled total effective rates. NCI rates use after-tax consolidated earnings.
$finance = @{
    A=@(.028,.034,.182,.197,.027); B=@(.030,.035,.180,.192,.030); C=@(.029,.035,.186,.202,.027)
    D=@(.031,.039,.190,.210,.024); E=@(.029,.035,.189,.205,.026); F=@(.029,.036,.187,.205,.027)
    G=@(.030,.047,.188,.229,.045); I=@(.029,.035,.187,.202,.026)
}

# Net WC levels. Revenue ratios apply to AR, inventory and other current assets
# and to trade, deferred and other current liabilities. The base trajectory
# partially reverses the September AP and settlement buildup. Compute remains
# an explicit stock with its own schedule. Long operating residual is separate.
$wcTargets = @{
    A=@(.083,.139,.153,-.244); B=@(.084,.135,.145,-.208); C=@(.078,.136,.135,-.220)
    D=@(.076,.133,.132,-.232); E=@(.079,.136,.137,-.222); F=@(.078,.135,.134,-.222)
    G=@(.071,.127,.127,-.167); I=@(.078,.135,.134,-.226)
}
$advanceRate = @{A=.059;B=.103;C=.044;D=.062;E=.052;F=.052;G=.045;I=.055}

# One-time structure assumptions. Remove net operating book assets without
# calling deconsolidation a cash working-capital release. D receives sale proceeds.
# In G reserve $55bn of proceeds from accessible assets to repay debt on loss of control.
$deals = @{
    D=@{Year=3; FixedRetain=.86; ContentRetain=.82; OtherRetain=.87; WorkingRetain=.87; NciRetain=.88; Proceeds=10.5; AssetHaircut=9.0; DebtPaydown=0.0}
    G=@{Year=3; FixedRetain=.33; ContentRetain=.29; OtherRetain=.30; WorkingRetain=.31; NciRetain=.36; Proceeds=0.0; AssetHaircut=37.0; DebtPaydown=55.0}
}

# Stressed distributable recoveries to the parent common pool in H, USD bn.
# Operating-asset realization is net of local operating liabilities and already
# allows for leased fleet return, unenforceable IP/control and minority stakes.
$liquidation = @{
    Period=2; CashPool=14; ListedProceeds=37; UnlistedProceeds=16; CoreProceeds=19
    LocalAndPriority=6; ProcessCost=5; ExtraClaims=10
}
