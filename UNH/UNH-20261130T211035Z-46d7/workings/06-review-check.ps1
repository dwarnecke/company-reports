$ErrorActionPreference = 'Stop'

# USD billions and billions of shares. Original model P1/P3/P6/P10 drivers,
# and Compare's G overlays, are transcribed separately from its output schedules.
$shares = [decimal]0.901022611
$treasury = [decimal]0.0493
$premium = [decimal]0.0441
$returnOnNewCapital = [decimal]0.105
$fundedDebt = [decimal]74.331
$deferredSeller = [decimal]1.500
$equityAndRedeemable = [decimal]105.545
$excess = [decimal]0
$assetProperty = [decimal]10.950
$quarterWorkingCapital = [decimal]20.543 + [decimal]27.577 - [decimal]39.352 - [decimal]39.560 - [decimal]3.397
$quarterParentCash = [decimal]1.200
$operatingCashMinimum = [decimal]1.200
$operatingGrowth = @{ A=[decimal]0.030; C=[decimal]0.025; D=[decimal]0.0275; G=[decimal]0.030 }
$sbcShare = [decimal]0.00225
$minorityShare = [decimal]0.0017
$taxEarly = [decimal]0.21
$taxMature = [decimal]0.22
$propertyShare = [decimal]0.62
$nineMonthRevenue = [decimal]336.447
$nineMonthCommon = [decimal]15.874
$yearToDate = [decimal[]]@(258.612,70.491,16.001,113.955)
$q4Gross = [decimal[]]@(82.500,22.800,5.700,40.500)
$q4Affiliated = [decimal[]]@(0,0.620,0.635,0.605)
$q4OperatingMargin = [decimal[]]@(0.0055,0.0100,0.1900,0.0460)
$q4Coupon = [decimal]0.051
$q4Capex = [decimal]1.050
$q4Da = [decimal]1.100
$q4Working = [decimal]0.100
$q4Other = [decimal]1.050

# Columns are the gross-volume growth, price growth, direct costs and overhead.
$segmentA = @(
    '-0.8 0.9 1.4 0.5 | 4.7 4.3 3.4 2.8 | 85.35 85.0 84.6 85.1 | 10.75 10.5 10.3 10.2'
    '-4 1.8 2 0.6 | 3.8 3.8 3.3 2.7 | 82 81 80 80.8 | 15 14.5 14.4 14.9'
    '1.4 2.5 2.2 0.8 | 2.2 2.7 2.5 2.3 | 58 57 56.5 57.2 | 22 21.4 21 21.9'
    '0.1 1 1.2 0.8 | 4.3 3.6 3.2 2.6 | 91.6 91.4 91.0 91.45 | 4.3 4.3 4.3 4.45'
)
$segmentC = @(
    '-2 -5.5 -0.2 0.1 | 4.3 2.3 3.3 2.7 | 85.65 87 86.35 86.3 | 10.75 10.65 10.55 10.5'
    '-5 -6 0 0.3 | 3.8 2.1 3.1 2.5 | 82.5 84.2 82.7 82.7 | 15.1 15.3 14.9 14.5'
    '0.8 1.4 1.8 0.7 | 2.2 2.4 2.3 2.1 | 58 57 56.5 57.2 | 22 21.4 21 21.9'
    '-0.6 -2.6 0.8 0.6 | 4.2 3 3 2.5 | 91.6 91.4 91 91.45 | 4.35 4.5 4.45 4.45'
)
$segmentD = @($segmentA[0],$segmentA[1],$segmentA[2],
    '-0.5 -4.5 -0.2 0.5 | 3.9 -2.5 2.3 2.3 | 91.65 92.4 92.0 92.05 | 4.35 5.4 5.1 5.3')
