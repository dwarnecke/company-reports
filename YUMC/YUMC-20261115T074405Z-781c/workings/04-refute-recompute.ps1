# YUMC refute-stage independent recomputation
# Valuation date: 2026-11-15
# Units: USD millions except per-share amounts, shares (millions), and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function Arr([string]$Values) { @($Values.Split(',') | ForEach-Object { D $_.Trim() }) }
function F6([decimal]$Value) { '{0:N6}' -f $Value }

# Required arithmetic sanity check.
[decimal]$known = (D '7') / (D '2')
if ($known -ne (D '3.5')) { throw 'Decimal arithmetic sanity check failed.' }

# Load only the stated outcome driver arrays and labels. The valuation function
# below is independently coded and does not use the prior model's result rows.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Independent common inputs and reported-model comparison values.
[decimal]$rCheck = (D '0.0515') + (D '0.0441')
[decimal]$bookNonOperatingAssets = D '2206'
[decimal]$bookOperatingIc = (D '6096') + (D '1549') - $bookNonOperatingAssets
[decimal]$lCheck = (D '1549') / $bookOperatingIc
$modelReported = [ordered]@{
    W1 = D '65.655510'
    W2 = D '57.363401'
    W3 = D '44.822056'
    W4 = D '29.324222'
    W5 = D '14.886721'
}

# TTM baseline independently rebuilt from the filing inputs.
$ttm = [ordered]@{
    Revenue = (D '11797') + (D '9886') - (D '8974')
    NetIncomeCommon = (D '929') + (D '864') - (D '789')
    DA = (D '448') + (D '358') - (D '333')
    Capex = (D '626') + (D '417') - (D '385')
    OperatingProfit = (D '1290') + (D '1246') - (D '1103')
    SBC = (D '42') + (D '33') - (D '32')
}
[decimal]$fy25WcInvestment = -((D '-11') + (D '-14') + (D '-51') + (D '-33'))
[decimal]$ytd26WcInvestment = -((D '-19') + (D '22') + (D '69') + (D '21'))
[decimal]$ytd25WcInvestment = -((D '-5') + (D '25') + (D '-19') + (D '-9'))
$ttm.WorkingCapitalInvestment = $fy25WcInvestment + $ytd26WcInvestment - $ytd25WcInvestment
$ttm.OwnerCashBeforeOtherAndBorrowing = $ttm.NetIncomeCommon + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment

# Known post-balance-sheet repurchases. The cumulative-mandate share count was
# 8,151,674 after the 80,431-share 2026-10-01 purchase, and 10,655,474 after
# 2026-11-12. The estimated cash cost uses the filed 9M26 realized average
# purchase price ($778m / 16.6m shares), plus the 1% excise tax.
[decimal]$mandateAfterOct1 = D '8.151674'
[decimal]$oct1Shares = D '0.080431'
[decimal]$mandateNov12 = D '10.655474'
[decimal]$postBalanceBuybackShares = $mandateNov12 - ($mandateAfterOct1 - $oct1Shares)
[decimal]$filedNineMonthAveragePrice = (D '778') / (D '16.6')
[decimal]$buybackConsiderationEstimate = $postBalanceBuybackShares * $filedNineMonthAveragePrice
[decimal]$buybackExciseEstimate = $buybackConsiderationEstimate * (D '0.01')
[decimal]$postBalanceBuybackCashEstimate = $buybackConsiderationEstimate + $buybackExciseEstimate

# Latest economic share count: issued shares at 2026-11-12 less shares already
# repurchased for cancellation but not yet cancelled, plus the same 1.0m
# incremental dilution convention used by the model.
[decimal]$latestIssuedShares = D '337.262762'
[decimal]$pendingCancellationShares = D '0.996186'
[decimal]$latestEconomicShares = $latestIssuedShares - $pendingCancellationShares
[decimal]$latestDilutedShares = $latestEconomicShares + (D '1.000000')

# Sunner: replace $244m equity-method carrying amount with $141m quoted value.
[decimal]$sunnerMarkdown = (D '244') - (D '141')

$marginCorrections = @{
    # W1's retained outcome specified 12%-13% in years 1-5. Years 4-5 are
    # capped at 13%; years 6-10 interpolate back to its retained 13.83% year-10
    # margin so the correction does not silently redefine the terminal case.
    W1 = Arr '0.1200,0.1250,0.1290,0.1300,0.1300,0.1317,0.1333,0.1350,0.1366,0.1383'
    # W2's retained outcome specified an 11.5%-12.0% operating-margin path.
    W2 = Arr '0.1180,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200'
}

