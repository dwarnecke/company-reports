# PulteGroup (PHM) final review at November 10, 2026.
# Money is USD millions except per-share amounts. All material arithmetic is decimal.
# This script imports only the model-stage input register, rebuilds all five outcomes,
# verifies the refute change, final table, change log, probability sum and final JSON.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$modelOutput = . .\03-model-dcf.ps1
if (([decimal]2 + [decimal]2) -ne [decimal]4) { throw 'Decimal arithmetic test failed.' }

# Corrected inputs from the applied refute findings.
$reviewTreasury = [decimal]'0.0498'
$reviewERP = [decimal]'0.0441'
$reviewRate = $reviewTreasury + $reviewERP
$oldRate = [decimal]'0.0488' + $reviewERP

# TTM source inputs and financing classification, all USD millions.
$ttmRevenue = [decimal]'17311.953' + [decimal]'11365.375' - [decimal]'12701.205'
$ttmNI = [decimal]'2218.730' + [decimal]'1294.726' - [decimal]'1717.115'
$ttmDA = [decimal]'112.507' + [decimal]'76.626' - [decimal]'75.549'
$ttmCapex = [decimal]'122.716' + [decimal]'78.221' - [decimal]'91.401'
$reportedWCI = [decimal]'731.072' + [decimal]'852.490' - [decimal]'856.483'
$homeNetBorrow = [decimal]'-24.508' + ([decimal]'794.784' - [decimal]'612.691') - [decimal]'-9.163'
$warehouseFunding = [decimal]'5.432' + [decimal]'-149.093' - [decimal]'-122.683'
$inventoryFunding = ([decimal]'44.095' - [decimal]'46.733') + ([decimal]'26.558' - [decimal]'31.633') - ([decimal]'25.643' - [decimal]'32.981')
$correctedWCI = $reportedWCI - $warehouseFunding - $inventoryFunding
$ttmOther = [decimal]'12.708'
$ttmOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $correctedWCI - $ttmOther + $homeNetBorrow

# Timing check.
$reviewValuationDate = [datetime]'2026-11-10'
$periodEnds = @(1..10 | ForEach-Object { $reviewValuationDate.AddYears($_) })
$p1Q4Weight = [decimal]'51' / [decimal]'92'
$p1NextYearWeight = [decimal]'314' / [decimal]'365'
$p2WeightCheck = [decimal]'51' / [decimal]'365' + [decimal]'314' / [decimal]'365'

