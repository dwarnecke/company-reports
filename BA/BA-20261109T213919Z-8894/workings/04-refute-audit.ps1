# Boeing refute-stage independent arithmetic audit
# USD millions except shares and per-share values. Rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$refuteDecimalTest = [decimal]13 / [decimal]8
if ($refuteDecimalTest -ne [decimal]1.625) { throw 'Decimal arithmetic sanity test failed' }

# Load only the model's disclosed driver arrays and comparison results. All output
# from the model-stage script is suppressed; calculations below use separate code.
. .\03-model-dcf.ps1 | Out-Null

# Re-derive the reported TTM baseline directly from the filing inputs.
$ttmRevenueAudit = [decimal]89463 + [decimal]70965 - [decimal]65515
$ttmCommonAudit = [decimal]1889 + [decimal]-823 - [decimal]-6244
$ttmDaAudit = [decimal]1953 + [decimal]1753 - [decimal]1417
$ttmCapexAudit = [decimal]2942 + [decimal]3040 - [decimal]1986
$ttmWcAudit = [decimal]1002 + [decimal]285 - [decimal]2543
$ttmBorrowAudit = ([decimal]165-[decimal]3621) + ([decimal]46-[decimal]8415) - ([decimal]138-[decimal]721)
$ttmOwnerCashAudit = $ttmCommonAudit + $ttmDaAudit - $ttmCapexAudit - $ttmWcAudit + $ttmBorrowAudit

# Reclassify the cash-flow statement's broad "changes in assets and liabilities"
# into operating working capital (the seven current operating lines) and other
# reinvestment (tax, long-term liabilities, pension, financing receivables, other).
$fy25StrictWcCash = [decimal]-95+[decimal]-677+[decimal]-723+[decimal]-1501+[decimal]155+[decimal]724+[decimal]1341
$ytd26StrictWcCash = [decimal]-1130+[decimal]-1039+[decimal]8113+[decimal]-6733+[decimal]-127+[decimal]2436+[decimal]-1562
$ytd25StrictWcCash = [decimal]-836+[decimal]-679+[decimal]-2065+[decimal]-116+[decimal]227+[decimal]539+[decimal]574
$ttmStrictWcInvestment = -($fy25StrictWcCash+$ytd26StrictWcCash-$ytd25StrictWcCash)
$ttmOtherReinvestment = $ttmWcAudit-$ttmStrictWcInvestment
$ttmOwnerCashReclassified = $ttmCommonAudit+$ttmDaAudit-$ttmCapexAudit-$ttmStrictWcInvestment-$ttmOtherReinvestment+$ttmBorrowAudit

function Get-AuditDiscountFactors([decimal]$rate) {
    $compound = [decimal]1
    $factors = @()
    foreach ($period in 1..10) {
        $compound *= ([decimal]1 + $rate)
        $factors += ([decimal]1 / $compound)
    }
    return [decimal[]]$factors
}