function Invoke-IndependentDcf {
    param(
        [pscustomobject]$Outcome,
        [decimal]$ShareCount,
        [decimal]$AssetAddback,
        [decimal[]]$MarginPath,
        [bool]$HoldPreFade = $false,
        [decimal[]]$DebtRatePath = $InterestRates
    )

    [decimal]$kfc = D '9513'
    [decimal]$ph = D '2453'
    [decimal]$other = D '743'
    [decimal]$debt = D '1549'
    [decimal]$ic = $bookOperatingIc
    [decimal]$discountFactor = D '1'
    [decimal]$pvCash = D '0'
    [decimal]$maxBalanceError = D '0'
    [decimal]$maxLeverageError = D '0'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $j = if ($HoldPreFade -and $i -gt 4) { 4 } else { $i }
        [decimal]$kfcGrowth = ((D '1') + $Outcome.KfcSss[$j]) * ((D '1') + $Outcome.KfcUnit[$j] * $Outcome.KfcCapture[$j]) - (D '1')
        [decimal]$phGrowth = ((D '1') + $Outcome.PhSss[$j]) * ((D '1') + $Outcome.PhUnit[$j] * $Outcome.PhCapture[$j]) - (D '1')
        $kfc *= ((D '1') + $kfcGrowth)
        $ph *= ((D '1') + $phGrowth)
        $other *= ((D '1') + $Outcome.OtherGrowth[$j])
        [decimal]$revenue = $kfc + $ph + $other

        if ($i -eq 0) {
            [decimal]$p1Target = $Outcome.P1Q426 * (D '46') / (D '92') + $Outcome.P1NineM27 + $Outcome.P1Q427 * (D '46') / (D '92')
            [decimal]$scale = $p1Target / $revenue
            $kfc *= $scale
            $ph *= $scale
            $other *= $scale
            $revenue = $kfc + $ph + $other
        }

        [decimal]$rawSegmentOp = $kfc * $Outcome.KfcMargin[$j] + $ph * $Outcome.PhMargin[$j] + $other * $Outcome.OtherMargin[$j]
        [decimal]$rawSegmentMargin = $rawSegmentOp / $revenue
        [decimal]$op = $revenue * $MarginPath[$j]
        [decimal]$interest = $debt * $DebtRatePath[$i]
        [decimal]$pretax = $op - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * (D '0.272') } else { D '0' }
        [decimal]$incomeIncludingNci = $pretax - $tax
        [decimal]$nci = if ($incomeIncludingNci -gt 0) { $incomeIncludingNci * (D '0.052') } else { D '0' }
        [decimal]$netIncomeCommon = $incomeIncludingNci - $nci
        [decimal]$da = $revenue * $Outcome.DaRatio[$j]
        [decimal]$capex = $revenue * $Outcome.CapexRatio[$j]
        [decimal]$wc = $revenue * $Outcome.WcRatio[$j]
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestRatio[$j]
        [decimal]$netInvestment = $capex - $da + $wc + $otherReinvestment
        [decimal]$netBorrowing = $lCheck * $netInvestment
        [decimal]$ownerCash = $netIncomeCommon + $da - $capex - $wc - $otherReinvestment + $netBorrowing
        $debt += $netBorrowing
        $ic += $netInvestment
        $discountFactor *= ((D '1') + $rCheck)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvCash += $pv

        [decimal]$opEquity = $ic - $debt
        [decimal]$balanceError = $ic - ($debt + $opEquity)
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        [decimal]$leverageError = ($debt / $ic) - $lCheck
        if ($leverageError -lt 0) { $leverageError = -$leverageError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }
        if ($leverageError -gt $maxLeverageError) { $maxLeverageError = $leverageError }

        $rows += [pscustomobject]@{
            Period = $i + 1
            Revenue = $revenue
            Op = $op
            OpMargin = $op / $revenue
            RawSegmentMargin = $rawSegmentMargin
            NetIncomeCommon = $netIncomeCommon
            DA = $da
            Capex = $capex
            WC = $wc
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            EndingDebt = $debt
            EndingIc = $ic
            PvOwnerCash = $pv
        }
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * ((D '1') + $Outcome.TerminalGrowth)
    [decimal]$terminalOp = $terminalRevenue * $last.OpMargin
    [decimal]$terminalInterest = $last.EndingDebt * $DebtRatePath[9]
    [decimal]$terminalPretax = $terminalOp - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * (D '0.272') } else { D '0' }
    [decimal]$terminalAfterTax = $terminalPretax - $terminalTax
    [decimal]$terminalNci = if ($terminalAfterTax -gt 0) { $terminalAfterTax * (D '0.052') } else { D '0' }
    [decimal]$terminalNetIncome = $terminalAfterTax - $terminalNci
    [decimal]$terminalDa = $terminalRevenue * ($last.DA / $last.Revenue)
    [decimal]$terminalCapex = $terminalRevenue * ($last.Capex / $last.Revenue)
    [decimal]$terminalWc = $terminalRevenue * ($last.WC / $last.Revenue)
    [decimal]$terminalOther = $terminalRevenue * ($last.OtherReinvestment / $last.Revenue)
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    [decimal]$terminalNetBorrowing = $lCheck * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($rCheck - $Outcome.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $discountFactor
    [decimal]$equityValue = $pvCash + $pvTerminal + $AssetAddback
    [decimal]$perShare = $equityValue / $ShareCount

    [decimal]$nopat9 = $rows[8].Op * ((D '1') - (D '0.272'))
    [decimal]$nopat10 = $last.Op * ((D '1') - (D '0.272'))
    [decimal]$terminalNopat = $terminalOp * ((D '1') - (D '0.272'))
    [decimal]$terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
    [decimal]$impliedRonic = if ($terminalReinvestmentRate -eq 0) { D '0' } else { $Outcome.TerminalGrowth / $terminalReinvestmentRate }
    [decimal]$incrementalRonic = if ($last.NetInvestment -eq 0) { D '0' } else { ($nopat10 - $nopat9) / $last.NetInvestment }
    [decimal]$roic10 = $nopat10 / (($rows[8].EndingIc + $last.EndingIc) / (D '2'))

    [pscustomobject]@{
        Id = $Outcome.Id
        Probability = $Outcome.Probability
        Rows = $rows
        PvCash = $pvCash
        PvTerminal = $pvTerminal
        TerminalRevenue = $terminalRevenue
        TerminalOpMargin = $terminalOp / $terminalRevenue
        TerminalDA = $terminalDa
        TerminalCapex = $terminalCapex
        TerminalWC = $terminalWc
        TerminalOther = $terminalOther
        TerminalNetInvestment = $terminalNetInvestment
        TerminalOwnerCash = $terminalOwnerCash
        ReinvestmentRate = $terminalReinvestmentRate
        ImpliedRonic = $impliedRonic
        IncrementalRonic = $incrementalRonic
        Roic10 = $roic10
        EquityValue = $equityValue
        PerShare = $perShare
        MaxBalanceError = $maxBalanceError
        MaxLeverageError = $maxLeverageError
    }
}

