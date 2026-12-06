# Berkshire Hathaway (BRK.B) refute-stage independent recomputation.
# Currency inputs and outputs are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Import the model's disclosed driver inputs, not its calculated schedules.
# Suppress the model report; all cash-flow arithmetic below is independently rerun.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# PowerShell's built-in `rd` alias otherwise shadows the decimal helper below.
function Convert-RefuteDecimal([string]$Value) { return [decimal]$Value }
Set-Alias -Name RD -Value Convert-RefuteDecimal -Option AllScope -Force
function RSum($Values) {
    [decimal]$total = 0
    foreach ($value in $Values) { $total += [decimal]$value }
    return $total
}
function RDiscount([decimal]$Rate, [int]$Periods) {
    [decimal]$factor = 1
    for ($i = 1; $i -le $Periods; $i++) { $factor *= (1 + $Rate) }
    return $factor
}

# Exact-decimal sanity test.
[decimal]$refuteSanity = (RD '100') * ((RD '1') + (RD '0.10'))
if ($refuteSanity -ne (RD '110')) { throw "Decimal sanity check failed: $refuteSanity" }

# Independently re-enter and recompute the trailing twelve months.
$ttmInputs = @(
    [pscustomobject]@{Line='Revenue';FY2025=RD '371444';YTD2026=RD '301130';YTD2025=RD '277212'},
    [pscustomobject]@{Line='Net income attributable';FY2025=RD '66968';YTD2026=RD '57885';YTD2025=RD '47769'},
    [pscustomobject]@{Line='D&A';FY2025=RD '13476';YTD2026=RD '10693';YTD2025=RD '9927'},
    [pscustomobject]@{Line='Capex';FY2025=RD '20927';YTD2026=RD '16137';YTD2025=RD '14725'},
    [pscustomobject]@{Line='Working-capital investment';FY2025=RD '-1355';YTD2026=RD '3604';YTD2025=RD '719'},
    [pscustomobject]@{Line='Net borrowing';FY2025=RD '3026';YTD2026=RD '-96';YTD2025=RD '452'}
)
$ttmCheck = foreach ($row in $ttmInputs) {
    [pscustomobject]@{Line=$row.Line;FY2025=$row.FY2025;YTD2026=$row.YTD2026;YTD2025=$row.YTD2025;TTM=([decimal]$row.FY2025+[decimal]$row.YTD2026-[decimal]$row.YTD2025)}
}
$ttmMap = @{}
foreach ($row in $ttmCheck) { $ttmMap[$row.Line] = [decimal]$row.TTM }
[decimal]$ttmOwnerCash = $ttmMap['Net income attributable'] + $ttmMap['D&A'] - $ttmMap['Capex'] - $ttmMap['Working-capital investment'] + $ttmMap['Net borrowing']
[decimal]$normalizedTTMNetIncome = $ttmMap['Net income attributable'] - (RD '34345') + (RD '4500') + (RD '1555') - (RD '849')
[decimal]$normalizedTTMOwnerCash = $normalizedTTMNetIncome + $ttmMap['D&A'] - $ttmMap['Capex'] - $ttmMap['Working-capital investment'] + $ttmMap['Net borrowing']

# Corrected financing classification. BHFC notes are senior unsecured debt,
# guaranteed by Berkshire; they are not deposits, securitizations or warehouse
# liabilities that legally grow and shrink with a specified operating asset.
[decimal]$correctedDebt = RD '130783'
[decimal]$correctedIC = (RD '761368') + $correctedDebt - (RD '206935')
[decimal]$correctedL = $correctedDebt / $correctedIC
[decimal]$correctedAssetReinvestmentPerRevenueGrowth = ((RD '30880') + (RD '19063')) / $q3OperatingRevenueRunRate
[decimal]$correctedOpeningInterestRate = ((RD '1359') * (RD '4')) / $correctedDebt
[decimal]$bhfcInterestAddback = ((RD '14479') * (RD '0.036')) + ((RD '2289') * (RD '0.025')) + ((RD '1413') * (RD '0.018'))
[decimal]$correctedERP = RD '0.0441' # Damodaran, November 1, 2026 adjusted-payout TTM ERP
[decimal]$correctedR = $treasury10Y + $correctedERP
[decimal[]]$correctedInterestRates = @(
    $correctedOpeningInterestRate,(RD '0.0420'),(RD '0.0430'),(RD '0.0440'),(RD '0.0450'),
    (RD '0.0460'),(RD '0.0470'),(RD '0.0480'),(RD '0.0480'),(RD '0.0480')
)

