$ErrorActionPreference = 'Stop'

# SAP refute-stage independent recomputation.
# EUR millions except ratios and EUR per ADS-equivalent share.
# Inputs come from SAP's 2025 Form 20-F, H1 2026 report, Q3 2026 statement,
# Treasury's 2026-11-13 curve, Damodaran's 2026-11-01 ERP, and the stated model drivers.

'KNOWN DECIMAL TEST'
$known = [decimal]10 / [decimal]4
'10 / 4 = {0}' -f $known
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

# Reported baseline inputs: FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue = [decimal[]]@(36800,29703,27116)
    NetIncomeCommon = [decimal[]]@(7161,6360,5481)
    DA = [decimal[]]@(1311,954,986)
    Capex = [decimal[]]@(739,521,559)
    SBC = [decimal[]]@(1695,1227,1379)
    CoreServicesRevenue = [decimal[]]@(3953,2884,2985)
}

''
'INDEPENDENT TTM RECOMPUTATION'
$ttm = [ordered]@{}
foreach ($line in $baseline.Keys) {
    $v = $baseline[$line]
    $ttm[$line] = $v[0] + $v[1] - $v[2]
    '{0,-25} {1,9:N0} + {2,9:N0} - {3,9:N0} = {4,9:N0}' -f $line,$v[0],$v[1],$v[2],$ttm[$line]
}

$fyWcInvestment = -[decimal](-388 - 1315 - 308 + 1336)
$cyWcInvestment = -[decimal](-142 - 55 - 564 + 1371)
$pyWcInvestment = -[decimal](679 - 365 - 1676 + 1492)
$ttmWcInvestment = $fyWcInvestment + $cyWcInvestment - $pyWcInvestment
$fyNetBorrow = [decimal](2 - 3191)
$cyNetBorrow = [decimal](4663 - 2278)
$pyNetBorrow = [decimal](2 - 2106)
$ttmNetBorrowBeforeLease = $fyNetBorrow + $cyNetBorrow - $pyNetBorrow
$ttmLeasePrincipal = [decimal](299 + 182 - 204)
$ttmNetBorrow = $ttmNetBorrowBeforeLease - $ttmLeasePrincipal
$ttmAcquisitions = [decimal](702 + 1829 - 700)
$ttmOwnerCash = $ttm.NetIncomeCommon + $ttm.DA - $ttm.Capex - $ttmWcInvestment - $ttmAcquisitions + $ttmNetBorrow
'Working-capital investment = {0:N0} + {1:N0} - ({2:N0}) = {3:N0}' -f $fyWcInvestment,$cyWcInvestment,$pyWcInvestment,$ttmWcInvestment
'Net borrowing before leases = {0:N0} + {1:N0} - ({2:N0}) = {3:N0}' -f $fyNetBorrow,$cyNetBorrow,$pyNetBorrow,$ttmNetBorrowBeforeLease
'Lease principal = 299 + 182 - 204 = {0:N0}; net borrowing including leases = {1:N0}' -f $ttmLeasePrincipal,$ttmNetBorrow
'Acquisitions = 702 + 1,829 - 700 = {0:N0}' -f $ttmAcquisitions
'Owner cash = {0:N0} + {1:N0} - {2:N0} - {3:N0} - {4:N0} + {5:N0} = {6:N0}' -f $ttm.NetIncomeCommon,$ttm.DA,$ttm.Capex,$ttmWcInvestment,$ttmAcquisitions,$ttmNetBorrow,$ttmOwnerCash

# Historical ROIC recheck. Retain the stated EUR4bn operating-cash balance,
# include lease liabilities, and remove only current liquid investments plus equity investments.
$oldIC2024 = [decimal](45806 + 8937 - 9609 - 2161 - 6545)
$oldIC2025 = [decimal](45073 + 5792 - 8220 - 2032 - 6716)
$oldAverageIC = ($oldIC2024 + $oldIC2025) / 2
$consistentIC2024 = [decimal](45806 + 8937 + 1715 - (9609 - 4000) - 1471 - 6545)
$consistentIC2025 = [decimal](45073 + 5792 + 1684 - (8220 - 4000) - 1311 - 6716)
$consistentAverageIC = ($consistentIC2024 + $consistentIC2025) / 2
$reported2025Nopat = [decimal]9617 * (1 - [decimal]0.287)
''
'HISTORICAL ROIC RECOMPUTATION'
'Prior formula: IC2024={0:N0}; IC2025={1:N0}; average={2:N1}; NOPAT={3:N3}; ROIC={4:P8}' -f $oldIC2024,$oldIC2025,$oldAverageIC,$reported2025Nopat,($reported2025Nopat/$oldAverageIC)
'Consistent formula: IC2024={0:N0}; IC2025={1:N0}; average={2:N1}; NOPAT={3:N3}; ROIC={4:P8}' -f $consistentIC2024,$consistentIC2025,$consistentAverageIC,$reported2025Nopat,($reported2025Nopat/$consistentAverageIC)

