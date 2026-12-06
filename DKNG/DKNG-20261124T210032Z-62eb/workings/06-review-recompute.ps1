# DraftKings review-stage recomputation and final-table integrity checks
# Valuation date: 2026-11-24
# Units: USD millions except per-share values; rates are decimals.
# All valuation arithmetic is [decimal]. Discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------------------
# Inputs: final outcome table and applied change
# -------------------------------
$FinalOutcomes = @(
    [ordered]@{ ID='A'; Name='Core compounding'; Probability=[decimal]'0.35'; Value=[decimal]'28.816075' },
    [ordered]@{ ID='B'; Name='Exchange breakout'; Probability=[decimal]'0.20'; Value=[decimal]'37.139335' },
    [ordered]@{ ID='C'; Name='Promotional treadmill'; Probability=[decimal]'0.20'; Value=[decimal]'9.081943' },
    [ordered]@{ ID='D'; Name='Regulatory reset'; Probability=[decimal]'0.20'; Value=[decimal]'18.175545' },
    [ordered]@{ ID='E'; Name='Balance-sheet restructuring'; Probability=[decimal]'0.05'; Value=[decimal]'0.000000' }
)
$AppliedBaseChange = [ordered]@{ Finding='R1'; ID='C'; Before=[decimal]'8.713282'; After=[decimal]'9.081943' }

