# ADNT weigh-stage outcome sizing
# Units: USD millions except percentages and probabilities.
# Valuation date: 2026-11-10.
# This script sizes operating paths but does not discount cash flow or calculate fair value.
#
# Primary inputs:
#   Adient preliminary FY2026 results, furnished 2026-11-04
#   Adient Q4 FY2026 earnings presentation and call, 2026-11-04
#   Adient FY2025 Form 10-K and Q3 FY2026 Form 10-Q

$ErrorActionPreference = 'Stop'

$sanity = [decimal]2 + [decimal]3
if ($sanity -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { throw 'Percentage denominator cannot be zero.' }
    return [decimal]100 * $numerator / $denominator
}

$valuationDate = [datetime]'2026-11-10'

$fy26Revenue = [decimal]15168
$fy26AdjustedEbitda = [decimal]884
$fy27RevenueGuideLow = [decimal]14800
$fy27RevenueGuideHigh = [decimal]15000
$fy27EbitdaGuideLow = [decimal]900
$fy27EbitdaGuideHigh = [decimal]925
$fy27RevenueGuideMid = ($fy27RevenueGuideLow + $fy27RevenueGuideHigh) / [decimal]2
$fy27EbitdaGuideMid = ($fy27EbitdaGuideLow + $fy27EbitdaGuideHigh) / [decimal]2

$probabilities = [ordered]@{
    W1_LocalizedRenewal = [decimal]'0.23'
    W2_IncumbentBalance = [decimal]'0.45'
    W3_FootprintErosion = [decimal]'0.21'
    W4_StrategicCombination = [decimal]'0.08'
    W5_CreditorReset = [decimal]'0.03'
}

$probabilitySum = [decimal]0
foreach ($value in $probabilities.Values) { $probabilitySum += $value }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Outcome probabilities sum to $probabilitySum, not 1."
}

# Owner-cash margin follows the required bridge:
# normalized NI attributable margin + D&A margin - capex margin
# - trade working-capital investment margin - other identified reinvestment margin
# + net-borrowing margin.
# Other identified reinvestment is zero in these numerical paths because no separate
# public amount was established. This is a disclosure limitation, not a claim that
# all economic reinvestment is zero; much of it is already in NI, capex or working capital.
function New-Anchor(
    [int]$Period,
    [decimal]$Revenue,
    [decimal]$EbitdaMargin,
    [decimal]$NetIncomeMargin,
    [decimal]$DandAMargin,
    [decimal]$CapexMargin,
    [decimal]$TradeWcInvestmentMargin,
    [decimal]$NetBorrowingMargin,
    [decimal]$OtherReinvestmentMargin = [decimal]0
) {
    $ownerCashMargin = $NetIncomeMargin + $DandAMargin - $CapexMargin -
        $TradeWcInvestmentMargin - $OtherReinvestmentMargin + $NetBorrowingMargin
    return [pscustomobject]@{
        Period = $Period
        EndDate = $valuationDate.AddYears($Period).ToString('yyyy-MM-dd')
        Revenue = $Revenue
        EbitdaMargin = $EbitdaMargin
        NetIncomeMargin = $NetIncomeMargin
        DandAMargin = $DandAMargin
        CapexMargin = $CapexMargin
        TradeWcInvestmentMargin = $TradeWcInvestmentMargin
        OtherReinvestmentMargin = $OtherReinvestmentMargin
        NetBorrowingMargin = $NetBorrowingMargin
        OwnerCashMargin = $ownerCashMargin
        OwnerCash = $Revenue * $ownerCashMargin / [decimal]100
    }
}

