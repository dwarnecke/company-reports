param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# USD billions, except the dividend per basic share and the values per diluted share.
# Filed starting datapoints: Vertiv Q3 2026 Form 10-Q, Notes 3, 4, 6, 11 and 12.
[decimal]$riskFree = 0.0508
[decimal]$premium = 0.0462
[decimal]$r = $riskFree + $premium
[decimal]$g = 0.035
[decimal]$ongoingTax = 0.245
[decimal]$refi = 0.053
[decimal]$basicShares = 0.385060421
[decimal]$dilutiveSecurities = (392682064 - 384995711) / [decimal]1000000000
[decimal]$shareCount = $basicShares + $dilutiveSecurities
[decimal]$equityFiled = 5.5020
[decimal]$bookDebt = 2.9285
[decimal]$openingDebt = 0.850 + 0.600 + 0.500 + 0.500 + 0.500 + 0.0052
[decimal]$cashSeptember = 3.5129 + 0.1988
[decimal]$minimumCash = 0.400
[decimal]$strategicInvestment = 0.0331
[decimal]$existingClaims = 0.2396 + 0.0291
[decimal]$uigPaid = 1.450
[decimal]$uigClaim = 0.550
[decimal]$cashReserve = 0.050
[decimal]$dividendPerShare = 0.10
[decimal]$dividend = $basicShares * $dividendPerShare
[decimal]$operatingCapitalSeptember = $equityFiled + $bookDebt + $existingClaims - ($cashSeptember - $minimumCash) - $strategicInvestment
[decimal]$leverage = $bookDebt / $operatingCapitalSeptember

# Q4 guide and operating judgments from the model, rebuilt here from quarter inputs.
[decimal]$quarterSales = (4.313 + 4.513) / 2
[decimal]$quarterEBIT = (1.118 + 1.158) / 2 - 0.067 - 0.018
[decimal]$quarterCapex = (0.575 + 0.600) / 2 - (0.4250 + 0.0053)
[decimal]$quarterFCF = (2.600 + 2.800) / 2 - 2.2303
[decimal]$bondCoupon = 0.850 * 0.04125 + 0.600 * 0.04850 + 0.500 * 0.05650 + 0.500 * 0.05800 + 0.500 * 0.05950
[decimal]$quarterDA = 0.103
[decimal]$quarterAmort = 0.067
[decimal]$quarterSBC = 0.021
[decimal]$quarterNI = ($quarterEBIT - $bondCoupon / 4) * 0.765
[decimal]$stub = 27 / [decimal]92
[decimal]$elapsed = 1 - $stub
[decimal]$quarterWC = $quarterNI + $quarterDA + $quarterSBC - $quarterCapex - $quarterFCF
[decimal]$wcAtDate = 4.3797 + 3.2884 + 0.7435 - 1.1963 + 0.2396 + $minimumCash - 3.2447 - 4.1205 + $elapsed * $quarterWC
[decimal]$ppAtDate = 1.3246 + $elapsed * ($quarterCapex - ($quarterDA - $quarterAmort))
[decimal]$iaAtDate = 1.7361 - $elapsed * $quarterAmort + 0.650
[decimal]$icAtDate = $operatingCapitalSeptember + $elapsed * ($quarterCapex - $quarterDA + $quarterWC) + $uigPaid + $uigClaim
[decimal]$otherAtDate = $icAtDate - $wcAtDate - $ppAtDate - $iaAtDate
[decimal]$cashAtDate = $cashSeptember - $uigPaid + $elapsed * $quarterFCF
[decimal]$originalExcess = $cashAtDate - $cashReserve - $minimumCash - $existingClaims - $uigClaim

# Source region rows are Americas, Asia Pacific and EMEA. Columns are quarter product,
# quarter services/spares, 9M product, 9M service, segment COGS, selling, engineering, IT,
# other administration, field-cost rate, starting product units, content, service growth and geography.
$regions = @(
    ,([decimal[]]@(2.5258,.4630,5.6678,1.2062,4.0859,.3534,.2548,.0912,.1496,.55,.32,.034,.16,.013))
    ,([decimal[]]@(.6267,.1526,1.5702,.4427,1.4556,.1014,.0874,.0493,.0238,.62,.23,.023,.11,-.009))
    ,([decimal[]]@(.4413,.1034,1.0534,.2963,.7746,.0879,.0744,.0293,.0585,.57,.26,.027,.12,-.014))
)
[decimal]$reportedQuarterSales = 4.3128
[decimal]$historicalDepRatio = 0.1067 / 10.2366

