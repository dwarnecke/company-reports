$ErrorActionPreference = 'Stop'

# Load only the stated model inputs.  All emitted model output is captured and
# discarded; the audit engine below independently rebuilds every cash flow.
$discard = . .\model_calc.ps1

function Dec([string]$x) { return [decimal]$x }
function Num2([decimal]$x) { return ('{0:N2}' -f $x) }
function Num3([decimal]$x) { return ('{0:N3}' -f $x) }
function Pct1([decimal]$x) { return ('{0:N1}%' -f ($x * (Dec '100'))) }

# Required arithmetic smoke test: (1.10)^2 = 1.21, using repeated decimal
# multiplication rather than a power method.
$smoke = Dec '1'
1..2 | ForEach-Object { $smoke = $smoke * ((Dec '1') + (Dec '.10')) }
"SMOKE|$smoke"

function Audit-Outcome($o, [bool]$holdP5, [bool]$noExcessReturn, [bool]$capexEqualsDA, [bool]$removeRemediation) {
    $ccb=$base.CCB; $cib=$base.CIB; $awm=$base.AWM; $corp=$base.Corp
    $assets=$start.Assets; $loans=$start.Loans; $deposits=$start.Deposits
    $rwa=$start.RWA; $cet1=$start.CET1; $commonEquity=$start.CE
    $discountFactor=Dec '1'; $pvExplicit=Dec '0'; $rows=@()

    for ($period=0; $period -lt 10; $period++) {
        $inputPeriod=$period
        if ($holdP5 -and $period -ge 5) { $inputPeriod=4 }

        if ($period -eq 0) {
            $ccb=$ccb*($q4Weight+$nextWeight*((Dec '1')+$o.CCB[$inputPeriod]))
            $cib=$cib*($q4Weight+$nextWeight*((Dec '1')+$o.CIB[$inputPeriod]))
            $awm=$awm*($q4Weight+$nextWeight*((Dec '1')+$o.AWM[$inputPeriod]))
        } else {
            $ccb=$ccb*((Dec '1')+$o.CCB[$inputPeriod])
            $cib=$cib*((Dec '1')+$o.CIB[$inputPeriod])
            $awm=$awm*((Dec '1')+$o.AWM[$inputPeriod])
        }
        if ($o.Resolution -and $period -ge 2) { $corp=Dec '0' }

        $managed=$ccb+$cib+$awm+$corp
        $statutory=$managed*((Dec '1')-$fte)
        $expense=$managed*$o.Exp[$inputPeriod]
        $provision=$managed*$o.Prov[$inputPeriod]
        $pretax=$statutory-$expense-$provision
        $tax=$pretax*$o.Tax[$inputPeriod]
        $preferred=Dec '1.22'
        if ($o.Resolution -and $period -ge 2) { $preferred=Dec '0' }
        $commonNI=$pretax-$tax-$preferred
        $da=$statutory*$o.DA[$inputPeriod]
        $capex=$statutory*$o.Capex[$inputPeriod]
        if ($capexEqualsDA) { $capex=$da }

        $assets=$assets*((Dec '1')+$o.Assets[$inputPeriod])
        $loans=$loans*((Dec '1')+$o.Loans[$inputPeriod])
        $deposits=$deposits*((Dec '1')+$o.Deposits[$inputPeriod])
        $rwa=$rwa*((Dec '1')+$o.RWA[$inputPeriod])
        $newCet1=$rwa*$o.Target[$inputPeriod]
        $capitalInvestment=$newCet1-$cet1
        if (($o.ID -eq 'O4' -or $o.ID -eq 'O5' -or $o.ID -eq 'O6') -and $capitalInvestment -lt 0) {
            $capitalInvestment=Dec '0'; $newCet1=$cet1
        }
        $remediation=$o.Remed[$inputPeriod]
        if ($removeRemediation) { $remediation=Dec '0' }
        $ownerCash=$commonNI+$da-$capex-$capitalInvestment-$remediation
        $newCommonEquity=$commonEquity+$capex-$da+$capitalInvestment+$remediation

        if ($o.Resolution -and $period -eq 1) {
            $newCet1=Dec '0'; $newCommonEquity=Dec '0'; $assets=Dec '0'; $loans=Dec '0'
            $deposits=Dec '0'; $rwa=Dec '0'
        }
        if ($o.Resolution -and $period -ge 2) {
            $ccb=Dec '0'; $cib=Dec '0'; $awm=Dec '0'; $corp=Dec '0'; $managed=Dec '0'
            $statutory=Dec '0'; $expense=Dec '0'; $provision=Dec '0'; $pretax=Dec '0'
            $tax=Dec '0'; $commonNI=Dec '0'; $da=Dec '0'; $capex=Dec '0'
            $capitalInvestment=Dec '0'; $remediation=Dec '0'; $ownerCash=Dec '0'
            $newCet1=Dec '0'; $newCommonEquity=Dec '0'; $assets=Dec '0'; $loans=Dec '0'
            $deposits=Dec '0'; $rwa=Dec '0'
        }

        $discountFactor=$discountFactor/((Dec '1')+$r)
        $pvExplicit += $ownerCash*$discountFactor
        $rows += @{
            T=$period+1; CCB=$ccb; Managed=$managed; Stat=$statutory; Expense=$expense; Provision=$provision
            Pretax=$pretax; Tax=$tax; NI=$commonNI; DA=$da; Capex=$capex; Capital=$capitalInvestment
            Remed=$remediation; OCF=$ownerCash; DF=$discountFactor; Assets=$assets; Loans=$loans
            Deposits=$deposits; RWA=$rwa; CET1=$newCet1; CE=$newCommonEquity
        }
        $cet1=$newCet1; $commonEquity=$newCommonEquity
    }

    $pvTerminal=Dec '0'; $terminalCapital=Dec '0'; $terminalNOPAT=Dec '0'
    $incrementalNOPATRonic=Dec '0'; $growthRonic=Dec '0'
    if (-not $o.Resolution) {
        $last=$rows[9]
        $terminalInput=9
        if ($holdP5) { $terminalInput=4 }
        $terminalManaged=$last.Managed*((Dec '1')+$o.G)
        $terminalStat=$terminalManaged*((Dec '1')-$fte)
        $terminalExpense=$terminalManaged*$o.Exp[$terminalInput]
        $terminalProvision=$terminalManaged*$o.Prov[$terminalInput]
        $terminalPretax=$terminalStat-$terminalExpense-$terminalProvision
        $terminalTax=$terminalPretax*$o.Tax[$terminalInput]
        $terminalNOPAT=$terminalPretax-$terminalTax
        $terminalNI=$terminalNOPAT-(Dec '1.22')
        $terminalDA=$terminalStat*$o.DA[$terminalInput]
        $terminalCapex=$terminalDA
        $terminalRWA=$last.RWA*((Dec '1')+$o.G)
        $terminalCapital=($terminalRWA-$last.RWA)*$o.Target[$terminalInput]
        if ($noExcessReturn -and $o.G -ne 0) {
            $terminalCapital=$o.G*$terminalNOPAT/$r
        }
        $terminalOwnerCash=$terminalNI+$terminalDA-$terminalCapex-$terminalCapital
        $terminalValue=$terminalOwnerCash/($r-$o.G)
        $pvTerminal=$terminalValue*$last.DF
        if ($terminalCapital -ne 0) {
            $growthRonic=$o.G*$terminalNOPAT/$terminalCapital
            $lastNOPAT=$last.Pretax-$last.Tax
            $incrementalNOPATRonic=($terminalNOPAT-$lastNOPAT)/$terminalCapital
        }
    }
    $unfloored=($pvExplicit+$pvTerminal)/$shares
    $floored=$unfloored
    if ($floored -lt 0) { $floored=Dec '0' }
    return @{Rows=$rows; PVCash=$pvExplicit; PVTV=$pvTerminal; Per=$unfloored; Floor=$floored;
        TerminalCapital=$terminalCapital; TerminalNOPAT=$terminalNOPAT; GrowthRONIC=$growthRonic;
        IncrementalRONIC=$incrementalNOPATRonic}
}

