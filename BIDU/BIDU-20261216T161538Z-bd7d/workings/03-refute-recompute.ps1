param([switch]$Write)

$ErrorActionPreference = 'Stop'
$fx = [decimal]6.7061
$hkdToCny = [decimal]0.85603
$date = [datetime]'2026-12-16'
$rate = [decimal]0.0484 + [decimal]0.0462
$growth = [decimal]0.03
$iqMinority = [decimal]0.549
$shareCount = ([decimal]2211354192 + 524020320 - 17214732 + (2743 - 2724) * 1000000) / 8 / 1000000000
$periods = @(10,20,10,20,20,20,0)
$preFade = @(7,10,7,10,12,10,0)
$probabilities = @('0.20','0.15','0.30','0.25','0.05','0.04','0.01')
$names = @('Search Retained','Dual Engines','Search Erosion','Cloud Pivot','Robotaxi Network','Rights Disruption','Financial Restructuring')
$identifiers = @('A','B','C','D','E','F','G')
$reportedValues = @('148.27','168.50','97.73','117.06','91.38','0','0')

# Revenue anchors are research judgments, in RMB bn, except the last coordinate,
# which is billion incremental rides. Source amounts translate at valuation FX.
$stubRevenue = @('13.2','9','4.7','6.3','0')
$fiscal27 = @(
    '49,40,18,24.5,0', '49,43,18,24.5,0', '44,39,18,24,0',
    '44,43,18,24,0', '44,39,18,24,0', '44,39,18,24,0'
)
$fifthYear = @(
    '62,45,26,26,0', '62,95,27,27,0', '30,45,23,24,0',
    '30,95,26,25,0', '30,47,21,24,0.45', '7,46,9,2,0'
)
$tenthYear = @(
    '78,65,29,28,0', '78,190,34,30,0', '24,65,25,25,0',
    '24,190,29,27,0', '24,60,22,24,3.75', '9,82,11,3,0'
)
$breakYear = '6,29,7,1.5,0'

# Q3 condensed balance sheet, H1 operating lease split, iQIYI balance sheet.
$debtRmb = [decimal]105.149 + 9.454 - 7.215
$banksRmb = [decimal]31.013 + [decimal]155.331 + [decimal]47.357
$stakesRmb = [decimal]43.127
$minCashRmb = [decimal]12
$redeemableRmb = [decimal]12.699
$pagLoan = [decimal]0.6366
$otherMinorityRmb = [decimal]9.223 - $iqMinority * ([decimal]12.109573 + [decimal]0.058703)
$openingCapital = ($debtRmb + [decimal]282.710 + $redeemableRmb - $banksRmb - [decimal]0.199 - $stakesRmb + $minCashRmb) / $fx - $pagLoan
$debtShare = ($debtRmb / $fx) / $openingCapital
$actualOpeningAssets = ([decimal]13.631 + [decimal]0.762 + [decimal]28.168 + [decimal]28.699 + $minCashRmb) / $fx - $pagLoan
$actualOpeningLiab = ([decimal]40.130 + [decimal]12.729 + [decimal]0.324 + [decimal]1.783 + [decimal]0.753 + [decimal]0.153 + [decimal]0.023 + [decimal]0.992) / $fx
$operatingCash = $minCashRmb / $fx
$cashRunRmb = [decimal]3.5 - [decimal]8
$rollFraction = [decimal]($date - [datetime]'2026-09-30').Days / 92
$stubFraction = [decimal]([datetime]'2026-12-31' - $date).Days / 92
$fyFraction = [decimal]($date.AddYears(1) - [datetime]'2026-12-31').Days / 365
$plantSeptember = ([decimal]31.035 + [decimal]25.274 - [decimal]8.583) / $fx
$plantOnDate = $plantSeptember + ([decimal]8 + [decimal]1.2 - [decimal]3.1) * $rollFraction / $fx
$debtOnDate = ($debtRmb + [decimal]1.2 * $rollFraction) / $fx
$iqLoanDebt = [decimal]13.808 / $fx
$filmOnDate = [decimal]19.316 / $fx

