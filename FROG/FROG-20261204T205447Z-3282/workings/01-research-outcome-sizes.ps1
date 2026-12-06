# Periods 5 and 10 end December 4, 2031 and December 4, 2036.
# Organizations primarily served and annual revenue per organization (USD) are judgments.
$branches = @(
    [pscustomobject]@{ ID='A'; Name='Release Governance Standard'; Probability=[decimal]0.25; Groups5=9500; Yield5=200000; Groups10=14000; Yield10=290000 }
    [pscustomobject]@{ ID='B'; Name='Embedded Artifact Platform'; Probability=[decimal]0.55; Groups5=8500; Yield5=165000; Groups10=11000; Yield10=190000 }
    [pscustomobject]@{ ID='C'; Name='Portable Artifact Repositories'; Probability=[decimal]0.15; Groups5=7000; Yield5=120000; Groups10=6000; Yield10=115000 }
    [pscustomobject]@{ ID='D'; Name='Trust Failure Restructuring'; Probability=[decimal]0.05; Groups5=$null; Yield5=$null; Groups10=$null; Yield10=$null }
)
$period10ProfessionalDevelopers = [decimal]50000000
$qualifyingFraction = [decimal]0.60
$developersPerGroup = [decimal]200
$ttmRevenueUSD = [decimal]642225000
$test = ([decimal]0.1 + [decimal]0.2) * [decimal]10
if ($test -ne [decimal]3) { throw 'Decimal arithmetic check failed' }
$eligibleGroups = $period10ProfessionalDevelopers * $qualifyingFraction / $developersPerGroup
"Decimal check: $test"
"Period 10 market, organizations: $eligibleGroups"
$probability = [decimal]0
'ID | P | Period 5 revenue ($m) | Period 10 revenue ($m) | Period 10 organization share (%) | Period 5 revenue / TTM'
foreach ($branch in $branches) {
    $probability += $branch.Probability
    if ($null -eq $branch.Groups5) {
        "$($branch.ID) | $($branch.Probability) | N/A | N/A | N/A | N/A"
        continue
    }
    $revenue5 = [decimal]$branch.Groups5 * $branch.Yield5
    $revenue10 = [decimal]$branch.Groups10 * $branch.Yield10
    $share10 = [decimal]100 * $branch.Groups10 / $eligibleGroups
    '{0} | {1:F2} | {2:F1} | {3:F1} | {4:F2} | {5:F2}' -f $branch.ID,$branch.Probability,($revenue5/1000000),($revenue10/1000000),$share10,($revenue5/$ttmRevenueUSD)
}
if ($probability -ne [decimal]1) { throw "Probabilities total $probability" }
"Probability total: $probability"