function Rebuild-Outcome([pscustomobject]$config, [decimal]$discountRate) {
    $stateUnits = @{}
    $stateASP = @{}
    foreach ($region in $Regions) {
        $stateUnits[$region] = [decimal]$BaseUnits[$region]
        $stateASP[$region] = [decimal]$BaseRevenue[$region] / [decimal]$BaseUnits[$region] * [decimal]1000
    }

    $rows = @()
    $priorNWC = [decimal]$OpeningNWC
    $priorFixedOther = [decimal]$OpeningFixedOther
    $priorDebt = [decimal]$OpeningDebt
    $priorIC = [decimal]$OpeningInvestedCapital
    $priorEquity = $priorIC - $priorDebt
    [decimal]$maxBalanceError = 0

    foreach ($t in 1..10) {
        $i = $t - 1
        if ($config.Id -eq 'O5' -and $t -ge 3) {
            $rows += [pscustomobject]@{Period=$t; Revenue=[decimal]0; HomeRevenue=[decimal]0; Closings=[decimal]0; Active=[decimal]0; NonActive=[decimal]0; HomeGM=[decimal]0; LandCharges=[decimal]0; Claims=[decimal]0; LandSpend=[decimal]0; NI=[decimal]0; DA=[decimal]0; Capex=[decimal]0; WCI=[decimal]0; Other=[decimal]0; Borrow=[decimal]0; OCF=[decimal]0; NWC=[decimal]0; Debt=$priorDebt; IC=$priorIC; Restructuring=[decimal]1}
            continue
        }

        $fade = if ($t -le 5) { [decimal]1 } else { [decimal](10-$t) / [decimal]5 }
        if ($fade -lt 0) { $fade = [decimal]0 }
        [decimal]$closings = 0
        [decimal]$homeRevenue = 0
        foreach ($region in $Regions) {
            $oldUnits = [decimal]$stateUnits[$region]
            $oldASP = [decimal]$stateASP[$region]
            $newUnits = $oldUnits * ([decimal]1 + [decimal]$config.UnitGrowth[$i] + [decimal]$config.RegionAdjust[$region] * $fade)
            $newASP = $oldASP * ([decimal]1 + [decimal]$config.AspGrowth[$i])
            if ($t -eq 1) {
                $q4Units = $Q4GuideClosings * ([decimal]$BaseUnits[$region] / $BaseTotalUnits) * [decimal]51 / [decimal]92
                $q4ASP = $oldASP * $Q4GuideASP / $BaseASP
                $periodUnits = $q4Units + $newUnits * [decimal]314 / [decimal]365
                $periodRevenue = ($q4Units * $q4ASP + $newUnits * [decimal]314 / [decimal]365 * $newASP) / [decimal]1000
            } else {
                $periodUnits = $oldUnits * [decimal]51 / [decimal]365 + $newUnits * [decimal]314 / [decimal]365
                $periodRevenue = ($oldUnits * [decimal]51 / [decimal]365 * $oldASP + $newUnits * [decimal]314 / [decimal]365 * $newASP) / [decimal]1000
            }
            $closings += $periodUnits
            $homeRevenue += $periodRevenue
            $stateUnits[$region] = $newUnits
            $stateASP[$region] = $newASP
        }

        $landRevenue = $homeRevenue * [decimal]'0.005'
        $fsPerClosing = [decimal]'0.015565' * ([decimal]1 + [decimal]'0.02' * [decimal]($t-1))
        if ($config.Id -eq 'O2') { $fsPerClosing *= [decimal]'0.95' }
        $fsRevenue = $closings * $fsPerClosing
        $revenue = $homeRevenue + $landRevenue + $fsRevenue
        $interest = $priorDebt * [decimal]$InterestRatePath[$i]
        $coreGP = $homeRevenue * [decimal]$config.CoreGM[$i]
        $sga = $homeRevenue * [decimal]$config.SGA[$i]
        $pretax = $coreGP + $landRevenue * [decimal]'0.25' - $sga + $fsRevenue * [decimal]$config.FSMargin[$i] + [decimal]25 * ([decimal]1 + [decimal]'0.02' * [decimal]($t-1)) - [decimal]$config.LandCharges[$i] - [decimal]$config.Claims[$i] - $interest
        $tax = if ($pretax -gt 0) { $pretax * [decimal]$TaxRatePath[$i] } else { [decimal]0 }
        $ni = $pretax - $tax
        $da = $revenue * [decimal]$config.DARatio[$i]
        $capex = $revenue * [decimal]$config.CapexRatio[$i]
        $nwc = $revenue * [decimal]$config.NWCRatio[$i]
        $wci = $nwc - $priorNWC
        $other = $revenue * [decimal]$config.OtherRatio[$i]
        $netInvestment = $capex - $da + $wci + $other
        $borrow = [decimal]$config.LenderShare[$i] * $netInvestment
        $ocf = $ni + $da - $capex - $wci - $other + $borrow
        $fixedOther = $priorFixedOther + $capex - $da + $other
        $ic = $nwc + $fixedOther
        $debt = $priorDebt + $borrow
        $equity = $ic - $debt
        $balanceError = ($equity - $priorEquity) - ($ni - $ocf)
        $absoluteError = if ($balanceError -lt 0) { -$balanceError } else { $balanceError }
        if ($absoluteError -gt $maxBalanceError) { $maxBalanceError = $absoluteError }
        $homeGM = ($coreGP - [decimal]$config.LandCharges[$i] - $interest) / $homeRevenue
        $active = $closings * [decimal]$config.ActiveAdultShare[$i]

        $rows += [pscustomobject]@{Period=$t; Revenue=$revenue; HomeRevenue=$homeRevenue; Closings=$closings; Active=$active; NonActive=($closings-$active); HomeGM=$homeGM; LandCharges=[decimal]$config.LandCharges[$i]; Claims=[decimal]$config.Claims[$i]; LandSpend=[decimal]$config.LandSpend[$i]; NI=$ni; DA=$da; Capex=$capex; WCI=$wci; Other=$other; Borrow=$borrow; OCF=$ocf; NWC=$nwc; Debt=$debt; IC=$ic; Restructuring=[decimal]$config.RestructuringFlag[$i]}
        $priorNWC = $nwc
        $priorFixedOther = $fixedOther
        $priorDebt = $debt
        $priorIC = $ic
        $priorEquity = $equity
    }

    if ($config.Id -eq 'O5') {
        [decimal]$factor = 1
        [decimal]$unfloored = 0
        foreach ($row in $rows | Select-Object -First 2) {
            $factor *= ([decimal]1 + $discountRate)
            if ($row.OCF -lt 0) { $unfloored += [decimal]$row.OCF / $factor }
        }
        return [pscustomobject]@{Id=$config.Id; Rows=$rows; PVExplicit=$unfloored; PVTerminal=[decimal]0; EquityUnfloored=$unfloored; PerShare=[decimal]0; MaxBalanceError=$maxBalanceError}
    }

    $last = $rows[9]
    $terminalRevenue = [decimal]$last.Revenue * ([decimal]1 + $G)
    $terminalHome = [decimal]$last.HomeRevenue * ([decimal]1 + $G)
    $terminalLand = $terminalHome * [decimal]'0.005'
    $terminalFS = $terminalRevenue - $terminalHome - $terminalLand
    $terminalInterest = [decimal]$last.Debt * [decimal]'0.060'
    $terminalPretax = $terminalHome * [decimal]$config.CoreGM[9] + $terminalLand * [decimal]'0.25' - $terminalHome * [decimal]$config.SGA[9] + $terminalFS * [decimal]'0.30' + [decimal]30 - [decimal]$last.LandCharges * ([decimal]1 + $G) - $terminalInterest
    $terminalNI = $terminalPretax * ([decimal]1 - [decimal]'0.245')
    $terminalNOPAT = ($terminalPretax + $terminalInterest) * ([decimal]1 - [decimal]'0.245')
    $terminalDA = $terminalRevenue * [decimal]$config.DARatio[9]
    $terminalCapex = $terminalRevenue * [decimal]$config.CapexRatio[9]
    $terminalNWC = $terminalRevenue * [decimal]$config.NWCRatio[9]
    $terminalWCI = $terminalNWC - [decimal]$last.NWC
    $requiredInvestment = $terminalNOPAT * $G / $discountRate
    $balanceSheetInvestment = [decimal]2 * $terminalNOPAT / $discountRate - [decimal]2 * [decimal]$last.IC
    if ($balanceSheetInvestment -gt $requiredInvestment) { $requiredInvestment = $balanceSheetInvestment }
    $terminalOtherBase = $terminalRevenue * [decimal]$config.OtherRatio[9]
    $terminalOtherNeeded = $requiredInvestment - ($terminalCapex - $terminalDA + $terminalWCI)
    $terminalOther = if ($terminalOtherNeeded -gt $terminalOtherBase) { $terminalOtherNeeded } else { $terminalOtherBase }
    $terminalInvestment = $terminalCapex - $terminalDA + $terminalWCI + $terminalOther
    $terminalBorrow = $L * $terminalInvestment
    $terminalOCF = $terminalNI + $terminalDA - $terminalCapex - $terminalWCI - $terminalOther + $terminalBorrow

    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    foreach ($row in $rows) {
        $discountFactor *= ([decimal]1 + $discountRate)
        $pvExplicit += [decimal]$row.OCF / $discountFactor
    }
    $pvTerminal = ($terminalOCF / ($discountRate - $G)) / $discountFactor
    $equityValue = $pvExplicit + $pvTerminal + $ExcessAssets
    $floored = if ($equityValue -gt 0) { $equityValue } else { [decimal]0 }
    return [pscustomobject]@{Id=$config.Id; Rows=$rows; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; EquityUnfloored=$equityValue; PerShare=($floored/$Shares); MaxBalanceError=$maxBalanceError}
}

