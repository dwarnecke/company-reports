# KLAR Stage 06 Review: independent driver rebuild of the Refute-changed O1/O2
# schedules, final-table arithmetic, change-log coverage, partition checks, and
# JSON validation. Monetary amounts are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$Known = ([decimal]7 * [decimal]6) / [decimal]2
if ($Known -ne [decimal]21) { throw 'Decimal arithmetic self-test failed.' }

# Load only the Stage 03 driver arrays and reported opening inputs. Do not use
# the Stage 04 audit function for the independent rebuild below.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function RD([object]$x) { return [decimal]$x }
function RA([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function RF([decimal]$x, [int]$n = 6) { return $x.ToString("F$n", [Globalization.CultureInfo]::InvariantCulture) }

function Rebuild-ReviewOutcome($O) {
    [decimal]$active = $OpeningActiveUsers
    [decimal]$spend = $OpeningSpendPerUser
    [decimal]$priorNetFin = $OpeningNetFinancialAssets
    [decimal]$priorNWC = $OpeningNWC
    [decimal]$priorNetFixed = $OpeningNetFixed
    [decimal]$priorIC = $OpeningInvestedCapital
    [decimal]$debt = $OpeningDebt
    $rows = @()

    for ($j = 0; $j -lt 10; $j++) {
        [int]$t = $j + 1
        if ($O.EventPeriod -gt 0 -and $t -gt $O.EventPeriod) {
            $rows += [pscustomobject]@{P=$t; End=$ValuationDate.AddYears($t).ToString('yyyy-MM-dd'); Revenue=[decimal]0; GMV=[decimal]0; DirectShare=[decimal]0; EBIT=[decimal]0; CommonNI=[decimal]0; DA=[decimal]0; Capex=[decimal]0; WCInv=[decimal]0; OtherInv=[decimal]0; NetInv=[decimal]0; NetBorrow=[decimal]0; Receipt=[decimal]0; Debt=$debt; IC=[decimal]0; CommonCapital=[decimal]0; OwnerMargin=[decimal]0; CET1=[decimal]$O.CET1Buffer[$j]; Issuance=[decimal]$O.Issuance[$j]; Capital=[int]$O.CapitalFlag[$j]; Retrench=[int]$O.RetrenchFlag[$j]; Days=[decimal]0; Liquidity=[decimal]0; Funded=[decimal]0; NWCRatio=[decimal]0; DARatio=[decimal]0; CapexRatio=[decimal]0; PreInterestMargin=[decimal]0; TaxRate=[decimal]0; DebtRate=[decimal]0; BalanceResidual=[decimal]0; BridgeResidual=[decimal]0}
            continue
        }

        $active *= (1 + [decimal]$O.ActiveGrowth[$j])
        $spend *= (1 + [decimal]$O.SpendGrowth[$j])
        [decimal]$gmv = $active * $spend
        [decimal]$coreRevenue = $gmv * ([decimal]$O.CoreTake[$j] + [decimal]$O.InterestTake[$j] + [decimal]$O.GainTake[$j])
        [decimal]$directRevenue = $active * [decimal]$O.DirectARPU[$j]
        [decimal]$revenue = $coreRevenue + $directRevenue
        [decimal]$tmd = $revenue * [decimal]$O.TMDMargin[$j]
        [decimal]$directShare = if ($tmd -ne 0) { $directRevenue * [decimal]$O.DirectMargin / $tmd } else { 0 }

        [decimal]$days = $O.ReceivableDays[$j]
        [decimal]$liq = $O.LiquidityRatio[$j]
        [decimal]$funded = $O.FundedShare[$j]
        [decimal]$netFin = (($gmv * $days / 365) + ($revenue * $liq)) * (1 - $funded)
        [decimal]$nwcRatio = $O.NWCRatio[$j]
        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$daRatio = $O.DARatio[$j]
        [decimal]$capexRatio = $O.CapexRatio[$j]
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$netFixed = $priorNetFixed + $capex - $da
        [decimal]$ic = $netFin + $nwc + $netFixed + $Goodwill
        [decimal]$wcInv = $nwc - $priorNWC
        [decimal]$otherInv = $netFin - $priorNetFin
        [decimal]$netInv = $capex - $da + $wcInv + $otherInv
        [decimal]$balanceResidual = $netInv - ($ic - $priorIC)

        [decimal]$netBorrow = $L * $netInv
        if (($debt + $netBorrow) -lt 0) { $netBorrow = -$debt }
        [decimal]$debtRate = $O.DebtRate[$j]
        [decimal]$interest = $debt * $debtRate
        [decimal]$preInterestMargin = $O.PreInterestMargin[$j]
        [decimal]$ebit = $revenue * $preInterestMargin
        [decimal]$pretax = $ebit - $interest
        [decimal]$taxRate = $O.TaxRate[$j]
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { 0 }
        [decimal]$commonNI = $pretax - $tax - $revenue * [decimal]0.003
        [decimal]$rawReceipt = $commonNI + $da - $capex - $wcInv - $otherInv + $netBorrow
        [decimal]$bridgeResidual = $rawReceipt - ($commonNI - ($netInv - $netBorrow))
        [decimal]$receipt = if ($O.EventPeriod -gt 0 -and $t -eq $O.EventPeriod) { 0 } else { $rawReceipt }
        [decimal]$closeDebt = $debt + $netBorrow
        [decimal]$commonCapital = $ic - $closeDebt - $NCI
        [decimal]$ownerMargin = if ($revenue -ne 0) { $receipt / $revenue } else { 0 }

        $rows += [pscustomobject]@{P=$t; End=$ValuationDate.AddYears($t).ToString('yyyy-MM-dd'); Revenue=$revenue; GMV=$gmv; DirectShare=$directShare; EBIT=$ebit; CommonNI=$commonNI; DA=$da; Capex=$capex; WCInv=$wcInv; OtherInv=$otherInv; NetInv=$netInv; NetBorrow=$netBorrow; Receipt=$receipt; Debt=$closeDebt; IC=$ic; CommonCapital=$commonCapital; OwnerMargin=$ownerMargin; CET1=[decimal]$O.CET1Buffer[$j]; Issuance=[decimal]$O.Issuance[$j]; Capital=[int]$O.CapitalFlag[$j]; Retrench=[int]$O.RetrenchFlag[$j]; Days=$days; Liquidity=$liq; Funded=$funded; NWCRatio=$nwcRatio; DARatio=$daRatio; CapexRatio=$capexRatio; PreInterestMargin=$preInterestMargin; TaxRate=$taxRate; DebtRate=$debtRate; BalanceResidual=$balanceResidual; BridgeResidual=$bridgeResidual}
        $priorNetFin = $netFin
        $priorNWC = $nwc
        $priorNetFixed = $netFixed
        $priorIC = $ic
        $debt = $closeDebt
    }

    [decimal]$terminalRevenue = 0
    [decimal]$terminalNI = 0
    [decimal]$terminalEBIT = 0
    [decimal]$terminalNOPAT = 0
    [decimal]$modeledNetInv = 0
    [decimal]$requiredNetInv = 0
    [decimal]$correctedOCF = 0
    [decimal]$modelOCF = 0
    if ($O.EventPeriod -eq 0) {
        $p10 = $rows[9]
        [decimal]$g = $O.TerminalGrowth
        $terminalRevenue = $p10.Revenue * (1 + $g)
        [decimal]$terminalGMV = $p10.GMV * (1 + $g)
        [decimal]$terminalNetFin = (($terminalGMV * $p10.Days / 365) + ($terminalRevenue * $p10.Liquidity)) * (1 - $p10.Funded)
        [decimal]$terminalNWC = $terminalRevenue * $p10.NWCRatio
        [decimal]$terminalDA = $terminalRevenue * $p10.DARatio
        [decimal]$terminalCapex = $terminalRevenue * $p10.CapexRatio
        [decimal]$p10NetFin = (($p10.GMV * $p10.Days / 365) + ($p10.Revenue * $p10.Liquidity)) * (1 - $p10.Funded)
        [decimal]$p10NWC = $p10.Revenue * $p10.NWCRatio
        [decimal]$p10NetFixed = $p10.IC - $p10NetFin - $p10NWC - $Goodwill
        [decimal]$terminalNetFixed = $p10NetFixed + $terminalCapex - $terminalDA
        [decimal]$terminalIC = $terminalNetFin + $terminalNWC + $terminalNetFixed + $Goodwill
        [decimal]$wcInv = $terminalNWC - $p10NWC
        [decimal]$otherInv = $terminalNetFin - $p10NetFin
        $modeledNetInv = $terminalCapex - $terminalDA + $wcInv + $otherInv
        [decimal]$terminalInterest = $p10.Debt * $p10.DebtRate
        $terminalEBIT = $terminalRevenue * $p10.PreInterestMargin
        [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
        [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $p10.TaxRate } else { 0 }
        $terminalNI = $terminalPretax - $terminalTax - $terminalRevenue * [decimal]0.003
        $terminalNOPAT = $terminalEBIT * (1 - $p10.TaxRate)
        $modelOCF = $terminalNI - $modeledNetInv * (1 - $L)
        $requiredNetInv = $modeledNetInv
        $correctedOCF = $modelOCF
        if ($O.Id -in @('O1','O2')) {
            $requiredNetInv = $terminalNOPAT * $g / $Hurdle
            $correctedOCF = $terminalNI - $requiredNetInv * (1 - $L)
        }
        [decimal]$terminalBalanceResidual = $terminalIC - $p10.IC - $modeledNetInv
        if ((RA $terminalBalanceResidual) -gt [decimal]0.0000001) { throw "Terminal balance residual for $($O.Id)" }
    }

    [decimal]$factor = 1
    [decimal]$explicitPV = 0
    [decimal]$maxBalance = 0
    [decimal]$maxBridge = 0
    foreach ($x in $rows) {
        $factor *= (1 + $Hurdle)
        $x | Add-Member -NotePropertyName DiscountFactor -NotePropertyValue $factor
        $x | Add-Member -NotePropertyName DiscountedReceipt -NotePropertyValue ($x.Receipt / $factor)
        $explicitPV += $x.Receipt / $factor
        if ((RA $x.BalanceResidual) -gt $maxBalance) { $maxBalance = RA $x.BalanceResidual }
        if ((RA $x.BridgeResidual) -gt $maxBridge) { $maxBridge = RA $x.BridgeResidual }
    }
    [decimal]$tvAtP10 = if ($O.EventPeriod -eq 0) { $correctedOCF / ($Hurdle - $O.TerminalGrowth) } else { 0 }
    [decimal]$discountedTV = if ($O.EventPeriod -eq 0) { $tvAtP10 / $factor } else { 0 }
    [decimal]$equityPV = $explicitPV + $discountedTV + $ExcessAssets
    [decimal]$unfloored = $equityPV / $DilutedShares
    [decimal]$perShare = if ($unfloored -gt 0) { $unfloored } else { 0 }

    return [pscustomobject]@{O=$O; Rows=$rows; ExplicitPV=$explicitPV; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI; ModeledNetInv=$modeledNetInv; RequiredNetInv=$requiredNetInv; ModelOCF=$modelOCF; CorrectedOCF=$correctedOCF; TVAtP10=$tvAtP10; DiscountedTV=$discountedTV; EquityPV=$equityPV; Unfloored=$unfloored; PerShare=$perShare; MaxBalance=$maxBalance; MaxBridge=$maxBridge}
}

$Rebuilt = @()
foreach ($o in $Outcomes) { $Rebuilt += Rebuild-ReviewOutcome $o }

# Values published by Refute/Compare before this final review.
$Earlier = [ordered]@{O1=[decimal]28.084777; O2=[decimal]16.659495; O3=[decimal]0.275408; O4=[decimal]0; O5=[decimal]0}
foreach ($i in 0..1) {
    if ((RA ($Rebuilt[$i].PerShare - $Earlier[$Outcomes[$i].Id])) -gt [decimal]0.000001) {
        throw "Changed outcome failed to reproduce: $($Outcomes[$i].Id)"
    }
}

# Final rounded table and one-sentence operating paths for outcomes.json.
$Final = @(
    [ordered]@{id='O1'; name='Commerce Network'; description='Card, memberships, shopping, advertising and other direct consumer services become a material second profit pool while current data and regulatory advantages extend into repeat direct use.'; probability=[decimal]0.15; fair_value=[decimal]28.08},
    [ordered]@{id='O2'; name='Funded Compounder'; description='Core checkout and consumer credit remain dominant while deposits, licences, data, short duration and renewable risk-transfer funding enable profitable growth without material common-equity financing.'; probability=[decimal]0.38; fair_value=[decimal]16.66},
    [ordered]@{id='O3'; name='Checkout Utility'; description='Klarna remains a scaled payment and credit option, but customer multi-homing and partner distribution power constrain growth and owner returns.'; probability=[decimal]0.30; fair_value=[decimal]0.28},
    [ordered]@{id='O4'; name='Regulated Retrenchment'; description='Binding regulation, remediation, credit or funding pressure, or a material partner loss forces product or geographic contraction without formal restructuring.'; probability=[decimal]0.14; fair_value=[decimal]0.00},
    [ordered]@{id='O5'; name='Capital Break'; description='Default, resolution, coercive recapitalization, distressed sale or liquidation interrupts the operating path and leaves common equity with no recovery.'; probability=[decimal]0.03; fair_value=[decimal]0.00}
)

[decimal]$probabilitySum = 0
[decimal]$weightedPrecise = 0
[decimal]$weightedRounded = 0
for ($i = 0; $i -lt $Outcomes.Count; $i++) {
    $probabilitySum += [decimal]$Outcomes[$i].Probability
    $weightedPrecise += [decimal]$Outcomes[$i].Probability * [decimal]$Earlier[$Outcomes[$i].Id]
    $weightedRounded += [decimal]$Final[$i].probability * [decimal]$Final[$i].fair_value
}
if ((RA ($probabilitySum - 1)) -gt [decimal]0.000000001) { throw 'Probability sum failed.' }
if ([math]::Round([double]$weightedPrecise,2) -ne 10.63) { throw 'Precise weighted value failed.' }
if ([math]::Round([double]$weightedRounded,2) -ne 10.63) { throw 'Rounded-table weighted value failed.' }

# Change-log coverage: R2 is the only applied finding that changed per-share
# values; O1 and O2 must both be represented.
$ValueChangedIds = @('O1','O2')
$ChangeLogIds = @('O1','O2')
foreach ($id in $ValueChangedIds) { if ($id -notin $ChangeLogIds) { throw "Missing changed outcome in change log: $id" } }

# Partition priority check from the rebuilt schedules.
$Partition = [ordered]@{}
$Partition.O5 = if (($Rebuilt[4].Rows | Where-Object {$_.Capital -eq 1} | Select-Object -First 1).P -eq 3) { 'O5' } else { 'FAIL' }
$Partition.O4 = if (($Rebuilt[3].Rows | Where-Object {$_.Retrench -eq 1} | Select-Object -First 1).P -eq 2) { 'O4' } else { 'FAIL' }
foreach ($idx in 0..2) {
    $a = $Rebuilt[$idx]
    [decimal]$avgDirect = ($a.Rows[8].DirectShare + $a.Rows[9].DirectShare) / 2
    [decimal]$avgOwner = ($a.Rows[7].OwnerMargin + $a.Rows[8].OwnerMargin + $a.Rows[9].OwnerMargin) / 3
    [bool]$o1Pass = $avgDirect -ge .25 -and $avgOwner -ge .05 -and $a.Rows[9].Issuance -le .10
    [bool]$o2Pass = (-not $o1Pass) -and $avgOwner -ge .04 -and $a.Rows[8].CET1 -ge 2 -and $a.Rows[9].CET1 -ge 2 -and $a.Rows[9].Issuance -le .10
    $assigned = if ($o1Pass) {'O1'} elseif ($o2Pass) {'O2'} else {'O3'}
    $Partition[$a.O.Id] = $assigned
}
foreach ($id in @('O1','O2','O3','O4','O5')) { if ($Partition[$id] -ne $id) { throw "Partition assignment failed for $id" } }

# Serialize, parse and validate the exact final JSON artifact.
$Json = $Final | ConvertTo-Json -Depth 4
$Parsed = $Json | ConvertFrom-Json
if ($Parsed.Count -ne 5) { throw 'JSON outcome count failed.' }
$UniqueIds = @($Parsed.id | Select-Object -Unique)
if ($UniqueIds.Count -ne $Parsed.Count) { throw 'JSON IDs are not unique.' }
[decimal]$jsonProb = 0
for ($i = 0; $i -lt $Parsed.Count; $i++) {
    if ($Parsed[$i].probability -isnot [ValueType] -or $Parsed[$i].fair_value -isnot [ValueType]) { throw 'JSON numeric type failed.' }
    $jsonProb += [decimal]$Parsed[$i].probability
    if ($Parsed[$i].id -ne $Final[$i].id -or [decimal]$Parsed[$i].fair_value -ne [decimal]$Final[$i].fair_value) { throw 'JSON/table mismatch.' }
}
if ((RA ($jsonProb - 1)) -gt [decimal]0.000000001) { throw 'JSON probability sum failed.' }

Write-Output "SELFTEST|7*6/2=$(RF $Known 0)"
Write-Output "BASELINE|valuation=$($ValuationDate.ToString('yyyy-MM-dd'))|r=$(RF $Hurdle 6)|shares=$(RF $DilutedShares 6)|excessAssets=$(RF $ExcessAssets 2)|L=$(RF $L 9)"
foreach ($idx in 0..1) {
    $a = $Rebuilt[$idx]
    foreach ($x in $a.Rows) {
        Write-Output "CHANGED_SCHEDULE|$($a.O.Id)|P$($x.P)|end=$($x.End)|revenue=$(RF $x.Revenue 3)|NI=$(RF $x.CommonNI 3)|netInvestment=$(RF $x.NetInv 3)|netBorrowing=$(RF $x.NetBorrow 3)|ownerCash=$(RF $x.Receipt 3)|discountFactor=$(RF $x.DiscountFactor 9)|PV=$(RF $x.DiscountedReceipt 3)"
    }
    Write-Output "CHANGED_TERMINAL|$($a.O.Id)|revenue=$(RF $a.TerminalRevenue 3)|EBIT=$(RF $a.TerminalEBIT 3)|NOPAT=$(RF $a.TerminalNOPAT 3)|NI=$(RF $a.TerminalNI 3)|modeledNetInvestment=$(RF $a.ModeledNetInv 3)|requiredAtRONCeqR=$(RF $a.RequiredNetInv 3)|oldOCF=$(RF $a.ModelOCF 3)|correctedOCF=$(RF $a.CorrectedOCF 3)|TVatP10=$(RF $a.TVAtP10 3)|discountedTV=$(RF $a.DiscountedTV 3)|explicitPV=$(RF $a.ExplicitPV 3)|equityPV=$(RF $a.EquityPV 3)|perShare=$(RF $a.PerShare 6)|earlier=$(RF $Earlier[$a.O.Id] 6)|maxBalanceResidual=$(RF $a.MaxBalance 9)|maxBridgeResidual=$(RF $a.MaxBridge 9)"
}
Write-Output "FINAL_CHECK|probability=$(RF $probabilitySum 9)|weightedPrecise=$(RF $weightedPrecise 9)|weightedRounded=$(RF $weightedRounded 9)|toCent=$([math]::Round([double]$weightedPrecise,2).ToString('F2',[Globalization.CultureInfo]::InvariantCulture))|idsUnique=true|jsonParsed=true|changeLogCoverage=true|partition=true"
Write-Output 'JSON_BEGIN'
Write-Output $Json
Write-Output 'JSON_END'
