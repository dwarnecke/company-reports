# Inputs for 02-model-dcf.ps1. Values in USD billions unless marked otherwise.
$treasury = [decimal]0.0508
$treasuryDate = '2026-12-03'
$premium = [decimal]0.0462
$valuationDate = [datetime]'2026-12-04'
$shares = [decimal]0.3897
$incomeTax = [decimal]0.22
$longGrowth = [decimal]0.035
$moatReturn = [decimal]0.15
$operatingCash = [decimal]1.35
$trappedCash = [decimal]0
$phasePeriods = @(1,3,5,8,10)

# Adobe Q3 FY26 10-Q: balance sheet, Notes 2, 5, 6, 7, 8, 14.
$balance = @{
    Cash=5.639; AR=2.081; Prepaid=1.438; OtherAssets=1.746; Plant=1.870
    Intangibles=.956; Goodwill=14.037; LeaseAssets=.286; TaxAsset=1.928
    Payables=.529; Accrued=2.516; DefRevenue=7.204; TaxLiabilities=.630
    LeaseLiabilities=.399; OtherLiabilities=.576; DebtBook=6.363; DebtPar=6.4; Equity=11.764
    Commissions=.815; CurrentCommEstimate=.295; CurrentSwapAsset=.003
    OtherSwapAsset=.008; CurrentSwapLiability=.020; OtherSwapLiability=.005
}
$bridge = @{
    Q4RevenueLow=6.80; Q4RevenueHigh=6.85; YTDRevenue=19.776
    Q4EPSLow=4.65; Q4EPSHigh=4.70; Q4WeightedShares=.389
    Q4CFO=3.05; Q4DA=.20; Q4SBC=.50; Q4Capex=.065; Q4PPEDep=.060
    Q4CapitalizedIP=.020; Q4CommissionAdd=.085; Q4CommissionAmort=.070
    Q4AcquiredAmort=.067; Topaz=.340; TopazIdentifiableIP=.135
    Q4NetRepurchases=1.75
    WeekCFO=.200; WeekCapex=.005; WeekReinvestment=.004; WeekRepurchase=.035
    WeekWCRelease=.025; WeekPPEDep=.005
    Creative=13.25; Documents=6.90; Experience=6.21; Legacy=.241
    CreativeUnits=24; DocumentUnits=55; CXLogoEquivalents=14
}
$researchSize = @{ A=@(44.15,71.4); B=@(34.85,44.06); C=@(23.45,22.45); D=@(30.15,33.74); E=@(20.65,14.42) }

