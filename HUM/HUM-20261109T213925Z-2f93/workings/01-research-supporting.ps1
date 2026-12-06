$ErrorActionPreference = 'Stop'

# Humana research-stage supporting calculations. Dollar inputs are USD millions.
# Sources are listed beside each section: 2025 Form 10-K, 2023 Form 10-K,
# and the Q3 2026 Form 10-Q / filed earnings supplement.

if (([decimal]10 / [decimal]4) -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

Write-Output 'DEBT CARRYING VALUES AT 2026-09-30 (Q3 2026 Form 10-Q, Note 12)'
$debt = @(
    [pscustomobject]@{ Due=2027; CarryingValue=949 }
    [pscustomobject]@{ Due=2028; CarryingValue=989 }
    [pscustomobject]@{ Due=2029; CarryingValue=864 }
    [pscustomobject]@{ Due=2030; CarryingValue=498 }
    [pscustomobject]@{ Due=2031; CarryingValue=1458 }
    [pscustomobject]@{ Due=2032; CarryingValue=485 }
    [pscustomobject]@{ Due=2033; CarryingValue=707 }
    [pscustomobject]@{ Due=2034; CarryingValue=774 }
    [pscustomobject]@{ Due=2035; CarryingValue=693 }
    [pscustomobject]@{ Due=2038; CarryingValue=240 }
    [pscustomobject]@{ Due=2042; CarryingValue=343 }
    [pscustomobject]@{ Due=2044; CarryingValue=652 }
    [pscustomobject]@{ Due=2047; CarryingValue=362 }
    [pscustomobject]@{ Due=2049; CarryingValue=478 }
    [pscustomobject]@{ Due=2053; CarryingValue=672 }
    [pscustomobject]@{ Due=2054; CarryingValue=911 }
    [pscustomobject]@{ Due=2055; CarryingValue=443 }
    [pscustomobject]@{ Due=2056; CarryingValue=986 }
)
$debt | ConvertTo-Csv -NoTypeInformation
$debtTotal = [decimal](($debt | Measure-Object CarryingValue -Sum).Sum)
Write-Output "Debt total=$debtTotal; disclosed short-term + long-term=$([decimal]949 + [decimal]11555)"
if ($debtTotal -ne ([decimal]949 + [decimal]11555)) { throw 'Debt schedule does not reconcile.' }

Write-Output 'BEST-SUPPORTED DILUTED SHARE COUNT AT VALUATION DATE'
$coverShares = [decimal]120.103250
$q3DilutiveOptions = [decimal]0.005
$q3DilutiveRestricted = [decimal]1.729
$derivedDiluted = $coverShares + $q3DilutiveOptions + $q3DilutiveRestricted
[pscustomobject]@{
    CoverSharesOutstandingMillions = $coverShares
    Q3DilutiveOptionsMillions = $q3DilutiveOptions
    Q3DilutiveRestrictedStockMillions = $q3DilutiveRestricted
    DerivedDilutedSharesMillions = $derivedDiluted
    Q3FiledDilutedWeightedAverageMillions = [decimal]121.828
} | Format-List

Write-Output 'PARENT LIQUIDITY / EXCESS-ASSET JUDGMENT'
$parentCashAndShortInvestments = [decimal]528
$minimumOperatingBalanceJudgment = [decimal]500
$parentExcess = $parentCashAndShortInvestments - $minimumOperatingBalanceJudgment
[pscustomobject]@{
    ParentCashAndShortInvestments = $parentCashAndShortInvestments
    MinimumOperatingBalanceJudgment = $minimumOperatingBalanceJudgment
    ParentExcess = $parentExcess
    SubsidiaryStatutoryCapital = [decimal]15700
    SubsidiaryMinimumRegulatoryCapital = [decimal]8900
    StatutorySurplusAboveMinimum_NotTreatedAsExcess = [decimal]15700 - [decimal]8900
} | Format-List

Write-Output 'TTM IDENTIFIED UNUSUAL PRETAX ITEMS: FY2025 + 9M2026 - 9M2025'
$unusual = @(
    [pscustomobject]@{ Item='Put/call valuation adjustment (positive=expense)'; FY2025=513; YTD2026=-181; YTD2025=460 }
    [pscustomobject]@{ Item='Value creation initiatives'; FY2025=449; YTD2026=179; YTD2025=320 }
    [pscustomobject]@{ Item='Impairment charges'; FY2025=253; YTD2026=24; YTD2025=32 }
    [pscustomobject]@{ Item='Loss on sale of business'; FY2025=67; YTD2026=0; YTD2025=63 }
    [pscustomobject]@{ Item='Litigation settlement'; FY2025=15; YTD2026=0; YTD2025=15 }
    [pscustomobject]@{ Item='Employer-group commercial exit (positive=expense)'; FY2025=-62; YTD2026=0; YTD2025=-62 }
    [pscustomobject]@{ Item='Identifiable-intangible amortization'; FY2025=51; YTD2026=29; YTD2025=43 }
)
$unusualOutput = foreach ($u in $unusual) {
    [pscustomobject]@{ Item=$u.Item; FY2025=$u.FY2025; YTD2026=$u.YTD2026; YTD2025=$u.YTD2025; TTM=([decimal]$u.FY2025+[decimal]$u.YTD2026-[decimal]$u.YTD2025) }
}
$unusualOutput | ConvertTo-Csv -NoTypeInformation

Write-Output 'HISTORICAL SEGMENTS (total revenue includes intersegment revenue)'
$segments = @(
    [pscustomobject]@{ Year=2021; InsuranceRevenue=80930; InsuranceOpIncome=2412; CenterWellRevenue=14058; CenterWellOpIncome=938; CorporateEliminationsOpIncome=-202 }
    [pscustomobject]@{ Year=2022; InsuranceRevenue=88841; InsuranceOpIncome=3022; CenterWellRevenue=17307; CenterWellOpIncome=1291; CorporateEliminationsOpIncome=-513 }
    [pscustomobject]@{ Year=2023; InsuranceRevenue=102854; InsuranceOpIncome=2654; CenterWellRevenue=18405; CenterWellOpIncome=1404; CorporateEliminationsOpIncome=-45 }
    [pscustomobject]@{ Year=2024; InsuranceRevenue=113764; InsuranceOpIncome=1289; CenterWellRevenue=19936; CenterWellOpIncome=1329; CorporateEliminationsOpIncome=-56 }
    [pscustomobject]@{ Year=2025; InsuranceRevenue=124563; InsuranceOpIncome=1664; CenterWellRevenue=22473; CenterWellOpIncome=1339; CorporateEliminationsOpIncome=-299 }
)
$segmentOutput = foreach ($s in $segments) {
    [pscustomobject]@{
        Year=$s.Year
        InsuranceRevenue=$s.InsuranceRevenue
        InsuranceOpIncome=$s.InsuranceOpIncome
        InsuranceOpMarginPct=[math]::Round(([decimal]$s.InsuranceOpIncome/[decimal]$s.InsuranceRevenue)*100,3)
        CenterWellRevenue=$s.CenterWellRevenue
        CenterWellOpIncome=$s.CenterWellOpIncome
        CenterWellOpMarginPct=[math]::Round(([decimal]$s.CenterWellOpIncome/[decimal]$s.CenterWellRevenue)*100,3)
        CorporateEliminationsOpIncome=$s.CorporateEliminationsOpIncome
    }
}
$segmentOutput | ConvertTo-Csv -NoTypeInformation

Write-Output 'CURRENT UNIT / SCALE PROXIES (Q3 2026 filed supplement)'
$primaryCareAnnualizedRevenue = ([decimal]6076 / [decimal]9) * [decimal]12
$primaryCareRevenuePerEndPatient = ($primaryCareAnnualizedRevenue * [decimal]1000000) / [decimal]637900
$patientsPerCenter = [decimal]637900 / [decimal]399
$homeRevenuePerEpisodicAdmission = ([decimal]2895 * [decimal]1000000) / [decimal]254479
[pscustomobject]@{
    IndividualMAPMPM_YTD2026 = [decimal]1485
    IndividualMAPMPM_YTD2025 = [decimal]1443
    GroupMAPMPM_YTD2026 = [decimal]1305
    PDP_PMPM_YTD2026 = [decimal]244
    StateContractsPMPM_YTD2026 = [decimal]719
    PrimaryCareNineMonthRevenue = [decimal]6076
    PrimaryCareEndPatients = [decimal]637900
    PrimaryCareAnnualizedRevenuePerEndPatient_Proxy = [math]::Round($primaryCareRevenuePerEndPatient,0)
    PatientsPerCenter_EndCount_Proxy = [math]::Round($patientsPerCenter,0)
    HomeNineMonthRevenue = [decimal]2895
    HomeNineMonthEpisodicAdmissions = [decimal]254479
    HomeRevenuePerEpisodicAdmission_Proxy = [math]::Round($homeRevenuePerEpisodicAdmission,0)
} | Format-List

Write-Output 'MA MARKET CONCENTRATION (KFF calculations from CMS March 2026 files; outside cross-check)'
$maTotal = [decimal]35.2
$maShares = @(
    [pscustomobject]@{ Company='UnitedHealth'; SharePct=26 }
    [pscustomobject]@{ Company='Humana'; SharePct=20 }
    [pscustomobject]@{ Company='CVS Health'; SharePct=12 }
    [pscustomobject]@{ Company='Kaiser'; SharePct=6 }
    [pscustomobject]@{ Company='Elevance'; SharePct=5 }
)
$maOutput = foreach ($m in $maShares) {
    [pscustomobject]@{ Company=$m.Company; SharePct=$m.SharePct; ImpliedEnrollmentMillions=[math]::Round($maTotal*[decimal]$m.SharePct/[decimal]100,2) }
}
$maOutput | ConvertTo-Csv -NoTypeInformation
