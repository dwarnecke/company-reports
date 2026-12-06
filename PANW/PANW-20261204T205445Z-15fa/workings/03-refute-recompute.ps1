param(
    [decimal]$TreasuryYield = 0.0508,
    [decimal]$TaxClaim = 0,
    [switch]$WriteSchedules
)
$ErrorActionPreference = 'Stop'

# Read the model's operating assumptions only. Build the fiscal and opening balance bridges from filings.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$premium = [decimal]0.0462
$rate = $TreasuryYield + $premium
$growth = [decimal]0.035
$shares = [decimal](821 + 17)
$cashFloor = [decimal]900
$liquidity = [decimal](2594 + 461 + 6080)
$note = [decimal](1250 - 153)
$optionPremium = [decimal](1930 - 169) - $note
$claims = [decimal](153 + 144)
$bookAssets = [decimal]49110 - $liquidity - 169 + $cashFloor - $TaxClaim
$bookLiabs = [decimal]20445 - 1930 - $claims
$bookCapital = $bookAssets - $bookLiabs
$debtShare = $note / $bookCapital
$bridge = $liquidity - $cashFloor - $optionPremium - $claims
$q1 = [decimal]3445
$fiscalMid = ([decimal]14520 + [decimal]14570) / 2
$q2Mid = ([decimal]3530 + [decimal]3550) / 2
$previousQuarterEnd = [datetime]'2026-10-31'
$valuationDate = [datetime]'2026-12-04'
$nextQuarterEnd = [datetime]'2027-01-31'
$stub = [decimal]($valuationDate - $previousQuarterEnd).Days / [decimal]($nextQuarterEnd - $previousQuarterEnd).Days

function Sum-Exact($Numbers) {
    $result = [decimal]0
    foreach ($n in $Numbers) { $result += [decimal]$n }
    $result
}

function Check-Near([decimal]$Actual, [decimal]$Expected, [string]$Check) {
    if ([math]::Abs($Actual - $Expected) -gt [decimal]0.000001) {
        throw "$Check failed. Calculated $Actual; expected $Expected."
    }
}

function Interpolate([decimal]$Left, [decimal]$Right, [int]$Elapsed, [int]$Length) {
    (($Length - $Elapsed) * $Left + $Elapsed * $Right) / [decimal]$Length
}

function Calendar-Path($Points, [int]$Year, [int]$Pivot, [int]$End) {
    if ($Year -le $Pivot) { return Interpolate $Points[0] $Points[1] ($Year - 1) ($Pivot - 1) }
    Interpolate $Points[1] $Points[2] ($Year - $Pivot) ($End - $Pivot)
}

function Form-Discounts([int]$Years, [decimal]$R) {
    $factor = [decimal]1
    foreach ($year in 1..$Years) {
        $factor /= 1 + $R
        $factor
    }
}

function Fixed-Discount([decimal]$Amount, [int]$Years, [decimal]$R) {
    $n = $Amount
    foreach ($year in 1..$Years) { $n /= 1 + $R }
    $n
}

Check-Near (Fixed-Discount 121 2 0.1) 100 'Known present value'
Check-Near (Sum-Exact @($cases.Values | ForEach-Object P)) 1 'Probability sum'
Check-Near (Sum-Exact @($categories | ForEach-Object FY27Rest)) ($fiscalMid - $q1) 'Fiscal-year guidance bridge'
Check-Near (Sum-Exact @($categories | ForEach-Object Q2FY27)) $q2Mid 'Quarter guidance bridge'
Check-Near (Sum-Exact $config.ExistingAmort) 6869 'Opening acquired asset carrying value'

