$ErrorActionPreference = 'Stop'

# SAP review-stage independent recomputation.
# EUR millions except ratios and EUR per ADS-equivalent share.
# Inputs are stated here rather than imported from an earlier-stage script.

'KNOWN DECIMAL TEST'
$known = [decimal]10 / [decimal]4
'10 / 4 = {0}' -f $known
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

# TTM reported inputs: FY2025 + 9M2026 - 9M2025.
$reported = [ordered]@{
    Revenue             = [decimal[]]@(36800,29703,27116)
    NetIncomeCommon     = [decimal[]]@(7161,6360,5481)
    DA                  = [decimal[]]@(1311,954,986)
    Capex               = [decimal[]]@(739,521,559)
    SBC                 = [decimal[]]@(1695,1227,1379)
    CoreServicesRevenue = [decimal[]]@(3953,2884,2985)
}

$ttm = [ordered]@{}
foreach ($line in $reported.Keys) {
    $v = $reported[$line]
    $ttm[$line] = $v[0] + $v[1] - $v[2]
}
$fyWc = -[decimal](-388 - 1315 - 308 + 1336)
$cyWc = -[decimal](-142 - 55 - 564 + 1371)
$pyWc = -[decimal](679 - 365 - 1676 + 1492)
$ttmWc = $fyWc + $cyWc - $pyWc
$fyBorrow = [decimal](2 - 3191)
$cyBorrow = [decimal](4663 - 2278)
$pyBorrow = [decimal](2 - 2106)
$leasePrincipal = [decimal](299 + 182 - 204)
$ttmBorrow = $fyBorrow + $cyBorrow - $pyBorrow - $leasePrincipal
$ttmAcquisitions = [decimal](702 + 1829 - 700)
$ttmOwnerCash = $ttm.NetIncomeCommon + $ttm.DA - $ttm.Capex - $ttmWc - $ttmAcquisitions + $ttmBorrow

# Common valuation inputs.
$valuationDate = [datetime]'2026-11-15'
$treasury10Year = [decimal]0.0515
$impliedErp = [decimal]0.0441
$r = $treasury10Year + $impliedErp
$shares = [decimal]1151.677
$assetBaseBeforeBuybacks = [decimal](6260 + 6716)
$postBalanceBuybacks = [decimal](1.866261 + 1.862771 + 1.863214 + 1.888545 + 1.873055 + 1.877576 + 1.913519 + 1.938202 + 1.960188 + 1.976736 + 1.63898088 + 2.020080 + 1.993506 + 2.015686 + 2.058571 + 0.59070482 + 2.134734 + 2.148032 + 2.140349 + 2.119346 + 2.093269 + 2.124310 + 2.095977 + 87.76683512 + 1.26671569 + 2.176284 + 2.102437)
$excessAssets = $assetBaseBeforeBuybacks - $postBalanceBuybacks
$reportedEquity = [decimal]46461
$fundedDebt = [decimal]8550
$oldLeaseDebt = [decimal]1684
$newLeaseDebt = [decimal]1735
$oldDebt = $fundedDebt + $oldLeaseDebt
$newDebt = $fundedDebt + $newLeaseDebt
$nciRevenueRatio = [decimal]0.002
$interestRates = [decimal[]]@(0.035,0.0375,0.0375,0.040,0.040,0.040,0.040,0.040,0.040,0.040)

# Period 1 timing: 46/92 of Q4 2026 plus 319/365 of FY2027.
$fy2025Revenue = [decimal]36800
$fy2026Revenue = $fy2025Revenue * (1 + [decimal]0.106)
$impliedQ4Revenue = $fy2026Revenue - [decimal]29703
$futureQ4Revenue = $impliedQ4Revenue * ([decimal]46 / [decimal]92)

function Interpolate-Ratio {
    param([decimal]$P1,[decimal]$P5,[decimal]$P10,[int]$Period)
    if ($Period -le 5) {
        return $P1 + ($P5 - $P1) * ([decimal]($Period - 1) / [decimal]4)
    }
    return $P5 + ($P10 - $P5) * ([decimal]($Period - 5) / [decimal]5)
}

