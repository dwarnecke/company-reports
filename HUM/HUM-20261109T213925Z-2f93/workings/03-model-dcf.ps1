$ErrorActionPreference = 'Stop'

# Humana (HUM) Stage 03 model. All monetary amounts are USD millions except per-share values.
# Observation/valuation date and common constants.
[decimal]$Treasury10Y = 0.0486
[decimal]$ImpliedERP = 0.0420
[decimal]$R = $Treasury10Y + $ImpliedERP
[datetime]$ValuationDate = [datetime]'2026-11-09'
[decimal]$Shares = 121.83725
[decimal]$ExcessAssets = 28
[decimal]$OpeningDebt = 12504
[decimal]$OpeningCommonEquity = 18825
[decimal]$OpeningInvestedCapital = $OpeningDebt + $OpeningCommonEquity - $ExcessAssets
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$OpeningNWC = -8603
[decimal]$OpeningOtherOperatingAssets = $OpeningInvestedCapital - $OpeningNWC
[decimal]$OpeningInsuranceRevenue = 147625
[decimal]$OpeningIndividualMA = 6.4569
[decimal]$OpeningPatients = 0.6379
[decimal]$OpeningClinics = 399
[decimal]$CenterWellExternal2025 = 4816
[decimal]$TaxRate = 0.255
[decimal]$SBCRate = 0.0018
[decimal]$EquityLossRate = 0.0003

# Period 1 is the future 52/92 of 4Q26 plus 313/365 of calendar 2027.
[decimal]$StubFraction = [decimal]52 / [decimal]92
[decimal]$NextYearFraction = [decimal]313 / [decimal]365
[decimal]$FY26RevenueGuide = 160000
[decimal]$FY26InsuranceRevenueGuide = 155000
[decimal]$FY26CenterWellRevenueGuide = 25000
[decimal]$YTD26Revenue = 121670
[decimal]$YTD26InsuranceRevenue = 116282
[decimal]$YTD26CenterWellRevenue = 20047
[decimal]$FY26CapexGuide = 650
[decimal]$YTD26Capex = 390
[decimal]$FY26DandAEstimate = 760
[decimal]$YTD26DandA = 569
[decimal]$FY26AdjustedEPSGuide = 9.50
[decimal]$FY26DilutedShareGuide = 121
[decimal]$YTD26AdjustedPretax = 2814
[decimal]$YTD26Interest = 607
[decimal]$FY26InterestEstimate = 800
[decimal]$FY26InsuranceOIGuide = 0
[decimal]$YTD26InsuranceOI = 1952
[decimal]$FY26CenterWellOIGuide = 1550
[decimal]$YTD26CenterWellOI = 998

[decimal]$StubRevenue = ($FY26RevenueGuide - $YTD26Revenue) * $StubFraction
[decimal]$StubInsuranceRevenue = ($FY26InsuranceRevenueGuide - $YTD26InsuranceRevenue) * $StubFraction
[decimal]$StubCenterWellRevenue = ($FY26CenterWellRevenueGuide - $YTD26CenterWellRevenue) * $StubFraction
[decimal]$StubCapex = ($FY26CapexGuide - $YTD26Capex) * $StubFraction
[decimal]$StubDandA = ($FY26DandAEstimate - $YTD26DandA) * $StubFraction
[decimal]$FY26AdjustedPretaxGuide = ($FY26AdjustedEPSGuide * $FY26DilutedShareGuide) / (1 - $TaxRate)
[decimal]$FY26AdjustedOI = $FY26AdjustedPretaxGuide + $FY26InterestEstimate
[decimal]$YTD26AdjustedOI = $YTD26AdjustedPretax + $YTD26Interest
[decimal]$StubConsolidatedOI = ($FY26AdjustedOI - $YTD26AdjustedOI) * $StubFraction
[decimal]$StubInsuranceOI = ($FY26InsuranceOIGuide - $YTD26InsuranceOI) * $StubFraction
[decimal]$StubCenterWellOI = ($FY26CenterWellOIGuide - $YTD26CenterWellOI) * $StubFraction
[decimal]$StubCorporateOI = $StubConsolidatedOI - $StubInsuranceOI - $StubCenterWellOI
[decimal]$StubInterest = ($FY26InterestEstimate - $YTD26Interest) * $StubFraction

function D([double]$Value) { return [decimal]$Value }
function New-DecimalArray([double[]]$Values) { return [decimal[]]($Values | ForEach-Object { [decimal]$_ }) }