# Case drivers are frozen from the prior model's input blocks, excluding the engine and forecasts.
$outcomes = [ordered]@{
    A = @{
        Name='Integrated Deployment'; P=[decimal]0.30; Size5=31; Size10=52; Hold=10
        Volume=[decimal[]]@(0,.20,-.15,.27,.22,.12,.09,.075,.065,.065,.060,.056,.048,.043,.036,.032,.028,.025,.022,.020)
        Content=[decimal[]]@(0,.037,.010,.036,.038,.031,.028,.025,.023,.020,.020,.019,.017,.015,.014,.013,.012,.010,.009,.008)
        Price=[decimal[]]@(0,.013,-.018,.014,.012,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010)
        Win=[decimal[]]@(0,.005,0,.016,.011,.007,.004,.002,0,0,0,0,0,0,0,0,0,0,0,0)
        Competition=[decimal](-0.005); ServiceAttach=[decimal]0.010; Retire=[decimal]0.055; Capex=[decimal]0.033; Advances=[decimal]0.155; Extra=[decimal]0.008; LateCycle=@(13,14,15)
    }
    B = @{
        Name='Competitive Expansion'; P=[decimal]0.40; Size5=25; Size10=36; Hold=5
        Volume=[decimal[]]@(0,.16,-.15,.25,.16,.090,.070,.055,.038,.027)
        Content=[decimal[]]@(0,.025,.009,.024,.026,.021,.017,.014,.012,.010)
        Price=[decimal[]]@(0,.012,-.019,.010,.011,.010,.010,.010,.010,.010)
        Win=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Competition=[decimal]0.004; ServiceAttach=[decimal]0.000; Retire=[decimal]0.062; Capex=[decimal]0.030; Advances=[decimal]0.145; Extra=[decimal]0.004; LateCycle=@()
    }
    C = @{
        Name='Power Bottleneck'; P=[decimal]0.15; Size5=18; Size10=24; Hold=5
        Volume=[decimal[]]@(0,.10,-.15,.080,.010,.055,.044,.039,.032,.028)
        Content=[decimal[]]@(0,.018,.007,.015,.016,.014,.013,.012,.010,.009)
        Price=[decimal[]]@(0,.014,-.015,.012,.010,.010,.010,.009,.009,.008)
        Win=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Competition=[decimal]0.030; ServiceAttach=[decimal](-0.008); Retire=[decimal]0.069; Capex=[decimal]0.028; Advances=[decimal]0.117; Extra=[decimal]0.003; LateCycle=@()
    }
    D = @{
        Name='Open Procurement'; P=[decimal]0.09; Size5=17; Size10=21; Hold=5
        Volume=[decimal[]]@(0,.16,-.15,.25,.16,.090,.070,.055,.038,.027)
        Content=[decimal[]]@(0,.025,.009,.024,.026,.021,.017,.014,.012,.010)
        Price=[decimal[]]@(0,.004,-.030,.003,.002,.001,.001,.003,.006,.008)
        Win=[decimal[]]@(0,-.060,-.060,-.065,-.060,-.055,-.039,-.029,-.018,-.010)
        Competition=[decimal]0.075; ServiceAttach=[decimal](-0.031); Retire=[decimal]0.082; Capex=[decimal]0.026; Advances=[decimal]0.100; Extra=[decimal]0.002; LateCycle=@()
    }
    E = @{
        Name='Compute Retrenchment'; P=[decimal]0.05; Size5=16; Size10=20; Hold=5
        Volume=[decimal[]]@(0,.068,-.223,.026,.031,.030,.028,.028,.026,.025)
        Content=[decimal[]]@(0,.014,.004,.013,.012,.010,.009,.009,.008,.008)
        Price=[decimal[]]@(0,.006,-.030,.001,.005,.007,.008,.009,.009,.009)
        Win=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Competition=[decimal]0.058; ServiceAttach=[decimal](-0.013); Retire=[decimal]0.087; Capex=[decimal]0.027; Advances=[decimal]0.095; Extra=[decimal]0.002; LateCycle=@()
    }
}
$sizeOffsets = @{
    A=[decimal[]]@(-0.07809984683990478515625,-0.03290169239044189453125)
    B=[decimal[]]@(-0.10983631610870361328125,-0.01512472629547119140625)
    C=[decimal[]]@(-0.10723707675933837890625,0.00076811313629150390625)
    D=[decimal[]]@(-0.14265081882476806640625,0.00475652217864990234375)
    E=[decimal[]]@(-0.06849181652069091796875,0.00694935321807861328125)
}