$affiliatesA = '0 0 0 0 | 62 62 62 62 | 63.5 63.5 63.5 63.5 | 60.5 60.5 60.5 60.5'
$affiliatesC = '0 0 0 0 | 61.6 58 58 59 | 63.5 62 62 62 | 60 57 58 59'
$affiliatesD = '0 0 0 0 | 62 62 62 62 | 63.5 63.5 63.5 63.5 | 60.5 63.5 64.5 64.5'
# Rows are working-capital balance, capex, D&A, other investment and opening-debt coupon.
$groupA = '-7.50 -7.40 -7.40 -7 | 0.82 0.85 0.85 0.83 | 0.935 0.920 0.900 0.870 | 0.95 0.95 0.90 0.90 | 5.10 5.15 5.25 5.25'
$groupC = '-7.35 -6.50 -6.10 -6 | 0.83 0.86 0.83 0.80 | 0.940 0.930 0.900 0.850 | 1.10 1.15 0.85 0.79 | 5.15 5.80 5.70 5.60'
$groupD = '-7.50 -7.10 -7 -6.70 | 0.83 0.90 0.87 0.83 | 0.940 0.950 0.910 0.880 | 0.95 1.05 0.90 0.85 | 5.10 5.45 5.45 5.40'

# G-only percentage-point moves for periods 1 to 10.
$gCareVolume = [decimal[]]@(0,0,-5,-2,0,0,0,0,0,0)
$gCareDirect = [decimal[]]@(0,0,0.35,0.35,0.35,0.35,0.30,0.25,0.25,0.25)
$gCareOverhead = [decimal[]]@(0,0,1,0.50,0.40,0.40,0.40,0.40,0.40,0.40)
$gInsurerDirect = [decimal[]]@(0,0,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15)
$gRxVolume = [decimal[]]@(0,0,-2,0,0,0,0,0,0,0)
$gRxDirect = [decimal[]]@(0,0,0.25,0.25,0.15,0.15,0.15,0.15,0.15,0.15)
$gCapex = [decimal[]]@(0,0,0.05,0.04,0,0,0,0,0,0)
$gOther = [decimal[]]@(0,0,0.10,0.05,0,0,0,0,0,0)
$gLoan = [decimal[]]@(0,0,0.25,0.20,0.10,0,0,0,0,0)
$periodsAtKnots = @(1,3,6,10)

$cignaOperating = [decimal[]]@(9.200,6.855,7.430)
$cignaSeptember25 = [decimal]3.093 + [decimal]30.947 + [decimal]42.014
$cignaSeptember26 = [decimal]2.293 + [decimal]28.849 + [decimal]43.722
$oldProbabilities = [decimal[]]@(0.50,0.20,0.20,0.06,0.03,0.01,0.00)
$compareProbabilities = [decimal[]]@(0.40,0.20,0.25,0.06,0.03,0.01,0.05)
$tableValues = [decimal[]]@(352.68,428.67,186.52,299.18,319.87,0.00,330.08)
$knownModelValues = [decimal[]]@('352.67586697652684104092622177','428.66508122667445264481581065',
    '186.52036650173829099105254987','299.18032361854247736950201156','319.86910294487873824384236873','0','330.07942163636035525804573337')
$ids = @('A','B','C','D','E','F','G')
$names = @('Underwriting Repair','Care Delivery Gains','Public Payer Reset','Pharmacy Unbundling',
    'Claims Network Erosion','Capital Distress','Provider Separation')
$reviewJson = @'
[
  {"name": "Underwriting Repair", "probability": 0.40, "fair_value": 352.68},
  {"name": "Care Delivery Gains", "probability": 0.20, "fair_value": 428.67},
  {"name": "Public Payer Reset", "probability": 0.25, "fair_value": 186.52},
  {"name": "Pharmacy Unbundling", "probability": 0.06, "fair_value": 299.18},
  {"name": "Claims Network Erosion", "probability": 0.03, "fair_value": 319.87},
  {"name": "Capital Distress", "probability": 0.01, "fair_value": 0.00},
  {"name": "Provider Separation", "probability": 0.05, "fair_value": 330.08}
]
'@

function Check-Near([decimal]$left,[decimal]$right,[string]$description,[decimal]$tolerance=0.000000001) {
    if ([math]::Abs($left-$right) -gt $tolerance) {
        throw "$description failed: actual $left, expected $right"
    }
}

function Round-Cent([decimal]$value) {
    [math]::Round($value,2,[MidpointRounding]::AwayFromZero)
}

# Start by testing a known discount calculation.
$knownFactor = [decimal]1.10 * [decimal]1.10
Check-Near ([decimal]121 / $knownFactor) 100 'Two-period present value'