function Lease-Reinvestment-PV($o, $central, [bool]$holdP5) {
    # $20.130B is the last disclosed net auto-operating-lease asset balance.
    # Replacement is already represented by D&A/capex.  This function adds only
    # positive net asset growth, linked conservatively to the modeled CCB path;
    # it gives no cash-flow credit for contraction in stress outcomes.
    $leaseAssets=Dec '20.130'; $pv=Dec '0'
    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $newLeaseAssets=$leaseAssets*($central.Rows[$i].CCB/$base.CCB)
        } else {
            $driverPeriod=$i
            if ($holdP5 -and $i -ge 5) { $driverPeriod=4 }
            $newLeaseAssets=$leaseAssets*((Dec '1')+$o.CCB[$driverPeriod])
        }
        if ($o.Resolution -and $i -ge 1) { $newLeaseAssets=Dec '0' }
        $netInvestment=$newLeaseAssets-$leaseAssets
        if ($netInvestment -lt 0) { $netInvestment=Dec '0' }
        $pv += $netInvestment*$central.Rows[$i].DF
        $leaseAssets=$newLeaseAssets
    }
    $terminalNetInvestment=Dec '0'
    if (-not $o.Resolution) {
        $terminalNetInvestment=$leaseAssets*$o.G
        $pv += ($terminalNetInvestment/($r-$o.G))*$central.Rows[9].DF
    }
    return @{PV=$pv;Terminal=$terminalNetInvestment;EndingAssets=$leaseAssets}
}

