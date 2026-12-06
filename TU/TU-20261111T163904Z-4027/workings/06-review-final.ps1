# TELUS Corporation (TU) review-stage independent recalculation
# All monetary amounts are CAD millions except per-share values. Ratios are decimals.
# The driver arrays are loaded from the Model-stage script; all schedule, discount,
# terminal, probability, and JSON calculations below are independently rebuilt.

$ErrorActionPreference = 'Stop'

function QDec([string]$value) {
    [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}
function QAssert([string]$name, [decimal]$actual, [decimal]$expected, [decimal]$tolerance) {
    [decimal]$difference = $actual - $expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $tolerance) {
        throw "$name failed: actual=$actual expected=$expected difference=$difference"
    }
}
function QRound2([decimal]$value) {
    [decimal]::Round($value, 2, [MidpointRounding]::AwayFromZero)
}

# Required arithmetic sanity check.
QAssert 'Known 2 + 3 test' ((QDec '2') + (QDec '3')) (QDec '5') (QDec '0')

# Recorded common inputs.
$treasury10y = QDec '0.0498'
$impliedERP = QDec '0.0441'
$reviewRate = $treasury10y + $impliedERP
$balanceDate = [datetime]'2026-09-30'
$valuationDate = [datetime]'2026-11-11'
$stubDays = QDec (($valuationDate - $balanceDate).Days.ToString([Globalization.CultureInfo]::InvariantCulture))
$daysInYear = QDec '365'
$shares = QDec '1618'
$excessAssets = QDec '458'
$grossDebt = QDec '31360'
$commonEquity = QDec '13443'
$nciEquity = QDec '808'
$investedCapital = $grossDebt + $commonEquity + $nciEquity - $excessAssets
$leverageShare = $grossDebt / $investedCapital

QAssert 'Equity hurdle' $reviewRate (QDec '0.0939') (QDec '0')
QAssert 'September 30 to November 11 day count' $stubDays (QDec '42') (QDec '0')
if ($valuationDate.AddYears(1).ToString('yyyy-MM-dd') -ne '2027-11-11') {
    throw 'P1 anniversary-date check failed'
}

# Load only the outcome driver objects from the Model-stage script. Its console
# output is suppressed; no reported outcome value is used in the rebuild.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$reviewScenarios = $scenarios

function Get-ReviewOpeningState {
    # Recorded Q3 annualized run-rate inputs used by the Model stage.
    [decimal]$annualCapex = QDec '2804'
    [decimal]$annualDA = QDec '3988'
    [decimal]$annualWC = QDec '-334'
    [decimal]$annualOther = QDec '587'
    [decimal]$netInvestment = ($annualCapex - $annualDA + $annualWC + $annualOther) * $stubDays / $daysInYear
    [decimal]$netBorrowing = $leverageShare * $netInvestment
    [decimal]$productive = (QDec '18115') + (QDec '19799') + (($annualCapex - $annualDA) * $stubDays / $daysInYear)
    [decimal]$otherCapital = (QDec '8097') + ($annualOther * $stubDays / $daysInYear)
    [decimal]$nwcAtBalanceDate = $investedCapital - (QDec '18115') - (QDec '19799') - (QDec '8097')
    [decimal]$nwc = $nwcAtBalanceDate + ($annualWC * $stubDays / $daysInYear)
    [pscustomobject]@{
        NetInvestment = $netInvestment
        NetBorrowing = $netBorrowing
        Debt = $grossDebt + $netBorrowing
        TestNetDebt = (QDec '25981') + $netBorrowing
        Productive = $productive
        NWC = $nwc
        OtherCapital = $otherCapital
        InvestedCapital = $investedCapital + $netInvestment
    }
}

