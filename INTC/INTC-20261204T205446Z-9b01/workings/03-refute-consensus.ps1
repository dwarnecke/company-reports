$ErrorActionPreference = 'Stop'
$shares = [decimal]5.439
$year2026 = @{ Revenue = [decimal]61.721; Income = [decimal]-10.596 }
$year2027 = @{ Revenue = [decimal]69.075; Income = [decimal]7.331 }
$year2028 = @{ Revenue = [decimal]83.482; Income = [decimal]12.920 }
$actual2026NineMonths = @{ Revenue = [decimal]46.218; Income = [decimal]-11.441 }
$quarter2026Q4 = @{ Revenue = [decimal]15.619; Income = [decimal]0.9795 }
$quarters2027 = @{
    Revenue = @([decimal]15.373,[decimal]16.348,[decimal]17.918,[decimal]19.089)
    Income = @([decimal]1.009,[decimal]1.517,[decimal]2.199,[decimal]2.569)
}
$quarters2028FirstThree = @{
    Revenue = @([decimal]18.878,[decimal]19.954,[decimal]21.332)
    Income = @([decimal]2.326,[decimal]2.777,[decimal]3.388)
}
$model = @(
    @{ ID = 1; RevenueAtoE = [decimal]57.421463; IncomeAtoE = [decimal]-1.048838; RevenueB = [decimal]58.593330; IncomeB = [decimal]-1.070242 },
    @{ ID = 2; RevenueAtoE = [decimal]57.398731; IncomeAtoE = [decimal]-1.908942; RevenueB = [decimal]59.655956; IncomeB = [decimal]-1.542245 }
)
$goingConcernProbability = [decimal]0.98
$valuation = [datetime]'2026-12-04'
$fiscalQ3End = [datetime]'2026-09-26'
$fiscal2026End = [datetime]'2026-12-26'
$fiscal2027End = [datetime]'2027-12-25'
$fiscal2028End = [datetime]'2028-12-30'
$fiscal2027Q3End = $fiscal2026End.AddDays(273)
$fiscal2028Q3End = $fiscal2027End.AddDays(273)

function Get-AllocatedAmount([decimal]$Amount, [decimal]$IncludedDays, [decimal]$TotalDays) {
    $Amount * $IncludedDays / $TotalDays
}

if ((Get-AllocatedAmount 12 3 4) -ne [decimal]9) { throw 'Known proration check failed.' }
$implied2026Q4 = @{
    Revenue = $year2026.Revenue - $actual2026NineMonths.Revenue
    Income = $year2026.Income - $actual2026NineMonths.Income
}
$period1 = $valuation.AddYears(1)
$period2 = $valuation.AddYears(2)
$q4Days = ($fiscal2026End - $fiscalQ3End).Days
$p1Days26 = ($fiscal2026End - $valuation).Days
$p1Days27Q4 = ($period1 - $fiscal2027Q3End).Days
$p2Days27Q4 = ($fiscal2027End - $period1).Days
$p2Days28Q4 = ($period2 - $fiscal2028Q3End).Days
$days27Q4 = ($fiscal2027End - $fiscal2027Q3End).Days
$days28Q4 = ($fiscal2028End - $fiscal2028Q3End).Days
if (($p1Days26 + 273 + $p1Days27Q4) -ne ($period1 - $valuation).Days -or ($p2Days27Q4 + 273 + $p2Days28Q4) -ne ($period2 - $period1).Days) { throw 'Fiscal-day coverage mismatch.' }
$consensus = @(@{}, @{})
foreach ($metric in @('Revenue','Income')) {
    [decimal]$quarterSum2027 = 0
    foreach ($amount in $quarters2027[$metric]) { $quarterSum2027 += $amount }
    [decimal]$firstThree2028 = 0
    foreach ($amount in $quarters2028FirstThree[$metric]) { $firstThree2028 += $amount }
    $scaled2027Q4 = $year2027[$metric] * $quarters2027[$metric][3] / $quarterSum2027
    $late2027 = Get-AllocatedAmount $scaled2027Q4 $p2Days27Q4 $days27Q4
    $implied2028Q4 = $year2028[$metric] - $firstThree2028
    $consensus[0][$metric] = (Get-AllocatedAmount $quarter2026Q4[$metric] $p1Days26 $q4Days) + $year2027[$metric] - $late2027
    $consensus[1][$metric] = $late2027 + $firstThree2028 + (Get-AllocatedAmount $implied2028Q4 $p2Days28Q4 $days28Q4)
}

'Quarter 4 FY26 direct consensus: revenue {0:F3} and common NI {1:F4}; annual less actuals gives {2:F3} and {3:F3}' -f $quarter2026Q4.Revenue,$quarter2026Q4.Income,$implied2026Q4.Revenue,$implied2026Q4.Income
'Days: P1 {0}/{1} of Q4 FY26 plus Q1-Q3 FY27 plus {2}/{3} of Q4 FY27; P2 {4}/{3} of Q4 FY27 plus Q1-Q3 FY28 plus {5}/{6} of Q4 FY28' -f $p1Days26,$q4Days,$p1Days27Q4,$days27Q4,$p2Days27Q4,$p2Days28Q4,$days28Q4
'Period | Series | Revenue | Common net income | EPS on 5.439bn'
foreach ($base in $model) {
    $ext = $consensus[$base.ID-1]
    $weightedRevenue = $base.RevenueAtoE / $goingConcernProbability
    $weightedIncome = $base.IncomeAtoE / $goingConcernProbability
    'P{0} | Consensus | {1:F6} | {2:F6} | {3:F6}' -f $base.ID,$ext.Revenue,$ext.Income,($ext.Income/$shares)
    'P{0} | Weighted model A-E conditional | {1:F6} | {2:F6} | {3:F6}' -f $base.ID,$weightedRevenue,$weightedIncome,($weightedIncome/$shares)
    'P{0} | Captive Recovery | {1:F6} | {2:F6} | {3:F6}' -f $base.ID,$base.RevenueB,$base.IncomeB,($base.IncomeB/$shares)
    $gap = $ext.Income - $base.IncomeB
    $scale = ($ext.Revenue - $base.RevenueB) * ($base.IncomeB / $base.RevenueB)
    $unallocated = $gap - $scale
    'P{0} | Gap {1:F6} | Scale {2:F6} | Basis and margin together {3:F6}' -f $base.ID,$gap,$scale,$unallocated
}