function Clamp01([decimal]$x) {
    if ($x -lt 0) { return [decimal]0 }
    if ($x -gt 1) { return [decimal]1 }
    return $x
}

function Build-Region($definition, $inputRow, $anchors, [bool]$openProcurement) {
    [decimal]$qProduct = $quarterSales * $inputRow[0] / $reportedQuarterSales
    [decimal]$qService = $quarterSales * $inputRow[1] / $reportedQuarterSales
    [decimal]$cyProduct = ($inputRow[2] + $qProduct) * (1 + $inputRow[10]) * (1 + $inputRow[11])
    [decimal]$cyService = ($inputRow[3] + $qService) * (1 + $inputRow[12])
    [decimal]$units = $cyProduct * (1 - 0.30 * $stub) + $stub * $qProduct
    [decimal]$service = $cyService * (1 - 0.30 * $stub) + $stub * $qService
    [decimal]$installed = 7.5 * $units
    [decimal]$mean = $installed - $units / 3
    [decimal]$equipmentMix = 1
    [decimal]$sellPrice = 1
    for ($j = 0; $j -lt $definition.Volume.Count; $j++) {
        [int]$p = $j + 1
        if ($j -ne 0) {
            [decimal]$remaining = 1 - $j / [decimal]$definition.Volume.Count
            [decimal]$growth = $definition.Volume[$j]
            [decimal]$capture = $definition.Win[$j] + $inputRow[13] * $remaining
            [decimal]$calibration = 0
            if ($p -in 4,5) { $calibration = $anchors[0] }
            if ($p -in 6,7,8) { $calibration = $anchors[1] }
            if ($openProcurement) { $capture += $calibration } else { $growth += $calibration }
            if ($definition.LateCycle -contains $p) {
                if ($p -eq 13) { $growth -= 0.20 } else { $growth += 0.094 }
            }
            $units = $units * (1 + $growth) * (1 + $capture)
            $sellPrice *= 1 + $definition.Price[$j]
            $equipmentMix *= 1 + $definition.Content[$j]
            [decimal]$endInstalled = $installed * (1 - $definition.Retire) + $units
            [decimal]$nextMean = ($installed + $endInstalled) / 2
            $service = $service * ($nextMean / $mean) * (1.014 + $definition.ServiceAttach * $remaining)
            $installed = $endInstalled
            $mean = $nextMean
        }
        [pscustomobject]@{ Product=$units*$sellPrice*$equipmentMix; Service=$service; Quote=$sellPrice; CY27=$cyProduct+$cyService }
    }
}

