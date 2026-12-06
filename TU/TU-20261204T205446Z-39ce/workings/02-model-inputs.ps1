# All currency inputs are USD billions unless a source input explicitly uses CAD.
$fx = [decimal]1.0801 / [decimal]1.5412
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$valuationDate = [datetime]'2026-12-04'
$shares = [decimal]1.615
$probabilities = [ordered]@{ A=.35d; B=.20d; C=.10d; D=.15d; E=.08d; F=.02d; G=.10d }
$roughP5 = @{ A=13.35d; B=12.16d; C=13.90d; D=14.77d; E=16.93d; G=12.50d }
$roughP10 = @{ A=14.70d; B=11.48d; C=16.60d; D=16.30d; E=19.19d; G=13.60d }

# September 2026 TELUS: CAD billions unless explicitly converted.
$balance = @{
    Cash=1.308d; Debt=31.360d; Warehouse=.920d; DebtHedge=.057d; InterestPayable=.331d
    TotalEquity=14.251d; Nci=.808d; DividendPayable=.296d
    PPE=18.115d; Intangible=19.799d; Goodwill=8.097d
    Receivables=3.569d; TaxesReceivable=.280d; Stock=.458d; Contract=.441d
    AcquisitionCost=.330d; Prepaid=.512d; Payables=3.903d; TaxesPayable=.117d; Advances=.951d
    DeviceLong=.571d; Investments=.773d; RealEstateJv=.253d
}
$q4Elapsed = [decimal]65 / 92
$fy27Weight = [decimal]338 / 365
$octCashDividendCad = .270d
$q4RentAsset = .110d
$q4Capex = .435d + $q4RentAsset
$q4Amort = .700d
$q4Eb = 1.265d
$q4TaxRate = .265d
$q4NetInterest = .265d
$q4Minority = .013d
$q4Wc = .033d
$q4Sales = @(1.217d,.456d,.498d,.050d,.480d,.064d,.370d,.459d,.008d)
$rbNet = .450d
$saleBook = @(.45d,1.00d,.25d)
$rbSales = .340d
$qbrNetDebtCad = 6.7814d
$qbrOtherOpCapital = 5.8d
$qbrShares = .224d
$stockTerms = .17d
$cashTermsCad = 6.35d
$closingPeriod = 2
$mergerCosts = .180d

$base = [ordered]@{
    Growth=.020d; CoreReturn=.1075d; PhoneEnd=41.75d; FixedEnd=54d
    IndirectEnd=.244d; MobileRenewal=76d; FixedRenewal=202d
    DebtRate=.052d; WcDays=12d; Proceeds=1.80d; TaxRate=.265d
    AiSales=2.20d; DigitalEnd=1.70d; CashSaleFraction=.75d; MinOpCash=.700d
    PhoneLinesEnd=12.10d; InternetLinesEnd=3.80d; DirectCostShift=0d
    CashDealCad=$cashTermsCad; DealExchange=$stockTerms
    HealthMargin=.17d; ComputeMargin=.32d; DistressCash=1.59d
    ErosionPhoneLines=10d; DigitalRunoffYield=.35d; RetainedHealthAg=2.05d
    DealOverheadSaving=.006d; DealIntegration=.180d; ComputeReplacement=.29d
    PurchaseAmortization=.047d; OtherInvestment=.035d
}
$ranges = [ordered]@{
    Growth=@(.010d,.0275d); CoreReturn=@(.097d,.125d); PhoneEnd=@(38.50d,46.50d)
    FixedEnd=@(48d,61d); IndirectEnd=@(.222d,.273d)
    MobileRenewal=@(65d,92d); FixedRenewal=@(175d,240d)
    DebtRate=@(.044d,.060d); WcDays=@(6d,23d); Proceeds=@(.85d,2.75d)
    TaxRate=@(.248d,.290d); AiSales=@(1.30d,3.00d); DigitalEnd=@(1.40d,2.10d)
    CashSaleFraction=@(.50d,1d); MinOpCash=@(.5d,.9d)
    PhoneLinesEnd=@(11.65d,12.55d); InternetLinesEnd=@(3.55d,4.05d); DirectCostShift=@(-.008d,.012d)
    CashDealCad=@(5.50d,7.20d); DealExchange=@(.15d,.19d)
    HealthMargin=@(.12d,.21d); ComputeMargin=@(.20d,.39d); DistressCash=@(1.35d,1.85d)
    ErosionPhoneLines=@(9.60d,10.25d); DigitalRunoffYield=@(.22d,.46d); RetainedHealthAg=@(1.55d,2.35d)
    DealOverheadSaving=@(-.004d,.015d); DealIntegration=@(.110d,.330d); ComputeReplacement=@(.22d,.41d)
    PurchaseAmortization=@(.020d,.115d); OtherInvestment=@(.020d,.085d)
}

# P1 anchors are FY27 planning inputs. Later anchors use forecast-period averages.
# Phone and Internet quantities are millions, and ARPU is USD per month.
$paths = @{
    A=@(10.55d,11.2d,12.1d, 39.8d,40.4d,43d, 2.91d,3.30d,3.80d, 50d,51d,56d)
    B=@(10.48d,10.4d,10.0d, 39.5d,37.0d,37d, 2.86d,3.00d,3.00d, 49d,47d,47d)
    C=@(10.55d,11.2d,12.1d, 39.8d,40.4d,43d, 2.91d,3.30d,3.80d, 50d,51d,56d)
    D=@(10.53d,11.1d,11.9d, 39.8d,40.4d,43d, 2.90d,3.25d,3.65d, 50d,51d,55d)
    E=@(14.94d,15.5d,17.0d, 35.5d,37d,40d, 4.65d,5.00d,5.80d, 48d,50d,55d)
    G=@(10.55d,11.2d,12.1d, 39.8d,40.4d,43d, 2.91d,3.30d,3.80d, 50d,51d,56d)
}
$devices = @(1.45d,1.40d,1.39d)
$iotLines = @(5.65d,8.15d,10.0d)
$iotArpu = @(3.75d,3.42d,3.30d)
$embeddedNetworkIot = .23d
$legacyOther = @(1.16d,1.04d,.88d)
$enterpriseContracts = @(0.109d,0.117d,0.128d)
$enterpriseRevenuePer = @(12.9d,13.0d,13.2d)
$healthSites = @(1.06d,1.14d,1.35d)
$healthYield = @(1.36d,1.19d,1.30d)
$digitalVolume = @(.95d,1.00d,1.01d)
$digitalRate = @(1.89d,1.80d,1.6831683168316831683168316832d)
$ongoingDigitalDa = .14d
$distress = @{ Years=2; Growth=.01d; OtherRecovery=.46d; Costs=.80d; Priority=1.0d }
