# Sourced data and forecast judgments for 03-model-dcf.ps1. USD millions.
$treasury = .0493d
$erp = .0441d
$valuationDate = [datetime]'2026-11-30'
$shares = 50.696914d
$shock = .01d
$monthsInQuarter = 3d
$pastQuarterMonths = 2d
$oldRevenue = 38523d
$oldEquitySBC = 1d
$historicalCashTaxes = 651d,1052d,1013d
$debtCouponStub = .060d
$fixedMinCash = 2500d
$variableMinCash = 1500d
$restrictedSpeInsideAvailable = 226d
$ordinaryPermanentNet = 2d
$operatingLeaseNet = -32d
$knowledgeBenefitYear = 54d
$knowledgeMonths = 12d,12d,12d,1d,0d,0d,0d,0d,0d,0d
$continuousCapacityYears = 4d
$defaultResolutionYear = 2
$defaultCosts = 750d

# September 2026 balance sheet and non-GAAP liquidity reconciliation.
$sept = @{
    Cash=4162d; RestrictedCash=14559d; NearInvestments=3213d; LongInvestments=1456d
    UsableCash=4010d; UsableNear=2740d; UsableLong=1376d
    AR=439d; Inventory=1028d; OtherCurrentAsset=1204d; OtherAsset=438d
    CardAR=9200d; LoanAsset=13040d; PPE=2998d; Intangible=11d; Goodwill=172d
    LeaseAsset=2932d; TaxAsset=2402d; AP=6231d; Wages=1034d; TaxPayable=1221d
    OtherCurrentLiab=564d; OtherLiab=436d; CustomerFunds=17400d; CardPayable=5629d
    FinancialDebt=13190d; Securitization=4164d; FinancialBillsAndCertificates=3119d
    LeaseLiab=2964d; TaxLiab=385d; Equity=8200d; GAAPAssets=57254d; GAAPLiabs=49054d
}
# Segments Brazil, Mexico, Argentina, Other. Channels Commerce, Payments/services/devices, Credit.
$fy25 = [decimal[]](9184,2859,3158, 4185,920,1370, 2034,2613,1315, 891,349,15)
$nine25 = [decimal[]](6412,2019,2133, 2819,615,945, 1489,1941,920, 596,236,9)
$nine26 = [decimal[]](9815,2688,3802, 4098,1059,1585, 1908,2159,1288, 950,377,35)
$third26 = [decimal[]](3659,961,1381, 1453,390,586, 678,702,438, 351,136,15)
# Q4 revenue year-on-year estimates by segment and revenue channel.
$q426Growth = [decimal[]](.46,.37,.66, .35,.47,.54, .29,.20,.36, .55,.53,1.20)
# Gross profit / revenue, Sales / revenue, Tech / revenue, G&A / revenue,
# credit provision / credit revenue, other provision / total revenue.
$q426PnL = [decimal[]](.414,.118,.067,.035,.56,.0024)
$q426Capex = 600d
$q426DA = 335d
$q426TaxRate = .315d
$q426FXRate = .004d
# Period-one per-unit/realization assumptions are given with the phases below.
# Y4/Y7/Y10 base activity by channel uses these geography tilts in each channel.
$geographyTilts = [decimal[]](0,.012,-.018,.035)
$tiltFade = [decimal[]](1,.65,.35)
$phaseYears = [int[]](1,4,7,10)
$fxRates = [decimal[]](.0035,.003,.0027,.0025)
# Earlier calculated operating ROIC uses comparable debt and available cash definitions.
# Period, net revenue, EBIT, pretax, tax, book common equity, gross financial debt,
# collateralized debt, financial bills and certificates, and available assets.
$history = @(
    ,([decimal[]](2023,15107,2207,1553,569,3071,4495,1475,976,3668))
    ,([decimal[]](2024,20777,2631,2432,521,4351,5715,1842,1348,4603))
    ,([decimal[]](2025,28893,3201,2842,845,6748,9193,2852,2282,6710))
)
# Recoveries in E: cash, financial investments, card receivables, net loans,
# ordinary receivables, inventory, PPE, all other assets. Asset/tax/ROU residuals have zero.
$recovery = [decimal[]](1,.95,.85,.70,.80,.60,.50,.35)
# All scenario inputs are judgments. Phase arrays correspond to Y1/Y4/Y7/Y10.
# Intensity phase column order: capex/revenue, D&A/revenue, ordinary WC/revenue,
# settlement net assets/noncredit fintech revenue, loan assets/credit revenue,
# operating funding/net loan assets, incremental bank liquidity/net loan assets.
$scenarios = [ordered]@{
 A = @{
    Name='Integrated Scale'; Probability=.55d; TerminalGrowth=.0325d; MarginalReturn=.13d
    OneGrowth=[decimal[]](.30,.28,.40, .27,.35,.40, .23,.22,.34, .37,.36,.53)
    LaterGrowth=@([decimal[]](.16,.18,.19),[decimal[]](.083,.097,.105),[decimal[]](.037,.042,.044))
    Unit=@([decimal[]](.01,.005,-.015),[decimal[]](.012,.007,-.005),[decimal[]](.007,.005,0),[decimal[]](.004,.003,0))
    Profit=@([decimal[]](.422,.115,.069,.0335,.545,.0025),[decimal[]](.437,.108,.065,.031,.53,.0022),[decimal[]](.445,.102,.062,.029,.523,.0021),[decimal[]](.448,.100,.061,.028,.522,.002))
    Intensity=@([decimal[]](.041,.029,-.145,.18,1.60,.56,0),[decimal[]](.038,.030,-.130,.17,1.59,.57,0),[decimal[]](.035,.030,-.120,.16,1.57,.57,0),[decimal[]](.032,.029,-.115,.15,1.55,.57,0))
    Tax=[decimal[]](.325,.310,.300,.295); Coupon=[decimal[]](.060,.060,.058,.058)
 }
 B = @{
    Name='Credit Retrenchment'; Probability=.15d; TerminalGrowth=.030d; MarginalReturn=.12d
    OneGrowth=[decimal[]](.30,.265,.18, .27,.33,.21, .23,.20,.17, .37,.34,.31)
    LaterGrowth=@([decimal[]](.15,.15,-.055),[decimal[]](.076,.082,.02),[decimal[]](.036,.039,.034))
    Unit=@([decimal[]](.01,.001,-.035),[decimal[]](.008,.002,-.02),[decimal[]](.006,.002,0),[decimal[]](.004,.002,0))
    Profit=@([decimal[]](.416,.114,.069,.034,.61,.0026),[decimal[]](.397,.112,.066,.034,.69,.0025),[decimal[]](.395,.108,.064,.032,.66,.0023),[decimal[]](.398,.105,.062,.031,.64,.0022))
    Intensity=@([decimal[]](.041,.029,-.145,.185,1.54,.54,0),[decimal[]](.038,.030,-.129,.18,1.40,.50,0),[decimal[]](.032,.029,-.118,.17,1.32,.50,0),[decimal[]](.030,.028,-.110,.16,1.30,.50,0))
    Tax=[decimal[]](.325,.315,.305,.300); Coupon=[decimal[]](.063,.068,.066,.064)
 }
 C = @{
    Name='Marketplace Erosion'; Probability=.15d; TerminalGrowth=.025d; MarginalReturn=$null
    OneGrowth=[decimal[]](.24,.25,.33, .23,.31,.35, .18,.18,.28, .33,.33,.48)
    LaterGrowth=@([decimal[]](.077,.105,.12),[decimal[]](.035,.057,.063),[decimal[]](.025,.032,.035))
    Unit=@([decimal[]](-.022,-.010,-.02),[decimal[]](-.023,-.018,-.015),[decimal[]](-.012,-.012,-.01),[decimal[]](-.005,-.007,0))
    Profit=@([decimal[]](.409,.121,.070,.035,.55,.0026),[decimal[]](.396,.126,.067,.035,.545,.0025),[decimal[]](.394,.121,.065,.033,.54,.0025),[decimal[]](.398,.117,.062,.032,.535,.0024))
    Intensity=@([decimal[]](.043,.029,-.137,.205,1.54,.55,0),[decimal[]](.043,.032,-.116,.22,1.49,.53,0),[decimal[]](.034,.031,-.098,.215,1.46,.53,0),[decimal[]](.031,.029,-.090,.21,1.45,.53,0))
    Tax=[decimal[]](.330,.315,.305,.300); Coupon=[decimal[]](.064,.071,.069,.067)
 }
 D = @{
    Name='Primary Banking'; Probability=.10d; TerminalGrowth=.0375d; MarginalReturn=.14d
    OneGrowth=[decimal[]](.30,.28,.40, .27,.35,.40, .23,.22,.34, .37,.36,.53)
    LaterGrowth=@([decimal[]](.17,.23,.25),[decimal[]](.095,.14,.158),[decimal[]](.043,.052,.054))
    Unit=@([decimal[]](.01,.005,-.015),[decimal[]](.014,.012,-.012),[decimal[]](.008,.012,-.005),[decimal[]](.005,.008,0))
    Profit=@([decimal[]](.422,.115,.069,.0335,.545,.0025),[decimal[]](.449,.107,.067,.035,.524,.0022),[decimal[]](.461,.098,.064,.033,.516,.0021),[decimal[]](.464,.096,.063,.032,.515,.002))
    Intensity=@([decimal[]](.043,.030,-.144,.18,1.62,.56,0),[decimal[]](.044,.032,-.129,.18,1.65,.60,.025),[decimal[]](.039,.033,-.117,.17,1.61,.64,.04),[decimal[]](.035,.031,-.110,.165,1.58,.66,.04))
    Tax=[decimal[]](.325,.320,.310,.305); Coupon=[decimal[]](.060,.060,.058,.058)
 }
}
$defaultProbability = .05d