# Baidu December 16 Form 6-K, Ex. 99.4, Part B entries 19–40 plus
# Part A information for December 14 and 15 treasury purchases.
$hkTrades = @(
    '1109250,70.7257','562000,69.7854','450150,66.6391','470450,63.7649',
    '317000,63.0901','482150,62.2168','182550,60.5826','182500,60.5869',
    '179000,61.6516','175000,63.1143','173400,63.7702','179650,64.4405',
    '181200,63.8949','183950,62.947','184300,62.8238','186700,62.0202',
    '187550,61.7273','182950,63.2812','188700,61.3666'
)
$usTrades = @('568360,8.7972','355072,8.4489','360000,7.9225')
$hkCost = [decimal]0
$usCost = [decimal]0
foreach ($trade in $hkTrades) {
    $quantity, $price = $trade.Split(',')
    $hkCost += [decimal]$quantity * [decimal]$price
}
foreach ($trade in $usTrades) {
    $quantity, $price = $trade.Split(',')
    $usCost += [decimal]$quantity * [decimal]$price
}
$hkCost += [decimal]11558052.42 + [decimal]11559298.07
$repurchases = ($hkCost * $hkdToCny / $fx + $usCost) / 1000000000

function At([decimal]$Initial, [decimal]$Final, [decimal]$Weight) {
    $Initial * (1 - $Weight) + $Final * $Weight
}

function RevenueTerms([int]$Year, [int]$Years) {
    $w = [decimal]($Year - 1) / ($Years - 1)
    [decimal[]]@((1 - [decimal]0.12 * $w),
        (([decimal]0.58 + [decimal]0.14 * $w) * (1 - [decimal]0.35 * $w)), 
        (1 - [decimal]0.04 * $w), ([decimal]15.5 + [decimal]1.5 * $w), 1, 
        ([decimal]0.12 + [decimal]0.12 * $w), ([decimal]0.53 + [decimal]0.09 * $w))
}

function Volumes([decimal[]]$Sales, [int]$Year, [int]$Years) {
    $t = RevenueTerms $Year $Years
    [decimal[]]@(($Sales[0] / $t[0]), ($Sales[1] * (1 - $t[5]) / $t[1]), 
        ($Sales[2] * $t[6] / $t[2]), ($Sales[3] * [decimal]0.69 / $t[3]), $Sales[4], 
        ($Sales[1] * $t[5]), ($Sales[2] * (1 - $t[6])), ($Sales[3] * [decimal]0.31))
}

function Positive([decimal]$Value) {
    if ($Value -gt 0) { return $Value }
    [decimal]0
}

function Taxes([decimal]$All, [decimal]$Video, [decimal]$T, [switch]$Correct) {
    $videoTax = (Positive $Video) * $T
    if ($Correct) { return ((Positive ($All - $Video)) * $T + $videoTax) }
    if ($All -le 0) { return [decimal]0 }
    if ($Video -lt 0) { return ($All - $Video) * $T }
    $All * $T
}

