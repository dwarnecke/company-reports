# Berkshire Hathaway (BRK.B) review-stage independent recomputation.
# Currency inputs and outputs are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Import only the model-stage driver arrays and baseline inputs. The model's
# schedules are suppressed and not used in the review arithmetic below.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function V([string]$Value) { return [decimal]$Value }
function VSum($Values) {
    [decimal]$total = 0
    foreach ($value in $Values) { $total += [decimal]$value }
    return $total
}
function VFactor([decimal]$Rate, [int]$Periods) {
    [decimal]$factor = 1
    for ($i = 1; $i -le $Periods; $i++) { $factor *= (1 + $Rate) }
    return $factor
}
function VArray([string]$Csv) {
    return [decimal[]]($Csv.Split(',') | ForEach-Object { V $_.Trim() })
}

[decimal]$reviewSanity = (V '100') * ((V '1') + (V '0.10'))
if ($reviewSanity -ne (V '110')) { throw "Decimal sanity check failed." }

# Re-entered baseline figures from the filed statements.
$reviewTTMInputs = @(
    [pscustomobject]@{Line='Revenue';FY2025=V '371444';YTD2026=V '301130';YTD2025=V '277212'},
    [pscustomobject]@{Line='Net income attributable';FY2025=V '66968';YTD2026=V '57885';YTD2025=V '47769'},
    [pscustomobject]@{Line='D&A';FY2025=V '13476';YTD2026=V '10693';YTD2025=V '9927'},
    [pscustomobject]@{Line='Capex';FY2025=V '20927';YTD2026=V '16137';YTD2025=V '14725'},
    [pscustomobject]@{Line='Working-capital investment';FY2025=V '-1355';YTD2026=V '3604';YTD2025=V '719'},
    [pscustomobject]@{Line='Net borrowing';FY2025=V '3026';YTD2026=V '-96';YTD2025=V '452'}
)
$reviewTTM = foreach ($line in $reviewTTMInputs) {
    [pscustomobject]@{Line=$line.Line;TTM=([decimal]$line.FY2025+[decimal]$line.YTD2026-[decimal]$line.YTD2025)}
}
$reviewTTMMap = @{}
foreach ($line in $reviewTTM) { $reviewTTMMap[$line.Line] = [decimal]$line.TTM }
[decimal]$reviewOwnerCash = $reviewTTMMap['Net income attributable'] + $reviewTTMMap['D&A'] - $reviewTTMMap['Capex'] - $reviewTTMMap['Working-capital investment'] + $reviewTTMMap['Net borrowing']
[decimal]$reviewNormalizedNI = $reviewTTMMap['Net income attributable'] - (V '34345') + (V '4500') + (V '1555') - (V '849')
[decimal]$reviewNormalizedOwnerCash = $reviewNormalizedNI + $reviewTTMMap['D&A'] - $reviewTTMMap['Capex'] - $reviewTTMMap['Working-capital investment'] + $reviewTTMMap['Net borrowing']

# Refute-stage corrected inputs, independently re-entered.
[decimal]$reviewTreasury = V '0.0486'
[decimal]$reviewERP = V '0.0441'
[decimal]$reviewRate = $reviewTreasury + $reviewERP
[decimal]$reviewDebt = V '130783'
[decimal]$reviewInvestedCapital = (V '761368') + $reviewDebt - (V '206935')
[decimal]$reviewLeverage = $reviewDebt / $reviewInvestedCapital
[decimal]$reviewAssetRatio = ((V '30880') + (V '19063')) / $q3OperatingRevenueRunRate
[decimal]$reviewOpeningInterestRate = ((V '1359') * (V '4')) / $reviewDebt
[decimal]$reviewBHFCAddback = ((V '14479')*(V '0.036')) + ((V '2289')*(V '0.025')) + ((V '1413')*(V '0.018'))
[decimal[]]$reviewInterestRates = @(
    $reviewOpeningInterestRate,(V '0.0420'),(V '0.0430'),(V '0.0440'),(V '0.0450'),
    (V '0.0460'),(V '0.0470'),(V '0.0480'),(V '0.0480'),(V '0.0480')
)

