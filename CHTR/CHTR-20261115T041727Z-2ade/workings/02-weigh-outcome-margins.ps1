$ErrorActionPreference = 'Stop'

# CHTR weigh-stage outcome calculations.
# Percentages are of consolidated pro forma revenue on an as-converted,
# common-equivalent economic basis. Dollar inputs are USD millions.
# Primary starting sources: Charter Q3 2026 earnings release and Form 10-Q.

function Assert-Close([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label) {
    if ([math]::Abs([double]($Actual - $Expected)) -gt [double]$Tolerance) {
        throw "$Label failed: expected $Expected +/- $Tolerance, got $Actual"
    }
}

# Required small known-value test before material calculations.
$known = [decimal]2 + [decimal]3
Assert-Close $known ([decimal]5) ([decimal]0) 'Known arithmetic test'
Write-Output "KNOWN TEST: 2 + 3 = $known (PASS)"

# Primary pro forma starting observations, not scenario assumptions.
$proFormaRevenueLtm = [decimal]66500  # Company presentation, rounded.
$proFormaAdjustedEbitdaLtm = [decimal]27299
$proFormaInterestLtm = [decimal]6032
$proFormaSbcLtm = [decimal]661
$proForma2026CapexGuide = [decimal]13000
$proForma2027CapexCeiling = [decimal]11000
$annualCoxPreferredDividend = [decimal]6000 * [decimal]0.06875
$actualTtmRevenue = [decimal]55646
$actualOwnerCashBeforeAcquisition = [decimal]2102
$actualOwnerCashAfterAcquisition = [decimal]-2056

Write-Output "`nPRO FORMA STARTING RATIOS:"
Write-Output ("Adjusted EBITDA margin = {0:N4}%" -f ([decimal]100 * $proFormaAdjustedEbitdaLtm / $proFormaRevenueLtm))
Write-Output ("Interest / revenue = {0:N4}%" -f ([decimal]100 * $proFormaInterestLtm / $proFormaRevenueLtm))
Write-Output ("SBC / revenue = {0:N4}%" -f ([decimal]100 * $proFormaSbcLtm / $proFormaRevenueLtm))
Write-Output ("2026 guided capex / revenue = {0:N4}%" -f ([decimal]100 * $proForma2026CapexGuide / $proFormaRevenueLtm))
Write-Output ("2027 capex ceiling / revenue = {0:N4}%" -f ([decimal]100 * $proForma2027CapexCeiling / $proFormaRevenueLtm))
Write-Output ("Cox preferred annual cash dividend / revenue = {0:N4}%" -f ([decimal]100 * $annualCoxPreferredDividend / $proFormaRevenueLtm))
Write-Output ("Actual TTM owner cash before Cox acquisition reinvestment / actual TTM revenue = {0:N4}%" -f ([decimal]100 * $actualOwnerCashBeforeAcquisition / $actualTtmRevenue))
Write-Output ("Actual TTM owner cash after Cox acquisition reinvestment / actual TTM revenue = {0:N4}%" -f ([decimal]100 * $actualOwnerCashAfterAcquisition / $actualTtmRevenue))

# Midpoint economics used only to reproduce the outcome margin ranges in the
# weigh document. Adjusted EBITDA adds SBC back, so SBC is subtracted here.
# Owner cash margin = EBITDA - SBC - interest - cash tax - capex - WC investment
#                     - other reinvestment - preferred claims + net borrowing.
# NetBorrowingPct is negative when principal is repaid.
$outcomes = @(
    [pscustomobject]@{ Id='O1'; Name='Convergence recovery'; Probability=[decimal]0.23; EbitdaPct=[decimal]44.0; SbcPct=[decimal]1.0; InterestPct=[decimal]7.2; CashTaxPct=[decimal]3.5; CapexPct=[decimal]15.0; WcPct=[decimal]0.3; OtherReinvestPct=[decimal]0.2; PreferredClaimsPct=[decimal]0.7; NetBorrowingPct=[decimal]-1.5 }
    [pscustomobject]@{ Id='O2'; Name='Managed runoff'; Probability=[decimal]0.42; EbitdaPct=[decimal]41.0; SbcPct=[decimal]1.0; InterestPct=[decimal]8.0; CashTaxPct=[decimal]2.8; CapexPct=[decimal]16.5; WcPct=[decimal]0.0; OtherReinvestPct=[decimal]0.2; PreferredClaimsPct=[decimal]0.7; NetBorrowingPct=[decimal]-1.5 }
    [pscustomobject]@{ Id='O3'; Name='Costly defense'; Probability=[decimal]0.20; EbitdaPct=[decimal]37.0; SbcPct=[decimal]1.0; InterestPct=[decimal]8.5; CashTaxPct=[decimal]1.5; CapexPct=[decimal]19.0; WcPct=[decimal]0.0; OtherReinvestPct=[decimal]0.4; PreferredClaimsPct=[decimal]0.7; NetBorrowingPct=[decimal]-0.5 }
    [pscustomobject]@{ Id='O4'; Name='Network displacement'; Probability=[decimal]0.12; EbitdaPct=[decimal]32.0; SbcPct=[decimal]0.8; InterestPct=[decimal]10.0; CashTaxPct=[decimal]0.5; CapexPct=[decimal]18.0; WcPct=[decimal]-0.5; OtherReinvestPct=[decimal]0.2; PreferredClaimsPct=[decimal]0.7; NetBorrowingPct=[decimal]-1.0 }
    [pscustomobject]@{ Id='O5'; Name='Debt restructuring'; Probability=[decimal]0.03; EbitdaPct=[decimal]28.0; SbcPct=[decimal]0.5; InterestPct=[decimal]12.0; CashTaxPct=[decimal]0.0; CapexPct=[decimal]17.0; WcPct=[decimal]-1.0; OtherReinvestPct=[decimal]0.2; PreferredClaimsPct=[decimal]0.7; NetBorrowingPct=[decimal]0.0 }
)

$probabilitySum = [decimal]0
Write-Output "`nOUTCOME MIDPOINT OWNER-CASH MARGINS:"
foreach ($row in $outcomes) {
    $probabilitySum += $row.Probability
    $ownerCashMargin = $row.EbitdaPct - $row.SbcPct - $row.InterestPct - $row.CashTaxPct - $row.CapexPct - $row.WcPct - $row.OtherReinvestPct - $row.PreferredClaimsPct + $row.NetBorrowingPct
    Write-Output ("{0} {1}: probability={2:N2}%; owner-cash margin={3:N2}%" -f $row.Id,$row.Name,([decimal]100 * $row.Probability),$ownerCashMargin)
}

Assert-Close $probabilitySum ([decimal]1) ([decimal]0.000000001) 'Probability sum'
Write-Output ("Probability sum = {0:N10} (PASS)" -f $probabilitySum)
Write-Output "ALL ASSERTIONS PASSED"