function Get-InsuranceGrowth([decimal]$MembershipGrowth, [decimal]$PriceMixGrowth, [decimal]$OtherGrowth) {
    [decimal]$IndividualGrowth = (1 + $MembershipGrowth) * (1 + $PriceMixGrowth) - 1
    return ([decimal]0.70 * $IndividualGrowth) + ([decimal]0.30 * $OtherGrowth)
}

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$Factor = 1
    for ($i = 1; $i -le $Period; $i++) { $Factor = $Factor * (1 + $Rate) }
    return $Factor
}

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated engine'; Probability=[decimal]0.15; TerminalGrowth=[decimal]0.030; EventPeriod=0
        MembershipGrowth=New-DecimalArray @(0.030,0.030,0.030,0.025,0.025,0.020,0.020,0.018,0.015,0.015)
        PriceMixGrowth=New-DecimalArray @(0.050,0.045,0.040,0.038,0.035,0.033,0.032,0.030,0.030,0.028)
        OtherInsuranceGrowth=New-DecimalArray @(0.030,0.030,0.030,0.028,0.025,0.025,0.023,0.022,0.022,0.020)
        PatientGrowth=New-DecimalArray @(0.120,0.100,0.080,0.070,0.060,0.050,0.040,0.040,0.035,0.030)
        ClinicGrowth=New-DecimalArray @(0.080,0.070,0.060,0.050,0.040,0.030,0.025,0.020,0.015,0.010)
        OtherCenterWellGrowth=New-DecimalArray @(0.090,0.080,0.070,0.060,0.050,0.045,0.040,0.035,0.032,0.030)
        ExternalGrowth=New-DecimalArray @(0.000,0.100,0.090,0.080,0.070,0.060,0.050,0.045,0.040,0.035)
        ExternalP1=[decimal]6500
        EliminationRatio=New-DecimalArray @(0.780,0.760,0.740,0.720,0.700,0.685,0.675,0.665,0.655,0.650)
        InsuranceMargin=New-DecimalArray @(0.020,0.036,0.032,0.031,0.030,0.030,0.030,0.030,0.030,0.030)
        CenterWellMargin=New-DecimalArray @(0.058,0.065,0.070,0.073,0.075,0.075,0.075,0.075,0.075,0.075)
        CorporateMargin=New-DecimalArray @(-0.002,-0.002,-0.002,-0.002,-0.002,-0.002,-0.002,-0.002,-0.002,-0.002)
        CapexRatio=New-DecimalArray @(0.0045,0.0055,0.0058,0.0060,0.0060,0.0060,0.0060,0.0060,0.0060,0.0060)
        DandARatio=New-DecimalArray @(0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050)
        NWCRatio=New-DecimalArray @(-0.052,-0.052,-0.052,-0.0515,-0.051,-0.051,-0.0505,-0.0505,-0.050,-0.050)
        RegulatoryCapitalRate=[decimal]0.098; CenterWellReinvestRate=New-DecimalArray @(0.010,0.010,0.010,0.012,0.015,0.020,0.023,0.035,0.042,0.047)
        InterestRate=New-DecimalArray @(0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
        Calendar2027TaxBenefit=$true; TerminalMoat='Outcome-dependent scale cost advantage and distribution/ecosystem control'
    },
    [pscustomobject]@{
        ID='O2'; Name='Pricing recovery'; Probability=[decimal]0.52; TerminalGrowth=[decimal]0.025; EventPeriod=0
        MembershipGrowth=New-DecimalArray @(0.015,0.010,0.010,0.010,0.008,0.008,0.007,0.005,0.005,0.005)
        PriceMixGrowth=New-DecimalArray @(0.045,0.040,0.035,0.032,0.030,0.028,0.027,0.025,0.025,0.023)
        OtherInsuranceGrowth=New-DecimalArray @(0.025,0.025,0.023,0.022,0.020,0.020,0.020,0.018,0.018,0.018)
        PatientGrowth=New-DecimalArray @(0.080,0.060,0.050,0.040,0.035,0.030,0.030,0.025,0.025,0.020)
        ClinicGrowth=New-DecimalArray @(0.040,0.030,0.025,0.020,0.015,0.015,0.010,0.010,0.005,0.005)
        OtherCenterWellGrowth=New-DecimalArray @(0.060,0.050,0.040,0.035,0.030,0.028,0.025,0.025,0.023,0.020)
        ExternalGrowth=New-DecimalArray @(0.000,0.060,0.050,0.040,0.030,0.030,0.025,0.025,0.020,0.020)
        ExternalP1=[decimal]6200
        EliminationRatio=New-DecimalArray @(0.790,0.780,0.770,0.760,0.750,0.740,0.735,0.730,0.725,0.720)
        InsuranceMargin=New-DecimalArray @(0.016,0.031,0.028,0.028,0.028,0.028,0.0275,0.0275,0.027,0.027)
        CenterWellMargin=New-DecimalArray @(0.054,0.058,0.062,0.063,0.064,0.065,0.065,0.065,0.065,0.065)
        CorporateMargin=New-DecimalArray @(-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025)
        CapexRatio=New-DecimalArray @(0.0042,0.0048,0.0050,0.0052,0.0053,0.0054,0.0055,0.0055,0.0055,0.0055)
        DandARatio=New-DecimalArray @(0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050)
        NWCRatio=New-DecimalArray @(-0.052,-0.052,-0.052,-0.0515,-0.051,-0.051,-0.0505,-0.0505,-0.050,-0.050)
        RegulatoryCapitalRate=[decimal]0.098; CenterWellReinvestRate=New-DecimalArray @(0.005,0.005,0.005,0.007,0.010,0.015,0.020,0.025,0.030,0.035)
        InterestRate=New-DecimalArray @(0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
        Calendar2027TaxBenefit=$true; TerminalMoat='Outcome-dependent scale cost advantage and regulatory standing'
    },
    [pscustomobject]@{
        ID='O3'; Name='Medical squeeze'; Probability=[decimal]0.23; TerminalGrowth=[decimal]0.015; EventPeriod=0
        MembershipGrowth=New-DecimalArray @(0.000,-0.010,-0.010,-0.010,0.000,0.000,0.000,0.000,0.000,0.000)
        PriceMixGrowth=New-DecimalArray @(0.040,0.030,0.025,0.020,0.020,0.018,0.018,0.015,0.015,0.015)
        OtherInsuranceGrowth=New-DecimalArray @(0.010,0.010,0.010,0.010,0.012,0.012,0.012,0.012,0.012,0.012)
        PatientGrowth=New-DecimalArray @(0.020,0.010,0.000,-0.010,0.000,0.000,0.000,0.000,0.000,0.000)
        ClinicGrowth=New-DecimalArray @(0.000,0.000,0.000,-0.010,0.000,0.000,0.000,0.000,0.000,0.000)
        OtherCenterWellGrowth=New-DecimalArray @(0.020,0.020,0.015,0.010,0.010,0.012,0.012,0.012,0.012,0.012)
        ExternalGrowth=New-DecimalArray @(0.000,0.020,0.015,0.010,0.010,0.010,0.010,0.010,0.010,0.010)
        ExternalP1=[decimal]5800
        EliminationRatio=New-DecimalArray @(0.800,0.795,0.790,0.785,0.780,0.780,0.775,0.770,0.765,0.760)
        InsuranceMargin=New-DecimalArray @(0.008,0.015,0.012,0.010,0.008,0.008,0.009,0.009,0.010,0.010)
        CenterWellMargin=New-DecimalArray @(0.045,0.050,0.048,0.045,0.043,0.043,0.045,0.045,0.045,0.045)
        CorporateMargin=New-DecimalArray @(-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035)
        CapexRatio=New-DecimalArray @(0.0040,0.0040,0.0042,0.0043,0.0044,0.0045,0.0045,0.0045,0.0045,0.0045)
        DandARatio=New-DecimalArray @(0.0050,0.0049,0.0048,0.0047,0.0046,0.0045,0.0045,0.0045,0.0045,0.0045)
        NWCRatio=New-DecimalArray @(-0.050,-0.050,-0.049,-0.048,-0.047,-0.047,-0.046,-0.046,-0.045,-0.045)
        RegulatoryCapitalRate=[decimal]0.098; CenterWellReinvestRate=New-DecimalArray @(0.0025,0.0025,0.0025,0.0025,0.0030,0.0035,0.0040,0.0045,0.0050,0.0060)
        InterestRate=New-DecimalArray @(0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
        Calendar2027TaxBenefit=$true; TerminalMoat='Outcome-dependent regulatory standing; no integration benefit credited'
    },
    [pscustomobject]@{
        ID='O4'; Name='Scale unwind'; Probability=[decimal]0.08; TerminalGrowth=[decimal]0.000; EventPeriod=0
        MembershipGrowth=New-DecimalArray @(-0.080,-0.080,-0.060,-0.050,-0.030,-0.020,-0.010,0.000,0.000,0.000)
        PriceMixGrowth=New-DecimalArray @(0.030,0.020,0.020,0.015,0.015,0.010,0.010,0.010,0.010,0.010)
        OtherInsuranceGrowth=New-DecimalArray @(-0.020,-0.020,-0.010,0.000,0.000,0.010,0.010,0.010,0.010,0.010)
        PatientGrowth=New-DecimalArray @(-0.080,-0.100,-0.100,-0.080,-0.050,-0.030,-0.020,0.000,0.000,0.000)
        ClinicGrowth=New-DecimalArray @(-0.100,-0.100,-0.100,-0.050,-0.030,-0.020,-0.010,0.000,0.000,0.000)
        OtherCenterWellGrowth=New-DecimalArray @(-0.030,-0.050,-0.050,-0.030,-0.010,0.000,0.000,0.000,0.000,0.000)
        ExternalGrowth=New-DecimalArray @(0.000,-0.080,-0.080,-0.050,-0.030,-0.020,-0.010,0.000,0.000,0.000)
        ExternalP1=[decimal]5200
        EliminationRatio=New-DecimalArray @(0.820,0.820,0.815,0.810,0.805,0.800,0.800,0.800,0.800,0.800)
        InsuranceMargin=New-DecimalArray @(-0.003,-0.005,-0.005,0.000,0.005,0.008,0.010,0.012,0.012,0.012)
        CenterWellMargin=New-DecimalArray @(0.020,0.010,-0.020,-0.020,0.000,0.010,0.020,0.030,0.030,0.030)
        CorporateMargin=New-DecimalArray @(-0.006,-0.006,-0.006,-0.005,-0.005,-0.0045,-0.004,-0.004,-0.004,-0.004)
        CapexRatio=New-DecimalArray @(0.0030,0.0025,0.0025,0.0025,0.0030,0.0032,0.0035,0.0035,0.0035,0.0035)
        DandARatio=New-DecimalArray @(0.0050,0.0048,0.0045,0.0042,0.0040,0.0038,0.0037,0.0036,0.0035,0.0035)
        NWCRatio=New-DecimalArray @(-0.048,-0.040,-0.030,-0.025,-0.022,-0.020,-0.020,-0.020,-0.020,-0.020)
        RegulatoryCapitalRate=[decimal]0.098; CenterWellReinvestRate=New-DecimalArray @(0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000)
        InterestRate=New-DecimalArray @(0.075,0.075,0.075,0.075,0.075,0.075,0.075,0.075,0.075,0.075)
        Calendar2027TaxBenefit=$false; TerminalMoat='No excess-return moat credited after scale loss'
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital failure'; Probability=[decimal]0.02; TerminalGrowth=[decimal]0.000; EventPeriod=2
        MembershipGrowth=New-DecimalArray @(-0.100,-0.150,0,0,0,0,0,0,0,0)
        PriceMixGrowth=New-DecimalArray @(0.020,0.000,0,0,0,0,0,0,0,0)
        OtherInsuranceGrowth=New-DecimalArray @(-0.050,-0.100,0,0,0,0,0,0,0,0)
        PatientGrowth=New-DecimalArray @(-0.100,-0.150,0,0,0,0,0,0,0,0)
        ClinicGrowth=New-DecimalArray @(-0.100,-0.150,0,0,0,0,0,0,0,0)
        OtherCenterWellGrowth=New-DecimalArray @(-0.080,-0.150,0,0,0,0,0,0,0,0)
        ExternalGrowth=New-DecimalArray @(0.000,-0.150,0,0,0,0,0,0,0,0)
        ExternalP1=[decimal]5000
        EliminationRatio=New-DecimalArray @(0.820,0.820,0,0,0,0,0,0,0,0)
        InsuranceMargin=New-DecimalArray @(-0.015,-0.030,0,0,0,0,0,0,0,0)
        CenterWellMargin=New-DecimalArray @(0.000,-0.050,0,0,0,0,0,0,0,0)
        CorporateMargin=New-DecimalArray @(-0.010,-0.015,0,0,0,0,0,0,0,0)
        CapexRatio=New-DecimalArray @(0.0025,0.0015,0,0,0,0,0,0,0,0)
        DandARatio=New-DecimalArray @(0.0050,0.0045,0,0,0,0,0,0,0,0)
        NWCRatio=New-DecimalArray @(-0.045,-0.020,0,0,0,0,0,0,0,0)
        RegulatoryCapitalRate=[decimal]0.098; CenterWellReinvestRate=New-DecimalArray @(0,0,0,0,0,0,0,0,0,0)
        InterestRate=New-DecimalArray @(0.100,0.120,0,0,0,0,0,0,0,0)
        Calendar2027TaxBenefit=$false; TerminalMoat='No terminal business; common recovery is zero judgment'
    }
)

function Get-Tax([decimal]$Pretax, [bool]$AllowLossBenefit) {
    if (($Pretax -ge 0) -or $AllowLossBenefit) { return $Pretax * $TaxRate }
    return [decimal]0
}

function Build-Outcome($Outcome) {
    $Rows = @()
    [decimal]$Debt = $OpeningDebt
    [decimal]$IC = $OpeningInvestedCapital
    [decimal]$NWC = $OpeningNWC
    [decimal]$OtherOperatingAssets = $OpeningOtherOperatingAssets
    [decimal]$InsuranceRevenue = 0
    [decimal]$CenterWellRevenue = 0
    [decimal]$Revenue = 0
    [decimal]$IndividualMA = $OpeningIndividualMA
    [decimal]$Patients = $OpeningPatients
    [decimal]$Clinics = $OpeningClinics
    [decimal]$ExternalRevenue = $Outcome.ExternalP1
    [decimal]$PriorInsuranceRevenue = $OpeningInsuranceRevenue

    for ($i=0; $i -lt 10; $i++) {
        $Period = $i + 1
        $EndDate = $ValuationDate.AddYears($Period).ToString('yyyy-MM-dd')
        if (($Outcome.EventPeriod -gt 0) -and ($Period -gt $Outcome.EventPeriod)) {
            $Rows += [pscustomobject]@{
                Period=$Period; EndDate=$EndDate; InsuranceRevenue=[decimal]0; CenterWellRevenue=[decimal]0; Eliminations=[decimal]0; Revenue=[decimal]0
                IndividualMA=[decimal]0; Patients=[decimal]0; Clinics=[decimal]0; ExternalRevenue=[decimal]0
                InsuranceMargin=[decimal]0; CenterWellMargin=[decimal]0; OperatingIncome=[decimal]0; Interest=[decimal]0; Pretax=[decimal]0; Tax=[decimal]0; NetIncomeCommon=[decimal]0
                SBC=[decimal]0; DandA=[decimal]0; Capex=[decimal]0; NWC=[decimal]0; WCInvestment=[decimal]0; RegulatoryCapitalInvestment=[decimal]0
                CenterWellReinvestment=[decimal]0; OtherReinvestment=[decimal]0; NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0; OwnerCashMargin=[decimal]0
                OtherOperatingAssets=[decimal]0; InvestedCapital=[decimal]0; Debt=[decimal]0; CommonOperatingCapital=[decimal]0; DiscountFactor=(Get-DiscountFactor $R $Period); PV=[decimal]0
            }
            continue
        }

        [decimal]$InsuranceGrowth = Get-InsuranceGrowth $Outcome.MembershipGrowth[$i] $Outcome.PriceMixGrowth[$i] $Outcome.OtherInsuranceGrowth[$i]
        [decimal]$CenterWellGrowth = ([decimal]0.30 * $Outcome.PatientGrowth[$i]) + ([decimal]0.70 * $Outcome.OtherCenterWellGrowth[$i])
        [decimal]$InsuranceOI = 0
        [decimal]$CenterWellOI = 0
        [decimal]$CorporateOI = 0
        [decimal]$DandA = 0
        [decimal]$Capex = 0

        if ($Period -eq 1) {
            [decimal]$Calendar2027Insurance = $FY26InsuranceRevenueGuide * (1 + $InsuranceGrowth)
            [decimal]$Calendar2027CenterWell = $FY26CenterWellRevenueGuide * (1 + $CenterWellGrowth)
            [decimal]$Calendar2027Eliminations = $Calendar2027CenterWell * $Outcome.EliminationRatio[$i]
            [decimal]$Calendar2027Revenue = $Calendar2027Insurance + $Calendar2027CenterWell - $Calendar2027Eliminations
            $InsuranceRevenue = $StubInsuranceRevenue + ($Calendar2027Insurance * $NextYearFraction)
            $CenterWellRevenue = $StubCenterWellRevenue + ($Calendar2027CenterWell * $NextYearFraction)
            [decimal]$Eliminations = ($StubInsuranceRevenue + $StubCenterWellRevenue - $StubRevenue) + ($Calendar2027Eliminations * $NextYearFraction)
            $Revenue = $StubRevenue + ($Calendar2027Revenue * $NextYearFraction)
            $InsuranceOI = $StubInsuranceOI + ($Calendar2027Insurance * $Outcome.InsuranceMargin[$i] * $NextYearFraction)
            $CenterWellOI = $StubCenterWellOI + ($Calendar2027CenterWell * $Outcome.CenterWellMargin[$i] * $NextYearFraction)
            $CorporateOI = $StubCorporateOI + ($Calendar2027Revenue * $Outcome.CorporateMargin[$i] * $NextYearFraction)
            $DandA = $StubDandA + ($Calendar2027Revenue * $Outcome.DandARatio[$i] * $NextYearFraction)
            $Capex = $StubCapex + ($Calendar2027Revenue * $Outcome.CapexRatio[$i] * $NextYearFraction)
            $IndividualMA = $OpeningIndividualMA * (1 + $Outcome.MembershipGrowth[$i])
            $Patients = $OpeningPatients * (1 + $Outcome.PatientGrowth[$i])
            $Clinics = $OpeningClinics * (1 + $Outcome.ClinicGrowth[$i])
        } else {
            $InsuranceRevenue = $InsuranceRevenue * (1 + $InsuranceGrowth)
            $CenterWellRevenue = $CenterWellRevenue * (1 + $CenterWellGrowth)
            [decimal]$Eliminations = $CenterWellRevenue * $Outcome.EliminationRatio[$i]
            $Revenue = $InsuranceRevenue + $CenterWellRevenue - $Eliminations
            $InsuranceOI = $InsuranceRevenue * $Outcome.InsuranceMargin[$i]
            $CenterWellOI = $CenterWellRevenue * $Outcome.CenterWellMargin[$i]
            $CorporateOI = $Revenue * $Outcome.CorporateMargin[$i]
            $DandA = $Revenue * $Outcome.DandARatio[$i]
            $Capex = $Revenue * $Outcome.CapexRatio[$i]
            $IndividualMA = $IndividualMA * (1 + $Outcome.MembershipGrowth[$i])
            $Patients = $Patients * (1 + $Outcome.PatientGrowth[$i])
            $Clinics = $Clinics * (1 + $Outcome.ClinicGrowth[$i])
            $ExternalRevenue = $ExternalRevenue * (1 + $Outcome.ExternalGrowth[$i])
        }

        [decimal]$OperatingIncome = $InsuranceOI + $CenterWellOI + $CorporateOI
        [decimal]$Interest = if ($Period -eq 1) { $StubInterest + ($Debt * $Outcome.InterestRate[$i] * $NextYearFraction) } else { $Debt * $Outcome.InterestRate[$i] }
        [decimal]$Pretax = $OperatingIncome - $Interest
        [decimal]$Tax = Get-Tax $Pretax $Outcome.Calendar2027TaxBenefit
        [decimal]$EquityLoss = $Revenue * $EquityLossRate
        [decimal]$NetIncomeCommon = $Pretax - $Tax - $EquityLoss
        [decimal]$SBC = $Revenue * $SBCRate
        [decimal]$EndingNWC = $Revenue * $Outcome.NWCRatio[$i]
        [decimal]$WCInvestment = $EndingNWC - $NWC
        [decimal]$RegulatoryCapitalInvestment = ($InsuranceRevenue - $PriorInsuranceRevenue) * $Outcome.RegulatoryCapitalRate
        [decimal]$CenterWellReinvestment = $CenterWellRevenue * $Outcome.CenterWellReinvestRate[$i]
        [decimal]$OtherReinvestment = $RegulatoryCapitalInvestment + $CenterWellReinvestment
        [decimal]$NetInvestment = $Capex - $DandA + $WCInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = $L * $NetInvestment
        [decimal]$OwnerCash = $NetIncomeCommon + $DandA - $Capex - $WCInvestment - $OtherReinvestment + $NetBorrowing
        [decimal]$OtherOperatingAssetsEnd = $OtherOperatingAssets + $Capex - $DandA + $OtherReinvestment
        [decimal]$InvestedCapitalEnd = $EndingNWC + $OtherOperatingAssetsEnd
        [decimal]$DebtEnd = $Debt + $NetBorrowing
        [decimal]$CommonOperatingCapital = $InvestedCapitalEnd - $DebtEnd
        [decimal]$DiscountFactor = Get-DiscountFactor $R $Period
        [decimal]$PV = $OwnerCash / $DiscountFactor
        [decimal]$OwnerCashMargin = if ($Revenue -ne 0) { $OwnerCash / $Revenue } else { 0 }

        $Rows += [pscustomobject]@{
            Period=$Period; EndDate=$EndDate; InsuranceRevenue=$InsuranceRevenue; CenterWellRevenue=$CenterWellRevenue; Eliminations=$Eliminations; Revenue=$Revenue
            IndividualMA=$IndividualMA; Patients=$Patients; Clinics=$Clinics; ExternalRevenue=$ExternalRevenue
            InsuranceMargin=($InsuranceOI/$InsuranceRevenue); CenterWellMargin=($CenterWellOI/$CenterWellRevenue); OperatingIncome=$OperatingIncome; Interest=$Interest; Pretax=$Pretax; Tax=$Tax; NetIncomeCommon=$NetIncomeCommon
            SBC=$SBC; DandA=$DandA; Capex=$Capex; NWC=$EndingNWC; WCInvestment=$WCInvestment; RegulatoryCapitalInvestment=$RegulatoryCapitalInvestment
            CenterWellReinvestment=$CenterWellReinvestment; OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; OwnerCashMargin=$OwnerCashMargin
            OtherOperatingAssets=$OtherOperatingAssetsEnd; InvestedCapital=$InvestedCapitalEnd; Debt=$DebtEnd; CommonOperatingCapital=$CommonOperatingCapital; DiscountFactor=$DiscountFactor; PV=$PV
        }

        $PriorInsuranceRevenue = $InsuranceRevenue
        $NWC = $EndingNWC
        $OtherOperatingAssets = $OtherOperatingAssetsEnd
        $IC = $InvestedCapitalEnd
        $Debt = $DebtEnd
    }

    [decimal]$PVExplicit = ($Rows | Measure-Object -Property PV -Sum).Sum
    [decimal]$TerminalOCF = 0
    [decimal]$TerminalRevenue = 0
    [decimal]$TerminalOperatingIncome = 0
    [decimal]$TerminalNopat = 0
    [decimal]$TerminalNetInvestment = 0
    [decimal]$TerminalReinvestmentRate = 0
    [decimal]$TerminalRONC = 0
    [decimal]$TerminalROIC = 0
    [decimal]$PVTerminal = 0
    [decimal]$PreFadePVTerminal = 0

    if ($Outcome.EventPeriod -eq 0) {
        $Last = $Rows[9]
        [decimal]$G = $Outcome.TerminalGrowth
        [decimal]$TerminalInsuranceRevenue = $Last.InsuranceRevenue * (1 + $G)
        [decimal]$TerminalCenterWellRevenue = $Last.CenterWellRevenue * (1 + $G)
        $TerminalRevenue = $Last.Revenue * (1 + $G)
        $TerminalOperatingIncome = ($TerminalInsuranceRevenue * $Outcome.InsuranceMargin[9]) + ($TerminalCenterWellRevenue * $Outcome.CenterWellMargin[9]) + ($TerminalRevenue * $Outcome.CorporateMargin[9])
        [decimal]$TerminalInterest = $Last.Debt * $Outcome.InterestRate[9]
        [decimal]$TerminalPretax = $TerminalOperatingIncome - $TerminalInterest
        [decimal]$TerminalTax = Get-Tax $TerminalPretax $Outcome.Calendar2027TaxBenefit
        [decimal]$TerminalNetIncome = $TerminalPretax - $TerminalTax - ($TerminalRevenue * $EquityLossRate)
        [decimal]$TerminalDandA = $TerminalRevenue * $Outcome.DandARatio[9]
        [decimal]$TerminalCapex = $TerminalRevenue * $Outcome.CapexRatio[9]
        [decimal]$TerminalNWC = $TerminalRevenue * $Outcome.NWCRatio[9]
        [decimal]$TerminalWCInvestment = $TerminalNWC - $Last.NWC
        [decimal]$TerminalOtherReinvestment = (($TerminalInsuranceRevenue - $Last.InsuranceRevenue) * $Outcome.RegulatoryCapitalRate) + ($TerminalCenterWellRevenue * $Outcome.CenterWellReinvestRate[9])
        $TerminalNetInvestment = $TerminalCapex - $TerminalDandA + $TerminalWCInvestment + $TerminalOtherReinvestment
        [decimal]$TerminalNetBorrowing = $L * $TerminalNetInvestment
        $TerminalOCF = $TerminalNetIncome + $TerminalDandA - $TerminalCapex - $TerminalWCInvestment - $TerminalOtherReinvestment + $TerminalNetBorrowing
        $TerminalNopat = $TerminalOperatingIncome * (1 - $TaxRate)
        if ($TerminalNopat -ne 0) { $TerminalReinvestmentRate = $TerminalNetInvestment / $TerminalNopat }
        if ($TerminalReinvestmentRate -ne 0) { $TerminalRONC = $G / $TerminalReinvestmentRate }
        [decimal]$Period10Nopat = $Last.OperatingIncome * (1 - $TaxRate)
        if ($TerminalNetInvestment -ne 0) { $TerminalROIC = ($TerminalNopat - $Period10Nopat) / $TerminalNetInvestment }
        [decimal]$TerminalValue = $TerminalOCF / ($R - $G)
        $PVTerminal = $TerminalValue / $Last.DiscountFactor

        # Sensitivity: hold period-5 operating and reinvestment ratios through the terminal year.
        [int]$p = 4
        [decimal]$PreFadeOI = ($TerminalInsuranceRevenue * $Outcome.InsuranceMargin[$p]) + ($TerminalCenterWellRevenue * $Outcome.CenterWellMargin[$p]) + ($TerminalRevenue * $Outcome.CorporateMargin[$p])
        [decimal]$PreFadePretax = $PreFadeOI - $TerminalInterest
        [decimal]$PreFadeTax = Get-Tax $PreFadePretax $Outcome.Calendar2027TaxBenefit
        [decimal]$PreFadeNI = $PreFadePretax - $PreFadeTax - ($TerminalRevenue * $EquityLossRate)
        [decimal]$PreFadeDandA = $TerminalRevenue * $Outcome.DandARatio[$p]
        [decimal]$PreFadeCapex = $TerminalRevenue * $Outcome.CapexRatio[$p]
        [decimal]$PreFadeNWC = $TerminalRevenue * $Outcome.NWCRatio[$p]
        [decimal]$PreFadeWCInvestment = $PreFadeNWC - $Last.NWC
        [decimal]$PreFadeOther = (($TerminalInsuranceRevenue - $Last.InsuranceRevenue) * $Outcome.RegulatoryCapitalRate) + ($TerminalCenterWellRevenue * $Outcome.CenterWellReinvestRate[$p])
        [decimal]$PreFadeNetInvestment = $PreFadeCapex - $PreFadeDandA + $PreFadeWCInvestment + $PreFadeOther
        [decimal]$PreFadeOCF = $PreFadeNI + $PreFadeDandA - $PreFadeCapex - $PreFadeWCInvestment - $PreFadeOther + ($L * $PreFadeNetInvestment)
        $PreFadePVTerminal = ($PreFadeOCF / ($R - $G)) / $Last.DiscountFactor
    }

    [decimal]$UnflooredEquity = $PVExplicit + $PVTerminal + $ExcessAssets
    [decimal]$EquityValue = [decimal][math]::Max([double]$UnflooredEquity, 0)
    [decimal]$PerShare = $EquityValue / $Shares
    [decimal]$UnflooredPerShare = $UnflooredEquity / $Shares
    [decimal]$PreFadePerShare = if ($Outcome.EventPeriod -eq 0) { ($PVExplicit + $PreFadePVTerminal + $ExcessAssets) / $Shares } else { $PerShare }

    # Net-borrowing-zero sensitivity: keep debt at the current balance and recalculate interest, tax and owner cash.
    [decimal]$PVZeroBorrowing = 0
    foreach ($Row in $Rows) {
        if ($Row.Revenue -eq 0) { continue }
        [int]$j = $Row.Period - 1
        [decimal]$ZeroInterest = if ($Row.Period -eq 1) { $StubInterest + ($OpeningDebt * $Outcome.InterestRate[$j] * $NextYearFraction) } else { $OpeningDebt * $Outcome.InterestRate[$j] }
        [decimal]$ZeroPretax = $Row.OperatingIncome - $ZeroInterest
        [decimal]$ZeroTax = Get-Tax $ZeroPretax $Outcome.Calendar2027TaxBenefit
        [decimal]$ZeroNI = $ZeroPretax - $ZeroTax - ($Row.Revenue * $EquityLossRate)
        [decimal]$ZeroOCF = $ZeroNI + $Row.DandA - $Row.Capex - $Row.WCInvestment - $Row.OtherReinvestment
        $PVZeroBorrowing += $ZeroOCF / $Row.DiscountFactor
    }
    [decimal]$PVZeroTerminal = 0
    if ($Outcome.EventPeriod -eq 0) {
        $Last = $Rows[9]
        [decimal]$G = $Outcome.TerminalGrowth
        [decimal]$ZeroTerminalInterest = $OpeningDebt * $Outcome.InterestRate[9]
        [decimal]$ZeroTerminalPretax = $TerminalOperatingIncome - $ZeroTerminalInterest
        [decimal]$ZeroTerminalTax = Get-Tax $ZeroTerminalPretax $Outcome.Calendar2027TaxBenefit
        [decimal]$ZeroTerminalNI = $ZeroTerminalPretax - $ZeroTerminalTax - ($TerminalRevenue * $EquityLossRate)
        [decimal]$ZeroTerminalOCF = $ZeroTerminalNI - $TerminalNetInvestment
        $PVZeroTerminal = ($ZeroTerminalOCF / ($R - $G)) / $Last.DiscountFactor
    }
    [decimal]$ZeroBorrowingUnfloored = $PVZeroBorrowing + $PVZeroTerminal + $ExcessAssets
    [decimal]$ZeroBorrowingPerShare = ([decimal][math]::Max([double]$ZeroBorrowingUnfloored,0)) / $Shares

    function Get-ValueAtRate([decimal]$TestRate) {
        [decimal]$Explicit = 0
        foreach ($Row in $Rows) {
            [decimal]$Factor = Get-DiscountFactor $TestRate $Row.Period
            $Explicit += $Row.OwnerCash / $Factor
        }
        [decimal]$Term = 0
        if ($Outcome.EventPeriod -eq 0) {
            [decimal]$Factor10 = Get-DiscountFactor $TestRate 10
            $Term = ($TerminalOCF / ($TestRate - $Outcome.TerminalGrowth)) / $Factor10
        }
        [decimal]$Value = $Explicit + $Term + $ExcessAssets
        return ([decimal][math]::Max([double]$Value,0)) / $Shares
    }

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$Rows; TerminalGrowth=$Outcome.TerminalGrowth
        PVExplicit=$PVExplicit; PVTerminal=$PVTerminal; UnflooredEquity=$UnflooredEquity; EquityValue=$EquityValue; PerShare=$PerShare; UnflooredPerShare=$UnflooredPerShare
        ZeroBorrowingPerShare=$ZeroBorrowingPerShare; ZeroBorrowingUnfloored=$ZeroBorrowingUnfloored; PreFadePerShare=$PreFadePerShare
        RateMinus100=(Get-ValueAtRate ($R-[decimal]0.01)); RatePlus100=(Get-ValueAtRate ($R+[decimal]0.01))
        TerminalRevenue=$TerminalRevenue; TerminalOperatingIncome=$TerminalOperatingIncome; TerminalNopat=$TerminalNopat; TerminalNetInvestment=$TerminalNetInvestment
        TerminalReinvestmentRate=$TerminalReinvestmentRate; TerminalRONC=$TerminalRONC; TerminalROIC=$TerminalROIC; TerminalOCF=$TerminalOCF; TerminalMoat=$Outcome.TerminalMoat
    }
}

