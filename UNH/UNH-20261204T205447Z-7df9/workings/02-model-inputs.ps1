# Nominal USD billions, millions of lives, dollars in thousands per covered life-year.
# Trade date from the shell. The Treasury entry is the most recent verified official observation.
$ValuationDate = [datetime]'2026-12-04'
$Treasury = [decimal]0.0508
$TreasuryDate = '2026-12-03'
$EquityPremium = [decimal]0.0462
$DilutedShares = [decimal]0.901022611
$AvailableCash = [decimal]1.2
$OperatingCashMinimum = [decimal]1.2
$ExcessAssets = $AvailableCash - $OperatingCashMinimum
$SeptemberDebt = [decimal]74.331
$BalanceCommon = [decimal]98.096
$MinorityCapital = [decimal]7.449
$OpeningPpe = [decimal]10.950
$OpeningIntangibles = [decimal]20.377
$OpeningNwc = [decimal]-23.763
$SeptemberCapital = $SeptemberDebt + $BalanceCommon + $MinorityCapital - $ExcessAssets
$DebtShare = $SeptemberDebt / $SeptemberCapital
$Fiscal26NineMonth = @{Revenue=336.447; Operating=23.544; Common=15.874; Capex=2.421; DA=3.142; Interest=2.880}
$Fiscal26Quarter4 = @{
    Employer=19.05; Medicare=42.40; Medicaid=23.90; OtherUhc=1.00
    Health=22.70; Insight=5.49; Rx=40.21; InterOptum=1.40; Affiliate=40.20
    Operating=3.48; Interest=0.96; Tax=0.50; Minority=0.20
    Capex=0.94; DA=1.07; NwcUse=0.10; OperatingCapitalUse=0.76
}
# The known July acquisition payable is included in opening other operating liabilities.
$DeferredAcquisitionPayment = [decimal]1.5
$NolBenefit = @([decimal]0.12,[decimal]0.10,[decimal]0.07,[decimal]0.04,[decimal]0.02,0,0,0,0,0)
$TaxRate = [decimal]0.235
$LongTermGrowth = [decimal]0.035
$BaseFundingCost = [decimal]0.052
$MedicareClaimShift = [decimal]0
$HealthRiskClaimShift = [decimal]0
$RxDrugCostShift = [decimal]0.001
$ReserveCapitalScale = [decimal]1
$TransitionCostScale = [decimal]1
$ExcludedPortfolioIncome = [decimal]0