function Invoke-ReviewScenario([pscustomobject]$scenario) {
    $opening = Get-ReviewOpeningState
    QAssert "$($scenario.Id) opening balance" ($opening.Productive + $opening.NWC + $opening.OtherCapital) $opening.InvestedCapital (QDec '0.0000001')

    [decimal]$mobile = QDec '9184'
    [decimal]$fixed = QDec '6232'
    [decimal]$health = QDec '2116'
    [decimal]$digital = QDec '2548'
    [decimal]$debt = $opening.Debt
    [decimal]$testNetDebt = $opening.TestNetDebt
    [decimal]$productive = $opening.Productive
    [decimal]$nwc = $opening.NWC
    [decimal]$otherCapital = $opening.OtherCapital
    [decimal]$discountFactor = QDec '1'
    [decimal]$pvExplicit = QDec '0'
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        $idx = $period - 1
        $endDate = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
        $discountFactor = $discountFactor * ((QDec '1') + $reviewRate)
        $triggered = ($scenario.TriggerPeriod -gt 0 -and $period -ge $scenario.TriggerPeriod)

        if ($triggered) {
            $rows += [pscustomobject]@{
                Period=$period; EndDate=$endDate; Revenue=(QDec '0'); Interest=(QDec '0')
                NetIncome=(QDec '0'); DA=(QDec '0'); Capex=(QDec '0'); WC=(QDec '0')
                Other=(QDec '0'); RegularNetInvestment=(QDec '0'); NetBorrowing=(QDec '0')
                OwnerCash=(QDec '0'); Debt=$debt; InvestedCapital=(QDec '0'); EBIT=(QDec '0')
                NCI=(QDec '0'); PV=(QDec '0'); FinancingBreak=(QDec '1')
            }
            continue
        }

        [decimal]$mobileGrowth = ((QDec '1') + $scenario.MobileVolume[$idx]) * ((QDec '1') + $scenario.MobilePrice[$idx]) - (QDec '1')
        [decimal]$fixedGrowth = ((QDec '1') + $scenario.FixedVolume[$idx]) * ((QDec '1') + $scenario.FixedPrice[$idx]) - (QDec '1')
        [decimal]$healthGrowth = ((QDec '1') + $scenario.HealthVolume[$idx]) * ((QDec '1') + $scenario.HealthPrice[$idx]) - (QDec '1')
        [decimal]$digitalGrowth = ((QDec '1') + $scenario.DigitalVolume[$idx]) * ((QDec '1') + $scenario.DigitalPrice[$idx]) - (QDec '1')
        $mobile = $mobile * ((QDec '1') + $mobileGrowth)
        $fixed = $fixed * ((QDec '1') + $fixedGrowth)
        $health = $health * ((QDec '1') + $healthGrowth)
        $digital = $digital * ((QDec '1') + $digitalGrowth)
        if ($scenario.SalePeriod -gt 0 -and $period -eq ($scenario.SalePeriod + 1)) {
            $health = $health * $scenario.HealthRetained
            $digital = $digital * $scenario.DigitalRetained
        }

        [decimal]$ttech = $mobile + $fixed
        [decimal]$revenue = $ttech + $health + $digital
        [decimal]$adjEBITDA = ($ttech * $scenario.TTechMargin[$idx]) + ($health * $scenario.HealthMargin[$idx]) + ($digital * $scenario.DigitalMargin[$idx]) - $scenario.CorporateCost[$idx]
        [decimal]$restructuring = $revenue * $scenario.RestructuringRate[$idx]
        [decimal]$da = $revenue * $scenario.DARate[$idx]
        [decimal]$ebit = $adjEBITDA - $restructuring - $da
        [decimal]$interest = $debt * $scenario.DebtRate[$idx]
        [decimal]$preTax = $ebit - $interest
        [decimal]$tax = if ($scenario.Id -eq 'O5' -and $preTax -lt 0) { QDec '0' } else { $preTax * (QDec '0.25') }
        [decimal]$nci = $revenue * (QDec '0.001')
        [decimal]$netIncome = $preTax - $tax - $nci
        [decimal]$capex = $revenue * $scenario.CapexRate[$idx]
        [decimal]$wc = $revenue * $scenario.WCRate[$idx]
        [decimal]$other = $revenue * $scenario.OtherRate[$idx]
        [decimal]$regularNetInvestment = $capex - $da + $wc + $other
        [decimal]$sale = if ($scenario.SalePeriod -eq $period) { $scenario.SaleProceeds } else { QDec '0' }
        [decimal]$netBorrowing = ($leverageShare * $regularNetInvestment) - $sale
        [decimal]$reportedOther = $other - $sale
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $reportedOther + $netBorrowing

        $productive = $productive + $capex - $da
        $nwc = $nwc + $wc
        $otherCapital = $otherCapital + $other - $sale
        [decimal]$closingInvestedCapital = $productive + $nwc + $otherCapital
        $debt = $debt + $netBorrowing
        $testNetDebt = $testNetDebt + $netBorrowing
        [decimal]$pv = $ownerCash / $discountFactor
        $pvExplicit += $pv

        $rows += [pscustomobject]@{
            Period=$period; EndDate=$endDate; Revenue=$revenue; Interest=$interest
            NetIncome=$netIncome; DA=$da; Capex=$capex; WC=$wc; Other=$reportedOther
            RegularNetInvestment=$regularNetInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; Debt=$debt; InvestedCapital=$closingInvestedCapital
            EBIT=$ebit; NCI=$nci; PV=$pv; FinancingBreak=(QDec '0')
        }
    }

    [decimal]$terminalOwnerCash = QDec '0'
    [decimal]$terminalValue = QDec '0'
    [decimal]$terminalInvestment = QDec '0'
    if ($scenario.TriggerPeriod -eq 0) {
        $p10 = $rows[9]
        [decimal]$growthScale = (QDec '1') + $scenario.TerminalGrowth
        $terminalInvestment = $scenario.TerminalGrowth * $p10.InvestedCapital
        [decimal]$ratioInvestment = $p10.RegularNetInvestment * $growthScale
        [decimal]$missingInvestment = $terminalInvestment - $ratioInvestment
        [decimal]$ebit11 = $p10.EBIT * $growthScale
        [decimal]$interest11 = $p10.Debt * $scenario.DebtRate[9]
        [decimal]$preTax11 = $ebit11 - $interest11
        [decimal]$tax11 = $preTax11 * (QDec '0.25')
        [decimal]$netIncome11 = $preTax11 - $tax11 - ($p10.NCI * $growthScale)
        [decimal]$da11 = $p10.DA * $growthScale
        [decimal]$capex11 = $p10.Capex * $growthScale
        [decimal]$wc11 = $p10.WC * $growthScale
        [decimal]$other11 = ($p10.Other * $growthScale) + $missingInvestment
        [decimal]$netBorrowing11 = $leverageShare * $terminalInvestment
        $terminalOwnerCash = $netIncome11 + $da11 - $capex11 - $wc11 - $other11 + $netBorrowing11
        $terminalValue = $terminalOwnerCash / ($reviewRate - $scenario.TerminalGrowth)
    }
    [decimal]$terminalPV = $terminalValue / $discountFactor
    [decimal]$unflooredEquity = $pvExplicit + $terminalPV + $excessAssets
    [decimal]$equity = if ($unflooredEquity -lt 0) { QDec '0' } else { $unflooredEquity }
    [pscustomobject]@{
        Scenario=$scenario; Opening=$opening; Rows=$rows; PVExplicit=$pvExplicit
        TerminalInvestment=$terminalInvestment; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; TerminalPV=$terminalPV
        UnflooredEquity=$unflooredEquity; PerShare=($equity/$shares)
    }
}