# JSON that the final response must repeat exactly at cent precision.
[string]$FinalJson = @'
[
  {"name": "Core compounding", "probability": 0.35, "fair_value": 28.82},
  {"name": "Exchange breakout", "probability": 0.20, "fair_value": 37.14},
  {"name": "Promotional treadmill", "probability": 0.20, "fair_value": 9.08},
  {"name": "Regulatory reset", "probability": 0.20, "fair_value": 18.18},
  {"name": "Balance-sheet restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@

# -------------------------------
# Inputs: independent outcome-C recomputation
# -------------------------------
[decimal]$RiskFreeRate = '0.0491'
[decimal]$EquityRiskPremium = '0.0441'
[decimal]$BaseRate = $RiskFreeRate + $EquityRiskPremium
[decimal]$LongGrowth = '0.0300'
[decimal]$Shares = '545.378090'
[decimal]$ExcessAssets = '863.679'
[decimal]$OpeningDebt = '2236.000'
[decimal]$BookEquity = '179.636'
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + $BookEquity)
[decimal]$Period1DebtRate = (([decimal]'591' * [decimal]'0.0554') + ([decimal]'700' * [decimal]'0.0567') + [decimal]'2.700') / $OpeningDebt
[decimal]$RefinancingRate = (([decimal]'591' * [decimal]'0.0554') + ([decimal]'700' * [decimal]'0.0567')) / ([decimal]'591' + [decimal]'700')
[decimal]$TaxRate = '0.2700'
[decimal]$OpeningOldNOL = '600.000'
[decimal]$OpeningPost2017NOL = '3700.000'
[decimal]$OpeningNWC = ([decimal]'100.449' + [decimal]'121.519') - [decimal]'858.953' - [decimal]'17.997' - ([decimal]'1029.824' - [decimal]'557.020') - [decimal]'8.762'

function Get-ReviewAbs([decimal]$Value) { if ($Value -lt 0) { return -$Value }; return $Value }
function Get-ReviewMin([decimal]$A,[decimal]$B) { if ($A -lt $B) { return $A }; return $B }
function Get-ReviewMax([decimal]$A,[decimal]$B) { if ($A -gt $B) { return $A }; return $B }
function Get-ReviewP1([decimal]$FY2026,[decimal]$FY2027) { return (($FY2026*[decimal]'37')+($FY2027*[decimal]'328'))/[decimal]'365' }
function Get-ReviewDecimals([string[]]$Values) { [decimal[]]$result = foreach ($value in $Values) { [decimal]$value }; return ,$result }

$CDrivers = [ordered]@{
    Seg=@((Get-ReviewP1 4200 4200),(Get-ReviewP1 1950 2000),(Get-ReviewP1 300 300),(Get-ReviewP1 0 500))
    G=@(
        (Get-ReviewDecimals @('0','0.04','0.035','0.03','0.03','0.028','0.028','0.028','0.028','0.028')),
        (Get-ReviewDecimals @('0','0.06','0.05','0.045','0.04','0.035','0.03','0.03','0.03','0.03')),
        (Get-ReviewDecimals @('0','0.025','0.025','0.025','0.03','0.03','0.03','0.03','0.03','0.03')),
        (Get-ReviewDecimals @('0','0.15','0.10','0.08','0.06','0.05','0.04','0.035','0.03','0.03'))
    )
    Margin=(Get-ReviewDecimals @('-0.03','0','0.03','0.04','0.05','0.06','0.065','0.07','0.075','0.08'))
    DA=(Get-ReviewDecimals @('0.047','0.046','0.045','0.044','0.043','0.042','0.041','0.04','0.04','0.04'))
    Capex=(Get-ReviewDecimals @('0.008','0.008','0.008','0.0085','0.009','0.0095','0.01','0.01','0.01','0.01'))
    Other=(Get-ReviewDecimals @('0.03','0.03','0.03','0.028','0.026','0.024','0.023','0.022','0.022','0.022'))
    NWC=(Get-ReviewDecimals @('-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.01'))
}

function Invoke-IndependentC {
    param(
        [Parameter(Mandatory)][decimal]$Rate,
        [Parameter(Mandatory)][bool]$AllowBorrowing,
        [Parameter(Mandatory)][bool]$HoldPreFade
    )
    [decimal[]]$seg = @([decimal]$CDrivers.Seg[0],[decimal]$CDrivers.Seg[1],[decimal]$CDrivers.Seg[2],[decimal]$CDrivers.Seg[3])
    [decimal]$debt = $OpeningDebt
    [decimal]$nwc = $OpeningNWC
    [decimal]$oldNOL = $OpeningOldNOL
    [decimal]$postNOL = $OpeningPost2017NOL
    [decimal]$df = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            for ($j=0; $j -lt 4; $j++) { $seg[$j] *= (1 + [decimal]$CDrivers.G[$j][$i]) }
        }
        [decimal]$revenue = $seg[0]+$seg[1]+$seg[2]+$seg[3]
        [int]$k = $i
        if ($HoldPreFade -and $i -ge 3) { $k = 2 }
        [decimal]$ebit = $revenue * [decimal]$CDrivers.Margin[$k]
        [decimal]$da = $revenue * [decimal]$CDrivers.DA[$k]
        [decimal]$capex = $revenue * [decimal]$CDrivers.Capex[$k]
        [decimal]$other = $revenue * [decimal]$CDrivers.Other[$i]
        [decimal]$endingNWC = $revenue * [decimal]$CDrivers.NWC[$k]
        [decimal]$wcInvestment = $endingNWC - $nwc
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$netBorrow = 0
        if ($AllowBorrowing) { $netBorrow = $DebtShare * $netInvestment }
        if (($debt + $netBorrow) -lt 0) { $netBorrow = -$debt }
        [decimal]$interestRate = $(if ($i -eq 0) { $Period1DebtRate } else { $RefinancingRate })
        [decimal]$interest = $debt * $interestRate
        [decimal]$ebt = $ebit - $interest
        [decimal]$cashTax = 0
        if ($ebt -le 0) {
            $postNOL -= $ebt
        } else {
            [decimal]$afterOld = $ebt
            [decimal]$oldUsed = Get-ReviewMin $oldNOL $afterOld
            $oldNOL -= $oldUsed
            $afterOld -= $oldUsed
            [decimal]$postUsed = Get-ReviewMin $postNOL ($afterOld * [decimal]'0.80')
            $postNOL -= $postUsed
            $cashTax = ($afterOld - $postUsed) * $TaxRate
        }
        [decimal]$ni = $ebt - $cashTax
        [decimal]$ownerCF = $ni + $da - $capex - $wcInvestment - $other + $netBorrow
        $debt += $netBorrow
        $nwc = $endingNWC
        $df = $df / (1 + $Rate)
        [decimal]$pv = $ownerCF * $df
        $pvExplicit += $pv
        $rows += [pscustomobject]@{P=$i+1;Revenue=$revenue;EBIT=$ebit;Interest=$interest;CashTax=$cashTax;NI=$ni;OwnerCF=$ownerCF;PV=$pv;Debt=$debt;OldNOL=$oldNOL;PostNOL=$postNOL}
    }

    [int]$terminalMarginIndex = $(if ($HoldPreFade) { 2 } else { 9 })
    [decimal]$revenue11 = [decimal]$rows[-1].Revenue * (1 + $LongGrowth)
    [decimal]$ebit11 = $revenue11 * [decimal]$CDrivers.Margin[$terminalMarginIndex]
    [decimal]$nopat11 = $ebit11 * (1 - $TaxRate)
    [decimal]$interest11 = $debt * $RefinancingRate
    [decimal]$ebt11 = $ebit11 - $interest11
    [decimal]$ni11 = $ebt11 - ((Get-ReviewMax 0 $ebt11) * $TaxRate)
    [decimal]$netInvestment11 = ($LongGrowth / $Rate) * $nopat11
    [decimal]$netBorrow11 = $(if ($AllowBorrowing) { $DebtShare * $netInvestment11 } else { [decimal]0 })
    [decimal]$ownerCF11 = $ni11 - $netInvestment11 + $netBorrow11
    [decimal]$terminalValue = $ownerCF11 / ($Rate - $LongGrowth)
    [decimal]$pvTerminal = $terminalValue * $df

    # Full-tax perpetuity plus the separately discounted finite NOL shield.
    [decimal]$pvNOL = 0
    [decimal]$futureEBT = $ebt11
    [decimal]$futureDF = $df
    $shieldRows = @()
    for ($period=11; $period -le 250; $period++) {
        $futureDF = $futureDF / (1 + $Rate)
        if ($futureEBT -gt 0 -and (($oldNOL+$postNOL) -gt 0)) {
            [decimal]$fullTax = $futureEBT * $TaxRate
            [decimal]$afterOld = $futureEBT
            [decimal]$oldUsed = Get-ReviewMin $oldNOL $afterOld
            $oldNOL -= $oldUsed
            $afterOld -= $oldUsed
            [decimal]$postUsed = Get-ReviewMin $postNOL ($afterOld * [decimal]'0.80')
            $postNOL -= $postUsed
            [decimal]$actualTax = ($afterOld - $postUsed) * $TaxRate
            [decimal]$shield = $fullTax - $actualTax
            [decimal]$pvShield = $shield * $futureDF
            $pvNOL += $pvShield
            $shieldRows += [pscustomobject]@{P=$period;EBT=$futureEBT;OldUsed=$oldUsed;PostUsed=$postUsed;Shield=$shield;DF=$futureDF;PV=$pvShield;EndingPostNOL=$postNOL}
        }
        if (($oldNOL+$postNOL) -le [decimal]'0.0000001') { break }
        $futureEBT *= (1 + $LongGrowth)
    }
    [decimal]$equity = $pvExplicit + $pvTerminal + $pvNOL + $ExcessAssets
    [decimal]$perShare = (Get-ReviewMax 0 $equity) / $Shares
    return [pscustomobject]@{Rows=$rows;ShieldRows=$shieldRows;PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;PVNOL=$pvNOL;NetInvestment11=$netInvestment11;NOPAT11=$nopat11;OwnerCF11=$ownerCF11;TerminalValue=$terminalValue;Equity=$equity;PerShare=$perShare}
}

