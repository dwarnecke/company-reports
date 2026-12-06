# Salesforce (CRM) stage 05 comparison calculations.
# Re-bases outside consensus to the valuation-date periods, compares it with
# the refute-corrected model, decomposes the W2 net-income gap, and computes
# convention-only valuation diagnostics. USD millions except per share.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the independently reconstructed model objects and functions from stage
# 04. Suppress its report output; all stage-05 inputs are stated again below.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

"DECIMAL CHECK: 0.1 + 0.2 = $((D '.1') + (D '.2'))"

$valuationDate = [datetime]'2026-11-14'
$period1End = [datetime]'2027-11-14'
$period2End = [datetime]'2028-11-14'
$fiscalYearEnd = [datetime]'2027-01-31'
$firstFiscalDays = (D (($fiscalYearEnd - $valuationDate).Days).ToString())
$nextFiscalDays = (D '365') - $firstFiscalDays

# S&P Global Market Intelligence consensus surfaced by Simply Wall St on
# 2026-11-14. "Earnings" is GAAP net income; the source's separately displayed
# EPS series is adjusted and is deliberately not mixed into this GAAP bridge.
$consensus = [ordered]@{
    FY27 = [ordered]@{ Revenue = D '46295'; NetIncome = D '8755'; Analysts = D '46' }
    FY28 = [ordered]@{ Revenue = D '50781'; NetIncome = D '8072'; Analysts = D '47' }
    FY29 = [ordered]@{ Revenue = D '55668'; NetIncome = D '9646'; Analysts = D '31' }
}

function Rebase([decimal]$first, [decimal]$second) {
    $first * $firstFiscalDays / (D '365') + $second * $nextFiscalDays / (D '365')
}

$consensusP1Revenue = Rebase $consensus.FY27.Revenue $consensus.FY28.Revenue
$consensusP1NI = Rebase $consensus.FY27.NetIncome $consensus.FY28.NetIncome
$consensusP2Revenue = Rebase $consensus.FY28.Revenue $consensus.FY29.Revenue
$consensusP2NI = Rebase $consensus.FY28.NetIncome $consensus.FY29.NetIncome

# Corrected model objects: W3 has the acquisition-price and terminal-return
# corrections; the other operating schedules are unchanged from stage 04.
$corrected = $afterAcquisitionCorrections
$weightedP1Revenue = D '0'; $weightedP1NI = D '0'
$weightedP2Revenue = D '0'; $weightedP2NI = D '0'
foreach ($o in $outcomes) {
    $x = $corrected[$o.Id]
    $weightedP1Revenue += $o.Prob * $x.Rows[0].Revenue
    $weightedP1NI += $o.Prob * $x.Rows[0].NI
    $weightedP2Revenue += $o.Prob * $x.Rows[1].Revenue
    $weightedP2NI += $o.Prob * $x.Rows[1].NI
}
$w2P1Revenue = $corrected.W2.Rows[0].Revenue
$w2P1NI = $corrected.W2.Rows[0].NI
$w2P2Revenue = $corrected.W2.Rows[1].Revenue
$w2P2NI = $corrected.W2.Rows[1].NI
$weightedP5Revenue = D '0'
foreach ($o in $outcomes) { $weightedP5Revenue += $o.Prob*$corrected[$o.Id].Rows[4].Revenue }
# [math]::Pow is sufficient for this display-only five-year CAGR; every DCF
# discount factor remains repeated decimal multiplication in stage 04.
$weightedFiveYearCagr = [math]::Pow([double]($weightedP5Revenue/(D '43938')),[double](1/5))-(D '1')

"REBASE"
"Valuation=$($valuationDate.ToString('yyyy-MM-dd')); P1=$($period1End.ToString('yyyy-MM-dd')); P2=$($period2End.ToString('yyyy-MM-dd')); FY27 days=$firstFiscalDays; following-FY days=$nextFiscalDays"
"Period | Series | Revenue | Net income | EPS on corrected shares"
"P1 | S&P consensus GAAP | $(F $consensusP1Revenue 3) | $(F $consensusP1NI 3) | $(F ($consensusP1NI/$correctedShares) 4)"
"P1 | Probability-weighted model | $(F $weightedP1Revenue 3) | $(F $weightedP1NI 3) | $(F ($weightedP1NI/$correctedShares) 4)"
"P1 | W2 Installed Harvest | $(F $w2P1Revenue 3) | $(F $w2P1NI 3) | $(F ($w2P1NI/$correctedShares) 4)"
"P2 | S&P consensus GAAP | $(F $consensusP2Revenue 3) | $(F $consensusP2NI 3) | $(F ($consensusP2NI/$correctedShares) 4)"
"P2 | Probability-weighted model | $(F $weightedP2Revenue 3) | $(F $weightedP2NI 3) | $(F ($weightedP2NI/$correctedShares) 4)"
"P2 | W2 Installed Harvest | $(F $w2P2Revenue 3) | $(F $w2P2NI 3) | $(F ($w2P2NI/$correctedShares) 4)"
"Weighted P5 revenue=$(F $weightedP5Revenue 3); CAGR from TTM revenue=$(F ([decimal]$weightedFiveYearCagr) 6)"