function Get-AnnualRates([string]$knots,[int]$period) {
    $interval = 1
    while ($period -gt $periodsAtKnots[$interval]) { $interval++ }
    $prior = $interval-1
    $delta = ([decimal]$period - $periodsAtKnots[$prior]) / ($periodsAtKnots[$interval] - $periodsAtKnots[$prior])
    foreach ($row in ($knots -split '\|')) {
        $column = [decimal[]]($row.Trim() -split '\s+')
        ($column[$prior]+$delta*($column[$interval]-$column[$prior]))/100
    }
}

$discountRate = $treasury+$premium
$capital = $equityAndRedeemable+$fundedDebt+$deferredSeller-$excess
$shareDebt = ($fundedDebt+$deferredSeller)/$capital
Check-Near ($quarterParentCash-$operatingCashMinimum) $excess 'Filed available cash less operating minimum'

$fiscal26Gross = [decimal[]]::new(4)
$q4External = $q4Operating = [decimal]0
for ($segment=0; $segment -lt 4; $segment++) {
    $fiscal26Gross[$segment] = $yearToDate[$segment]+$q4Gross[$segment]
    $q4External += $q4Gross[$segment]*(1-$q4Affiliated[$segment])
    $q4Operating += $q4Gross[$segment]*$q4OperatingMargin[$segment]
}
$q4Common = ($q4Operating-$fundedDebt*$q4Coupon/4)*(1-$taxEarly)-$q4External*$minorityShare
$historicalQ4I = $q4Capex+$q4Working+$q4Other-$q4Da
$valuationWC = $quarterWorkingCapital+$q4Working*2/3
$valuationPpe = $assetProperty+($q4Capex-$propertyShare*$q4Da)*2/3
$otherAtSeptember = $capital-$quarterWorkingCapital-$assetProperty
$valuationOther = $otherAtSeptember+($q4Other-(1-$propertyShare)*$q4Da+$q4Common-$historicalQ4I)*2/3
$valuationEquity = $equityAndRedeemable+$q4Common*2/3
Check-Near ($valuationWC+$valuationPpe+$valuationOther) ($fundedDebt+$deferredSeller+$valuationEquity) 'Opening balance sheet'