function GetRun([decimal]$DiscountRate, [switch]$TaxFix, [switch]$CashFix, [switch]$Unfunded, [switch]$FixedRatios) {
    $quarterCash = $cashRunRmb * $rollFraction / $fx - $(if ($CashFix) { $repurchases } else { [decimal]0.60 / $fx })
    $surplus = ($banksRmb - $minCashRmb - [decimal]35 + $stakesRmb * [decimal]0.75 - $redeemableRmb - $otherMinorityRmb - [decimal]2 * $iqMinority) / $fx + (1 - $iqMinority) * $pagLoan * [decimal]0.95 + $quarterCash
    for ($i = 0; $i -lt 7; $i++) {
        $n = $periods[$i]
        $id = $identifiers[$i]
        if ($n -eq 0) {
            $recover = ([decimal]42 + 10 + 8 - 105 - [decimal]12.699) / $fx / (1 + $DiscountRate) / $shareCount
            [pscustomobject]@{ID=$id; P=[decimal]$probabilities[$i]; Name=$names[$i]; Value=(Positive $recover); Raw=$recover; Annual=@()}
            continue
        }
        $retained = $i -in @(0,1)
        $scale = $i -in @(1,3)
        $eroded = $i -in @(2,3,4)
        $rights = $i -eq 5
        $borrowRatio = $debtShare
        if ($rights -or $Unfunded) { $borrowRatio = [decimal]0 }
        $extra = $surplus
        if ($rights) { $extra = [decimal]65 / $fx + $quarterCash }
        $forecast = [decimal[]]$fiscal27[$i].Split(',')
        $p1 = for ($j=0; $j -lt 5; $j++) { [decimal]$stubRevenue[$j] * $stubFraction + $forecast[$j] * $fyFraction }
        $v1 = Volumes $p1 1 $n
        $v2 = Volumes ([decimal[]]$breakYear.Split(',')) 2 $n
        $v5 = Volumes ([decimal[]]$fifthYear[$i].Split(',')) 5 $n
        $v10 = Volumes ([decimal[]]$tenthYear[$i].Split(',')) 10 $n
        $d = $debtOnDate
        $videoDebt = $iqLoanDebt
        $plant = $plantOnDate
        $content = $filmOnDate
        $wc = $actualOpeningAssets - $actualOpeningLiab
        $intang = $openingCapital - $wc - $plantSeptember - $content
        $eq = $plant + $content + $wc + $intang - $d
        $priorVideo = [decimal]25.3 / $fx
        $pv = [decimal]0
        $df = [decimal]1
        $rows = [System.Collections.Generic.List[object]]::new()
        foreach ($y in 1..$n) {
            $recourse = [decimal]0
            if ($rights -and $y -eq 2) {
                $capitalLost = ($plant + $content + $wc + $intang) * [decimal]0.35
                $plant *= [decimal]0.65
                $content *= [decimal]0.65
                $wc *= [decimal]0.65
                $intang *= [decimal]0.65
                $dAfter = [decimal]69 / $fx
                $eq -= $capitalLost - ($d - $dAfter)
                $d = $dAfter
                $videoDebt = 1 / $fx
                $recourse = 7 / $fx
            }
            $t = RevenueTerms $y $n
            if ($y -le 10) {
                $v = for ($j=0; $j -lt 8; $j++) {
                    if ($y -eq 1) { $v1[$j]; continue }
                    if ($y -gt 5) {
                        $w = [decimal]($y - 5) / 5
                        if ($j -eq 4) { $w *= $w }
                        if ($n -eq 10) { $w += [decimal]0.2 * $w * (1 - $w) }
                        At $v5[$j] $v10[$j] $w
                    } else {
                        $w = [decimal]($y - 1) / 4
                        $start = $v1
                        if ($rights) { $w = [decimal]($y - 2) / 3; $start = $v2 }
                        if ($j -eq 4) { $w *= $w }
                        if ($j -eq 0 -and $eroded) { $w += $w * (1 - $w) }
                        At $start[$j] $v5[$j] $w
                    }
                }
                $activity = @(
                    ($v[0] * $t[0]), ($v[1] * $t[1] + $v[5]), ($v[2] * $t[2] + $v[6]), 
                    ($v[3] * $t[3] + $v[7]), $v[4]
                )
            } else {
                $ramps = @([decimal]0.035,[decimal]0.125,[decimal]0.055,[decimal]0.038,[decimal]0.22)
                if ($eroded) { $ramps[0] = [decimal]0.008 }
                if ($i -eq 4) { $ramps[1] = [decimal]0.048 }
                $activity = for ($j=0; $j -lt 5; $j++) {
                    $priorActivity[$j] * (1 + (At $ramps[$j] $growth ([decimal]($y - 11) / 9)))
                }
            }
            $priorActivity = $activity
            $a, $c, $o, $vRevenue, $rides = $activity
            $a /= $fx
            if ($y -eq 3) { $a *= [decimal]0.93 }
            if ($y -eq 4) { $a *= 1 - [decimal]0.07 / 3 }
            $c /= $fx
            $o /= $fx
            $vRevenue /= $fx
            $rideSales = $rides * 20 / $fx
            $sales = $a + $c + $o + $vRevenue + $rideSales
            $costYear = $y
            if ($FixedRatios -and $y -gt $preFade[$i]) { $costYear = $preFade[$i] }
            $w = [decimal]($costYear - 1) / ($n - 1)
            $early = [decimal]1
            if ($costYear -le 5) { $early = [decimal]($costYear - 1) / 4 }
            $adCosts = [decimal]0.745 + [decimal]0.002 * $w - [decimal]0.045 * $early
            if (!$retained) { $adCosts += [decimal]0.105 * $early }
            $cloudCosts = [decimal]0.810 - [decimal]0.055 * $w - [decimal]0.063 * $early
            if ($scale) { $cloudCosts -= [decimal]0.034 * $early }
            if ($rights -and $y -gt 1) { $adCosts += [decimal]0.06 * (1 - $w); $cloudCosts += [decimal]0.06 * (1 - $w) }
            $sbc = ($sales - $vRevenue) * ([decimal]0.026 - [decimal]0.004 * $w) + $vRevenue * [decimal]0.009
            $videoDA = $vRevenue * [decimal]0.017
            $nonFilmDA = $a * ([decimal]0.055 - [decimal]0.015 * $w) + $c * ([decimal]0.19 + [decimal]0.015 * $w) + $o * [decimal]0.06 + $videoDA + $rideSales * ([decimal]0.27 - [decimal]0.16 * $w)
            $filmDA = $vRevenue * [decimal]0.545
            $vEBIT = $vRevenue * (-[decimal]0.006 + [decimal]0.05 * $w)
            $ebit = $sales - $nonFilmDA - $sbc - $a * $adCosts - $c * $cloudCosts - $o * ([decimal]0.875 - [decimal]0.04 * $w) - $vRevenue * ([decimal]0.98 - [decimal]0.05 * $w) - $rides * (22 - 7 * $w) / $fx
            $taxRate = [decimal]0.185 + [decimal]0.015 * $w
            $parentRate = [decimal]0.027 + [decimal]0.0055 * $w
            if ($rights -and $y -gt 1) { $parentRate += [decimal]0.0225 }
            $vInterest = $videoDebt * [decimal]0.065
            $int = ($d - $videoDebt) * $parentRate + $vInterest
            $vCapex = $vRevenue * [decimal]0.018
            $cap = $a * ([decimal]0.105 - [decimal]0.055 * $w) + $c * ([decimal]0.55 - [decimal]0.32 * $w) + $o * ([decimal]0.11 - [decimal]0.045 * $w) + $vCapex + $rideSales * ([decimal]0.46 - [decimal]0.32 * $w)
            $filmAdditions = $filmDA * ([decimal]0.96 + [decimal]0.06 * $w)
            $otherAdditions = ($c + $o) * ([decimal]0.009 - [decimal]0.004 * $w)
            $wcOther = $a * [decimal]0.19 + $c * [decimal]0.44 + $o * [decimal]0.24 + $vRevenue * [decimal]0.20 + $rideSales * [decimal]0.13
            $assetsWC = $operatingCash * (At 1 ($sales / ([decimal]126.947 / $fx)) $early) + $wcOther
            $liabWC = $a * [decimal]0.25 + $c * [decimal]0.17 + $o * [decimal]0.15 + $vRevenue * [decimal]0.38 + $rideSales * [decimal]0.10
            if ($y -lt 5 -and (!$rights -or $y -eq 1)) {
                $legacy = [decimal]0.80 * (1 - $early)
                $assetsWC += ($actualOpeningAssets - $operatingCash - $wcOther) * $legacy
                $liabWC = At $liabWC $actualOpeningLiab $legacy
            }
            if ($FixedRatios -and $y -gt $preFade[$i]) {
                $held = $rows[$preFade[$i] - 1]
                $factor = $sales / $held.Revenue
                $ebit = $held.EBIT * $factor
                $cap = $held.Capex * $factor
                $nonFilmDA = $held.DA * $factor - $filmDA
                $assetsWC = $held.AssetsWC * $factor
                $liabWC = $held.LiabWC * $factor
            }

            $ebt = $ebit - $int
            $vEBT = $vEBIT - $vInterest
            $allTax = Taxes $ebt $vEBT $taxRate -Correct:$TaxFix
            $ni = $ebt - $allTax
            $minorityNI = $iqMinority * ($vEBT - (Positive $vEBT) * $taxRate)
            $netIncome = $ni - $minorityNI
            $newWC = $assetsWC - $liabWC
            $allDA = $nonFilmDA + $filmDA
            $deltaWC = $newWC - $wc
            $investment = $cap - $allDA + $deltaWC + $filmAdditions + $otherAdditions
            $vDelta = ($vRevenue - $priorVideo) * (-[decimal]0.18)
            if ($rights -and $y -eq 2) { $vDelta = [decimal]0 }
            $videoNet = $vCapex - $videoDA - $filmDA + $filmAdditions + $vDelta
            $debtMove = $borrowRatio * $investment - $recourse
            $commonCF = $netIncome - ($investment - $iqMinority * $videoNet) * (1 - $borrowRatio) - $recourse
            $d += $debtMove
            $videoDebt += $borrowRatio * $videoNet
            $intangAmortization = ($a + $c + $o) * [decimal]0.006
            $plant += $cap - $nonFilmDA + $intangAmortization
            $content += $filmAdditions - $filmDA
            $intang += $otherAdditions - $intangAmortization
            $wc = $newWC
            $eq += $investment - $debtMove
            $capital = $plant + $content + $intang + $wc
            $difference = $capital - $d - $eq
            if ([math]::Abs($difference) -gt [decimal]0.000000001) { throw "Unbalanced $id at $y" }
            $df *= 1 + $DiscountRate
            $pv += $commonCF / $df
            $priorVideo = $vRevenue
            $rows.Add([pscustomobject]@{
                ID=$id; Year=$y; Revenue=$sales; Ads=$a; Cloud=$c; Other=$o; Video=$vRevenue; Rides=$rideSales
                EBIT=$ebit; SBC=$sbc; Interest=$int; EBT=$ebt; VideoEBT=$vEBT; ParentEBT=$ebt-$vEBT; Tax=$allTax
                NI=$netIncome; DA=$allDA; Capex=$cap; AssetsWC=$assetsWC; LiabWC=$liabWC; WC=$wc; DeltaWC=$deltaWC
                OtherInvestment=$filmAdditions+$otherAdditions; Investment=$investment; Borrowing=$debtMove
                Flow=$commonCF; PV=$commonCF/$df; Debt=$d; Equity=$eq; Plant=$plant; Capital=$capital; Balance=$difference
            })
        }
        $terminalEBIT = $ebit * (1 + $growth)
        $terminalVideoEBIT = $vEBIT * (1 + $growth)
        $terminalInterest = ($d - $videoDebt) * $parentRate + $videoDebt * [decimal]0.065
        $terminalEBT = $terminalEBIT - $terminalInterest
        $terminalVideoEBT = $terminalVideoEBIT - $videoDebt * [decimal]0.065
        $terminalTax = Taxes $terminalEBT $terminalVideoEBT $taxRate -Correct:$TaxFix
        $terminalNet = $terminalEBT - $terminalTax - $iqMinority * ($terminalVideoEBT - (Positive $terminalVideoEBT) * $taxRate)
        $nopat = ($terminalEBIT - $iqMinority * $terminalVideoEBIT) * (1 - $taxRate)
        $requiredCapital = $growth * $nopat / $DiscountRate
        $termDebt = $borrowRatio * $requiredCapital
        $terminalCash = $terminalNet - $requiredCapital + $termDebt
        $tv = $terminalCash / ($DiscountRate - $growth)
        $terminalPV = $tv / $df
        $price = ($pv + $terminalPV + $extra) / $shareCount
        [pscustomobject]@{
            ID=$id; P=[decimal]$probabilities[$i]; Name=$names[$i]; Value=(Positive $price); Raw=$price
            P1=$rows[0].Revenue; P5=$rows[4].Revenue; P10=$rows[9].Revenue
            Annual=$rows; PVForecast=$pv; PVTerminal=$terminalPV; Excess=$extra
            TerminalNI=$terminalNet; NOPAT=$nopat; TerminalInvest=$requiredCapital; TerminalBorrow=$termDebt
            TerminalCash=$terminalCash; TV=$tv; TerminalTax=$terminalTax; TerminalInterest=$terminalInterest
        }
    }
}