function Audit-Case([string]$id, [decimal]$rate, [bool]$stakeholderClaim, [bool]$gateMoat, [bool]$noNewDebt, [bool]$freezeCosts) {
    $case = $outcomes[$id]
    [decimal]$terminalReturn = $rate
    if ($id -eq 'A' -and -not $gateMoat) { $terminalReturn = 0.120 }
    [decimal]$funded = $leverage
    if ($noNewDebt) { $funded = 0 }
    [decimal]$excess = $originalExcess
    if ($stakeholderClaim) { $excess -= $dividend }
    $paths = @(
        ,@(Build-Region $case $regions[0] $sizeOffsets[$id] ($id -eq 'D'))
        ,@(Build-Region $case $regions[1] $sizeOffsets[$id] ($id -eq 'D'))
        ,@(Build-Region $case $regions[2] $sizeOffsets[$id] ($id -eq 'D'))
    )
    [decimal]$priorWC = $wcAtDate
    [decimal]$priorPP = $ppAtDate
    [decimal]$priorIA = $iaAtDate
    [decimal]$priorOther = $otherAtDate
    [decimal]$previousIC = $icAtDate
    [decimal]$cashDebt = $openingDebt
    [decimal]$operatingEquity = $icAtDate - $openingDebt
    [decimal]$divider = 1
    [decimal]$cashPV = 0
    [int]$years = $case.Volume.Count
    $lines = for ($year = 1; $year -le $years; $year++) {
        [int]$j = $year - 1
        [decimal]$revenue = 0
        foreach ($stream in $paths) { $revenue += $stream[$j].Product + $stream[$j].Service }
        [decimal]$scale = Clamp01 ($j / [decimal]8)
        [decimal]$fullCompetition = Clamp01 ($j / [decimal]6)
        [decimal]$fadeOther = Clamp01 (($year - $years + 4) / [decimal]4)
        [decimal]$ramp = Clamp01 ((4 - $year) / [decimal]3)
        [decimal]$cycleLoad = 0
        [decimal]$cycleWorking = 0
        if ($year -eq 3 -or ($id -eq 'A' -and $year -eq 13)) { $cycleLoad=0.018; $cycleWorking=1 }
        if ($year -eq 4 -or ($id -eq 'A' -and $year -eq 14)) { $cycleLoad=0.006; $cycleWorking=0.40 }
        [decimal]$capex = $revenue * (0.043 + ($case.Capex - 0.043) * $scale)
        if ($year -eq 1) { $capex += $stub * ($quarterCapex - $quarterSales * 0.043) }
        [decimal]$plantShare = 0.965
        [decimal]$depreciation = 0.115 * ($priorPP + $plantShare * $capex / 2)
        [decimal]$amortization = [Math]::Min($priorIA, [Math]::Max($revenue * 0.008, [decimal]0.320 - $j * 0.024))
        [decimal]$da = $depreciation + $amortization
        [decimal]$directSpend = 0
        for ($k = 0; $k -lt $regions.Count; $k++) {
            $raw = $regions[$k]
            $sale = $paths[$k][$j]
            [decimal]$historySales = $raw[2] + $raw[3]
            [decimal]$historicalProductCost = ($raw[4] - $historicalDepRatio * $historySales - $raw[9] * $raw[3]) / $raw[2]
            [decimal]$cashMaterials = $historicalProductCost * (0.40 / $sale.Quote + 0.60)
            $cashMaterials += $case.Competition * $fullCompetition - 0.015 * $scale + $cycleLoad + 0.0075 * $ramp
            [decimal]$fieldRate = $raw[9] + 0.15 * $case.Competition * $fullCompetition - 0.012 * $scale + $cycleLoad / 4
            [decimal]$overhead = ($raw[5] + $raw[6] + $raw[7] + $raw[8]) / $historySales - 0.005 - 0.012 * $scale
            $directSpend += $sale.Product * $cashMaterials + $sale.Service * $fieldRate + ($sale.Product + $sale.Service) * $overhead
        }
        [decimal]$unallocated = $revenue * (0.026 - 0.003 * $scale + 0.20 * $cycleLoad)
        [decimal]$operatingProfit = $revenue - $directSpend - $unallocated - $da
        if ($year -eq 1) { $operatingProfit += $stub * ($quarterEBIT - $quarterSales * $operatingProfit / $revenue) }
        [decimal]$wcRatio = (0.302 - 0.025*$scale + 0.012*$cycleWorking) + (0.206 - 0.061*$scale + 0.027*$cycleWorking) -
            (0.202 - 0.044*$scale - 0.010*$cycleWorking) - (0.235 + ($case.Advances - 0.235)*$scale - 0.056*$cycleWorking) + 0.025 - 0.022
        if ($year -eq $case.Hold) {
            $frozen = @{ EBIT=$operatingProfit/$revenue; Capex=$capex/$revenue; DA=$da/$revenue; Amort=$amortization/$revenue; WC=$wcRatio }
        }
        if ($freezeCosts -and $year -gt $case.Hold) {
            $operatingProfit = $revenue * $frozen.EBIT
            $capex = $revenue * $frozen.Capex
            $da = $revenue * $frozen.DA
            $amortization = $revenue * $frozen.Amort
            $depreciation = $da - $amortization
            $wcRatio = $frozen.WC
        }
        [decimal]$closingWC = $revenue * $wcRatio
        [decimal]$deltaWC = $closingWC - $priorWC
        [decimal]$interest = $cashDebt * $refi
        if ($year -eq 1) { $interest = $bondCoupon }
        [decimal]$yearTaxRate = $ongoingTax
        [decimal]$credit = 0
        if ($year -le 2) { $credit = 0.004 * (3 - $year); $yearTaxRate -= 0.005 * (3 - $year) }
        [decimal]$tax = [Math]::Max([decimal]0, ($operatingProfit - $interest) * $yearTaxRate - $credit)
        [decimal]$netIncome = $operatingProfit - $interest - $tax
        [decimal]$steadyOther = [Math]::Max([decimal]0, $g * ($operatingProfit * (1 - $ongoingTax) / $terminalReturn - $closingWC / (1 + $g)) - $capex + $da)
        [decimal]$otherSpend = (1 - $fadeOther) * $revenue * $case.Extra + $fadeOther * $steadyOther
        [decimal]$invested = $capex + $otherSpend + $deltaWC - $da
        [decimal]$borrowed = [Math]::Max(-$cashDebt, $funded * $invested)
        [decimal]$equityFlow = $netIncome - $invested + $borrowed
        $cashDebt += $borrowed
        $operatingEquity += $netIncome - $equityFlow
        [decimal]$closingPP = $priorPP + $plantShare * $capex - $depreciation
        [decimal]$closingIA = $priorIA + (1 - $plantShare) * $capex - $amortization
        [decimal]$closingOther = $priorOther + $otherSpend
        if ($freezeCosts -and $closingPP -lt 0) { $closingOther += $closingPP; $closingPP=0 }
        if ($freezeCosts -and $closingIA -lt 0) { $closingOther += $closingIA; $closingIA=0 }
        [decimal]$capital = $closingWC + $closingPP + $closingIA + $closingOther
        [decimal]$balanceError = $capital - $cashDebt - $operatingEquity
        if ([Math]::Abs($balanceError) -gt 0.00000001 -or [Math]::Abs($capital - $previousIC - $invested) -gt 0.00000001) {
            throw "Broken balance at $id year $year."
        }
        $divider *= 1 + $rate
        $cashPV += $equityFlow / $divider
        [pscustomobject]@{ ID=$id; P=$year; Sales=$revenue; EBIT=$operatingProfit; NI=$netIncome; Int=$interest; Tax=$tax; Capex=$capex; DA=$da
            WCI=$deltaWC; Other=$otherSpend; Inv=$invested; Borrow=$borrowed; OCF=$equityFlow; WC=$closingWC; PPE=$closingPP; IA=$closingIA
            OtherAssets=$closingOther; IC=$capital; Debt=$cashDebt; Equity=$operatingEquity; BalanceError=$balanceError; PVCF=$equityFlow/$divider }
        $priorWC=$closingWC; $priorPP=$closingPP; $priorIA=$closingIA; $priorOther=$closingOther; $previousIC=$capital
    }
    $last = $lines[-1]
    [decimal]$terminalSales = (1 + $g) * $last.Sales
    [decimal]$terminalEBIT = (1 + $g) * $last.EBIT
    [decimal]$nopat = $terminalEBIT * (1 - $ongoingTax)
    [decimal]$terminalInterest = $cashDebt * $refi
    [decimal]$terminalNI = $nopat - $terminalInterest * (1 - $ongoingTax)
    [decimal]$terminalInvest = $g * $nopat / $terminalReturn
    [decimal]$terminalWCI = $last.WC * $g
    [decimal]$terminalOther = $terminalInvest - ($last.Capex - $last.DA) * (1 + $g) - $terminalWCI
    [decimal]$terminalFinance = $funded * $terminalInvest
    [decimal]$terminalOwner = $terminalNI - $terminalInvest + $terminalFinance
    [decimal]$terminalPV = $terminalOwner / (($rate - $g) * $divider)
    [decimal]$rawValue = ($cashPV + $terminalPV + $excess) / $shareCount
    [pscustomobject]@{ ID=$id; Name=$case.Name; Prob=$case.P; Value=[Math]::Max([decimal]0,$rawValue); Raw=$rawValue
        Rows=$lines; P5=$lines[4].Sales; P10=$lines[9].Sales; R=$terminalReturn; PV=$cashPV; TerminalPV=$terminalPV
        TS=$terminalSales; EBIT=$terminalEBIT; TNOPAT=$nopat; TI=$terminalInterest; TNI=$terminalNI
        TCap=$last.Capex*(1+$g); TDA=$last.DA*(1+$g); TWC=$terminalWCI; TOther=$terminalOther
        TInv=$terminalInvest; TBorrow=$terminalFinance; TCF=$terminalOwner; EndDebt=$cashDebt }
}