function Run-Independent([string]$ID, [decimal]$CostOfEquity, [bool]$NoNewDebt = $false, [bool]$Freeze = $false) {
    $scenario = $cases[$ID]
    if ($ID -eq 'F') {
        $liquidation = [decimal](2000 + 1200 + 4100 - 1100 - 4800 - 2000)
        $adjusted = (Fixed-Discount $liquidation 4 $CostOfEquity) / $shares
        return [pscustomobject]@{Id=$ID; P=[decimal]$scenario.P; Name=$scenario.Name; Raw=$adjusted; Share=[math]::Max([decimal]0,$adjusted); Years=@()}
    }
    $max = [int]$scenario.Years
    $pivot = 5
    if ($max -eq 20) { $pivot = 10 }
    $discounts = @(Form-Discounts $max $CostOfEquity)
    $start = [decimal[]]::new(9)
    $amounts = [decimal[]]::new(9)
    $depreciationQueue = [System.Collections.Generic.Queue[decimal]]::new()
    $annual = [System.Collections.Generic.List[object]]::new()
    $assetCapital = $bookCapital
    $operatingDebt = $note
    $operatingEquity = $bookCapital - $note
    $accumulatedLoss = [decimal]0
    $purchased = [decimal]6869
    $owned = [decimal](602 + 280)
    $goodwill = [decimal]22559
    $otherAssets = [decimal](688 + 2728 + 726 - 280) - $TaxClaim
    $otherOperatingLiabs = [decimal](782 + 219 + 1300 - 52 - 153)
    $deferredRevenue = [decimal](7730 + 6859)
    $tradeAR = [decimal]2045
    $financingAR = [decimal](606 + 791)
    $commissions = [decimal](544 + 617)
    $prepayments = [decimal](1200 - 169)
    $accruals = [decimal](306 + 590 + 800 - 71 - 92)
    $operationCash = $cashFloor
    $previousWC = $operationCash + $tradeAR + $financingAR + $commissions + $prepayments - $accruals - $deferredRevenue
    $openingRevenue = Sum-Exact @($categories | ForEach-Object HistoricBase)
    $lastSales = $openingRevenue
    $lastSubscriptionSales = $openingRevenue - 2050 - 660
    $sumPV = [decimal]0
    $contractPrepaid = [decimal]0
    $firstYearCosts = [decimal]0
    $coverage = [decimal[]](,(1)*9)
    $priceIndex = [decimal[]](,(1)*9)
    $cashTax = [decimal]0.255
    $sellingAdjustment = [decimal]0.012

    foreach ($y in 1..$max) {
        $shareOfHorizon = [decimal]($y-1) / [decimal]($max-1)
        $sellingPhase = [math]::Min(([decimal]($y-1)/3),[decimal]1)
        for ($i=0; $i -lt 9; $i++) {
            $product = $categories[$i]
            if ($y -eq 1) {
                if ($i -eq 8) {
                    $start[$i] = if ($ID -eq 'E') { [decimal]270 } else { [decimal]110 }
                } else {
                    $start[$i] = [decimal]$product.FY27Rest + [decimal]$product.Q1FY28 +
                        $stub * [decimal]$product.Q2FY27 * [decimal]$product.Q2FY28Growth
                }
            } else {
                $anchors = $scenario.Vol[$i]
                if ($y -le 5) {
                    $v = Interpolate $anchors[0] $anchors[1] ($y-2) 3
                } elseif ($y -le 10) {
                    $v = Interpolate $anchors[1] $anchors[2] ($y-5) 5
                } else {
                    $v = Interpolate $anchors[2] ($growth + [decimal]0.006) ($y-10) 10
                }
                if ($y -eq $max -and $max -eq 10) { $v = [math]::Min($v,$growth+[decimal]0.018) }
                if ($i -eq 0 -and $y -eq 6) { $v -= [decimal]0.085 }
                if ($i -eq 0 -and $y -eq 7) { $v += [decimal]0.050 }
                if ($i -in 1,2,4,6 -and $y -eq 6) { $v -= [decimal]0.012 }
                $price = [decimal]$scenario.Price[$i] * [decimal]($max-$y) / [decimal]($max-2)
                $coverage[$i] *= 1 + $v
                $priceIndex[$i] *= 1 + $price
                if ($ID -eq 'D') {
                    if ($i -eq 0 -and $y -eq 3) { $coverage[$i] *= [decimal]0.83 }
                    if ($i -ne 0 -and $scenario.Shock.ContainsKey($y)) { $coverage[$i] *= [decimal]$scenario.Shock[$y] }
                }
            }
            $amounts[$i] = $start[$i] * $coverage[$i] * $priceIndex[$i]
        }
        $sales = Sum-Exact $amounts
        $subscriptions = $sales - $amounts[0] - $amounts[7] - $amounts[8]
        $changeSales = $sales - $lastSales
        $changeSubscriptions = $subscriptions - $lastSubscriptionSales
        $direct = [decimal]0
        for ($i=0; $i -lt 9; $i++) {
            $unitCost = [decimal]$categories[$i].StartingCOGS * (1-$shareOfHorizon) + [decimal]$scenario.COGS[$i] * $shareOfHorizon
            $direct += $amounts[$i] * $unitCost
        }
        $research = $sales * (Calendar-Path $scenario.RD $y $pivot $max)
        $sbc = $sales * (Calendar-Path $scenario.SBC $y $pivot $max)
        $selling = $sales * ((Calendar-Path $scenario.Sales $y $pivot $max) + $sellingAdjustment * $sellingPhase)
        $admin = $sales * (Calendar-Path $scenario.Admin $y $pivot $max)
        $incident = [decimal]0
        if ($ID -eq 'D' -and $scenario.Incident.ContainsKey($y)) { $incident = [decimal]$scenario.Incident[$y] }

        $tradeAR += [decimal]0.18 * $changeSales
        $financingAR += [decimal]0.08 * $changeSales
        $commissions += [decimal]0.07 * $changeSubscriptions
        $prepayments += [decimal]0.04 * $changeSales
        $operationCash += ($cashFloor / $openingRevenue) * $changeSales
        $accruals += [decimal]0.09 * $changeSales
        $deferFactor = Calendar-Path $scenario.DeferredRate $y $pivot $max
        $deferredRevenue += $changeSubscriptions * $deferFactor
        if ($ID -eq 'D' -and $y -eq 3) { $deferredRevenue -= 650 }
        $endingWC = $operationCash + $tradeAR + $financingAR + $commissions + $prepayments - $accruals - $deferredRevenue
        $deltaWC = $endingWC - $previousWC

        $ordinaryDeal = $sales * (Calendar-Path $scenario.Acq $y $pivot $max)
        $allocated = [decimal]0.35 * $ordinaryDeal
        $depreciationQueue.Enqueue($allocated)
        if ($depreciationQueue.Count -gt 7) { $null = $depreciationQueue.Dequeue() }
        $purchaseDA = (Sum-Exact $depreciationQueue.ToArray()) / 7
        if ($y -le $config.ExistingAmort.Count) { $purchaseDA += [decimal]($config.ExistingAmort[$y-1]) }
        $ownedDA = $sales * (Calendar-Path $scenario.PhysicalDA $y $pivot $max)
        $capex = $sales * (Calendar-Path $scenario.Capex $y $pivot $max)
        $applied = [decimal]0
        if ($y -eq 1) {
            $applied = [decimal](4500 - 250)
            $allocated += 750
            $contractPrepaid = 250
            $goodwill += 3250
        }
        if ($y -in 1,8) { $purchaseDA += [decimal]750 / 14 }
        if ($y -in 2,3,4,5,6,7) { $purchaseDA += [decimal]750 / 7 }
        $consumed = [decimal]0
        if ($y -in 2,3,4) {
            $consumed = [math]::Min([decimal]250/3,$contractPrepaid)
            $contractPrepaid -= $consumed
        }
        $goodwill += [decimal]0.65 * $ordinaryDeal
        $other = $ordinaryDeal + $applied - $consumed
        $da = $ownedDA + $purchaseDA

        if ($Freeze -and $y -gt $pivot) {
            $fixed = $annual[$pivot-1]
            $scale = $sales / $fixed.Sales
            $capex = $fixed.Capex * $scale
            $da = $fixed.DA * $scale
            $deltaWC = $fixed.DeltaWC * $scale
            $deferredRevenue -= ($previousWC + $deltaWC) - $endingWC
            $endingWC = $previousWC + $deltaWC
            # The frozen-ratios test rolls a pooled purchased/owned asset balance.
            $purchaseDA = [math]::Min($purchased+$allocated,$da-[math]::Min($ownedDA,$da))
            $ownedDA = $da - $purchaseDA
        }
        $operatingProfit = $sales - (Sum-Exact @($direct,$research,$selling,$admin,$sbc,$da,$incident))
        if ($Freeze -and $y -gt $pivot) { $operatingProfit = $fixed.EBIT * $scale }
        $coupon = if ($y -eq 1) { [decimal]0.0525 } else { [decimal]0.0625 }
        $interest = $coupon * $operatingDebt
        $pretax = $operatingProfit - $interest
        $tax = [decimal]0
        if ($pretax -lt 0) { $accumulatedLoss -= $pretax }
        if ($pretax -gt 0) {
            $used = [math]::Min($accumulatedLoss,$pretax*[decimal]0.8)
            $accumulatedLoss -= $used
            $tax = $cashTax * ($pretax - $used)
            if ($y -le 6) {
                $annualCap = [decimal](@(85,75,65,55,45,35)[$y-1])
                $tax -= [math]::Min($annualCap,[decimal]0.35*$tax)
            }
        }
        $netIncome = $pretax - $tax
        $investment = $capex + $deltaWC + $other - $da
        $newDebt = [decimal]0
        if (!$NoNewDebt) { $newDebt = [math]::Max(-$operatingDebt,$investment*$debtShare) }
        $owner = $netIncome + $da - $capex - $deltaWC - $other + $newDebt
        $operatingDebt += $newDebt
        $operatingEquity += $netIncome - $owner
        $owned += $capex - $ownedDA
        $purchased += $allocated - $purchaseDA
        $grossAssets = $operationCash + $tradeAR + $financingAR + $commissions + $prepayments + $owned + $purchased + $goodwill + $contractPrepaid + $otherAssets
        $grossLiabs = $accruals + $deferredRevenue + $otherOperatingLiabs
        $closeCapital = $grossAssets - $grossLiabs
        Check-Near $closeCapital ($operatingDebt+$operatingEquity) "$ID P$y balance sheet"
        Check-Near $closeCapital ($assetCapital+$investment) "$ID P$y investment roll"
        $sumPV += $discounts[$y-1] * $owner
        $annual.Add([pscustomobject]@{
            Year=$y; Sales=$sales; EBIT=$operatingProfit; Interest=$interest; Tax=$tax; NI=$netIncome
            DA=$da; Capex=$capex; DeltaWC=$deltaWC; Other=$other; Borrowing=$newDebt; FCFE=$owner; Assets=$grossAssets
            OpLiabs=$grossLiabs; Debt=$operatingDebt; Equity=$operatingEquity; NetCapital=$closeCapital
            Growth=($sales/$lastSales-1); Margin=($operatingProfit/$sales); RevenueParts=$amounts.Clone()
        })
        $assetCapital = $closeCapital
        $lastSales = $sales
        $lastSubscriptionSales = $subscriptions
        $previousWC = $endingWC
    }
    $last = $annual[$max-1]
    $term = $last.EBIT * (1+$growth)
    $return = if ($ID -in 'A','B') { [decimal]$scenario.R } else { $CostOfEquity }
    $nopat = $term * (1-$cashTax)
    $termNI = ($term - [decimal]0.0625*$operatingDebt)*(1-$cashTax)
    $termInvest = $growth*$nopat/$return
    $termBorrowing = if ($NoNewDebt) { [decimal]0 } else { $termInvest*$debtShare }
    $termCash = $termNI - $termInvest + $termBorrowing
    $terminal = $termCash / ($CostOfEquity-$growth)
    $terminalPV = $discounts[$max-1] * $terminal
    $price = ($sumPV + $terminalPV + $bridge + $TaxClaim) / $shares
    [pscustomobject]@{
        Id=$ID; P=[decimal]$scenario.P; Name=$scenario.Name; Raw=$price; Share=[math]::Max([decimal]0,$price)
        Years=$annual.ToArray(); ExplicitPV=$sumPV; TerminalPV=$terminalPV; TerminalFCFE=$termCash
        TerminalValue=$terminal; TerminalNI=$termNI; NOPAT=$nopat; TerminalInvestment=$termInvest; R=$return
    }
}

