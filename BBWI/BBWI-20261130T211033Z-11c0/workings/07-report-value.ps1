$ErrorActionPreference = 'Stop'

# November 30, 2026. Coupon expense and principal in USD millions.
# Market-rate inputs were evaluated before looking up the regular-session close.
$annualNoteCoupons = [decimal]225.589
$notePrincipal = [decimal]3382
$ordinaryEquityPremium = [decimal]0.035
$quote = [decimal]18.70
$quoteDate = '2026-11-30'

# Reviewed outcome table, with source probabilities and values as published.
$outcomes = @(
    @{ Name='Owned Retail Renewal'; Probability=[decimal]0.35; Value=[decimal]51.83 }
    @{ Name='Partner Channel Pivot'; Probability=[decimal]0.15; Value=[decimal]43.68 }
    @{ Name='Store Demand Erosion'; Probability=[decimal]0.45; Value=[decimal]22.59 }
    @{ Name='Supply Moat Loss'; Probability=[decimal]0.04; Value=[decimal]15.71 }
    @{ Name='Creditor Restructuring'; Probability=[decimal]0.01; Value=[decimal]0.00 }
)
# Last published applicable tests, all in USD per share.
$sensitivities = [ordered]@{
    'Owned Retail Renewal'=@(59.85,45.72,48.30,53.48)
    'Partner Channel Pivot'=@(50.69,38.40,40.00,44.29)
    'Store Demand Erosion'=@(25.41,20.36,22.59,21.95)
    'Supply Moat Loss'=@(17.40,14.32,15.71,15.28)
    'Creditor Restructuring'=@(0,0,0,$null)
}

function Round-ReportPrice([decimal]$Amount) {
    $digits = 0
    if ([math]::Abs($Amount) -lt 5) { $digits = 2 }
    [math]::Round($Amount,$digits,[MidpointRounding]::AwayFromZero).ToString(
        "F$digits",[cultureinfo]::InvariantCulture)
}

if (([decimal]0.25*4+[decimal]0.75*8) -ne 7 -or (Round-ReportPrice ([decimal]4.82)) -ne '4.82') {
    throw 'Known arithmetic check failed.'
}
$couponYield = $annualNoteCoupons/$notePrincipal
$marketRate = [math]::Round(($couponYield+$ordinaryEquityPremium)*200,0,[MidpointRounding]::AwayFromZero)/200
$weights = [decimal]0
$weighted = [decimal]0
foreach ($outcome in $outcomes) {
    $weights += $outcome.Probability
    $weighted += $outcome.Probability*$outcome.Value
    "$($outcome.Name): $($outcome.Probability) / $(Round-ReportPrice $outcome.Value)"
}
if ($weights -ne 1 -or $weighted -ne [decimal]35.4864) { throw 'Outcome table reconciliation failed.' }
if ($quote -le $outcomes[3].Value -or $quote -ge $outcomes[2].Value) { throw 'Quote location needs updating.' }
"Company coupon anchor $couponYield; market rate $marketRate."
"Weighted fair value $weighted, displayed $(Round-ReportPrice $weighted)."
"Closing price $quoteDate : $quote, displayed $(Round-ReportPrice $quote)."
foreach ($entry in $sensitivities.GetEnumerator()) {
    $formatted = foreach ($value in $entry.Value) {
        if ($null -eq $value) { 'N/A' } else { Round-ReportPrice ([decimal]$value) }
    }
    "$($entry.Key): $($formatted -join ' / ')"
}