function Get-ReviewGrowth($Outcome, [string]$Segment, [int]$Index, [bool]$ApplyGrowthCap) {
    [decimal]$growth = [decimal]$Outcome.G[$Index]
    [decimal]$fade = (V '1') - ((V '0.08') * [decimal]$Index)
    if ($fade -lt (V '0.20')) { $fade = V '0.20' }
    [decimal]$spread = switch ($Segment) {
        'Insurance'     { V '0.004' }
        'BNSF'          { V '0.000' }
        'BHE'           { V '0.006' }
        'Manufacturing' { V '0.006' }
        'Service'       { V '0.004' }
        'McLane'        { V '-0.012' }
        'Pilot'         { V '-0.018' }
        default         { V '0.000' }
    }
    $growth += $spread * $fade
    if ($Outcome.ID -eq 'O1' -and $Segment -eq 'Insurance') {
        $growth = (VArray '-0.10,-0.08,-0.06,-0.03,-0.01,0,0.005,0.01,0.015,0.02')[$Index]
    }
    if ($Outcome.ID -eq 'O2' -and $Segment -eq 'BHE') {
        $growth = (VArray '-0.10,-0.08,-0.05,-0.03,0,0.01,0.015,0.02,0.025,0.025')[$Index]
    }
    if (($Outcome.ID -in @('O3','O4')) -and ($Segment -in @('Manufacturing','Service'))) {
        [decimal[]]$boost = if ($Segment -eq 'Manufacturing') { VArray '0.04,0.04,0.035,0.03,0.02,0.01,0,0,0,0' } else { VArray '0.03,0.03,0.025,0.02,0.015,0.005,0,0,0,0' }
        $growth += $boost[$Index]
    }
    if ($Outcome.ID -eq 'O6') {
        if ($Segment -eq 'Insurance') { $growth += (V '0.01') * $fade }
        if ($Segment -eq 'BNSF') { $growth += (V '0.008') * $fade }
    }
    if ($ApplyGrowthCap -and $Index -ge 5 -and $Outcome.ID -ne 'O0' -and $Segment -in @('Manufacturing','Service','McLane','Pilot','Corporate')) {
        if ($growth -gt [decimal]$Outcome.TerminalG) { $growth = [decimal]$Outcome.TerminalG }
    }
    return $growth
}

function Get-ReviewMarginCeiling([string]$ID) {
    switch ($ID) {
        'O4' { V '0.14500' }
        'O5' { V '0.14300' }
        'O6' { V '0.15175' }
        'O8' { V '0.14500' }
        default { V '1.00000' }
    }
}