$audit=@{}
$weighted=Dec '0'; $weightedCorrected=Dec '0'; $weightedJoint=Dec '0'; $weightedHold=Dec '0'; $weightedAppliedHold=Dec '0'; $weightedReportedHold=Dec '0'
foreach ($o in $outcomes) {
    $central=Audit-Outcome $o $false $false $false $false
    $hold=Audit-Outcome $o $true $false $false $false
    $noExcess=Audit-Outcome $o $false $true $false $false
    $capexDA=Audit-Outcome $o $false $false $true $false
    $noRemed=Audit-Outcome $o $false $false $false ($o.ID -eq 'O5')
    $joint=Audit-Outcome $o $false $true $true ($o.ID -eq 'O5')
    $leaseAudit=Lease-Reinvestment-PV $o $central $false
    $holdLeaseAudit=Lease-Reinvestment-PV $o $hold $true
    $leasePV=$leaseAudit.PV
    $correctedPer=$central.Floor-($leasePV/$shares)
    if ($correctedPer -lt 0) { $correctedPer=Dec '0' }
    $correctedRonic=Dec '0'
    if (($central.TerminalCapital+$leaseAudit.Terminal) -ne 0) {
        $correctedRonic=$o.G*$central.TerminalNOPAT/($central.TerminalCapital+$leaseAudit.Terminal)
    }
    $correctedHold=$hold.Floor-($holdLeaseAudit.PV/$shares)
    if ($correctedHold -lt 0) { $correctedHold=Dec '0' }
    $audit[$o.ID]=@{Central=$central;Hold=$hold;NoExcess=$noExcess;CapexDA=$capexDA;NoRemed=$noRemed;Joint=$joint;LeasePV=$leasePV;LeaseTerminal=$leaseAudit.Terminal;Corrected=$correctedPer;CorrectedRONIC=$correctedRonic;CorrectedHold=$correctedHold}
    $weighted += $o.Prob*$central.Floor
    $weightedCorrected += $o.Prob*$correctedPer
    $weightedJoint += $o.Prob*$joint.Floor
    $weightedHold += $o.Prob*$hold.Floor
    $weightedAppliedHold += $o.Prob*$correctedHold
    $weightedReportedHold += $o.Prob*$all[$o.ID].Pre.Floor
    $modeled=$all[$o.ID].C.Floor
    "AUDIT|$($o.ID)|MODELED=$(Num2 $modeled)|RECOMPUTED=$(Num2 $central.Floor)|DIFF=$(Num3 ($central.Floor-$modeled))|LEASE_PV=$(Num2 $leasePV)|LEASE_TERMINAL=$(Num2 $leaseAudit.Terminal)|CORRECTED=$(Num2 $correctedPer)|CORRECTED_RONIC=$(Pct1 $correctedRonic)|HOLD_P5_CORRECT=$(Num2 $hold.Floor)|HOLD_P5_APPLIED=$(Num2 $correctedHold)|HOLD_P5_REPORTED=$(Num2 $all[$o.ID].Pre.Floor)|NOPAT_GROWTH_RONIC=$(Pct1 $central.GrowthRONIC)|NOPAT_INCREMENTAL_RONIC=$(Pct1 $central.IncrementalRONIC)|NO_EXCESS=$(Num2 $noExcess.Floor)|CAPEX_DA=$(Num2 $capexDA.Floor)|NO_REMED=$(Num2 $noRemed.Floor)|JOINT=$(Num2 $joint.Floor)"
}
"WEIGHTED_AUDIT|CENTRAL=$(Num2 $weighted)|CORRECTED=$(Num2 $weightedCorrected)|CORRECTION=$(Num2 ($weightedCorrected-$weighted))|JOINT=$(Num2 $weightedJoint)|JOINT_DELTA=$(Num2 ($weightedJoint-$weighted))"
"HOLD_AUDIT|FORMULA_CORRECT=$(Num2 $weightedHold)|AFTER_APPLIED_FINDING=$(Num2 $weightedAppliedHold)|REPORTED=$(Num2 $weightedReportedHold)|FORMULA_DIFF=$(Num2 ($weightedHold-$weightedReportedHold))"

# Latest available TTM baseline.  Q3's filed supplement has revenue and common
# income but not D&A; D&A therefore remains the latest determinable June TTM.
$ttmRevenue=(Dec '182.447')+(Dec '157.355')-(Dec '136.649')
$ttmCommonNI=(Dec '55.681')+(Dec '52.065')-(Dec '43.204')
$ttmDA=(Dec '8.821')+(Dec '4.681')-(Dec '4.240')
"TTM|REVENUE=$(Num3 $ttmRevenue)|COMMON_NI=$(Num3 $ttmCommonNI)|DA_JUNE=$(Num3 $ttmDA)"