$audit = foreach ($ID in 'A','B','C','D','E','F') { Run-Independent $ID $rate }
foreach ($row in $audit) {
    if ($row.Id -eq 'F') {
        Write-Host ('F raw {0:F4}; floor {1:F2}' -f $row.Raw,$row.Share)
        continue
    }
    $a,$b = $row.Years[0..1]
    Write-Host ('{0} raw {1:F6}; P1/Sales/NI/FCFE {2:F3} {3:F3} {4:F3}; P2/Sales/NI {5:F3} {6:F3}; P5 {7:F3}; P10 {8:F3}; NI_T {9:F3}; NOPAT_T {10:F3}; I_T {11:F3}; FCFE_T {12:F3}; PV_explicit {13:F3}; PV_terminal {14:F3}; last growth {15:P3}' -f
        $row.Id,$row.Raw,$a.Sales,$a.NI,$a.FCFE,$b.Sales,$b.NI,$row.Years[4].Sales,$row.Years[9].Sales,
        $row.TerminalNI,$row.NOPAT,$row.TerminalInvestment,$row.TerminalFCFE,$row.ExplicitPV,$row.TerminalPV,$row.Years[-1].Growth)
}
Write-Host ('Debt share {0:P10}, r {1:P4}; opening assets {2}, liabs {3}, capital {4}, equity bridge {5}, contract claim {6}' -f
    $debtShare,$rate,$bookAssets,$bookLiabs,$bookCapital,$bridge,$TaxClaim)