$priorFinal = [ordered]@{
    O1 = QDec '22.650522371528605'
    O2 = QDec '17.994709517171190'
    O3 = QDec '13.926156475631450'
    O4 = QDec '3.287643927124230'
    O5 = QDec '0'
}
$reviewResults = [ordered]@{}
[decimal]$probabilityTotal = QDec '0'
[decimal]$weighted = QDec '0'
[decimal]$priorWeighted = QDec '0'
foreach ($scenario in $reviewScenarios) {
    $reviewResults[$scenario.Id] = Invoke-ReviewScenario $scenario
    $probabilityTotal += $scenario.Probability
    $weighted += $scenario.Probability * $reviewResults[$scenario.Id].PerShare
    $priorWeighted += $scenario.Probability * $priorFinal[$scenario.Id]
    foreach ($row in $reviewResults[$scenario.Id].Rows) {
        if ($row.FinancingBreak -eq 1) { continue }
        # Invested capital is the independently rolled operating balance sheet.
        if ($row.InvestedCapital -eq 0) { throw "$($scenario.Id) zero invested capital before trigger" }
    }
}
QAssert 'Probability total' $probabilityTotal (QDec '1') (QDec '0.000000001')
QAssert 'Prior weighted value reproduction' $priorWeighted (QDec '15.079937970663193') (QDec '0.000000000000001')
$changeLogIds = @('O1','O2','O3','O4')
$detectedChangedIds = @()
foreach ($scenario in $reviewScenarios) {
    [decimal]$effect = $reviewResults[$scenario.Id].PerShare - $priorFinal[$scenario.Id]
    if ($effect -lt 0) { $effect = -$effect }
    if ($effect -gt (QDec '0.000000000000001')) { $detectedChangedIds += $scenario.Id }
}
if (($detectedChangedIds -join ',') -ne ($changeLogIds -join ',')) {
    throw "Change-log coverage mismatch: detected=$($detectedChangedIds -join ',') logged=$($changeLogIds -join ',')"
}