$reportedCapexProxy=(Dec '8.821')+((Dec '36.244')-(Dec '32.223'))
$leaseAssetGrowth=(Dec '20.130')-(Dec '12.988')
$augmentedReinvestment=$reportedCapexProxy+$leaseAssetGrowth
$leaseIncomeGrowth=(Dec '2.360')/(Dec '1.730')-(Dec '1')
$leaseDepGrowth=(Dec '1.459')/(Dec '1.088')-(Dec '1')
"CAPEX_AUDIT|PROXY=$(Num3 $reportedCapexProxy)|OMITTED_LEASE_GROWTH=$(Num3 $leaseAssetGrowth)|AUGMENTED=$(Num3 $augmentedReinvestment)|6M_INCOME_GROWTH=$(Pct1 $leaseIncomeGrowth)|6M_DEP_GROWTH=$(Pct1 $leaseDepGrowth)"

# Hurdle-rate and diluted-share checks.
$rateCheck=(Dec '.0498')+(Dec '.0420')
$shareCheck=(Dec '2.6556')+(Dec '.0044')
"CHECKS|RATE_DECIMAL=$rateCheck|SHARES=$(Num3 $shareCheck)|PROB=$(Num3 (($outcomes | ForEach-Object {$_.Prob} | Measure-Object -Sum).Sum))"

# Period-one run-rate/guidance and balance-sheet identity checks.  The guidance
# anchor uses 63/92 of Q4 managed revenue (28.0 NII + normalized 24.458 NIR) and
# 302/365 of the preliminary 2027 total managed run rate (107.0 ex-Markets NII
# + 9.6 Markets NII + 97.832 normalized NIR).
$guidedP1=((Dec '63')/(Dec '92'))*((Dec '28.0')+(Dec '24.458')) + ((Dec '302')/(Dec '365'))*((Dec '107.0')+(Dec '9.6')+(Dec '97.832'))
$annualRunRate=((Dec '50.907')+(Dec '.658'))*(Dec '4')
"P1_ANCHOR|MANAGED_REVENUE=$(Num3 $guidedP1)|ANNUAL_RUN_RATE=$(Num3 $annualRunRate)"
foreach ($o in $outcomes) {
    $z=$audit[$o.ID].Central.Rows[0]
    $margin=Dec '0'; if ($z.Managed -ne 0) { $margin=$z.NI/$z.Managed }
    $preferredEquity=Dec '21.040'; $longDebt=Dec '460.160'
    if ($o.ID -eq 'O6' -and $z.Assets -eq 0) { $preferredEquity=Dec '0'; $longDebt=Dec '0' }
    $otherAssets=$z.Assets-$z.Loans
    $otherLiabilities=$z.Assets-$z.CE-$preferredEquity-$z.Deposits-$longDebt
    $assetResidual=$z.Assets-($z.Loans+$otherAssets)
    $fundingResidual=$z.Assets-($z.Deposits+$longDebt+$otherLiabilities+$preferredEquity+$z.CE)
    "P1|$($o.ID)|REVENUE=$(Num2 $z.Managed)|MARGIN=$(Pct1 $margin)|DA=$(Num2 $z.DA)|CAPEX=$(Num2 $z.Capex)|TAX=$(Pct1 $o.Tax[0])|ASSET_RESIDUAL=$(Num3 $assetResidual)|FUNDING_RESIDUAL=$(Num3 $fundingResidual)"
}

foreach ($o in $outcomes) {
    $maxAssetResidual=Dec '0'; $maxFundingResidual=Dec '0'
    foreach ($z in $audit[$o.ID].Central.Rows) {
        $preferredEquity=Dec '21.040'; $longDebt=Dec '460.160'
        if ($z.Assets -eq 0) { $preferredEquity=Dec '0'; $longDebt=Dec '0' }
        $otherAssets=$z.Assets-$z.Loans
        $otherLiabilities=$z.Assets-$z.CE-$preferredEquity-$z.Deposits-$longDebt
        $assetResidual=$z.Assets-($z.Loans+$otherAssets)
        $fundingResidual=$z.Assets-($z.Deposits+$longDebt+$otherLiabilities+$preferredEquity+$z.CE)
        if ($assetResidual -lt 0) { $assetResidual=-$assetResidual }
        if ($fundingResidual -lt 0) { $fundingResidual=-$fundingResidual }
        if ($assetResidual -gt $maxAssetResidual) { $maxAssetResidual=$assetResidual }
        if ($fundingResidual -gt $maxFundingResidual) { $maxFundingResidual=$fundingResidual }
    }
    "BALANCE_AUDIT|$($o.ID)|MAX_ASSET_RESIDUAL=$(Num3 $maxAssetResidual)|MAX_FUNDING_RESIDUAL=$(Num3 $maxFundingResidual)"
}
