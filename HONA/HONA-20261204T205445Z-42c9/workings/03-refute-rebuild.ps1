param([switch]$Export)
$ErrorActionPreference = 'Stop'

# Read only literal scenario assumptions from the prior worksheet, never its forecasts or valuation functions.
$tokens = $null
$errors = $null
$source = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$modelAst = [System.Management.Automation.Language.Parser]::ParseFile($source, [ref]$tokens, [ref]$errors)
if ($errors.Count) { throw 'The scenario source could not be parsed.' }
$driverNames = @('cases','mixSeed','costPerDollar','factory2025','segmentOther2025','segmentSales2025','segmentContent','daRates','terminalPrice')
foreach ($name in $driverNames) {
    $entry = @($modelAst.EndBlock.Statements | Where-Object { $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and $_.Left.VariablePath.UserPath -eq $name })
    if ($entry.Count -ne 1) { throw "Missing or ambiguous driver $name" }
    . ([scriptblock]::Create($entry[0].Extent.Text))
}

# Re-entered primary filing inputs, USD billions unless specified.
$asOf = [datetime]'2026-12-04'
$quarterEnd = [datetime]'2026-12-31'
$lastClose = [datetime]'2026-09-26'
$yearEnd27 = $asOf.AddYears(1)
$q4Days = [decimal]($quarterEnd - $lastClose).Days
$daysBefore = [decimal]($asOf - $lastClose).Days
$daysAfter = [decimal]($quarterEnd - $asOf).Days
$nextFiscalWeight = [decimal]($yearEnd27 - $quarterEnd).Days / 365
$statements = @{ FY25=17.404; FlexjetSales=0.312; YTD26=13.518; YTD25=12.896; Cash=1.558; Shares=0.317031836; Awards=0.0007; RPO=19.3; RPOinYear=0.59; FY25Net=2.687; YTD26Net=1.606; YTD25Net=2.265 }
$q3BySegment = @(1.784,1.515,1.345)
$q3ByMarket = @(0.690,2.126,1.828)
$ytdBySegment = @(5.299,4.341,3.878)
$ytdByMarket = @(2.026,6.123,5.369)
$adjustedFcfH2 = [decimal]1.300
$actualFcfQ3 = [decimal]0.500
$dividend = [decimal]0.40 * [decimal]$statements.Shares
$opCashStart = [decimal]0.700
$unavailable = [decimal]0.150
$cashAtDate = [decimal]$statements.Cash + ($adjustedFcfH2 - $actualFcfQ3) * $daysBefore / $q4Days - $dividend
$surplus = $cashAtDate - $opCashStart - $unavailable
$shares = [decimal]$statements.Shares + [decimal]$statements.Awards
$rev26 = ([decimal]$statements.FY25 + [decimal]$statements.FlexjetSales) * [decimal]1.045
$q4Sales = $rev26 - [decimal]$statements.YTD26
$openingCoreSep = [decimal]2.324 + [decimal]4.624 + [decimal]1.467 - [decimal]2.931 - [decimal]2.687
$fixedStart = [decimal]2.318 + [decimal]2.239
$goodwill = [decimal]3.035
$engineeringStart = [decimal]1.250
$otherNetLiabs = [decimal]0.900
$nciBook = [decimal]0.083
$legacyStart = [decimal]0.815
$bookCapital = $openingCoreSep + $fixedStart + $goodwill + $engineeringStart + $opCashStart - $otherNetLiabs
$couponPrincipal = @(1.25,1.25,0.5,2,1.75,3.25,1,3.5,1.5,0.003,0.001,0.001)
$couponRates = @(0.039,0.04,0.0453,0.043,0.046,0.0495,0.05622,0.05732,0.05852,0.05,0.05,0.05)
$duePeriods = @(2,3,3,5,7,10,20,30,40,1,2,3)
$principal = [decimal]16.005
$rawDebtShare = $principal / $bookCapital
$archivedReprice = @(0.003,1.251,1.751,0,2,0,1.75,0,0,3.25)
$archivedCoupon = @(0.05,0.039,0.04151,0,0.043,0,0.046,0,0,0.0495)
$taxRate = [decimal]0.225
$g = [decimal]0.03
$treasury = [decimal]0.0508
$premium = [decimal]0.0462
$baseRate = $treasury + $premium
$trough = [decimal]11026 / 14054
$names = [ordered]@{ A='Backlog Conversion'; B='Persistent Bottlenecks'; C='Broader Shipsets'; D='Aftermarket Opens'; E='Debt Restructuring' }
$expected = @{ A=[decimal]157.44; B=[decimal]95.79; C=[decimal]205.47; D=[decimal]59.86; E=[decimal]0 }
$prob = [ordered]@{ A=[decimal]0.55; B=[decimal]0.20; C=[decimal]0.20; D=[decimal]0.04; E=[decimal]0.01 }

