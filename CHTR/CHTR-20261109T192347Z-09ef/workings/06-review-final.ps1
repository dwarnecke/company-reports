[CmdletBinding()]
param()

# Independent final-state audit. The model file is used only as the recorded raw
# operating-driver register; all cash-flow, valuation and review calculations are
# rebuilt below.
. .\03-model-dcf.ps1 *> $null

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([object]$x) { [decimal]$x }
function MaxD([decimal]$a, [decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function MinD([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function AbsD([decimal]$x) { if ($x -lt (D 0)) { -$x } else { $x } }
function Cents([decimal]$x) { [math]::Round($x, 2, [MidpointRounding]::AwayFromZero) }

# Required arithmetic smoke test.
$smoke = (D 10) / (D 4)
if ($smoke -ne (D 2.5)) { throw 'Decimal arithmetic smoke test failed.' }

# Re-entered constants from the cited filings and rate sources.
$treasury = D 0.0486
$erp = D 0.0441
$r = $treasury + $erp
$taxRate = D 0.25
$excessAssets = D 73
$debt0 = (D 107052) + (D 1180) + (D 159)
$operatingAssets0 = D 29820
$investedCapital0 = $debt0 + $operatingAssets0 - $excessAssets
$L = $debt0 / $investedCapital0
$eipFundedShare = (D 1696) / (D 2400)
$fixedUnits = D 166540
$sharesAsConverted = D 177.382160
$sharesUnconverted = D 164.814320
$preferredDividend = (D 6000) * (D 0.06875)
$terminalO1Margin = (D 27299) / (D 66464)

# Baseline re-derived from FY2025 + 9M2026 - 9M2025, $m.
$ttm = [ordered]@{
    Revenue = (D 54774) + (D 42045) - (D 41173)
    NetIncomeCommon = (D 4987) + (D 58) - (D 3655)
    DA = (D 8711) + (D 7029) - (D 6517)
    Capex = (D 11659) + (D 8753) - (D 8324)
    SBC = (D 673) + (D 518) - (D 530)
    WorkingCapitalInvestment = -(((D -416)+(D -216)-(D -334)) + ((D -517)+(D -284)-(D -355)) + ((D 280)+(D 706)-(D 446)))
    NetBorrowing = ((D 15485)+(D 25010)-(D 12019)) + ((D 375)+(D 247)-(D 292)) - ((D 14797)+(D 21149)-(D 10921))
}
$ttm.OwnerCashBeforeCox = $ttm.NetIncomeCommon + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment + $ttm.NetBorrowing
$ttm.OwnerCashAfterCox = $ttm.OwnerCashBeforeCox - (D 4158)
# $4,158m is the separately disclosed Cox cash acquisition reinvestment, net of
# acquired cash; it is kept outside the normalized operating bridge.
if ($ttm.OwnerCashBeforeCox -ne (D 2102)) { throw 'TTM bridge failed.' }
if ($ttm.OwnerCashAfterCox -ne (D -2056)) { throw 'TTM Cox-reinvestment bridge failed.' }

$valuationDate = [datetime]'2026-11-09'
$daysObserved = D 52
$daysFuture = D 313
$daysYear = D 365
$q3AnnualRevenue = D 66020
$q3AnnualEBITDA = D 26348
$q3AnnualSBC = D 708
$q3AnnualDA = D 12176
$capexGuidance = D 13000
$p1WorkingCapital = D 176

function Build-Outcome {
    param(
        [string]$Id,
        [bool]$CorrectTiming,
        [bool]$CorrectPreferred,
        [bool]$CorrectO1Fade,
        [bool]$FreezeAfterP5 = $false,
        [bool]$UseP5TerminalRatios = $true
    )

    $o = $OutcomeInputs[$Id]
    $rows = [System.Collections.Generic.List[object]]::new()
    $openingDebt = $debt0
    $openingIC = $investedCapital0
    $internet = D $StartInternet
    $mobile = D $StartMobile
    $video = D $StartVideo
    $voice = D $StartVoice
    $passings = D $StartPassings
    $internetArpu = D $InternetAnnualArpu
    $mobileArpu = D $MobileAnnualArpu
    $videoArpu = D $VideoAnnualArpu
    $voiceArpu = D $VoiceAnnualArpu
    $commercial = D $CommercialRevenue
    $adsOther = D $AdsOtherRevenue
    $eipGross = D $EipGrossOpening
    $discountFactor = D 1
    $explicitPV = D 0
    $balanceMaxError = D 0
    $priorCpp = $null
    $declineStreak = 0
    $lowOcfStreak = 0

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $endDate = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
        $internetStart = $internet; $mobileStart = $mobile; $videoStart = $video; $voiceStart = $voice
        $internet += D $o.InternetAdds[$i]
        $mobile += D $o.MobileAdds[$i]
        $video = MaxD (D 0) ($video + (D $o.VideoAdds[$i]))
        $voice = MaxD (D 0) ($voice + (D $o.VoiceAdds[$i]))
        $passings += D $o.PassingAdds[$i]
        $internetArpu *= ((D 1) + (D $o.InternetArpu[$i]))
        $mobileArpu *= ((D 1) + (D $o.MobileArpu[$i]))
        $videoArpu *= ((D 1) + (D $o.VideoArpu[$i]))
        $voiceArpu *= ((D 1) + (D $o.VoiceArpu[$i]))
        $internetRevenue = (($internetStart + $internet) / (D 2)) * $internetArpu
        $mobileRevenue = (($mobileStart + $mobile) / (D 2)) * $mobileArpu
        $videoRevenue = (($videoStart + $video) / (D 2)) * $videoArpu
        $voiceRevenue = (($voiceStart + $voice) / (D 2)) * $voiceArpu
        $commercial *= ((D 1) + (D $o.CommercialGrowth[$i]))
        $adsOther *= ((D 1) + (D $o.AdsOtherGrowth[$i]))
        $driverRevenue = $internetRevenue + $mobileRevenue + $videoRevenue + $voiceRevenue + $commercial + $adsOther
        $cpp = ($internetRevenue + $mobileRevenue) / $passings
        if ($null -ne $priorCpp -and $cpp -lt [decimal]$priorCpp) { $declineStreak++ } else { $declineStreak = 0 }
        $priorCpp = $cpp

        if ($i -eq 0) {
            if ($CorrectTiming) {
                $revenue = ($q3AnnualRevenue * $daysObserved / $daysYear) + ($driverRevenue * $daysFuture / $daysYear)
            } else {
                $revenue = $driverRevenue
            }
        } else {
            $revenue = $driverRevenue
        }

        $mi = if ($FreezeAfterP5 -and $i -ge 5) { 4 } else { $i }
        $adjMargin = D $o.AdjEbitdaMargin[$mi]
        if ($CorrectO1Fade -and $Id -eq 'O1' -and $i -ge 5) {
            $adjMargin = (D 0.455) - (((D 0.455) - $terminalO1Margin) / (D 5)) * (D ($i - 4))
        }

        if ($i -eq 0) {
            if ($CorrectTiming) {
                $adjustedEBITDA = ($q3AnnualEBITDA * $daysObserved / $daysYear) + (($driverRevenue * $adjMargin) * $daysFuture / $daysYear)
            } else {
                $adjustedEBITDA = $driverRevenue * $adjMargin
            }
        } else {
            $adjustedEBITDA = $revenue * $adjMargin
        }

        $daRatio = D $o.DaPct[$mi]
        $capexRatio = D $o.CapexPct[$mi]
        $sbcRatio = D $o.SbcPct[$mi]
        $wcRatio = D $o.WcPct[$mi]
        $integration = if ($FreezeAfterP5 -and $i -ge 5) { D 0 } else { D $o.Integration[$i] }

        if ($i -eq 0) {
            if ($CorrectTiming) {
                $da = ($q3AnnualDA * $daysObserved / $daysYear) + (($driverRevenue * $daRatio) * $daysFuture / $daysYear)
                $sbc = ($q3AnnualSBC * $daysObserved / $daysYear) + (($driverRevenue * $sbcRatio) * $daysFuture / $daysYear)
            } else {
                $da = $driverRevenue * $daRatio
                $sbc = $driverRevenue * $sbcRatio
            }
            if ($CorrectTiming) {
                $capex = ($capexGuidance * $daysObserved / $daysYear) + (($driverRevenue * $capexRatio) * $daysFuture / $daysYear)
                $workingCapital = ($p1WorkingCapital * $daysObserved / $daysYear) + (($driverRevenue * $wcRatio) * $daysFuture / $daysYear)
            } else {
                $capex = $driverRevenue * $capexRatio
                $workingCapital = $driverRevenue * $wcRatio
            }
        } else {
            $da = $revenue * $daRatio
            $sbc = $revenue * $sbcRatio
            $capex = $revenue * $capexRatio
            $workingCapital = $revenue * $wcRatio
        }

        $newEipGross = (D $EipGrossOpening) * ($mobile / (D $StartMobile))
        $eipOwnerReinvestment = ($newEipGross - $eipGross) * ((D 1) - $eipFundedShare)
        $eipGross = $newEipGross
        $otherReinvestment = $eipOwnerReinvestment + $integration

        $interestRate = D $o.InterestRate[$i]
        $interest = $openingDebt * $interestRate
        $pretax = $adjustedEBITDA - $da - $sbc - $interest
        $cashTax = MaxD (D 0) ($pretax * $taxRate)
        $preferredHeld = $CorrectPreferred -and ($Id -eq 'O2' -or $Id -eq 'O3' -or $Id -eq 'O4')
        $netIncome = $pretax - $cashTax - $(if ($preferredHeld) { $preferredDividend } else { D 0 })
        $netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing
        $normalizedOwnerCash = $ownerCash + ($integration * ((D 1) - $L))

        $closingDebt = $openingDebt + $netBorrowing
        $closingIC = $openingIC + $netInvestment
        $leverage = if ($adjustedEBITDA -ne (D 0)) { $closingDebt / $adjustedEBITDA } else { D 99 }
        if ($period -ge 4 -and ($normalizedOwnerCash / $revenue) -le (D 0.02)) { $lowOcfStreak++ } else { $lowOcfStreak = 0 }
        $balanceError = AbsD (($closingDebt - $openingDebt) - ($L * ($closingIC - $openingIC)))
        if ($balanceError -gt $balanceMaxError) { $balanceMaxError = $balanceError }

        $discountFactor *= ((D 1) + $r)
        $receipt = $ownerCash
        if ($Id -eq 'O4' -and $receipt -gt (D 0)) { $receipt = D 0 }
        if ($Id -eq 'O4' -and $period -gt [int]$o.DefaultPeriod) { $receipt = D 0 }
        $pv = $receipt / $discountFactor
        $explicitPV += $pv

        $rows.Add([pscustomobject]@{
            Period = $period; EndDate = $endDate; Internet = $internet; InternetAdd = (D $o.InternetAdds[$i]); Passings = $passings
            Cpp = $cpp; Decline3 = [int]($declineStreak -ge 3); LowOcf2 = [int]($lowOcfStreak -ge 2)
            DriverRevenue = $driverRevenue; Revenue = $revenue
            AdjMargin = $adjMargin; AdjustedEBITDA = $adjustedEBITDA
            DARatio = $daRatio; DA = $da; CapexRatio = $capexRatio; Capex = $capex
            SBCRatio = $sbcRatio; SBC = $sbc; WCRatio = $wcRatio; WorkingCapital = $workingCapital
            OtherReinvestment = $otherReinvestment; EipGross = $eipGross
            InterestRate = $interestRate; Interest = $interest; Tax = $cashTax
            NetIncome = $netIncome; NetInvestment = $netInvestment; NetBorrowing = $netBorrowing; NormMargin = $normalizedOwnerCash / $revenue
            OwnerCash = $ownerCash; OpeningDebt = $openingDebt; ClosingDebt = $closingDebt
            OpeningIC = $openingIC; ClosingIC = $closingIC; Leverage = $leverage
            Default = [int]([int]$o.DefaultPeriod -gt 0 -and $period -ge [int]$o.DefaultPeriod)
            DiscountFactor = $discountFactor; Receipt = $receipt; PV = $pv
        })

        $openingDebt = $closingDebt
        $openingIC = $closingIC
    }

    $last = $rows[9]
    $g = D $o.TerminalGrowth
    $terminalRevenue = $last.DriverRevenue * ((D 1) + $g)
    $terminalIndex = if ($FreezeAfterP5 -and $UseP5TerminalRatios) { 4 } else { 9 }
    $terminalMargin = $last.AdjMargin
    $terminalEBITDA = $terminalRevenue * $terminalMargin
    $terminalDA = $terminalRevenue * (D $o.DaPct[$terminalIndex])
    $terminalCapex = $terminalRevenue * (D $o.CapexPct[$terminalIndex])
    $terminalSBC = $terminalRevenue * (D $o.SbcPct[$terminalIndex])
    $terminalWC = $terminalRevenue * (D $o.WcPct[$terminalIndex])
    $terminalOther = $last.EipGross * ((D 1) - $eipFundedShare) * $g
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalInterest = $last.ClosingDebt * (D $o.TerminalInterest)
    $terminalPretax = $terminalEBITDA - $terminalDA - $terminalSBC - $terminalInterest
    $terminalTax = MaxD (D 0) ($terminalPretax * $taxRate)
    $preferredHeldTerminal = $CorrectPreferred -and ($Id -eq 'O2' -or $Id -eq 'O3' -or $Id -eq 'O4')
    $terminalNIPreferredBefore = $terminalPretax - $terminalTax
    $terminalNI = $terminalNIPreferredBefore - $(if ($preferredHeldTerminal) { $preferredDividend } else { D 0 })
    $terminalOCFPrePreferred = $terminalNIPreferredBefore + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    $terminalOCF = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing

    if ($Id -eq 'O4') {
        $terminalValue = D 0
        $terminalPV = D 0
        $unflooredEquity = $explicitPV + $excessAssets
        $equityValue = MaxD (D 0) $unflooredEquity
        $shares = $sharesUnconverted
    } else {
        if ($preferredHeldTerminal) {
            # Fixed preferred claim is a level perpetuity, not a growing deduction.
            $terminalValue = ($terminalOCFPrePreferred / ($r - $g)) - ($preferredDividend / $r)
        } else {
            $terminalValue = $terminalOCF / ($r - $g)
        }
        $terminalPV = $terminalValue / $last.DiscountFactor
        $unflooredEquity = $explicitPV + $terminalPV + $excessAssets
        $equityValue = MaxD (D 0) $unflooredEquity
        $shares = if ($preferredHeld) { $sharesUnconverted } else { $sharesAsConverted }
    }
    $perShare = $equityValue / $shares

    [pscustomobject]@{
        Id = $Id; Rows = $rows; ExplicitPV = $explicitPV; TerminalValue = $terminalValue
        TerminalPV = $terminalPV; EquityValue = $equityValue; UnflooredEquity = $unflooredEquity
        Shares = $shares; PerShare = $perShare; TerminalRevenue = $terminalRevenue
        TerminalMargin = $terminalMargin; TerminalDA = $terminalDA; TerminalCapex = $terminalCapex
        TerminalSBC = $terminalSBC; TerminalInterest = $terminalInterest; TerminalTax = $terminalTax
        TerminalWC = $terminalWC; TerminalOther = $terminalOther; TerminalNI = $terminalNI
        TerminalNetInvestment = $terminalNetInvestment; TerminalNetBorrowing = $terminalNetBorrowing
        TerminalOCF = $terminalOCF; MaxBalanceError = $balanceMaxError
    }
}

$ids = @('O1','O2','O3','O4')
$old = @{}; $timed = @{}; $preferred = @{}; $final = @{}
foreach ($id in $ids) {
    $old[$id] = Build-Outcome $id $false $false $false
    $timed[$id] = Build-Outcome $id $true $false $false
    $preferred[$id] = Build-Outcome $id $true $true $false
    $final[$id] = Build-Outcome $id $true $true $true
}

# Rebuild R4's frozen-P5 sensitivity both ways; the only difference is which
# terminal ratios are used.
$freezeBug = @{}; $freezeFixed = @{}
foreach ($id in $ids) {
    $freezeBug[$id] = Build-Outcome $id $false $false $false $true $false
    $freezeFixed[$id] = Build-Outcome $id $false $false $false $true $true
}

$modelProb = [ordered]@{ O1=D 0.24; O2=D 0.49; O3=D 0.22; O4=D 0.05 }
$finalProb = [ordered]@{ O1=D 0.24; O2=D 0.47; O3=D 0.24; O4=D 0.05 }
$finalNames = [ordered]@{
    O1='Converged Revival'; O2='Cash Harvest'; O3='Access Erosion'; O4='Credit Break'
}
$descriptions = [ordered]@{
    O1='Cox integration, converged products and cost execution restore durable internet growth and owner-cash margins while leverage declines.'
    O2='Moderate internet erosion is offset by mobile, pricing, cost savings and lower capital spending, preserving material owner cash without a durable customer revival.'
    O3='Fiber, fixed-wireless, satellite or integration pressure erodes access economics faster than Charter can reduce costs while refinancing remains available.'
    O4='Operating deterioration or a severe shock closes ordinary refinancing and triggers default, restructuring or creditor control of the common claim.'
}
$displayed = [ordered]@{ O1=D 543.46; O2=D 361.55; O3=D 66.54; O4=D 0.00 }

foreach ($id in $ids) {
    if ((AbsD ((Cents $final[$id].PerShare) - $displayed[$id])) -gt (D 0.000000001)) {
        throw "$id final value does not match the prior corrected table."
    }
    if ($final[$id].MaxBalanceError -gt (D 0.000001)) { throw "$id operating balance sheet failed." }
}

$probabilitySum = D 0
$weightedExact = D 0
$weightedDisplayed = D 0
foreach ($id in $ids) {
    $probabilitySum += $finalProb[$id]
    $weightedExact += $finalProb[$id] * $final[$id].PerShare
    $weightedDisplayed += $finalProb[$id] * $displayed[$id]
}
if ((AbsD ($probabilitySum - (D 1))) -gt (D 0.000000001)) { throw 'Probability total failed.' }
if ((Cents $weightedExact) -ne (D 316.33)) { throw 'Exact weighted value failed.' }
if ((Cents $weightedDisplayed) -ne (D 316.33)) { throw 'Displayed weighted value failed.' }

# Check the applied-finding effects independently.
$effects = [ordered]@{}
foreach ($id in $ids) {
    $effects["R1-$id"] = $timed[$id].PerShare - $old[$id].PerShare
    $effects["R2-$id"] = $preferred[$id].PerShare - $timed[$id].PerShare
    $effects["R3-$id"] = $final[$id].PerShare - $preferred[$id].PerShare
    $effects["R4-$id"] = $freezeFixed[$id].PerShare - $freezeBug[$id].PerShare
}
$r1Weighted = D 0; $r2Weighted = D 0; $r3Weighted = D 0; $r4Weighted = D 0
foreach ($id in $ids) {
    $r1Weighted += $modelProb[$id] * $effects["R1-$id"]
    $r2Weighted += $modelProb[$id] * $effects["R2-$id"]
    $r3Weighted += $modelProb[$id] * $effects["R3-$id"]
    $r4Weighted += $modelProb[$id] * $effects["R4-$id"]
}
$c2Effect = ((D 0.02) * $displayed.O3) - ((D 0.02) * $displayed.O2)
if ((Cents $r1Weighted) -ne (D -0.68)) { throw ('R1 weighted effect failed: ' + $r1Weighted + ' ' + (($ids | ForEach-Object { $_ + '=' + $effects[('R1-' + $_)] }) -join ';')) }
if ((Cents $r2Weighted) -ne (D -4.22)) { throw 'R2 weighted effect failed.' }
if ((Cents $r3Weighted) -ne (D -17.75)) { throw 'R3 weighted effect failed.' }
if ((Cents $r4Weighted) -ne (D -9.42)) { throw ('R4 sensitivity effect failed: ' + $r4Weighted + ' ' + (($ids | ForEach-Object { $_ + '=' + $effects[('R4-' + $_)] }) -join ';')) }
if ((Cents $c2Effect) -ne (D -5.90)) { throw 'C2 probability effect failed.' }

# Partition-rule check using the final scheduled observables. Tests run in order:
# O4 first; O1 next; O3 next; O2 is the residual.
function Partition-Assignment([string]$id, [object]$outcome) {
    $rows = $outcome.Rows
    if (@($rows | Where-Object { $_.Default -eq 1 }).Count -gt 0) { return 'O4' }
    $p5 = $rows[4]; $p10 = $rows[9]
    $twoConsecutive = $false
    for ($j=1; $j -le 4; $j++) {
        if ($rows[$j-1].InternetAdd -ge (D 0) -and $rows[$j].InternetAdd -ge (D 0)) { $twoConsecutive = $true }
    }
    $lateCount = @($rows[7..9] | Where-Object { $_.InternetAdd -ge (D 0) }).Count
    $avgLateMargin = ($rows[7].NormMargin + $rows[8].NormMargin + $rows[9].NormMargin) / (D 3)
    $minLateMargin = MinD $rows[7].NormMargin (MinD $rows[8].NormMargin $rows[9].NormMargin)
    if ($twoConsecutive -and $p10.Internet -ge $p5.Internet -and $lateCount -ge 2 -and $avgLateMargin -ge (D 0.06) -and $minLateMargin -ge (D 0.04)) { return 'O1' }
    $decline = @($rows | Where-Object { $_.Decline3 -eq 1 }).Count -gt 0
    $customerTest = $p5.Internet -le (D 29.167) -or $p10.Internet -le (D 27.451)
    $lowCash = @($rows | Where-Object { $_.LowOcf2 -eq 1 }).Count -gt 0
    $negativeIncomeLeverage = $p10.NetIncome -le (D 0) -and $p10.Leverage -gt (D 4.5)
    if (($customerTest -and $decline) -or $lowCash -or $negativeIncomeLeverage) { return 'O3' }
    return 'O2'
}
foreach ($id in $ids) {
    $assignment = Partition-Assignment $id $final[$id]
    if ($assignment -ne $id) { throw "$id schedule assigns to $assignment under the recorded partition order." }
}

# Produce and then parse the exact final JSON payload.
$jsonRows = @(
    foreach ($id in $ids) {
        [ordered]@{
            id = $id
            name = $finalNames[$id]
            description = $descriptions[$id]
            probability = [decimal]$finalProb[$id]
            fair_value = [decimal]$displayed[$id]
        }
    }
)
$json = $jsonRows | ConvertTo-Json -Depth 4
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 4) { throw 'JSON row count failed.' }
if (($parsed.id | Select-Object -Unique).Count -ne 4) { throw 'JSON ID uniqueness failed.' }
foreach ($row in $parsed) {
    if ($row.probability -is [string] -or $row.fair_value -is [string]) { throw 'JSON numeric typing failed.' }
    if ($finalNames[$row.id] -ne $row.name) { throw 'JSON name mismatch.' }
    if ([decimal]$row.probability -ne $finalProb[$row.id]) { throw 'JSON probability mismatch.' }
    if ([decimal]$row.fair_value -ne $displayed[$row.id]) { throw 'JSON value mismatch.' }
}

'DECIMAL_SMOKE=' + $smoke
'RATE=' + $r
'TTM=' + (($ttm.GetEnumerator() | ForEach-Object { $_.Key + ':' + $_.Value }) -join ';')
'L=' + $L
foreach ($id in $ids) {
    $x = $final[$id]
    $p1 = $x.Rows[0]; $p2 = $x.Rows[1]; $p10 = $x.Rows[9]
    '{0}|P1Rev={1:F3}|P1EBITDA={2:F3}|P1NI={3:F3}|P1OCF={4:F3}|P2Rev={5:F3}|P2EBITDA={6:F3}|P2NI={7:F3}|P2OCF={8:F3}|P10Rev={9:F3}|P10Margin={10:F9}|ExplicitPV={11:F3}|TerminalPV={12:F3}|Equity={13:F3}|Shares={14:F6}|PS={15:F9}|BalanceError={16}' -f $id,$p1.Revenue,$p1.AdjustedEBITDA,$p1.NetIncome,$p1.OwnerCash,$p2.Revenue,$p2.AdjustedEBITDA,$p2.NetIncome,$p2.OwnerCash,$p10.Revenue,$p10.AdjMargin,$x.ExplicitPV,$x.TerminalPV,$x.EquityValue,$x.Shares,$x.PerShare,$x.MaxBalanceError
}
'SCHEDULE_COLUMNS=Outcome|Period|EndDate|Revenue|AdjEBITDA|AdjMargin|SBC|DA|Interest|Tax|NetIncome|Capex|WCInvestment|OtherReinvestment|NetBorrowing|OwnerCash|ClosingDebt|ClosingIC|DiscountFactor|PV'
foreach ($id in $ids) {
    foreach ($row in $final[$id].Rows) {
        'SCHEDULE|{0}|{1}|{2}|{3:F3}|{4:F3}|{5:F9}|{6:F3}|{7:F3}|{8:F3}|{9:F3}|{10:F3}|{11:F3}|{12:F3}|{13:F3}|{14:F3}|{15:F3}|{16:F3}|{17:F3}|{18:F9}|{19:F3}' -f $id,$row.Period,$row.EndDate,$row.Revenue,$row.AdjustedEBITDA,$row.AdjMargin,$row.SBC,$row.DA,$row.Interest,$row.Tax,$row.NetIncome,$row.Capex,$row.WorkingCapital,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.ClosingDebt,$row.ClosingIC,$row.DiscountFactor,$row.PV
    }
    $x = $final[$id]
    if ($id -ne 'O4') {
        'TERMINAL|{0}|Revenue={1:F3}|Margin={2:F9}|SBC={3:F3}|DA={4:F3}|Interest={5:F3}|Tax={6:F3}|NI={7:F3}|Capex={8:F3}|WC={9:F3}|Other={10:F3}|NetInv={11:F3}|NetBorrow={12:F3}|OCF={13:F3}|TV={14:F3}|PV={15:F3}' -f $id,$x.TerminalRevenue,$x.TerminalMargin,$x.TerminalSBC,$x.TerminalDA,$x.TerminalInterest,$x.TerminalTax,$x.TerminalNI,$x.TerminalCapex,$x.TerminalWC,$x.TerminalOther,$x.TerminalNetInvestment,$x.TerminalNetBorrowing,$x.TerminalOCF,$x.TerminalValue,$x.TerminalPV
    }
}
'EFFECTS=' + (($effects.GetEnumerator() | ForEach-Object { $_.Key + ':' + (Cents $_.Value) }) -join ';')
'WEIGHTED_EFFECTS=R1:' + (Cents $r1Weighted) + ';R2:' + (Cents $r2Weighted) + ';R3:' + (Cents $r3Weighted) + ';R4:' + (Cents $r4Weighted) + ';C2:' + (Cents $c2Effect)
'PROBABILITY_SUM=' + $probabilitySum
'WEIGHTED_EXACT=' + $weightedExact
'WEIGHTED_DISPLAYED=' + $weightedDisplayed
'JSON_VALID=1'
$json
