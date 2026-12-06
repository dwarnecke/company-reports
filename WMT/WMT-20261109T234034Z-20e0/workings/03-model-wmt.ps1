# Walmart Inc. (WMT) model-stage DCF
# Valuation date: 2026-11-09. Monetary amounts are USD millions unless noted.
# All forecast arithmetic uses [decimal]0. No market quote enters the model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function AbsD([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function Pct([decimal]$x) { return $x * [decimal]100 }
function F0([decimal]$x) { return ('{0:N0}' -f $x) }
function F1([decimal]$x) { return ('{0:N1}' -f $x) }
function F2([decimal]$x) { return ('{0:N2}' -f $x) }
function FP([decimal]$x) { return ('{0:N2}%' -f (Pct $x)) }
function Bit([bool]$x) { if ($x) { return 1 } else { return 0 } }

function Discount-Factors([decimal]$rate) {
    $answer = @()
    [decimal]$factor = 1
    1..10 | ForEach-Object {
        $factor = $factor * ([decimal]1 + $rate)
        $answer += ([decimal]1 / $factor)
    }
    return ,$answer
}

function Repeat-Decimal([decimal]$value) {
    return ,@($value,$value,$value,$value,$value,$value,$value,$value,$value,$value)
}

function Growth-From-Drivers([decimal]$transaction, [decimal]$ticket, [decimal]$footprintFx) {
    return (([decimal]1 + $transaction) * ([decimal]1 + $ticket) * ([decimal]1 + $footprintFx)) - [decimal]1
}

# Required known decimal test.
$known = [decimal]1.50 + [decimal]2.25
if ($known -ne [decimal]3.75) { throw 'Decimal arithmetic test failed.' }

# Common constants.
$valuationDate = [datetime]'2026-11-09'
$treasury10y = [decimal]0.0488 # U.S. Treasury, 2026-11-09 nominal 10-year par yield
$impliedErp = [decimal]0.0441  # Damodaran, 2026-11-01 TTM adjusted-payout implied ERP
$r = $treasury10y + $impliedErp
$shares = [decimal]7957.746241
$excessAssets = [decimal]0

# Latest balance sheet (2026-07-31). Debt includes finance leases, consistently
# with the research-stage debt definition. Common invested capital is debt plus
# Walmart common shareholders' book equity; NCI is excluded because owner cash
# is attributable to common after NCI.
$openingDebt = [decimal]57243
$openingCommonEquity = [decimal]98238
$openingInvestedCapital = $openingDebt + $openingCommonEquity
$L = $openingDebt / $openingInvestedCapital

# Reconciled opening operating balance sheet.
$openingOperatingCash = [decimal]8000
$openingNwc = ([decimal]11075 + [decimal]61600 + [decimal]4499) - ([decimal]64318 + [decimal]30074 + [decimal]746)
$openingNetPpe = [decimal]142482 + [decimal]6178
$openingOtherNetOperatingAssets = $openingInvestedCapital - $openingOperatingCash - $openingNwc - $openingNetPpe

# Research-stage TTM segment net sales and normalized operating-income reference.
$openingSegmentSales = [ordered]@{
    US = [decimal]492259
    Intl = [decimal]139776
    Sam = [decimal]96431
}
$openingSales = $openingSegmentSales.US + $openingSegmentSales.Intl + $openingSegmentSales.Sam
$openingNormalizedOi = [decimal]30128 # 32,280 - 2,900 + 722 + 181 - 155

# Period-1 comparison inputs.
$fy27GuideSalesMid = [decimal]706413 * ([decimal]1 + [decimal]0.045)
$fy27GuideOiMid = [decimal]31000 * ([decimal]1 + [decimal]0.0775)
$fy27GuideOiMarginMid = $fy27GuideOiMid / $fy27GuideSalesMid
$fy27GuideCapexPct = [decimal]0.0400
$fy27GuideTax = [decimal]0.2400
$q2AnnualSales = [decimal]186100 * [decimal]4
$q2AnnualOi = ([decimal]9383 - [decimal]2900) * [decimal]4 # removes the Q2 tariff-refund gain
$q2AnnualOiMargin = $q2AnnualOi / $q2AnnualSales
$q2AnnualCapex = ([decimal]14181 - [decimal]6684) * [decimal]4
$q2AnnualCapexPct = $q2AnnualCapex / $q2AnnualSales
$q2AnnualDa = ([decimal]7746 - [decimal]3821) * [decimal]4
$q2AnnualDaPct = $q2AnnualDa / $q2AnnualSales
$q2AdjustedTax = [decimal]0.2480
$q3GuideSalesMid = [decimal]177800 * ([decimal]1 + [decimal]0.03375)
$impliedFy27Q4Sales = $fy27GuideSalesMid - [decimal]361784 - $q3GuideSalesMid
$currentQ4FutureFraction = [decimal]82 / [decimal]92 # 2026-11-10 through 2027-01-31
$nextQ4StubFraction = [decimal]9 / [decimal]92       # 2027-11-01 through 2027-11-09
$currentQ4FutureSales = $impliedFy27Q4Sales * $currentQ4FutureFraction
$nextYearComponentBase = [decimal]175684 + [decimal]186100 + $q3GuideSalesMid + ($impliedFy27Q4Sales * $nextQ4StubFraction)

$debtRate = @(
    [decimal]0.0450,[decimal]0.0455,[decimal]0.0460,[decimal]0.0465,[decimal]0.0470,
    [decimal]0.0475,[decimal]0.0480,[decimal]0.0485,[decimal]0.0488,[decimal]0.0488
)

function New-Outcome(
    [string]$id, [string]$name, [decimal]$probability, [decimal]$g,
    [array]$usTxn, [array]$usTicket, [array]$usFoot,
    [array]$intlTxn, [array]$intlTicket, [array]$intlFoot,
    [array]$samTxn, [array]$samTicket, [array]$samFoot,
    [array]$usMargin, [array]$intlMargin, [array]$samMargin, [array]$corpDrag,
    [array]$capexPct, [array]$daPct, [array]$wcPct, [array]$taxPct,
    [array]$nciPct, [array]$sbcPct, [array]$platformGapBps,
    [array]$platformContributionPct, [array]$automationNetSavingsPct
) {
    return [ordered]@{
        ID=$id; Name=$name; Probability=$probability; G=$g
        USTxn=$usTxn; USTicket=$usTicket; USFoot=$usFoot
        IntlTxn=$intlTxn; IntlTicket=$intlTicket; IntlFoot=$intlFoot
        SamTxn=$samTxn; SamTicket=$samTicket; SamFoot=$samFoot
        USMargin=$usMargin; IntlMargin=$intlMargin; SamMargin=$samMargin; CorpDrag=$corpDrag
        CapexPct=$capexPct; DAPct=$daPct; WCPct=$wcPct; TaxPct=$taxPct
        NCIPct=$nciPct; SBCPct=$sbcPct; PlatformGapBps=$platformGapBps
        PlatformContributionPct=$platformContributionPct; AutomationNetSavingsPct=$automationNetSavingsPct
    }
}