function Invoke-ReviewDCF($Outcome, [decimal]$DiscountRate, [bool]$CorrectFinancing, [bool]$CorrectMargins, [bool]$CorrectGrowth) {
    [decimal]$scenarioDebt = if ($CorrectFinancing) { $reviewDebt } else { $financialDebt }
    [decimal]$scenarioIC = if ($CorrectFinancing) { $reviewInvestedCapital } else { $investedCapital }
    [decimal]$scenarioL = if ($CorrectFinancing) { $reviewLeverage } else { $L }
    [decimal]$assetRatio = if ($CorrectFinancing) { $reviewAssetRatio } else { $assetReinvestmentPerRevenueGrowth }
    [decimal[]]$ratePath = if ($CorrectFinancing) { $reviewInterestRates } else { $interestRates }
    [decimal]$interestAddback = if ($CorrectFinancing) { $reviewBHFCAddback } else { V '0' }

    $segmentRevenue = [ordered]@{}
    foreach ($segment in $segments) { $segmentRevenue[$segment] = [decimal]$q3Operating[$segment] }
    [decimal]$previousRevenue = $q3OperatingRevenueRunRate
    [decimal]$openingDebt = $scenarioDebt
    [decimal]$openingIC = $scenarioIC
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        [int]$index = $period - 1
        $nextSegments = [ordered]@{}
        foreach ($segment in $segments) {
            [decimal]$growth = Get-ReviewGrowth $Outcome $segment $index $CorrectGrowth
            if ($period -eq 1) {
                $nextSegments[$segment] = ([decimal]$segmentRevenue[$segment]*(V '53')/(V '365')) + ([decimal]$segmentRevenue[$segment]*(1+$growth)*(V '312')/(V '365'))
            } else {
                $nextSegments[$segment] = [decimal]$segmentRevenue[$segment]*(1+$growth)
            }
        }
        $segmentRevenue = $nextSegments
        [decimal]$revenue = VSum $segmentRevenue.Values
        [decimal]$ebit = $revenue*[decimal]$Outcome.Margin[$index] + $interestAddback
        if ($CorrectMargins) {
            [decimal]$ceiling = Get-ReviewMarginCeiling $Outcome.ID
            if (($ebit/$revenue) -gt $ceiling) { $ebit = $revenue*$ceiling }
        }
        [decimal]$margin = $ebit/$revenue
        [decimal]$interest = $openingDebt*[decimal]$ratePath[$index]
        [decimal]$pretax = $ebit-$interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax*[decimal]$Outcome.Tax[$index] } else { V '0' }
        [decimal]$netIncome = $pretax-$tax
        [decimal]$da = $revenue*[decimal]$Outcome.DA[$index]
        [decimal]$capex = $revenue*[decimal]$Outcome.Capex[$index]
        [decimal]$revenueGrowth = $revenue-$previousRevenue
        [decimal]$wc = $revenueGrowth*$workingCapitalPerRevenueGrowth
        [decimal]$other = ($revenueGrowth*$assetRatio)+[decimal]$Outcome.AcqSpend[$index]
        [decimal]$netInvestment = $capex-$da+$wc+$other
        [decimal]$netBorrowing = $scenarioL*$netInvestment
        [decimal]$ownerCash = $netIncome+$da-$capex-$wc-$other+$netBorrowing
        [decimal]$discountFactor = VFactor $DiscountRate $period
        [decimal]$pv = $ownerCash/$discountFactor
        $pvExplicit += $pv
        [decimal]$closingIC = $openingIC+$netInvestment
        [decimal]$closingDebt = $openingDebt+$netBorrowing
        [decimal]$operatingEquity = $closingIC-$closingDebt
        [decimal]$balanceError = $closingIC-$closingDebt-$operatingEquity
        if ($balanceError -ne 0) { throw "$($Outcome.ID) P$period balance error $balanceError" }
        $rows += [pscustomobject]@{Period="P$period";End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd');Revenue=$revenue;Margin=$margin;NetIncome=$netIncome;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;DiscountFactor=$discountFactor;PV=$pv;IC=$closingIC;Debt=$closingDebt;BalanceError=$balanceError}
        $previousRevenue = $revenue
        $openingDebt = $closingDebt
        $openingIC = $closingIC
    }

    $last = $rows[-1]
    [decimal]$g = [decimal]$Outcome.TerminalG
    [decimal]$terminalRevenue = [decimal]$last.Revenue*(1+$g)
    [decimal]$terminalEBIT = $terminalRevenue*[decimal]$Outcome.Margin[9]+$interestAddback
    if ($CorrectMargins) {
        [decimal]$ceiling = Get-ReviewMarginCeiling $Outcome.ID
        if (($terminalEBIT/$terminalRevenue) -gt $ceiling) { $terminalEBIT=$terminalRevenue*$ceiling }
    }
    [decimal]$terminalInterest = [decimal]$last.Debt*[decimal]$ratePath[9]
    [decimal]$terminalPretax = $terminalEBIT-$terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax*[decimal]$Outcome.Tax[9] } else { V '0' }
    [decimal]$terminalNI = $terminalPretax-$terminalTax
    [decimal]$terminalDA = $terminalRevenue*[decimal]$Outcome.DA[9]
    [decimal]$terminalCapex = $terminalRevenue*[decimal]$Outcome.Capex[9]
    [decimal]$terminalWC = ($terminalRevenue-[decimal]$last.Revenue)*$workingCapitalPerRevenueGrowth
    [decimal]$terminalOther = ($terminalRevenue-[decimal]$last.Revenue)*$assetRatio
    [decimal]$terminalNetInvestment = $terminalCapex-$terminalDA+$terminalWC+$terminalOther
    [decimal]$terminalBorrowing = $scenarioL*$terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrowing
    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    [decimal]$unflooredEquity = 0
    [decimal]$equityValue = 0
    if ($Outcome.ID -ne 'O0') {
        $terminalValue = $terminalOwnerCash/($DiscountRate-$g)
        $pvTerminal = $terminalValue/(VFactor $DiscountRate 10)
        $unflooredEquity = $pvExplicit+$pvTerminal+$excessAssets
        $equityValue = if ($unflooredEquity -gt 0) { $unflooredEquity } else { V '0' }
    }
    return [pscustomobject]@{Rows=$rows;PVExplicit=$pvExplicit;TerminalRevenue=$terminalRevenue;TerminalOwnerCash=$terminalOwnerCash;TerminalValue=$terminalValue;PVTerminal=$pvTerminal;UnflooredEquity=$unflooredEquity;EquityValue=$equityValue;PerShare=($equityValue/$shares)}
}