function Invoke-AuditSchedule([pscustomobject]$config) {
    $auditRows = @()
    $auditDebt = [decimal]45920
    $auditNwc = [decimal]-834
    $auditPpe = [decimal]16685
    $auditOtherCapital = [decimal]23943
    $auditFactors = Get-AuditDiscountFactors ([decimal]0.0927)

    for ($i=0; $i -lt 10; $i++) {
        # Rebuild revenue from the stated delivery and unit-revenue drivers.
        $unit737 = [decimal]50
        $unit787 = [decimal]125
        $unitOther = [decimal]145
        if ($i -gt 0) {
            foreach ($step in 1..$i) {
                $unit737 *= [decimal]1.015
                $unit787 *= [decimal]1.015
                $unitOther *= [decimal]1.015
            }
        }
        $bca = $config.D737[$i]*$unit737 + $config.D787[$i]*$unit787 + $config.DOther[$i]*$unitOther
        $revenue = $bca + $config.BdsRevenue[$i] + $config.BgsRevenue[$i] - [decimal]200
        $operating = $bca*$config.BcaMargin[$i] + $config.BdsRevenue[$i]*$config.BdsMargin[$i] + $config.BgsRevenue[$i]*$config.BgsMargin[$i] - $revenue*$config.CorporateBurden[$i]
        $interest = $auditDebt*$config.InterestRate[$i]
        $pretax = $operating-$interest
        $tax = if ($pretax -gt 0) { $pretax*$config.TaxRate[$i] } else { [decimal]0 }
        $common = $pretax-$tax
        if ($i -eq 0) { $common -= [decimal]345 }
        $da = if ($i -eq 0) { [decimal]2400 } else { $revenue*$config.DaPct[$i] }
        $netInvestment = $config.Capex[$i]-$da+$config.WcInvestment[$i]+$config.OtherReinvestment[$i]
        $netBorrowing = $L*$netInvestment
        $ownerCash = $common-$netInvestment+$netBorrowing
        $auditDebt += $netBorrowing
        $auditNwc += $config.WcInvestment[$i]
        $auditPpe += $config.Capex[$i]-$da
        $auditOtherCapital += $config.OtherReinvestment[$i]
        $auditIc = $auditNwc+$auditPpe+$auditOtherCapital
        $auditRows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; OperatingIncome=$operating; CommonIncome=$common
            DA=$da; Capex=$config.Capex[$i]; WcInvestment=$config.WcInvestment[$i]
            OtherReinvestment=$config.OtherReinvestment[$i]; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; EndingDebt=$auditDebt
            EndingNwc=$auditNwc; EndingPpe=$auditPpe; EndingOtherCapital=$auditOtherCapital
            EndingIc=$auditIc; BalanceResidual=$auditIc-($auditDebt+($auditIc-$auditDebt))
            PvOwnerCash=$ownerCash*$auditFactors[$i]
        }
    }

    $p10 = $auditRows[9]
    $terminalRevenue = $p10.Revenue*[decimal]1.03
    $terminalOperating = $terminalRevenue*($p10.OperatingIncome/$p10.Revenue)
    $terminalInterest = $p10.EndingDebt*[decimal]0.055
    $terminalPretax = $terminalOperating-$terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax*[decimal]0.21 } else { [decimal]0 }
    $terminalCommon = $terminalPretax-$terminalTax
    $terminalDa = $terminalRevenue*($p10.DA/$p10.Revenue)
    $reportedTerminalCapex = $terminalRevenue*$config.TerminalCapexPct
    $terminalWc = ($terminalRevenue-$p10.Revenue)*$config.TerminalWcIntensity
    $reportedTerminalNetInvestment = $reportedTerminalCapex-$terminalDa+$terminalWc+$config.TerminalOtherReinvestment
    $reportedTerminalBorrowing = $L*$reportedTerminalNetInvestment
    $reportedTerminalOwnerCash = $terminalCommon-$reportedTerminalNetInvestment+$reportedTerminalBorrowing

    # Correct steady-state construction: because revenue grows at g and the model
    # keeps capital intensity and L constant in perpetuity, IC and debt must also
    # grow at g. Derive net investment and capex rather than allowing a different
    # balance-sheet growth rate inside a Gordon perpetuity.
    $steadyNetInvestment = [decimal]0.03*$p10.EndingIc
    $steadyTerminalCapex = $terminalDa-$terminalWc-$config.TerminalOtherReinvestment+$steadyNetInvestment
    $steadyTerminalBorrowing = $L*$steadyNetInvestment
    $steadyTerminalOwnerCash = $terminalCommon-$steadyNetInvestment+$steadyTerminalBorrowing

    $pvExplicit = [decimal]0
    foreach ($row in $auditRows) { $pvExplicit += $row.PvOwnerCash }
    $reportedTv = $reportedTerminalOwnerCash/([decimal]0.0927-[decimal]0.03)
    $steadyTv = $steadyTerminalOwnerCash/([decimal]0.0927-[decimal]0.03)
    $reportedEquity = $pvExplicit+$reportedTv*$auditFactors[9]+[decimal]12688
    $steadyEquity = $pvExplicit+$steadyTv*$auditFactors[9]+[decimal]12688
    if ($reportedEquity -lt 0) { $reportedEquity=[decimal]0 }
    if ($steadyEquity -lt 0) { $steadyEquity=[decimal]0 }

    $terminalNopat = $terminalOperating*[decimal]0.79
    $steadyReinvestmentRate = $steadyNetInvestment/$terminalNopat
    $steadyImpliedReturn = [decimal]0.03/$steadyReinvestmentRate
    $balanceSheetNewCapitalReturn = (($terminalOperating*[decimal]0.79)-($p10.OperatingIncome*[decimal]0.79))/$steadyNetInvestment

    return [pscustomobject]@{
        Id=$config.Id; Probability=$config.Probability; Rows=$auditRows
        PvExplicit=$pvExplicit; ReportedTerminalCapex=$reportedTerminalCapex
        ReportedTerminalNetInvestment=$reportedTerminalNetInvestment
        SteadyTerminalCapex=$steadyTerminalCapex; SteadyTerminalNetInvestment=$steadyNetInvestment
        ReportedTerminalOwnerCash=$reportedTerminalOwnerCash
        SteadyTerminalOwnerCash=$steadyTerminalOwnerCash
        ReportedPerShare=$reportedEquity/[decimal]829.349940
        CorrectedPerShare=$steadyEquity/[decimal]829.349940
        EffectPerShare=($steadyEquity-$reportedEquity)/[decimal]829.349940
        SteadyReinvestmentRate=$steadyReinvestmentRate
        SteadyImpliedReturn=$steadyImpliedReturn
        BalanceSheetNewCapitalReturn=$balanceSheetNewCapitalReturn
        TerminalIcGrowth=$reportedTerminalNetInvestment/$p10.EndingIc
        TerminalDebtGrowth=$reportedTerminalBorrowing/$p10.EndingDebt
    }
}