# Small known calculation before result acceptance.
[decimal]$KnownPV = [decimal]'100' / (1 + [decimal]'0.10')
if ((Get-ReviewAbs ($KnownPV-[decimal]'90.90909090909090909090909091')) -gt [decimal]'0.000000000000000000000001') { throw 'Known decimal PV check failed.' }

$CBase = Invoke-IndependentC $BaseRate $true $false
$CMinus = Invoke-IndependentC ($BaseRate-[decimal]'0.01') $true $false
$CPlus = Invoke-IndependentC ($BaseRate+[decimal]'0.01') $true $false
$CNoBorrow = Invoke-IndependentC $BaseRate $false $false
$CHold = Invoke-IndependentC $BaseRate $true $true

if ((Get-ReviewAbs ($CBase.PerShare-$AppliedBaseChange.After)) -gt [decimal]'0.000001') { throw 'Independent C value does not match Refute.' }
if ((Get-ReviewAbs ($CBase.PVNOL/[decimal]$Shares-($AppliedBaseChange.After-$AppliedBaseChange.Before))) -gt [decimal]'0.00001') { throw 'R1 per-share effect did not reproduce.' }

# Reopen the prior driver implementation only to cross-check the sensitivity fixes
# for A, B and D and the old-versus-corrected formulas. Outcome C above is independent.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null
$SensitivityReview = [ordered]@{}
foreach ($id in @('A','B','C','D')) {
    $wrongHold = Invoke-Recomputation $id $BaseDiscountRate $true $true $true $false $true
    $rightHold = Invoke-Recomputation $id $BaseDiscountRate $true $true $true $true $true
    $SensitivityReview[$id] = [ordered]@{WrongHold=$wrongHold.PerShare;RightHold=$rightHold.PerShare}
}
$CMinusWrongR = (Invoke-Recomputation 'C' ($BaseDiscountRate-[decimal]'0.01') $true $false $true $true $false).PerShare
$CMinusRightR = (Invoke-Recomputation 'C' ($BaseDiscountRate-[decimal]'0.01') $true $false $true $true $true).PerShare
$CPlusWrongR = (Invoke-Recomputation 'C' ($BaseDiscountRate+[decimal]'0.01') $true $false $true $true $false).PerShare
$CPlusRightR = (Invoke-Recomputation 'C' ($BaseDiscountRate+[decimal]'0.01') $true $false $true $true $true).PerShare

