# USD millions, except per-share figures. All rate inputs are decimal fractions.
$treasury = [decimal]'0.0508'
$premium = [decimal]'0.0462'
$shares = [decimal]'121.555396'
$basicShares = [decimal]'121.147396'
$latestBondAndLoanDebt = [decimal]5158
# June 30 is the last separately disclosed finance lease breakdown.
# Carry $16m current, $62m long term and the $73m productive ROU asset into September.
$latestFinanceLeaseCurrent = [decimal]16
$latestFinanceLeaseLong = [decimal]62
$latestFinanceLeaseAsset = [decimal]73
$latestDebt = $latestBondAndLoanDebt + $latestFinanceLeaseCurrent + $latestFinanceLeaseLong
$latestCash = [decimal]184
$latestEquity = [decimal]121
$minimumCash = [decimal]175
$latestPPE = [decimal]1482 + $latestFinanceLeaseAsset
$latestIntangibles = [decimal]3525
$latestNwc = [decimal](745 + 774 + 228 - 1689) + $latestFinanceLeaseCurrent
$latestLeasesNet = [decimal](384 - 89 - 347)
$latestNci = [decimal]160
$bondAmounts = @([decimal]400, [decimal]500, [decimal]500, [decimal]500, [decimal]550, [decimal]600, [decimal]400, [decimal]550)
$bondCoupons = @([decimal]'0.031', [decimal]'0.039', [decimal]'0.044', [decimal]'0.018', [decimal]'0.047', [decimal]'0.046', [decimal]'0.0495', [decimal]'0.0525')
$bondEndPeriods = @(1, 2, 3, 4, 5, 6, 7, 10)
$q1Interest = [decimal]52
$dividendPaid = [decimal]'1.25'
$declaredDividendLiability = $basicShares * $dividendPaid
$q2FY26 = [decimal]1673
$h2FY26 = [decimal](1670 + 1948)
$stubFraction = [decimal]65 / [decimal]92
$fy27Q1AdjustedEbit = [decimal]284
$fy27RemainingIntegration = [decimal]15
$fy27Q2Integration = [decimal]5
$fy27DA = [decimal]283
$fy27Capex = [decimal]235
$fy27FiniteAmort = [decimal]32
$annualFinanceLeaseAssetReinvestment = [decimal]17
$fy27Tax = [decimal]'0.23'
$q2NciIncome = [decimal]'3.5'
$stubTradeCashUse = [decimal]0
$cappedRecovery = [ordered]@{ Current = [decimal]1931; PPE = [decimal]1482; IP = [decimal]3525; Other = [decimal]894; Claims = [decimal]7711 }
$recoveryRates = @([decimal]'0.85', [decimal]'0.65', [decimal]'0.60', [decimal]'0.35')

# Rows are model product groups. FY27 segment total is the midpoint of
# management's reported revenue guidance. Intra-segment and unreported GOJO
# P&L allocations are judgments anchored to the historical segment results.
# Q1 FY27 totals reconcile to filed segment sales. Q1 and Q2 weight columns
# allocate an ordinary fiscal year for the FY28 part of P1.
# Usable units are indexed where sales volume in physical units is unavailable.
$products = @(
    @{Name='Consumer cleaning'; Segment='H'; Family='R'; FY27=1920; Q1=525; P1Gross='0.493'; Price='0.016'; Weight='0.22'; Q1Weight='0.250'; Q2Weight='0.245' }
    @{Name='Legacy professional'; Segment='H'; Family='P'; FY27=650; Q1=170; P1Gross='0.470'; Price='0.018'; Weight='0.36'; Q1Weight='0.250'; Q2Weight='0.250' }
    @{Name='GOJO matched refills'; Segment='H'; Family='J'; FY27=550; Q1=144; P1Gross='0.375'; Price='0.019'; Weight='0.62'; Q1Weight='0.250'; Q2Weight='0.250' }
    @{Name='GOJO other'; Segment='H'; Family='J'; FY27=300; Q1=79; P1Gross='0.337'; Price='0.018'; Weight='0.44'; Q1Weight='0.250'; Q2Weight='0.250' }
    @{Name='Bags and wraps'; Segment='Hh'; Family='R'; FY27=1110; Q1=266; P1Gross='0.312'; Price='0.015'; Weight='0.17'; Q1Weight='0.245'; Q2Weight='0.240' }
    @{Name='Cat litter'; Segment='Hh'; Family='R'; FY27=505; Q1=113; P1Gross='0.303'; Price='0.015'; Weight='0.26'; Q1Weight='0.245'; Q2Weight='0.245' }
    @{Name='Grilling'; Segment='Hh'; Family='R'; FY27=230; Q1=44; P1Gross='0.264'; Price='0.012'; Weight='0.05'; Q1Weight='0.210'; Q2Weight='0.130' }
    @{Name='Food'; Segment='Ls'; Family='R'; FY27=670; Q1=155; P1Gross='0.500'; Price='0.016'; Weight='0.18'; Q1Weight='0.230'; Q2Weight='0.240' }
    @{Name='Water filtration'; Segment='Ls'; Family='R'; FY27=235; Q1=55; P1Gross='0.427'; Price='0.014'; Weight='0.28'; Q1Weight='0.235'; Q2Weight='0.265' }
    @{Name='Personal care'; Segment='Ls'; Family='R'; FY27=280; Q1=73; P1Gross='0.496'; Price='0.016'; Weight='0.25'; Q1Weight='0.225'; Q2Weight='0.300' }
    @{Name='International'; Segment='I'; Family='I'; FY27='1177.2'; Q1=281; P1Gross='0.354'; Price='0.023'; Weight='0.24'; Q1Weight='0.250'; Q2Weight='0.240' }
)

