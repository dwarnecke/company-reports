# NBIS review-stage independent DCF recomputation.
# Units are USD millions except shares and per-share values.
# Driver arrays and constants are imported from the refute script; every schedule,
# bridge, discount factor, terminal value and equity value is recalculated below by
# a separate implementation.

$refuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
. $refuteScript | Out-Null

function Review-DF([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    for ($i = 1; $i -le $period; $i++) { $factor *= ([decimal]1 + $rate) }
    return $factor
}

function Review-Abs([decimal]$value) {
    if ($value -lt 0) { return -$value }
    return $value
}

function Review-Ratio([object[]]$values, [int]$index, [bool]$holdP6) {
    $chosen = if ($holdP6 -and $index -gt 5) { 5 } else { $index }
    return [decimal]$values[$chosen] / [decimal]100
}

function Review-Value(
    [pscustomobject]$outcome,
    [bool]$removeAttachedPlatform,
    [bool]$separateNonCore,
    [bool]$holdP6Ratios = $false
) {
    $rows = @()
    [decimal]$openingDebtReview = $openingDebtGrossNotes
    [decimal]$fixedAssets = $openingFixedAssets
    [decimal]$workingCapital = $openingWorkingCapital

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$platform = if ($removeAttachedPlatform -and $outcome.ID -ne 'O1') { 0 } else { $outcome.Platform[$i] }
        [decimal]$infrastructure = [decimal]$outcome.AvgMW[$i] * [decimal]$outcome.AcvPerMW[$i]
        [decimal]$revenue = $infrastructure + $platform + [decimal]$outcome.Avride[$i] + [decimal]$outcome.TripleTen[$i] + [decimal]$outcome.Eliminations[$i]

        [decimal]$ebitdaMargin = Review-Ratio $outcome.AdjEbitdaPct $i $holdP6Ratios
        if ($separateNonCore) {
            [decimal]$coreRevenue = $revenue - [decimal]$outcome.Avride[$i] - [decimal]$outcome.TripleTen[$i]
            [decimal]$adjustedEbitda = $coreRevenue * $ebitdaMargin + [decimal]$avrideAdjEbitda[$i] + [decimal]$tripleTenAdjEbitda[$i]
        } else {
            [decimal]$adjustedEbitda = $revenue * $ebitdaMargin
        }

        [decimal]$sbc = $revenue * (Review-Ratio $outcome.SbcPct $i $holdP6Ratios)
        [decimal]$da = $revenue * (Review-Ratio $outcome.DaPct $i $holdP6Ratios)
        [decimal]$ebit = $adjustedEbitda - $sbc - $da
        [decimal]$interest = $openingDebtReview * (Review-Ratio $outcome.InterestPct $i $holdP6Ratios)
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$capex = $revenue * (Review-Ratio $outcome.CapexPct $i $holdP6Ratios)
        [decimal]$wcInvestment = $revenue * (Review-Ratio $outcome.WcPct $i $holdP6Ratios)
        [decimal]$netInvestment = $capex - $da + $wcInvestment
        [decimal]$netBorrowing = [decimal]$outcome.BorrowShare * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
        [decimal]$closingFixed = $fixedAssets + $capex - $da
        [decimal]$closingWC = $workingCapital + $wcInvestment
        [decimal]$investedCapital = $closingFixed + $closingWC
        [decimal]$closingDebt = $openingDebtReview + $netBorrowing
        [decimal]$nopat = if ($ebit -gt 0) { $ebit * ([decimal]1 - $taxRate) } else { $ebit }
        [decimal]$discountFactor = Review-DF $r ($i + 1)
        [decimal]$pvOwnerCash = $ownerCash / $discountFactor

        [decimal]$bridgeCheck = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
        if ((Review-Abs ($bridgeCheck - $ownerCash)) -gt [decimal]0.000001) { throw "$($outcome.ID) bridge P$($i+1)" }
        if ((Review-Abs ($investedCapital - $closingFixed - $closingWC)) -gt [decimal]0.000001) { throw "$($outcome.ID) balance P$($i+1)" }

        $rows += [pscustomobject]@{
            Period = $i + 1
            EndDate = $periodEnds[$i]
            Revenue = $revenue
            AdjustedEbitda = $adjustedEbitda
            SBC = $sbc
            DA = $da
            EBIT = $ebit
            Interest = $interest
            Tax = $tax
            NetIncome = $netIncome
            Capex = $capex
            WCInvestment = $wcInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            PVOwnerCash = $pvOwnerCash
            InvestedCapital = $investedCapital
            DebtClose = $closingDebt
            NOPAT = $nopat
        }
        $fixedAssets = $closingFixed
        $workingCapital = $closingWC
        $openingDebtReview = $closingDebt
    }

    $last = $rows[9]
    $terminalIndex = if ($holdP6Ratios) { 5 } else { 9 }
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + [decimal]$outcome.TerminalG)
    [decimal]$terminalAvride = [decimal]$outcome.Avride[9] * ([decimal]1 + [decimal]$outcome.TerminalG)
    [decimal]$terminalTripleTen = [decimal]$outcome.TripleTen[9] * ([decimal]1 + [decimal]$outcome.TerminalG)
    [decimal]$terminalMargin = [decimal]$outcome.AdjEbitdaPct[$terminalIndex] / [decimal]100
    if ($separateNonCore) {
        [decimal]$terminalCoreRevenue = $terminalRevenue - $terminalAvride - $terminalTripleTen
        [decimal]$terminalAdjustedEbitda = $terminalCoreRevenue * $terminalMargin
    } else {
        [decimal]$terminalAdjustedEbitda = $terminalRevenue * $terminalMargin
    }
    [decimal]$terminalSBC = $terminalRevenue * ([decimal]$outcome.SbcPct[$terminalIndex] / [decimal]100)
    [decimal]$terminalDA = $terminalRevenue * ([decimal]$outcome.DaPct[$terminalIndex] / [decimal]100)
    [decimal]$terminalEBIT = $terminalAdjustedEbitda - $terminalSBC - $terminalDA
    [decimal]$terminalInterest = $last.DebtClose * ([decimal]$outcome.InterestPct[$terminalIndex] / [decimal]100)
    [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalCapex = $terminalRevenue * ([decimal]$outcome.CapexPct[$terminalIndex] / [decimal]100)
    [decimal]$terminalWC = $terminalRevenue * ([decimal]$outcome.WcPct[$terminalIndex] / [decimal]100)
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC
    [decimal]$terminalBorrowing = [decimal]$outcome.BorrowShare * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWC + $terminalBorrowing
    [decimal]$terminalNOPAT = if ($terminalEBIT -gt 0) { $terminalEBIT * ([decimal]1 - $taxRate) } else { $terminalEBIT }
    [decimal]$terminalValue = $terminalOwnerCash / ($r - [decimal]$outcome.TerminalG)
    [decimal]$pvTerminal = $terminalValue / (Review-DF $r 10)
    [decimal]$pvExplicit = 0
    foreach ($row in $rows) { $pvExplicit += $row.PVOwnerCash }
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$unflooredPerShare = $unflooredEquity * [decimal]1000000 / $shares
    [decimal]$perShare = if ($unflooredPerShare -gt 0) { $unflooredPerShare } else { 0 }
    [decimal]$bookRonic = if ($terminalNetInvestment -ne 0) { ($terminalNOPAT - $last.NOPAT) / $terminalNetInvestment } else { 0 }

    return [pscustomobject]@{
        Rows = $rows
        Terminal = [pscustomobject]@{
            Revenue = $terminalRevenue
            NetIncome = $terminalNetIncome
            DA = $terminalDA
            Capex = $terminalCapex
            WCInvestment = $terminalWC
            NetBorrowing = $terminalBorrowing
            OwnerCash = $terminalOwnerCash
            NOPAT = $terminalNOPAT
            NetInvestment = $terminalNetInvestment
            BookRONIC = $bookRonic
        }
        PVExplicit = $pvExplicit
        PVTerminal = $pvTerminal
        UnflooredPerShare = $unflooredPerShare
        PerShare = $perShare
    }
}