function Invoke-Forecast([string]$id,[decimal]$rate,[decimal]$fundingShare,[object[]]$freezeReference) {
    $baseSegment = $segmentA
    $baseAffiliate = $affiliatesA
    $baseGroup = $groupA
    if ($id -eq 'C') {
        $baseSegment=$segmentC
        $baseAffiliate=$affiliatesC
        $baseGroup=$groupC
    }
    if ($id -eq 'D') {
        $baseSegment=$segmentD
        $baseAffiliate=$affiliatesD
        $baseGroup=$groupD
    }
    $growth = $operatingGrowth[$id]
    $previousGross = $fiscal26Gross.Clone()
    $openingWC = $valuationWC
    $property = $valuationPpe
    $otherAssets = $valuationOther
    $equity = $valuationEquity
    $debt = $fundedDebt
    $discount = [decimal]1
    $pvs = [decimal]0
    $rows = @(for ($period=1; $period -le 10; $period++) {
        $index = $period-1
        $revenue = $ebit = $matchedExpense = [decimal]0
        $q4Fraction = [decimal]0
        $fraction = [decimal]1
        $sellerCash = [decimal]0
        if ($period -eq 1) {
            $fraction = [decimal]11 / 12
            $q4Fraction = [decimal]1 / 3
            $sellerCash = $deferredSeller
        }
        $tax = $taxMature
        if ($period -le 2) { $tax = $taxEarly }
        $affiliations = @(Get-AnnualRates $baseAffiliate $period)
        for ($j=0; $j -lt 4; $j++) {
            $volume,$price,$direct,$overhead = Get-AnnualRates $baseSegment[$j] $period
            if ($id -eq 'G') {
                switch ($j) {
                    0 { $direct += $gInsurerDirect[$index]/100 }
                    1 {
                        $volume += $gCareVolume[$index]/100
                        $direct += $gCareDirect[$index]/100
                        $overhead += $gCareOverhead[$index]/100
                    }
                    3 {
                        $volume += $gRxVolume[$index]/100
                        $direct += $gRxDirect[$index]/100
                    }
                }
            }
            $sales = $previousGross[$j]*(1+$volume)*(1+$price)*$fraction
            $octoberQuarterStub = $q4Gross[$j]*$q4Fraction
            $previousGross[$j] = $sales+$octoberQuarterStub
            $revenue += $sales*(1-$affiliations[$j])+$octoberQuarterStub*(1-$q4Affiliated[$j])
            $ebit += $sales*(1-$direct-$overhead)+$octoberQuarterStub*$q4OperatingMargin[$j]
            $matchedExpense += $sales*($direct+$overhead-$affiliations[$j])+
                $octoberQuarterStub*(1-$q4OperatingMargin[$j]-$q4Affiliated[$j])
        }
        Check-Near ($revenue-$matchedExpense) $ebit "$id period $period operating income"
        $wcRatio,$capexRatio,$daRatio,$otherRatio,$loanCoupon = Get-AnnualRates $baseGroup $period
        if ($id -eq 'G') {
            $capexRatio += $gCapex[$index]/100
            $otherRatio += $gOther[$index]/100
            $loanCoupon += $gLoan[$index]/100
        }
        $freeze = $freezeReference.Count -gt 0 -and $period -gt 6
        if ($freeze) {
            $six = $freezeReference[5]
            $ebit = $six.Ebit/$six.Revenue*$revenue
            $wcRatio = $six.WC/$six.Revenue
            $capexRatio = $six.Capex/$six.Revenue
            $daRatio = $six.DA/$six.Revenue
        }
        $nextWC = $revenue*$wcRatio
        $workingMove = $nextWC-$openingWC
        $normalizedRevenue = $revenue-$q4External*$q4Fraction
        $capex = $capexRatio*$normalizedRevenue+$q4Capex*$q4Fraction
        $da = $daRatio*$normalizedRevenue+$q4Da*$q4Fraction
        $otherOutlay = $otherRatio*$normalizedRevenue+$q4Other*$q4Fraction
        $investmentBeforeOther = $capex-$da+$workingMove
        $afterTaxOperating = $ebit*(1-$tax)
        if ($period -gt 6) {
            $fade = [decimal]($period-6)/4
            $requiredTotal = $growth/$returnOnNewCapital*$afterTaxOperating
            $otherOutlay = $otherOutlay*(1-$fade)+($requiredTotal-$investmentBeforeOther)*$fade
        }
        if ($freeze) { $otherOutlay = $freezeReference[$index].Other }
        $investment = $investmentBeforeOther+$otherOutlay
        $funding = $fundingShare*$investment
        $netBorrowing = $funding-$sellerCash
        $interest = $debt*$loanCoupon
        $income = ($ebit-$interest)*(1-$tax)-$revenue*$minorityShare
        $owner = $income+$da-$capex-$workingMove-$otherOutlay+$netBorrowing
        $debt += $funding
        $property += $capex-$propertyShare*$da
        $otherAssets += $otherOutlay-(1-$propertyShare)*$da
        $equity += $income-$owner
        $openingWC = $nextWC
        Check-Near ($nextWC+$property+$otherAssets) ($debt+$equity) "$id period $period balance sheet"
        $discount *= 1+$rate
        $pvs += $owner/$discount
        [pscustomobject]@{
            Revenue=$revenue; Ebit=$ebit; Common=$income; DA=$da; Capex=$capex; WC=$nextWC
            Other=$otherOutlay; Investment=$investment; NetBorrow=$netBorrowing; Cash=$owner
            Coupon=$loanCoupon; Debt=$debt; Equity=$equity; Assets=$nextWC+$property+$otherAssets
            SBC=$revenue*$sbcShare
        }
    })
    $end = $rows[-1]
    $termRevenue = $end.Revenue*(1+$growth)
    $termNopat = $end.Ebit*(1+$growth)*(1-$taxMature)
    $termNI = $termNopat-$end.Debt*$end.Coupon*(1-$taxMature)-$termRevenue*$minorityShare
    $termInvestment = $growth*$termNopat/$returnOnNewCapital
    $termOwner = $termNI-$termInvestment+$fundingShare*$termInvestment
    $terminal = $termOwner/($rate-$growth)
    $terminalPv = $terminal/$discount
    $unfloored = ($pvs+$terminalPv+$excess)/$shares
    [pscustomobject]@{
        ID=$id; Rows=$rows; TermNOPAT=$termNopat; TermInvestment=$termInvestment; TermOwner=$termOwner
        Terminal=$terminal; TerminalPV=$terminalPv; ExplicitPV=$pvs; Unfloored=$unfloored
        Value=[math]::Max([decimal]0,$unfloored)
    }
}