$o1 = New-Outcome 'O1' 'Platform compounding' ([decimal]0.350) ([decimal]0.030) `
 @([decimal]0.025,[decimal]0.026,[decimal]0.026,[decimal]0.025,[decimal]0.024,[decimal]0.023,[decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.019) `
 @([decimal]0.013,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.013,[decimal]0.013,[decimal]0.013,[decimal]0.012,[decimal]0.012) `
 @([decimal]0.004,[decimal]0.004,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.002,[decimal]0.002,[decimal]0.002) `
 @([decimal]0.035,[decimal]0.034,[decimal]0.032,[decimal]0.030,[decimal]0.028,[decimal]0.026,[decimal]0.024,[decimal]0.022,[decimal]0.021,[decimal]0.020) `
 @([decimal]0.020,[decimal]0.019,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.014,[decimal]0.013,[decimal]0.012,[decimal]0.012) `
 @([decimal]0.012,[decimal]0.011,[decimal]0.010,[decimal]0.009,[decimal]0.008,[decimal]0.008,[decimal]0.007,[decimal]0.006,[decimal]0.006,[decimal]0.005) `
 @([decimal]0.030,[decimal]0.029,[decimal]0.028,[decimal]0.027,[decimal]0.026,[decimal]0.024,[decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.018) `
 @([decimal]0.015,[decimal]0.015,[decimal]0.014,[decimal]0.014,[decimal]0.013,[decimal]0.013,[decimal]0.012,[decimal]0.012,[decimal]0.011,[decimal]0.011) `
 @([decimal]0.004,[decimal]0.004,[decimal]0.004,[decimal]0.004,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.002,[decimal]0.002,[decimal]0.002) `
 @([decimal]0.0550,[decimal]0.0565,[decimal]0.0580,[decimal]0.0595,[decimal]0.0605,[decimal]0.0615,[decimal]0.0620,[decimal]0.0625,[decimal]0.0628,[decimal]0.0630) `
 @([decimal]0.0420,[decimal]0.0435,[decimal]0.0450,[decimal]0.0465,[decimal]0.0480,[decimal]0.0490,[decimal]0.0500,[decimal]0.0510,[decimal]0.0515,[decimal]0.0520) `
 @([decimal]0.0285,[decimal]0.0295,[decimal]0.0305,[decimal]0.0315,[decimal]0.0325,[decimal]0.0330,[decimal]0.0335,[decimal]0.0340,[decimal]0.0345,[decimal]0.0350) `
 @([decimal]0.0038,[decimal]0.0038,[decimal]0.0037,[decimal]0.0037,[decimal]0.0036,[decimal]0.0036,[decimal]0.0035,[decimal]0.0035,[decimal]0.0034,[decimal]0.0034) `
 @([decimal]0.0400,[decimal]0.0390,[decimal]0.0380,[decimal]0.0365,[decimal]0.0350,[decimal]0.0340,[decimal]0.0335,[decimal]0.0330,[decimal]0.0325,[decimal]0.0320) `
 @([decimal]0.0215,[decimal]0.0218,[decimal]0.0220,[decimal]0.0222,[decimal]0.0223,[decimal]0.0223,[decimal]0.0222,[decimal]0.0220,[decimal]0.0218,[decimal]0.0215) `
 (Repeat-Decimal ([decimal]0.0005)) (Repeat-Decimal ([decimal]0.2400)) (Repeat-Decimal ([decimal]0.0006)) `
 @([decimal]0.0052,[decimal]0.0052,[decimal]0.0052,[decimal]0.0051,[decimal]0.0051,[decimal]0.0050,[decimal]0.0050,[decimal]0.0050,[decimal]0.0050,[decimal]0.0050) `
 @([decimal]-100,[decimal]-70,[decimal]-40,[decimal]-10,[decimal]10,[decimal]20,[decimal]30,[decimal]35,[decimal]40,[decimal]45) `
 @([decimal]-0.0010,[decimal]-0.0005,[decimal]0,[decimal]0.0002,[decimal]0.0005,[decimal]0.0008,[decimal]0.0010,[decimal]0.0012,[decimal]0.0014,[decimal]0.0015) `
 @([decimal]-0.0010,[decimal]0,[decimal]0.0005,[decimal]0.0010,[decimal]0.0015,[decimal]0.0018,[decimal]0.0020,[decimal]0.0022,[decimal]0.0023,[decimal]0.0025)

