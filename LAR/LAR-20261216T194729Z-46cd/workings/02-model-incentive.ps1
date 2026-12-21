[decimal]$rate = 0.0946
[decimal]$illustrativeCashTax = 0.25
$projects = @(
    @{ Name='Kachi'; Capital=1157; OperatingCost=5.895; AnnualKt=25; Years=25 }
    @{ Name='South West Arkansas'; Capital=1448.9; OperatingCost=5.92384; AnnualKt=22.1558; Years=20 }
)

function Get-PresentAnnuity {
    param([decimal]$Rate, [int]$Years)
    [decimal]$factor = 1
    [decimal]$annuity = 0
    for ($year = 1; $year -le $Years; $year++) {
        $factor *= [decimal]1 + $Rate
        $annuity += [decimal]1 / $factor
    }
    return $annuity
}

if ((Get-PresentAnnuity 0.10 1) -ne [decimal]1/[decimal]1.1) { throw 'Incorrect one-year annuity.' }
foreach ($project in $projects) {
    [decimal]$cost = $project.OperatingCost
    [decimal]$capex = $project.Capital
    [decimal]$kt = $project.AnnualKt
    [decimal]$annuity = Get-PresentAnnuity $rate $project.Years
    [decimal]$price = $cost + $capex/($kt*$annuity*([decimal]1-$illustrativeCashTax))
    '{0}: indicative investment hurdle {1:F2} USD thousand/t' -f $project.Name,$price
}
