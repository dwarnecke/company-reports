$ErrorActionPreference = 'Stop'

# USD billions, dose equivalents in millions, and completed treatment courses in thousands.
# The positions in each array are periods 5 and 10, respectively.
$valuationDate = [datetime]'2026-12-01'
$probabilities = [ordered]@{ A = [decimal]0.30; B = [decimal]0.35; C = [decimal]0.20; D = [decimal]0.10; E = [decimal]0.05 }
$coreRespiratoryDoses = @([decimal]51, [decimal]45)
$coreRespiratoryNetPrice = @([decimal]56, [decimal]55)
$coreReadinessAndOther = @([decimal]0.190, [decimal]0.175)
$reducedRespiratoryDoses = @([decimal]33, [decimal]23)
$reducedRespiratoryNetPrice = @([decimal]55, [decimal]55)
$reducedReadinessAndOther = @([decimal]0.150, [decimal]0.100)
$melanomaCourses = @([decimal]17.5, [decimal]24)
$lungCourses = @([decimal]8.5, [decimal]44)
$netTherapyCoursePrice = [decimal]170000
$illustrativeShareOfExternalSales = [decimal]0.50

# WHO MI4A Figure 3 and original GLOBOCAN-based incidence projection studies.
# Realization, treatment eligibility, access and non-flu vaccine volumes are judgments.
$fluDemand2034 = [decimal]920
$annualFluDemandIncrease = [decimal]9
$fluDemandRealization = [decimal]0.85
$covidAnnualDoses = [decimal]120
$adultRsvDemand2036 = [decimal]42
$adultRsvDemandRealization = [decimal]0.60
$melanomaCases2020 = [decimal]325
$melanomaCases2040 = [decimal]510
$melanomaTreatmentEligibilityAndAccess = [decimal]0.20
$lungCases2022 = [decimal]2480
$lungCases2050 = [decimal]4620
$nsclcShareOfLung = [decimal]0.85
$potentiallyEligibleShareOfNsclc = [decimal]0.20
$lungServiceableAccess = [decimal]0.45

# Compare the 2024 R&D Day's FY2025 bands to the FY2025 10-K.
$actual2025Revenue = [decimal]1.944
$planned2025RevenueFloor = [decimal]2.5
$planned2025RevenueMidpoint = [decimal]3.0
$actual2025RD = [decimal]3.132
$planned2025RDFloor = [decimal]4.2

function Get-VaccineRevenue([decimal]$DosesInMillions, [decimal]$NetPrice, [decimal]$OtherRevenueInBillions) {
    return ($DosesInMillions * $NetPrice / 1000 + $OtherRevenueInBillions)
}

function Get-AttributableTherapySales([decimal]$CoursesInThousands, [decimal]$NetPrice, [decimal]$Attribution) {
    return ($CoursesInThousands * $NetPrice * $Attribution / 1000000)
}

if ((Get-VaccineRevenue 10 50 0.1) -ne [decimal]0.6 -or
    (Get-AttributableTherapySales 10 100000 0.5) -ne [decimal]0.5) {
    throw 'Unit conversion check failed.'
}

$probabilityTotal = [decimal]0
foreach ($probability in $probabilities.Values) {
    if ($probability -lt 0 -or $probability -gt 1 -or ($probability % [decimal]0.05) -ne 0) {
        throw "Invalid probability: $probability"
    }
    $probabilityTotal += $probability
}
if ($probabilityTotal -ne [decimal]1) {
    throw 'Probabilities must sum to one without rescaling.'
}