function Run-Set {
    param(
        [decimal]$ShareCount,
        [decimal]$AssetAddback,
        [bool]$ApplyMarginCorrections = $false,
        [bool]$HoldPreFade = $false,
        [decimal[]]$DebtRatePath = $InterestRates
    )
    $set = [ordered]@{}
    foreach ($outcome in $Outcomes) {
        [decimal[]]$margins = if ($ApplyMarginCorrections -and $marginCorrections.ContainsKey($outcome.Id)) { $marginCorrections[$outcome.Id] } else { $outcome.TargetOpMargin }
        $set[$outcome.Id] = Invoke-IndependentDcf -Outcome $outcome -ShareCount $ShareCount -AssetAddback $AssetAddback -MarginPath $margins -HoldPreFade $HoldPreFade -DebtRatePath $DebtRatePath
    }
    return $set
}

function Weighted([System.Collections.IDictionary]$Set) {
    [decimal]$v = D '0'
    foreach ($outcome in $Outcomes) { $v += $outcome.Probability * $Set[$outcome.Id].PerShare }
    return $v
}

[decimal]$modelShares = D '337.860'
[decimal]$modelAssetAddback = D '2206'
$base = Run-Set -ShareCount $modelShares -AssetAddback $modelAssetAddback
$preFade = Run-Set -ShareCount $modelShares -AssetAddback $modelAssetAddback -HoldPreFade $true
$timingAssets = $modelAssetAddback - $postBalanceBuybackCashEstimate
$timing = Run-Set -ShareCount $latestDilutedShares -AssetAddback $timingAssets
$sunnerAssets = $timingAssets - $sunnerMarkdown
$sunner = Run-Set -ShareCount $latestDilutedShares -AssetAddback $sunnerAssets
$corrected = Run-Set -ShareCount $latestDilutedShares -AssetAddback $sunnerAssets -ApplyMarginCorrections $true
$lowDebtRates = Arr '0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018'
$interestSensitivity = Run-Set -ShareCount $modelShares -AssetAddback $modelAssetAddback -DebtRatePath $lowDebtRates

