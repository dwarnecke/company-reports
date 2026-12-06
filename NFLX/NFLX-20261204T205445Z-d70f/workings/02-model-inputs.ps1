# All cash amounts in USD billions; paid accounts and shares in millions unless noted.
$ValuationDate = [datetime]'2026-12-04'
$Treasury = 0.0508d           # U.S. Treasury par 10-year, 2026-12-03
$ERP = 0.0462d                # Damodaran adjusted payout, 2026-12-01
$TerminalGrowth = 0.0325d
$MoatReturn = 0.17d           # A and B use this common incremental operating return.
$ShareCount = 4.166989903d    # Billion shares, September basic plus Q3 dilution increment.
$Probability = [ordered]@{ A=0.50d; B=0.25d; C=0.20d; D=0.04d; E=0.01d }

# Latest filed balance sheet and contractual debt, September 30, 2026.
$Sept = @{
    Cash=8.194275d; Investments=0.028678d; Content=34.605477d; PPandE=2.560619d
    OtherCurrent=4.999384d; OtherNoncurrent=8.293521d; ContentCurrent=3.885069d
    ContentLong=1.723034d; Payables=0.860098d; Accrued=3.301264d; DeferredRevenue=1.779633d
    OtherLong=2.714209d; LeaseCurrent=0.435730d; LeaseLong=1.816507d; ROU=1.969057d
    InterestSwapAsset=0.001123d; InterestSwapLiability=0.145158d
    CarryDebt=15.132394d; ParDebt=15.337d; Equity=29.286253d
}
$OperatingCash = 2.50d
$CashUnavailable = 0d         # Identified restricted cash sits outside the cash line used here.
$NovemberDebtRepayment = 1.00d
$Q4 = @{
    Revenue=13.442d; NineMonthRevenue=37.683871d; EBIT=3.500d; NetIncome=2.787d; FullYearFCF=12.0d
    PriorFiscalRevenue=45.183036d; PriorNineMonthRevenue=33.132274d
    NineMonthFCF=9.502756d; ContentAmort=4.95d; NineMonthAmort=12.764663d
    NineMonthContentCash=14.977300d; FullYearCashToAmort=1.10d; OrdinaryCapex=0.30d
    RadfordCapex=0.45d; OtherDA=0.130d; SBC=0.150d; NonOperatingInterestIncome=0.070d
    SeveranceMargin=0.012d; Tax=0.18d; NineMonthAdsEstimate=1.85d; FullYearAds=2.70d
    OtherOperatingWCShare=0.75d
}
$Built2022To2025 = @{ 2022=16.659728d; 2023=13.140305d; 2024=17.002752d; 2025=17.707455d }
$ContentVintageMix = @(0.50d,0.50d)  # Licensed and produced cash approximations.
$LicensedAmort = @(0.57d,0.24d,0.11d,0.05d,0.03d)
$ProducedAmort = @(0.33d,0.31d,0.19d,0.11d,0.06d)
$CashOperatingScale = 0.049d
$ContentLiabilityShare = ($Sept.ContentCurrent + $Sept.ContentLong) / $Sept.Content
$InitialAccounts = 348d
$RegionNames = @('UCAN','EMEA','LATAM','APAC')
$InitialRegionShares = @(0.27d,0.32d,0.17d,0.24d)
$InitialAdTier = @(0.35d,0.22d,0.14d,0.11d)
$RegionPriceRelatives = @(1.53d,1.03d,0.78d,0.62d)
$AdTierPriceRelatives = @(0.52d,0.62d,0.65d,0.65d)
$StreamingDeliveryPerHour = 0.0045d
$AdAndPartnerVariableCost = 0.19d
$MarketingAcquisitionDollars = 14d
$OtherDASharePPandE = 0.90d
$PreFadePeriod = 5
$E = @{ EventPeriod=4; StabilizedAfterTaxCash=5.0d; SaleAssets=4.0d; CreditorPrincipal=60d; OtherClaimsAndCosts=3.0d }