# Validate final rounded outcome table and JSON block.
$descriptions = [ordered]@{
    O1 = 'TELUS retains Health and Digital while core telecom, savings and contracted AI infrastructure restore growth and deleverage the balance sheet.'
    O2 = 'TELUS sells a controlling or material interest in Health or Digital, applies proceeds to debt and focuses investment on core telecom.'
    O3 = 'Core telecom remains viable but savings, deleveraging and platform recovery remain incomplete, producing prolonged low growth.'
    O4 = 'Persistent competition, wholesale access and substitution erode core economics without a formal restructuring.'
    O5 = 'Funding access fails and TELUS enters default, distressed exchange, court protection or a materially dilutive rescue.'
}
$jsonRows = @()
foreach ($scenario in $reviewScenarios) {
    $jsonRows += [ordered]@{
        id = $scenario.Id
        name = $scenario.Name
        description = $descriptions[$scenario.Id]
        probability = $scenario.Probability
        fair_value = QRound2 $reviewResults[$scenario.Id].PerShare
    }
}
$jsonText = $jsonRows | ConvertTo-Json -Depth 3
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne $reviewScenarios.Count) { throw 'JSON outcome count mismatch' }
if (($parsed.id | Select-Object -Unique).Count -ne $parsed.Count) { throw 'JSON IDs are not unique' }
[decimal]$jsonProbability = QDec '0'
[decimal]$jsonWeighted = QDec '0'
for ($i = 0; $i -lt $parsed.Count; $i++) {
    if ($parsed[$i].probability -isnot [ValueType] -or $parsed[$i].fair_value -isnot [ValueType]) {
        throw 'JSON probability or fair_value is not numeric'
    }
    $jsonProbability += [decimal]$parsed[$i].probability
    $jsonWeighted += ([decimal]$parsed[$i].probability * [decimal]$parsed[$i].fair_value)
    if ($parsed[$i].id -ne $reviewScenarios[$i].Id -or $parsed[$i].name -ne $reviewScenarios[$i].Name) {
        throw 'JSON does not match outcome-table ordering or identity'
    }
    QAssert "JSON fair value $($parsed[$i].id)" ([decimal]$parsed[$i].fair_value) (QRound2 $reviewResults[$reviewScenarios[$i].Id].PerShare) (QDec '0')
}
QAssert 'JSON probability total' $jsonProbability (QDec '1') (QDec '0.000000001')
QAssert 'JSON weighted value rounded to cents' (QRound2 $jsonWeighted) (QRound2 $weighted) (QDec '0')

Write-Output 'REVIEW RECOMPUTATION'
Write-Output "Rate=$reviewRate StubDays=$stubDays ProbabilityTotal=$probabilityTotal"
Write-Output "OpeningNetInvestment=$($reviewResults.O1.Opening.NetInvestment) OpeningNetBorrowing=$($reviewResults.O1.Opening.NetBorrowing)"
foreach ($scenario in $reviewScenarios) {
    $id = $scenario.Id
    [pscustomobject]@{
        ID = $id
        Prior = $priorFinal[$id].ToString('F9')
        Recomputed = $reviewResults[$id].PerShare.ToString('F9')
        Effect = ($reviewResults[$id].PerShare - $priorFinal[$id]).ToString('F9')
        Rounded = (QRound2 $reviewResults[$id].PerShare).ToString('F2')
    }
}
[pscustomobject]@{
    ID='Weighted'; Prior=$priorWeighted.ToString('F9'); Recomputed=$weighted.ToString('F9')
    Effect=($weighted-$priorWeighted).ToString('F9'); Rounded=(QRound2 $weighted).ToString('F2')
}

Write-Output 'TERMINAL CHECKS'
foreach ($id in @('O1','O2','O3','O4')) {
    $x = $reviewResults[$id]
    [pscustomobject]@{
        ID=$id; Investment=$x.TerminalInvestment.ToString('F6')
        OwnerCash=$x.TerminalOwnerCash.ToString('F6')
        TerminalValue=$x.TerminalValue.ToString('F6')
        TerminalPV=$x.TerminalPV.ToString('F6')
        ExplicitPV=$x.PVExplicit.ToString('F6')
        PerShare=$x.PerShare.ToString('F9')
    }
}

Write-Output 'CHANGED SCHEDULE LINES'
foreach ($id in @('O1','O2','O3','O4','O5')) {
    Write-Output "OUTCOME $id"
    foreach ($row in $reviewResults[$id].Rows) {
        if ($id -eq 'O5' -and $row.Period -ge 3) { continue }
        [pscustomobject]@{
            P=$row.Period; End=$row.EndDate
            Interest=$row.Interest.ToString('F3'); NetIncome=$row.NetIncome.ToString('F3')
            NetBorrowing=$row.NetBorrowing.ToString('F3'); OwnerCash=$row.OwnerCash.ToString('F3')
            Debt=$row.Debt.ToString('F3'); InvestedCapital=$row.InvestedCapital.ToString('F3')
            PV=$row.PV.ToString('F3')
        }
    }
}

Write-Output 'VALIDATED JSON'
Write-Output $jsonText