function Audit-Distress {
    [decimal]$assets = 0.900 + 1.050 + 0.500 + 0.350 + 0.250
    [decimal]$claims = $openingDebt + 1.300 + 0.450 + 0.250
    [decimal]$discount3 = (1+$r)*(1+$r)*(1+$r)
    [decimal]$raw = ($assets - $claims) / $shareCount / $discount3
    [pscustomobject]@{ID='F'; Name='Financial Distress'; Prob=[decimal]0.01; Value=[Math]::Max([decimal]0,$raw); Raw=$raw}
}

[decimal]$factorCheck = 1.10
if ((121 / ($factorCheck * $factorCheck)) -ne 100) { throw 'Known decimal test failed.' }
$originals = foreach ($id in $outcomes.Keys) { Audit-Case $id $r $false $false $false $false }
$revised = foreach ($id in $outcomes.Keys) { Audit-Case $id $r $true $true $false $false }
$failure = Audit-Distress
$latest = @($revised) + @($failure)
[decimal]$probabilitySum = 0
[decimal]$before = $failure.Prob * [decimal]::Round($failure.Value,2)
[decimal]$afterClaim = $before
[decimal]$after = 0
$changes = foreach ($v in $latest) {
    $probabilitySum += $v.Prob
    $after += $v.Prob * [decimal]::Round($v.Value,2)
    if ($v.ID -eq 'F') { continue }
    $old = $originals | Where-Object ID -eq $v.ID
    [decimal]$onlyClaim = $old.Value - ($dividend / $shareCount)
    $before += $v.Prob * [decimal]::Round($old.Value,2)
    $afterClaim += $v.Prob * [decimal]::Round($onlyClaim,2)
    [pscustomobject]@{ ID=$v.ID; Prob=$v.Prob; Original=[decimal]::Round($old.Value,2); AfterClaim=[decimal]::Round($onlyClaim,2)
       Final=[decimal]::Round($v.Value,2); P5=[decimal]::Round($v.P5,4); P10=[decimal]::Round($v.P10,4) }
}
if ([Math]::Abs($probabilitySum-1) -gt 0.000000001) { throw 'Probability invalid.' }
$checks = foreach ($v in $revised) {
    [pscustomobject]@{ID=$v.ID; LowRate=(Audit-Case $v.ID ($r-0.01) $true $true $false $false).Value
        HighRate=(Audit-Case $v.ID ($r+0.01) $true $true $false $false).Value
        NoBorrow=(Audit-Case $v.ID $r $true $true $true $false).Value
        Hold=(Audit-Case $v.ID $r $true $true $false $true).Value }
}
$checks = $checks | Select-Object ID,@{n='LowRate';e={[decimal]::Round($_.LowRate,2)}},
    @{n='HighRate';e={[decimal]::Round($_.HighRate,2)}},@{n='NoBorrow';e={[decimal]::Round($_.NoBorrow,2)}},@{n='Hold';e={[decimal]::Round($_.Hold,2)}}
