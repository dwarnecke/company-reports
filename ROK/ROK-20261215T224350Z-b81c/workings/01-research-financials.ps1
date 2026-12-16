Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Monetary inputs are USD millions, except repurchase prices and the ECB rate.
# SG&A and separately presented engineering are positive expenses here.
$Annual = @(
    @{ Year = 2008; Sales = 5697.8; Gross = 2340.7; Sga = 1482.1; Engineering = 0; Impairment = 0; Dep = 101.3; Amort = 35.2; WcCash = @(-16,-76.2,-49,15.4) }
    @{ Year = 2009; Sales = 4332.5; Gross = 1569.5; Sga = 1228.0; Engineering = 0; Impairment = 0; Dep = 101.7; Amort = 32.4; WcCash = @(228.2,127.5,-101.1,-56.7) }
    @{ Year = 2010; Sales = 4857.0; Gross = 1936.4; Sga = 1323.3; Engineering = 0; Impairment = 0; Dep = 95.7; Amort = 31.6; WcCash = @(-131.7,-166.4,117.2,143.9) }
    @{ Year = 2011; Sales = 6000.4; Gross = 2390.4; Sga = 1461.2; Engineering = 0; Impairment = 0; Dep = 96.5; Amort = 34.8; WcCash = @(-207.2,-41.9,15,16.9) }
    @{ Year = 2012; Sales = 6259.4; Gross = 2522.7; Sga = 1491.7; Engineering = 0; Impairment = 0; Dep = 103.9; Amort = 34.7; WcCash = @(-135.7,21.4,90.2,-67.0) }
    @{ Year = 2013; Sales = 6351.9; Gross = 2573.8; Sga = 1537.7; Engineering = 0; Impairment = 0; Dep = 113.8; Amort = 31.4; WcCash = @(-12.3,0.8,3.3,-8.5) }
    @{ Year = 2014; Sales = 6623.5; Gross = 2753.9; Sga = 1570.1; Engineering = 0; Impairment = 0; Dep = 122.5; Amort = 30; WcCash = @(-53.7,12.9,-20.7,-8.4,43.3) }
    @{ Year = 2015; Sales = 6307.9; Gross = 2703.1; Sga = 1506.4; Engineering = 0; Impairment = 0; Dep = 133.1; Amort = 29.4; WcCash = @(73.4,-2.5,17.3,20.7,-33.9) }
    @{ Year = 2016; Sales = 5879.5; Gross = 2475.5; Sga = 1467.4; Engineering = 0; Impairment = 0; Dep = 143.3; Amort = 28.9; WcCash = @(-18.9,4.6,32.3,11.7,-81.1) }
    @{ Year = 2017; Sales = 6311.3; Gross = 2667.9; Sga = 1557.6; Engineering = 0; Impairment = 0; Dep = 138.7; Amort = 30.2; WcCash = @(-53,-30.4,81.1,21.3,124.7) }
    @{ Year = 2018; Sales = 6666; Gross = 2884.9; Sga = 1587.9; Engineering = 0; Impairment = 0; Dep = 136.4; Amort = 28.2; WcCash = @(-91.7,-37.4,67.2,12.9,22.4) }
    @{ Year = 2019; Sales = 6694.8; Gross = 2900.1; Sga = 1538.5; Engineering = 0; Impairment = 0; Interest = 98.2; Dep = 126.2; Amort = 26.0; WcCash = @(-10.4,-4.9,14.5,12.1,-45.2) }
    @{ Year = 2020; Sales = 6329.8; Gross = 2595.2; Sga = 1479.8; Engineering = 0; Impairment = 0; Interest = 103.5; Dep = 122.5; Amort = 50.2; WcCash = @(-9,30.4,-5,43.3,-44.6) }
    @{ Year = 2021; Sales = 6997.4; Gross = 2897.7; Sga = 1680; Engineering = 0; Impairment = 0; Interest = 94.6; Dep = 123.9; Amort = 65.9; WcCash = @(-138.1,-202.8,184.8,104.4,174.6) }
    @{ Year = 2022; Sales = 7760.4; Gross = 3102; Sga = 1766.7; Engineering = 0; Impairment = 0; Interest = 123.2; Dep = 126.6; Amort = 112.3; WcCash = @(-415.6,-292.8,172,102,-78.2) }
    @{ Year = 2023; Sales = 9058; Gross = 3717; Sga = 2023.7; Engineering = 0; Impairment = 157.5; Interest = 135.3; Dep = 133.8; Amort = 116.6; WcCash = @(-368.7,-295.9,70.2,106.8,209.1) }
    @{ Year = 2024; Sales = 8264; Gross = 3851; Sga = 2001; Engineering = 658; Impairment = 0; Interest = 154; Dep = 162; Amort = 155; WcCash = @(405,132,-291,-7,-255) }
    @{ Year = 2025; Sales = 8342; Gross = 4016; Sga = 1914; Engineering = 679; Impairment = 224; Interest = 156; Dep = 173; Amort = 152; WcCash = @(-117,55,53,39,168) }
    @{ Year = 2026; Sales = 8989; Gross = 4495; Sga = 2012; Engineering = 714; Impairment = 0; Interest = 134; Dep = 183; Amort = 131; WcCash = @(-9,-122,148,20,73) }
)
$BasicShares = [decimal]109.758673
$RecentOptionDilution = [decimal]0.5
$ReportedDebt = [decimal]3280
$ReportedCash = [decimal]433
$Revolver = [decimal]1500
$CommercialPaper = [decimal]707
$NonUsFacilities = [decimal]274
$NonUsLettersOfCredit = [decimal]33
$EcbUsdPerEur = [decimal]1.0733
$NewNotesEur = [decimal]500
$ProceedsEur = [decimal]492.4
$NoteCoupon = [decimal]0.0425
$AdjustedEbitda = [decimal]2182
$AdjustedEnterpriseProfit = [decimal]1997
$CustomerRefundAccrual = [decimal]85
$GrossRefundPlusInterest = [decimal]108
$OperatingTariffBenefit = [decimal]10
$ReportedCfo = [decimal]1958
$Capex = [decimal]257