function Get-DecimalAbs {
    param([decimal]$Value)
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function New-Outcome {
    param([string]$ID,[string]$Name,[decimal]$Probability,[decimal]$FY27Growth,[decimal]$CoreShare,
          [decimal[]]$RevenueGrowth,[decimal[]]$CoreGrowth,[decimal[]]$Op,[decimal[]]$DA,
          [decimal[]]$Capex,[decimal[]]$Other,[decimal[]]$Tax,[decimal]$WC,[decimal]$G)
    [pscustomobject]@{ID=$ID;Name=$Name;Probability=$Probability;FY27Growth=$FY27Growth;CoreShare=$CoreShare;
        RevenueGrowth=$RevenueGrowth;CoreGrowth=$CoreGrowth;Op=$Op;DA=$DA;Capex=$Capex;Other=$Other;Tax=$Tax;WC=$WC;G=$G}
}

$outcomes = @(
    (New-Outcome 'O1' 'Suite migration compounding' 0.47 0.11 0.095 ([decimal[]]@(0.10,0.10,0.08,0.08,0.06,0.06,0.06,0.06,0.05)) ([decimal[]]@(-0.04,-0.04,-0.03,-0.02,-0.01,0,0.005,0.01,0.01)) ([decimal[]]@(0.270,0.315,0.325)) ([decimal[]]@(0.032,0.025,0.020)) ([decimal[]]@(0.021,0.020,0.018)) ([decimal[]]@(0.030,0.025,0.029)) ([decimal[]]@(0.290,0.280,0.280)) 0.05 0.030),
    (New-Outcome 'O2' 'Migration deferral' 0.25 0.06 0.105 ([decimal[]]@(0.06,0.06,0.04,0.04,0.03,0.03,0.03,0.03,0.03)) ([decimal[]]@(-0.05,-0.05,-0.04,-0.03,-0.02,-0.01,0,0,0)) ([decimal[]]@(0.240,0.245,0.260)) ([decimal[]]@(0.033,0.030,0.025)) ([decimal[]]@(0.022,0.022,0.020)) ([decimal[]]@(0.030,0.030,0.036)) ([decimal[]]@(0.290,0.280,0.280)) 0.02 0.025),
    (New-Outcome 'O3' 'AI platform breakout' 0.18 0.13 0.085 ([decimal[]]@(0.13,0.13,0.11,0.11,0.10,0.10,0.09,0.08,0.05)) ([decimal[]]@(-0.08,-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02,0)) ([decimal[]]@(0.290,0.360,0.390)) ([decimal[]]@(0.033,0.025,0.020)) ([decimal[]]@(0.025,0.022,0.022)) ([decimal[]]@(0.040,0.035,0.028)) ([decimal[]]@(0.290,0.280,0.280)) 0.08 0.035),
    (New-Outcome 'O4' 'Agent disintermediation' 0.10 0.01 0.115 ([decimal[]]@(0.01,-0.02,-0.02,-0.02,-0.04,-0.04,-0.03,-0.015,0.005)) ([decimal[]]@(-0.06,-0.06,-0.06,-0.06,-0.05,-0.04,-0.03,-0.02,0)) ([decimal[]]@(0.200,0.150,0.110)) ([decimal[]]@(0.035,0.035,0.030)) ([decimal[]]@(0.025,0.025,0.022)) ([decimal[]]@(0.030,0.025,0.0203)) ([decimal[]]@(0.290,0.270,0.270)) 0.02 0.015)
)

function Build-Outcome {
    param([pscustomobject]$Outcome,[decimal]$OpeningDebt,[decimal]$TerminalReturnCap=[decimal]0)

    $openingIC = $reportedEquity + $OpeningDebt - $assetBaseBeforeBuybacks
    $lenderShare = $OpeningDebt / $openingIC
    $fy2027Revenue = $fy2026Revenue * (1 + $Outcome.FY27Growth)
    $period1Revenue = $futureQ4Revenue + $fy2027Revenue * ([decimal]319 / [decimal]365)
    $rows = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = $ttm.Revenue
    $priorCore = $ttm.CoreServicesRevenue
    $priorIC = $openingIC
    $priorDebt = $OpeningDebt

    for ($p=1; $p -le 10; $p++) {
        if ($p -eq 1) {
            $revenue = $period1Revenue
            $core = $revenue * $Outcome.CoreShare
        } else {
            $revenue = $priorRevenue * (1 + $Outcome.RevenueGrowth[$p-2])
            $core = $priorCore * (1 + $Outcome.CoreGrowth[$p-2])
        }
        $opMargin = Interpolate-Ratio $Outcome.Op[0] $Outcome.Op[1] $Outcome.Op[2] $p
        $daRatio = Interpolate-Ratio $Outcome.DA[0] $Outcome.DA[1] $Outcome.DA[2] $p
        $capexRatio = Interpolate-Ratio $Outcome.Capex[0] $Outcome.Capex[1] $Outcome.Capex[2] $p
        $otherRatio = Interpolate-Ratio $Outcome.Other[0] $Outcome.Other[1] $Outcome.Other[2] $p
        $taxRate = Interpolate-Ratio $Outcome.Tax[0] $Outcome.Tax[1] $Outcome.Tax[2] $p
        $opProfit = $revenue * $opMargin
        $interest = $priorDebt * $interestRates[$p-1]
        $pbt = $opProfit - $interest
        $tax = $pbt * $taxRate
        $nci = $revenue * $nciRevenueRatio
        $ni = $pbt - $tax - $nci
        $nopat = $opProfit * (1 - $taxRate)
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $wc = ($revenue - $priorRevenue) * $Outcome.WC
        $other = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = $lenderShare * $netInvestment
        $ownerCash = $ni + $da - $capex - $wc - $other + $netBorrowing
        $closeIC = $priorIC + $netInvestment
        $closeDebt = $priorDebt + $netBorrowing
        $closeEquity = $closeIC - $closeDebt
        $rows.Add([pscustomobject]@{P=$p;End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd');Revenue=$revenue;Core=$core;
            OpMargin=$opMargin;OpProfit=$opProfit;Interest=$interest;TaxRate=$taxRate;NI=$ni;NOPAT=$nopat;DA=$da;Capex=$capex;
            WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;
            OpenIC=$priorIC;CloseIC=$closeIC;OpenDebt=$priorDebt;CloseDebt=$closeDebt;CloseEquity=$closeEquity})
        $priorRevenue=$revenue; $priorCore=$core; $priorIC=$closeIC; $priorDebt=$closeDebt
    }

    $p10 = $rows[9]
    $tRevenue = $p10.Revenue * (1 + $Outcome.G)
    $tOpMargin = $Outcome.Op[2]
    $tDa = $tRevenue * $Outcome.DA[2]
    $tCapex = $tRevenue * $Outcome.Capex[2]
    $tOther = $tRevenue * $Outcome.Other[2]
    $tTaxRate = $Outcome.Tax[2]
    $tOpProfit = $tRevenue * $tOpMargin
    $tInterest = $p10.CloseDebt * $interestRates[9]
    $tPbt = $tOpProfit - $tInterest
    $tNi = $tPbt * (1 - $tTaxRate) - $tRevenue * $nciRevenueRatio
    $tNopat = $tOpProfit * (1 - $tTaxRate)
    $tWc = ($tRevenue - $p10.Revenue) * $Outcome.WC
    $tNetInvestment = $tCapex - $tDa + $tWc + $tOther
    $uncappedReturn = $Outcome.G / ($tNetInvestment / $tNopat)
    if (($TerminalReturnCap -gt 0) -and ($uncappedReturn -gt $TerminalReturnCap)) {
        $tNetInvestment = $tNopat * $Outcome.G / $TerminalReturnCap
        $tOther = $tNetInvestment - $tCapex + $tDa - $tWc
    }
    $tNetBorrowing = $lenderShare * $tNetInvestment
    $tOwnerCash = $tNi + $tDa - $tCapex - $tWc - $tOther + $tNetBorrowing
    $tCloseIC = $p10.CloseIC + $tNetInvestment
    $terminal = [pscustomobject]@{Revenue=$tRevenue;OpMargin=$tOpMargin;NI=$tNi;NOPAT=$tNopat;DA=$tDa;Capex=$tCapex;
        WC=$tWc;Other=$tOther;NetInvestment=$tNetInvestment;NetBorrowing=$tNetBorrowing;OwnerCash=$tOwnerCash;
        OpenIC=$p10.CloseIC;CloseIC=$tCloseIC;ReinvestmentRate=$tNetInvestment/$tNopat;
        ImpliedReturn=$Outcome.G/($tNetInvestment/$tNopat)}
    [pscustomobject]@{Outcome=$Outcome;OpeningDebt=$OpeningDebt;OpeningIC=$openingIC;L=$lenderShare;Rows=$rows;Terminal=$terminal}
}

function Value-Outcome {
    param([pscustomobject]$Model)
    $factor = [decimal]1
    $pvForecast = [decimal]0
    foreach ($row in $Model.Rows) {
        $factor *= (1 + $r)
        $pvForecast += $row.OwnerCash / $factor
    }
    $tv = $Model.Terminal.OwnerCash / ($r - $Model.Outcome.G)
    $pvTerminal = $tv / $factor
    $unfloored = $pvForecast + $pvTerminal + $excessAssets
    $equity = if ($unfloored -lt 0) { [decimal]0 } else { $unfloored }
    [pscustomobject]@{PVForecast=$pvForecast;TV=$tv;PVTerminal=$pvTerminal;Unfloored=$unfloored;Equity=$equity;PerShare=$equity/$shares}
}

function Assert-Model {
    param([pscustomobject]$Model)
    foreach ($row in $Model.Rows) {
        $bridge = $row.NI + $row.DA - $row.Capex - $row.WC - $row.Other + $row.NetBorrowing
        if ((Get-DecimalAbs ($bridge-$row.OwnerCash)) -gt [decimal]0.000001) { throw "$($Model.Outcome.ID) owner-cash bridge failed" }
        if ((Get-DecimalAbs (($row.OpenIC+$row.NetInvestment)-$row.CloseIC)) -gt [decimal]0.000001) { throw "$($Model.Outcome.ID) IC roll failed" }
        if ((Get-DecimalAbs (($row.CloseDebt+$row.CloseEquity)-$row.CloseIC)) -gt [decimal]0.000001) { throw "$($Model.Outcome.ID) balance sheet failed" }
    }
}

# Final models. O3's terminal return is capped at the independently calculated O1 return.
$o1 = $outcomes | Where-Object ID -eq 'O1'
$o1Model = Build-Outcome $o1 $newDebt
$switchingCostReturn = $o1Model.Terminal.ImpliedReturn
$final = [ordered]@{}
foreach ($o in $outcomes) {
    $cap = if ($o.ID -eq 'O3') { $switchingCostReturn } else { [decimal]0 }
    $model = Build-Outcome $o $newDebt $cap
    Assert-Model $model
    $final[$o.ID] = [pscustomobject]@{Model=$model;Value=(Value-Outcome $model)}
}

# Isolated applied-finding reproductions.
# C1 had not yet occurred when R1 was applied, so R1 uses O1's then-current 10% FY2027 driver.
$o1OldDriver = New-Outcome 'O1' 'Suite migration compounding' 0.47 0.10 0.095 ([decimal[]]@(0.10,0.10,0.08,0.08,0.06,0.06,0.06,0.06,0.05)) ([decimal[]]@(-0.04,-0.04,-0.03,-0.02,-0.01,0,0.005,0.01,0.01)) ([decimal[]]@(0.270,0.315,0.325)) ([decimal[]]@(0.032,0.025,0.020)) ([decimal[]]@(0.021,0.020,0.018)) ([decimal[]]@(0.030,0.025,0.029)) ([decimal[]]@(0.290,0.280,0.280)) 0.05 0.030
$r1Effects = [ordered]@{}
foreach ($o in $outcomes) {
    $testOutcome = if ($o.ID -eq 'O1') { $o1OldDriver } else { $o }
    # R1 also preceded R4: test debt using uncapped O3.
    $capForR1 = [decimal]0
    $vOld = Value-Outcome (Build-Outcome $testOutcome $oldDebt $capForR1)
    $vNew = Value-Outcome (Build-Outcome $testOutcome $newDebt $capForR1)
    $r1Effects[$o.ID] = $vNew.PerShare - $vOld.PerShare
}
$o3 = $outcomes | Where-Object ID -eq 'O3'
$o3Uncapped = Value-Outcome (Build-Outcome $o3 $newDebt)
$o3Capped = $final.O3.Value
$r4Effect = $o3Capped.PerShare - $o3Uncapped.PerShare

$o1OldValue = Value-Outcome (Build-Outcome $o1OldDriver $newDebt)
$c1Effect = $final.O1.Value.PerShare - $o1OldValue.PerShare

$expected = [ordered]@{O1=[decimal]170.518294;O2=[decimal]100.916890;O3=[decimal]250.707496;O4=[decimal]39.906018}
$probabilitySum = [decimal]0
$weightedExact = [decimal]0
$weightedRoundedOutcomes = [decimal]0
foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $weightedExact += $o.Probability * $final[$o.ID].Value.PerShare
    $weightedRoundedOutcomes += $o.Probability * [decimal]::Round($final[$o.ID].Value.PerShare,2,[MidpointRounding]::AwayFromZero)
    if ((Get-DecimalAbs ($final[$o.ID].Value.PerShare-$expected[$o.ID])) -gt [decimal]0.000001) { throw "$($o.ID) differs from earlier-stage value" }
}
if ((Get-DecimalAbs ($probabilitySum-[decimal]1)) -gt [decimal]0.000000001) { throw 'Probability sum failed.' }

