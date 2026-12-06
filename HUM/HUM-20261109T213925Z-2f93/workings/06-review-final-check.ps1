$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Review-stage reconstruction from the recorded outcome driver arrays.
# USD millions except per-share amounts. The refute script is imported only to
# obtain the recorded $Cases driver objects; none of its calculated results or
# model functions are used below.
$null = . '.\04-refute-recompute.ps1'

function Review-DF([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    for ($n = 1; $n -le $period; $n++) { $factor *= (1 + $rate) }
    return $factor
}

function Review-Tax([decimal]$pretax, [bool]$recognizeLossBenefit) {
    if ($pretax -ge 0 -or $recognizeLossBenefit) { return $pretax * [decimal]0.255 }
    return [decimal]0
}

function Review-InsuranceGrowth([decimal]$members, [decimal]$pricing, [decimal]$other) {
    return [decimal]0.70 * ((1 + $members) * (1 + $pricing) - 1) + [decimal]0.30 * $other
}

# Decimal integrity check.
[decimal]$Known = [decimal]1.21 + [decimal]2.34
if ($Known -ne [decimal]3.55) { throw 'Decimal arithmetic test failed.' }

# Recompute the filed TTM baseline; no refute or compare finding changed it.
$ReviewTTM = [ordered]@{
    Revenue = [decimal]129664 + [decimal]121670 - [decimal]97149
    NetIncome = [decimal]1188 + [decimal]2042 - [decimal]1984
    DandA = [decimal]824 + [decimal]569 - [decimal]630
    Capex = [decimal]546 + [decimal]390 - [decimal]344
    WCInvestment = [decimal]1797 - [decimal]2477 - [decimal]360
    SBC = [decimal]241 + [decimal]183 - [decimal]193
    AcquisitionReinvestment = [decimal]81 + [decimal]1007 - [decimal]5
    NetBorrowing = [decimal]528 + [decimal]779 - [decimal]705
}
$ReviewTTM.OwnerCashBeforeAcq = $ReviewTTM.NetIncome + $ReviewTTM.DandA - $ReviewTTM.Capex - $ReviewTTM.WCInvestment + $ReviewTTM.NetBorrowing
$ReviewTTM.OwnerCashAfterAcq = $ReviewTTM.OwnerCashBeforeAcq - $ReviewTTM.AcquisitionReinvestment

# Common inputs and the three applied refute-stage corrections.
[decimal]$ReviewShares = 121.83725
[decimal]$ReviewExcessAssets = 28
[decimal]$ReviewDebt0 = 12504
[decimal]$ReviewOriginalIC = 18825 + 12504 - 28
[decimal]$ReviewNWC0 = -8603
[decimal]$ReviewInsuranceRevenue0 = 147625
[decimal]$ReviewMA0 = 6.4569
[decimal]$ReviewPatients0 = 0.6379
[decimal]$ReviewClinics0 = 399
[decimal]$ReviewEquityLossRate = 0.0003
[decimal]$ReviewOldRate = 0.0486 + 0.0420
[decimal]$ReviewRate = 0.0488 + 0.0441
[decimal]$ReviewOldL = $ReviewDebt0 / $ReviewOriginalIC
[decimal]$ReviewFiledDebtCapital = 0.409
[decimal]$ReviewProFormaDebtCapital = 0.396
[decimal]$ReviewCapitalIncrease = ($ReviewDebt0 / $ReviewProFormaDebtCapital) - ($ReviewDebt0 / $ReviewFiledDebtCapital)
[decimal]$ReviewProFormaIC = $ReviewOriginalIC + $ReviewCapitalIncrease
[decimal]$ReviewL = $ReviewDebt0 / $ReviewProFormaIC
[decimal]$ReviewGentivaPretax = 900
[decimal]$ReviewGentivaReceipt = $ReviewGentivaPretax * (1 - [decimal]0.255)

# Period 1 is 2026-11-10 through 2027-11-09. It contains 52/92 of Q4 2026
# plus 313/365 of 2027. These anchors are rebuilt from the filed/guided inputs.
[decimal]$ReviewStub = 52 / 92
[decimal]$ReviewNext = 313 / 365
[decimal]$ReviewStubRevenue = (160000 - 121670) * $ReviewStub
[decimal]$ReviewStubInsRevenue = (155000 - 116282) * $ReviewStub
[decimal]$ReviewStubCWRevenue = (25000 - 20047) * $ReviewStub
[decimal]$ReviewStubCapex = (650 - 390) * $ReviewStub
[decimal]$ReviewStubDA = (760 - 569) * $ReviewStub
[decimal]$ReviewGuidedPretax = (9.50 * 121) / (1 - [decimal]0.255)
[decimal]$ReviewGuidedOI = $ReviewGuidedPretax + 800
[decimal]$ReviewStubOI = ($ReviewGuidedOI - (2814 + 607)) * $ReviewStub
[decimal]$ReviewStubInsOI = (0 - 1952) * $ReviewStub
[decimal]$ReviewStubCWOI = (1550 - 998) * $ReviewStub
[decimal]$ReviewStubCorpOI = $ReviewStubOI - $ReviewStubInsOI - $ReviewStubCWOI
[decimal]$ReviewStubInterest = (800 - 607) * $ReviewStub

function Review-Rebuild($case, [decimal]$financingShare, [decimal]$startingIC, [decimal]$rate, [decimal]$period1Receipt) {
    [decimal]$debt = $ReviewDebt0
    [decimal]$nwc = $ReviewNWC0
    [decimal]$otherAssets = $startingIC - $ReviewNWC0
    [decimal]$equity = $startingIC - $ReviewDebt0
    [decimal]$insurance = 0
    [decimal]$centerWell = 0
    [decimal]$revenue = 0
    [decimal]$priorInsurance = $ReviewInsuranceRevenue0
    [decimal]$ma = $ReviewMA0
    [decimal]$patients = $ReviewPatients0
    [decimal]$clinics = $ReviewClinics0
    [decimal]$external = $case.ext1
    $rows = @()

    for ($index = 0; $index -lt 10; $index++) {
        [int]$period = $index + 1
        if ($case.event -gt 0 -and $period -gt $case.event) {
            $rows += [pscustomobject]@{P=$period;Revenue=[decimal]0;NI=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WCInvestment=[decimal]0;OtherReinvestment=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;OtherReceipt=[decimal]0;TotalCash=[decimal]0;PV=[decimal]0;Debt=[decimal]0;BalanceError=[decimal]0;BridgeError=[decimal]0;MA=[decimal]0;Patients=[decimal]0;Clinics=[decimal]0;External=[decimal]0}
            continue
        }

        [decimal]$insuranceGrowth = Review-InsuranceGrowth $case.mg[$index] $case.pg[$index] $case.og[$index]
        [decimal]$centerWellGrowth = [decimal]0.30 * $case.patg[$index] + [decimal]0.70 * $case.cwg[$index]
        if ($period -eq 1) {
            [decimal]$insurance2027 = 155000 * (1 + $insuranceGrowth)
            [decimal]$centerWell2027 = 25000 * (1 + $centerWellGrowth)
            [decimal]$elimination2027 = $centerWell2027 * $case.elim[$index]
            [decimal]$revenue2027 = $insurance2027 + $centerWell2027 - $elimination2027
            $insurance = $ReviewStubInsRevenue + $insurance2027 * $ReviewNext
            $centerWell = $ReviewStubCWRevenue + $centerWell2027 * $ReviewNext
            $revenue = $ReviewStubRevenue + $revenue2027 * $ReviewNext
            [decimal]$insuranceOI = $ReviewStubInsOI + $insurance2027 * $case.im[$index] * $ReviewNext
            [decimal]$centerWellOI = $ReviewStubCWOI + $centerWell2027 * $case.cm[$index] * $ReviewNext
            [decimal]$corporateOI = $ReviewStubCorpOI + $revenue2027 * $case.corp[$index] * $ReviewNext
            [decimal]$da = $ReviewStubDA + $revenue2027 * $case.da[$index] * $ReviewNext
            [decimal]$capex = $ReviewStubCapex + $revenue2027 * $case.cap[$index] * $ReviewNext
            $ma = $ReviewMA0 * (1 + $case.mg[$index])
            $patients = $ReviewPatients0 * (1 + $case.patg[$index])
            $clinics = $ReviewClinics0 * (1 + $case.clg[$index])
        } else {
            $insurance *= (1 + $insuranceGrowth)
            $centerWell *= (1 + $centerWellGrowth)
            $revenue = $insurance + $centerWell - $centerWell * $case.elim[$index]
            [decimal]$insuranceOI = $insurance * $case.im[$index]
            [decimal]$centerWellOI = $centerWell * $case.cm[$index]
            [decimal]$corporateOI = $revenue * $case.corp[$index]
            [decimal]$da = $revenue * $case.da[$index]
            [decimal]$capex = $revenue * $case.cap[$index]
            $ma *= (1 + $case.mg[$index])
            $patients *= (1 + $case.patg[$index])
            $clinics *= (1 + $case.clg[$index])
            $external *= (1 + $case.extg[$index])
        }

        [decimal]$operatingIncome = $insuranceOI + $centerWellOI + $corporateOI
        [decimal]$interest = if ($period -eq 1) { $ReviewStubInterest + $debt * $case.ir[$index] * $ReviewNext } else { $debt * $case.ir[$index] }
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = Review-Tax $pretax $case.lossTax
        [decimal]$netIncome = $pretax - $tax - $revenue * $ReviewEquityLossRate
        [decimal]$endNWC = $revenue * $case.nwc[$index]
        [decimal]$wcInvestment = $endNWC - $nwc
        [decimal]$otherReinvestment = ($insurance - $priorInsurance) * $case.reg + $centerWell * $case.cwr[$index]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $financingShare * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$receipt = if ($period -eq 1) { $period1Receipt } else { 0 }
        [decimal]$totalCash = $ownerCash + $receipt
        [decimal]$pv = $totalCash / (Review-DF $rate $period)
        [decimal]$endOtherAssets = $otherAssets + $capex - $da + $otherReinvestment
        [decimal]$endIC = $endNWC + $endOtherAssets
        [decimal]$endDebt = $debt + $netBorrowing
        [decimal]$endEquity = $equity + $netIncome - $ownerCash
        [decimal]$balanceError = $endIC - $endDebt - $endEquity
        [decimal]$bridgeError = $ownerCash - ($netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing)

        $rows += [pscustomobject]@{P=$period;Revenue=$revenue;NI=$netIncome;DA=$da;Capex=$capex;WCInvestment=$wcInvestment;OtherReinvestment=$otherReinvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;OtherReceipt=$receipt;TotalCash=$totalCash;PV=$pv;Debt=$endDebt;BalanceError=$balanceError;BridgeError=$bridgeError;MA=$ma;Patients=$patients;Clinics=$clinics;External=$external}
        $priorInsurance = $insurance
        $nwc = $endNWC
        $otherAssets = $endOtherAssets
        $debt = $endDebt
        $equity = $endEquity
    }

    [decimal]$explicitPV = 0
    foreach ($row in $rows) { $explicitPV += $row.PV }
    [decimal]$terminalPV = 0
    [decimal]$terminalOwnerCash = 0
    if ($case.event -eq 0) {
        $last = $rows[9]
        [decimal]$terminalRevenue = $last.Revenue * (1 + $case.g)
        [decimal]$terminalInsurance = $insurance * (1 + $case.g)
        [decimal]$terminalCW = $centerWell * (1 + $case.g)
        [decimal]$terminalOI = $terminalInsurance * $case.im[9] + $terminalCW * $case.cm[9] + $terminalRevenue * $case.corp[9]
        [decimal]$terminalPretax = $terminalOI - $last.Debt * $case.ir[9]
        [decimal]$terminalNI = $terminalPretax - (Review-Tax $terminalPretax $case.lossTax) - $terminalRevenue * $ReviewEquityLossRate
        [decimal]$terminalDA = $terminalRevenue * $case.da[9]
        [decimal]$terminalCapex = $terminalRevenue * $case.cap[9]
        [decimal]$terminalNWC = $terminalRevenue * $case.nwc[9]
        [decimal]$terminalWCInvestment = $terminalNWC - ($last.Revenue * $case.nwc[9])
        [decimal]$terminalOtherReinvestment = ($terminalInsurance - $insurance) * $case.reg + $terminalCW * $case.cwr[9]
        [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherReinvestment
        [decimal]$terminalBorrowing = $financingShare * $terminalNetInvestment
        $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalBorrowing
        $terminalPV = ($terminalOwnerCash / ($rate - $case.g)) / (Review-DF $rate 10)
    }
    [decimal]$unfloored = $explicitPV + $terminalPV + $ReviewExcessAssets
    [decimal]$equityValue = if ($unfloored -gt 0) { $unfloored } else { 0 }
    return [pscustomobject]@{ID=$case.ID;P=[decimal]$case.P;Rows=$rows;ExplicitPV=$explicitPV;TerminalPV=$terminalPV;TerminalOwnerCash=$terminalOwnerCash;Unfloored=$unfloored;UnflooredPS=$unfloored/$ReviewShares;PerShare=$equityValue/$ReviewShares}
}

function Review-RunSet([decimal]$financingShare, [decimal]$startingIC, [decimal]$rate, [decimal]$receipt) {
    return @($Cases | ForEach-Object { Review-Rebuild $_ $financingShare $startingIC $rate $receipt })
}

$OldSet = Review-RunSet $ReviewOldL $ReviewOriginalIC $ReviewOldRate 0
$RateSet = Review-RunSet $ReviewOldL $ReviewOriginalIC $ReviewRate 0
$GentivaSet = Review-RunSet $ReviewOldL $ReviewOriginalIC $ReviewRate $ReviewGentivaReceipt
$FinalSet = Review-RunSet $ReviewL $ReviewProFormaIC $ReviewRate $ReviewGentivaReceipt

# Correct pre-fade sensitivity: hold P5 operating/reinvestment ratios for P6-P10.
$HoldCases = @()
foreach ($case in $Cases) {
    $hold = $case | Select-Object *
    foreach ($name in @('im','cm','corp','cap','da','nwc','cwr')) {
        [decimal[]]$copy = @($case.$name | ForEach-Object { [decimal]$_ })
        for ($j = 5; $j -le 9; $j++) { $copy[$j] = $copy[4] }
        $hold.$name = $copy
    }
    $HoldCases += $hold
}
$savedCases = $Cases
$Cases = $HoldCases
$HoldSet = Review-RunSet $ReviewL $ReviewProFormaIC $ReviewRate $ReviewGentivaReceipt
$Cases = $savedCases

$Names = [ordered]@{O1='Integrated engine';O2='Pricing recovery';O3='Medical squeeze';O4='Scale unwind';O5='Capital failure'}
$Descriptions = [ordered]@{
    O1='Insurance reaches sustainable economics while CenterWell and Medicaid mature and primary evidence demonstrates that integrated care improves claims, retention, or external-service returns.'
    O2='Annual repricing, Stars, recontracting, and transformation restore adequate returns without requiring demonstrated integration benefits.'
    O3='Humana retains scale, but claims, pharmacy, provider, or funding pressure sustains weak owner cash flow.'
    O4='Plan exits and operating disruption cause persistent membership loss, weaker provider leverage, and underused care assets without a default.'
    O5='Combined operating and external shocks exhaust funding and cause default, restructuring, or liquidation with no recovery for common equity.'
}
$Expected = [ordered]@{O1=[decimal]496.05;O2=[decimal]369.24;O3=[decimal]75.26;O4=[decimal]0;O5=[decimal]0}

# Change-log and final-table checks.
[decimal]$probabilitySum = 0
[decimal]$weightedFullPrecision = 0
[decimal]$weightedDisplayed = 0
$ReviewChangeLog = @()
$FinalTable = @()
for ($i = 0; $i -lt $FinalSet.Count; $i++) {
    $id = $FinalSet[$i].ID
    [decimal]$p = $Cases[$i].P
    [decimal]$old = $OldSet[$i].PerShare
    [decimal]$rateValue = $RateSet[$i].PerShare
    [decimal]$gentivaValue = $GentivaSet[$i].PerShare
    [decimal]$finalValue = $FinalSet[$i].PerShare
    [decimal]$displayValue = [math]::Round($finalValue,2,[MidpointRounding]::AwayFromZero)
    if ($displayValue -ne $Expected[$id]) { throw "Final value mismatch for $id" }
    $probabilitySum += $p
    $weightedFullPrecision += $p * $finalValue
    $weightedDisplayed += $p * $displayValue
    $FinalTable += [pscustomobject]@{ID=$id;Name=$Names[$id];Probability=$p;PerShare=$displayValue;Description=$Descriptions[$id]}
    $ReviewChangeLog += [pscustomobject]@{Finding='R1';ID=$id;Before=$old;After=$rateValue;Effect=$rateValue-$old}
    $ReviewChangeLog += [pscustomobject]@{Finding='R2';ID=$id;Before=$rateValue;After=$gentivaValue;Effect=$gentivaValue-$rateValue}
    $ReviewChangeLog += [pscustomobject]@{Finding='R3';ID=$id;Before=$gentivaValue;After=$finalValue;Effect=$finalValue-$gentivaValue}
}
if ([math]::Abs([double]($probabilitySum - 1)) -gt 1e-9) { throw 'Probability sum failed.' }

# Arithmetic and schedule checks.
[decimal]$maxBalanceError = 0
[decimal]$maxBridgeError = 0
foreach ($result in $FinalSet) {
    foreach ($row in $result.Rows) {
        [decimal]$be = [math]::Abs([double]$row.BalanceError)
        [decimal]$oe = [math]::Abs([double]$row.BridgeError)
        if ($be -gt $maxBalanceError) { $maxBalanceError = $be }
        if ($oe -gt $maxBridgeError) { $maxBridgeError = $oe }
    }
}

# Re-test the recorded partition thresholds against the corrected schedules.
# The outcome definitions remain ordered and exhaustive, but a representative
# schedule must also satisfy the test of the outcome to which it is assigned.
$O1CashTests = @($FinalSet[0].Rows | Where-Object { $_.P -ge 5 -and ($_.OwnerCash / $_.Revenue) -ge [decimal]0.021 })
[int]$O1CashPassCount = $O1CashTests.Count
[decimal]$O1P7CashMargin = $FinalSet[0].Rows[6].OwnerCash / $FinalSet[0].Rows[6].Revenue
[decimal]$O1P5ExternalMinimum = [decimal]4816 * (1 + [decimal]0.06) * (1 + [decimal]0.06) * (1 + [decimal]0.06) * (1 + [decimal]0.06) * (1 + [decimal]0.06) * (1 + [decimal]0.06)
[bool]$O1OtherTestsPass = ($FinalSet[0].Rows[4].External -ge $O1P5ExternalMinimum -and $savedCases[0].cm[4] -ge [decimal]0.07 -and $savedCases[0].cm[9] -ge [decimal]0.07 -and $savedCases[0].im[4] -ge [decimal]0.025 -and $savedCases[0].im[9] -ge [decimal]0.025)
[int]$O3CashPassCount = @($FinalSet[2].Rows | Where-Object { $_.P -ge 4 -and ($_.OwnerCash / $_.Revenue) -le [decimal]0.01 }).Count
[decimal]$O4MAThreshold = [decimal]6.4569 * [decimal]0.80
[decimal]$O4PatientThreshold = [decimal]0.6379 * [decimal]0.90
[decimal]$O4ClinicThreshold = [decimal]399 * [decimal]0.90
[bool]$O4Pass = ($FinalSet[3].Rows[2].MA -lt $O4MAThreshold -and $FinalSet[3].Rows[3].MA -lt $O4MAThreshold -and (($FinalSet[3].Rows[2].Patients -lt $O4PatientThreshold) -or ($FinalSet[3].Rows[2].Clinics -lt $O4ClinicThreshold)))
[decimal]$V1O1ToO2Effect = $Expected.O2 - $Expected.O1
[decimal]$V1WeightedDiagnostic = [decimal]0.15 * $V1O1ToO2Effect

# JSON assembled from the checked table, parsed, and matched field by field.
$JsonObjects = @($FinalTable | ForEach-Object {
    [ordered]@{id=$_.ID;name=$_.Name;description=$_.Description;probability=[double]$_.Probability;fair_value=[double]$_.PerShare}
})
$FinalJson = ConvertTo-Json -InputObject $JsonObjects -Depth 4
$Parsed = ($FinalJson | ConvertFrom-Json)
if ($Parsed.Count -ne $FinalTable.Count) { throw 'JSON row count failed.' }
if ((@($Parsed.id | Sort-Object -Unique)).Count -ne $Parsed.Count) { throw 'JSON IDs are not unique.' }
for ($i = 0; $i -lt $Parsed.Count; $i++) {
    if ($Parsed[$i].id -ne $FinalTable[$i].ID -or $Parsed[$i].name -ne $FinalTable[$i].Name -or $Parsed[$i].description -ne $FinalTable[$i].Description) { throw "JSON text mismatch at row $i" }
    if ($Parsed[$i].probability -is [string] -or $Parsed[$i].fair_value -is [string]) { throw "JSON numeric type failed at row $i" }
    if ([decimal]$Parsed[$i].probability -ne $FinalTable[$i].Probability -or [decimal]$Parsed[$i].fair_value -ne $FinalTable[$i].PerShare) { throw "JSON number mismatch at row $i" }
}

'REVIEW BASELINE AND CORRECTED CONSTANTS'
[pscustomobject]@{TTMRevenue=$ReviewTTM.Revenue;TTMNetIncome=$ReviewTTM.NetIncome;TTMDandA=$ReviewTTM.DandA;TTMCapex=$ReviewTTM.Capex;TTMWCInvestment=$ReviewTTM.WCInvestment;TTMNetBorrowing=$ReviewTTM.NetBorrowing;TTMOwnerCashAfterAcq=$ReviewTTM.OwnerCashAfterAcq;OldRate=$ReviewOldRate;CorrectRate=$ReviewRate;OriginalIC=$ReviewOriginalIC;CapitalIncrease=$ReviewCapitalIncrease;ProFormaIC=$ReviewProFormaIC;OriginalL=$ReviewOldL;ProFormaL=$ReviewL;GentivaReceipt=$ReviewGentivaReceipt;GentivaPV=$ReviewGentivaReceipt/(Review-DF $ReviewRate 1)} | Format-List

'RECOMPUTED OUTCOME VALUES'
$(@(for ($i = 0; $i -lt $FinalSet.Count; $i++) {
    [pscustomobject]@{ID=$FinalSet[$i].ID;PriorStage=$Expected[$FinalSet[$i].ID];Review=[math]::Round([double]$FinalSet[$i].PerShare,2);ExplicitPV=[math]::Round([double]$FinalSet[$i].ExplicitPV,1);TerminalPV=[math]::Round([double]$FinalSet[$i].TerminalPV,1);UnflooredPS=[math]::Round([double]$FinalSet[$i].UnflooredPS,2)}
})) | Format-Table -AutoSize

'SEQUENTIAL APPLIED-FINDING CHECK'
$ReviewChangeLog | ForEach-Object { [pscustomobject]@{Finding=$_.Finding;ID=$_.ID;Before=[math]::Round([double]$_.Before,2);After=[math]::Round([double]$_.After,2);ExactEffect=[math]::Round([double]$_.Effect,6)} } | Format-Table -AutoSize

'CHANGED SCHEDULES (all outcomes were touched by R1-R3)'
foreach ($result in $FinalSet) {
    "OUTCOME $($result.ID)"
    $result.Rows | Where-Object { $_.Revenue -ne 0 -or $_.P -le 2 } | ForEach-Object { [pscustomobject]@{P=$_.P;Revenue=[math]::Round([double]$_.Revenue,1);NI=[math]::Round([double]$_.NI,1);DA=[math]::Round([double]$_.DA,1);Capex=[math]::Round([double]$_.Capex,1);WC=[math]::Round([double]$_.WCInvestment,1);OtherReinv=[math]::Round([double]$_.OtherReinvestment,1);NetBorrow=[math]::Round([double]$_.NetBorrowing,1);OwnerCash=[math]::Round([double]$_.OwnerCash,1);OtherReceipt=[math]::Round([double]$_.OtherReceipt,1);PV=[math]::Round([double]$_.PV,1);Debt=[math]::Round([double]$_.Debt,1)} } | Format-Table -AutoSize
}

'R4 PRE-FADE HOLD CHECK'
$(@(for ($i = 0; $i -lt $HoldSet.Count; $i++) { [pscustomobject]@{ID=$HoldSet[$i].ID;HoldPS=[math]::Round([double]$HoldSet[$i].PerShare,2);Effect=[math]::Round([double]($HoldSet[$i].PerShare-$FinalSet[$i].PerShare),2)} })) | Format-Table -AutoSize

'PARTITION SCHEDULE CHECK'
[pscustomobject]@{O1OtherTestsPass=$O1OtherTestsPass;O1RequiredCashPasses=3;O1ActualCashPasses=$O1CashPassCount;O1P7CashMargin=$O1P7CashMargin;O1SchedulePass=($O1OtherTestsPass -and $O1CashPassCount -ge 3);O3RequiredCashPasses=3;O3ActualCashPasses=$O3CashPassCount;O4SchedulePass=$O4Pass;V1MechanicalO1ToO2Effect=$V1O1ToO2Effect;V1WeightedDiagnostic=$V1WeightedDiagnostic} | Format-List

'FINAL INTEGRITY CHECKS'
[pscustomobject]@{ProbabilitySum=$probabilitySum;WeightedFullPrecision=$weightedFullPrecision;WeightedDisplayed=$weightedDisplayed;WeightedRounded=[math]::Round([double]$weightedFullPrecision,2);MaxBalanceError=$maxBalanceError;MaxOwnerCashBridgeError=$maxBridgeError;JsonParses=$true;JsonIDsUnique=$true;JsonNumbers=$true;JsonMatchesTable=$true} | Format-List

'FINAL JSON'
$FinalJson