$paths = [ordered]@{
    W1_LocalizedRenewal = @(
        (New-Anchor 1 14900 6.1 0.9 2.2 2.1 0.0 0.0),
        (New-Anchor 3 15800 6.6 1.8 2.1 1.9 0.1 0.0),
        (New-Anchor 5 16800 6.8 2.3 2.0 1.8 0.1 -0.1),
        (New-Anchor 10 19000 6.8 2.5 2.0 1.8 0.1 0.0)
    )
    W2_IncumbentBalance = @(
        (New-Anchor 1 14900 6.0 0.7 2.2 2.1 0.0 0.0),
        (New-Anchor 3 15000 6.0 1.1 2.2 2.0 0.1 0.0),
        (New-Anchor 5 15500 5.9 1.2 2.1 2.0 0.1 0.0),
        (New-Anchor 10 16700 5.8 1.2 2.1 2.0 0.1 0.0)
    )
    W3_FootprintErosion = @(
        (New-Anchor 1 14600 5.5 0.1 2.2 2.0 0.2 0.1),
        (New-Anchor 3 13800 4.5 -0.5 2.1 1.7 0.3 0.3),
        (New-Anchor 5 13000 4.5 -0.2 2.0 1.6 0.2 0.0),
        (New-Anchor 10 12500 4.8 0.3 1.9 1.7 0.1 -0.1)
    )
}

Write-Output "Sanity check: 2 + 3 = $sanity"
Write-Output "Probability sum: $probabilitySum"
Write-Output ("Preliminary FY2026 adjusted EBITDA margin: {0:N3}%" -f (Pct $fy26AdjustedEbitda $fy26Revenue))
Write-Output ("FY2027 guidance midpoint margin: {0:N3}% = {1:N1} / {2:N0}" -f
    (Pct $fy27EbitdaGuideMid $fy27RevenueGuideMid), $fy27EbitdaGuideMid, $fy27RevenueGuideMid)

Write-Output ''
Write-Output 'Period ends (twelve-month periods from valuation date)'
1..10 | ForEach-Object {
    Write-Output ('P{0}: {1}' -f $_, $valuationDate.AddYears($_).ToString('yyyy-MM-dd'))
}

foreach ($pathName in $paths.Keys) {
    Write-Output ''
    Write-Output $pathName
    Write-Output ('{0,3} {1,11} {2,10} {3,9} {4,8} {5,8} {6,8} {7,8} {8,8} {9,9} {10,10}' -f
        'P','End date','Revenue','EBITDA%','NI%','D&A%','Capex%','WC%','Borrow%','OwnerCF%','Owner cash')
    foreach ($a in $paths[$pathName]) {
        Write-Output ('{0,3} {1,11} {2,10:N0} {3,8:N1}% {4,7:N1}% {5,7:N1}% {6,7:N1}% {7,7:N1}% {8,7:N1}% {9,8:N1}% {10,10:N0}' -f
            $a.Period,$a.EndDate,$a.Revenue,$a.EbitdaMargin,$a.NetIncomeMargin,
            $a.DandAMargin,$a.CapexMargin,$a.TradeWcInvestmentMargin,
            $a.NetBorrowingMargin,$a.OwnerCashMargin,$a.OwnerCash)
    }
}

# Strategic-combination reference: this is arithmetic only, not a transaction forecast.
$fy26EmeaRevenue = [decimal]4742
$fy26EmeaEbitda = [decimal]125
$fy26NonEmeaRevenue = $fy26Revenue - $fy26EmeaRevenue
$fy26NonEmeaEbitdaArithmetic = $fy26AdjustedEbitda - $fy26EmeaEbitda

Write-Output ''
Write-Output 'Strategic-combination sizing reference (not pro forma)' 
Write-Output ('FY2026 EMEA revenue share: {0:N2}%; EMEA EBITDA margin: {1:N2}%' -f
    (Pct $fy26EmeaRevenue $fy26Revenue), (Pct $fy26EmeaEbitda $fy26EmeaRevenue))
Write-Output ('Arithmetic ex-EMEA revenue: {0:N0}; arithmetic consolidated EBITDA less EMEA EBITDA: {1:N0}' -f
    $fy26NonEmeaRevenue,$fy26NonEmeaEbitdaArithmetic)
