# Source values and explicit model judgments. Dollar amounts are USD millions.
$valuationDate = [datetime]'2026-12-19'
$asOfBalance = [datetime]'2026-10-31'
$fy26End = [datetime]'2027-01-30'
$fy27Q3End = [datetime]'2027-10-30'
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$g = 0.025
$shares = 198.824759
$actualShareCount = 197.824759
$probabilities = [ordered]@{ A=.40; B=.20; C=.25; D=.10; E=.05 }
$names = @{ A='Core Fleet Repair'; B='Partner Distribution Breakout'; C='Customer Migration'; D='Supplier Network Fracture'; E='Distressed Recapitalization' }
$researchSize = @{ A=@(7700,9300); B=@(9200,13200); C=@(5800,6200); D=@(6600,7600) }

# FY2025 10-K, Q3 FY2026 10-Q and November 19 FY2026 guidance.
$fy25Revenue = 7291
$fy25Q4 = @(2053,580,91)
$fy26Ytd = @(3363,827,279)
$q4SalesGrowth = -.0375
$q4StoreSalesGrowth = -.057
$q4DirectGrowth = -.018
$q4CfoFractionBeforeValuation = .60
$q4SalesFractionsBeforeValuation = @(.63,.67,.62)
$q4EbitFractionBeforeValuation = .66
$q4GrossMargin = .424
$q4SgaRate = .25
$q4Tax = .257
$fy26CfoLessCapex = 600
$ytdCfo = 251
$ytdCapex = 155
$fy26Capex = 215
$fy26YtdDA = 177
$fy26Q4DA = 61
$q4Sbc = 7
$q4ExpenseRatios = @(0.420,0.156,0.140,0.035,0.075)
$assetSalesAfterOctober = 0
$assumedRepurchaseAfterOctober = 0
$financeLeasePrincipalBeforeValuation = 2
$q4DividendPerShare = .20
$fy26StoreAverageSqFt = 5.545
$fy26CombinedInternational = 340.0
$fy27Q4ChannelShares = @(.373,.405,.300)
$fy27Q4ExpenseMultipliers = @(1.045,.895,.845,.87,.885)

# Oct. 31, 2026 balance sheet. Finance lease assignment is an estimate.
$book = @{ Cash=318.0; AR=177.0; Inv=1281.0; OtherCurrent=139.0; PPandE=1103.0; Goodwill=628.0; TradeName=165.0
    DTA=108.0; OtherAssets=93.0; AP=916.0; Accruals=601.0; TaxPayable=0.0; DTL=118.0; OtherLiabilities=84.0
    Notes=3367.0; NotesFace=3382.0; ROU=996.0; OperatingLeases=1112.0; ForeignCash=141.0; EastonSale=81.0; EastonOther=35.0
    FinanceLeaseCurrent=10.0; FinanceLeaseLong=14.0; Noncontrolling=2.0 }
$noteFaces = @(444,232,844,284,802,575,201)
$noteRates = @(.0525,.075,.06625,.0695,.06875,.0675,.076)
$financeLeaseRate = .07
$minDomesticCash = 150
$minForeignOperatingCash = 70
$cashReserveGrowth = .02
$eastonSaleRealization = .90
$eastonOtherRealization = .50
$guaranteePV = 5
$noncontrollingAnnual = .4
$openingTaxShields = @(3,3,3,0,0,0,0,0,0,0)
$federalRate = .21
$interestLimit = .30
$usEarningsShare = .90
$lossUseLimit = .80
$operatingTax = .257
$intlTax = .261
$financingFeePerYear = 2.0

# Cost model: fixed cost rolls with footprint/wages, variable rates with sales.
$buyFixedPerSqFt = 106.0
$buyVariableRate = .053
$buyDirectRate = .068
$buyDepShare = .75
$sellFixedPerSqFt = 83.0
$sellDirectRate = .090
$sellPartnerRate = .035
$gaFixed = 330.0
$gaVariableRate = .022
$sbcRate = .0034
$wageGrowth = .021
$oaCurrentRate = .018
$intlRoyaltyShare = .18
$intlProductCost = .78
$royaltyServiceCost = .04
$wholesaleCogsRate = .70
$newBorrowingMax = 741.0
$fixedChargeCashReserve = 75.0
$inventoryAdvanceEstimate = .55
$receivableAdvanceEstimate = .80
# Capital allocations use documented footprint, runway and historical technology spend.
$storeMaintenancePerSqFt = 22.0
$storeIncrementalSpaceCost = 315.0
$digitalCapexToDirect = .025
# November 1, 2025 balance sheet for seasonal like-for-like ROIC.
$priorQ3 = @{AR=169.0; Inv=1251.0; OtherCurrent=144.0; AP=781.0; Accrual=558.0; TaxPayable=21.0; PPE=1142.0
    DTA=132.0; Other=74.0; EastonOther=38.0; DTL=23.0; LTliab=218.0 }