$period10Year = $valuationDate.AddYears(10).Year
$fluDemand2036 = $fluDemand2034 + ($period10Year - 2034) * $annualFluDemandIncrease
$fluAnnualDoses = [decimal]::Round($fluDemand2036 * $fluDemandRealization / 10, 0) * 10
$rsvAnnualDoses = [decimal]::Round($adultRsvDemand2036 * $adultRsvDemandRealization, 0)
$respiratoryMarketDoses = $fluAnnualDoses + $covidAnnualDoses + $rsvAnnualDoses
$melanomaCases2036 = $melanomaCases2020 + ($melanomaCases2040 - $melanomaCases2020) * ($period10Year - 2020) / 20
$lungCases2036 = $lungCases2022 + ($lungCases2050 - $lungCases2022) * ($period10Year - 2022) / 28
$melanomaMarket = $melanomaCases2036 * $melanomaTreatmentEligibilityAndAccess
$lungMarket = $lungCases2036 * $nsclcShareOfLung * $potentiallyEligibleShareOfNsclc * $lungServiceableAccess
$combinedCourseMarket = $melanomaMarket + $lungMarket

[pscustomobject][ordered]@{
    ValuationDate = $valuationDate.ToString('yyyy-MM-dd')
    Period5End = $valuationDate.AddYears(5).ToString('yyyy-MM-dd')
    Period10End = $valuationDate.AddYears(10).ToString('yyyy-MM-dd')
    ProbabilityTotal = $probabilityTotal
    FluProgrammaticDemand2036Millions = $fluDemand2036
    FluAnnualMarketDosesMillions = $fluAnnualDoses
    RespiratoryAnnualMarketDosesMillions = $respiratoryMarketDoses
    MelanomaIncidence2036Thousands = $melanomaCases2036
    LungIncidence2036Thousands = $lungCases2036
    MelanomaCourseMarketThousands = $melanomaMarket
    NsclcCourseMarketThousands = $lungMarket
    CombinedOncologyCourseMarketThousands = $combinedCourseMarket
    FY2025RevenueBelowOldFloorPct = 100 * (1 - $actual2025Revenue / $planned2025RevenueFloor)
    FY2025RevenueBelowOldMidpointPct = 100 * (1 - $actual2025Revenue / $planned2025RevenueMidpoint)
    FY2025RDBelowOldFloorPct = 100 * (1 - $actual2025RD / $planned2025RDFloor)
} | Format-List

foreach ($index in 0, 1) {
    $coreRevenue = Get-VaccineRevenue $coreRespiratoryDoses[$index] $coreRespiratoryNetPrice[$index] $coreReadinessAndOther[$index]
    $reducedRevenue = Get-VaccineRevenue $reducedRespiratoryDoses[$index] $reducedRespiratoryNetPrice[$index] $reducedReadinessAndOther[$index]
    $melanomaRevenue = Get-AttributableTherapySales $melanomaCourses[$index] $netTherapyCoursePrice $illustrativeShareOfExternalSales
    $lungRevenue = Get-AttributableTherapySales $lungCourses[$index] $netTherapyCoursePrice $illustrativeShareOfExternalSales

    [pscustomobject][ordered]@{
        Period = @(5, 10)[$index]
        ARevenueBillions = $coreRevenue + $melanomaRevenue + $lungRevenue
        BRevenueBillions = $coreRevenue + $melanomaRevenue
        CRevenueBillions = $coreRevenue
        DRevenueBillions = $reducedRevenue
        CoreRespiratoryAndOtherBillions = $coreRevenue
        MelanomaRevenueEquivalentBillions = $melanomaRevenue
        LungRevenueEquivalentBillions = $lungRevenue
    } | Format-List
}

[pscustomobject][ordered]@{
    Period10ACombinedOncologySharePct = 100 * ($melanomaCourses[1] + $lungCourses[1]) / $combinedCourseMarket
    Period10BMelanomaSharePct = 100 * $melanomaCourses[1] / $melanomaMarket
    Period10CoreRespiratorySharePct = 100 * $coreRespiratoryDoses[1] / $respiratoryMarketDoses
    Period10DRespiratorySharePct = 100 * $reducedRespiratoryDoses[1] / $respiratoryMarketDoses
} | Format-List