# Growth rates are incremental volume/share and modeled pricing, not stock inputs.
# Early / Late volume points by retail, legacy professional, GOJO, and international.
# J permits a separate refill cohort displacement adjustment in D and E.
# GP values are cumulative gross-margin improvements/erosion in rate points,
# applied to category cost plans from FY27. Values vary by product group.
$cases = @(
    @{ID='A'; Name='Brands Hold'; Prob='0.50'; Vol5=@('0.007','0.015','0.026','0.008'); Vol10=@('0.006','0.011','0.018','0.005'); GP5=@('0.026','0.020','0.034','0.013'); GP10=@('0.020','0.018','0.030','0.010'); Sga5='0.146'; Sga10='0.147'; Ad5='0.105'; Ad10='0.105'; Cap5='0.034'; Cap10='0.034'; Nwc5='0.013'; Nwc10='0.013'; DebtSpread='0.000'; Moat=$true }
    @{ID='B'; Name='Hygiene Expansion'; Prob='0.20'; Vol5=@('0.015','0.048','0.056','0.012'); Vol10=@('0.011','0.030','0.034','0.008'); GP5=@('0.034','0.033','0.055','0.020'); GP10=@('0.029','0.035','0.052','0.015'); Sga5='0.147'; Sga10='0.145'; Ad5='0.106'; Ad10='0.106'; Cap5='0.041'; Cap10='0.037'; Nwc5='0.020'; Nwc10='0.018'; DebtSpread='-0.001'; Moat=$true }
    @{ID='C'; Name='Retail Displacement'; Prob='0.20'; Vol5=@('-0.012','0.015','0.026','0.006'); Vol10=@('0.002','0.012','0.017','0.005'); GP5=@('-0.016','0.018','0.033','0.010'); GP10=@('-0.010','0.016','0.029','0.007'); Sga5='0.154'; Sga10='0.149'; Ad5='0.107'; Ad10='0.103'; Cap5='0.031'; Cap10='0.033'; Nwc5='0.019'; Nwc10='0.014'; DebtSpread='0.0065'; Moat=$false }
    @{ID='D'; Name='Dispenser Displacement'; Prob='0.05'; Vol5=@('0.007','-0.006','-0.050','0.008'); Vol10=@('0.006','0.003','0.005','0.005'); GP5=@('0.025','-0.020','-0.060','0.010'); GP10=@('0.020','-0.009','-0.040','0.009'); Sga5='0.151'; Sga10='0.149'; Ad5='0.104'; Ad10='0.104'; Cap5='0.033'; Cap10='0.033'; Nwc5='0.016'; Nwc10='0.012'; DebtSpread='0.005'; Moat=$true }
    @{ID='E'; Name='Dual Displacement'; Prob='0.04'; Vol5=@('-0.021','-0.010','-0.064','-0.002'); Vol10=@('-0.001','0.003','0.002','0.002'); GP5=@('-0.025','-0.024','-0.072','-0.013'); GP10=@('-0.015','-0.013','-0.050','-0.004'); Sga5='0.162'; Sga10='0.153'; Ad5='0.106'; Ad10='0.102'; Cap5='0.029'; Cap10='0.032'; Nwc5='0.025'; Nwc10='0.015'; DebtSpread='0.0175'; Moat=$false }
    @{ID='F'; Name='Financing Restructuring'; Prob='0.01'}
)
$familyIndex = @{R=0; P=1; J=2; I=3}
$retailTargets = @{A=@(8.56,9.79); B=@(9.16,11.26); C=@(7.78,8.62); D=@(8.11,9.05); E=@(7.04,7.43)}

$base = [ordered]@{
    TerminalGrowth = [decimal]'0.025'
    RetainedRetailCost = [decimal]'0.000'
    SharedOverhead = [decimal]'0.000'
    RetailRepeatVolume = [decimal]'0.000'
    RefinanceRate = [decimal]'0.050'
    ProfessionalCost = [decimal]'0.000'
    MatchedRefillVolume = [decimal]'0.000'
    TerminalReturn = [decimal]'0.140'
    NormalTax = [decimal]'0.240'
    CapitalIntensity = [decimal]'0.000'
    NwcRatio = [decimal]'0.000'
    FY27Gross = [decimal]'0.417'
    NearTermTaxBenefit = [decimal]6
    FY27SalesShift = [decimal]0
    BrandSpendShift = [decimal]0
    OperatingCashFloor = $minimumCash
    StubTradeCashUse = $stubTradeCashUse
}
# Ranges fixed before incremental research. Shifts in the driver name are
# absolute rate points rather than relative percentages.
$ranges = [ordered]@{
    TerminalGrowth = @('0.018','0.030')
    RetainedRetailCost = @('-0.018','0.013')
    SharedOverhead = @('-0.008','0.009')
    RetailRepeatVolume = @('-0.013','0.009')
    RefinanceRate = @('0.045','0.066')
    ProfessionalCost = @('-0.025','0.021')
    MatchedRefillVolume = @('-0.025','0.020')
    TerminalReturn = @('0.110','0.170')
    NormalTax = @('0.225','0.260')
    CapitalIntensity = @('-0.005','0.008')
    NwcRatio = @('-0.010','0.020')
    FY27Gross = @('0.407','0.425')
    NearTermTaxBenefit = @('0','16')
    FY27SalesShift = @('-0.0044','0.0044')
    BrandSpendShift = @('-0.004','0.004')
    OperatingCashFloor = @('140','230')
    StubTradeCashUse = @('-35','65')
}