$Results = @($Outcomes | ForEach-Object { Build-Outcome $_ })

"CONSTANTS"
[pscustomobject]@{Treasury10Y=$Treasury10Y; ImpliedERP=$ImpliedERP; R=$R; ValuationDate=$ValuationDate.ToString('yyyy-MM-dd'); Shares=$Shares; ExcessAssets=$ExcessAssets; OpeningDebt=$OpeningDebt; OpeningInvestedCapital=$OpeningInvestedCapital; L=$L} | Format-List

foreach ($Result in $Results) {
    "`n$($Result.ID) $($Result.Name) -- INCOME AND SEGMENT DRIVERS"
    $Result.Rows | Select-Object Period,EndDate,
        @{n='InsRev';e={[math]::Round([double]$_.InsuranceRevenue,1)}},@{n='CWRev';e={[math]::Round([double]$_.CenterWellRevenue,1)}},@{n='Revenue';e={[math]::Round([double]$_.Revenue,1)}},
        @{n='MA_m';e={[math]::Round([double]$_.IndividualMA,3)}},@{n='Patients_m';e={[math]::Round([double]$_.Patients,3)}},@{n='CWExtRev';e={[math]::Round([double]$_.ExternalRevenue,1)}},
        @{n='InsMarginPct';e={[math]::Round([double]($_.InsuranceMargin*100),2)}},@{n='CWMarginPct';e={[math]::Round([double]($_.CenterWellMargin*100),2)}},
        @{n='OpIncome';e={[math]::Round([double]$_.OperatingIncome,1)}},@{n='Interest';e={[math]::Round([double]$_.Interest,1)}},@{n='Pretax';e={[math]::Round([double]$_.Pretax,1)}},@{n='Tax';e={[math]::Round([double]$_.Tax,1)}},@{n='NICommon';e={[math]::Round([double]$_.NetIncomeCommon,1)}} | Format-Table -AutoSize

    "$($Result.ID) OWNER CASH FLOW AND OPERATING BALANCE SHEET"
    $Result.Rows | Select-Object Period,EndDate,
        @{n='NICommon';e={[math]::Round([double]$_.NetIncomeCommon,1)}},@{n='DandA';e={[math]::Round([double]$_.DandA,1)}},@{n='Capex';e={[math]::Round([double]$_.Capex,1)}},
        @{n='WCInv';e={[math]::Round([double]$_.WCInvestment,1)}},@{n='OtherReinv';e={[math]::Round([double]$_.OtherReinvestment,1)}},@{n='NetBorrow';e={[math]::Round([double]$_.NetBorrowing,1)}},
        @{n='OwnerCash';e={[math]::Round([double]$_.OwnerCash,1)}},@{n='OCFMarginPct';e={[math]::Round([double]($_.OwnerCashMargin*100),2)}},
        @{n='NWC';e={[math]::Round([double]$_.NWC,1)}},@{n='OtherOpAssets';e={[math]::Round([double]$_.OtherOperatingAssets,1)}},@{n='IC';e={[math]::Round([double]$_.InvestedCapital,1)}},
        @{n='Debt';e={[math]::Round([double]$_.Debt,1)}},@{n='CommonOpCap';e={[math]::Round([double]$_.CommonOperatingCapital,1)}},@{n='PV';e={[math]::Round([double]$_.PV,1)}} | Format-Table -AutoSize

    "$($Result.ID) TERMINAL AND VALUE"
    [pscustomobject]@{
        TerminalGrowthPct=[math]::Round([double]($Result.TerminalGrowth*100),2); TerminalRevenue=[math]::Round([double]$Result.TerminalRevenue,1)
        TerminalNetInvestment=[math]::Round([double]$Result.TerminalNetInvestment,1); ReinvestmentRatePct=[math]::Round([double]($Result.TerminalReinvestmentRate*100),2)
        ImpliedRONCPct=[math]::Round([double]($Result.TerminalRONC*100),2); BalanceSheetROICPct=[math]::Round([double]($Result.TerminalROIC*100),2)
        PVExplicit=[math]::Round([double]$Result.PVExplicit,1); PVTerminal=[math]::Round([double]$Result.PVTerminal,1); UnflooredEquity=[math]::Round([double]$Result.UnflooredEquity,1)
        PerShare=[math]::Round([double]$Result.PerShare,2); ZeroBorrowPerShare=[math]::Round([double]$Result.ZeroBorrowingPerShare,2); PreFadePerShare=[math]::Round([double]$Result.PreFadePerShare,2)
        RMinus100PerShare=[math]::Round([double]$Result.RateMinus100,2); RPlus100PerShare=[math]::Round([double]$Result.RatePlus100,2)
    } | Format-List
}