function Weighted($Outcomes) {
    $total = [decimal]0
    foreach ($item in $Outcomes) { $total += $item.P * [decimal]::Round($item.Value,2) }
    $total
}

$small = [decimal]1.1 * [decimal]1.1
if ([decimal]121 / $small -ne 100) { throw 'Decimal arithmetic test failed' }
$unchanged = @(GetRun $rate)
$afterTax = @(GetRun $rate -TaxFix)
$afterCash = @(GetRun $rate -TaxFix -CashFix)
$lo = @(GetRun ($rate - [decimal]0.01) -TaxFix -CashFix)
$hi = @(GetRun ($rate + [decimal]0.01) -TaxFix -CashFix)
$zeroDebt = @(GetRun $rate -TaxFix -CashFix -Unfunded)
$heldRatio = @(GetRun $rate -TaxFix -CashFix -FixedRatios)
$oldHold = @(GetRun $rate -FixedRatios)
$originalWeighted = Weighted $unchanged
$taxWeighted = Weighted $afterTax
$cashWeighted = Weighted $afterCash
$probabilityTotal = [decimal]0
foreach ($item in $afterCash) { $probabilityTotal += $item.P }
if ([math]::Abs($probabilityTotal - 1) -gt [decimal]0.000000001) { throw 'Probability sum failed' }