foreach ($row in $audit) {
    $ID = $row.Id
    $minus = Run-Independent $ID ($rate-[decimal]0.01)
    $plus = Run-Independent $ID ($rate+[decimal]0.01)
    $zeroDebt = Run-Independent $ID $rate $true
    $noFade = Run-Independent $ID $rate $false $true
    Write-Host ('Sensitivity {0} {1:F4} {2:F4} {3:F4} {4:F4}' -f $ID,$minus.Share,$plus.Share,$zeroDebt.Share,$noFade.Share)
}
$portfolio = Sum-Exact @($audit | ForEach-Object { $_.P * $_.Share })
$printedPortfolio = Sum-Exact @($audit | ForEach-Object { $_.P * [decimal]::Round($_.Share, 2) })
Write-Host ('Weighted full {0:F8}; from printed cents {1:F8} -> {2:F2}' -f $portfolio,$printedPortfolio,$printedPortfolio)
foreach ($year in 1,2) {
    $wr = Sum-Exact @($audit | Where-Object Id -ne F | ForEach-Object { $_.P * $_.Years[$year-1].Sales })
    $wn = Sum-Exact @($audit | Where-Object Id -ne F | ForEach-Object { $_.P * $_.Years[$year-1].NI })
    Write-Host ('Consensus model P{0} revenue {1:F6}, NI {2:F6}, EPS {3:F6}' -f $year,$wr,$wn,($wn/$shares))
}
if ($WriteSchedules) {
    $audit | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed-schedules.json') -Encoding UTF8
    $output = foreach ($scenario in $audit | Where-Object Id -ne F) {
        "### $($scenario.Id) $($scenario.Name)"
        ''
        '| P | Operating assets | Operating liabilities | Financing debt | Operating equity | FCFE |'
        '| ---: | ---: | ---: | ---: | ---: | ---: |'
        foreach ($y in $scenario.Years) {
            '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} |' -f
                $y.Year,($y.Assets/1000),($y.OpLiabs/1000),($y.Debt/1000),($y.Equity/1000),($y.FCFE/1000)
        }
        ''
    }
    $output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-schedules.md') -Encoding UTF8
}