# One entry per 2027 to 2036 calendar year. Inputs are conditional estimates.
# Direct = payments, service, residuals, allocated production-related costs and direct overhead, per USD subscription revenue.
# Marketing = brand and sales/marketing expense per USD revenue plus acquisition cost per gross add.
$Path = [ordered]@{
 A=@{
    Name='Scaled Subscription'; Region=@(0.22d,0.32d,0.17d,0.29d); Tier=@(0.50d,0.40d,0.37d,0.34d)
    Accounts=@(366d,380d,394d,408d,423d,441d,459d,475d,489d,502d)
    Price=@(158d,162d,166d,169d,174d,181d,187d,193d,199d,203d)
    Churn=@(0.24d,0.24d,0.24d,0.24d,0.24d,0.24d,0.24d,0.24d,0.24d,0.24d)
    Hours=@(552d,556d,562d,566d,570d,572d,574d,576d,578d,580d); AdEngagement=0.90d
    Load=@(5.2d,5.4d,5.6d,5.8d,6.0d,6.1d,6.2d,6.4d,6.5d,6.6d)
    Fill=@(0.62d,0.64d,0.66d,0.69d,0.72d,0.73d,0.74d,0.75d,0.77d,0.78d)
    CPM=@(21d,21d,21d,21d,21d,21d,21d,21d,21d,21d); PartnerHours=@(0d)*10; PartnerFee=@(0d)*10
    Content=@(0.394d,0.383d,0.375d,0.368d,0.363d,0.355d,0.349d,0.344d,0.340d,0.338d)
    Direct=@(0.124d,0.122d,0.120d,0.118d,0.116d,0.114d,0.113d,0.112d,0.112d,0.112d)
    Marketing=@(0.049d,0.047d,0.046d,0.045d,0.044d,0.044d,0.044d,0.044d,0.044d,0.044d)
    Tech=@(0.079d,0.077d,0.075d,0.073d,0.071d,0.070d,0.069d,0.068d,0.068d,0.068d)
    GA=@(0.041d,0.039d,0.037d,0.036d,0.035d,0.034d,0.033d,0.033d,0.033d,0.033d)
    Capex=@(0.023d,0.023d,0.022d,0.021d,0.020d,0.019d,0.018d,0.018d,0.018d,0.018d)
    DA=@(0.009d,0.010d,0.0105d,0.011d,0.0115d,0.012d,0.012d,0.012d,0.012d,0.012d)
    WC=@(-0.010d,-0.012d,-0.014d,-0.016d,-0.017d,-0.018d,-0.019d,-0.020d,-0.020d,-0.020d)
    Other=0.025d; Borrow=0.055d; Tax=0.21d; Research5=67.9d; Research10=92.5d; Moat=$true
 }
 B=@{
    Name='Distribution Platform'; Region=@(0.20d,0.32d,0.17d,0.31d); Tier=@(0.64d,0.55d,0.51d,0.49d)
    Accounts=@(370d,394d,418d,443d,468d,500d,530d,560d,588d,603d)
    Price=@(159d,165d,172d,180d,189d,200d,211d,222d,234d,243d)
    Churn=@(0.24d,0.23d,0.23d,0.22d,0.22d,0.22d,0.22d,0.22d,0.22d,0.22d)
    Hours=@(560d,568d,575d,582d,590d,593d,596d,600d,600d,600d); AdEngagement=0.94d
    Load=@(5.4d,5.8d,6.2d,6.5d,6.7d,6.8d,6.9d,7.0d,7.0d,7.0d)
    Fill=@(0.65d,0.68d,0.72d,0.75d,0.77d,0.78d,0.79d,0.80d,0.80d,0.80d)
    CPM=@(21d,21d,21d,21d,21d,21d,21d,21d,20.5d,20d)
    PartnerHours=@(1d,4d,7d,11d,15d,22d,30d,38d,42d,45d)
    PartnerFee=@(0.15d,0.37d,0.65d,0.95d,1.3d,1.6d,1.9d,2.15d,2.35d,2.5d)
    Content=@(0.400d,0.390d,0.380d,0.369d,0.357d,0.345d,0.335d,0.327d,0.323d,0.320d)
    Direct=@(0.126d,0.125d,0.124d,0.123d,0.122d,0.122d,0.122d,0.122d,0.122d,0.122d)
    Marketing=@(0.051d,0.052d,0.052d,0.052d,0.051d,0.050d,0.049d,0.049d,0.049d,0.049d)
    Tech=@(0.084d,0.087d,0.087d,0.086d,0.084d,0.081d,0.078d,0.075d,0.074d,0.074d)
    GA=@(0.042d,0.041d,0.040d,0.038d,0.037d,0.036d,0.035d,0.034d,0.034d,0.034d)
    Capex=@(0.027d,0.029d,0.029d,0.028d,0.027d,0.025d,0.024d,0.023d,0.022d,0.022d)
    DA=@(0.010d,0.011d,0.012d,0.013d,0.014d,0.015d,0.016d,0.016d,0.016d,0.016d)
    WC=@(-0.008d,-0.005d,0d,0.004d,0.007d,0.009d,0.010d,0.010d,0.010d,0.010d)
    Other=0.04d; Borrow=0.055d; Tax=0.21d; Research5=84.75d; Research10=137d; Moat=$true
 }
 C=@{
    Name='Scale Erosion'; Region=@(0.23d,0.31d,0.17d,0.29d); Tier=@(0.56d,0.50d,0.48d,0.44d)
    Accounts=@(357d,358d,355d,351d,345d,337d,330d,325d,323d,325d)
    Price=@(157d,159d,160d,163d,165d,169d,174d,178d,183d,187d)
    Churn=@(0.27d,0.30d,0.33d,0.36d,0.38d,0.39d,0.39d,0.38d,0.37d,0.36d)
    Hours=@(540d,530d,520d,507d,500d,495d,490d,482d,480d,480d); AdEngagement=0.88d
    Load=@(5.2d,5.3d,5.4d,5.5d,5.6d,5.7d,5.8d,5.9d,6.0d,6.0d)
    Fill=@(0.63d,0.64d,0.66d,0.67d,0.69d,0.69d,0.69d,0.68d,0.68d,0.68d)
    CPM=@(22d,22d,22d,22d,22d,22d,22d,22d,22d,22d); PartnerHours=@(0d)*10; PartnerFee=@(0d)*10
    Content=@(0.414d,0.438d,0.461d,0.471d,0.465d,0.442d,0.416d,0.397d,0.388d,0.388d)
    Direct=@(0.130d,0.139d,0.146d,0.150d,0.151d,0.150d,0.148d,0.146d,0.145d,0.145d)
    Marketing=@(0.052d,0.054d,0.055d,0.057d,0.057d,0.055d,0.053d,0.051d,0.049d,0.049d)
    Tech=@(0.080d,0.082d,0.084d,0.084d,0.083d,0.081d,0.079d,0.077d,0.077d,0.077d)
    GA=@(0.043d,0.044d,0.046d,0.047d,0.047d,0.046d,0.045d,0.044d,0.043d,0.043d)
    Capex=@(0.023d,0.022d,0.021d,0.019d,0.017d,0.016d,0.016d,0.016d,0.016d,0.016d)
    DA=@(0.010d,0.011d,0.011d,0.012d,0.012d,0.012d,0.012d,0.012d,0.012d,0.012d)
    WC=@(-0.008d,-0.005d,-0.002d,0.001d,0.004d,0.006d,0.007d,0.007d,0.007d,0.007d)
    Other=0.025d; Borrow=0.067d; Tax=0.21d; Research5=51.575d; Research10=53.125d; Moat=$false
 }
 D=@{
    Name='Regulatory Fragmentation'; Region=@(0.23d,0.31d,0.17d,0.29d); Tier=@(0.37d,0.33d,0.25d,0.23d)
    Accounts=@(361d,369d,375d,382d,386d,395d,401d,409d,415d,421d)
    Price=@(156d,157d,158d,160d,162d,164d,168d,171d,176d,179d)
    Churn=@(0.25d,0.26d,0.27d,0.28d,0.29d,0.29d,0.29d,0.28d,0.28d,0.28d)
    Hours=@(548d,547d,545d,544d,542d,541d,540d,540d,540d,540d); AdEngagement=0.88d
    Load=@(5.2d,5.3d,5.35d,5.4d,5.45d,5.5d,5.5d,5.5d,5.5d,5.5d)
    Fill=@(0.62d,0.63d,0.64d,0.65d,0.66d,0.67d,0.68d,0.69d,0.69d,0.69d)
    CPM=@(22d,22d,22d,22d,22d,22d,22d,22d,22d,22d); PartnerHours=@(0d)*10; PartnerFee=@(0d)*10
    Content=@(0.409d,0.416d,0.424d,0.429d,0.427d,0.421d,0.416d,0.413d,0.411d,0.409d)
    Direct=@(0.128d,0.133d,0.138d,0.143d,0.147d,0.148d,0.149d,0.149d,0.149d,0.149d)
    Marketing=@(0.050d,0.050d,0.050d,0.049d,0.049d,0.049d,0.048d,0.048d,0.048d,0.048d)
    Tech=@(0.080d,0.082d,0.083d,0.084d,0.083d,0.082d,0.081d,0.080d,0.079d,0.079d)
    GA=@(0.044d,0.045d,0.046d,0.047d,0.048d,0.047d,0.046d,0.045d,0.045d,0.045d)
    Capex=@(0.025d,0.026d,0.027d,0.027d,0.026d,0.025d,0.024d,0.023d,0.023d,0.023d)
    DA=@(0.010d,0.011d,0.012d,0.013d,0.014d,0.014d,0.014d,0.014d,0.014d,0.014d)
    WC=@(-0.007d,-0.004d,0d,0.004d,0.008d,0.010d,0.010d,0.010d,0.010d,0.010d)
    Other=0.055d; Borrow=0.061d; Tax=0.23d; Research5=57.9d; Research10=68.84d; Moat=$false
 }
}