[decimal]$probabilitySum = D '0'
foreach ($o in $Outcomes) { $probabilitySum += $o.Probability }

"DECIMAL TEST 7/2=$known"
"RATE r=$(F6 $rCheck); probability sum=$(F6 $probabilitySum); IC0=$(F6 $bookOperatingIc); L=$(F6 $lCheck)"
"TTM revenue=$($ttm.Revenue) NIcommon=$($ttm.NetIncomeCommon) DA=$($ttm.DA) capex=$($ttm.Capex) WC=$($ttm.WorkingCapitalInvestment) OP=$($ttm.OperatingProfit) SBC=$($ttm.SBC) OCFpreOtherBorrow=$($ttm.OwnerCashBeforeOtherAndBorrowing)"
"BUYBACK shares=$(F6 $postBalanceBuybackShares) avgPrice=$(F6 $filedNineMonthAveragePrice) consideration=$(F6 $buybackConsiderationEstimate) excise=$(F6 $buybackExciseEstimate) totalCash=$(F6 $postBalanceBuybackCashEstimate)"
"LATEST SHARES issued=$(F6 $latestIssuedShares) pending=$(F6 $pendingCancellationShares) economic=$(F6 $latestEconomicShares) diluted=$(F6 $latestDilutedShares)"

"`nINDEPENDENT RECOMPUTATION"
"Outcome|Reported|Recomputed|Difference|PreFade|MaxBalanceError|MaxLeverageError"
foreach ($o in $Outcomes) {
    $x = $base[$o.Id]
    "$($o.Id)|$(F6 $modelReported[$o.Id])|$(F6 $x.PerShare)|$(F6 ($x.PerShare-$modelReported[$o.Id]))|$(F6 $preFade[$o.Id].PerShare)|$(F6 $x.MaxBalanceError)|$(F6 $x.MaxLeverageError)"
}
"Weighted reported=47.956383 recomputed=$(F6 (Weighted $base))"

"`nPERIOD 1 AND TERMINAL CHECKS"
"Outcome|P1Revenue|P1OPMargin|P1RawSegmentMargin|P1DA|P1Capex|P1TaxRate|TerminalRevenue|TerminalMargin|TerminalDA|TerminalCapex|TerminalWC|TerminalOther|TerminalNetInv|ReinvestRate|g/RIR|IncrementalRONIC|ROIC10"
foreach ($o in $Outcomes) {
    $x = $base[$o.Id]
    $p1 = $x.Rows[0]
    "$($o.Id)|$(F6 $p1.Revenue)|$(F6 $p1.OpMargin)|$(F6 $p1.RawSegmentMargin)|$(F6 $p1.DA)|$(F6 $p1.Capex)|0.272000|$(F6 $x.TerminalRevenue)|$(F6 $x.TerminalOpMargin)|$(F6 $x.TerminalDA)|$(F6 $x.TerminalCapex)|$(F6 $x.TerminalWC)|$(F6 $x.TerminalOther)|$(F6 $x.TerminalNetInvestment)|$(F6 $x.ReinvestmentRate)|$(F6 $x.ImpliedRonic)|$(F6 $x.IncrementalRonic)|$(F6 $x.Roic10)"
}
"Q3 annual run rates: revenue=13908; normalized OPmargin=$(F6 (((D '451')+(D '4'))/(D '3477'))); DA=484; capex=584; effectiveTax=0.282000; FY26 capex guidance=600 to 700"

