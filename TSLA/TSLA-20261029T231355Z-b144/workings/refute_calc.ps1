$ErrorActionPreference = 'Stop'

# Load only the Model stage's stated scenario-driver inputs.  All audit formulas
# below are independently reimplemented.  Monetary amounts are USD millions.
$null = . .\model_calc.ps1

$rAudit = [decimal]0.0498 + [decimal]0.0420
$gAudit = [decimal]0.0180
$sharesAudit = [decimal]3952.757946
$stubAudit = ([decimal]-1331 * [decimal]29) / [decimal]365
$nonOperatingAudit = `
    ([decimal]17853 + [decimal]27594 - [decimal]15000 - [decimal]231) + `
    [decimal]2865 + [decimal]962 - [decimal]9284 - [decimal]256 + $stubAudit
$openingIcAudit = `
    ([decimal]15000 + [decimal]4636 + [decimal]14092 + [decimal]6227 + `
     [decimal]4047 + [decimal]4453 + [decimal]50591 + [decimal]6555 + `
     [decimal]7908 + ([decimal]12599 - [decimal]2865)) - `
    ([decimal]17239 + [decimal]17205 + [decimal]4661 + [decimal]4126 + [decimal]14874)

$ttm = [ordered]@{
    Revenue = [decimal]94827 + [decimal]78669 - [decimal]69926
    CommonNI = [decimal]3794 + [decimal]2378 - [decimal]2954
    DA = [decimal]6148 + [decimal]5061 - [decimal]4505
    Capex = [decimal]8527 + [decimal]13014 - [decimal]6134
    WCInvestment = [decimal]-642 + [decimal]-4368 - [decimal]-856
    SBC = [decimal]2825 + [decimal]3346 - [decimal]1871
}
$ttmOwnerCash = $ttm.CommonNI + $ttm.DA - $ttm.Capex - $ttm.WCInvestment

