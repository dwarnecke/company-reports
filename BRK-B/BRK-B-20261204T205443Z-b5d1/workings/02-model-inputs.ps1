$Treasury=[decimal]'.0508'
$ERP=[decimal]'.0462'
$Shares=[decimal]'2.124519594'
$Cash=[decimal]'40.700'
$Bills=[decimal]'336.735'
$BillPayable=[decimal]'20.489'
$Fixed=[decimal]'17.082'
$Stocks=[decimal]'335.515'
$StockGain=[decimal]'227.053'
$EquityMethod=[decimal]'22.515'
$Debt=[decimal]'130.783'
$Book=[decimal]'763.628'
$PPE0=[decimal]'246.343'
$Intangibles0=[decimal]'34.254'
$Goodwill0=[decimal]'83.419'
$Loans0=[decimal]'30.880'
$Float0=[decimal]'178.500'
$Premium0=[decimal]'89.400'
$RequiredFixed0=[decimal]'247.874'
$OperatingCash=[decimal]'20.0'
$MatchedLoanFunding=[decimal]'14.0'
$OldBuybackPayable=[decimal]'.652'
$NewNotes=[decimal]'1.2'
$NewBuybacks=[decimal]'1.9'
$Prob=[ordered]@{A=[decimal]'.55';B=[decimal]'.20';C=[decimal]'.15';D=[decimal]'.07';E=[decimal]'.02';F=[decimal]'.01'}
$Size5=@{A=455;B=485;C=444;D=453;E=446}
$Size10=@{A=549;B=629;C=526;D=541;E=534}
$Q4=@{GEICO=11.55;Primary=4.62;Reinsurance=6.45;Rail=6.25;Power=6.95;Aerospace=3.04;Chemicals=1.39;Industrial=7.42;Housing=4.55;Building=3.47;Consumer=3.50;Lending=.99;Service=11.15;McLane=12.58;Pilot=13.75;Corporate=.76}
$Q4Margins=@{GEICO=.078;Primary=.030;Reinsurance=.070;Rail=.335;Power=.178;Aerospace=.227;Chemicals=.065;Industrial=.156;Housing=.145;Building=.138;Consumer=.133;Lending=.332;Service=.102;McLane=.016;Pilot=.012;Corporate=-1.0}
$Q4Capex=[decimal]'6.63'
$Q4DA=[decimal]'3.87'
# Driver units: millions x thousand USD, or an exposure index x reported-base USD bn.
# Rail surcharge separately from base tariff, pipeline yield annual USD bn per Bcf/day.
$DriverLines=@(
'GEICO|17.25|2.725|.030,.005,.030,.035,.032,.030,.025,.021,.018|.025,.020,.028,.032,.031,.029,.027,.026,.024'
'Primary|1|18.6|.026,.008,.030,.032,.030,.028,.025,.022,.020|-.010,-.023,.020,.032,.030,.028,.026,.025,.024'
'Reinsurance|1|26.3|.031,-.040,.037,.037,.036,.032,.031,.028,.026|-.018,-.032,.032,.034,.031,.030,.028,.025,.024'
'RailConsumer|5.93|1.510|.024,-.090,.083,.037,.033,.027,.025,.022,.018|.022,-.016,.023,.024,.024,.025,.025,.025,.025'
'RailIndustrial|1.44|3.490|.019,-.085,.075,.033,.025,.022,.020,.019,.017|.023,-.025,.022,.024,.024,.025,.025,.024,.024'
'RailAg|1.55|4.465|.026,-.030,.042,.028,.023,.022,.021,.019,.018|.022,-.018,.021,.022,.022,.023,.024,.024,.023'
'RailCoal|1.15|2.275|-.044,-.100,-.010,-.025,-.028,-.030,-.031,-.030,-.030|.019,-.021,.019,.021,.022,.022,.023,.023,.023'
'RailSurcharge|10.07|.205|.017,-.078,.060,.022,.019,.018,.017,.016,.015|-.055,-.180,.085,.024,.014,.015,.018,.020,.020'
'RailOther|1|.600|.021,-.045,.044,.019,.017,.017,.017,.016,.015|.020,0,.024,.024,.024,.024,.024,.023,.023'
'PowerElectric|120|.126|.031,.011,.030,.029,.027,.024,.020,.017,.015|.030,.028,.034,.031,.030,.029,.027,.025,.025'
'PowerGas|.500|7.450|.011,-.020,.013,.012,.011,.010,.009,.008,.008|.031,.005,.026,.024,.024,.024,.023,.023,.023'
'PowerPipes|8.60|.402|.025,.013,.023,.022,.020,.017,.016,.013,.012|.024,.023,.024,.024,.024,.024,.024,.023,.023'
'PowerBroker|.310|13.320|.010,-.160,.116,.055,.030,.022,.015,.014,.014|.021,-.030,.020,.024,.024,.023,.022,.022,.021'
'PowerOther|16.40|.111|.048,.012,.039,.037,.031,.028,.025,.022,.020|.024,.020,.024,.025,.025,.024,.024,.024,.024'
'Aerospace|1|13.00|.050,-.018,.046,.045,.041,.037,.031,.028,.024|.027,.012,.026,.026,.026,.025,.025,.024,.024'
'Chemicals|1|5.30|.040,-.105,.095,.044,.033,.028,.025,.021,.018|-.015,-.170,.060,.050,.030,.027,.026,.024,.024'
'Industrial|1|31|.026,-.079,.069,.036,.029,.025,.021,.019,.018|.027,-.015,.024,.029,.027,.026,.025,.024,.024'
'Housing|.063|290|.030,-.220,.150,.093,.041,.032,.028,.025,.021|.021,-.051,.029,.037,.030,.027,.026,.024,.024'
'Building|1|13.62|.022,-.112,.084,.061,.034,.025,.022,.020,.019|.025,-.017,.023,.028,.027,.026,.024,.024,.024'
'Consumer|1|14.40|.023,-.060,.057,.031,.027,.024,.022,.020,.018|.026,.007,.025,.028,.026,.025,.025,.024,.023'
'NetJets|.665|17.5|.060,-.070,.055,.042,.036,.032,.025,.022,.020|.035,.010,.031,.029,.028,.027,.026,.025,.024'
'FlightSafety|1|3.15|.045,-.025,.036,.031,.029,.026,.023,.021,.020|.030,.013,.029,.028,.027,.026,.025,.024,.024'
'Dealers|.220|52.5|.024,-.095,.074,.046,.032,.025,.021,.019,.017|.028,-.026,.023,.028,.026,.025,.024,.024,.023'
'Retail|1|19.70|.026,-.068,.056,.034,.029,.026,.023,.020,.018|.026,.005,.026,.028,.026,.025,.025,.024,.023'
'McGrocery|1|37|.009,-.017,.018,.014,.015,.014,.013,.012,.011|.026,.020,.027,.026,.025,.025,.025,.024,.024'
'McFood|1|15.15|.019,-.060,.046,.030,.023,.020,.018,.016,.015|.028,.017,.027,.027,.026,.026,.025,.024,.024'
'PilotRetail|6.15|4.120|-.004,-.050,.045,.016,.010,.006,.004,.002,0|-.084,-.155,.055,.046,.035,.029,.025,.024,.022'
'PilotWholesale|4.70|3.640|-.005,-.045,.041,.014,.009,.005,.003,.001,0|-.074,-.160,.060,.048,.035,.028,.025,.024,.022'
'PilotStore|.245|22|.020,-.037,.035,.024,.019,.016,.015,.014,.012|.030,.023,.029,.029,.028,.027,.026,.025,.025'
'Corporate|1|3|0,0,0,0,0,0,0,0,0|.025,.025,.025,.025,.025,.025,.025,.025,.025'
)
# Cash gross and overhead ratios, D&A, capex, target NWC ratio, cycle cost stress, P5 costs, terminal costs and capital ratios.
$CostLines=@(
'Aerospace|.598|.091|.084|.076|.175|.045|.590|.087|.596|.088|.082|.087'
'Chemicals|.755|.073|.089|.117|.140|.087|.648|.076|.659|.077|.080|.089'
'Industrial|.715|.096|.031|.035|.105|.037|.707|.093|.716|.097|.030|.038'
'Housing|.770|.075|.018|.021|.255|.062|.751|.080|.767|.080|.020|.026'
'Building|.696|.112|.052|.059|.150|.047|.686|.112|.697|.114|.048|.055'
'Consumer|.724|.113|.029|.034|.100|.042|.718|.115|.730|.111|.027|.034'
'Service|.694|.157|.042|.065|.057|.041|.691|.155|.699|.157|.041|.051'
'McLane|.913|.069|.0043|.007|.025|.005|.912|.070|.913|.070|.0042|.0056'
)
$HoldLoss=[decimal[]](.774,.841,.892,.794,.756,.757,.760,.764,.767,.768)
$HoldExpense=[decimal[]](.143,.150,.156,.144,.137,.135,.133,.132,.132,.132)
$FailLoss=[decimal[]](.774,.866,.914,.817,.802,.806,.810,.813,.814,.815)
$FailExpense=[decimal[]](.143,.156,.163,.163,.162,.164,.166,.166,.166,.166)
$FailUnit=[decimal[]](-.025,-.045,-.043,-.024,-.019,-.014,-.010,-.007,-.005)
$PrimaryLoss=[decimal[]](.686,.712,.736,.711,.682,.684,.687,.689,.691,.691)
$PrimaryExpense=[decimal[]](.278,.282,.284,.278,.275,.274,.274,.274,.274,.274)
$ReLoss=[decimal[]](.504,.520,.563,.527,.507,.509,.512,.515,.515,.515)
$ReLife=[decimal[]](.174,.175,.170,.169,.170,.170,.170,.170,.170,.170)
$ReExpense=[decimal[]](.262,.264,.270,.263,.257,.257,.257,.257,.257,.257)
$PowerSupply=[decimal[]](.253,.251,.259,.248,.247,.248,.249,.250,.250,.251)
$PowerCashOH=[decimal[]](.401,.401,.427,.396,.388,.386,.384,.383,.382,.382)
$PowerCapex=[decimal[]](11.20,11.75,11.35,11.50,11.65,11.30,11.20,11.05,11.00,10.85)
$PowerDA=[decimal[]](4.50,4.83,5.11,5.38,5.60,5.80,5.99,6.10,6.23,6.36)
$RailCapex=[decimal[]](3.85,3.96,3.77,4.05,4.19,4.28,4.35,4.43,4.50,4.57)
$RailDA=[decimal[]](2.84,2.93,3.00,3.10,3.20,3.31,3.40,3.49,3.58,3.67)
$DTop=[decimal[]](0,.25,.80,1.30,2.00,2.90,4.00,5.20,6.50,7.80)
$ETop=[decimal[]](0,.80,7.45,8.50,9.00,9.90,11.00,12.30,13.60,14.75)
$ClaimsA=[decimal[]](.90,.62,.36,.19,.12,.05,.02,0,0,0)
$ClaimsD=[decimal[]](1.25,2.30,3.10,2.80,2.15,1.45,.99,.66,.30,.10)
$ClaimsE=[decimal[]](1.05,2.10,0,0,0,0,0,0,0,0)
$AcquiredSales=[decimal[]](3,5,7,8,9,10,11,10,9,8)
$SmallReinvest=[decimal[]](.65,.75,.75,.80,.80,.85,.90,.95,1,1.05)
$Credits=[decimal[]](1.92,1.89,1.84,1.74,1.59,1.48,1.34,1.22,1.13,1.08)
$Delinquency=[decimal[]](.014,.017,.031,.022,.017,.016,.016,.016,.016,.016)
# Base, evidence low, evidence high, and evidence signs recorded before the targeted research.
$RangeLines=@(
'StableGrowth|.025|.020|.034|Higher long-run demand or durable prices; lower if secular volume declines'
'StableReturn|.118|.105|.137|Higher independently demonstrated incremental protected return; lower if expansion returns compress'
'RequiredEquity|90|45|150|Higher regulatory requirements, collateral and equity haircut; lower if capital is demonstrably distributable'
'RetainedCapital|.62|.28|1.12|Higher capital per incremental exposure; lower evidenced reserve-adjusted capital intensity'
'FixedYield|.0355|.030|.044|Higher sustainable available asset yields; lower reinvestment yields for matching duration and risk'
'EquityYield|.022|.014|.030|Higher underlying distributions; lower if committed equities favor non-dividend payers'
'IndustrialCost|0|-.014|.019|Higher input or wage cost versus pricing; lower persistent process yield or mix gains'
'AutoLoss|0|-.022|.027|Higher reserve-adjusted frequency and severity or falling rates; lower demonstrable loss costs or approved pricing'
'PowerSpend|1.00|.90|1.22|Higher mandated work and approved plant; lower evidenced deferrals or customer financing'
'Tax|.233|.217|.255|Higher effective state and federal cash burden; lower persistent usable credits and deductions'
'RailCost|0|-.025|.028|Higher labor, equipment or service cost versus yield; lower productivity with measured service'
'ServiceCost|0|-.017|.018|Higher aircraft costs or labor; lower measured utilization and productivity'
'Wildfire|1|.55|1.65|Higher enforceable wildfire recovery or disallowance; lower liability after appeal and offsets'
'DealPrice|1.03|.78|1.40|Higher comparable purchase price to sales for targets; lower carveout prices'
'DealMargin|.109|.075|.146|Higher surveyed target unit profit and cost integration; lower recurring target cost'
'FinanceRate|.047|.040|.057|Higher matched refinancing spreads and coupons; lower term funding rates'
'PortfolioTax|.21|.15|.25|Higher immediate taxable realization; lower evidenced deferral and applicable basis'
'FloatMultiple|1.80|1.45|2.05|Higher duration and reserve per new premium; lower shrinking tail mix and faster settlement'
'CorePrice|0|-.004|.005|Higher realized core prices across end markets; lower discounts or mix'
'StubCash|5.4|2.5|8|Higher realized stub operating cash; lower settlements, capex or working cash conversion'
)