$shortPeriods = foreach ($period in 1,2) {
    [decimal]$weightedRevenue=0; [decimal]$weightedNI=0
    foreach ($v in $revised) {
        $weightedRevenue += $v.Prob * $v.Rows[$period-1].Sales
        $weightedNI += $v.Prob * $v.Rows[$period-1].NI
    }
    $b = ($revised | Where-Object ID -eq 'B').Rows[$period-1]
    [pscustomobject]@{Period=$period; WeightedRevenue=$weightedRevenue; WeightedNI=$weightedNI; WeightedEPS=$weightedNI/$shareCount
        MostLikelyRevenue=$b.Sales; MostLikelyNI=$b.NI; MostLikelyEPS=$b.NI/$shareCount}
}
[decimal]$traneIC25 = 8.6009 + 0.6930 + 3.9221 - 1.7633
[decimal]$traneIC24 = 7.4869 + 0.4522 + 4.3181 - 1.5901
[decimal]$traneReturn = 3.9674 * (1 - 0.7059 / 3.6786) / (($traneIC25 + $traneIC24)/2)
'Beginning and valuation summary'
[pscustomobject]@{ Rate=$r; Shares=$shareCount; SeptemberIC=$operatingCapitalSeptember; L=$leverage; OriginalExcess=$originalExcess
    Dividend=$dividend; FinalExcess=$originalExcess-$dividend; WeightedBefore=[decimal]::Round($before,2)
    WeightedAfterClaim=[decimal]::Round($afterClaim,2); WeightedFinal=[decimal]::Round($after,2); RawF=$failure.Raw; TraneReturn=$traneReturn } | Format-List