# Validate the exact final JSON shape and its agreement with the rounded outcome table.
$jsonRows = @()
foreach ($o in $outcomes) {
    $jsonRows += [pscustomobject][ordered]@{
        name = $o.Name
        probability = $o.Probability
        fair_value = [decimal]::Round($final[$o.ID].Value.PerShare,2,[MidpointRounding]::AwayFromZero)
    }
}
$json = ConvertTo-Json -InputObject @($jsonRows) -Depth 3
$parsed = $json | ConvertFrom-Json
$parsedRows = @($parsed)
if (($parsedRows.Count -eq 1) -and ($parsedRows[0] -is [array])) { $parsedRows = @($parsedRows[0]) }
if ($parsedRows.Count -ne $outcomes.Count) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $parsedRows.Count; $i++) {
    $names = @($parsedRows[$i].PSObject.Properties.Name)
    if (($names -join ',') -ne 'name,probability,fair_value') { throw "JSON keys failed at row $i" }
    if ($parsedRows[$i].name -ne $outcomes[$i].Name) { throw "JSON name failed at row $i" }
    if ([decimal]$parsedRows[$i].probability -ne $outcomes[$i].Probability) { throw "JSON probability failed at row $i" }
    if ([decimal]$parsedRows[$i].fair_value -ne [decimal]::Round($final[$outcomes[$i].ID].Value.PerShare,2,[MidpointRounding]::AwayFromZero)) { throw "JSON value failed at row $i" }
}