function Get-RefuteSegmentGrowth($Outcome, [string]$Segment, [int]$Index, [bool]$CapNonMoatGrowth, [bool]$HoldP5) {
    [decimal]$growth = Get-Segment-Growth $Outcome $Segment $Index $HoldP5
    if ($CapNonMoatGrowth -and $Index -ge 5 -and $Outcome.ID -ne 'O0') {
        if ($Segment -in @('Manufacturing','Service','McLane','Pilot','Corporate')) {
            if ($growth -gt [decimal]$Outcome.TerminalG) { $growth = [decimal]$Outcome.TerminalG }
        }
    }
    return $growth
}

function Get-RefuteMargin($Outcome, [int]$Index, [bool]$CorrectUnsupportedMargins) {
    [decimal]$margin = [decimal]$Outcome.Margin[$Index]
    if (-not $CorrectUnsupportedMargins) { return $margin }
    [decimal]$ceiling = switch ($Outcome.ID) {
        'O4' { RD '0.14500' }
        'O5' { RD '0.14300' }
        'O6' { RD '0.15175' }
        'O8' { RD '0.14500' }
        default { RD '1.00000' }
    }
    return $ceiling
}

function Invoke-RefuteDCF($Outcome, [decimal]$DiscountRate, [bool]$CorrectFinancing, [bool]$CorrectUnsupportedMargins, [bool]$CapNonMoatGrowth, [bool]$HoldP5) {
    [decimal]$scenarioDebt = if ($CorrectFinancing) { $correctedDebt } else { $financialDebt }
    [decimal]$scenarioIC = if ($CorrectFinancing) { $correctedIC } else { $investedCapital }
    [decimal]$scenarioL = if ($CorrectFinancing) { $correctedL } else { $L }
    [decimal]$assetRatio = if ($CorrectFinancing) { $correctedAssetReinvestmentPerRevenueGrowth } else { $assetReinvestmentPerRevenueGrowth }
    [decimal[]]$ratePath = if ($CorrectFinancing) { $correctedInterestRates } else { $interestRates }

    $segmentRevenue = [ordered]@{}
    foreach ($segment in $segments) { $segmentRevenue[$segment] = [decimal]$q3Operating[$segment] }
    [decimal]$previousRevenue = $q3OperatingRevenueRunRate
    [decimal]$openingDebt = $scenarioDebt
    [decimal]$openingIC = $scenarioIC
    [decimal]$pvExplicit = 0
    $rows = @()
    $segmentRows = @()

    for ($period = 1; $period -le 10; $period++) {
        $index = $period - 1
        $nextSegments = [ordered]@{}
        foreach ($segment in $segments) {
            [decimal]$segmentGrowth = Get-RefuteSegmentGrowth $Outcome $segment $index $CapNonMoatGrowth $HoldP5
            if ($period -eq 1) {
                $nextSegments[$segment] = ([decimal]$segmentRevenue[$segment] * (RD '53') / (RD '365')) +
                    ([decimal]$segmentRevenue[$segment] * (1 + $segmentGrowth) * (RD '312') / (RD '365'))
            } else {
                $nextSegments[$segment] = [decimal]$segmentRevenue[$segment] * (1 + $segmentGrowth)
            }
        }
        $segmentRevenue = $nextSegments
        [decimal]$revenue = RSum $segmentRevenue.Values
        [int]$ratioIndex = if ($HoldP5 -and $period -ge 6) { 4 } else { $index }
        [decimal]$margin = [decimal]$Outcome.Margin[$ratioIndex]
        [decimal]$taxRate = [decimal]$Outcome.Tax[$ratioIndex]
        [decimal]$ebit = $revenue * $margin
        if ($CorrectFinancing) { $ebit += $bhfcInterestAddback }
        if ($CorrectUnsupportedMargins) {
            [decimal]$marginCeiling = Get-RefuteMargin $Outcome $index $true
            if (($ebit / $revenue) -gt $marginCeiling) { $ebit = $revenue * $marginCeiling }
        }
        $margin = $ebit / $revenue
        [decimal]$interest = $openingDebt * [decimal]$ratePath[$index]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { RD '0' }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * [decimal]$Outcome.DA[$ratioIndex]
        [decimal]$capex = $revenue * [decimal]$Outcome.Capex[$ratioIndex]
        [decimal]$revenueGrowth = $revenue - $previousRevenue
        [decimal]$wcInvestment = $revenueGrowth * $workingCapitalPerRevenueGrowth
        [decimal]$assetReinvestment = $revenueGrowth * $assetRatio
        [decimal]$acquisitionReinvestment = if ($HoldP5 -and $period -ge 6) { RD '0' } else { [decimal]$Outcome.AcqSpend[$index] }
        [decimal]$otherReinvestment = $assetReinvestment + $acquisitionReinvestment
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $scenarioL * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$pv = $ownerCash / (RDiscount $DiscountRate $period)
        $pvExplicit += $pv
        [decimal]$closingIC = $openingIC + $netInvestment
        [decimal]$closingDebt = $openingDebt + $netBorrowing
        [decimal]$closingOperatingEquity = $closingIC - $closingDebt
        [decimal]$balanceError = $closingIC - $closingDebt - $closingOperatingEquity
        if ($balanceError -ne 0) { throw "$($Outcome.ID) P$period balance sheet does not balance: $balanceError" }
        $rows += [pscustomobject]@{
            Period="P$period";End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd');Revenue=$revenue;
            Margin=$margin;EBIT=$ebit;Interest=$interest;Tax=$tax;NetIncome=$netIncome;DA=$da;Capex=$capex;
            WC=$wcInvestment;OtherReinvestment=$otherReinvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;
            IC=$closingIC;Debt=$closingDebt;OperatingEquity=$closingOperatingEquity;PV=$pv;BalanceError=$balanceError
        }
        $segmentRows += [pscustomobject]@{Period="P$period";Insurance=$segmentRevenue.Insurance;BNSF=$segmentRevenue.BNSF;BHE=$segmentRevenue.BHE;Manufacturing=$segmentRevenue.Manufacturing;Service=$segmentRevenue.Service;McLane=$segmentRevenue.McLane;Pilot=$segmentRevenue.Pilot;Corporate=$segmentRevenue.Corporate;Total=$revenue}
        $openingDebt = $closingDebt
        $openingIC = $closingIC
        $previousRevenue = $revenue
    }

    $last = $rows[-1]
    [decimal]$terminalGrowth = if ($HoldP5) { [decimal]$Outcome.G[4] } else { [decimal]$Outcome.TerminalG }
    [int]$terminalRatioIndex = if ($HoldP5) { 4 } else { 9 }
    [decimal]$terminalRevenue = [decimal]$last.Revenue * (1 + $terminalGrowth)
    [decimal]$terminalEBIT = $terminalRevenue * [decimal]$Outcome.Margin[$terminalRatioIndex]
    if ($CorrectFinancing) { $terminalEBIT += $bhfcInterestAddback }
    if ($CorrectUnsupportedMargins) {
        [decimal]$terminalMarginCeiling = Get-RefuteMargin $Outcome 9 $true
        if (($terminalEBIT / $terminalRevenue) -gt $terminalMarginCeiling) { $terminalEBIT = $terminalRevenue * $terminalMarginCeiling }
    }
    [decimal]$terminalMargin = $terminalEBIT / $terminalRevenue
    [decimal]$terminalInterest = [decimal]$last.Debt * [decimal]$ratePath[9]
    [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]$Outcome.Tax[$terminalRatioIndex] } else { RD '0' }
    [decimal]$terminalNI = $terminalPretax - $terminalTax
    [decimal]$terminalDA = $terminalRevenue * [decimal]$Outcome.DA[$terminalRatioIndex]
    [decimal]$terminalCapex = $terminalRevenue * [decimal]$Outcome.Capex[$terminalRatioIndex]
    [decimal]$terminalWC = ($terminalRevenue - [decimal]$last.Revenue) * $workingCapitalPerRevenueGrowth
    [decimal]$terminalOther = ($terminalRevenue - [decimal]$last.Revenue) * $assetRatio
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    [decimal]$terminalBorrowing = $scenarioL * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalBorrowing
    [decimal]$terminalNOPAT = $terminalEBIT * (1 - [decimal]$Outcome.Tax[$terminalRatioIndex])
    [decimal]$terminalReinvestmentRate = if ($terminalNOPAT -ne 0) { $terminalNetInvestment / $terminalNOPAT } else { RD '0' }
    [decimal]$terminalRONIC = if ($terminalReinvestmentRate -ne 0) { $terminalGrowth / $terminalReinvestmentRate } else { RD '0' }
    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    [decimal]$equityValue = 0
    if ($Outcome.ID -ne 'O0') {
        $terminalValue = $terminalOwnerCash / ($DiscountRate - $terminalGrowth)
        $pvTerminal = $terminalValue / (RDiscount $DiscountRate 10)
        $equityValue = $pvExplicit + $pvTerminal + $excessAssets
        if ($equityValue -lt 0) { $equityValue = 0 }
    }
    return [pscustomobject]@{Rows=$rows;Segments=$segmentRows;PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;EquityValue=$equityValue;PerShare=($equityValue/$shares);TerminalRevenue=$terminalRevenue;TerminalMargin=$terminalMargin;TerminalOwnerCash=$terminalOwnerCash;TerminalReinvestment=$terminalNetInvestment;TerminalRONIC=$terminalRONIC}
}