# Common valuation inputs.
$valuationDate = [datetime]'2026-11-15'
$treasury10Year = [decimal]0.0515
$impliedErp = [decimal]0.0441
$r = $treasury10Year + $impliedErp
$shares = [decimal]1151.677
$excessAssetsBeforeBuybacks = [decimal](6260 + 6716)
$postBalanceBuybacks = [decimal](1.866261 + 1.862771 + 1.863214 + 1.888545 + 1.873055 + 1.877576 + 1.913519 + 1.938202 + 1.960188 + 1.976736 + 1.63898088 + 2.020080 + 1.993506 + 2.015686 + 2.058571 + 0.59070482 + 2.134734 + 2.148032 + 2.140349 + 2.119346 + 2.093269 + 2.124310 + 2.095977 + 87.76683512 + 1.26671569 + 2.176284 + 2.102437)
$excessAssets = $excessAssetsBeforeBuybacks - $postBalanceBuybacks
$reportedEquity = [decimal]46461
$fundedDebt = [decimal]8550
$originalLeaseDebt = [decimal]1684
$latestDisclosedLeaseDebt = [decimal]1735
$nciRevenueRatio = [decimal]0.002
$interestRates = [decimal[]]@(0.035,0.0375,0.0375,0.040,0.040,0.040,0.040,0.040,0.040,0.040)

# Period 1: 46/92 of implied Q4 2026 plus 319/365 of representative FY2027.
$fy2025Revenue = [decimal]36800
$fy2026GrowthProxy = [decimal]0.106
$fy2026RevenueProxy = $fy2025Revenue * (1 + $fy2026GrowthProxy)
$nineMonth2026Revenue = [decimal]29703
$impliedQ4Revenue = $fy2026RevenueProxy - $nineMonth2026Revenue
$futureQ4Revenue = $impliedQ4Revenue * ([decimal]46 / [decimal]92)

function Interpolate-Ratio {
    param([decimal]$P1,[decimal]$P5,[decimal]$P10,[int]$Period)
    if ($Period -le 5) {
        return $P1 + ($P5 - $P1) * ([decimal]($Period - 1) / [decimal]4)
    }
    return $P5 + ($P10 - $P5) * ([decimal]($Period - 5) / [decimal]5)
}