$ttmUnderlyingEBIT = 986.0

# Dec. 2030 event. A selected package includes operating inventory and brand rights.
$distress = @{ Period=4; PeakEBIT=.125; PeakDA=.034; PreEventRevenue=@(7000,6900,6285); PreEventEBITMargin=@(.125,.110,.016); Revenue=5400.0; EBITDA=390.0; EVmultiple=4.5; Cash=125.0; Easton=75.0
    Revolver=325.0; CashLeakage=150.0; DIPandAdmin=220.0; ExcessLeaseClaims=135.0
    NoteClaims=2900.0; FinanceLeaseClaims=12.0; OtherPriority=25.0 }

# P1-P10 assumptions. Space in million average selling square feet, growth in decimals.
# International revenue is doors x recognized dollars per door (millions).
# Ulta is modeled separately from other domestic wholesale. Sales rates reflect realized prices.
$cases = [ordered]@{
 A=@{
  R=.145; Space=@(5.58,5.64,5.61,5.61,5.71,5.82,5.94,6.05,6.13,6.20)
  Traffic=@(.002,.018,-.071,.010,.039,.022,.017,.014,.010,.010)
  Basket=@(.007,.013,-.018,.016,.017,.012,.011,.010,.009,.008)
  Orders=@(.006,.033,-.075,.065,.048,.031,.028,.025,.019,.014)
  DirectTicket=@(.005,.008,-.012,.010,.010,.010,.010,.010,.009,.009)
  IntDoors=@(646,697,727,770,815,858,905,950,990,1025); DoorNet=@(.56,.56,.53,.55,.57,.58,.59,.60,.61,.62)
  UltaDoors=@(665,730,755,790,825,860,890,915,940,965); UltaNet=@(.074,.078,.078,.082,.085,.091,.097,.101,.104,.108)
  Amazon=@(44,53,55,65,73,80,86,92,96,100)
  RetailCogs=@(.412,.397,.448,.420,.400,.389,.382,.382,.385,.388)
  StoreSell=@(.112,.111,.131,.121,.114,.111,.110,.110,.110,.111)
  Marketing=@(.050,.047,.058,.053,.049,.047,.046,.046,.046,.046)
  Central=@(1,1,.995,.98,.965,.950,.945,.940,.945,.950); Transition=@(27,13,14,8,0,0,0,0,0,0)
  Capex=@(.034,.036,.027,.033,.039,.043,.046,.048,.048,.049); DA=@(.034,.033,.034,.034,.033,.032,.031,.030,.030,.030)
  AR=@(.026,.027,.028,.027,.027,.027,.027,.027,.027,.027); Inv=@(.128,.128,.157,.142,.130,.125,.123,.121,.121,.121)
  AP=@(.750,.750,.700,.730,.745,.755,.755,.755,.755,.755); Accrued=@(.076,.076,.071,.074,.076,.077,.077,.077,.077,.077)
  Credit=@(.067,.067,.068,.071,.073,.073,.072,.072,.072,.072)
 }
 B=@{
  R=.145; Space=@(5.59,5.67,5.65,5.72,5.86,6.02,6.18,6.34,6.50,6.60)
  Traffic=@(.010,.021,-.076,.003,.058,.036,.024,.021,.016,.010)
  Basket=@(.012,.017,-.024,.017,.020,.017,.016,.015,.014,.012)
  Orders=@(.030,.064,-.105,.088,.073,.053,.047,.043,.029,.020)
  DirectTicket=@(.006,.016,-.012,.010,.016,.011,.013,.012,.011,.010)
  IntDoors=@(660,750,835,930,1030,1160,1280,1400,1500,1560); DoorNet=@(.58,.62,.60,.64,.71,.78,.85,.90,.94,.966)
  UltaDoors=@(700,820,900,1000,1140,1280,1410,1500,1550,1575); UltaNet=@(.090,.130,.140,.180,.230,.280,.320,.360,.380,.390)
  Amazon=@(60,105,140,195,250,310,385,450,500,530)
  RetailCogs=@(.408,.391,.449,.411,.389,.382,.379,.377,.377,.377)
  StoreSell=@(.111,.108,.131,.118,.107,.103,.100,.099,.099,.099)
  Marketing=@(.053,.051,.060,.054,.051,.049,.048,.048,.048,.048)
  Central=@(1.025,1.045,1.065,1.065,1.075,1.090,1.105,1.125,1.145,1.170); Transition=@(35,22,18,12,0,0,0,0,0,0)
  Capex=@(.036,.042,.034,.041,.044,.046,.047,.047,.047,.047); DA=@(.034,.033,.034,.033,.032,.031,.030,.029,.029,.029)
  AR=@(.031,.035,.039,.041,.043,.045,.046,.047,.047,.047); Inv=@(.131,.137,.164,.149,.138,.134,.131,.130,.129,.129)
  AP=@(.750,.750,.710,.735,.750,.760,.765,.765,.765,.765); Accrued=@(.076,.076,.071,.074,.076,.076,.076,.076,.076,.076)
  Credit=@(.067,.067,.068,.070,.071,.070,.070,.069,.069,.069)
 }
 C=@{
  R=0; Space=@(5.51,5.43,5.24,5.04,4.86,4.75,4.65,4.57,4.55,4.54)
  Traffic=@(-.040,-.022,-.044,-.041,.002,.010,.016,.024,.018,.018)
  Basket=@(.006,.005,-.015,.001,.007,.009,.009,.010,.010,.009)
  Orders=@(-.018,-.020,-.054,-.024,.002,.005,.010,.012,.013,.015)
  DirectTicket=@(.004,.003,-.020,.003,.008,.007,.008,.008,.008,.008)
  IntDoors=@(635,664,685,700,710,725,747,765,788,802); DoorNet=@(.55,.55,.51,.50,.50,.52,.53,.55,.56,.57)
  UltaDoors=@(650,665,675,685,695,705,715,725,730,735); UltaNet=@(.070,.071,.067,.068,.070,.073,.074,.074,.075,.075)
  Amazon=@(35,39,36,40,42,46,50,54,55,57)
  RetailCogs=@(.423,.423,.475,.451,.437,.426,.422,.421,.420,.420)
  StoreSell=@(.117,.120,.141,.124,.115,.115,.116,.117,.117,.117)
  Marketing=@(.051,.053,.060,.051,.048,.046,.045,.045,.045,.045)
  Central=@(1,.99,1,.94,.87,.81,.775,.760,.750,.745); Transition=@(27,28,36,32,21,12,4,0,0,0)
  Capex=@(.031,.026,.021,.024,.030,.035,.040,.044,.046,.046); DA=@(.035,.035,.037,.037,.035,.033,.032,.030,.030,.030)
  AR=@(.027,.028,.030,.028,.027,.026,.026,.026,.026,.026); Inv=@(.132,.139,.171,.153,.132,.122,.119,.118,.118,.118)
  AP=@(.730,.720,.665,.690,.725,.747,.750,.750,.750,.750); Accrued=@(.074,.073,.069,.072,.074,.075,.076,.076,.076,.076)
  Credit=@(.067,.067,.069,.076,.083,.083,.081,.080,.080,.080)
 }
 D=@{
  R=0; Space=@(5.57,5.58,5.52,5.46,5.44,5.45,5.47,5.51,5.56,5.61)
  Traffic=@(-.016,-.005,-.060,-.015,.020,.024,.023,.017,.014,.013)
  Basket=@(.006,.006,-.019,.003,.013,.011,.010,.008,.008,.008)
  Orders=@(-.005,.010,-.070,.035,.042,.033,.028,.022,.020,.016)
  DirectTicket=@(.003,.006,-.019,.005,.009,.008,.008,.007,.007,.007)
  IntDoors=@(638,675,697,720,755,789,820,848,878,900); DoorNet=@(.55,.55,.50,.52,.54,.55,.56,.57,.58,.585)
  UltaDoors=@(655,690,705,720,745,770,795,820,840,860); UltaNet=@(.073,.077,.074,.077,.080,.084,.088,.092,.093,.095)
  Amazon=@(38,45,43,48,54,61,67,73,77,81)
  RetailCogs=@(.421,.420,.471,.459,.444,.433,.423,.420,.419,.419)
  StoreSell=@(.116,.116,.135,.125,.120,.116,.114,.114,.114,.114)
  Marketing=@(.049,.050,.057,.052,.049,.047,.046,.046,.046,.046)
  Central=@(1.005,1.015,1.015,1,.98,.96,.945,.940,.940,.940); Transition=@(32,37,52,40,30,17,6,0,0,0)
  Capex=@(.034,.036,.038,.035,.035,.038,.042,.046,.048,.049); DA=@(.035,.034,.035,.035,.034,.033,.032,.031,.031,.031)
  AR=@(.028,.029,.030,.029,.029,.029,.029,.029,.029,.029); Inv=@(.141,.152,.183,.175,.159,.151,.143,.139,.137,.137)
  AP=@(.725,.710,.670,.690,.710,.725,.735,.740,.740,.740); Accrued=@(.074,.073,.069,.072,.074,.075,.075,.075,.075,.075)
  Credit=@(.067,.067,.069,.075,.080,.080,.078,.077,.077,.077)
 }
}