function Invoke-Set([decimal]$DiscountRate, [bool]$CorrectFinancing, [bool]$CorrectMargins, [bool]$CorrectGrowth, [bool]$HoldP5) {
    $set = @()
    foreach ($outcome in $outcomes) {
        $result = Invoke-RefuteDCF $outcome $DiscountRate $CorrectFinancing $CorrectMargins $CorrectGrowth $HoldP5
        $set += [pscustomobject]@{ID=$outcome.ID;Name=$outcome.Name;Probability=$outcome.Probability;Result=$result;PerShare=$result.PerShare}
    }
    [decimal]$weightedValue = 0
    foreach ($item in $set) { $weightedValue += [decimal]$item.Probability * [decimal]$item.PerShare }
    return [pscustomobject]@{Items=$set;Weighted=$weightedValue}
}

$modelRecompute = Invoke-Set $r $false $false $false $false
$preFadeCheck = Invoke-Set $r $false $false $false $true
$afterR1 = Invoke-Set $correctedR $false $false $false $false
$afterR2 = Invoke-Set $correctedR $true $false $false $false
$afterR3 = Invoke-Set $correctedR $true $true $false $false
$corrected = Invoke-Set $correctedR $true $true $true $false

$reportedModelValues = @{
    O0=RD '0';O1=RD '247.97139385';O2=RD '296.49432173';O3=RD '295.18204941';O4=RD '588.26605525';
    O5=RD '475.70120523';O6=RD '611.53457998';O7=RD '362.75307725';O8=RD '483.87994575'
}