function Round2([decimal]$value) {
    return [decimal]::Round($value, 2, [System.MidpointRounding]::AwayFromZero)
}

$reviewStates = @{}
foreach ($o in $outcomes) {
    $original = Review-Value $o $false $false
    $afterR1 = Review-Value $o $true $false
    $afterR2 = Review-Value $o $true $true
    $holdP6 = Review-Value $o $true $true $true
    $reviewStates[$o.ID] = [pscustomobject]@{ Original=$original; AfterR1=$afterR1; Final=$afterR2; HoldP6=$holdP6 }

    if ((Review-Abs ($afterR2.PerShare - $states[$o.ID].Final.PerShare)) -gt [decimal]0.000001) {
        throw "$($o.ID) does not reproduce refute value"
    }
}

[decimal]$probabilitySum = [decimal]0.05
[decimal]$weightedFull = 0
foreach ($o in $outcomes) {
    $probabilitySum += [decimal]$o.Probability
    $weightedFull += [decimal]$o.Probability * $reviewStates[$o.ID].Final.PerShare
}

$displayOutcomes = @(
    [pscustomobject]@{id='O1';name='Platform Breakout';description='Nebius develops material independent software, inference and asset-light economics alongside successful capacity execution.';probability=[decimal]0.25;fair_value=[decimal]427.81},
    [pscustomobject]@{id='O2';name='Contracted Scale';description='Nebius executes its contracted buildout but remains a capital-intensive AI infrastructure provider without a separate platform profit engine.';probability=[decimal]0.40;fair_value=[decimal]76.28},
    [pscustomobject]@{id='O3';name='Buildout Shortfall';description='Demand remains available but power, construction, commissioning or customer acceptance delays impair delivery without a formal restructuring.';probability=[decimal]0.17;fair_value=[decimal]0.00},
    [pscustomobject]@{id='O4';name='Demand Reset';description='Capacity is largely delivered but utilization, pricing or renewals weaken as competing supply and substitutes expand.';probability=[decimal]0.13;fair_value=[decimal]0.00},
    [pscustomobject]@{id='O5';name='Capital Restructuring';description='A liquidity or refinancing failure causes a distressed exchange, restructuring, default or liquidation before stable self-funding.';probability=[decimal]0.05;fair_value=[decimal]0.00}
)

