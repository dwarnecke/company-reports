$ErrorActionPreference = 'Stop'

# Reported inputs, USD millions except cases and wholesale price.
$amlCases = 22720            # NCI SEER / ACS 2026 new-case estimate.
$pancreaticCases = 67530      # ACS 2026 new-case estimate.
$wholesaleMonth = 48500      # Kura November 13, 2025 Form 8-K, launch WAC in USD.
$ltmProductRevenue = 30.942   # FY25 + 9M26 - 9M25, USD millions.
$fiscal2024Revenue = 53.883
$fiscal2025Revenue = 67.482
$ltmReportedRevenue = 79.314

# Judgment inputs for a market-size and treatment-course cross-check.
$qualifyingGenotypes = 0.30
$annualAmlCaseGrowth = 0.015
$effectivePancreaticPoolFraction = 0.30
$annualPancreaticPoolGrowth = 0.015
$salvagePaidMonths = 3.5
$frontlineWeightedPaidMonths = 6
$salvageNetToWac = 0.765
$frontlineNetToWac = 0.825
$genericAffectedNetCourse = 0.070  # Millions per branded course remaining.
$solidTumorNetCourse = 0.150      # Millions per treated course.

# Period size judgments. Recurring product sales plus Kura-booked royalties.
$outcomes = @(
    [pscustomobject]@{ Id='A'; Probability=[decimal]0.45; Year5=520; Year10=850; USAML10=730; USSolid10=0; CourseType='Frontline' }
    [pscustomobject]@{ Id='B'; Probability=[decimal]0.25; Year5=110; Year10=130; USAML10=110; USSolid10=0; CourseType='Salvage' }
    [pscustomobject]@{ Id='C'; Probability=[decimal]0.10; Year5=45; Year10=25; USAML10=20; USSolid10=0; CourseType='Salvage' }
    [pscustomobject]@{ Id='D'; Probability=[decimal]0.05; Year5=150; Year10=360; USAML10=110; USSolid10=230; CourseType='Salvage' }
    [pscustomobject]@{ Id='E'; Probability=[decimal]0.02; Year5=100; Year10=30; USAML10=20; USSolid10=0; CourseType='GenericAffected' }
    [pscustomobject]@{ Id='G'; Probability=[decimal]0.01; Year5=10; Year10=5; USAML10=0; USSolid10=0; CourseType='Salvage' }
    [pscustomobject]@{ Id='H'; Probability=[decimal]0.02; Year5=75; Year10=100; USAML10=90; USSolid10=0; CourseType='Salvage' }
    [pscustomobject]@{ Id='F'; Probability=[decimal]0.10; Year5=$null; Year10=$null; USAML10=0; USSolid10=0; CourseType='Salvage' }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    if ($outcome.Probability -lt 0.01 -or ($outcome.Probability -ge 0.10 -and $outcome.Probability % [decimal]0.05 -ne 0)) {
        throw "Invalid probability increment for $($outcome.Id)."
    }
}
if ($probabilitySum -ne 1) { throw "Outcome probabilities sum to $probabilitySum." }

$amlMarketNow = $amlCases * $qualifyingGenotypes
$amlMarket10 = $amlMarketNow * [math]::Pow(1 + $annualAmlCaseGrowth, 10)
$pancreaticPoolNow = $pancreaticCases * $effectivePancreaticPoolFraction
$pancreaticPool10 = $pancreaticPoolNow * [math]::Pow(1 + $annualPancreaticPoolGrowth, 10)
$coursePrices = @{
    Frontline = $wholesaleMonth * $frontlineWeightedPaidMonths * $frontlineNetToWac / 1000000
    Salvage = $wholesaleMonth * $salvagePaidMonths * $salvageNetToWac / 1000000
    GenericAffected = $genericAffectedNetCourse
}

[pscustomobject]@{
    ProbabilitySum = $probabilitySum
    AMLAnnualPatientsNow = [math]::Round($amlMarketNow)
    AMLAnnualPatientsPeriod10 = [math]::Round($amlMarket10)
    PancreaticPoolNow = [math]::Round($pancreaticPoolNow)
    PancreaticPoolPeriod10 = [math]::Round($pancreaticPool10)
    CurrentUSAMLImpliedCourses = [math]::Round($ltmProductRevenue / $coursePrices.Salvage)
    CurrentUSAMLMarketShare = '{0:P1}' -f ($ltmProductRevenue / $coursePrices.Salvage / $amlMarketNow)
    FrontlineWeightedNetCourseM = $coursePrices.Frontline
    SalvageNetCourseM = $coursePrices.Salvage
    FY2025RevenueGrowth = '{0:P1}' -f ($fiscal2025Revenue / $fiscal2024Revenue - 1)
    LTMRevenueChangeVsFY2025 = '{0:P1}' -f ($ltmReportedRevenue / $fiscal2025Revenue - 1)
} | Format-List

$outcomes | Where-Object { $null -ne $_.Year5 } | ForEach-Object {
    $amlCourses = $_.USAML10 / $coursePrices[$_.CourseType]
    [pscustomobject]@{
        Id = $_.Id
        Probability = $_.Probability
        Period5RevenueM = $_.Year5
        Period10RevenueM = $_.Year10
        'BaseTo5 CAGR' = '{0:P1}' -f ([math]::Pow($_.Year5 / $ltmProductRevenue, 0.2) - 1)
        '5To10 CAGR' = '{0:P1}' -f ([math]::Pow($_.Year10 / $_.Year5, 0.2) - 1)
        USAMLCourses10 = [math]::Round($amlCourses)
        USAMLShare10 = '{0:P1}' -f ($amlCourses / $amlMarket10)
        USSolidCourses10 = [math]::Round($_.USSolid10 / $solidTumorNetCourse)
        USSolidShare10 = '{0:P1}' -f ($_.USSolid10 / $solidTumorNetCourse / $pancreaticPool10)
    }
} | Format-Table -AutoSize
