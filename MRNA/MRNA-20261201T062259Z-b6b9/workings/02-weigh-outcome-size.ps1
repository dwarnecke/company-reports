$ErrorActionPreference = 'Stop'

# Judgment inputs. Revenue is in USD, measured over the year ending on each date.
# Units are actual patients or doses. Other revenue inputs are USD millions.
$valuationDate = [datetime]'2026-12-01'
$period5 = $valuationDate.AddYears(5)
$period10 = $valuationDate.AddYears(10)
$intismeranNetCoursePrice = [decimal]125000
$modernaRecognizedRevenueShare = [decimal]0.60
$usKeytrudaSixWeekListPrice = [decimal]25034.88
$trialKeytrudaMaximumDoses = [decimal]9

$melanomaTreatmentDecisions = [decimal]24000 + [decimal]36000 # U.S. plus other core markets
$lungTreatmentDecisions = [decimal]140000 # Nonoverlapping resectable settings
$respiratoryDoseMarket = [decimal]1000000 * ([decimal]170 + [decimal]90 + [decimal]60 + [decimal]30)
# Respiratory geography order: U.S., Europe incl. UK, Japan, remaining covered markets.

$paths = @(
    [pscustomobject]@{
        ID = 'A'
        Probability = [decimal]0.25
        UnitType = 'patient initiating an intismeran course'
        Period5Units = [decimal]36000
        Period10Units = [decimal]85000
        UnitRevenue = $intismeranNetCoursePrice * $modernaRecognizedRevenueShare
        Period5OtherRevenueMillions = [decimal]2300
        Period10OtherRevenueMillions = [decimal]2600
        Period10MarketUnits = $melanomaTreatmentDecisions + $lungTreatmentDecisions
    }
    [pscustomobject]@{
        ID = 'B'
        Probability = [decimal]0.45
        UnitType = 'patient initiating an intismeran course'
        Period5Units = [decimal]24000
        Period10Units = [decimal]28000
        UnitRevenue = $intismeranNetCoursePrice * $modernaRecognizedRevenueShare
        Period5OtherRevenueMillions = [decimal]2000
        Period10OtherRevenueMillions = [decimal]1700
        Period10MarketUnits = $melanomaTreatmentDecisions
    }
    [pscustomobject]@{
        ID = 'C'
        Probability = [decimal]0.20
        UnitType = 'respiratory vaccine dose'
        Period5Units = [decimal]58000000
        Period10Units = [decimal]60000000
        UnitRevenue = [decimal]47
        Period5OtherRevenueMillions = [decimal]200
        Period10OtherRevenueMillions = [decimal]200
        Period10MarketUnits = $respiratoryDoseMarket
    }
    [pscustomobject]@{
        ID = 'D'
        Probability = [decimal]0.07
        UnitType = 'respiratory vaccine dose supplied or sold by a licensee'
        Period5Units = [decimal]30000000
        Period10Units = [decimal]20000000
        UnitRevenue = [decimal]33
        Period5OtherRevenueMillions = [decimal]150
        Period10OtherRevenueMillions = [decimal]140
        Period10MarketUnits = $respiratoryDoseMarket
    }
)
$restructuringProbability = [decimal]0.03

# Verify decimal arithmetic before calculating outcomes.
$compoundedFactor = [decimal]1.10 * [decimal]1.10
if (([decimal]121 / $compoundedFactor) -ne [decimal]100) { throw 'Decimal check failed.' }

$probabilityTotal = $restructuringProbability
$results = foreach ($path in $paths) {
    $probabilityTotal += $path.Probability
    $period5CoreRevenue = $path.Period5Units * $path.UnitRevenue / [decimal]1000000
    $period10CoreRevenue = $path.Period10Units * $path.UnitRevenue / [decimal]1000000
    $period5Revenue = $period5CoreRevenue + $path.Period5OtherRevenueMillions
    $period10Revenue = $period10CoreRevenue + $path.Period10OtherRevenueMillions
    if ($period10CoreRevenue -le $path.Period10OtherRevenueMillions) {
        throw "The designated primary market does not generate most of period-10 revenue for $($path.ID)."
    }
    [pscustomobject][ordered]@{
        ID = $path.ID
        Probability = $path.Probability
        UnitType = $path.UnitType
        UnitRevenue = $path.UnitRevenue
        Period5RevenueMillions = $period5Revenue
        Period10RevenueMillions = $period10Revenue
        Period10CompanyUnits = $path.Period10Units
        Period10MarketUnits = $path.Period10MarketUnits
        Period10MarketSharePct = [decimal]100 * $path.Period10Units / $path.Period10MarketUnits
    }
}
if ($probabilityTotal -ne [decimal]1) { throw "Outcome probabilities sum to $probabilityTotal." }

$results | ConvertTo-Csv -NoTypeInformation
[pscustomobject][ordered]@{
    Period5Ends = $period5.ToString('yyyy-MM-dd')
    Period10Ends = $period10.ToString('yyyy-MM-dd')
    RestructuringProbability = $restructuringProbability
    ProbabilityTotal = $probabilityTotal
    KeytrudaTrialCourseUSListComparator = $usKeytrudaSixWeekListPrice * $trialKeytrudaMaximumDoses
} | Format-List | Out-String