# Net annual paid-unit / price changes (percent). CX workload and price separately.
# Cost, capital and deferral anchors are percentages of applicable revenue,
# interpolated at years 1, 3, 5, 8 and 10. Purchased IP includes bolt-ons.
$outcomes = [ordered]@{
 A=@{
  Name='Production Platform'; Prob=.20; Moat=$true
  CreativeSeats=@(7,7,7,6,6,6,6,5,4,3.5); CreativeYield=@(3,4,4,4,3,3,3,2,2,1.1)
  DocumentSeats=@(10,9,8,8,7,7,7,6,5,3.5); DocumentYield=@(3,3,4,4,4,4,4,3,2,1)
  CXLogos=@(6,6,6,6,6,5,5,4,3,3); CXUsage=@(5,5,5,4,4,4,4,3.5,2,1)
  CXYield=@(2.9,2.9,2.9,2.9,2.9,2.9,1.9,2.4,1.96,.99)
  CreativeDelivery=@(8.3,10.2,10,8.8,8); DocDelivery=@(7,8,8.5,7.4,7)
  CXDelivery=@(26,26,24,22,21); RD=@(19,19.5,18,16.5,15.8)
  Sales=@(26,25.5,24,22.8,22.4); GA=@(6.7,6.8,6,5.5,5.3)
  Capex=@(1.15,1.40,1.45,1.35,1.30); IP=@(.70,1.15,1.55,2.15,2.55)
  Deferral=@(28,28.5,29,29,29); Rate=@(4.6,5.0,5.15,5.15,5.15)
 }
 B=@{
  Name='Professional Toolkit'; Prob=.45; Moat=$true
  CreativeSeats=@(6,5,4,3,3,3,3,2.8,2.7,2.7); CreativeYield=@(3,2.5,2,2,2,1.5,1.5,1.5,1.5,1.3)
  DocumentSeats=@(8,7,5,5,4,4,4,3,3,3); DocumentYield=@(3,2,2,1.5,1.5,1.5,1.5,1.5,1.2,1)
  CXLogos=@(5,4,4,3,3,3,3,2.5,2.5,2.5); CXUsage=@(2.5,2,2,2,2,2,1,1,1,.75)
  CXYield=@(1.46,.98,.98,.98,.98,.98,.99,.99,.99,.744)
  CreativeDelivery=@(8,9.5,9,8.3,8); DocDelivery=@(7,8.2,8,7.6,7.2)
  CXDelivery=@(27,28,27,25.5,25); RD=@(19,19.5,18.7,17.5,17.2)
  Sales=@(26,26,25,24.3,24.1); GA=@(6.7,6.8,6.5,6.2,6.1)
  Capex=@(1.00,1.1,1.1,1.05,1.05); IP=@(.55,.65,.8,1.3,1.65)
  Deferral=@(27.8,27.5,27,27,27); Rate=@(4.6,5,5.15,5.15,5.15)
 }
 C=@{
  Name='Creative Bypass'; Prob=.20; Moat=$true
  CreativeSeats=@(5,0,-6,-10,-9,-10,-8,-6,-2,2); CreativeYield=@(2,-3,-6,-6,-5,-3,-2,-1,1,1)
  DocumentSeats=@(7,4,0,-3,-4,-4,-3,-2,1,2.5); DocumentYield=@(2,0,-2,-3,-3,-2,-1,0,1,1.5)
  CXLogos=@(5,3,3,2,2,2,2,2,2,2.5); CXUsage=@(2.5,1,1,1,1,1,1,1,1,.75)
  CXYield=@(1.46,.99,.99,.99,.99,.99,.99,.99,.99,.744)
  CreativeDelivery=@(8.5,13,15,13,11); DocDelivery=@(7.2,9,10,9,8.5)
  CXDelivery=@(27,27,26,25,25); RD=@(19.2,22,23,21,19.5)
  Sales=@(26,28,28.5,27,26); GA=@(7,8,8.9,8.4,7.6)
  Capex=@(1.0,1.12,1.05,.98,1.00); IP=@(.52,.65,.85,1.05,1.2)
  Deferral=@(27.5,26,24,23,23); Rate=@(4.65,5.25,5.60,5.60,5.60)
 }
 D=@{
  Name='Marketing Displacement'; Prob=.09; Moat=$true
  CreativeSeats=@(6,5,4,3,3,2.5,2.5,2.2,2.2,2.5); CreativeYield=@(3,2,2,1.5,1.5,1.5,1.5,1.5,1.5,1.5)
  DocumentSeats=@(8,6,5,4,4,3.5,3,3,3,3); DocumentYield=@(3,2,1.5,1.5,1.5,1.5,1,1,1,1)
  CXLogos=@(3,0,-5,-7,-7,-8,-7,-6,-4,2); CXUsage=@(2,0,-3,-3,-3,-3,-3,-2,-1,1)
  CXYield=@(.98,-1,-1,-2,-2,-2,-1,-1,0,0)
  CreativeDelivery=@(8.1,9.3,9,8.3,8); DocDelivery=@(7,8.1,8,7.7,7.3)
  CXDelivery=@(28,32,36,33,31); RD=@(19,20,20.5,19,18.4)
  Sales=@(26,27,27,25.5,24.8); GA=@(6.7,7.1,7.5,7,6.7)
  Capex=@(1.00,1.08,1.05,1.02,1.05); IP=@(.50,.66,.80,1.20,1.45)
  Deferral=@(27.6,26.7,25.5,25.3,25.3); Rate=@(4.65,5.2,5.45,5.45,5.45)
 }
 E=@{
  Name='Platform Consolidation'; Prob=.05; Moat=$false
  CreativeSeats=@(4,-2,-8,-11,-12,-12,-10,-7,-2,2); CreativeYield=@(1,-4,-7,-7,-6,-5,-4,-3,0,1)
  DocumentSeats=@(6,2,-2,-5,-5,-5,-4,-2,0,2); DocumentYield=@(1,-1,-3,-3,-3,-2,-1,0,1,1.5)
  CXLogos=@(3,-2,-6,-9,-9,-10,-9,-7,-4,2); CXUsage=@(1,-1,-3,-4,-4,-4,-3,-3,-1,0)
  CXYield=@(.99,-1,-1,-2,-2,-2,-2,-1,-1,0)
  CreativeDelivery=@(9,14,18,17,15); DocDelivery=@(7.5,10,12,11,9.5)
  CXDelivery=@(29,35,41,38,34); RD=@(19.5,23.5,25.5,23,21.5)
  Sales=@(26.4,28.5,30,28.5,27.5); GA=@(7.0,8.5,10,9.5,8.5)
  Capex=@(1.02,1.10,1.02,.97,1.00); IP=@(.45,.55,.65,.95,1.2)
  Deferral=@(27,24.5,21.5,19,19); Rate=@(4.75,5.65,6.40,6.40,6.40)
 }
}
$legacyDecline = [decimal]0.09
$legacyCost = [decimal]0.34
$ppDepRatio = [decimal]0.009
$commissionSpend = [decimal]0.012
$commissionAmortization = [decimal]0.34
$boltOnAmortization = [decimal]0.18
$incomeTaxCredit = [decimal]0.035
$tradeReceivableRatio = [decimal]0.080
$prepaidRatio = [decimal]0.044
$tradePayableRatio = [decimal]0.021
$accrualRatio = [decimal]0.091
$recovery = @{
    Prob=.01; Year=5; RemainingCash=.75; ARRealization=.65; PPERealization=.45
    IP=3.20; TradeEmploymentTaxClaims=2.45; LeaseRefundAndWindDown=1.15
}

# Gross churn hypotheses used to decompose each outcome's net paid volume.
$churnAssumptions = @{
 A=@{Creative=@(8,8,7,6,6); Documents=@(10,9,8,8,7); CX=@(6,6,5,5,5)}
 B=@{Creative=@(9,10,10,9,9); Documents=@(10,10,9,9,8); CX=@(7,7,7,6,6)}
 C=@{Creative=@(11,17,22,17,11); Documents=@(11,13,16,13,9); CX=@(7,8,8,7,7)}
 D=@{Creative=@(9,10,10,9,9); Documents=@(10,11,10,9,8); CX=@(8,15,20,16,9)}
 E=@{Creative=@(12,20,25,18,12); Documents=@(12,16,19,15,10); CX=@(9,16,24,19,10)}
}
# Indicated SBC share of revenues already embedded in delivery and department budgets.
$sbcShare=@{ A=@(8,8,7.7,7.3,7); B=@(8,8,7.9,7.6,7.5); C=@(8,8.5,9.1,8.7,8.3); D=@(8,8.2,8.4,8,7.9); E=@(8,8.8,9.5,9,8.6) }
# N3: Apple Creator Studio provides a credible lower price for overlapping
# workflows. Apply the competitive yield adjustment only in B and D.
$competitivePricingShift = @{ A=0; B=-0.40; C=0; D=-0.40; E=0 }