if ((Get-ReviewAbs ($CMinus.PerShare-$CMinusRightR)) -gt [decimal]'0.000001') { throw 'Independent C minus-100 sensitivity mismatch.' }
if ((Get-ReviewAbs ($CPlus.PerShare-$CPlusRightR)) -gt [decimal]'0.000001') { throw 'Independent C plus-100 sensitivity mismatch.' }
if ((Get-ReviewAbs ($CNoBorrow.PerShare-[decimal]$CorrectedSens.C.NoBorrow)) -gt [decimal]'0.000001') { throw 'Independent C no-borrow sensitivity mismatch.' }
if ((Get-ReviewAbs ($CHold.PerShare-[decimal]$CorrectedSens.C.HoldRatios)) -gt [decimal]'0.000001') { throw 'Independent C hold-ratios sensitivity mismatch.' }

# Final-table integrity.
[decimal]$probabilitySum = 0
[decimal]$weightedExact = 0
$ids = @{}
foreach ($outcome in $FinalOutcomes) {
    if ([string]::IsNullOrWhiteSpace([string]$outcome.ID) -or [string]::IsNullOrWhiteSpace([string]$outcome.Name)) { throw 'Outcome identity missing.' }
    if ($ids.ContainsKey([string]$outcome.ID)) { throw 'Duplicate outcome ID.' }
    $ids[[string]$outcome.ID] = $true
    if (([decimal]$outcome.Probability % [decimal]'0.05') -ne 0) { throw "Probability step failed: $($outcome.ID)" }
    $probabilitySum += [decimal]$outcome.Probability
    $weightedExact += [decimal]$outcome.Probability * [decimal]$outcome.Value
}
if ((Get-ReviewAbs ($probabilitySum-[decimal]'1')) -gt [decimal]'0.000000001') { throw 'Probability sum failed.' }
if (-not $ids.ContainsKey($AppliedBaseChange.ID)) { throw 'Changed outcome is absent from final table.' }
if ((Get-ReviewAbs ([decimal]$FinalOutcomes[2].Value-$AppliedBaseChange.After)) -gt [decimal]'0.000001') { throw 'Change log after-value mismatch.' }