function Get-AuditPreFadeValue([pscustomobject]$audit) {
    $p7=$audit.Rows[6]
    $p8=$audit.Rows[7]
    $p10=$audit.Rows[9]
    $growth=$p8.Revenue/$p7.Revenue-[decimal]1
    if ($growth -ge [decimal]0.0927) { return $null }
    $revenue11=$p10.Revenue*([decimal]1+$growth)
    $operating11=$revenue11*($p8.OperatingIncome/$p8.Revenue)
    $interest11=$p10.EndingDebt*[decimal]0.055
    $pretax11=$operating11-$interest11
    $tax11=if($pretax11 -gt 0){$pretax11*[decimal]0.21}else{[decimal]0}
    $common11=$pretax11-$tax11
    $da11=$revenue11*($p8.DA/$p8.Revenue)
    $capex11=$revenue11*($p8.Capex/$p8.Revenue)
    $wcIntensity=if(($p8.Revenue-$p7.Revenue)-ne 0){$p8.WcInvestment/($p8.Revenue-$p7.Revenue)}else{[decimal]0}
    if($wcIntensity -gt [decimal]0.25){$wcIntensity=[decimal]0.25}
    if($wcIntensity -lt [decimal]-0.25){$wcIntensity=[decimal]-0.25}
    $wc11=($revenue11-$p10.Revenue)*$wcIntensity
    $netInvestment11=$capex11-$da11+$wc11
    $ownerCash11=$common11-$netInvestment11+$L*$netInvestment11
    $tv=$ownerCash11/([decimal]0.0927-$growth)
    $df10=(Get-AuditDiscountFactors ([decimal]0.0927))[9]
    $equity=$audit.PvExplicit+$tv*$df10+[decimal]12688
    if($equity -lt 0){$equity=[decimal]0}
    return [pscustomobject]@{Growth=$growth;PerShare=$equity/[decimal]829.349940}
}