function Smaller([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function Positive([decimal]$a) { if ($a -lt 0) { return [decimal]0 }; return $a }
function Check-Equal([decimal]$actual,[decimal]$target,[string]$message) {
    if ([Math]::Abs($actual - $target) -gt [decimal]0.000000001) { throw "$message : $actual vs $target" }
}
function Fit-Grid($segmentTotals,$channelTotals) {
    $grid = [decimal[,]]::new(3,3)
    for ($i=0; $i -lt 3; $i++) { for ($j=0; $j -lt 3; $j++) { $grid[$i,$j] = [decimal]$mixSeed[$i][$j] } }
    foreach ($pass in 1..32) {
        for ($i=0; $i -lt 3; $i++) {
            $scale = [decimal]$segmentTotals[$i] / ($grid[$i,0] + $grid[$i,1] + $grid[$i,2])
            for ($j=0; $j -lt 3; $j++) { $grid[$i,$j] *= $scale }
        }
        for ($j=0; $j -lt 3; $j++) {
            $scale = [decimal]$channelTotals[$j] / ($grid[0,$j] + $grid[1,$j] + $grid[2,$j])
            for ($i=0; $i -lt 3; $i++) { $grid[$i,$j] *= $scale }
        }
    }
    for ($i=0; $i -lt 3; $i++) {
        Check-Equal ($grid[$i,0]+$grid[$i,1]+$grid[$i,2]) ([decimal]$segmentTotals[$i]) 'Source segment total'
        Check-Equal ($grid[0,$i]+$grid[1,$i]+$grid[2,$i]) ([decimal]$channelTotals[$i]) 'Source channel total'
    }
    return ,$grid
}

$quarterGrid = Fit-Grid $q3BySegment $q3ByMarket
$historicalGrid = Fit-Grid $ytdBySegment $ytdByMarket
$factorCheck = [decimal]1
1..2 | ForEach-Object { $factorCheck *= [decimal]1.10 }
Check-Equal ([decimal]121/$factorCheck) 100 'Discount smoke test'

function Rebuild([string]$id,[decimal]$rate,[bool]$UseReportedMix,[bool]$ReconcileCoupons,[string]$Mode='Base') {
    if ($id -eq 'E') {
        $waterfall = ([decimal]9 - [decimal]1.15 - $principal) / $shares
        return [pscustomobject]@{ Id=$id; Value=(Positive $waterfall); Raw=$waterfall }
    }
    $driver = $cases[$id]
    $sales = [decimal[,]]::new(3,3)
    $prevMarkets = [decimal[]]::new(3)
    $prevRevenue = $rev26
    $prevEbitda = [decimal]4.400 + [decimal]0.465 - [decimal]0.110
    $plant = $fixedStart + [decimal]0.050
    $engineering = $engineeringStart
    $cash = $opCashStart
    $core = $openingCoreSep - [decimal]0.150
    $legacy = $legacyStart
    $debt = $principal
    $equity = $plant + $engineering + $cash + $core + $goodwill - $debt - $legacy - $otherNetLiabs - $nciBook
    $oldNotes = [decimal[]]$couponPrincipal.Clone()
    $refinanced = [decimal]0
    $interest = [decimal]0
    $openingCount = if ($ReconcileCoupons) { $oldNotes.Length } else { 9 }
    for ($i=0; $i -lt $openingCount; $i++) { $interest += $oldNotes[$i] * [decimal]$couponRates[$i] }
    $refiRate = [decimal]$driver.Refi
    $pv = [decimal]0
    $discount = [decimal]1
    $rows = [System.Collections.Generic.List[object]]::new()

    foreach ($y in 1..10) {
        $p = $y-1
        $marketFactors = [decimal[]]::new(3)
        for ($j=0; $j -lt 3; $j++) {
            $price = if ($y -ge 9) { [decimal]$terminalPrice[$j] } else { [decimal]$driver.Price[$j] }
            if ($id -eq 'D' -and $j -eq 1) { $price = [decimal]0.009 }
            $marketFactors[$j] = (1 + $price) * (1 + [decimal]$driver.Volume[$p][$j])
        }
        if ($y -eq 5) {
            $marketFactors[0] = [decimal]0.69 * [decimal]1.01
            $marketFactors[2] = [decimal]0.905 * [decimal]1.01
            $marketFactors[1] = ($prevRevenue * $trough - $prevMarkets[0]*$marketFactors[0] - $prevMarkets[2]*$marketFactors[2]) / $prevMarkets[1]
        }
        $marketSales = [decimal[]]::new(3)
        $segmentSales = [decimal[]]::new(3)
        $segmentProfit = [decimal[]]::new(3)
        $revenue = [decimal]0
        $cost = [decimal]0
        $segmentExpenses = [decimal]0
        $fixedInflation = [decimal]1
        foreach ($unused in 1..($y+1)) { $fixedInflation *= [decimal]1.03 }
        $normalization = Smaller 1 ((Positive ([decimal]$y - 2)) / 4)
        for ($i=0; $i -lt 3; $i++) {
            $factoryCost = [decimal]$factory2025[$i] * $fixedInflation
            for ($j=0; $j -lt 3; $j++) {
                $content = [decimal]0
                if ($y -ne 5 -and $y -lt 9) {
                    $content = [decimal]$segmentContent[$i][$j]
                    if ($id -eq 'C' -and $i -eq 0) { $content += [decimal]0.008 }
                }
                $growth = $marketFactors[$j] * (1 + $content)
                if ($y -eq 1) {
                    $q4Cell = $quarterGrid[$i,$j] * $q4Sales / [decimal]4.644
                    $ytdCell = $quarterGrid[$i,$j] / [decimal]$q3ByMarket[$j] * [decimal]$ytdByMarket[$j]
                    if ($UseReportedMix) { $ytdCell = $historicalGrid[$i,$j] }
                    $sales[$i,$j] = $q4Cell * $daysAfter / $q4Days + ($q4Cell + $ytdCell) * $growth * $nextFiscalWeight
                } else { $sales[$i,$j] *= $growth }
                $segmentSales[$i] += $sales[$i,$j]
                $marketSales[$j] += $sales[$i,$j]
                $unitRate = [decimal]$costPerDollar[$i][$j] + [decimal]$driver.Factory[$p] + [decimal]0.008 * $normalization
                $factoryCost += $sales[$i,$j] * $unitRate
            }
            $salesRatio = $segmentSales[$i] / [decimal]$segmentSales2025[$i]
            $rd = [decimal]$segmentOther2025[$i] * [decimal]0.36 * ([decimal]0.75*$fixedInflation + [decimal]0.25*$salesRatio)
            $sga = [decimal]$segmentOther2025[$i] * [decimal]0.64 * ([decimal]0.45*$fixedInflation + [decimal]0.55*$salesRatio)
            if ($id -eq 'C' -and $y -le 4) { $rd += [decimal]0.004 * $segmentSales[$i] }
            $revenue += $segmentSales[$i]
            $cost += $factoryCost
            $segmentExpenses += $rd + $sga
            $segmentProfit[$i] = $segmentSales[$i] - $factoryCost - $rd - $sga
        }
        Check-Equal ($marketSales[0]+$marketSales[1]+$marketSales[2]) $revenue 'Forecast market total'
        if ($y -eq 5) { Check-Equal ($revenue/$prevRevenue) $trough 'Peak to trough' }
        $corp = [decimal]0.150 + [decimal]0.0015*$revenue
        $sbc = [decimal]0.006*$revenue
        $amort = [decimal]0.090 - [decimal]0.0035*$p
        $license = if ($y -le 4) { [decimal]0.225 } elseif ($y -eq 5) { [decimal]0.128 } else { [decimal]0 }
        $ebit = $revenue - $cost - $segmentExpenses - $corp - $sbc - $amort - $license
        Check-Equal ($segmentProfit[0]+$segmentProfit[1]+$segmentProfit[2]-$corp-$sbc-$amort-$license) $ebit 'Segment EBIT bridge'
        $capexRatio = [decimal]$driver.Capex[$p]
        $daRatio = [decimal]$daRates[$p]
        if ($id -eq 'C' -and $y -ge 4) { $daRatio += [decimal]0.002 }
        $ar = [decimal]0.125*$revenue
        $stock = ([decimal]0.248+[decimal]$driver.Stock[$p])*$revenue
        $contractAssets = [decimal]0.079*$revenue
        $ap = [decimal]0.248*$cost
        $contractLiabs = [decimal]0.145*$revenue
        $newCore = $ar+$stock+$contractAssets-$ap-$contractLiabs
        if ($y -eq 8) { $frozen = @(($ebit/$revenue),$capexRatio,$daRatio,($newCore/$revenue)) }
        if ($Mode -eq 'Frozen' -and $y -gt 8) {
            $ebit = $frozen[0]*$revenue
            $capexRatio = $frozen[1]
            $daRatio = $frozen[2]
            $stock += $frozen[3]*$revenue - $newCore
            $newCore = $frozen[3]*$revenue
        }
        $newCash = [decimal]0.037*$revenue
        $wc = ($newCore+$newCash)-($core+$cash)
        $da = $daRatio*$revenue
        $capex = $capexRatio*$revenue
        $engineeringSpend = [decimal]$driver.Engineering*$revenue
        $legacyCash = Smaller $legacy ([decimal]0.075)
        $reinvest = $capex-$da+$wc+$engineeringSpend
        $nci = $revenue*[decimal]0.002
        $credit = if ($y -le 3) { [decimal]0.010 } else { [decimal]0 }
        $tax = Positive (($ebit-$interest-$legacyCash)*$taxRate-$credit)
        $earnings = $ebit-$interest-$tax-$nci
        $beforeDebt = $earnings+$da-$capex-$wc-$engineeringSpend-$legacyCash
        $periodEbitda = $ebit+$da+$license
        $debtCeiling = [decimal]1.25*($periodEbitda+$prevEbitda)+$newCash
        $issue = [decimal]0
        if ($debt -gt $debtCeiling) { $issue = -(Smaller ($debt-$debtCeiling) ((Positive $beforeDebt)*[decimal]$driver.Paydown)) }
        elseif ($Mode -ne 'NoNew' -and $reinvest -gt 0) { $issue = Smaller ($debtCeiling-$debt) ($reinvest*$rawDebtShare) }
        $flow = $beforeDebt+$issue
        $oldDebt = $debt
        $debt += $issue
        $plant += $capex-$da
        $engineering += $engineeringSpend
        $cash = $newCash
        $core = $newCore
        $legacy -= $legacyCash
        $equity += $earnings-$flow
        $assets = $ar+$stock+$contractAssets+$cash+$plant+$engineering+$goodwill
        $liabilities = $ap+$contractLiabs+$otherNetLiabs+$legacy
        $residual = $assets-$liabilities-$debt-$nciBook-$equity
        Check-Equal $residual 0 "$id P$y balance sheet"
        $discount *= 1+$rate
        $present = $flow/$discount
        $pv += $present
        $rows.Add([pscustomobject]@{ID=$id; P=$y; Revenue=$revenue; ES=$segmentSales[0]; EPSegment=$segmentSales[1]; CS=$segmentSales[2]; EBIT=$ebit; Margin=$ebit/$revenue; Growth=$revenue/$prevRevenue-1; Interest=$interest; Tax=$tax; NCI=$nci; NI=$earnings; DA=$da; Capex=$capex; WC=$wc; Engineering=$engineeringSpend; LegacyCash=$legacyCash; NewDebt=$issue; OwnerCF=$flow; PV=$present; Assets=$assets; Liabilities=$liabilities; Debt=$debt; Equity=$equity; Balance=$residual; OpCash=$cash; Core=$core; AdjustedEBIT=$ebit+$sbc+$amort+$license})

        if ($ReconcileCoupons) {
            for ($i=0; $i -lt $oldNotes.Length; $i++) {
                if ($duePeriods[$i] -eq $y) { $refinanced += $oldNotes[$i]; $oldNotes[$i] = [decimal]0 }
            }
            if ($issue -lt 0) {
                $survival = $debt/$oldDebt
                for ($i=0; $i -lt $oldNotes.Length; $i++) { $oldNotes[$i] *= $survival }
                $refinanced *= $survival
            } else { $refinanced += $issue }
            $interest = $refinanced*$refiRate
            $tracked = $refinanced
            for ($i=0; $i -lt $oldNotes.Length; $i++) {
                $interest += $oldNotes[$i]*[decimal]$couponRates[$i]
                $tracked += $oldNotes[$i]
            }
            Check-Equal $tracked $debt 'Debt vintage ledger'
        } else {
            $interest += [decimal]$archivedReprice[$p]*($refiRate-[decimal]$archivedCoupon[$p])
            if ($issue -lt 0) { $interest *= $debt/$oldDebt } else { $interest += $issue*$refiRate }
        }
        $prevRevenue = $revenue
        $prevMarkets = $marketSales
        $prevEbitda = $periodEbitda
    }
    $last = $rows[9]
    $rNew = if ($id -eq 'D') { [decimal]0.12 } else { [decimal]0.15 }
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEbit = $last.EBIT*(1+$g)
    $terminalNopat = $terminalEbit*(1-$taxRate)
    $terminalReinvest = $terminalNopat*$g/$rNew
    $terminalNi = ($terminalEbit-$interest)*(1-$taxRate)-$terminalRevenue*[decimal]0.002
    $terminalBorrow = [decimal]0
    if ($Mode -ne 'NoNew') {
        $headroom = Positive (([decimal]2.50*($terminalEbit+$last.DA*(1+$g))+$last.OpCash*(1+$g))-$debt)
        $terminalBorrow = Smaller (Smaller ($debt*$g) ($rawDebtShare*$terminalReinvest)) $headroom
    }
    $terminalFlow = $terminalNi-$terminalReinvest+$terminalBorrow
    $tv = $terminalFlow/($rate-$g)
    $legacyPv = $legacy*(1-$taxRate)/($discount*(1+$rate))
    $raw = ($pv+$tv/$discount+$surplus-$legacyPv)/$shares
    return [pscustomobject]@{Id=$id; Value=(Positive $raw); Raw=$raw; PricePV=$pv; TerminalReinvest=$terminalReinvest; NOPAT=$terminalNopat; TerminalBorrow=$terminalBorrow; TerminalNI=$terminalNi; TerminalCF=$terminalFlow; TV=$tv; TVPV=$tv/$discount; LegacyPV=$legacyPv; NextInterest=$interest; R=$rNew; Rows=$rows}
}

function Rounded([decimal]$value) { return [Math]::Round($value,2,[MidpointRounding]::AwayFromZero) }
$probabilitySum = [decimal]0
$weighted = [decimal]0
$weightedAfterMix = [decimal]0
$weightedOriginal = [decimal]0
$checks = foreach ($id in $names.Keys) {
    $published = Rebuild $id $baseRate $false $false
    $mixOnly = Rebuild $id $baseRate $true $false
    $restated = Rebuild $id $baseRate $true $true
    Check-Equal (Rounded $published.Value) $expected[$id] "Published outcome $id"
    $probabilitySum += $prob[$id]
    $weightedOriginal += $prob[$id]*(Rounded $published.Value)
    $weightedAfterMix += $prob[$id]*(Rounded $mixOnly.Value)
    $weighted += $prob[$id]*(Rounded $restated.Value)
    if ($Export -and $restated.Rows) { $restated.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "03-refute-$id.csv") }
    [pscustomobject]@{Id=$id; Name=$names[$id]; Prob=$prob[$id]; Prior=(Rounded $published.Value); Mix=(Rounded $mixOnly.Value); Corrected=(Rounded $restated.Value); Raw=$restated.Raw; Down=(Rounded (Rebuild $id ($baseRate-[decimal]0.01) $true $true).Value); Up=(Rounded (Rebuild $id ($baseRate+[decimal]0.01) $true $true).Value); NoNew=(Rounded (Rebuild $id $baseRate $true $true 'NoNew').Value); Frozen=(Rounded (Rebuild $id $baseRate $true $true 'Frozen').Value); TerminalReinvest=$restated.TerminalReinvest; NOPAT=$restated.NOPAT; R=$restated.R; TerminalBorrow=$restated.TerminalBorrow; TerminalNI=$restated.TerminalNI; TerminalCF=$restated.TerminalCF; TV=$restated.TV; TVPV=$restated.TVPV; ExplicitPV=$restated.PricePV; NextInterest=$restated.NextInterest}
}
Check-Equal $probabilitySum 1 'Probability sum'
$weightedBefore = Rounded $weightedOriginal
$weightedMix = Rounded $weightedAfterMix
$weightedAfter = Rounded $weighted
"Sales LTM = $([decimal]$statements.FY25+$statements.YTD26-$statements.YTD25); earnings LTM = $([decimal]$statements.FY25Net+$statements.YTD26Net-$statements.YTD25Net)"
"Shares $shares; debt $principal; book capital $bookCapital; Q4 sales $q4Sales; excess cash $surplus; r $baseRate; FY2027 weight $nextFiscalWeight"
"Weighted from printed cents: before $weightedBefore, mix correction $weightedMix (effect $($weightedMix-$weightedBefore)), coupon correction $weightedAfter (effect $($weightedAfter-$weightedMix))"
$checks | Format-Table Id,Prob,Prior,Mix,Corrected,Down,Up,NoNew,Frozen -AutoSize
if ($Export) {
    $checks | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-checks.csv')
    $resultJsonRows = foreach ($row in $checks) {
        $name = ConvertTo-Json $row.Name -Compress
        '  {"name": ' + $name + ', "probability": ' + $row.Prob.ToString('0.00',[cultureinfo]::InvariantCulture) + ', "fair_value": ' + $row.Corrected.ToString('0.00',[cultureinfo]::InvariantCulture) + '}'
    }
    $json = "[`r`n" + ($resultJsonRows -join ",`r`n") + "`r`n]"
    $parsed = ConvertFrom-Json -InputObject $json
    if ($parsed.Count -ne 5) { throw 'JSON must have five outcome rows.' }
    for ($i=0; $i -lt $parsed.Count; $i++) {
        if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Invalid JSON fields.' }
        if ($parsed[$i].name -cne $checks[$i].Name) { throw 'JSON outcome name mismatch.' }
        Check-Equal ([decimal]$parsed[$i].probability) $checks[$i].Prob 'JSON probability'
        Check-Equal ([decimal]$parsed[$i].fair_value) $checks[$i].Corrected 'JSON fair value'
    }
    $json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-verified-outcomes.json')
}