# Gap bridge. Basis includes only items supported by the filing:
# (1) linear re-basing leaks a portion of the already-recognized FY27 H1
#     strategic-investment gain into P1, even though the model separately
#     values the strategic-investment asset; and
# (2) the consensus GAAP series includes investment income on marketable
#     securities, while the model removes income earned by excess assets.
$gapTax = D '.223'
$strategicGainH1FY27 = D '3171'
$annualizedInterestIncome = (D '206') * (D '2')
$p1StrategicBasis = $strategicGainH1FY27 * ((D '1')-$gapTax) * $firstFiscalDays/(D '365')
$p1InterestBasis = $annualizedInterestIncome * ((D '1')-$gapTax)
$p2InterestBasis = $p1InterestBasis
$p1Basis = $p1StrategicBasis + $p1InterestBasis
$p2Basis = $p2InterestBasis
$p1Gap = $consensusP1NI - $w2P1NI
$p2Gap = $consensusP2NI - $w2P2NI
$p1Scale = ($consensusP1Revenue-$w2P1Revenue)*($w2P1NI/$w2P1Revenue)
$p2Scale = ($consensusP2Revenue-$w2P2Revenue)*($w2P2NI/$w2P2Revenue)
$p1Margin = $p1Gap-$p1Basis-$p1Scale
$p2Margin = $p2Gap-$p2Basis-$p2Scale

"GAP BRIDGE"
"P1 gap=$(F $p1Gap 3); strategic basis=$(F $p1StrategicBasis 3); interest basis=$(F $p1InterestBasis 3); total basis=$(F $p1Basis 3); scale=$(F $p1Scale 3); margin=$(F $p1Margin 3); check=$(F ($p1Basis+$p1Scale+$p1Margin) 3)"
"P2 gap=$(F $p2Gap 3); interest basis=$(F $p2Basis 3); scale=$(F $p2Scale 3); margin=$(F $p2Margin 3); check=$(F ($p2Basis+$p2Scale+$p2Margin) 3)"

# Refute-corrected weighted value on corrected shares.
$weightedBase = D '0'
foreach ($o in $outcomes) { $weightedBase += $o.Prob*($corrected[$o.Id].Equity/$correctedShares) }

function Weighted-RunValue([decimal]$rate, [decimal]$terminalGrowthOverride, [decimal]$terminalReturnOverride) {
    $savedRate = $r
    $r = $rate
    $sum = D '0'
    foreach ($o in $outcomes) {
        $savedGrowth = $o.TG
        if ($terminalGrowthOverride -ge (D '0')) { $o.TG = $terminalGrowthOverride }
        $tr = if ($terminalReturnOverride -gt (D '0')) { $terminalReturnOverride } elseif ($o.Id -eq 'W3') { $terminalAcquisitionRONIC } else { $o.TR }
        $x = if ($o.Id -eq 'W3') { Run-Dcf $o $true $tr } else { Run-Dcf $o $false $tr }
        $sum += $o.Prob*($x.Equity/$correctedShares)
        $o.TG = $savedGrowth
    }
    $r = $savedRate
    $sum
}

# Convention-only diagnostics. These are not applications to the model.
$atNinePercent = Weighted-RunValue (D '.09') (D '-1') (D '-1')
$atTwoPercentTerminalGrowth = Weighted-RunValue (D '.0956') (D '.02') (D '-1')
$atHurdleTerminalReturn = Weighted-RunValue (D '.0956') (D '-1') (D '.0956')
$w1W2AtHurdle = D '0'
foreach ($o in $outcomes) {
    if ($o.Id -in @('W1','W2')) { $x=Run-Dcf $o $false (D '.0956') }
    else { $x=$corrected[$o.Id] }
    $w1W2AtHurdle += $o.Prob*($x.Equity/$correctedShares)
}

"VALUATION BRIDGE DIAGNOSTICS"
"Base corrected weighted=$(F $weightedBase 4)"
"Rate 9.00% only=$(F $atNinePercent 4); effect=$(F ($atNinePercent-$weightedBase) 4)"
"Terminal growth 2.00% only=$(F $atTwoPercentTerminalGrowth 4); effect=$(F ($atTwoPercentTerminalGrowth-$weightedBase) 4)"
"Terminal RONIC 9.56% only=$(F $atHurdleTerminalReturn 4); effect=$(F ($atHurdleTerminalReturn-$weightedBase) 4)"
"W1/W2 terminal RONIC 9.56% only=$(F $w1W2AtHurdle 4); effect=$(F ($w1W2AtHurdle-$weightedBase) 4)"

# Financing check against S&P's March downgrade trigger. The latest reported
# rating action is outside evidence; this calculation uses only modeled debt
# and operating income plus D&A as a transparent EBITDA proxy.
"FINANCING DIAGNOSTIC"
foreach ($o in $outcomes) {
    $x = $corrected[$o.Id]
    foreach ($index in @(0,1,9)) {
        $row=$x.Rows[$index]
        $ebitdaProxy=$row.OpIncome+$row.DA
        $grossDebtToEbitda=$row.ClosingDebt/$ebitdaProxy
        "$($o.Id) P$($index+1) closing debt=$(F $row.ClosingDebt 2); EBITDA proxy=$(F $ebitdaProxy 2); gross debt/EBITDA=$(F $grossDebtToEbitda 3)x"
    }
}