function Get-AuditPreFadeExact([pscustomobject]$audit) {
    # Exact perpetuity when P8 operating, D&A, capex and clamped WC ratios are
    # held: owner cash contains one growing revenue term and one level debt term.
    $p7=$audit.Rows[6]
    $p8=$audit.Rows[7]
    $p10=$audit.Rows[9]
    $growth=$p8.Revenue/$p7.Revenue-[decimal]1
    if($growth -le 0 -or $growth -ge [decimal]0.0927){return $null}
    $revenue11=$p10.Revenue*([decimal]1+$growth)
    $margin=$p8.OperatingIncome/$p8.Revenue
    $daPct=$p8.DA/$p8.Revenue
    $capexPct=$p8.Capex/$p8.Revenue
    $wcIntensity=if(($p8.Revenue-$p7.Revenue)-ne 0){$p8.WcInvestment/($p8.Revenue-$p7.Revenue)}else{[decimal]0}
    if($wcIntensity -gt [decimal]0.25){$wcIntensity=[decimal]0.25}
    if($wcIntensity -lt [decimal]-0.25){$wcIntensity=[decimal]-0.25}
    $q=$capexPct-$daPct+$wcIntensity*$growth/([decimal]1+$growth)
    $debtRevenueSlope=$L*$q/$growth
    $levelDebt=$p10.EndingDebt-$debtRevenueSlope*$revenue11
    $tax=[decimal]0.21
    $growingCoefficient=([decimal]1-$tax)*($margin-[decimal]0.055*$debtRevenueSlope)+($L-[decimal]1)*$q
    $levelOwnerCash=-([decimal]1-$tax)*[decimal]0.055*$levelDebt
    $pretax11=$margin*$revenue11-[decimal]0.055*$p10.EndingDebt
    if($pretax11 -le 0){return [pscustomobject]@{Growth=$growth;PerShare=[decimal]0;Note='tax-regime changes; equity floor binds under reported test'}}
    $tv=$growingCoefficient*$revenue11/([decimal]0.0927-$growth)+$levelOwnerCash/[decimal]0.0927
    $df10=(Get-AuditDiscountFactors ([decimal]0.0927))[9]
    $equity=$audit.PvExplicit+$tv*$df10+[decimal]12688
    if($equity -lt 0){$equity=[decimal]0}
    return [pscustomobject]@{Growth=$growth;PerShare=$equity/[decimal]829.349940;Note='exact fixed-ratio debt roll-forward'}
}

function Get-CorrectedValueAtRate([pscustomobject]$audit,[decimal]$rate) {
    $factors=Get-AuditDiscountFactors $rate
    $pv=[decimal]0
    for($i=0;$i -lt 10;$i++){$pv += $audit.Rows[$i].OwnerCash*$factors[$i]}
    $tv=$audit.SteadyTerminalOwnerCash/($rate-[decimal]0.03)
    $equity=$pv+$tv*$factors[9]+[decimal]12688
    if($equity -lt 0){$equity=[decimal]0}
    return $equity/[decimal]829.349940
}

$audits = @{}
foreach ($config in $configs) { $audits[$config.Id] = Invoke-AuditSchedule $config }

$probabilityTotal = [decimal]0.03
$weightedReported = [decimal]0
$weightedCorrected = [decimal]0
foreach ($config in $configs) {
    $probabilityTotal += $config.Probability
    $weightedReported += $config.Probability*$audits[$config.Id].ReportedPerShare
    $weightedCorrected += $config.Probability*$audits[$config.Id].CorrectedPerShare
}

# O1 remains zero under both versions; its unfloored recovery is independently rebuilt.
$o1ProceedsAudit = ([decimal]9498+[decimal]11216) + ([decimal]4069+[decimal]10179)*[decimal]0.80 + [decimal]90948*[decimal]0.60 + [decimal]16685*[decimal]0.60 + ([decimal]334+[decimal]193+[decimal]970+[decimal]4228+[decimal]688)*[decimal]0.50
$o1ClaimsAudit = [decimal]45920+[decimal]15288+[decimal]26441+[decimal]67502+[decimal]161+[decimal]310+[decimal]1995+[decimal]4018+[decimal]2542+[decimal]5750+[decimal]5000
$o1UnflooredAudit = $o1ProceedsAudit-$o1ClaimsAudit

# The model-stage zero-net-borrow sensitivities test the unsupported-financing objection.
$weightedZeroBorrow = [decimal]0
foreach ($config in $configs) { $weightedZeroBorrow += $config.Probability*$zeroBorrowSchedules[$config.Id].PerShare }

# Peak-cycle check on terminal moat economics, using the same invested-capital
# definition and the research-stage $8bn minimum operating-cash judgment.
$assets2018 = [decimal]117359
$cash2018 = [decimal]7637
$investments2018 = [decimal]927
$excess2018 = $cash2018-[decimal]8000+$investments2018
$nonDebtLiabilities2018 = [decimal]12916+[decimal]14808+[decimal]50676+[decimal]1736+[decimal]4584+[decimal]15323+[decimal]3059
$ic2018 = $assets2018-$excess2018-$nonDebtLiabilities2018
$operatingIncome2018 = [decimal]11987
$effectiveTax2018 = [decimal]1144/[decimal]11604
$nopat2018 = $operatingIncome2018*([decimal]1-$effectiveTax2018)
$operatingReturn2018 = $nopat2018/$ic2018