function Invoke-ReviewSet([decimal]$Rate,[bool]$Financing,[bool]$Margins,[bool]$Growth) {
    $items = @()
    [decimal]$weighted = 0
    foreach ($outcome in $outcomes) {
        $result = Invoke-ReviewDCF $outcome $Rate $Financing $Margins $Growth
        $items += [pscustomobject]@{ID=$outcome.ID;Name=$outcome.Name;Probability=[decimal]$outcome.Probability;Result=$result;PerShare=[decimal]$result.PerShare}
        $weighted += [decimal]$outcome.Probability*[decimal]$result.PerShare
    }
    return [pscustomobject]@{Items=$items;Weighted=$weighted}
}

$reviewOriginal = Invoke-ReviewSet $r $false $false $false
$reviewR1 = Invoke-ReviewSet $reviewRate $false $false $false
$reviewR2 = Invoke-ReviewSet $reviewRate $true $false $false
$reviewR3 = Invoke-ReviewSet $reviewRate $true $true $false
$reviewFinal = Invoke-ReviewSet $reviewRate $true $true $true

$expectedFinal = @{
    O0=V '0';O1=V '241.15127763';O2=V '286.85313071';O3=V '276.20826318';O4=V '395.03752063';
    O5=V '376.90321250';O6=V '418.89094668';O7=V '349.91064683';O8=V '387.80569944'
}
[decimal]$maxFinalDifference = 0
foreach ($item in $reviewFinal.Items) {
    [decimal]$difference = [decimal]$item.PerShare-[decimal]$expectedFinal[$item.ID]
    if ($difference -lt 0) { $difference=-$difference }
    if ($difference -gt $maxFinalDifference) { $maxFinalDifference=$difference }
}
if ($maxFinalDifference -gt (V '0.000001')) { throw "Final values fail prior-stage comparison: $maxFinalDifference" }

[decimal]$probabilitySum = VSum $outcomes.Probability
if (($probabilitySum-(V '1')) -gt (V '0.000000001') -or (($probabilitySum-(V '1')) -lt (V '-0.000000001'))) { throw "Probability sum fails: $probabilitySum" }
if (($outcomes.ID | Select-Object -Unique).Count -ne $outcomes.Count) { throw "Duplicate outcome ID." }
if (@($outcomes.Name | Where-Object { [string]::IsNullOrWhiteSpace($_) }).Count -ne 0) { throw "Blank outcome name." }