$recomputed = @{}
foreach ($id in @('A','C','D','G')) {
    $index = [array]::IndexOf($ids,$id)
    $entry = Invoke-Forecast $id $discountRate $shareDebt @()
    Check-Near (Round-Cent $entry.Value) $tableValues[$index] "$id printed value"
    Check-Near $entry.Value $knownModelValues[$index] "$id full-precision value"
    $recomputed[$id] = $entry
    [pscustomobject]@{
        ID=$id; P1Sales=$entry.Rows[0].Revenue; P1Owner=$entry.Rows[0].Cash; P2Owner=$entry.Rows[1].Cash
        PV10=$entry.ExplicitPV; Terminal=$entry.Terminal; PVTerminal=$entry.TerminalPV
        P11NOPAT=$entry.TermNOPAT; P11NetInvestment=$entry.TermInvestment; P11FCFE=$entry.TermOwner
        Actual=$entry.Value
        Low=(Invoke-Forecast $id ($discountRate-[decimal]0.01) $shareDebt @()).Value
        High=(Invoke-Forecast $id ($discountRate+[decimal]0.01) $shareDebt @()).Value
        NoNewDebt=(Invoke-Forecast $id $discountRate 0 @()).Value
        Frozen=(Invoke-Forecast $id $discountRate $shareDebt $entry.Rows).Value
    } | ConvertTo-Json
}
foreach ($index in 0..1) {
    Check-Near $recomputed.G.Rows[$index].Cash $recomputed.A.Rows[$index].Cash "G before separation, period $($index+1)"
}

$records = ConvertFrom-Json -InputObject $reviewJson
if ($records.Length -ne $ids.Length -or -not $reviewJson.TrimStart().StartsWith('[')) {
    throw 'Review output must be one bare array with each outcome once.'
}
$compareText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '../05-compare.md')
$compareOutcomeTable = ($compareText -split '## Outcome table')[-1] -split '## Change log' | Select-Object -First 1
foreach ($required in @(
    '\| C1 \| A \| 0\.50 .*? 0\.45 \| \$352\.68 .*? \$352\.68 \|',
    '\| C1 \| G \| .*? 0\.05 \| .*? \$330\.08 \|',
    '\| C2 \| A \| 0\.45 .*? 0\.40 \| \$352\.68 .*? \$352\.68 \|',
    '\| C2 \| C \| 0\.20 .*? 0\.25 \| \$186\.52 .*? \$186\.52 \|')) {
    if ($compareText -notmatch $required) { throw "Compare change log omitted $required" }
}

$displayedRows = [regex]::Matches($compareText,'(?m)^\| (10|[1-9]) \| (\d+\.\d+ \| ){4}[-\u2212]?\d+\.\d+ \| \d+\.\d+ \|')
if ($displayedRows.Count -ne 10) { throw 'Compare must have ten displayed G forecast rows.' }
foreach ($displayedRow in $displayedRows) {
    $parts = $displayedRow.Value.Trim(' |').Split('|').Trim()
    $row = $recomputed.G.Rows[[int]$parts[0]-1]
    $values = @($row.Revenue,$row.Ebit,$row.Common,$row.Investment,$row.NetBorrow,$row.Cash)
    for ($j=0; $j -lt $values.Count; $j++) {
        $printedCell = $parts[$j+1] -replace '\u2212','-'
        Check-Near (Round-Cent $values[$j]) ([decimal]$printedCell) "G schedule row $($parts[0]), column $j" 0
    }
}