# P1 is Dec 4, 2027 and P10 is Dec 4, 2036.
# The MA and external capitation paths preserve each research outcome's mechanism.
$Paths = [ordered]@{
 A = @{
    Name='Integrated Repair'; Probability=0.55; R=0.132; FundingSpread=0
    MA=@(7.40,7.95,8.45,9.00,9.60,9.80,10.00,10.40,10.83,11.20)
    Premium=@(0.045,0.055,0.055,0.053,0.051,0.048,0.049,0.041,0.037,0.0295)
    Medicaid=@(6.30,6.20,6.25,6.30,6.38,6.45,6.52,6.60,6.70,6.79)
    MAClaims=@(0.901,0.892,0.884,0.880,0.878,0.905,0.896,0.887,0.884,0.884)
    HealthClaims=@(0.930,0.922,0.911,0.904,0.901,0.927,0.909,0.904,0.900,0.900)
    HealthLives=@(4.05,4.13,4.29,4.48,4.67,4.72,4.80,4.97,5.15,5.32)
    NewExternal=@(0,0,0,0,0,0,0,0,0,0)
    FeeRetention=@(1,1,1,1,1,1,1,1,1,1)
    Separation=@(0,0,0,0,0,0,0,0,0,0)
    RxAcquisition=0.9270; OtherCap=0.42
 }
 B = @{
    Name='Medicare Rebase'; Probability=0.20; R=0.108; FundingSpread=0.006
    MA=@(7.38,7.44,7.25,7.20,7.30,7.37,7.44,7.55,7.70,7.80)
    Premium=@(0.045,0.045,0.026,0.023,0.025,0.036,0.039,0.036,0.034,0.033)
    Medicaid=@(6.30,6.16,6.16,6.20,6.25,6.30,6.35,6.40,6.47,6.54)
    MAClaims=@(0.902,0.899,0.918,0.918,0.908,0.928,0.916,0.905,0.899,0.896)
    HealthClaims=@(0.932,0.934,0.944,0.942,0.928,0.945,0.935,0.928,0.922,0.920)
    HealthLives=@(4.04,4.07,3.96,3.89,3.92,3.92,3.95,4.01,4.09,4.17)
    NewExternal=@(0,0,0,0,0,0,0,0,0,0)
    FeeRetention=@(1,1,1,1,1,1,1,1,1,1)
    Separation=@(0,0.30,0.65,0.52,0.25,0.20,0.10,0,0,0)
    RxAcquisition=0.9290; OtherCap=0.20
 }
 C = @{
    Name='Enforced Unbundling'; Probability=0.15; R=0.110; FundingSpread=0.004
    MA=@(7.40,7.74,8.07,8.36,8.70,8.82,8.98,9.21,9.47,9.70)
    Premium=@(0.045,0.053,0.050,0.047,0.046,0.047,0.045,0.040,0.037,0.033)
    Medicaid=@(6.30,6.17,6.21,6.26,6.31,6.36,6.41,6.46,6.54,6.62)
    MAClaims=@(0.901,0.896,0.892,0.890,0.889,0.916,0.906,0.897,0.892,0.891)
    HealthClaims=@(0.932,0.928,0.924,0.922,0.921,0.944,0.932,0.923,0.919,0.918)
    HealthLives=@(4.05,4.12,4.19,4.25,4.32,4.35,4.40,4.49,4.57,4.66)
    NewExternal=@(0,0,0,0,0,0,0,0,0,0)
    FeeRetention=@(1,0.95,0.86,0.78,0.72,0.68,0.65,0.64,0.64,0.64)
    Separation=@(0,0.35,1.10,1.30,1.05,0.40,0.20,0.10,0,0)
    RxAcquisition=0.9275; OtherCap=0.32
 }
 D = @{
    Name='Capitation Adoption'; Probability=0.08; R=0.145; FundingSpread=-0.002
    MA=@(7.45,8.04,8.77,9.60,10.40,10.85,11.28,11.78,12.25,12.60)
    Premium=@(0.045,0.055,0.056,0.055,0.052,0.050,0.048,0.041,0.037,0.0295)
    Medicaid=@(6.31,6.22,6.30,6.38,6.48,6.58,6.70,6.81,6.90,6.99)
    MAClaims=@(0.900,0.888,0.878,0.873,0.870,0.894,0.883,0.874,0.872,0.872)
    HealthClaims=@(0.932,0.919,0.904,0.894,0.887,0.911,0.894,0.884,0.880,0.880)
    HealthLives=@(4.10,4.20,4.40,4.63,4.85,4.98,5.12,5.23,5.38,5.48)
    NewExternal=@(0,0.12,0.35,0.75,1.20,1.51,1.81,2.13,2.41,2.60)
    FeeRetention=@(1,1,1,1,1,1,1,1,1,1)
    Separation=@(0,0.15,0.25,0.15,0.10,0,0,0,0,0)
    RxAcquisition=0.9255; OtherCap=0.72
 }
}
$Default = @{Name='Holding Distress'; Probability=[decimal]0.02; SubsidiaryBook=[decimal]206.415; Realization=[decimal]0.40; Cash=[decimal]0.303; ExternalDebt=[decimal]77.681; ParentTrade=[decimal]3.397; Intercompany=[decimal]33.736; ResolutionCosts=[decimal]8; RecoveryYear=4}

# Source ranges are used to rank sensitivities before selecting evidence tests.
$Tests = @(
    @{ID='N1'; Key='MedicareClaims'; Initial=[decimal]0; Low=[decimal]-0.012; High=[decimal]0.014},
    @{ID='N2'; Key='Growth'; Initial=$LongTermGrowth; Low=[decimal]0.025; High=[decimal]0.045},
    @{ID='N3'; Key='RxCost'; Initial=[decimal]0; Low=[decimal]-0.005; High=[decimal]0.007},
    @{ID='N4'; Key='HealthClaims'; Initial=[decimal]0; Low=[decimal]-0.016; High=[decimal]0.022},
    @{ID='N5'; Key='TerminalReturn'; Initial=[decimal]1; Low=[decimal]0.80; High=[decimal]1.18},
    @{ID='N6'; Key='Capital'; Initial=[decimal]1; Low=[decimal]0.75; High=[decimal]1.30},
    @{ID='N7'; Key='Taxes'; Initial=$TaxRate; Low=[decimal]0.21; High=[decimal]0.26},
    @{ID='N8'; Key='Transition'; Initial=[decimal]1; Low=[decimal]0.60; High=[decimal]1.60},
    @{ID='N9'; Key='Interest'; Initial=$BaseFundingCost; Low=[decimal]0.045; High=[decimal]0.062},
    @{ID='N10'; Key='Excess'; Initial=$ExcessAssets; Low=[decimal]0; High=[decimal]1.2},
    @{ID='N11'; Key='Enrollment'; Initial=[decimal]1; Low=[decimal]0.93; High=[decimal]1.07}
)