"`nPARTITION TESTS"
foreach ($Result in $Results) {
    [int]$LowOwnerCashCount = 0
    [int]$HighOwnerCashCount = 0
    [bool]$PriorLowMembership = $false
    "$($Result.ID) tests"
    $TestRows = foreach ($Row in $Result.Rows) {
        [decimal]$ExternalThreshold = $CenterWellExternal2025
        for ($k=1; $k -le ($Row.Period+1); $k++) { $ExternalThreshold = $ExternalThreshold * [decimal]1.06 }
        [bool]$LowMembership = $Row.IndividualMA -gt 0 -and $Row.IndividualMA -lt ($OpeningIndividualMA*[decimal]0.80)
        [bool]$ConfirmScale = (($Row.Patients -gt 0 -and $Row.Patients -lt ($OpeningPatients*[decimal]0.90)) -or ($Row.Clinics -gt 0 -and $Row.Clinics -lt ($OpeningClinics*[decimal]0.90)) -or ($Row.OwnerCashMargin -le [decimal]0.01))
        [int]$O4Pass = if ($Row.Period -ge 3 -and $LowMembership -and $PriorLowMembership -and $ConfirmScale) {1}else{0}
        if ($Row.Period -ge 4 -and $Row.OwnerCashMargin -le [decimal]0.01) { $LowOwnerCashCount++ }
        if ($Row.Period -ge 5 -and $Row.OwnerCashMargin -ge [decimal]0.021) { $HighOwnerCashCount++ }
        [int]$O1Milestone = if (($Row.Period -eq 5 -or $Row.Period -eq 10) -and $Row.ExternalRevenue -ge $ExternalThreshold -and $Row.CenterWellMargin -ge [decimal]0.07 -and $Row.InsuranceMargin -ge [decimal]0.025) {1}else{0}
        [int]$O1Final = if ($Row.Period -eq 10 -and $O1Milestone -eq 1 -and $HighOwnerCashCount -ge 3) {1}else{0}
        [int]$O3Pass = if ($Row.Period -ge 4 -and $LowOwnerCashCount -ge 3) {1}else{0}
        [int]$O5Pass = if ($Result.ID -eq 'O5' -and $Row.Period -ge 2) {1}else{0}
        $PriorLowMembership = $LowMembership
        [pscustomobject]@{Period=$Row.Period; EndDate=$Row.EndDate; MA=[math]::Round([double]$Row.IndividualMA,3); LowMA=[int]$LowMembership; Patients=[math]::Round([double]$Row.Patients,3); OCFMarginPct=[math]::Round([double]($Row.OwnerCashMargin*100),2); ExternalRev=[math]::Round([double]$Row.ExternalRevenue,1); ExternalThreshold=[math]::Round([double]$ExternalThreshold,1); InsMarginPct=[math]::Round([double]($Row.InsuranceMargin*100),2); CWMarginPct=[math]::Round([double]($Row.CenterWellMargin*100),2); O5Pass=$O5Pass; O4Pass=$O4Pass; O1Milestone=$O1Milestone; O1Final=$O1Final; O3Pass=$O3Pass}
    }
    $TestRows | Format-Table -AutoSize
}