$newModels = @($Configs | ForEach-Object { Rebuild-Outcome $_ $reviewRate })
$oldModels = @($Configs | ForEach-Object { Rebuild-Outcome $_ $oldRate })
$expectedRounded = [ordered]@{O1=[decimal]'93.01';O2=[decimal]'114.69';O3=[decimal]'70.26';O4=[decimal]'86.07';O5=[decimal]'0.00'}
$names = [ordered]@{O1='Adaptive through-cycle operation';O2='Active-adult share capture';O3='High-cost land reset';O4='Construction-claims disruption';O5='Capital restructuring'}
$descriptions = [ordered]@{
    O1='Pulte adjusts price, pace, starts, options and land spending through a cyclical market without triggering a qualifying land, claims or financing break.'
    O2='Del Webb and Explore community rollout converts controlled land and aging-buyer demand into sustained active-adult mix and share gains.'
    O3='Affordability and resale competition make owned and optioned land uneconomic, forcing incentives, impairments, abandonment and lower reinvestment.'
    O4='Long-tail construction or site defects create material adverse reserve development and remediation costs while the company remains solvent.'
    O5='A housing, credit, claims or operating shock prevents ordinary refinancing or payment and impairs the existing common claim.'
}

[decimal]$probabilityTotal = 0
[decimal]$weightedUnrounded = 0
[decimal]$weightedOld = 0
[decimal]$weightedRoundedTable = 0
$changeLogIds = @('O1','O2','O3','O4','O5')
foreach ($config in $Configs) {
    $new = $newModels | Where-Object Id -eq $config.Id
    $old = $oldModels | Where-Object Id -eq $config.Id
    $probabilityTotal += [decimal]$config.Probability
    $weightedUnrounded += [decimal]$config.Probability * [decimal]$new.PerShare
    $weightedOld += [decimal]$config.Probability * [decimal]$old.PerShare
    $weightedRoundedTable += [decimal]$config.Probability * [decimal]$expectedRounded[$config.Id]
    if ([math]::Round([double]$new.PerShare,2) -ne [double]$expectedRounded[$config.Id]) { throw "Outcome table mismatch for $($config.Id)" }
    if ($changeLogIds -notcontains $config.Id) { throw "Missing change-log row for $($config.Id)" }
}
if ([math]::Abs([double]($probabilityTotal-[decimal]1)) -gt 1e-9) { throw 'Probability sum failed.' }
if ([math]::Round([double]$weightedUnrounded,2) -ne 89.68) { throw 'Unrounded weighted value failed.' }
if ([math]::Round([double]$weightedRoundedTable,2) -ne 89.68) { throw 'Rounded-table weighted value failed.' }