$changes | Format-Table -AutoSize
$checks | Format-Table -AutoSize
$shortPeriods | Format-List
if ($WriteSchedules) {
    $oldSchedule = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-schedules.csv'))
    if ($oldSchedule.Count -ne 60) { throw 'Original annual row count unavailable.' }
    $oldValues = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv'))
    # This is a comparison after rebuilding each row. Neither old file supplies model inputs.
    $annualFields = @{Sales='Sales';EBIT='EBIT';NI='NI';Capex='Capex';DA='DA';WCI='WCInvestment';Other='Other';Borrow='Borrow';OCF='OCF';IC='IC';Debt='Debt';Equity='Equity'}
    [decimal]$worstGap=0
    foreach ($v in $originals) {
        $modelV = $oldValues | Where-Object ID -eq $v.ID
        if ([Math]::Abs($v.Value - [decimal]$modelV.Value) -gt 0.0000001) { throw "Original value mismatch $($v.ID): $($v.Value) versus $($modelV.Value)." }
        foreach ($row in $v.Rows) {
            $modelRow = $oldSchedule | Where-Object { $_.ID -eq $row.ID -and [int]$_.P -eq $row.P }
            foreach ($field in $annualFields.Keys) {
                [decimal]$gap = [Math]::Abs($row.$field - [decimal]$modelRow.($annualFields[$field]))
                if ($gap -gt $worstGap) { $worstGap=$gap }
                if ($gap -gt 0.0000001) { throw "Original schedule mismatch $($v.ID) $($row.P) $field $gap." }
            }
        }
    }
    "Largest original annual comparison difference, USD bn = $worstGap"
    $changes | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-value-bridge.csv')
    $checks | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    $shortPeriods | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-near-term.csv')
    ($revised | Where-Object ID -eq 'A').Rows | Where-Object P -ge 17 |
        Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-annual.csv')
    $revised | Select-Object ID,R,PV,TerminalPV,TS,EBIT,TNOPAT,TI,TNI,TCap,TDA,TWC,TOther,TInv,TBorrow,TCF,EndDebt |
        Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
    $objects = foreach ($v in $latest) {
        [pscustomobject][ordered]@{name=$v.Name; probability=$v.Prob; fair_value=[decimal]::Round($v.Value,2)}
    }
    $json = ConvertTo-Json -InputObject @($objects) -Depth 3
    $roundTrip = ConvertFrom-Json $json
    [decimal]$checkWeight=0
    [decimal]$checkSum=0
    for($k=0; $k -lt $roundTrip.Count; $k++) {
        $o = $roundTrip[$k]
        if (($o.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $o.name -cne $latest[$k].Name) { throw 'JSON schema error.' }
        $checkSum += [decimal]$o.probability
        $checkWeight += [decimal]$o.probability * [decimal]$o.fair_value
    }
    if ($roundTrip.Count -ne 6 -or $checkSum -ne 1 -or [decimal]::Round($checkWeight,2) -ne [decimal]::Round($after,2)) { throw 'JSON and printed weighted value disagree.' }
    $json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-check.json')
}