$o2 = New-Outcome 'O2' 'Automation payoff' ([decimal]0.240) ([decimal]0.028) `
 @([decimal]0.022,[decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.019,[decimal]0.018,[decimal]0.017,[decimal]0.017,[decimal]0.016,[decimal]0.016) `
 @([decimal]0.012,[decimal]0.012,[decimal]0.012,[decimal]0.011,[decimal]0.011,[decimal]0.011,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010) `
 @([decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002) `
 @([decimal]0.030,[decimal]0.029,[decimal]0.028,[decimal]0.026,[decimal]0.024,[decimal]0.023,[decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.020) `
 @([decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.014,[decimal]0.014,[decimal]0.013,[decimal]0.013,[decimal]0.012,[decimal]0.012) `
 @([decimal]0.010,[decimal]0.010,[decimal]0.009,[decimal]0.008,[decimal]0.008,[decimal]0.007,[decimal]0.007,[decimal]0.006,[decimal]0.006,[decimal]0.005) `
 @([decimal]0.026,[decimal]0.025,[decimal]0.024,[decimal]0.023,[decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.019,[decimal]0.018,[decimal]0.017) `
 @([decimal]0.012,[decimal]0.012,[decimal]0.012,[decimal]0.011,[decimal]0.011,[decimal]0.011,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010) `
 @([decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002) `
 @([decimal]0.0545,[decimal]0.0550,[decimal]0.0555,[decimal]0.0560,[decimal]0.0565,[decimal]0.0568,[decimal]0.0570,[decimal]0.0570,[decimal]0.0571,[decimal]0.0573) `
 @([decimal]0.0410,[decimal]0.0415,[decimal]0.0420,[decimal]0.0430,[decimal]0.0440,[decimal]0.0450,[decimal]0.0460,[decimal]0.0465,[decimal]0.0470,[decimal]0.0473) `
 @([decimal]0.0280,[decimal]0.0282,[decimal]0.0285,[decimal]0.0288,[decimal]0.0290,[decimal]0.0292,[decimal]0.0295,[decimal]0.0298,[decimal]0.0300,[decimal]0.0302) `
 @([decimal]0.0038,[decimal]0.0038,[decimal]0.0038,[decimal]0.0037,[decimal]0.0037,[decimal]0.0036,[decimal]0.0036,[decimal]0.0035,[decimal]0.0035,[decimal]0.0035) `
 @([decimal]0.0400,[decimal]0.0390,[decimal]0.0380,[decimal]0.0370,[decimal]0.0360,[decimal]0.0350,[decimal]0.0340,[decimal]0.0330,[decimal]0.0320,[decimal]0.0315) `
 @([decimal]0.0215,[decimal]0.0218,[decimal]0.0220,[decimal]0.0222,[decimal]0.0223,[decimal]0.0224,[decimal]0.0224,[decimal]0.0223,[decimal]0.0221,[decimal]0.0220) `
 (Repeat-Decimal ([decimal]0.0005)) (Repeat-Decimal ([decimal]0.2400)) (Repeat-Decimal ([decimal]0.0006)) `
 (Repeat-Decimal ([decimal]0.0050)) `
 @([decimal]-110,[decimal]-100,[decimal]-90,[decimal]-80,[decimal]-70,[decimal]-60,[decimal]-50,[decimal]-40,[decimal]-30,[decimal]-20) `
 @([decimal]-0.0010,[decimal]-0.0008,[decimal]-0.0006,[decimal]-0.0004,[decimal]-0.0002,[decimal]0,[decimal]0,[decimal]0.0001,[decimal]0.0001,[decimal]0.0001) `
 @([decimal]-0.0020,[decimal]-0.0010,[decimal]0,[decimal]0.0005,[decimal]0.0010,[decimal]0.0015,[decimal]0.0020,[decimal]0.0022,[decimal]0.0024,[decimal]0.0025)

$o3 = New-Outcome 'O3' 'Retail resilience' ([decimal]0.310) ([decimal]0.025) `
 @([decimal]0.018,[decimal]0.018,[decimal]0.017,[decimal]0.017,[decimal]0.016,[decimal]0.016,[decimal]0.015,[decimal]0.015,[decimal]0.014,[decimal]0.014) `
 @([decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.009,[decimal]0.009,[decimal]0.009,[decimal]0.009,[decimal]0.009) `
 @([decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001) `
 @([decimal]0.022,[decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.019,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.015) `
 @([decimal]0.013,[decimal]0.013,[decimal]0.012,[decimal]0.012,[decimal]0.011,[decimal]0.011,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010) `
 @([decimal]0.007,[decimal]0.007,[decimal]0.006,[decimal]0.006,[decimal]0.005,[decimal]0.005,[decimal]0.004,[decimal]0.004,[decimal]0.003,[decimal]0.003) `
 @([decimal]0.021,[decimal]0.020,[decimal]0.020,[decimal]0.019,[decimal]0.018,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.015) `
 @([decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.009,[decimal]0.009,[decimal]0.009,[decimal]0.008,[decimal]0.008,[decimal]0.008,[decimal]0.008) `
 @([decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001) `
 @([decimal]0.0535,[decimal]0.0535,[decimal]0.0535,[decimal]0.0533,[decimal]0.0530,[decimal]0.0528,[decimal]0.0527,[decimal]0.0526,[decimal]0.0525,[decimal]0.0525) `
 @([decimal]0.0400,[decimal]0.0400,[decimal]0.0400,[decimal]0.0400,[decimal]0.0400,[decimal]0.0400,[decimal]0.0400,[decimal]0.0400,[decimal]0.0400,[decimal]0.0400) `
 @([decimal]0.0275,[decimal]0.0275,[decimal]0.0275,[decimal]0.0275,[decimal]0.0275,[decimal]0.0276,[decimal]0.0277,[decimal]0.0278,[decimal]0.0279,[decimal]0.0280) `
 (Repeat-Decimal ([decimal]0.0040)) `
 @([decimal]0.0400,[decimal]0.0390,[decimal]0.0380,[decimal]0.0370,[decimal]0.0360,[decimal]0.0350,[decimal]0.0340,[decimal]0.0330,[decimal]0.0320,[decimal]0.0310) `
 @([decimal]0.0215,[decimal]0.0217,[decimal]0.0218,[decimal]0.0219,[decimal]0.0220,[decimal]0.0220,[decimal]0.0218,[decimal]0.0216,[decimal]0.0213,[decimal]0.0210) `
 (Repeat-Decimal ([decimal]0.0008)) (Repeat-Decimal ([decimal]0.2400)) (Repeat-Decimal ([decimal]0.0006)) `
 (Repeat-Decimal ([decimal]0.0050)) `
 @([decimal]-120,[decimal]-110,[decimal]-100,[decimal]-90,[decimal]-80,[decimal]-70,[decimal]-60,[decimal]-50,[decimal]-40,[decimal]-30) `
 @([decimal]-0.0010,[decimal]-0.0008,[decimal]-0.0006,[decimal]-0.0005,[decimal]-0.0004,[decimal]-0.0003,[decimal]-0.0002,[decimal]-0.0001,[decimal]0,[decimal]0) `
 @([decimal]-0.0020,[decimal]-0.0015,[decimal]-0.0010,[decimal]-0.0005,[decimal]0,[decimal]0,[decimal]0,[decimal]0.0001,[decimal]0.0001,[decimal]0.0001)

$o4 = New-Outcome 'O4' 'Price-cost squeeze' ([decimal]0.095) ([decimal]0.010) `
 @([decimal]0.004,[decimal]0.004,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.002) `
 @([decimal]0.009,[decimal]0.009,[decimal]0.009,[decimal]0.008,[decimal]0.008,[decimal]0.008,[decimal]0.007,[decimal]0.007,[decimal]0.007,[decimal]0.007) `
 @([decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
 @([decimal]0.008,[decimal]0.008,[decimal]0.007,[decimal]0.007,[decimal]0.006,[decimal]0.006,[decimal]0.005,[decimal]0.005,[decimal]0.004,[decimal]0.004) `
 @([decimal]0.010,[decimal]0.010,[decimal]0.009,[decimal]0.009,[decimal]0.008,[decimal]0.008,[decimal]0.007,[decimal]0.007,[decimal]0.006,[decimal]0.006) `
 @([decimal]0.004,[decimal]0.004,[decimal]0.003,[decimal]0.003,[decimal]0.003,[decimal]0.002,[decimal]0.002,[decimal]0.002,[decimal]0.001,[decimal]0.001) `
 @([decimal]0.008,[decimal]0.008,[decimal]0.007,[decimal]0.007,[decimal]0.006,[decimal]0.006,[decimal]0.005,[decimal]0.005,[decimal]0.004,[decimal]0.003) `
 @([decimal]0.008,[decimal]0.008,[decimal]0.008,[decimal]0.007,[decimal]0.007,[decimal]0.007,[decimal]0.006,[decimal]0.006,[decimal]0.006,[decimal]0.006) `
 @([decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001,[decimal]0.001) `
 @([decimal]0.0500,[decimal]0.0485,[decimal]0.0470,[decimal]0.0455,[decimal]0.0440,[decimal]0.0430,[decimal]0.0420,[decimal]0.0410,[decimal]0.0405,[decimal]0.0400) `
 @([decimal]0.0370,[decimal]0.0360,[decimal]0.0350,[decimal]0.0340,[decimal]0.0325,[decimal]0.0315,[decimal]0.0305,[decimal]0.0295,[decimal]0.0285,[decimal]0.0280) `
 @([decimal]0.0260,[decimal]0.0255,[decimal]0.0250,[decimal]0.0240,[decimal]0.0230,[decimal]0.0225,[decimal]0.0220,[decimal]0.0215,[decimal]0.0205,[decimal]0.0200) `
 @([decimal]0.0045,[decimal]0.0046,[decimal]0.0047,[decimal]0.0048,[decimal]0.0050,[decimal]0.0051,[decimal]0.0052,[decimal]0.0053,[decimal]0.0054,[decimal]0.0055) `
 @([decimal]0.0410,[decimal]0.0410,[decimal]0.0405,[decimal]0.0400,[decimal]0.0395,[decimal]0.0390,[decimal]0.0385,[decimal]0.0380,[decimal]0.0375,[decimal]0.0370) `
 @([decimal]0.0215,[decimal]0.0217,[decimal]0.0219,[decimal]0.0221,[decimal]0.0222,[decimal]0.0223,[decimal]0.0223,[decimal]0.0222,[decimal]0.0221,[decimal]0.0220) `
 (Repeat-Decimal ([decimal]0.0020)) (Repeat-Decimal ([decimal]0.2350)) (Repeat-Decimal ([decimal]0.0004)) `
 @([decimal]0.0050,[decimal]0.0050,[decimal]0.0048,[decimal]0.0047,[decimal]0.0045,[decimal]0.0043,[decimal]0.0042,[decimal]0.0040,[decimal]0.0038,[decimal]0.0035) `
 @([decimal]-140,[decimal]-150,[decimal]-160,[decimal]-170,[decimal]-180,[decimal]-190,[decimal]-200,[decimal]-210,[decimal]-220,[decimal]-230) `
 @([decimal]-0.0020,[decimal]-0.0022,[decimal]-0.0024,[decimal]-0.0026,[decimal]-0.0028,[decimal]-0.0030,[decimal]-0.0032,[decimal]-0.0034,[decimal]-0.0036,[decimal]-0.0038) `
 @([decimal]-0.0030,[decimal]-0.0030,[decimal]-0.0030,[decimal]-0.0030,[decimal]-0.0030,[decimal]-0.0030,[decimal]-0.0030,[decimal]-0.0030,[decimal]-0.0030,[decimal]-0.0030)

$operatingOutcomes = @($o1,$o2,$o3,$o4)
$o1['OtherIncomePct'] = @([decimal]0.0105,[decimal]0.0108,[decimal]0.0110,[decimal]0.0113,[decimal]0.0115,[decimal]0.0118,[decimal]0.0120,[decimal]0.0123,[decimal]0.0125,[decimal]0.0130)
$o2['OtherIncomePct'] = @([decimal]0.0103,[decimal]0.0105,[decimal]0.0107,[decimal]0.0108,[decimal]0.0110,[decimal]0.0110,[decimal]0.0112,[decimal]0.0113,[decimal]0.0114,[decimal]0.0115)
$o3['OtherIncomePct'] = @([decimal]0.0101,[decimal]0.0101,[decimal]0.0101,[decimal]0.0101,[decimal]0.0101,[decimal]0.0101,[decimal]0.0101,[decimal]0.0101,[decimal]0.0101,[decimal]0.0101)
$o4['OtherIncomePct'] = @([decimal]0.0095,[decimal]0.0093,[decimal]0.0091,[decimal]0.0090,[decimal]0.0088,[decimal]0.0086,[decimal]0.0085,[decimal]0.0083,[decimal]0.0081,[decimal]0.0080)

function Build-Model($a, [bool]$holdPreFade, [bool]$zeroBorrowing) {
    $rows = @()
    [decimal]$usSales = $openingSegmentSales.US
    [decimal]$intlSales = $openingSegmentSales.Intl
    [decimal]$samSales = $openingSegmentSales.Sam
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$netPpe = $openingNetPpe
    [decimal]$otherNoa = $openingOtherNetOperatingAssets
    [decimal]$priorSales = $openingSales
    [decimal]$priorOi = $openingNormalizedOi
    [decimal]$pvSum = 0
    $dfs = Discount-Factors $r

    for ($i=0; $i -lt 10; $i++) {
        $j = $i
        if ($holdPreFade -and $i -ge 5) { $j = 4 }
        $usGrowth = Growth-From-Drivers $a.USTxn[$j] $a.USTicket[$j] $a.USFoot[$j]
        $intlGrowth = Growth-From-Drivers $a.IntlTxn[$j] $a.IntlTicket[$j] $a.IntlFoot[$j]
        $samGrowth = Growth-From-Drivers $a.SamTxn[$j] $a.SamTicket[$j] $a.SamFoot[$j]
        $usSales = $usSales * ([decimal]1 + $usGrowth)
        $intlSales = $intlSales * ([decimal]1 + $intlGrowth)
        $samSales = $samSales * ([decimal]1 + $samGrowth)
        $sales = $usSales + $intlSales + $samSales
        $membershipOtherIncome = $sales * $a.OtherIncomePct[$j]
        $totalRevenue = $sales + $membershipOtherIncome
        $salesGrowth = ($sales / $priorSales) - [decimal]1
        $usOi = $usSales * $a.USMargin[$j]
        $intlOi = $intlSales * $a.IntlMargin[$j]
        $samOi = $samSales * $a.SamMargin[$j]
        $corp = $sales * $a.CorpDrag[$j]
        $oi = $usOi + $intlOi + $samOi - $corp
        $oiGrowth = ($oi / $priorOi) - [decimal]1
        $interest = $debt * $debtRate[$i]
        $pretax = $oi - $interest
        $tax = if ($pretax -gt 0) { $pretax * $a.TaxPct[$j] } else { [decimal]0 }
        $nci = $sales * $a.NCIPct[$j]
        $ni = $pretax - $tax - $nci
        $da = $sales * $a.DAPct[$j]
        $capex = $sales * $a.CapexPct[$j]
        $wcInvestment = $sales * $a.WCPct[$j]
        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $L * $netInvestment }
        $ownerCashPreBorrow = $ni + $da - $capex - $wcInvestment - $otherReinvestment
        $ownerCash = $ownerCashPreBorrow + $netBorrowing
        $pv = $ownerCash * $dfs[$i]
        $pvSum += $pv

        $nwc += $wcInvestment
        $netPpe += ($capex - $da)
        $otherNoa += $otherReinvestment
        $investedCapital = $openingOperatingCash + $nwc + $netPpe + $otherNoa
        $debt += $netBorrowing
        $commonCapital = $investedCapital - $debt
        $sbc = $sales * $a.SBCPct[$j]

        $rows += [pscustomobject]@{
            P=$i+1; Date=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            USTxn=$a.USTxn[$j]; USTicket=$a.USTicket[$j]; USFoot=$a.USFoot[$j]; USGrowth=$usGrowth; USSales=$usSales
            IntlTxn=$a.IntlTxn[$j]; IntlTicket=$a.IntlTicket[$j]; IntlFoot=$a.IntlFoot[$j]; IntlGrowth=$intlGrowth; IntlSales=$intlSales
            SamTxn=$a.SamTxn[$j]; SamTicket=$a.SamTicket[$j]; SamFoot=$a.SamFoot[$j]; SamGrowth=$samGrowth; SamSales=$samSales
            Sales=$sales; MembershipOtherIncome=$membershipOtherIncome; TotalRevenue=$totalRevenue; SalesGrowth=$salesGrowth; USOI=$usOi; IntlOI=$intlOi; SamOI=$samOi; Corporate=$corp
            OI=$oi; OIMargin=$oi/$sales; OIGrowth=$oiGrowth; OILeverage=($oiGrowth -gt $salesGrowth)
            Interest=$interest; Pretax=$pretax; Tax=$tax; TaxRate=$a.TaxPct[$j]; NCI=$nci; NI=$ni; SBC=$sbc
            DA=$da; Capex=$capex; WC=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCashPreBorrow=$ownerCashPreBorrow; OwnerCashPreBorrowMargin=$ownerCashPreBorrow/$sales
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$sales; DF=$dfs[$i]; PV=$pv
            OperatingCash=$openingOperatingCash; NWC=$nwc; NetPPE=$netPpe; OtherNOA=$otherNoa; IC=$investedCapital; Debt=$debt; CommonCapital=$commonCapital
            PlatformGapBps=$a.PlatformGapBps[$j]; PlatformContributionPct=$a.PlatformContributionPct[$j]
            AutomationNetSavingsPct=$a.AutomationNetSavingsPct[$j]
        }
        $priorSales = $sales
        $priorOi = $oi
    }

    $last = $rows[9]
    [decimal]$terminalSales = $last.Sales * ([decimal]1 + $a.G)
    [decimal]$terminalOi = $terminalSales * $last.OIMargin
    [decimal]$terminalInterest = $last.Debt * $debtRate[9]
    [decimal]$terminalPretax = $terminalOi - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $last.TaxRate } else { [decimal]0 }
    [decimal]$terminalNci = $terminalSales * ($last.NCI / $last.Sales)
    [decimal]$terminalNi = $terminalPretax - $terminalTax - $terminalNci
    [decimal]$terminalDa = $terminalSales * ($last.DA / $last.Sales)
    [decimal]$terminalCapex = $terminalSales * ($last.Capex / $last.Sales)
    [decimal]$terminalWc = $terminalSales * ($last.WC / $last.Sales)
    [decimal]$terminalOther = [decimal]0
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    [decimal]$terminalBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $L * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $a.G)
    [decimal]$pvTerminal = $terminalValue * $dfs[9]
    [decimal]$equityValue = $pvSum + $pvTerminal + $excessAssets
    [decimal]$perShare = $equityValue / $shares
    [decimal]$terminalNopat = $terminalOi * ([decimal]1 - $last.TaxRate)
    [decimal]$p10Nopat = $last.OI * ([decimal]1 - $last.TaxRate)
    [decimal]$terminalReinvestmentRate = $terminalNetInvestment / $p10Nopat
    [decimal]$impliedRonic = $a.G / $terminalReinvestmentRate
    [decimal]$bsRonic = ($terminalNopat - $p10Nopat) / $terminalNetInvestment

    return [pscustomobject]@{
        A=$a; Rows=$rows; PVExplicit=$pvSum; TerminalSales=$terminalSales; TerminalOI=$terminalOi; TerminalNI=$terminalNi
        TerminalDA=$terminalDa; TerminalCapex=$terminalCapex; TerminalWC=$terminalWc; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalBorrowing=$terminalBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare
        TerminalNopat=$terminalNopat; P10Nopat=$p10Nopat; TerminalReinvestmentRate=$terminalReinvestmentRate
        ImpliedRONIC=$impliedRonic; BSRONIC=$bsRonic
    }
}

function Value-At-Rate($model, [decimal]$rate) {
    $dfs = Discount-Factors $rate
    [decimal]$pv = 0
    for ($i=0; $i -lt 10; $i++) { $pv += $model.Rows[$i].OwnerCash * $dfs[$i] }
    $tv = $model.TerminalOwnerCash / ($rate - $model.A.G)
    $pv += $tv * $dfs[9]
    $pv += $excessAssets
    return $pv / $shares
}

$models = [ordered]@{}
$zeroBorrowModels = [ordered]@{}
$preFadeModels = [ordered]@{}
foreach ($a in $operatingOutcomes) {
    $models[$a.ID] = Build-Model $a $false $false
    $zeroBorrowModels[$a.ID] = Build-Model $a $false $true
    $preFadeModels[$a.ID] = Build-Model $a $true $false
}

function Join-Row([string]$label, [array]$values) {
    return '| ' + $label + ' | ' + (($values | ForEach-Object { $_ }) -join ' | ') + ' |'
}

function Print-Period-Header() {
    Join-Row 'USD millions unless noted' (@('P1','P2','P3','P4','P5','P6','P7','P8','P9','P10'))
    Join-Row 'Period end' (@('2027-11-09','2028-11-09','2029-11-09','2030-11-09','2031-11-09','2032-11-09','2033-11-09','2034-11-09','2035-11-09','2036-11-09'))
    Join-Row '---' (@('---','---','---','---','---','---','---','---','---','---'))
}

"Decimal test: 1.50 + 2.25 = $(F2 $known)"
"Rate: Treasury $(FP $treasury10y) + ERP $(FP $impliedErp) = r $(FP $r)"
"Shares: $(F1 $shares); excess assets: $(F0 $excessAssets)"
"Opening invested capital: debt $(F0 $openingDebt) + common equity $(F0 $openingCommonEquity) = $(F0 $openingInvestedCapital); L=$(FP $L)"
"Opening operating BS: cash $(F0 $openingOperatingCash); NWC $(F0 $openingNwc); net PP&E $(F0 $openingNetPpe); other net operating assets $(F0 $openingOtherNetOperatingAssets)"
''

foreach ($a in $operatingOutcomes) {
    $m = $models[$a.ID]
    "## $($a.ID) $($a.Name)"
    '### Period-1 component build'
    $p1ForBuild = $m.Rows[0]
    $nextFactor = ($p1ForBuild.Sales - $currentQ4FutureSales) / $nextYearComponentBase
    $p1Q1 = [decimal]175684 * $nextFactor
    $p1Q2 = [decimal]186100 * $nextFactor
    $p1Q3 = $q3GuideSalesMid * $nextFactor
    $p1Q4Stub = $impliedFy27Q4Sales * $nextQ4StubFraction * $nextFactor
    '| Future component from 2026-11-10 | Days/quarter | Base | Outcome factor | P1 net sales |'
    '|---|---:|---:|---:|---:|'
    "| FY2027 Q4 remainder through 2027-01-31 | 82/92 | $(F0 $impliedFy27Q4Sales) implied full quarter | 1.0000 | $(F0 $currentQ4FutureSales) |"
    "| FY2028 Q1 | full quarter | 175,684 | $(F2 $nextFactor) | $(F0 $p1Q1) |"
    "| FY2028 Q2 | full quarter | 186,100 | $(F2 $nextFactor) | $(F0 $p1Q2) |"
    "| FY2028 Q3 | full quarter | $(F0 $q3GuideSalesMid) | $(F2 $nextFactor) | $(F0 $p1Q3) |"
    "| FY2028 Q4 stub through 2027-11-09 | 9/92 | $(F0 $impliedFy27Q4Sales) implied full quarter | $(F2 $nextFactor) | $(F0 $p1Q4Stub) |"
    "| **P1 total** | **365 days** |  |  | **$(F0 ($currentQ4FutureSales+$p1Q1+$p1Q2+$p1Q3+$p1Q4Stub))** |"
    ''
    '### Segment drivers and net sales'
    Print-Period-Header
    foreach ($seg in @('US','Intl','Sam')) {
        Join-Row "$seg transaction/unit" ($m.Rows | ForEach-Object { FP $_.("${seg}Txn") })
        Join-Row "$seg price/mix" ($m.Rows | ForEach-Object { FP $_.("${seg}Ticket") })
        Join-Row "$seg footprint/FX" ($m.Rows | ForEach-Object { FP $_.("${seg}Foot") })
        Join-Row "$seg growth" ($m.Rows | ForEach-Object { FP $_.("${seg}Growth") })
        Join-Row "$seg net sales" ($m.Rows | ForEach-Object { F0 $_.("${seg}Sales") })
    }
    Join-Row 'Consolidated net sales' ($m.Rows | ForEach-Object { F0 $_.Sales })
    Join-Row 'Sales growth' ($m.Rows | ForEach-Object { FP $_.SalesGrowth })
    ''
    '### Income statement and owner cash'
    Print-Period-Header
    Join-Row 'Operating income' ($m.Rows | ForEach-Object { F0 $_.OI })
    Join-Row 'Membership and other income (memo)' ($m.Rows | ForEach-Object { F0 $_.MembershipOtherIncome })
    Join-Row 'Total revenue' ($m.Rows | ForEach-Object { F0 $_.TotalRevenue })
    Join-Row 'Operating margin' ($m.Rows | ForEach-Object { FP $_.OIMargin })
    Join-Row 'Interest on opening debt' ($m.Rows | ForEach-Object { F0 $_.Interest })
    Join-Row 'Pretax income' ($m.Rows | ForEach-Object { F0 $_.Pretax })
    Join-Row 'Tax' ($m.Rows | ForEach-Object { F0 $_.Tax })
    Join-Row 'NCI' ($m.Rows | ForEach-Object { F0 $_.NCI })
    Join-Row 'Net income attributable common' ($m.Rows | ForEach-Object { F0 $_.NI })
    Join-Row 'SBC memo (expensed; no add-back)' ($m.Rows | ForEach-Object { F0 $_.SBC })
    Join-Row 'D&A' ($m.Rows | ForEach-Object { F0 $_.DA })
    Join-Row 'Capex' ($m.Rows | ForEach-Object { F0 $_.Capex })
    Join-Row 'Working-capital investment' ($m.Rows | ForEach-Object { F0 $_.WC })
    Join-Row 'Other reinvestment' ($m.Rows | ForEach-Object { F0 $_.OtherReinvestment })
    Join-Row 'Net investment' ($m.Rows | ForEach-Object { F0 $_.NetInvestment })
    Join-Row 'Net borrowing (L x net investment)' ($m.Rows | ForEach-Object { F0 $_.NetBorrowing })
    Join-Row 'Owner cash before borrowing' ($m.Rows | ForEach-Object { F0 $_.OwnerCashPreBorrow })
    Join-Row 'Owner cash' ($m.Rows | ForEach-Object { F0 $_.OwnerCash })
    Join-Row 'Owner-cash margin' ($m.Rows | ForEach-Object { FP $_.OwnerCashMargin })
    Join-Row 'Discount factor' ($m.Rows | ForEach-Object { F2 $_.DF })
    Join-Row 'PV owner cash' ($m.Rows | ForEach-Object { F0 $_.PV })
    ''
    '### Operating balance sheet'
    Print-Period-Header
    Join-Row 'Operating cash' ($m.Rows | ForEach-Object { F0 $_.OperatingCash })
    Join-Row 'Operating NWC' ($m.Rows | ForEach-Object { F0 $_.NWC })
    Join-Row 'Net PP&E incl. finance ROU' ($m.Rows | ForEach-Object { F0 $_.NetPPE })
    Join-Row 'Other net operating assets' ($m.Rows | ForEach-Object { F0 $_.OtherNOA })
    Join-Row 'Invested capital' ($m.Rows | ForEach-Object { F0 $_.IC })
    Join-Row 'Debt incl. finance leases' ($m.Rows | ForEach-Object { F0 $_.Debt })
    Join-Row 'Common operating capital' ($m.Rows | ForEach-Object { F0 $_.CommonCapital })
    ''
    '### Partition tests'
    Print-Period-Header
    Join-Row 'Funding event flag' (@('0','0','0','0','0','0','0','0','0','0'))
    Join-Row 'Platform profit gap vs store (bps)' ($m.Rows | ForEach-Object { F0 $_.PlatformGapBps })
    Join-Row 'Platform contribution after infra' ($m.Rows | ForEach-Object { FP $_.PlatformContributionPct })
    Join-Row 'OI growth > sales flag' ($m.Rows | ForEach-Object { Bit $_.OILeverage })
    Join-Row 'Owner cash pre-borrow margin' ($m.Rows | ForEach-Object { FP $_.OwnerCashPreBorrowMargin })
    $platformRaw = @()
    foreach ($row in $m.Rows) { $platformRaw += (($row.PlatformGapBps -ge 0) -and ($row.PlatformContributionPct -gt 0) -and $row.OILeverage -and ($row.OwnerCashPreBorrowMargin -ge [decimal]0.016)) }
    $platformConfirmed = @()
    for ($i=0; $i -lt 10; $i++) { $platformConfirmed += (($i -ge 1) -and $platformRaw[$i] -and $platformRaw[$i-1]) }
    Join-Row 'O1 confirmed pass flag' ($platformConfirmed | ForEach-Object { Bit $_ })
    Join-Row 'Automation net savings after costs' ($m.Rows | ForEach-Object { FP $_.AutomationNetSavingsPct })
    $autoRaw = @()
    foreach ($row in $m.Rows) { $autoRaw += (($row.AutomationNetSavingsPct -gt 0) -and $row.OILeverage -and ($row.OwnerCashPreBorrowMargin -ge [decimal]0.015)) }
    $autoConfirmed = @()
    for ($i=0; $i -lt 10; $i++) { $autoConfirmed += (($i -ge 6) -and $autoRaw[$i] -and $autoRaw[$i-1] -and -not $platformConfirmed[$i]) }
    Join-Row 'O2 confirmed pass flag (O1 fails)' ($autoConfirmed | ForEach-Object { Bit $_ })
    $impairRaw = @()
    foreach ($row in $m.Rows) { $impairRaw += (($row.OwnerCashPreBorrowMargin -le [decimal]0.007) -and ($row.OIMargin -le [decimal]0.035)) }
    $impairConfirmed = @()
    for ($i=0; $i -lt 10; $i++) { $impairConfirmed += (($i -ge 5) -and $impairRaw[$i] -and $impairRaw[$i-1] -and -not $platformConfirmed[$i] -and -not $autoConfirmed[$i]) }
    Join-Row 'O4 confirmed pass flag (higher tests fail)' ($impairConfirmed | ForEach-Object { Bit $_ })
    ''
    '### Terminal and valuation'
    "Terminal sales $(F0 $m.TerminalSales); OI $(F0 $m.TerminalOI); NI $(F0 $m.TerminalNI); D&A $(F0 $m.TerminalDA); capex $(F0 $m.TerminalCapex); WC investment $(F0 $m.TerminalWC); other reinvestment $(F0 $m.TerminalOther); net investment $(F0 $m.TerminalNetInvestment); net borrowing $(F0 $m.TerminalBorrowing); owner cash $(F0 $m.TerminalOwnerCash)."
    "Terminal g $(FP $a.G); reinvestment rate $(FP $m.TerminalReinvestmentRate); g/reinvestment implied RONIC $(FP $m.ImpliedRONIC); balance-sheet incremental RONIC $(FP $m.BSRONIC); r $(FP $r)."
    "PV explicit $(F0 $m.PVExplicit); terminal value at P10 $(F0 $m.TerminalValue); PV terminal $(F0 $m.PVTerminal); equity value $(F0 $m.EquityValue); per share `$$((F2 $m.PerShare))`."
    "Per share at r-100bp `$$((F2 (Value-At-Rate $m ($r-[decimal]0.01))))`; at r+100bp `$$((F2 (Value-At-Rate $m ($r+[decimal]0.01))))`; zero-net-borrowing `$$((F2 $zeroBorrowModels[$a.ID].PerShare))`; P5 pre-fade ratios held `$$((F2 $preFadeModels[$a.ID].PerShare))`."
    ''
    '### Period-1 comparison'
    '| Line | Outcome P1 | FY2027 guidance | Latest Q2 annualized, normalized where available | P1 target / signed contract |'
    '|---|---:|---:|---:|---|'
    $p1=$m.Rows[0]
    "| Net sales | $(F0 $p1.Sales) | $(F0 $fy27GuideSalesMid) midpoint | $(F0 $q2AnnualSales) | Q3 guide: +3.0% to +3.75%; no signed sales contract |"
    "| Operating margin | $(FP $p1.OIMargin) | $(FP $fy27GuideOiMarginMid) implied midpoint | $(FP $q2AnnualOiMargin) | Long-term target is OI growth faster than sales; no numeric P1 margin target |"
    "| Capex | $(F0 $p1.Capex) ($(FP ($p1.Capex/$p1.Sales))) | about $(FP $fy27GuideCapexPct) | $(F0 $q2AnnualCapex) ($(FP $q2AnnualCapexPct)) | FY2027 target about 4%; Illinois PPA starts 2029/2030, price undisclosed |"
    "| D&A | $(F0 $p1.DA) ($(FP ($p1.DA/$p1.Sales))) | not guided | $(F0 $q2AnnualDa) ($(FP $q2AnnualDaPct)) | none |"
    "| Tax rate | $(FP $p1.TaxRate) | 23.5%-24.5% (24.0% midpoint) | $(FP $q2AdjustedTax) | FY2027 range only |"
    ''
}

# O5 is valued on its funding-failure mechanism rather than a stable set of statements.
$o5Probability = [decimal]0.005
$o5OwnerCash = @([decimal]-5000,[decimal]-10000,[decimal]-15000,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$o5Debt = @([decimal]62000,[decimal]68000,[decimal]70000,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$o5Event = @(0,0,1,1,1,1,1,1,1,1)
$o5Recovery = [decimal]0
$o5Dfs = Discount-Factors $r
[decimal]$o5UnflooredEquity = 0
for ($i=0; $i -lt 10; $i++) { $o5UnflooredEquity += $o5OwnerCash[$i] * $o5Dfs[$i] }
$o5UnflooredEquity += $o5Recovery * $o5Dfs[2]
$o5UnflooredPerShare = $o5UnflooredEquity / $shares
$o5PerShare = if ($o5UnflooredPerShare -lt 0) { [decimal]0 } else { $o5UnflooredPerShare }

'## O5 Funding failure'
'| USD millions unless noted | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
Join-Row 'Period end' (@('2027-11-09','2028-11-09','2029-11-09','2030-11-09','2031-11-09','2032-11-09','2033-11-09','2034-11-09','2035-11-09','2036-11-09'))
Join-Row 'Owner receipt/(contribution)' ($o5OwnerCash | ForEach-Object { F0 $_ })
Join-Row 'Debt before restructuring' ($o5Debt | ForEach-Object { F0 $_ })
Join-Row 'Funding-event pass flag' ($o5Event)
Join-Row 'Common recovery' (@('n/a','n/a',(F0 $o5Recovery),'0','0','0','0','0','0','0'))
Join-Row 'Operating tests' (@('overridden if funding event occurs','overridden if funding event occurs','overridden','n/a','n/a','n/a','n/a','n/a','n/a','n/a'))
"Unfloored equity value $(F0 $o5UnflooredEquity), or `$$((F2 $o5UnflooredPerShare)) per share; limited-liability floor reports `$$((F2 $o5PerShare)). Zero-net-borrowing value is also `$$((F2 $o5PerShare)); no terminal value."
''
'### O5 period-1 comparison and component build'
$o5P1Sales = [decimal]713897
$o5NextFactor = ($o5P1Sales - $currentQ4FutureSales) / $nextYearComponentBase
$o5P1Q1 = [decimal]175684 * $o5NextFactor
$o5P1Q2 = [decimal]186100 * $o5NextFactor
$o5P1Q3 = $q3GuideSalesMid * $o5NextFactor
$o5P1Q4Stub = $impliedFy27Q4Sales * $nextQ4StubFraction * $o5NextFactor
'| Future component from 2026-11-10 | P1 net sales |'
'|---|---:|'
"| FY2027 Q4 remainder, 82/92 | $(F0 $currentQ4FutureSales) |"
"| FY2028 Q1 | $(F0 $o5P1Q1) |"
"| FY2028 Q2 | $(F0 $o5P1Q2) |"
"| FY2028 Q3 | $(F0 $o5P1Q3) |"
"| FY2028 Q4 stub, 9/92 | $(F0 $o5P1Q4Stub) |"
"| **P1 total** | **$(F0 ($currentQ4FutureSales+$o5P1Q1+$o5P1Q2+$o5P1Q3+$o5P1Q4Stub))** |"
''
'| Line | O5 P1 | FY2027 guidance | Latest Q2 annualized | P1 target / contract |'
'|---|---:|---:|---:|---|'
"| Net sales | $(F0 $o5P1Sales) | $(F0 $fy27GuideSalesMid) midpoint | $(F0 $q2AnnualSales) | none supporting a failure path |"
"| Operating margin | 3.00% judgment | $(FP $fy27GuideOiMarginMid) | $(FP $q2AnnualOiMargin) | none |"
"| Capex | $(F0 ($o5P1Sales*[decimal]0.035)) (3.50%) | about 4.00% | $(F0 $q2AnnualCapex) ($(FP $q2AnnualCapexPct)) | none |"
"| D&A | $(F0 ($o5P1Sales*[decimal]0.021)) (2.10%) | not guided | $(F0 $q2AnnualDa) ($(FP $q2AnnualDaPct)) | none |"
"| Tax | 15.00% judgment before losses | 23.5%-24.5% | $(FP $q2AdjustedTax) | none |"
''

# Probability checks and weighted value.
$probabilitySum = [decimal]0
$weightedValue = [decimal]0
foreach ($a in $operatingOutcomes) {
    $probabilitySum += $a.Probability
    $weightedValue += $a.Probability * $models[$a.ID].PerShare
}
$probabilitySum += $o5Probability
$weightedValue += $o5Probability * $o5PerShare
if ((AbsD ($probabilitySum - [decimal]1)) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to 1.' }

'## Outcome values'
'| ID | Name | Probability | Per-share value | Weighted contribution |'
'|---|---|---:|---:|---:|'
foreach ($a in $operatingOutcomes) {
    "| $($a.ID) | $($a.Name) | $(FP $a.Probability) | `$$((F2 $models[$a.ID].PerShare)) | `$$((F2 ($a.Probability*$models[$a.ID].PerShare))) |"
}
"| O5 | Funding failure | $(FP $o5Probability) | `$$((F2 $o5PerShare)) | `$$((F2 ($o5Probability*$o5PerShare))) |"
"| Total | Scenario value | $(FP $probabilitySum) | **`$$((F2 $weightedValue))** | **`$$((F2 $weightedValue))** |"