$finalOutcomes = @()
foreach ($config in $Configs) {
    $finalOutcomes += [pscustomobject][ordered]@{
        id = [string]$config.Id
        name = [string]$names[$config.Id]
        description = [string]$descriptions[$config.Id]
        probability = [decimal]$config.Probability
        fair_value = [decimal]$expectedRounded[$config.Id]
    }
}
$json = $finalOutcomes | ConvertTo-Json -Depth 3
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne 5) { throw 'JSON outcome count failed.' }
if ((@($parsed.id | Select-Object -Unique)).Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
[decimal]$jsonProbability = 0
[decimal]$jsonWeighted = 0
foreach ($item in $parsed) {
    if ($item.probability -is [string] -or $item.fair_value -is [string]) { throw 'JSON number encoded as string.' }
    if (-not $names.Contains([string]$item.id)) { throw "Unknown JSON ID $($item.id)" }
    if ([string]$item.name -ne [string]$names[[string]$item.id]) { throw "JSON name mismatch $($item.id)" }
    if ([decimal]$item.fair_value -ne [decimal]$expectedRounded[[string]$item.id]) { throw "JSON value mismatch $($item.id)" }
    $config = $Configs | Where-Object Id -eq $item.id
    if ([decimal]$item.probability -ne [decimal]$config.Probability) { throw "JSON probability mismatch $($item.id)" }
    $jsonProbability += [decimal]$item.probability
    $jsonWeighted += [decimal]$item.probability * [decimal]$item.fair_value
}
if ([math]::Abs([double]($jsonProbability-[decimal]1)) -gt 1e-9) { throw 'JSON probability sum failed.' }
if ([math]::Round([double]$jsonWeighted,2) -ne 89.68) { throw 'JSON weighted value failed.' }

Write-Output 'DECIMAL TEST: 2 + 2 = 4'
Write-Output ("RATE CHECK: {0} + {1} = {2}" -f $reviewTreasury,$reviewERP,$reviewRate)
Write-Output ("TTM CHECK: revenue={0:N3}; NI={1:N3}; DA={2:N3}; capex={3:N3}; reported WCI={4:N3}; warehouse funding={5:N3}; inventory funding={6:N3}; corrected WCI={7:N3}; home net borrowing={8:N3}; owner cash={9:N3}" -f $ttmRevenue,$ttmNI,$ttmDA,$ttmCapex,$reportedWCI,$warehouseFunding,$inventoryFunding,$correctedWCI,$homeNetBorrow,$ttmOwnerCash)
Write-Output ("TIMING CHECK: valuation={0:yyyy-MM-dd}; P1={1:yyyy-MM-dd}; P10={2:yyyy-MM-dd}; P1 Q4 weight={3:N12}; P1 next-year weight={4:N12}; P2 annual weight sum={5:N12}" -f $reviewValuationDate,$periodEnds[0],$periodEnds[9],$p1Q4Weight,$p1NextYearWeight,$p2WeightCheck)
Write-Output 'REBUILT VALUES: ID|Old rate value|New PV explicit|New PV terminal|New equity unfloored|New value|Delta|Max balance error'
foreach ($config in $Configs) {
    $new = $newModels | Where-Object Id -eq $config.Id
    $old = $oldModels | Where-Object Id -eq $config.Id
    Write-Output ("{0}|{1:N9}|{2:N9}|{3:N9}|{4:N9}|{5:N9}|{6:N9}|{7:N12}" -f $config.Id,$old.PerShare,$new.PVExplicit,$new.PVTerminal,$new.EquityUnfloored,$new.PerShare,($new.PerShare-$old.PerShare),$new.MaxBalanceError)
}
Write-Output ("TOTALS: probability={0:N12}; old weighted={1:N9}; new weighted={2:N9}; delta={3:N9}; rounded-table weighted={4:N9}" -f $probabilityTotal,$weightedOld,$weightedUnrounded,($weightedUnrounded-$weightedOld),$weightedRoundedTable)
Write-Output ("JSON CHECK: count={0}; unique IDs={1}; probability={2:N12}; weighted={3:N9}; numeric fields=pass; table match=pass" -f $parsed.Count,(@($parsed.id | Select-Object -Unique)).Count,$jsonProbability,$jsonWeighted)
Write-Output 'FINAL JSON:'
Write-Output $json
