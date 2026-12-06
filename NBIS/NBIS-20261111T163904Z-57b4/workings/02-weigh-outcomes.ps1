$ErrorActionPreference = 'Stop'

# Inputs as of the valuation date. Dollar amounts are USD millions unless noted.
$valuationDate = [datetime]'2026-11-11'

$ttmRevenue = [decimal]'1355.1'
$ttmNetIncomeCommon = [decimal]'42.4'
$ttmDA = [decimal]'765.3'
$ttmCapex = [decimal]'11141.8'
$ttmWorkingCapitalInvestment = [decimal]'-4841.6'
$ttmOtherReinvestment = [decimal]'251.6'
$ttmNetBorrowing = [decimal]'7499.2'

$q2Revenue = [decimal]'582.3'
$q2Capex = [decimal]'5700.0'
$fy2026CapexLow = [decimal]'20000.0'
$fy2026CapexHigh = [decimal]'25000.0'
$fy2026PrepaymentsMinimum = [decimal]'9000.0'
$microsoftMaximumFees = [decimal]'17392.9'
$microsoftUpfrontPayments = [decimal]'6958.1'

# Subjective unconditional probabilities selected from the evidence, not market inputs.
$outcomes = @(
    [pscustomobject]@{ Id = 'O1'; Name = 'Platform scale'; Probability = [decimal]'0.18' }
    [pscustomobject]@{ Id = 'O2'; Name = 'Contracted scale'; Probability = [decimal]'0.42' }
    [pscustomobject]@{ Id = 'O3'; Name = 'Delivery drag'; Probability = [decimal]'0.14' }
    [pscustomobject]@{ Id = 'O4'; Name = 'Competitive squeeze'; Probability = [decimal]'0.18' }
    [pscustomobject]@{ Id = 'O5'; Name = 'Financing break'; Probability = [decimal]'0.08' }
)

# Required small known test before relying on decimal arithmetic.
$knownTest = [decimal]'2' + [decimal]'3'
if ($knownTest -ne [decimal]'5') { throw 'Decimal arithmetic test failed.' }

$ownerCashFlow = $ttmNetIncomeCommon + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum

Write-Output "Known decimal test: 2 + 3 = $knownTest"
Write-Output "Valuation date: $($valuationDate.ToString('yyyy-MM-dd'))"
Write-Output ''
Write-Output 'Forecast period ends (twelve-month periods, not fiscal years):'
1..10 | ForEach-Object {
    $periodEnd = $valuationDate.AddYears($_)
    Write-Output ("P{0}: {1}" -f $_, $periodEnd.ToString('yyyy-MM-dd'))
}

Write-Output ''
Write-Output 'Baseline pressure tests:'
Write-Output ("TTM mechanical owner cash flow = {0:N1}" -f $ownerCashFlow)
Write-Output ("TTM mechanical owner cash margin = {0:P1}" -f ($ownerCashFlow / $ttmRevenue))
Write-Output ("TTM capex / revenue = {0:N2}x" -f ($ttmCapex / $ttmRevenue))
Write-Output ("Q2 2026 capex / revenue = {0:N2}x" -f ($q2Capex / $q2Revenue))
$capexMidpoint = ($fy2026CapexLow + $fy2026CapexHigh) / [decimal]'2'
Write-Output ("2026 minimum prepayments / capex-guidance midpoint = {0:P1}" -f ($fy2026PrepaymentsMinimum / $capexMidpoint))
Write-Output ("Microsoft disclosed upfront payments / maximum fees = {0:P1}" -f ($microsoftUpfrontPayments / $microsoftMaximumFees))

Write-Output ''
Write-Output 'Outcome probabilities:'
$outcomes | ForEach-Object {
    Write-Output ("{0} {1}: {2:F9}" -f $_.Id, $_.Name, $_.Probability)
}
Write-Output ("Probability sum: {0:F9}" -f $probabilitySum)
if ([math]::Abs([double]($probabilitySum - [decimal]'1')) -gt 1e-9) {
    throw "Outcome probabilities do not sum to one within 1e-9."
}

$survivalProbability = [decimal]'1' - ($outcomes | Where-Object Id -eq 'O5').Probability
Write-Output ''
Write-Output ("Survival branch probability: {0:F9}" -f $survivalProbability)
$outcomes | Where-Object Id -ne 'O5' | ForEach-Object {
    Write-Output ("Conditional on avoiding O5, {0} = {1:P3}" -f $_.Id, ($_.Probability / $survivalProbability))
}