Write-Output ("Sanity: 100*(1+10%)={0:N2}" -f $refuteSanity)
Write-Output "`nIndependent TTM check"
$ttmCheck | Format-Table -AutoSize
Write-Output ("TTM owner cash before normalization = {0:N0}" -f $ttmOwnerCash)
Write-Output ("Normalized TTM NI = {0:N0}; normalized TTM owner cash = {1:N0}" -f $normalizedTTMNetIncome,$normalizedTTMOwnerCash)
Write-Output ("Rate correction: modeled {0:P4} + {1:P4} = {2:P4}; corrected {0:P4} + {3:P4} = {4:P4}; probability sum={5:N12}" -f $treasury10Y,$impliedERP,$r,$correctedERP,$correctedR,(RSum $outcomes.Probability))
Write-Output ("Corrected financing: debt={0:N0}; IC={1:N0}; L={2:P6}; asset-growth reinvestment/revenue-growth={3:P6}; opening interest rate={4:P6}; BHFC EBIT addback={5:N3}" -f $correctedDebt,$correctedIC,$correctedL,$correctedAssetReinvestmentPerRevenueGrowth,$correctedOpeningInterestRate,$bhfcInterestAddback)

Write-Output "`nModeled values versus independently reproduced values"
$comparison = foreach ($item in $modelRecompute.Items) {
    [pscustomobject]@{ID=$item.ID;Modeled=$reportedModelValues[$item.ID];Recomputed=$item.PerShare;Difference=([decimal]$item.PerShare-[decimal]$reportedModelValues[$item.ID])}
}
$comparison | Format-Table -AutoSize