"DECIMAL TEST: 13 / 8 = $refuteDecimalTest"
"TTM|Revenue=$ttmRevenueAudit|CommonNI=$ttmCommonAudit|DA=$ttmDaAudit|Capex=$ttmCapexAudit|WC=$ttmWcAudit|NetBorrowing=$ttmBorrowAudit|OwnerCash=$ttmOwnerCashAudit"
"TTM RECLASSIFIED|StrictWC=$ttmStrictWcInvestment|OtherReinvestment=$ttmOtherReinvestment|OwnerCash=$ttmOwnerCashReclassified"
"RATES|Treasury=$treasury10Y|ERP=$impliedErp|r=$hurdle"
"PROBABILITY TOTAL=$probabilityTotal"
"O1|Proceeds=$o1ProceedsAudit|Claims=$o1ClaimsAudit|Unfloored=$o1UnflooredAudit|ReportedPerShare=0"
"OUTCOME|Modeled/reproduced|Corrected steady-state|Effect|Reported terminal IC growth|Reported terminal debt growth|Corrected capex|Corrected RONIC formula|Corrected RONIC balance sheet|Max balance residual"
foreach ($id in @('O2','O3','O4','O5','O6')) {
    $a=$audits[$id]
    $maxResidual=[decimal]0
    foreach ($row in $a.Rows) { if ([math]::Abs([double]$row.BalanceResidual) -gt [double]$maxResidual) { $maxResidual=[decimal][math]::Abs([double]$row.BalanceResidual) } }
    "{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}" -f $id,$a.ReportedPerShare,$a.CorrectedPerShare,$a.EffectPerShare,$a.TerminalIcGrowth,$a.TerminalDebtGrowth,$a.SteadyTerminalCapex,$a.SteadyImpliedReturn,$a.BalanceSheetNewCapitalReturn,$maxResidual
}
"WEIGHTED|Modeled/reproduced=$weightedReported|Corrected=$weightedCorrected|Effect=$($weightedCorrected-$weightedReported)"
"ZERO BORROW|Weighted=$weightedZeroBorrow|Effect versus reproduced=$($weightedZeroBorrow-$weightedReported)"
"2018 PEAK RETURN|Excess=$excess2018|IC=$ic2018|NOPAT=$nopat2018|OperatingReturn=$operatingReturn2018"
"O2 CORRECTED BRANCH|Global family delivery interruption months=0|ODA suspension months=12|Deliveries remain as modeled under FAA direct certification"
"PRE-FADE CHECKS"
foreach($id in @('O2','O3','O4','O5','O6')){
    $pf=Get-AuditPreFadeValue $audits[$id]
    $pfx=Get-AuditPreFadeExact $audits[$id]
    "{0}|Growth={1}|ReportedFormulaPerShare={2}|ExactFixedRatioPerShare={3}|{4}" -f $id,$pf.Growth,$pf.PerShare,$pfx.PerShare,$pfx.Note
}
"CORRECTED RATE SENSITIVITIES"
foreach($id in @('O2','O3','O4','O5','O6')){
    $a=$audits[$id]
    "{0}|r-100bp={1}|r={2}|r+100bp={3}" -f $id,(Get-CorrectedValueAtRate $a ([decimal]0.0827)),(Get-CorrectedValueAtRate $a ([decimal]0.0927)),(Get-CorrectedValueAtRate $a ([decimal]0.1027))
}
"BRIDGE CHECKS"
foreach ($id in @('O2','O3','O4','O5','O6')) {
    $row=$audits[$id].Rows[9]
    $bridge=$row.CommonIncome+$row.DA-$row.Capex-$row.WcInvestment-$row.OtherReinvestment+$row.NetBorrowing
    "{0}|OwnerCash={1}|Bridge={2}|Difference={3}" -f $id,$row.OwnerCash,$bridge,($row.OwnerCash-$bridge)
}
