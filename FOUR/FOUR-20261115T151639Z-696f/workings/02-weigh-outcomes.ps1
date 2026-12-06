# Shift4 Payments (FOUR) weigh-stage calculations
# No DCF or per-share value is calculated here. Monetary amounts are USD millions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$x) { return ('{0:N2}%' -f ($x * (D '100'))) }
function Grow([decimal]$base, [decimal]$rate, [int]$years) {
    [decimal]$factor = D '1'
    1..$years | ForEach-Object { $factor = $factor * ((D '1') + $rate) }
    return $base * $factor
}

# Decimal arithmetic smoke test.
$smoke = (D '7') / (D '2')
if ($smoke -ne (D '3.5')) { throw "Decimal arithmetic smoke test failed" }
Write-Output "Decimal smoke test: 7 / 2 = $smoke (PASS)"

# Research-stage baseline: FY2025 + 9M2026 - 9M2025.
$ttmGrossRevenue = D '4924'
$ttmGrlnf = (D '1981') + (D '1821') - (D '1371')
$ttmAdjustedEbitda = (D '970') + (D '828') - (D '666')
$ttmGaapEbitda = (D '758') + (D '682') - (D '506')
$ttmInterestExpense = (D '190') + (D '208') - (D '129')
$ttmPaymentsRevenue = (D '3471') + (D '3063') - (D '2552')
$ttmTfsRevenue = (D '255') + (D '358') - (D '130')
$ttmSubscriptionRevenue = (D '454') + (D '314') - (D '309')
$ttmCompanyAdjustedFcf = (D '171') + (D '88') + (D '21') + (D '200')
$ttmCommonNetIncome = D '53'
$ttmDA = D '537'
$ttmCapex = D '271'
$ttmWorkingCapitalInvestment = D '28'
$ttmCapitalizedCAC = D '76'
$ttmResidualBuyouts = D '11'
$ttmSponsorDeposits = D '2'
$ttmNetBorrowing = D '809'

# Unusual items: expense positive, gain negative. These are not automatic
# add-backs; the normalized calculation is a sizing reference for the outcome
# margins. A 25% tax rate is a disclosed analytical assumption.
$ttmUnusualPretax = (D '82') + (D '2') - (D '19') + (D '9') - (D '2') + (D '7') + (D '25')
$normalizationTaxRate = D '0.25'
$normalizedUnusualAfterTax = $ttmUnusualPretax * ((D '1') - $normalizationTaxRate)
$normalizedCommonNI = $ttmCommonNetIncome + $normalizedUnusualAfterTax
$ownerCashPreFinancingUnnormalized = $ttmCommonNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmCapitalizedCAC - $ttmResidualBuyouts - $ttmSponsorDeposits
$ownerCashPreFinancing = $normalizedCommonNI + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmCapitalizedCAC - $ttmResidualBuyouts - $ttmSponsorDeposits
$ownerCashPolicyCurrentFinancing = $ownerCashPreFinancing + $ttmNetBorrowing

Write-Output "`nTTM sizing reference"
Write-Output ("GRLNF = 1,981 + 1,821 - 1,371 = {0:N3}" -f $ttmGrlnf)
Write-Output ("Revenue mix: payments {0:N3}; TFS {1:N3}; subscription/other {2:N3}; sum {3:N3}" -f $ttmPaymentsRevenue,$ttmTfsRevenue,$ttmSubscriptionRevenue,($ttmPaymentsRevenue+$ttmTfsRevenue+$ttmSubscriptionRevenue))
Write-Output ("TFS revenue / GRLNF = {0}; a 50% TFS reset is approximately {1} of consolidated GRLNF" -f (Pct ($ttmTfsRevenue/$ttmGrlnf)),(Pct (($ttmTfsRevenue*(D '0.5'))/$ttmGrlnf)))
Write-Output ("Adjusted EBITDA = 970 + 828 - 666 = {0:N3}; margin on GRLNF = {1}" -f $ttmAdjustedEbitda,(Pct ($ttmAdjustedEbitda/$ttmGrlnf)))
Write-Output ("GAAP EBITDA sizing reference = 758 + 682 - 506 = {0:N3}; interest expense = 190 + 208 - 129 = {1:N3}; coverage = {2:N2}x" -f $ttmGaapEbitda,$ttmInterestExpense,($ttmGaapEbitda/$ttmInterestExpense))
Write-Output ("Company-adjusted FCF = 171 + 88 + 21 + 200 = {0:N3}; margin on GRLNF = {1}" -f $ttmCompanyAdjustedFcf,(Pct ($ttmCompanyAdjustedFcf/$ttmGrlnf)))
Write-Output ("Unusual pre-tax items = {0:N3}; after-tax at 25% = {1:N3}" -f $ttmUnusualPretax,$normalizedUnusualAfterTax)
Write-Output ("Normalized common NI sizing reference = 53 + {0:N3} = {1:N3}" -f $normalizedUnusualAfterTax,$normalizedCommonNI)
Write-Output ("Unnormalized pre-financing owner cash = {0:N3}; margin on GRLNF = {1}" -f $ownerCashPreFinancingUnnormalized,(Pct ($ownerCashPreFinancingUnnormalized/$ttmGrlnf)))
Write-Output ("Pre-financing owner cash = {0:N3}; margin on GRLNF = {1}; margin on gross revenue = {2}" -f $ownerCashPreFinancing,(Pct ($ownerCashPreFinancing/$ttmGrlnf)),(Pct ($ownerCashPreFinancing/$ttmGrossRevenue)))
Write-Output ("Policy owner cash with current-period net borrowing = {0:N3}; not sustainable earning power" -f $ownerCashPolicyCurrentFinancing)

