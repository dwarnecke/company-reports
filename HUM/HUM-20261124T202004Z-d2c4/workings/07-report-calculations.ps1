$ErrorActionPreference = 'Stop'

# Inputs: USD millions except per-share values and probabilities.
[decimal]$ConsolidatedRevenue2025 = 129664.0
[decimal]$InsuranceRevenue2025 = 124563.0
[decimal]$InsuranceRevenue2024 = 113764.0
[decimal]$InsuranceOperatingIncome2025 = 1664.0
[decimal]$CenterWellRevenue2025 = 22473.0
[decimal]$CenterWellRevenue2024 = 19936.0
[decimal]$CenterWellOperatingIncome2025 = 1339.0
[decimal]$UnallocatedOperatingIncome2025 = -299.0

$Outcomes = @(
    [pscustomobject]@{ Name='Integrated Compounding'; Probability=[decimal]0.25; Value=[decimal]683.60 },
    [pscustomobject]@{ Name='Insurance Repair'; Probability=[decimal]0.40; Value=[decimal]429.04 },
    [pscustomobject]@{ Name='Structural Squeeze'; Probability=[decimal]0.30; Value=[decimal]14.69 },
    [pscustomobject]@{ Name='Capital Restructuring'; Probability=[decimal]0.05; Value=[decimal]0.00 }
)

# Small known decimal and repeated-multiplication checks.
[decimal]$Known = [decimal]0.10 + [decimal]0.20
[decimal]$Repeated = [decimal]1.0
$Repeated *= [decimal]1.10
$Repeated *= [decimal]1.10
if ($Known -ne [decimal]0.30 -or $Repeated -ne [decimal]1.2100) { throw 'Decimal check failed.' }

function Percent([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100.0 * $Numerator / $Denominator
}

[decimal]$InsuranceShare = Percent $InsuranceRevenue2025 $ConsolidatedRevenue2025
[decimal]$InsuranceGrowth = Percent ($InsuranceRevenue2025 - $InsuranceRevenue2024) $InsuranceRevenue2024
[decimal]$InsuranceMargin = Percent $InsuranceOperatingIncome2025 $InsuranceRevenue2025
[decimal]$CenterWellShare = Percent $CenterWellRevenue2025 $ConsolidatedRevenue2025
[decimal]$CenterWellGrowth = Percent ($CenterWellRevenue2025 - $CenterWellRevenue2024) $CenterWellRevenue2024
[decimal]$CenterWellMargin = Percent $CenterWellOperatingIncome2025 $CenterWellRevenue2025

[decimal]$ProbabilityTotal = 0.0
[decimal]$WeightedValue = 0.0
foreach ($Outcome in $Outcomes) {
    $ProbabilityTotal += $Outcome.Probability
    $WeightedValue += $Outcome.Probability * $Outcome.Value
}
if ($ProbabilityTotal -ne [decimal]1.0) { throw 'Probability total failed.' }

Write-Output ('CHECK decimal=' + $Known.ToString('0.00') + '; repeated=' + $Repeated.ToString('0.0000'))
Write-Output ('Insurance revenue share=' + $InsuranceShare.ToString('0.0') + '%; growth=' + $InsuranceGrowth.ToString('0.0') + '%; margin=' + $InsuranceMargin.ToString('0.0') + '%')
Write-Output ('CenterWell revenue share=' + $CenterWellShare.ToString('0.0') + '%; growth=' + $CenterWellGrowth.ToString('0.0') + '%; margin=' + $CenterWellMargin.ToString('0.0') + '%')
Write-Output ('Unallocated operating income=' + $UnallocatedOperatingIncome2025.ToString('0.0'))
Write-Output ('Probability total=' + $ProbabilityTotal.ToString('0.00') + '; weighted per-share value=' + $WeightedValue.ToString('0.000'))