$outcomes = @(
    [pscustomobject]@{ID='O1';Name='Suite migration compounding';Probability=[decimal]0.47;FY27Growth=[decimal]0.10;CoreShare=[decimal]0.095;RevenueGrowth=[decimal[]]@(0.10,0.10,0.08,0.08,0.06,0.06,0.06,0.06,0.05);CoreGrowth=[decimal[]]@(-0.04,-0.04,-0.03,-0.02,-0.01,0,0.005,0.01,0.01);Gross=[decimal[]]@(0.731,0.750,0.765);Op=[decimal[]]@(0.270,0.315,0.325);DA=[decimal[]]@(0.032,0.025,0.020);Capex=[decimal[]]@(0.021,0.020,0.018);Other=[decimal[]]@(0.030,0.025,0.029);SBC=[decimal[]]@(0.045,0.040,0.035);Tax=[decimal[]]@(0.290,0.280,0.280);WC=[decimal]0.05;G=[decimal]0.030},
    [pscustomobject]@{ID='O2';Name='Migration deferral';Probability=[decimal]0.25;FY27Growth=[decimal]0.06;CoreShare=[decimal]0.105;RevenueGrowth=[decimal[]]@(0.06,0.06,0.04,0.04,0.03,0.03,0.03,0.03,0.03);CoreGrowth=[decimal[]]@(-0.05,-0.05,-0.04,-0.03,-0.02,-0.01,0,0,0);Gross=[decimal[]]@(0.725,0.720,0.730);Op=[decimal[]]@(0.240,0.245,0.260);DA=[decimal[]]@(0.033,0.030,0.025);Capex=[decimal[]]@(0.022,0.022,0.020);Other=[decimal[]]@(0.030,0.030,0.036);SBC=[decimal[]]@(0.050,0.048,0.045);Tax=[decimal[]]@(0.290,0.280,0.280);WC=[decimal]0.02;G=[decimal]0.025},
    [pscustomobject]@{ID='O3';Name='AI platform breakout';Probability=[decimal]0.18;FY27Growth=[decimal]0.13;CoreShare=[decimal]0.085;RevenueGrowth=[decimal[]]@(0.13,0.13,0.11,0.11,0.10,0.10,0.09,0.08,0.05);CoreGrowth=[decimal[]]@(-0.08,-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02,0);Gross=[decimal[]]@(0.740,0.780,0.800);Op=[decimal[]]@(0.290,0.360,0.390);DA=[decimal[]]@(0.033,0.025,0.020);Capex=[decimal[]]@(0.025,0.022,0.022);Other=[decimal[]]@(0.040,0.035,0.028);SBC=[decimal[]]@(0.050,0.045,0.040);Tax=[decimal[]]@(0.290,0.280,0.280);WC=[decimal]0.08;G=[decimal]0.035},
    [pscustomobject]@{ID='O4';Name='Agent disintermediation';Probability=[decimal]0.10;FY27Growth=[decimal]0.01;CoreShare=[decimal]0.115;RevenueGrowth=[decimal[]]@(0.01,-0.02,-0.02,-0.02,-0.04,-0.04,-0.03,-0.015,0.005);CoreGrowth=[decimal[]]@(-0.06,-0.06,-0.06,-0.06,-0.05,-0.04,-0.03,-0.02,0);Gross=[decimal[]]@(0.700,0.630,0.580);Op=[decimal[]]@(0.200,0.150,0.110);DA=[decimal[]]@(0.035,0.035,0.030);Capex=[decimal[]]@(0.025,0.025,0.022);Other=[decimal[]]@(0.030,0.025,0.0203);SBC=[decimal[]]@(0.055,0.055,0.050);Tax=[decimal[]]@(0.290,0.270,0.270);WC=[decimal]0.02;G=[decimal]0.015}
)