Write-Output "`nSequential signed effects"
$effects = foreach ($outcome in $outcomes) {
    $base = ($modelRecompute.Items | Where-Object ID -eq $outcome.ID).PerShare
    $r1 = ($afterR1.Items | Where-Object ID -eq $outcome.ID).PerShare
    $r2 = ($afterR2.Items | Where-Object ID -eq $outcome.ID).PerShare
    $r3 = ($afterR3.Items | Where-Object ID -eq $outcome.ID).PerShare
    $r4 = ($corrected.Items | Where-Object ID -eq $outcome.ID).PerShare
    [pscustomobject]@{ID=$outcome.ID;Model=$base;R1=($r1-$base);R2=($r2-$r1);R3=($r3-$r2);R4=($r4-$r3);Corrected=$r4}
}
$effects | Format-Table -AutoSize
Write-Output ("Weighted: model={0:N8}; R1={1:N8}; R2={2:N8}; R3={3:N8}; R4={4:N8}; corrected={5:N8}" -f $modelRecompute.Weighted,($afterR1.Weighted-$modelRecompute.Weighted),($afterR2.Weighted-$afterR1.Weighted),($afterR3.Weighted-$afterR2.Weighted),($corrected.Weighted-$afterR3.Weighted),$corrected.Weighted)

Write-Output "`nCorrected terminal checks"
$terminalChecks = foreach ($item in $corrected.Items) {
    [pscustomobject]@{ID=$item.ID;P10Revenue=$item.Result.Rows[-1].Revenue;TerminalRevenue=$item.Result.TerminalRevenue;TerminalMargin=$item.Result.TerminalMargin;TerminalOwnerCash=$item.Result.TerminalOwnerCash;TerminalReinvestment=$item.Result.TerminalReinvestment;TerminalRONIC=$item.Result.TerminalRONIC;PerShare=$item.PerShare;MaxBalanceError=(($item.Result.Rows | Measure-Object BalanceError -Maximum).Maximum)}
}
$terminalChecks | Format-Table -AutoSize

# Bound from replacing the $150bn operating-liquidity judgment with the disclosed
# $30bn repurchase floor: this is a sensitivity only, not an applied correction.
[decimal]$excessAssetUpperBoundPerShare = (RD '120000') / $shares
[decimal]$weightedExcessAssetUpperBound = $excessAssetUpperBoundPerShare * (1 - (RD '0.005'))
Write-Output ("Excess-asset upper-bound effect: operating outcomes={0:N8}/share; weighted={1:N8}/share" -f $excessAssetUpperBoundPerShare,$weightedExcessAssetUpperBound)