# Exhaustively check the priority partition over all 2^8 possible truth patterns.
$partitionCounts = @{}
foreach ($outcome in $outcomes) { $partitionCounts[$outcome.ID]=0 }
for ($mask=0; $mask -lt 256; $mask++) {
    [string]$assigned='O8'
    for ($bit=0; $bit -lt 8; $bit++) {
        if (($mask -band (1 -shl $bit)) -ne 0) { $assigned="O$bit"; break }
    }
    if (-not $partitionCounts.ContainsKey($assigned)) { throw "Partition assigned unknown outcome $assigned" }
    $partitionCounts[$assigned]++
}
if ((VSum $partitionCounts.Values) -ne (V '256')) { throw "Partition coverage failed." }

# Exact JSON text used for final-output validation. Fair values are numeric and
# intentionally written to two decimal places.
$finalJson = @'
[
  {"id":"O0","name":"Group fracture","description":"A compound insurance, market, utility, or liquidity shock impairs Berkshire common claims and forces formal intervention.","probability":0.005,"fair_value":0.00},
  {"id":"O1","name":"Insurance contraction","description":"Repeated inadequate pricing, reserve losses, capital restrictions, or contract losses cause structural insurance withdrawal and shrinking float.","probability":0.065,"fair_value":241.15},
  {"id":"O2","name":"Utility retrenchment","description":"Wildfire, regulatory, legal, or credit pressure causes another core utility disposal, ring-fencing, restructuring, or sustained investment retreat.","probability":0.075,"fair_value":286.85},
  {"id":"O3","name":"Acquisition overreach","description":"Transformative controlled acquisitions consume liquidity but produce persistent negative owner cash or major impairments and disposition losses.","probability":0.060,"fair_value":276.21},
  {"id":"O4","name":"Acquisition expansion","description":"Cash-funded transformative acquisitions materially expand Berkshire's operating mix and generate a meaningful positive share of owner cash.","probability":0.110,"fair_value":395.04},
  {"id":"O5","name":"Share retirement","description":"Repurchases become the principal transformative capital outlet and materially retire Class B-equivalent shares.","probability":0.110,"fair_value":376.90},
  {"id":"O6","name":"Operating modernization","description":"Measured process and technology improvements restore profitable GEICO growth and materially narrow BNSF's efficiency gap.","probability":0.120,"fair_value":418.89},
  {"id":"O7","name":"Liquidity reserve","description":"A scarcity of acceptable investments leaves most excess liquidity in Treasury bills through both the P5 and P10 tests.","probability":0.180,"fair_value":349.91},
  {"id":"O8","name":"Decentralized continuity","description":"Existing moats and decentralized operations continue without any higher-priority fracture, contraction, retrenchment, transformative deployment, or verified modernization condition.","probability":0.275,"fair_value":387.81}
]
'@
$parsedJson = $finalJson | ConvertFrom-Json
if ($parsedJson.Count -ne $outcomes.Count) { throw "JSON outcome count mismatch." }
if (($parsedJson.id | Select-Object -Unique).Count -ne $parsedJson.Count) { throw "JSON IDs are not unique." }
[decimal]$jsonProbabilitySum=0
[decimal]$jsonWeighted=0
foreach ($entry in $parsedJson) {
    if ($entry.probability -isnot [ValueType] -or $entry.fair_value -isnot [ValueType]) { throw "JSON numeric type check failed for $($entry.id)." }
    $tableOutcome=$outcomes | Where-Object ID -eq $entry.id
    if ($null -eq $tableOutcome -or $tableOutcome.Name -ne $entry.name) { throw "JSON identity mismatch for $($entry.id)." }
    [decimal]$roundedExpected=[decimal]::Round([decimal](($reviewFinal.Items | Where-Object ID -eq $entry.id).PerShare),2,[MidpointRounding]::AwayFromZero)
    if ([decimal]$entry.fair_value -ne $roundedExpected -or [decimal]$entry.probability -ne [decimal]$tableOutcome.Probability) { throw "JSON value mismatch for $($entry.id)." }
    $jsonProbabilitySum += [decimal]$entry.probability
    $jsonWeighted += [decimal]$entry.probability*[decimal]$entry.fair_value
}
if ($jsonProbabilitySum -ne (V '1')) { throw "JSON probability sum mismatch." }
[decimal]$roundedUnroundedWeighted=[decimal]::Round([decimal]$reviewFinal.Weighted,2,[MidpointRounding]::AwayFromZero)
[decimal]$roundedJsonWeighted=[decimal]::Round($jsonWeighted,2,[MidpointRounding]::AwayFromZero)
if ($roundedUnroundedWeighted -ne $roundedJsonWeighted) { throw "JSON weighted value does not match final model to the cent." }