$summaryLine = [regex]::Match($compareOutcomeTable,'(?m)^\| \| \*\*Probability-weighted fair value\*\* \| \*\*1\.00\*\* \| \*\*\$([0-9.]+)\*\* \|')
if (-not $summaryLine.Success) { throw 'Compare weighted fair value missing.' }
$compareReported = [decimal]$summaryLine.Groups[1].Value
$printed = $raw = $previousPrinted = $previousRaw = $probabilityTotal = [decimal]0
for ($i=0; $i -lt $ids.Length; $i++) {
    $pattern = '(?m)^\| ' + [regex]::Escape($ids[$i]) + ' \| (.+?) \| ([0-9.]+) \| \$([0-9.]+) \|'
    $previousLine = [regex]::Match($compareOutcomeTable,$pattern)
    if (-not $previousLine.Success -or $previousLine.Groups[1].Value -cne $names[$i]) {
        throw "Missing or misnamed outcome $($ids[$i])"
    }
    Check-Near ([decimal]$previousLine.Groups[2].Value) $compareProbabilities[$i] "$($ids[$i]) Compare probability" 0
    Check-Near ([decimal]$previousLine.Groups[3].Value) $tableValues[$i] "$($ids[$i]) Compare value" 0
    if (($records[$i].PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $records[$i].name -cne $names[$i] -or
        $records[$i].probability -is [string] -or $records[$i].fair_value -is [string]) {
        throw "Malformed JSON record $i"
    }
    $p = [decimal]$records[$i].probability
    if ($p -le 0 -or $p -gt 1 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) -or
        ($p -lt [decimal]0.10 -and $p % [decimal]0.01 -ne 0)) {
        throw "Probability $p violates the step rule."
    }
    Check-Near $p $compareProbabilities[$i] "$($ids[$i]) JSON probability" 0
    Check-Near ([decimal]$records[$i].fair_value) $tableValues[$i] "$($ids[$i]) JSON value" 0
    $probabilityTotal += $p
    $printed += $p*$tableValues[$i]
    $unroundedValue = $knownModelValues[$i]
    if ($recomputed.ContainsKey($ids[$i])) { $unroundedValue = $recomputed[$ids[$i]].Value }
    $raw += $p*$unroundedValue
    $previousPrinted += $oldProbabilities[$i]*$tableValues[$i]
    $previousRaw += $oldProbabilities[$i]*$unroundedValue
}
Check-Near $probabilityTotal 1 'Probability sum' 0.000000001
$move = [decimal]0.05
$c1 = $move*($recomputed.G.Value-$recomputed.A.Value)
$c2 = $move*($recomputed.C.Value-$recomputed.A.Value)
Check-Near (Round-Cent $c1) ([decimal]-1.13) 'C1 signed effect' 0
Check-Near (Round-Cent $c2) ([decimal]-8.31) 'C2 signed effect' 0
Check-Near ($previousRaw+$c1+$c2) $raw 'Applied Compare effects'
Check-Near (Round-Cent $raw) $compareReported 'Compare full-precision weighting' 0
$cignaNopat = ($cignaOperating[0]-$cignaOperating[1]+$cignaOperating[2])*(1-$taxMature)
$cignaReturn = $cignaNopat/(($cignaSeptember25+$cignaSeptember26)/2)
[pscustomobject]@{
    ProbabilitySum=$probabilityTotal; FiledCapital=$capital; BorrowingShare=$shareDebt
    Q4Revenue=$q4External; Q4AdjustedOperating=$q4Operating
    FY2026RevenueBridge=$nineMonthRevenue+$q4External; FY2026CommonBridge=$nineMonthCommon+$q4Common
    CignaPostSaleBookROIC=$cignaReturn; R1Effect=0; R2Effect=0; C1Effect=$c1; C2Effect=$c2; C3Effect=0
    PriorWeightedRaw=$previousRaw; PriorWeightedFromPrinted=$previousPrinted
    CompareUnroundedWeighted=$raw; WeightedFromPrinted=$printed
    FinalFairValue=(Round-Cent $printed); V1Effect=(Round-Cent $printed)-$compareReported
    JSONValidated=$true
} | ConvertTo-Json
$reviewJson