"`nCORRECTION STEPS"
"Outcome|Base|Timing|TimingEffect|Sunner|SunnerEffect|Corrected|MarginEffect|TotalEffect|LowDebtRateSensitivityEffect"
foreach ($o in $Outcomes) {
    [decimal]$timingEffect = $timing[$o.Id].PerShare - $base[$o.Id].PerShare
    [decimal]$sunnerEffect = $sunner[$o.Id].PerShare - $timing[$o.Id].PerShare
    [decimal]$marginEffect = $corrected[$o.Id].PerShare - $sunner[$o.Id].PerShare
    [decimal]$totalEffect = $corrected[$o.Id].PerShare - $base[$o.Id].PerShare
    [decimal]$interestEffect = $interestSensitivity[$o.Id].PerShare - $base[$o.Id].PerShare
    "$($o.Id)|$(F6 $base[$o.Id].PerShare)|$(F6 $timing[$o.Id].PerShare)|$(F6 $timingEffect)|$(F6 $sunner[$o.Id].PerShare)|$(F6 $sunnerEffect)|$(F6 $corrected[$o.Id].PerShare)|$(F6 $marginEffect)|$(F6 $totalEffect)|$(F6 $interestEffect)"
}
"Weighted base=$(F6 (Weighted $base)) timing=$(F6 (Weighted $timing)) sunner=$(F6 (Weighted $sunner)) corrected=$(F6 (Weighted $corrected))"
"Weighted timing effect=$(F6 ((Weighted $timing)-(Weighted $base))) Sunner effect=$(F6 ((Weighted $sunner)-(Weighted $timing))) margin effect=$(F6 ((Weighted $corrected)-(Weighted $sunner))) total=$(F6 ((Weighted $corrected)-(Weighted $base)))"

# Standalone, unapplied W1 terminal sensitivity: constrain terminal return on
# new capital to management's approximately 20% 2028 ROIC target. This is not
# combined with any correction because the target does not prove a terminal cap.
$w1Base = $base['W1']
[decimal]$w1TerminalNopat = $w1Base.TerminalRevenue * $w1Base.TerminalOpMargin * ((D '1') - (D '0.272'))
[decimal]$w1NetInvestmentAtTwentyPercent = $w1TerminalNopat * $Outcomes[0].TerminalGrowth / (D '0.20')
[decimal]$w1ExtraNetInvestment = $w1NetInvestmentAtTwentyPercent - $w1Base.TerminalNetInvestment
[decimal]$w1TerminalOwnerCashDelta = -((D '1') - $lCheck) * $w1ExtraNetInvestment
[decimal]$w1Discount10 = D '1'
1..10 | ForEach-Object { $w1Discount10 *= ((D '1') + $rCheck) }
[decimal]$w1TwentyPercentRonicEffect = ($w1TerminalOwnerCashDelta / ($rCheck - $Outcomes[0].TerminalGrowth)) / $w1Discount10 / $modelShares
"Standalone W1 20% terminal-RONIC sensitivity: terminalNOPAT=$(F6 $w1TerminalNopat) requiredNetInvestment=$(F6 $w1NetInvestmentAtTwentyPercent) extraNetInvestment=$(F6 $w1ExtraNetInvestment) W1effect=$(F6 $w1TwentyPercentRonicEffect) weightedEffect=$(F6 ($w1TwentyPercentRonicEffect*$Outcomes[0].Probability))"

"`nCORRECTED VALUATION COMPONENTS"
"Outcome|ExplicitPV|TerminalPV|AssetAddback|EquityValue|Shares|PerShare|TerminalRevenue|TerminalMargin|TerminalOwnerCash|TerminalReinvestmentRate|gOverReinvestment|IncrementalRONIC|ROIC10"
foreach ($o in $Outcomes) {
    $x = $corrected[$o.Id]
    "$($o.Id)|$(F6 $x.PvCash)|$(F6 $x.PvTerminal)|$(F6 $sunnerAssets)|$(F6 $x.EquityValue)|$(F6 $latestDilutedShares)|$(F6 $x.PerShare)|$(F6 $x.TerminalRevenue)|$(F6 $x.TerminalOpMargin)|$(F6 $x.TerminalOwnerCash)|$(F6 $x.ReinvestmentRate)|$(F6 $x.ImpliedRonic)|$(F6 $x.IncrementalRonic)|$(F6 $x.Roic10)"
}

"`nCORRECTED BRIDGES"
"Outcome|Period|NIcommon|DA|Capex|WC|Other|NetBorrow|OwnerCash|EndDebt|EndIC|PVcash"
foreach ($o in $Outcomes) {
    foreach ($row in $corrected[$o.Id].Rows) {
        "$($o.Id)|$($row.Period)|$(F6 $row.NetIncomeCommon)|$(F6 $row.DA)|$(F6 $row.Capex)|$(F6 $row.WC)|$(F6 $row.OtherReinvestment)|$(F6 $row.NetBorrowing)|$(F6 $row.OwnerCash)|$(F6 $row.EndingDebt)|$(F6 $row.EndingIc)|$(F6 $row.PvOwnerCash)"
    }
}