''
'BASELINE AND CONSTANTS'
'TTM revenue={0:N0}; NI common={1:N0}; D&A={2:N0}; capex={3:N0}; SBC={4:N0}; core services={5:N0}; WC investment={6:N0}; acquisitions={7:N0}; net borrowing={8:N0}; owner cash={9:N0}' -f $ttm.Revenue,$ttm.NetIncomeCommon,$ttm.DA,$ttm.Capex,$ttm.SBC,$ttm.CoreServicesRevenue,$ttmWc,$ttmAcquisitions,$ttmBorrow,$ttmOwnerCash
'r={0:P6}; shares={1:N3}; excess assets={2:N6}; debt={3:N0}; opening IC={4:N0}; L={5:P8}' -f $r,$shares,$excessAssets,$newDebt,$final.O1.Model.OpeningIC,$final.O1.Model.L
''
'FINAL OUTCOME RECOMPUTATION'
'ID PriorValue Recomputed Difference PVForecast TVatP10 PVTerminal Equity TerminalReturn'
foreach ($o in $outcomes) {
    $v=$final[$o.ID].Value; $m=$final[$o.ID].Model
    '{0} {1,12:N6} {2,12:N6} {3,12:N9} {4,12:N3} {5,12:N3} {6,12:N3} {7,12:N3} {8,12:P8}' -f $o.ID,$expected[$o.ID],$v.PerShare,($v.PerShare-$expected[$o.ID]),$v.PVForecast,$v.TV,$v.PVTerminal,$v.Equity,$m.Terminal.ImpliedReturn
}
''
'APPLIED FINDING EFFECTS'
'R1 debt effects: O1={0:N9}; O2={1:N9}; O3={2:N9}; O4={3:N9}; weighted={4:N9}' -f $r1Effects.O1,$r1Effects.O2,$r1Effects.O3,$r1Effects.O4,([decimal]0.47*$r1Effects.O1+[decimal]0.25*$r1Effects.O2+[decimal]0.18*$r1Effects.O3+[decimal]0.10*$r1Effects.O4)
'R4 O3 terminal-cap effect={0:N9}; weighted={1:N9}; uncapped={2:N6}; capped={3:N6}' -f $r4Effect,([decimal]0.18*$r4Effect),$o3Uncapped.PerShare,$o3Capped.PerShare
'C1 O1 FY2027 effect={0:N9}; weighted={1:N9}; before={2:N6}; after={3:N6}' -f $c1Effect,([decimal]0.47*$c1Effect),$o1OldValue.PerShare,$final.O1.Value.PerShare
''
'WEIGHTED AND JSON CHECKS'
'Probability sum={0}; weighted exact={1:N9}; weighted from rounded displayed outcomes={2:N9}; final rounded={3:N2}' -f $probabilitySum,$weightedExact,$weightedRoundedOutcomes,([decimal]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero))
'JSON parse and exact-key check: PASS'
$json