'Discount rate {0:P4}, diluted ADS {1:F2}m, debt share {2:P6}, estimates based on HKD {3:F2} plus USD {4:F2}. Repurchase reduction {5:F6} USD bn.' -f $rate,($shareCount * 1000),$debtShare,$hkCost,$usCost,$repurchases
'Original weighted {0:F4}, tax {1:F4}, after buybacks {2:F4}' -f $originalWeighted,$taxWeighted,$cashWeighted
$display = for ($i=0; $i -lt 7; $i++) {
    $case = $afterCash[$i]
    [pscustomobject]@{
        ID=$case.ID; Probability=$case.P; Modeled=$reportedValues[$i]; Recomputed=[decimal]::Round($unchanged[$i].Value,2)
        Tax=[decimal]::Round($afterTax[$i].Value,2); Final=[decimal]::Round($case.Value,2)
        Raw=[decimal]::Round($case.Raw,2); P1=$case.P1; P5=$case.P5; P10=$case.P10
        RateLow=[decimal]::Round($lo[$i].Value,2); RateHigh=[decimal]::Round($hi[$i].Value,2)
        NoBorrow=[decimal]::Round($zeroDebt[$i].Value,2); Hold=[decimal]::Round($heldRatio[$i].Value,2)
        OriginalHold=[decimal]::Round($oldHold[$i].Value,2)
    }
}
$display | Select-Object ID,Probability,Modeled,Recomputed,Tax,Final,Raw,RateLow,RateHigh,NoBorrow,Hold,OriginalHold | Format-Table -AutoSize
'Tax changes by period'
for ($i=0; $i -lt 6; $i++) {
    foreach ($line in $afterCash[$i].Annual) {
        $oldTax = $unchanged[$i].Annual[$line.Year - 1].Tax
        if ([math]::Abs($line.Tax - $oldTax) -gt [decimal]0.000000001) {
            '{0} P{1} parent EBT {2:F6}, iQIYI EBT {3:F6}, tax before {4:F6}, after {5:F6}, NIc {6:F6}, cash {7:F6}' -f $line.ID,$line.Year,$line.ParentEBT,$line.VideoEBT,$oldTax,$line.Tax,$line.NI,$line.Flow
        }
    }
}
if ($Write) {
    foreach ($row in $display) {
        if ($row.Recomputed -ne [decimal]$row.Modeled) { throw "Independent DCF did not reproduce $($row.ID)" }
    }
    $display | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $afterCash.Annual | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $afterCash | Select-Object ID,Raw,PVForecast,PVTerminal,Excess,TerminalNI,NOPAT,TerminalInvest,TerminalBorrow,TerminalCash,TV,TerminalTax,TerminalInterest | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
    $table = foreach ($item in $afterCash) {
        [ordered]@{name=$item.Name; probability=$item.P; fair_value=[decimal]::Round($item.Value,2)}
    }
    $json = ConvertTo-Json -InputObject $table -Depth 3
    $test = ConvertFrom-Json -InputObject $json
    if ($test.Count -ne 7) { throw 'JSON outcome count mismatch' }
    for ($i=0; $i -lt 7; $i++) {
        if ($test[$i].name -ne $table[$i].name -or [decimal]$test[$i].probability -ne $table[$i].probability -or [decimal]$test[$i].fair_value -ne $table[$i].fair_value -or @($test[$i].PSObject.Properties).Count -ne 3) { throw 'JSON outcome mismatch' }
    }
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-table-audit.json') -Encoding utf8
}