"`nPERIOD 1 COMPARISON"
$Results | ForEach-Object {
    $Row=$_.Rows[0]
    [pscustomobject]@{
        ID=$_.ID; Revenue=[math]::Round([double]$Row.Revenue,1); FY26RevenueGuide=$FY26RevenueGuide; Q3AnnualizedRevenue=164620
        PretaxMarginPct=[math]::Round([double](100*$Row.Pretax/$Row.Revenue),2); FY26InsuranceOIGuide='about breakeven'; Q3AnnualizedPretax=-104
        Capex=[math]::Round([double]$Row.Capex,1); FY26CapexGuide=$FY26CapexGuide; Q3AnnualizedCapex=548
        DandA=[math]::Round([double]$Row.DandA,1); FY26DandAEstimate=$FY26DandAEstimate; Q3AnnualizedDandA=748
        TaxRatePct=if($Row.Pretax -ne 0){[math]::Round([double](100*$Row.Tax/$Row.Pretax),1)}else{0}; FY26TaxGuidePct=25.5; Q3TaxPct=19.7
    }
} | Format-Table -AutoSize

"`nOUTCOME TABLE"
[decimal]$WeightedValue=0
$Results | ForEach-Object {
    $WeightedValue += $_.Probability * $_.PerShare
    [pscustomobject]@{ID=$_.ID; Name=$_.Name; Probability=$_.Probability; PerShare=[math]::Round([double]$_.PerShare,2); Weighted=[math]::Round([double]($_.Probability*$_.PerShare),2)}
} | Format-Table -AutoSize
"Probability sum = $(($Results | Measure-Object -Property Probability -Sum).Sum)"
"Probability-weighted scenario value per share = $([math]::Round([double]$WeightedValue,2))"