function Audit-Scenario($s) {
    $rows = @()
    $priorBots = [decimal]0
    $ic = $openingIcAudit
    $pv = [decimal]0
    $discountPower = [decimal]1
    for ($i = 0; $i -lt 10; $i++) {
        $auto = $s.Deliveries[$i] * $s.Asp[$i] * [decimal]1000
        $energy = $s.EnergyGwh[$i] * $s.EnergyPrice[$i]
        $fsd = $s.FsdSubs[$i] * $s.FsdArpu[$i]
        $mobility = $s.MobilityFleet[$i] * $s.MobilityRevPerVehicle[$i] * [decimal]1000
        $annualBots = $s.BotsCumulative[$i] - $priorBots
        if ($annualBots -lt [decimal]0) { $annualBots = [decimal]0 }
        $robotics = ($annualBots * $s.BotPrice[$i] * [decimal]1000) + `
                    ($s.BotsCumulative[$i] * $s.BotService[$i] * [decimal]1000)
        $revenue = $auto + $energy + $s.Services[$i] + $fsd + $mobility + $robotics
        $commonNi = $revenue * $s.NetMargin[$i]
        $nci = $revenue * [decimal]0.0005
        $tax = [decimal]0
        if ($commonNi -gt [decimal]0) {
            $tax = (($commonNi + $nci) / ([decimal]1 - $s.TaxRate[$i])) * $s.TaxRate[$i]
        }
        $pretax = $commonNi + $nci + $tax
        $opIncome = $pretax + [decimal]348
        $da = $revenue * $s.DaPct[$i]
        $capex = $revenue * $s.CapexPct[$i]
        $wc = $revenue * $s.WcPct[$i]
        $other = $revenue * $s.OtherPct[$i]
        $ownerCash = $commonNi + $da - $capex - $wc - $other
        $reinvestment = $capex - $da + $wc + $other
        $ic += $reinvestment
        $discountPower *= ([decimal]1 + $rAudit)
        $df = [decimal]1 / $discountPower
        $pv += $ownerCash * $df
        $rows += [pscustomobject]@{
            Period = $i + 1; Revenue = $revenue; CommonNI = $commonNi;
            OpIncome = $opIncome; TaxRate = $s.TaxRate[$i]; DA = $da;
            Capex = $capex; WC = $wc; Other = $other; OwnerCash = $ownerCash;
            Reinvestment = $reinvestment; IC = $ic; DF = $df
        }
        $priorBots = $s.BotsCumulative[$i]
    }
    $zeroTerminal = $s.Id -eq 'R' -or $s.Id -eq 'D'
    $pvTv = [decimal]0
    $tv = [decimal]0
    if (-not $zeroTerminal) {
        $tv = ($rows[9].OwnerCash * ([decimal]1 + $gAudit)) / ($rAudit - $gAudit)
        $pvTv = $tv * $rows[9].DF
    }
    $equity = $pv + $pvTv + $nonOperatingAudit
    $perShareUnfloored = $equity / $sharesAudit
    $perShare = $perShareUnfloored
    if ($perShare -lt [decimal]0) { $perShare = [decimal]0 }

    # Correct P8-ratio hold sensitivity: retain P8 NI, D&A, capex, WC and other
    # ratios through both P9 and P10, and into P11 terminal cash flow.
    $p8OwnerMargin = $s.NetMargin[7] + $s.DaPct[7] - $s.CapexPct[7] - $s.WcPct[7] - $s.OtherPct[7]
    $fadePv = $pv
    $fadePv -= $rows[8].OwnerCash * $rows[8].DF
    $fadePv -= $rows[9].OwnerCash * $rows[9].DF
    $fadeP9Cash = $rows[8].Revenue * $p8OwnerMargin
    $fadeP10Cash = $rows[9].Revenue * $p8OwnerMargin
    $fadePv += $fadeP9Cash * $rows[8].DF
    $fadePv += $fadeP10Cash * $rows[9].DF
    $fadePvTv = [decimal]0
    if (-not $zeroTerminal) {
        $fadeTv = ($fadeP10Cash * ([decimal]1 + $gAudit)) / ($rAudit - $gAudit)
        $fadePvTv = $fadeTv * $rows[9].DF
    }
    $fadePerShare = ($fadePv + $fadePvTv + $nonOperatingAudit) / $sharesAudit
    if ($fadePerShare -lt [decimal]0) { $fadePerShare = [decimal]0 }

    # Operating-balance-sheet roll.  Keep disclosed operating current
    # liabilities and other operating liabilities constant, roll net working
    # capital through operating current assets, and roll long-lived assets by
    # capex less D&A plus identified other reinvestment.
    $cash = [decimal]15000
    $currentAssets = [decimal]4636 + [decimal]14092 + [decimal]6227
    $currentLiabilities = [decimal]17239 + [decimal]17205 + [decimal]4661
    $longAssets = [decimal]4047 + [decimal]4453 + [decimal]50591 + `
                  [decimal]6555 + [decimal]7908 + ([decimal]12599 - [decimal]2865)
    $otherLiabilities = [decimal]4126 + [decimal]14874
    $maxImbalance = [decimal]0
    $lastBs = $null
    foreach ($row in $rows) {
        $currentAssets += $row.WC
        $longAssets += $row.Capex - $row.DA + $row.Other
        $assets = $cash + $currentAssets + $longAssets
        $liabilities = $currentLiabilities + $otherLiabilities
        $check = $assets - $liabilities - $row.IC
        if ($check -lt [decimal]0) { $absolute = -$check } else { $absolute = $check }
        if ($absolute -gt $maxImbalance) { $maxImbalance = $absolute }
        $lastBs = [pscustomobject]@{Assets=$assets; Liabilities=$liabilities; IC=$row.IC; Check=$check}
    }

    $nopat = $rows[9].OpIncome * ([decimal]1 - $rows[9].TaxRate)
    $reinvestmentRateNopat = [decimal]0
    $ronicNopat = [decimal]0
    if ($nopat -ne [decimal]0) { $reinvestmentRateNopat = $rows[9].Reinvestment / $nopat }
    if ($reinvestmentRateNopat -ne [decimal]0) { $ronicNopat = $gAudit / $reinvestmentRateNopat }

    return [pscustomobject]@{
        Id=$s.Id; Probability=$s.Probability; Rows=$rows; PV=$pv; TV=$tv; PVTV=$pvTv;
        Equity=$equity; PerShare=$perShare; PerShareUnfloored=$perShareUnfloored;
        FadePerShare=$fadePerShare; MaxBsImbalance=$maxImbalance; LastBS=$lastBs;
        NOPAT=$nopat; ReinvestmentRateNOPAT=$reinvestmentRateNopat; RONICNOPAT=$ronicNopat
    }
}

$audit = @{}
foreach ($scenario in @($R,$M,$S,$B,$E,$D,$P)) { $audit[$scenario.Id] = Audit-Scenario $scenario }
$audit['C'] = [pscustomobject]@{Id='C';Probability=[decimal]0.05;PerShare=$audit['P'].PerShare;FadePerShare=$audit['P'].FadePerShare}

$weightedAudit = `
    [decimal]0.01*$audit['R'].PerShare + [decimal]0.05*$audit['C'].PerShare + `
    [decimal]0.21*$audit['M'].PerShare + [decimal]0.10*$audit['S'].PerShare + `
    [decimal]0.06*$audit['B'].PerShare + [decimal]0.18*$audit['E'].PerShare + `
    [decimal]0.08*$audit['D'].PerShare + [decimal]0.31*$audit['P'].PerShare

$weightedFade = `
    [decimal]0.01*$audit['R'].FadePerShare + [decimal]0.05*$audit['C'].FadePerShare + `
    [decimal]0.21*$audit['M'].FadePerShare + [decimal]0.10*$audit['S'].FadePerShare + `
    [decimal]0.06*$audit['B'].FadePerShare + [decimal]0.18*$audit['E'].FadePerShare + `
    [decimal]0.08*$audit['D'].FadePerShare + [decimal]0.31*$audit['P'].FadePerShare

$probabilitySum = [decimal]0.01+[decimal]0.05+[decimal]0.21+[decimal]0.10+` 
                  [decimal]0.06+[decimal]0.18+[decimal]0.08+[decimal]0.31

function Audit-ValueAtRate($a, [decimal]$rate, [bool]$zeroTerminal) {
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $a.Rows) {
        $factor *= ([decimal]1 + $rate)
        $pv += $row.OwnerCash / $factor
    }
    if (-not $zeroTerminal) {
        $tv = ($a.Rows[9].OwnerCash * ([decimal]1 + $gAudit)) / ($rate - $gAudit)
        $pv += $tv / $factor
    }
    return $pv + $nonOperatingAudit
}

"KNOWN_TEST=$([decimal]2+[decimal]3)"
"TTM Revenue=$($ttm.Revenue) CommonNI=$($ttm.CommonNI) DA=$($ttm.DA) Capex=$($ttm.Capex) WC=$($ttm.WCInvestment) SBC=$($ttm.SBC) OwnerCash=$ttmOwnerCash"
"RATE=$rAudit NONOPERATING=$nonOperatingAudit OPENING_IC=$openingIcAudit PROB_SUM=$probabilitySum"
foreach ($id in @('R','C','M','S','B','E','D','P')) {
    $a=$audit[$id]
    if ($id -eq 'C') {
        "$id|Value=$($a.PerShare)|Fade=$($a.FadePerShare)"
    } else {
        "$id|PV=$($a.PV)|PVTV=$($a.PVTV)|Equity=$($a.Equity)|Unfloored=$($a.PerShareUnfloored)|Value=$($a.PerShare)|Fade=$($a.FadePerShare)|NOPAT=$($a.NOPAT)|RR_NOPAT=$($a.ReinvestmentRateNOPAT)|RONIC_NOPAT=$($a.RONICNOPAT)|BS_MAX_ERR=$($a.MaxBsImbalance)|P10Assets=$($a.LastBS.Assets)|P10Liab=$($a.LastBS.Liabilities)|P10IC=$($a.LastBS.IC)"
    }
}
"WEIGHTED=$weightedAudit WEIGHTED_FADE=$weightedFade"

# Applied correction: the cover count includes 423.744m unearned 2025 CEO
# restricted shares; the latest filing's GAAP diluted denominator excludes
# restricted awards until earned and reports 3,541m for Q3 2026.
$correctedShares = [decimal]3541
$corrected = @{}
foreach ($id in @('R','M','S','B','E','D','P')) {
    if ($id -eq 'R') { $corrected[$id] = [decimal]0 }
    else { $corrected[$id] = $audit[$id].Equity / $correctedShares }
}
$corrected['C'] = $audit['P'].Equity / $correctedShares
$weightedCorrected = `
    [decimal]0.01*$corrected['R'] + [decimal]0.05*$corrected['C'] + `
    [decimal]0.21*$corrected['M'] + [decimal]0.10*$corrected['S'] + `
    [decimal]0.06*$corrected['B'] + [decimal]0.18*$corrected['E'] + `
    [decimal]0.08*$corrected['D'] + [decimal]0.31*$corrected['P']
foreach ($id in @('R','C','M','S','B','E','D','P')) {
    "CORRECTED_$id=$($corrected[$id]) EFFECT=$($corrected[$id]-$audit[$id].PerShare)"
}
"WEIGHTED_CORRECTED=$weightedCorrected EFFECT=$($weightedCorrected-$weightedAudit)"

$rateLow = @{}
$rateHigh = @{}
foreach ($id in @('R','M','S','B','E','D','P')) {
    $zeroTerminal = $id -eq 'R' -or $id -eq 'D'
    $lowEquity = Audit-ValueAtRate $audit[$id] ([decimal]0.0818) $zeroTerminal
    $highEquity = Audit-ValueAtRate $audit[$id] ([decimal]0.1018) $zeroTerminal
    $rateLow[$id] = $lowEquity / $correctedShares
    $rateHigh[$id] = $highEquity / $correctedShares
    if ($rateLow[$id] -lt [decimal]0) { $rateLow[$id] = [decimal]0 }
    if ($rateHigh[$id] -lt [decimal]0) { $rateHigh[$id] = [decimal]0 }
}
$rateLow['C'] = $rateLow['P']; $rateHigh['C'] = $rateHigh['P']
$weightedRateLow = `
    [decimal]0.01*$rateLow['R'] + [decimal]0.05*$rateLow['C'] + `
    [decimal]0.21*$rateLow['M'] + [decimal]0.10*$rateLow['S'] + `
    [decimal]0.06*$rateLow['B'] + [decimal]0.18*$rateLow['E'] + `
    [decimal]0.08*$rateLow['D'] + [decimal]0.31*$rateLow['P']
$weightedRateHigh = `
    [decimal]0.01*$rateHigh['R'] + [decimal]0.05*$rateHigh['C'] + `
    [decimal]0.21*$rateHigh['M'] + [decimal]0.10*$rateHigh['S'] + `
    [decimal]0.06*$rateHigh['B'] + [decimal]0.18*$rateHigh['E'] + `
    [decimal]0.08*$rateHigh['D'] + [decimal]0.31*$rateHigh['P']
foreach ($id in @('R','C','M','S','B','E','D','P')) {
    "RATE_$id|LOW=$($rateLow[$id])|BASE=$($corrected[$id])|HIGH=$($rateHigh[$id])"
}
"RATE_WEIGHTED|LOW=$weightedRateLow|BASE=$weightedCorrected|HIGH=$weightedRateHigh"

# One joint sensitivity for findings not applied: hold every P8 owner-cash
# ratio through P9/P10/terminal and set C consideration to the zero lower
# bound.  The applied corrected denominator remains in force.
$fadeWeightedCorrectedShares = $weightedFade * $sharesAudit / $correctedShares
$cFadeCorrectedShares = $audit['C'].FadePerShare * $sharesAudit / $correctedShares
$jointSensitivity = $fadeWeightedCorrectedShares - ([decimal]0.05 * $cFadeCorrectedShares)
"JOINT_P8_RATIOS_AND_C_ZERO=$jointSensitivity EFFECT=$($jointSensitivity-$weightedCorrected)"