# Outcome endpoints. The mechanisms, not these rates, define the outcomes.
# StartFactor captures an early structural reset where applicable. PreFinOCF is
# normalized owner cash before net borrowing as a percent of GRLNF. NetBorrowing
# is net borrowing (positive) or repayment (negative), also as a percent of GRLNF.
$outcomes = @(
    [pscustomobject]@{ID='O1'; Name='Integrated flywheel'; Probability=(D '0.23'); StartFactor=(D '1.00'); CAGR1to5=(D '0.10'); CAGR6to10=(D '0.07'); PreFinOCF5=(D '0.18'); NetBorrowing5=(D '-0.04'); PreFinOCF10=(D '0.20'); NetBorrowing10=(D '-0.03')},
    [pscustomobject]@{ID='O2'; Name='Federated durability'; Probability=(D '0.44'); StartFactor=(D '1.00'); CAGR1to5=(D '0.065'); CAGR6to10=(D '0.045'); PreFinOCF5=(D '0.14'); NetBorrowing5=(D '-0.02'); PreFinOCF10=(D '0.15'); NetBorrowing10=(D '-0.02')},
    [pscustomobject]@{ID='O3'; Name='TFS reset'; Probability=(D '0.10'); StartFactor=(D '0.90'); CAGR1to5=(D '0.04'); CAGR6to10=(D '0.04'); PreFinOCF5=(D '0.09'); NetBorrowing5=(D '0.00'); PreFinOCF10=(D '0.11'); NetBorrowing10=(D '-0.01')},
    [pscustomobject]@{ID='O4'; Name='Core erosion'; Probability=(D '0.20'); StartFactor=(D '0.97'); CAGR1to5=(D '0.01'); CAGR6to10=(D '0.02'); PreFinOCF5=(D '0.05'); NetBorrowing5=(D '0.00'); PreFinOCF10=(D '0.07'); NetBorrowing10=(D '0.00')},
    [pscustomobject]@{ID='O5'; Name='Capital restructuring'; Probability=(D '0.03'); StartFactor=(D '0.75'); CAGR1to5=(D '0.00'); CAGR6to10=(D '0.02'); PreFinOCF5=(D '-0.02'); NetBorrowing5=(D '0.00'); PreFinOCF10=(D '0.03'); NetBorrowing10=(D '0.00')}
)

[decimal]$probabilitySum = 0
Write-Output "`nOutcome endpoint checks"
Write-Output ('{0,-3} {1,-23} {2,8} {3,12} {4,12} {5,12} {6,12}' -f 'ID','Name','Prob.','Year 5 GRLNF','Year 10 GRLNF','Y5 policy OCF','Y10 policy OCF')
foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $resetBase = $ttmGrlnf * $o.StartFactor
    $year5Grlnf = Grow $resetBase $o.CAGR1to5 5
    $year10Grlnf = Grow $year5Grlnf $o.CAGR6to10 5
    $policyMargin5 = $o.PreFinOCF5 + $o.NetBorrowing5
    $policyMargin10 = $o.PreFinOCF10 + $o.NetBorrowing10
    $policyOCF5 = $year5Grlnf * $policyMargin5
    $policyOCF10 = $year10Grlnf * $policyMargin10
    Write-Output ('{0,-3} {1,-23} {2,8} {3,12:N0} {4,12:N0} {5,12:N0} {6,12:N0}' -f $o.ID,$o.Name,(Pct $o.Probability),$year5Grlnf,$year10Grlnf,$policyOCF5,$policyOCF10)
    Write-Output ('    margins: Y5 pre-fin {0}, net borrowing {1}, policy {2}; Y10 pre-fin {3}, net borrowing {4}, policy {5}' -f (Pct $o.PreFinOCF5),(Pct $o.NetBorrowing5),(Pct $policyMargin5),(Pct $o.PreFinOCF10),(Pct $o.NetBorrowing10),(Pct $policyMargin10))
}

if ($probabilitySum -ne (D '1.00')) { throw "Probability sum is $probabilitySum, not 1.00" }
Write-Output ("Probability sum = {0} (PASS)" -f $probabilitySum)
