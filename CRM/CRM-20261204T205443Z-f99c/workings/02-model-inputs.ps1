# USD billions except share count (billions) and rates. Percentages in arrays
# below are percentage points. Assign assumptions here to rerun the model.
$Rates = @{ Treasury = [decimal]'0.0508'; ERP = [decimal]'0.0462'; Growth = [decimal]'0.030'; MoatReturn = [decimal]'0.130' }
$Opening = @{
    Cash=7.326d; Strategic=12.226d; PublicStrategic=0.023d; PrivateBasis=7.530d
    PortfolioRealization=0.78d; PortfolioTax=0.23d; ReserveRate=0.020d
    ReportedEquity=40.963d; ReportedNotes=39.295d; DebtFace=39.500d; FinanceLeases=0.560d
    AR=6.365d; Prepaid=2.327d; AP=7.221d; FinanceCurrent=0.170d; Deferred=17.040d
    OwnedAndFinancePPE=2.829d; Commission=4.873d; Goodwill=62.695d; AcquiredIntangibles=7.205d
    ROU=1.754d; OpLease=2.408d; DeferredTaxOther=3.106d; OtherLiability=3.779d
    TrailingRevenue=45.309d; Shares=0.806d; Listen=1.900d; OrdinaryStubCash=0d
    OpeningInterest=1.868d; BrazeNet=5.660d; CrestaNet=2.700d
}
$Fy27Revenue = @{ Sales=9.450d; Service=10.200d; Marketing=5.800d; Slack=2.350d; AppUsage=1.450d; DataBase=11.250d; DataUsage=3.650d; Consulting=2.173d }
$Fy27Q4 = 12.215d
$Fy27NineMonthsRevenue = 34.108d
$QuarterDays = 92d
$RemainingQuarterDays = 58d
$Period1Braze = 0.740d
$Period1Cresta = 0.090d
$Refinances = @{
    2=@(6.00d,0.228d); 3=@(4.25d,0.197625d); 5=@(11.25d,0.4752d)
    7=@(2.75d,0.143d); 10=@(4.50d,0.24975d)
}
$Periods = @(1,2,3,5,7,10)
$CostPeriods = @(1,2,3,5,7,10)
$Probabilities = [ordered]@{ A=0.55d; B=0.25d; C=0.15d; D=0.04d; E=0.01d }
$ResearchSize = @{ A=@(68d,86d); B=@(82d,130d); C=@(52d,50d); D=@(45d,48d) }
$TaxCredit = @(0.105d,0.075d,0.040d,0.025d,0.015d,0d,0d,0d,0d,0d)
$TaxRate = @(22.5d,22.5d,22.5d,23d,23d,23d,23d,23d,23d,23d)
$CommonPrices = @{
    Sales=@(2d,2d,2d,2d,2d,2d); Service=@(2d,2d,2d,2d,2d,2d); Marketing=@(1.5d,1.5d,1.5d,1.5d,1.5d,1.5d)
    Slack=@(1d,1d,1d,1d,1d,1d); DataBase=@(2d,2d,2d,2d,2d,2d); Consulting=@(2d,2d,2d,2d,2d,2d)
    AppUsage=@(-10d,-9d,-8d,-6d,-4d,-2d); DataUsage=@(-6d,-6d,-5d,-4d,-3d,-1d)
    Braze=@(0d,1.5d,1.5d,1.5d,1.5d,1.5d); Cresta=@(0d,-5d,-5d,-4d,-3d,-2d)
}
# Volumes are retained/expanded eligible effective seats or customers, utilization-adjusted
# hours for consulting, and paid units/capacity for usage. Acquired revenue begins as a stub.
$Cases = @{
 A=@{
    Moat=$true; DebtRate=5.65d
    Vol=@{ Sales=@(4d,4d,3.5d,3d,2d,1.2d); Service=@(4d,3.5d,3d,2.5d,2d,1.2d)
      Marketing=@(4d,4d,4d,3.5d,2.5d,1.6d); Slack=@(8d,7d,6d,5d,4d,2d)
      AppUsage=@(48d,37d,30d,21d,13d,6d); DataBase=@(6d,6d,5d,4d,3d,2d)
      DataUsage=@(30d,27d,23d,19d,13d,6d); Consulting=@(-2d,-1d,0d,0d,0d,0.5d)
      Braze=@(0d,24d,13d,9d,5d,2d); Cresta=@(0d,48d,29d,20d,13d,6d) }
    Cost=@{ Core=@(16.8d,16.7d,16.4d,16.0d,15.8d,15.6d); Usage=@(39d,38d,37d,35d,35d,35d)
      Services=@(115d,114d,112d,110d,109d,108d); RD=@(14.7d,14.6d,14.4d,14.0d,13.7d,13.4d)
      SM=@(33.6d,33.3d,32.6d,31.2d,30.2d,29.3d); GA=@(6.5d,6.3d,6.2d,5.9d,5.7d,5.6d)
      Reorg=@(1.2d,0.9d,0.7d,0.5d,0.4d,0.4d); SBC=@(8.4d,8.2d,8.0d,7.6d,7.2d,6.9d)
      Capex=@(1.8d,1.9d,1.9d,1.9d,1.9d,1.9d); Dev=@(2d,2.4d,2.7d,3.3d,3.6d,3.9d)
      Def=@(37.5d,37.5d,37.2d,37.0d,36.5d,36d); Comm=@(6.6d,6.5d,6.4d,6.2d,6.0d,5.9d) }
 }
 B=@{
    Moat=$true; DebtRate=5.65d
    Vol=@{ Sales=@(4.5d,6d,6d,5d,3d,1.4d); Service=@(4.5d,5d,5d,4d,2.5d,1.1d)
      Marketing=@(5d,7d,7d,6d,4d,2d); Slack=@(10d,13d,12d,11d,7d,3d)
      AppUsage=@(58d,68d,61d,43d,23d,7d); DataBase=@(7d,9d,9d,8d,5d,2.2d)
      DataUsage=@(39d,46d,41d,32d,20d,6d); Consulting=@(-1d,1d,2d,2d,1d,0.5d)
      Braze=@(0d,28d,18d,14d,8d,3d); Cresta=@(0d,65d,38d,32d,19d,7d) }
    Cost=@{ Core=@(16.8d,16.9d,16.8d,15.7d,15.4d,15.1d); Usage=@(40d,40d,38d,34d,31d,29d)
      Services=@(115d,115d,114d,110d,108d,106d); RD=@(15.0d,15.4d,15.3d,14.5d,13.8d,13.2d)
      SM=@(33.4d,32.7d,31.8d,29.4d,27.5d,26d); GA=@(6.5d,6.3d,6d,5.6d,5.2d,5d)
      Reorg=@(1.2d,0.9d,0.7d,0.5d,0.4d,0.4d); SBC=@(8.6d,8.8d,8.6d,8.0d,7.3d,6.8d)
      Capex=@(1.9d,2.1d,2.3d,2.5d,2.6d,2.5d); Dev=@(2.2d,3.2d,3.8d,4.4d,4.9d,5.1d)
      Def=@(37.5d,37d,36.4d,35.6d,35d,34d); Comm=@(6.6d,6.7d,6.6d,6.3d,6.0d,5.9d) }
 }
 C=@{
    Moat=$false; DebtRate=6.45d
    Vol=@{ Sales=@(3d,-1d,-4d,-5d,-4d,0d); Service=@(3d,-1d,-4d,-5d,-4d,0d)
      Marketing=@(3d,1d,-1d,-2d,-1d,0.5d); Slack=@(4d,0d,-3d,-5d,-4d,0d)
      AppUsage=@(34d,22d,14d,8d,5d,4d); DataBase=@(5d,4d,2d,1d,1d,1d)
      DataUsage=@(24d,18d,14d,10d,8d,4d); Consulting=@(-4d,-4d,-5d,-4d,-3d,0d)
      Braze=@(0d,19d,10d,6d,4d,1.6d); Cresta=@(0d,38d,14d,12d,8d,4d) }
    Price=@{ Sales=@(1.5d,0d,-1d,-1.5d,-1d,1d); Service=@(1.5d,0d,-1d,-1.5d,-1d,1d)
      Marketing=@(1d,0d,-1d,-1d,-0.5d,1d); Slack=@(0.5d,0d,-1d,-2d,-1d,1d) }
    Cost=@{ Core=@(16.9d,17.5d,18.5d,19.0d,18.6d,18.0d); Usage=@(40d,41d,42d,43d,42d,40d)
      Services=@(116d,117d,117d,116d,114d,112d); RD=@(14.8d,15.5d,16.4d,16.2d,15.4d,14.4d)
      SM=@(33.7d,34.6d,35.0d,34.5d,33.2d,31.5d); GA=@(6.6d,6.7d,7.0d,6.9d,6.5d,6.1d)
      Reorg=@(1.2d,1.5d,1.7d,1.2d,0.8d,0.6d); SBC=@(8.4d,8.6d,8.8d,8.2d,7.7d,7d)
      Capex=@(1.8d,1.8d,1.7d,1.7d,1.7d,1.7d); Dev=@(1.9d,2.0d,2.0d,1.9d,1.9d,2.0d)
      Def=@(37.2d,35.9d,34.4d,31d,29.5d,29d); Comm=@(6.6d,6.4d,6.0d,5.6d,5.5d,5.5d) }
 }
 D=@{
    Moat=$false; DebtRate=7.10d
    Vol=@{ Sales=@(3.5d,-20d,-9d,0d,1d,1.3d); Service=@(3.5d,-23d,-10d,-0.5d,1d,1.3d)
      Marketing=@(3d,-12d,-6d,0d,1d,1.2d); Slack=@(6d,-7d,-4d,1d,2d,1.5d)
      AppUsage=@(37d,-18d,2d,9d,7d,5d); DataBase=@(5d,-14d,-7d,-0.5d,1d,1.4d)
      DataUsage=@(25d,-14d,4d,10d,8d,5d); Consulting=@(-1d,-7d,-4d,-1d,0d,0.5d)
      Braze=@(0d,2d,4d,5d,4d,2d); Cresta=@(0d,1d,6d,9d,8d,5d) }
    Price=@{ Sales=@(1.8d,-2d,-1d,0.5d,1d,1.5d); Service=@(1.8d,-2d,-1d,0.5d,1d,1.5d)
      Marketing=@(1.2d,-1d,-1d,0.5d,1d,1.5d); Slack=@(1d,0d,0d,0.5d,1d,1d) }
    Cost=@{ Core=@(16.9d,21d,21.7d,20d,19.4d,18.6d); Usage=@(40d,45d,44d,42d,40d,39d)
      Services=@(115d,119d,120d,116d,114d,111d); RD=@(14.8d,16.5d,17d,15.8d,15d,14.5d)
      SM=@(33.7d,35.6d,35.5d,33.2d,32.4d,31.4d); GA=@(6.6d,7.8d,7.8d,6.8d,6.4d,6.2d)
      Reorg=@(1.2d,3.8d,2.8d,1.3d,0.9d,0.65d); SBC=@(8.4d,8.5d,8.6d,7.8d,7.4d,7d)
      Capex=@(1.8d,2.1d,2.1d,1.9d,1.8d,1.8d); Dev=@(2d,2.3d,2.2d,2.0d,2.1d,2.2d)
      Def=@(37.5d,31d,28.5d,29d,30d,31d); Comm=@(6.6d,6.0d,5.6d,5.5d,5.6d,5.7d) }
 }
}
# One-at-a-time test endpoints. Deltas apply only after P1 unless specified.
# Validate plausible low and high economics before the evidence review.
$Tests = [ordered]@{
  Sell=@(-2d,3d);  CoreSeats=@(-2d,2.5d); UsagePace=@(-9d,10d)
  Growth=@(2.10d,3.60d); UseCost=@(-7d,11d); Dev=@(-1.0d,1.9d)
  MoatReturn=@(10.5d,17d); Tax=@(-2d,3d); BaseCost=@(-1.1d,2.2d)
  Deferred=@(-6d,4d); Capex=@(-0.4d,0.8d); Assets=@(0.55d,0.95d)
  DebtCost=@(-0.8d,1.4d); RD=@(-1.25d,1.75d); GA=@(-0.65d,0.9d)
  OtherDemand=@(-1.5d,1.8d); Commission=@(-0.8d,0.8d); DealCash=@(7.7d,9.4d)
  PhysicalDA=@(-0.025d,0.060d); StubCash=@(-0.8d,1.0d)
  CorePrice=@(-1.5d,1.4d); UsagePrice=@(-6d,6d)
}
# Evidence-review adjustments are recorded here. Original setting for all deltas = zero.
$Revisions = @{ UseCostB=3d }