Write-Output ("Sanity={0:N2}; TTM owner cash={1:N0}; normalized NI={2:N0}; normalized owner cash={3:N0}" -f $reviewSanity,$reviewOwnerCash,$reviewNormalizedNI,$reviewNormalizedOwnerCash)
Write-Output ("Rate={0:P4}; debt={1:N0}; IC={2:N0}; L={3:P6}; probability sum={4:N12}" -f $reviewRate,$reviewDebt,$reviewInvestedCapital,$reviewLeverage,$probabilitySum)
Write-Output "`nSequential review effects"
$reviewEffects = foreach ($outcome in $outcomes) {
    [decimal]$v0=($reviewOriginal.Items|Where-Object ID -eq $outcome.ID).PerShare
    [decimal]$v1=($reviewR1.Items|Where-Object ID -eq $outcome.ID).PerShare
    [decimal]$v2=($reviewR2.Items|Where-Object ID -eq $outcome.ID).PerShare
    [decimal]$v3=($reviewR3.Items|Where-Object ID -eq $outcome.ID).PerShare
    [decimal]$v4=($reviewFinal.Items|Where-Object ID -eq $outcome.ID).PerShare
    [pscustomobject]@{ID=$outcome.ID;R1=($v1-$v0);R2=($v2-$v1);R3=($v3-$v2);R4=($v4-$v3);Final=$v4}
}
$reviewEffects | Format-Table -AutoSize
Write-Output ("Weighted effects: R1={0:N8}; R2={1:N8}; R3={2:N8}; R4={3:N8}; final={4:N8}" -f ($reviewR1.Weighted-$reviewOriginal.Weighted),($reviewR2.Weighted-$reviewR1.Weighted),($reviewR3.Weighted-$reviewR2.Weighted),($reviewFinal.Weighted-$reviewR3.Weighted),$reviewFinal.Weighted)
Write-Output ("Maximum prior-value difference={0}; rounded final={1:N2}; rounded JSON-weighted={2:N2}; partition patterns={3}" -f $maxFinalDifference,$roundedUnroundedWeighted,$roundedJsonWeighted,(VSum $partitionCounts.Values))

Write-Output "`nChanged outcome schedules (O1-O8)"
foreach ($item in ($reviewFinal.Items | Where-Object ID -ne 'O0')) {
    Write-Output "`n$($item.ID) $($item.Name)"
    $item.Result.Rows | Select-Object Period,End,Revenue,NetIncome,DA,Capex,WC,Other,NetBorrowing,OwnerCash,DiscountFactor,PV,IC,Debt | Format-Table -AutoSize
    Write-Output ("Terminal revenue={0:N6}; terminal owner cash={1:N6}; terminal value={2:N6}; PV explicit={3:N6}; PV terminal={4:N6}; equity={5:N6}; per share={6:N10}" -f $item.Result.TerminalRevenue,$item.Result.TerminalOwnerCash,$item.Result.TerminalValue,$item.Result.PVExplicit,$item.Result.PVTerminal,$item.Result.EquityValue,$item.PerShare)
}
Write-Output "`nValidated JSON"
Write-Output $finalJson
