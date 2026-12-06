$ErrorActionPreference = 'Stop'

# Monetary amounts are USD millions. Historical owner cash flow follows the
# required bridge: net income + D&A - capex - ordinary working-capital
# investment - loan-book investment + net borrowing.
[decimal]$selfTest = [decimal]7 + [decimal]5
if ($selfTest -ne [decimal]12) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "Decimal self-test: 7 + 5 = $selfTest"

$history = @(
    [pscustomobject]@{ Period='FY2021'; Revenue=[decimal]7069; NetIncome=[decimal]83; DA=[decimal]204; Capex=[decimal]630; WC=[decimal]1118; Loans=[decimal]2573; NetBorrowing=[decimal]2480 },
    [pscustomobject]@{ Period='FY2022'; Revenue=[decimal]10537; NetIncome=[decimal]482; DA=[decimal]403; Capex=[decimal]455; WC=[decimal]761; Loans=[decimal]2314; NetBorrowing=[decimal]1084 },
    [pscustomobject]@{ Period='FY2023'; Revenue=[decimal]15107; NetIncome=[decimal]987; DA=[decimal]524; Capex=[decimal]509; WC=[decimal]232; Loans=[decimal]1485; NetBorrowing=[decimal]122 },
    [pscustomobject]@{ Period='FY2024'; Revenue=[decimal]20777; NetIncome=[decimal]1911; DA=[decimal]617; Capex=[decimal]860; WC=[decimal]1438; Loans=[decimal]3412; NetBorrowing=[decimal]2011 },
    [pscustomobject]@{ Period='FY2025'; Revenue=[decimal]28893; NetIncome=[decimal]1997; DA=[decimal]818; Capex=[decimal]1327; WC=[decimal]602; Loans=[decimal]6659; NetBorrowing=[decimal]2962 },
    [pscustomobject]@{ Period='TTM Sep-26'; Revenue=[decimal]38523; NetIncome=[decimal]1890; DA=[decimal]1082; Capex=[decimal]1642; WC=[decimal]1524; Loans=[decimal]8285; NetBorrowing=[decimal]5259 }
)

Write-Output "`nHistorical owner cash flow and margin:"
foreach ($row in $history) {
    [decimal]$ownerCash = $row.NetIncome + $row.DA - $row.Capex - $row.WC - $row.Loans + $row.NetBorrowing
    [decimal]$margin = [decimal]100 * $ownerCash / $row.Revenue
    Write-Output ("{0}: {1} + {2} - {3} - {4} - {5} + {6} = {7}; margin={8:N4}%" -f $row.Period, $row.NetIncome, $row.DA, $row.Capex, $row.WC, $row.Loans, $row.NetBorrowing, $ownerCash, $margin)
}

# Loans over 90 days past due are summed from each aging bucket disclosed in
# the Q3 2026 10-Q. This reconciles to the presentation's rounded ratios.
[decimal]$over90Sep26 = [decimal]457 + 453 + 403 + 395 + 419 + 351 + 331 + 331 + 317
[decimal]$over90Dec25 = [decimal]333 + 286 + 256 + 228 + 206 + 206 + 187 + 210 + 186
[decimal]$grossSep26 = [decimal]17884
[decimal]$grossDec25 = [decimal]12508
Write-Output "`nCredit aging checks:"
Write-Output ("Sep-26 over-90 past due={0}; ratio={1:N4}%" -f $over90Sep26, ([decimal]100 * $over90Sep26 / $grossSep26))
Write-Output ("Dec-25 over-90 past due={0}; ratio={1:N4}%" -f $over90Dec25, ([decimal]100 * $over90Dec25 / $grossDec25))

# Subjective unconditional probabilities selected after weighing the evidence.
$probabilities = [ordered]@{
    O1_FinancialDistress = [decimal]0.02
    O2_CreditFracture = [decimal]0.14
    O3_EcosystemErosion = [decimal]0.17
    O4_AdaptivePlatform = [decimal]0.43
    O5_FlywheelCompounding = [decimal]0.24
}
[decimal]$probabilitySum = 0
Write-Output "`nOutcome probabilities:"
foreach ($entry in $probabilities.GetEnumerator()) {
    $probabilitySum += $entry.Value
    Write-Output ("{0}={1:P2}" -f $entry.Key, $entry.Value)
}
Write-Output ("Probability sum={0}" -f $probabilitySum)
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw 'Probabilities do not sum to one within 1e-9.' }

# Owner-cash-margin ranges are scenario-sizing judgments, not forecasts. Each
# tuple is Periods 1-3, Periods 4-6 and Periods 7-10, respectively.
$marginRanges = @(
    [pscustomobject]@{ Outcome='O2 Credit fracture'; P1to3='-12% to -4%'; P4to6='-4% to 2%'; P7to10='2% to 6%' },
    [pscustomobject]@{ Outcome='O3 Ecosystem erosion'; P1to3='-8% to -2%'; P4to6='-3% to 2%'; P7to10='0% to 4%' },
    [pscustomobject]@{ Outcome='O4 Adaptive platform'; P1to3='-5% to 1%'; P4to6='3% to 7%'; P7to10='6% to 10%' },
    [pscustomobject]@{ Outcome='O5 Flywheel compounding'; P1to3='-5% to 1%'; P4to6='5% to 10%'; P7to10='10% to 14%' }
)
Write-Output "`nOwner-cash-margin sizing judgments:"
foreach ($row in $marginRanges) {
    Write-Output ("{0}: P1-3 {1}; P4-6 {2}; P7-10 {3}" -f $row.Outcome, $row.P1to3, $row.P4to6, $row.P7to10)
}

$valuationDate = [datetime]'2026-11-09'
Write-Output "`nNamed forecast periods:"
1..10 | ForEach-Object {
    $start = $valuationDate.AddYears($_ - 1)
    $end = $valuationDate.AddYears($_).AddDays(-1)
    Write-Output ("P{0}: {1:yyyy-MM-dd} through {2:yyyy-MM-dd}" -f $_, $start, $end)
}

# Priority makes otherwise cross-cutting future states unique: distress first,
# credit fracture second, ecosystem erosion third, flywheel fourth, and the
# adaptive platform as the residual. The ten unordered pairs are listed so the
# research document can explicitly audit each overlap.
$outcomes = @('O1 Financial distress','O2 Credit fracture','O3 Ecosystem erosion','O4 Adaptive platform','O5 Flywheel compounding')
Write-Output "`nPairwise overlap audit pairs:"
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    for ($j = $i + 1; $j -lt $outcomes.Count; $j++) {
        Write-Output ("{0} vs {1}" -f $outcomes[$i], $outcomes[$j])
    }
}