$testPrice = [decimal]100
for ($year = 0; $year -lt 2; $year++) { $testPrice *= [decimal]1.10 }
if ($testPrice -ne [decimal]121 -or [decimal]1 / 4 -ne [decimal]0.25) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal arithmetic check passed: 100 at 10% for two periods = $testPrice."

$derived = foreach ($row in $Annual) {
    $operatingIncome = [decimal]$row.Gross - [decimal]$row.Sga - [decimal]$row.Engineering - [decimal]$row.Impairment
    $workingCapital = [decimal]0
    foreach ($change in $row.WcCash) { $workingCapital -= [decimal]$change }
    [pscustomobject]@{
        Year = $row.Year
        OperatingIncome = $operatingIncome
        MarginPct = [decimal]::Round(100 * $operatingIncome / [decimal]$row.Sales, 2)
        DA = [decimal]$row.Dep + [decimal]$row.Amort
        WorkingCapitalInvestment = $workingCapital
    }
}
$derived | Format-Table -AutoSize
$euroPrincipalUsd = $NewNotesEur * $EcbUsdPerEur
$euroProceedsUsd = $ProceedsEur * $EcbUsdPerEur
[pscustomobject]@{
    DilutedSharesMillions = $BasicShares + $RecentOptionDilution
    SeptemberNetDebt = $ReportedDebt - $ReportedCash
    RevolverHeadroomAfterCP = $Revolver - $CommercialPaper
    NonUsHeadroomBeforeSmallBorrowings = $NonUsFacilities - $NonUsLettersOfCredit
    NewNotesUsd = $euroPrincipalUsd
    NewProceedsUsd = $euroProceedsUsd
    AnnualCouponUsd = $euroPrincipalUsd * $NoteCoupon
    IssuanceOnlyGrossDebt = $ReportedDebt + $euroPrincipalUsd
    IssuanceOnlyCash = $ReportedCash + $euroProceedsUsd
    IssuanceOnlyNetDebt = $ReportedDebt + $euroPrincipalUsd - $ReportedCash - $euroProceedsUsd
    Fy26OperatingCoverage = [decimal]::Round($derived[-1].OperatingIncome / [decimal]$Annual[-1].Interest, 2)
    Fy26AdjustedEbitdaCoverage = [decimal]::Round($AdjustedEbitda / [decimal]$Annual[-1].Interest, 2)
    SalesBeforeCustomerRefund = [decimal]$Annual[-1].Sales + $CustomerRefundAccrual
    EnterpriseProfitBeforeTariffBenefit = $AdjustedEnterpriseProfit - $OperatingTariffBenefit
    FcfBeforeGrossTariffCash = $ReportedCfo - $Capex - $GrossRefundPlusInterest
} | Format-List