"`nVALIDATION"
[decimal]$ProbabilitySum = ($Results | Measure-Object -Property Probability -Sum).Sum
if ($ProbabilitySum -ne [decimal]1) { throw "Probabilities do not sum to one: $ProbabilitySum" }
[decimal]$MaxBalanceError = 0
[decimal]$MaxBridgeError = 0
foreach ($Result in $Results) {
    foreach ($Row in $Result.Rows) {
        if ($Row.Revenue -eq 0) { continue }
        [decimal]$BalanceError = [decimal][math]::Abs([double]($Row.InvestedCapital - $Row.NWC - $Row.OtherOperatingAssets))
        [decimal]$BridgeCheck = $Row.NetIncomeCommon + $Row.DandA - $Row.Capex - $Row.WCInvestment - $Row.OtherReinvestment + $Row.NetBorrowing
        [decimal]$BridgeError = [decimal][math]::Abs([double]($Row.OwnerCash - $BridgeCheck))
        if ($BalanceError -gt $MaxBalanceError) { $MaxBalanceError = $BalanceError }
        if ($BridgeError -gt $MaxBridgeError) { $MaxBridgeError = $BridgeError }
    }
}
"Probability sum exact: $ProbabilitySum"
"Maximum operating-balance-sheet identity error: $MaxBalanceError"
"Maximum owner-cash bridge error: $MaxBridgeError"
"Decimal arithmetic test: $([decimal]1.10 * [decimal]1.10) (expected 1.21)"