function Build-Outcome {
    param(
        [pscustomobject]$Outcome,
        [decimal]$OpeningDebt,
        [bool]$HoldP5Ratios = $false,
        [decimal]$TerminalReturnCap = [decimal]0
    )
    $openingIC = $reportedEquity + $OpeningDebt - $excessAssetsBeforeBuybacks
    $lenderShare = $OpeningDebt / $openingIC
    $fy2027 = $fy2026RevenueProxy * (1 + $Outcome.FY27Growth)
    $period1Revenue = $futureQ4Revenue + $fy2027 * ([decimal]319/[decimal]365)

    $rows = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = $ttm.Revenue
    $priorCore = $ttm.CoreServicesRevenue
    $priorIC = $openingIC
    $priorDebt = $OpeningDebt
    for ($p = 1; $p -le 10; $p++) {
        if ($p -eq 1) {
            $revenue = $period1Revenue
            $core = $revenue * $Outcome.CoreShare
        } else {
            $revenue = $priorRevenue * (1 + $Outcome.RevenueGrowth[$p - 2])
            $core = $priorCore * (1 + $Outcome.CoreGrowth[$p - 2])
        }
        $ratioPeriod = $p
        if ($HoldP5Ratios -and $p -gt 5) { $ratioPeriod = 5 }
        $grossMargin = Interpolate-Ratio $Outcome.Gross[0] $Outcome.Gross[1] $Outcome.Gross[2] $ratioPeriod
        $opMargin = Interpolate-Ratio $Outcome.Op[0] $Outcome.Op[1] $Outcome.Op[2] $ratioPeriod
        $daRatio = Interpolate-Ratio $Outcome.DA[0] $Outcome.DA[1] $Outcome.DA[2] $ratioPeriod
        $capexRatio = Interpolate-Ratio $Outcome.Capex[0] $Outcome.Capex[1] $Outcome.Capex[2] $ratioPeriod
        $otherRatio = Interpolate-Ratio $Outcome.Other[0] $Outcome.Other[1] $Outcome.Other[2] $ratioPeriod
        $sbcRatio = Interpolate-Ratio $Outcome.SBC[0] $Outcome.SBC[1] $Outcome.SBC[2] $ratioPeriod
        $taxRate = Interpolate-Ratio $Outcome.Tax[0] $Outcome.Tax[1] $Outcome.Tax[2] $ratioPeriod
        $operatingProfit = $revenue * $opMargin
        $interest = $priorDebt * $interestRates[$p - 1]
        $pbt = $operatingProfit - $interest
        $tax = $pbt * $taxRate
        $nci = $revenue * $nciRevenueRatio
        $ni = $pbt - $tax - $nci
        $nopat = $operatingProfit * (1 - $taxRate)
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $wcInvestment = ($revenue - $priorRevenue) * $Outcome.WC
        $other = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wcInvestment + $other
        $netBorrowing = $lenderShare * $netInvestment
        $ownerCash = $ni + $da - $capex - $wcInvestment - $other + $netBorrowing
        $closeIC = $priorIC + $netInvestment
        $closeDebt = $priorDebt + $netBorrowing
        $closeEquity = $closeIC - $closeDebt
        $rows.Add([pscustomobject]@{P=$p;End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd');ATS=$revenue-$core;Core=$core;Revenue=$revenue;Growth=$revenue/$priorRevenue-1;GrossProfit=$revenue*$grossMargin;GrossMargin=$grossMargin;OpProfit=$operatingProfit;OpMargin=$opMargin;Interest=$interest;PBT=$pbt;Tax=$tax;TaxRate=$taxRate;NCI=$nci;NI=$ni;SBC=$revenue*$sbcRatio;NOPAT=$nopat;DA=$da;Capex=$capex;WC=$wcInvestment;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;OpenIC=$priorIC;CloseIC=$closeIC;OpenDebt=$priorDebt;CloseDebt=$closeDebt;CloseEquity=$closeEquity})
        $priorRevenue = $revenue
        $priorCore = $core
        $priorIC = $closeIC
        $priorDebt = $closeDebt
    }

    $p10 = $rows[9]
    $terminalRatioPeriod = 10
    if ($HoldP5Ratios) { $terminalRatioPeriod = 5 }
    $tRevenue = $p10.Revenue * (1 + $Outcome.G)
    $tOpMargin = Interpolate-Ratio $Outcome.Op[0] $Outcome.Op[1] $Outcome.Op[2] $terminalRatioPeriod
    $tDA = $tRevenue * (Interpolate-Ratio $Outcome.DA[0] $Outcome.DA[1] $Outcome.DA[2] $terminalRatioPeriod)
    $tCapex = $tRevenue * (Interpolate-Ratio $Outcome.Capex[0] $Outcome.Capex[1] $Outcome.Capex[2] $terminalRatioPeriod)
    $tOther = $tRevenue * (Interpolate-Ratio $Outcome.Other[0] $Outcome.Other[1] $Outcome.Other[2] $terminalRatioPeriod)
    $tTaxRate = Interpolate-Ratio $Outcome.Tax[0] $Outcome.Tax[1] $Outcome.Tax[2] $terminalRatioPeriod
    $tOpProfit = $tRevenue * $tOpMargin
    $tInterest = $p10.CloseDebt * $interestRates[9]
    $tPBT = $tOpProfit - $tInterest
    $tNI = $tPBT - ($tPBT * $tTaxRate) - ($tRevenue * $nciRevenueRatio)
    $tNOPAT = $tOpProfit * (1 - $tTaxRate)
    $tWC = ($tRevenue - $p10.Revenue) * $Outcome.WC
    $tNetInvestment = $tCapex - $tDA + $tWC + $tOther
    $uncappedTerminalReturn = $Outcome.G / ($tNetInvestment / $tNOPAT)
    if (($TerminalReturnCap -gt 0) -and ($uncappedTerminalReturn -gt $TerminalReturnCap)) {
        $tNetInvestment = $tNOPAT * $Outcome.G / $TerminalReturnCap
        $tOther = $tNetInvestment - $tCapex + $tDA - $tWC
    }
    $tNetBorrowing = $lenderShare * $tNetInvestment
    $tOwnerCash = $tNI + $tDA - $tCapex - $tWC - $tOther + $tNetBorrowing
    $tCloseIC = $p10.CloseIC + $tNetInvestment
    $terminal = [pscustomobject]@{Revenue=$tRevenue;OpMargin=$tOpMargin;OpProfit=$tOpProfit;TaxRate=$tTaxRate;NOPAT=$tNOPAT;NI=$tNI;DA=$tDA;Capex=$tCapex;WC=$tWC;Other=$tOther;NetInvestment=$tNetInvestment;NetBorrowing=$tNetBorrowing;OwnerCash=$tOwnerCash;OpenIC=$p10.CloseIC;CloseIC=$tCloseIC;ReinvestmentRate=$tNetInvestment/$tNOPAT;ImpliedReturn=$Outcome.G/($tNetInvestment/$tNOPAT);IncrementalReturn=($tNOPAT-$p10.NOPAT)/$tNetInvestment;OverallROIC=$tNOPAT/(($p10.CloseIC+$tCloseIC)/2)}
    [pscustomobject]@{Outcome=$Outcome;OpeningDebt=$OpeningDebt;OpeningIC=$openingIC;L=$lenderShare;Rows=$rows;Terminal=$terminal}
}

function Value-Outcome {
    param([pscustomobject]$Model,[decimal]$DiscountRate=$r)
    $factor = [decimal]1
    $pvForecast = [decimal]0
    foreach ($row in $Model.Rows) {
        $factor = $factor * (1 + $DiscountRate)
        $pvForecast += $row.OwnerCash / $factor
    }
    $tv = $Model.Terminal.OwnerCash / ($DiscountRate - $Model.Outcome.G)
    $pvTerminal = $tv / $factor
    $unfloored = $pvForecast + $pvTerminal + $excessAssets
    $equity = $unfloored
    if ($equity -lt 0) { $equity = [decimal]0 }
    [pscustomobject]@{PVForecast=$pvForecast;TV=$tv;PVTerminal=$pvTerminal;Unfloored=$unfloored;Equity=$equity;PerShare=$equity/$shares}
}

function Assert-Model {
    param([pscustomobject]$Model)
    foreach ($row in $Model.Rows) {
        $bridge = $row.NI + $row.DA - $row.Capex - $row.WC - $row.Other + $row.NetBorrowing
        if ([math]::Abs([double]($bridge-$row.OwnerCash)) -gt 0.000001) { throw "$($Model.Outcome.ID) owner-cash bridge failed" }
        if ([math]::Abs([double](($row.CloseDebt+$row.CloseEquity)-$row.CloseIC)) -gt 0.000001) { throw "$($Model.Outcome.ID) balance sheet failed" }
        if ([math]::Abs([double](($row.OpenIC+$row.NetInvestment)-$row.CloseIC)) -gt 0.000001) { throw "$($Model.Outcome.ID) IC roll-forward failed" }
    }
}

$originalDebt = $fundedDebt + $originalLeaseDebt
$correctedDebt = $fundedDebt + $latestDisclosedLeaseDebt
$original = [ordered]@{}
$debtCorrected = [ordered]@{}
$final = [ordered]@{}
$holdP5 = [ordered]@{}

foreach ($o in $outcomes) {
    $m0 = Build-Outcome $o $originalDebt
    $m1 = Build-Outcome $o $correctedDebt
    Assert-Model $m0
    Assert-Model $m1
    $original[$o.ID] = [pscustomobject]@{Model=$m0;Value=(Value-Outcome $m0)}
    $debtCorrected[$o.ID] = [pscustomobject]@{Model=$m1;Value=(Value-Outcome $m1)}
}

# Reclassifying Business Network removes the extra O3 terminal-return support.
# The surviving switching-cost moat is assigned the precise O1 marginal return.
$switchingCostReturn = $debtCorrected.O1.Model.Terminal.ImpliedReturn
foreach ($o in $outcomes) {
    $cap = [decimal]0
    if ($o.ID -eq 'O3') { $cap = $switchingCostReturn }
    $m = Build-Outcome $o $correctedDebt $false $cap
    $mh = Build-Outcome $o $correctedDebt $true $cap
    Assert-Model $m
    Assert-Model $mh
    $final[$o.ID] = [pscustomobject]@{Model=$m;Value=(Value-Outcome $m)}
    $holdP5[$o.ID] = [pscustomobject]@{Model=$mh;Value=(Value-Outcome $mh)}
}

''
'CONSTANTS AND CORRECTIONS'
'r = {0:P6} = {1:P4} + {2:P4}' -f $r,$treasury10Year,$impliedErp
'Excess assets = {0:N6}; shares = {1:N3}' -f $excessAssets,$shares
'Original debt = {0:N0}; corrected debt = {1:N0}' -f $originalDebt,$correctedDebt
'Original IC/L = {0:N0} / {1:P8}; corrected IC/L = {2:N0} / {3:P8}' -f $original.O1.Model.OpeningIC,$original.O1.Model.L,$final.O1.Model.OpeningIC,$final.O1.Model.L
'O3 return cap from switching-cost-only O1 = {0:P8}' -f $switchingCostReturn
'O3 original terminal other reinvestment/net investment/return = {0:N3} / {1:N3} / {2:P6}' -f $debtCorrected.O3.Model.Terminal.Other,$debtCorrected.O3.Model.Terminal.NetInvestment,$debtCorrected.O3.Model.Terminal.ImpliedReturn
'O3 corrected terminal other reinvestment/net investment/return = {0:N3} / {1:N3} / {2:P6}' -f $final.O3.Model.Terminal.Other,$final.O3.Model.Terminal.NetInvestment,$final.O3.Model.Terminal.ImpliedReturn

''
'PER-SHARE RECOMPUTATION AND FINDING EFFECTS'
'ID Original DebtCorrected Final DebtEffect NetworkEffect HoldP5 Final-PVForecast Final-PVTerminal'
$probSum = [decimal]0
$wOriginal = [decimal]0
$wDebt = [decimal]0
$wFinal = [decimal]0
$wHold = [decimal]0
foreach ($o in $outcomes) {
    $id=$o.ID
    $probSum += $o.Probability
    $wOriginal += $o.Probability*$original[$id].Value.PerShare
    $wDebt += $o.Probability*$debtCorrected[$id].Value.PerShare
    $wFinal += $o.Probability*$final[$id].Value.PerShare
    $wHold += $o.Probability*$holdP5[$id].Value.PerShare
    $debtEffect=$debtCorrected[$id].Value.PerShare-$original[$id].Value.PerShare
    $networkEffect=$final[$id].Value.PerShare-$debtCorrected[$id].Value.PerShare
    '{0} {1,10:N6} {2,13:N6} {3,10:N6} {4,10:N6} {5,13:N6} {6,10:N6} {7,16:N3} {8,16:N3}' -f $id,$original[$id].Value.PerShare,$debtCorrected[$id].Value.PerShare,$final[$id].Value.PerShare,$debtEffect,$networkEffect,$holdP5[$id].Value.PerShare,$final[$id].Value.PVForecast,$final[$id].Value.PVTerminal
}
'Probability sum = {0}; difference from one = {1}' -f $probSum,([decimal]1-$probSum)
'Weighted original={0:N6}; debt-corrected={1:N6}; final={2:N6}; hold-P5={3:N6}' -f $wOriginal,$wDebt,$wFinal,$wHold
'Weighted debt effect={0:N6}; weighted network effect={1:N6}; total effect={2:N6}' -f ($wDebt-$wOriginal),($wFinal-$wDebt),($wFinal-$wOriginal)
if ([math]::Abs([double]($probSum-[decimal]1)) -gt 0.000000001) { throw 'Probability sum failed.' }

$countedOtherFinancialAssets = [decimal](896 + 6716)
$septemberOtherFinancialAssets = [decimal](1633 + 8300)
$directExcessAssetDownsideBound = ([decimal]0 - $countedOtherFinancialAssets) / $shares
$directExcessAssetUpsideBound = ($septemberOtherFinancialAssets - $countedOtherFinancialAssets) / $shares
'Mixed-date other-financial-asset direct effect bound = {0:N6} to +{1:N6} per share (before IC/L feedback)' -f $directExcessAssetDownsideBound,$directExcessAssetUpsideBound

''
'FINAL TERMINAL CHECKS'
'ID Y10Revenue Y10OwnerCash TRevenue TOwnerCash ReinvestmentRate g/RI IncrementalReturn OverallROIC'
foreach ($o in $outcomes) {
    $m=$final[$o.ID].Model
    $p10=$m.Rows[9]
    $t=$m.Terminal
    '{0} {1,10:N3} {2,12:N3} {3,10:N3} {4,10:N3} {5,16:P6} {6,10:P6} {7,17:P6} {8,11:P6}' -f $o.ID,$p10.Revenue,$p10.OwnerCash,$t.Revenue,$t.OwnerCash,$t.ReinvestmentRate,$t.ImpliedReturn,$t.IncrementalReturn,$t.OverallROIC
}

''
'PERIOD-1 CHECKS'
'ID Revenue OpMargin DA Capex TaxRate OwnerCash CloseIC-Debt-Equity'
foreach ($o in $outcomes) {
    $p1=$final[$o.ID].Model.Rows[0]
    '{0} {1,10:N3} {2,9:P4} {3,9:N3} {4,9:N3} {5,9:P4} {6,10:N3} {7,22:N8}' -f $o.ID,$p1.Revenue,$p1.OpMargin,$p1.DA,$p1.Capex,$p1.TaxRate,$p1.OwnerCash,($p1.CloseIC-$p1.CloseDebt-$p1.CloseEquity)
}