[decimal]$weightedPrinted = 0
foreach ($outcome in $FinalOutcomes) {
    [decimal]$printedValue = [decimal]::Round([decimal]$outcome.Value,2,[MidpointRounding]::AwayFromZero)
    $weightedPrinted += [decimal]$outcome.Probability * $printedValue
}
[decimal]$weightedPrintedCent = [decimal]::Round($weightedPrinted,2,[MidpointRounding]::AwayFromZero)

$parsedObject = ConvertFrom-Json -InputObject $FinalJson
$parsed = @($parsedObject | ForEach-Object { $_ })
if ($parsed.Count -ne $FinalOutcomes.Count) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    [string[]]$properties = @($parsed[$i].PSObject.Properties.Name)
    if (($properties -join ',') -ne 'name,probability,fair_value') { throw "JSON shape failed at index $i." }
    [decimal]$expectedValue = [decimal]::Round([decimal]$FinalOutcomes[$i].Value,2,[MidpointRounding]::AwayFromZero)
    if ([string]$parsed[$i].name -ne [string]$FinalOutcomes[$i].Name) { throw "JSON name mismatch at index $i." }
    if ([decimal]$parsed[$i].probability -ne [decimal]$FinalOutcomes[$i].Probability) { throw "JSON probability mismatch at index $i." }
    if ([decimal]$parsed[$i].fair_value -ne $expectedValue) { throw "JSON value mismatch at index $i." }
}

"KNOWN_CHECK={0:N12}" -f $KnownPV
"C_BASE explicitPV={0:N6}; terminalPV={1:N6}; NOLPV={2:N6}; NOLPS={3:N6}; equity={4:N6}; perShare={5:N6}" -f $CBase.PVExplicit,$CBase.PVTerminal,$CBase.PVNOL,($CBase.PVNOL/$Shares),$CBase.Equity,$CBase.PerShare
"C_TERMINAL NOPAT11={0:N6}; netInvestment11={1:N6}; ownerCF11={2:N6}; terminalValue={3:N6}" -f $CBase.NOPAT11,$CBase.NetInvestment11,$CBase.OwnerCF11,$CBase.TerminalValue
foreach ($row in $CBase.ShieldRows) { "C_SHIELD P{0}: EBT={1:N6}; oldUsed={2:N6}; postUsed={3:N6}; shield={4:N6}; DF={5:N12}; PV={6:N6}; endingPostNOL={7:N6}" -f $row.P,$row.EBT,$row.OldUsed,$row.PostUsed,$row.Shield,$row.DF,$row.PV,$row.EndingPostNOL }
"C_SENS independent minus={0:N6}; plus={1:N6}; noBorrow={2:N6}; hold={3:N6}" -f $CMinus.PerShare,$CPlus.PerShare,$CNoBorrow.PerShare,$CHold.PerShare
foreach ($id in @('A','B','C','D')) { "R2 {0}: wrongHold={1:N6}; correctedHold={2:N6}; effect={3:N6}" -f $id,$SensitivityReview[$id].WrongHold,$SensitivityReview[$id].RightHold,($SensitivityReview[$id].RightHold-$SensitivityReview[$id].WrongHold) }
"R3 C: minusWrongR={0:N6}; minusCorrect={1:N6}; plusWrongR={2:N6}; plusCorrect={3:N6}" -f $CMinusWrongR,$CMinusRightR,$CPlusWrongR,$CPlusRightR
"FINAL probabilitySum={0:N12}; exactWeighted={1:N6}; printedWeightedRaw={2:N6}; printedWeightedCent={3:N2}; jsonCount={4}" -f $probabilitySum,$weightedExact,$weightedPrinted,$weightedPrintedCent,$parsed.Count