[decimal]$weightedDisplay = 0
foreach ($item in $displayOutcomes) { $weightedDisplay += $item.probability * $item.fair_value }
$weightedDisplayRounded = Round2 $weightedDisplay
$weightedFullRounded = Round2 $weightedFull

$json = $displayOutcomes | ConvertTo-Json -Compress
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count failure' }
if (($parsed.id | Select-Object -Unique).Count -ne 5) { throw 'JSON IDs not unique' }
foreach ($item in $parsed) {
    $properties = @($item.PSObject.Properties.Name | Sort-Object)
    $expected = @('description','fair_value','id','name','probability')
    if ((Compare-Object $properties $expected).Count -ne 0) { throw "JSON shape failure $($item.id)" }
    $tableItem = $displayOutcomes | Where-Object id -eq $item.id
    if ($item.name -ne $tableItem.name -or [decimal]$item.probability -ne $tableItem.probability -or [decimal]$item.fair_value -ne $tableItem.fair_value) { throw "JSON/table mismatch $($item.id)" }
}

Write-Output 'DECIMAL AND FINAL TABLE CHECKS'
Write-Output ("1.2 + 3.4 = {0:N1}" -f ([decimal]1.2 + [decimal]3.4))
Write-Output ("Probability sum = {0:N9}" -f $probabilitySum)
Write-Output ("Weighted from unrounded schedules = {0:F12}; rounded={1:F2}" -f $weightedFull,$weightedFullRounded)
Write-Output ("Weighted from displayed outcome values = {0:F12}; rounded={1:F2}" -f $weightedDisplay,$weightedDisplayRounded)
Write-Output ("JSON parsed; count={0}; unique IDs={1}" -f $parsed.Count,(($parsed.id | Select-Object -Unique).Count))
Write-Output ''
Write-Output 'SEQUENTIAL FINDING REPRODUCTION'
foreach ($o in $outcomes) {
    $s = $reviewStates[$o.ID]
    Write-Output ("{0}: original={1:F12}; afterR1={2:F12}; final={3:F12}; R1={4:F12}; R2={5:F12}; unfloored={6:F12}" -f $o.ID,$s.Original.PerShare,$s.AfterR1.PerShare,$s.Final.PerShare,($s.AfterR1.UnflooredPerShare-$s.Original.UnflooredPerShare),($s.Final.UnflooredPerShare-$s.AfterR1.UnflooredPerShare),$s.Final.UnflooredPerShare)
}
Write-Output ''
Write-Output 'R3/R4 CHECKS'
foreach ($o in $outcomes) {
    $s = $reviewStates[$o.ID]
    Write-Output ("{0}: hold-P6-ratios unfloored={1:F12}; terminal P10-to-terminal RONIC={2:P6}" -f $o.ID,$s.HoldP6.UnflooredPerShare,$s.Final.Terminal.BookRONIC)
}
Write-Output ''
Write-Output 'CHANGED SCHEDULES: FINAL AFTER R1 AND R2'
foreach ($o in $outcomes) {
    $s = $reviewStates[$o.ID].Final
    foreach ($row in $s.Rows) {
        Write-Output ("{0}|P{1}|{2:yyyy-MM-dd}|Rev={3:F3}|NI={4:F3}|DA={5:F3}|Capex={6:F3}|WC={7:F3}|NB={8:F3}|OC={9:F3}|PVOC={10:F3}" -f $o.ID,$row.Period,$row.EndDate,$row.Revenue,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.NetBorrowing,$row.OwnerCash,$row.PVOwnerCash)
    }
    $t = $s.Terminal
    Write-Output ("{0}|Terminal|Rev={1:F3}|NI={2:F3}|DA={3:F3}|Capex={4:F3}|WC={5:F3}|NB={6:F3}|OC={7:F3}|PVExplicit={8:F3}|PVTerminal={9:F3}|Value={10:F12}|Unfloored={11:F12}" -f $o.ID,$t.Revenue,$t.NetIncome,$t.DA,$t.Capex,$t.WCInvestment,$t.NetBorrowing,$t.OwnerCash,$s.PVExplicit,$s.PVTerminal,$s.PerShare,$s.UnflooredPerShare)
}
Write-Output ''
Write-Output 'FINAL JSON CHECK STRING'
Write-Output $json
