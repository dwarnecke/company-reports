# All monetary inputs are USD billions unless per-GB or per-share. Volumes in EB.
$treasury = 0.0508d
$erp = 0.0462d
$shareCount = 1.148748958d
$debtRate = 0.0525d
$financials = @{
    Equity = 138.378d; Cash = 73.453d; PrivateInvestments = 1.300d
    Debt = 5.179d; Deposits = 12.895d; OperatingCash = 6d; PrivateRecovery = 0.50d
    Ppe = 63.310d; CapexPayables = 8.618d; Construction = 15d
    Receivables = 36.197d; Inventory = 10.372d; OtherCurrentAssets = 1.067d
    Payables = 22.605d; OtherCurrentLiabilities = 4.386d; OtherOperatingNet = -2.256d
    TaxLiability = 9.820d
}
$stub = @{
    Sales = 61.5d; GrossMargin = 0.8595d; OperatingExpenses = 2.310d
    TaxRate = 0.150d; DAndA = 2.9d; NetCapex = 11.5d; WorkingCapital = 4d
    PriorTaxPaid = 2d; DividendPerShare = 0.15d; ConstructionAdd = 3.5d; LicenseEquityPurchase = 0.001d
}
$netlistAnnualLicense = 0.12d
$taxRates = @(0.15d,0.155d,0.16d,0.17d,0.18d,0.18d,0.18d,0.18d,0.18d,0.18d)
$taxCashBenefits = @(0.15d,0.10d,0.05d)
$priorTaxRunoff = @(3.5d,3d,1.32d)
$depositRunoff = @(0d,0d,3d,5d,4.895d)
$history = @(
    @{ Fiscal = 2022; Ebit = 9.702d; Equity = 49.907d; Debt = 6.803d; Liquidity = 10.978d; Deposits = 0d; Private = 0d }
    @{ Fiscal = 2023; Ebit = -5.745d; Equity = 44.120d; Debt = 13.333d; Liquidity = 10.438d; Deposits = 0d; Private = 0d }
    @{ Fiscal = 2024; Ebit = 1.304d; Equity = 45.131d; Debt = 13.397d; Liquidity = 9.177d; Deposits = 0d; Private = 0d }
    @{ Fiscal = 2025; Ebit = 9.770d; Equity = 54.165d; Debt = 14.577d; Liquidity = 11.936d; Deposits = 0.142d; Private = 0.194d }
    @{ Fiscal = 2026; Ebit = 99.340d; Equity = 138.378d; Debt = 5.179d; Liquidity = 73.453d; Deposits = 12.895d; Private = 1.300d }
)
$distress = @{ Period = 4; Cash = 13d; Receivables = 10d; ReceivableRecovery = 0.50d
    Inventory = 6d; InventoryRecovery = 0.35d; Ppe = 75d; PpeRecovery = 0.15d
    OtherAssets = 1d; Debt = 16d; Deposits = 9d; Trade = 8d; Tax = 4d; Administration = 8d
}
$cases = [ordered]@{
 A = @{ Name = 'Competitive Expansion'; Probability = 0.50d; Term = 20; Prefade = 10; Return = 0.12d; P5Size = 169d; P10Size = 282d }
 B = @{ Name = 'Durable Co-Design'; Probability = 0.20d; Term = 20; Prefade = 10; Return = 0.14d; P5Size = 214d; P10Size = 380d }
 C = @{ Name = 'Memory-Light Inference'; Probability = 0.15d; Term = 10; Prefade = 7; Return = 0.11d; P5Size = 105d; P10Size = 159d }
 D = @{ Name = 'Supplier Displacement'; Probability = 0.10d; Term = 20; Prefade = 10; Return = 0d; P5Size = 109d; P10Size = 169d }
 E = @{ Name = 'Taiwan Dislocation'; Probability = 0.04d; Term = 20; Prefade = 10; Return = 0.11d; P5Size = 95d; P10Size = 203d }
 F = @{ Name = 'Financial Restructuring'; Probability = 0.01d }
}
$dramMarket = @(61d,77d,97d,111d,145d,165d,185d,205d,229d,250d,275d,300d,326d,352d,379d,408d,438d,468d,497d,525d)
$dramMarketC = @(61d,77d,88d,99d,110d,126d,142d,155d,167d,175d)
$nandMarket = @(1300d,1530d,1690d,1920d,2500d,2840d,3230d,3610d,4100d,4500d,4830d,5180d,5520d,5860d,6200d,6540d,6890d,7240d,7580d,7920d)
$dramConvPrice = @(13.9d,12.8d,7.1d,2.30d,3.15d,3.22d,3.22d,3.15d,3.09d,3.04d,2.98d,2.93d,2.87d,2.81d,2.75d,2.699d,2.65d,2.61d,2.58d,2.55d)
$nandBasePrice = @(0.48d,0.42d,0.252d,0.114d,0.13d,0.126d,0.122d,0.118d,0.115d,0.113d,0.111d,0.109d,0.107d,0.105d,0.103d,0.101d,0.099d,0.097d,0.096d,0.095d)
$firstPeriodQuarters = @(
    @{ Name='FY27 Q2'; Dram=14d; DramPrice=13.03d; Nand=300d; NandPrice=0.52d; Capex=13.5d }
    @{ Name='FY27 Q3'; Dram=14.8d; DramPrice=13.70d; Nand=320d; NandPrice=0.50d; Capex=14.5d }
    @{ Name='FY27 Q4'; Dram=15.5d; DramPrice=14.12d; Nand=330d; NandPrice=0.47d; Capex=15d }
    @{ Name='FY28 Q1'; Dram=16.7d; DramPrice=14.65d; Nand=350d; NandPrice=0.43d; Capex=15d }
)
$hbmVolumeMix = @(0.105d,0.118d,0.13d,0.14d,0.157d,0.174d,0.187d,0.200d,0.211d,0.222d,0.232d,0.241d,0.249d,0.256d,0.262d,0.267d,0.271d,0.274d,0.277d,0.280d)
$enterpriseNandMix = @(0.40d,0.42d,0.44d,0.46d,0.48d,0.49d,0.50d,0.51d,0.52d,0.53d,0.54d,0.55d,0.56d,0.57d,0.58d,0.58d,0.59d,0.59d,0.60d,0.60d)
$fabLoad = @(0.985d,0.98d,0.86d,0.74d,0.85d,0.91d,0.92d,0.92d,0.92d,0.92d,0.92d,0.92d,0.92d,0.92d,0.92d,0.92d,0.92d,0.92d,0.92d,0.92d)
$netCapex = @{
 A = @(58d,60d,47d,30d,34d,36d,40d,44d,47d,50d,54d,58d,62d,66d,70d,74d,78d,82d,85d,88d)
 B = @(58d,62d,50d,36d,40d,44d,48d,53d,59d,65d,70d,75d,81d,87d,93d,99d,105d,111d,117d,123d)
 C = @(58d,59d,39d,25d,25d,27d,30d,31d,33d,34d)
 D = @(58d,56d,42d,27d,25d,28d,31d,33d,35d,37d,39d,41d,41d,41d,46d,49d,51d,54d,56d,58d)
 E = @(58d,60d,57d,45d,41d,43d,44d,45d,46d,47d,48d,48d,47d,48d,51d,53d,55d,57d,59d,61d)
}
$dramShare = @{
 A = @(0.20d,0.20d,0.20d,0.20d,0.20d,0.20d,0.20d,0.20d,0.20d,0.20d)
 B = @(0.20d,0.204d,0.21d,0.218d,0.225d,0.23d,0.234d,0.237d,0.239d,0.24d)
 C = @(0.20d,0.20d,0.196d,0.191d,0.19d,0.19d,0.19d,0.19d,0.19d,0.19d)
 D = @(0.20d,0.185d,0.167d,0.145d,0.135d,0.134d,0.132d,0.131d,0.13d,0.13d)
 E = @(0.20d,0.20d,0.104d,0.088d,0.095d,0.112d,0.125d,0.134d,0.139d,0.14d)
}
$caseDramPrice = @{
 A = @(1d,1d,1d,1d,1d,1d,1d,1d,1d,1d)
 B = @(1d,1.005d,1.02d,1.10d,1.09d,1.085d,1.075d,1.075d,1.075d,1.075d)
 C = @(1d,1d,0.91d,0.91d,0.94d,0.95d,0.95d,0.95d,0.945d,0.936d)
 D = @(1d,0.98d,0.96d,0.94d,0.95d,0.95d,0.95d,0.95d,0.95d,0.95d)
 E = @(1d,1d,1.15d,1.11d,1.06d,1.035d,1.01d,1d,0.995d,0.995d)
}
$caseNandShare = @{
 A = @(0.105d,0.105d,0.108d,0.108d,0.108d,0.11d,0.11d,0.11d,0.11d,0.11d)
 B = @(0.105d,0.105d,0.108d,0.108d,0.108d,0.11d,0.11d,0.11d,0.11d,0.11d)
 C = @(0.105d,0.105d,0.101d,0.095d,0.091d,0.091d,0.09d,0.089d,0.088d,0.086d)
 D = @(0.105d,0.103d,0.10d,0.096d,0.095d,0.095d,0.095d,0.094d,0.094d,0.093d)
 E = @(0.105d,0.105d,0.093d,0.090d,0.093d,0.095d,0.097d,0.099d,0.100d,0.101d)
}
$caseHbmMix = @{
 A = @(1d,1d,1d,1d,1d,1d,1d,1d,1d,1d)
 B = @(1d,1.04d,1.10d,1.23d,1.28d,1.30d,1.32d,1.33d,1.34d,1.34d)
 C = @(1d,1d,0.80d,0.66d,0.59d,0.58d,0.59d,0.60d,0.60d,0.60d)
 D = @(1d,0.92d,0.84d,0.77d,0.73d,0.72d,0.72d,0.72d,0.72d,0.72d)
 E = @(1d,1d,0.58d,0.66d,0.81d,0.88d,0.93d,0.95d,0.95d,0.95d)
}
$caseUnitCost = @{
 A = @(1d,1d,1d,1d,1d,1d,1d,1d,1d,1d)
 B = @(1d,1d,1.01d,1.01d,1.01d,1.01d,1.01d,1.01d,1.01d,1.01d)
 C = @(1d,1d,1.01d,1.03d,1.02d,1.02d,1.02d,1.02d,1.02d,1.02d)
 D = @(1d,1.025d,1.06d,1.10d,1.10d,1.10d,1.105d,1.105d,1.105d,1.105d)
 E = @(1d,1d,1.16d,1.17d,1.15d,1.136d,1.124d,1.112d,1.105d,1.10d)
}
$dramCashUnit = @(1.28d,1.25d,1.18d,1.12d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d,1.10d)
$hbmPackagingCost = @(0.95d,1.02d,1.08d,1.16d,1.27d,1.37d,1.46d,1.54d,1.61d,1.68d,1.74d,1.80d,1.86d,1.92d,1.98d,2.03d,2.07d,2.10d,2.12d,2.14d)
$nandCashUnit = @(0.050d,0.048d,0.046d,0.044d,0.042d,0.040d,0.038d,0.037d,0.036d,0.035d,0.034d,0.033d,0.0325d,0.032d,0.0315d,0.031d,0.0305d,0.030d,0.030d,0.030d)
$fixedFactory = @(6.1d,6.5d,8d,9.5d,9.0d,9.2d,9.8d,10.4d,11.0d,11.6d,12.2d,12.8d,13.5d,14.2d,15.0d,15.8d,16.6d,17.4d,18.2d,19.0d)
$rdBase = @(7.7d,8.55d,9.4d,9.8d,10.4d,11.0d,11.6d,12.2d,12.8d,13.4d,14.0d,14.6d,15.2d,15.8d,16.4d,17.0d,17.6d,18.2d,18.8d,19.4d)
$sgBase = @(2.5d,2.7d,2.8d,2.9d,3d,3.1d,3.2d,3.3d,3.4d,3.5d,3.6d,3.7d,3.8d,3.9d,4d,4.1d,4.2d,4.3d,4.4d,4.5d)
$calibration = @{
 PostDramPrice=1d; HbmPremium=2.75d; UnitYieldCost=1d; MatureCapex=1d
 MatureVolume=1d; ReceivableDays=56d; InventoryDays=123d; PayableDays=60d
 ShareCount=$shareCount; DramAttachShare=1d; NandPrice=1d; FixedCost=1d; ForeignCashReserve=5.12d
 OperatingCash=6d; OldTaxPayments=1d; LongTax=0.18d; ReturnPremium=1d; TerminalGrowth=0.035d
 TroughPrice=1d; ContractPrice=1d; RecoveryCash=13d; OpeningReceivableUse=4d; OpeningStubSales=61.5d; OpeningStubMargin=0.8595d
}
# Range values are evidence-bounded or explicitly judged before the targeted search.
$assumptionRanges = [ordered]@{
 PostDramPrice = @(0.84d,1.10d); HbmPremium = @(2.28d,3.35d); UnitYieldCost = @(0.89d,1.13d)
 MatureCapex = @(0.89d,1.16d); MatureVolume = @(0.85d,1.12d); ReceivableDays = @(46d,68d)
 InventoryDays = @(100d,145d); PayableDays = @(48d,78d); OperatingCash = @(4d,10d)
 OldTaxPayments = @(0.70d,1.35d); LongTax = @(0.15d,0.22d); ReturnPremium = @(0.45d,1.60d)
 TerminalGrowth = @(0.0275d,0.041d); TroughPrice = @(0.82d,1.28d); ContractPrice = @(0.90d,1.08d)
 OpeningReceivableUse = @(2d,7d); OpeningStubSales = @(60d,63d); OpeningStubMargin = @(0.8345d,0.8845d)
 RecoveryCash = @(6d,30d)
 ShareCount = @(1.147d,1.296934313d); DramAttachShare = @(0.925d,1.075d)
 NandPrice = @(0.86d,1.16d); FixedCost = @(0.90d,1.12d); ForeignCashReserve = @(0d,5.12d)
}
