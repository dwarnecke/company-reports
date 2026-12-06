$ErrorActionPreference = 'Stop'

# TELUS Corporation Stage: Refute independent audit.
# CAD millions except per-share amounts and ratios. Valuation date 2026-11-15.
# The model script is loaded only for its stated outcome driver arrays and its
# reported results. All cash-flow, balance-sheet and valuation arithmetic below
# is an independent implementation using [decimal] arithmetic.

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }
$null = . "$PSScriptRoot\03-model-telus-dcf.ps1"
$reportedResults = $results

function Audit-DF([decimal]$rate, [int]$period) {
    [decimal]$factor = [decimal]1
    for ($i = 1; $i -le $period; $i++) { $factor *= ([decimal]1 + $rate) }
    return [decimal]1 / $factor
}

function Audit-Sum($values) {
    [decimal]$total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}

# Independently re-entered primary-source baseline inputs.
$auditFY = [ordered]@{
    Revenue=[decimal]20346; NetIncomeCommon=[decimal]1113; DA=[decimal]4059
    Capex=[decimal]2566; WorkingCapitalInvestment=[decimal]105; SBC=[decimal]144
}
$auditCY = [ordered]@{
    Revenue=[decimal]14929; NetIncomeCommon=[decimal]-2371; DA=[decimal]3010
    Capex=[decimal]2030; WorkingCapitalInvestment=[decimal]-507; SBC=[decimal]131
}
$auditPY = [ordered]@{
    Revenue=[decimal]15116; NetIncomeCommon=[decimal]821; DA=[decimal]3007
    Capex=[decimal]1917; WorkingCapitalInvestment=[decimal]-68; SBC=[decimal]121
}
$auditTTM = [ordered]@{}
foreach ($line in $auditFY.Keys) { $auditTTM[$line] = $auditFY[$line] + $auditCY[$line] - $auditPY[$line] }
$auditTTMOtherReinvestment = [decimal]587
$auditTTMNetBorrowing = [decimal]198
$auditTTMOwnerCash = $auditTTM.NetIncomeCommon + $auditTTM.DA - $auditTTM.Capex -
    $auditTTM.WorkingCapitalInvestment - $auditTTMOtherReinvestment + $auditTTMNetBorrowing

# Corrected capital classification. The C$920m securitization balance is an
# operating funding liability against receivables, not general-purpose debt.
[decimal]$securitizationFunding = [decimal]920
[decimal]$reportedGrossDebt = [decimal]31360
[decimal]$reportedInvestedCapital = [decimal]42959
[decimal]$correctedGrossDebt = $reportedGrossDebt - $securitizationFunding
[decimal]$correctedInvestedCapital = $reportedInvestedCapital - $securitizationFunding
[decimal]$reportedL = $reportedGrossDebt / $reportedInvestedCapital
[decimal]$correctedL = $correctedGrossDebt / $correctedInvestedCapital
[decimal]$reportedShares = [decimal]'1612.920326'
[decimal]$correctedShares = [decimal]1615 # 1,592 common + 23 zero-cost RSUs/DSUs, rounded as filed at 2026-10-31

# Values repeated here so the audit logic does not depend on the model functions.
[decimal]$auditRate = [decimal]'0.0956'
[decimal]$auditG = [decimal]'0.025'
[decimal]$auditTax = [decimal]'0.257'
[decimal]$auditNciRatio = [decimal]'0.0010'
[decimal]$auditExcessAssets = [decimal]1331
[decimal]$auditMinimumCash = [decimal]750
[decimal]$auditOpeningNWCReported = [decimal]164
[decimal]$auditOpeningLongLived = [decimal]42045
[decimal]$auditStubFraction = [decimal]46 / [decimal]365
[decimal]$auditP1NextFraction = [decimal]319 / [decimal]365
[decimal]$auditRestructuringStub = [decimal]105
[decimal]$auditRestructuringP1 = [decimal]105
$auditSegmentBase = [ordered]@{TTech=[decimal]15436; Health=[decimal]2120; Digital=[decimal]2948; Eliminations=[decimal]-400}

function Get-AuditStub([hashtable]$o, [decimal]$debtStart, [decimal]$financingShare, [bool]$reclassifySecuritization, [bool]$zeroBorrowing) {
    [decimal]$revenue = Audit-Sum $auditSegmentBase.Values
    [decimal]$operatingFundingCost = if ($reclassifySecuritization) { $securitizationFunding * $o.InterestRate[0] } else { [decimal]0 }
    [decimal]$ebitda = $auditSegmentBase.TTech*$o.TTechMargin[0] + $auditSegmentBase.Health*$o.HealthMargin[0] +
        $auditSegmentBase.Digital*$o.DigitalMargin[0] + $o.Unallocated[0] - $operatingFundingCost
    [decimal]$da = $revenue*$o.DARatio[0]
    [decimal]$capex = $revenue*$o.CapexRatio[0]
    [decimal]$wc = $revenue*$o.WCRatio[0]
    [decimal]$other = $revenue*$o.OtherRatio[0]
    [decimal]$annualNetInvestment = $capex-$da+$wc+$other
    [decimal]$netInvestment = $annualNetInvestment*$auditStubFraction+$auditRestructuringStub
    [decimal]$netBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $financingShare*$netInvestment }
    [decimal]$interest = $debtStart*$o.InterestRate[0]
    [decimal]$pretax = $ebitda-$da-$interest
    [decimal]$tax = if ($pretax -gt 0) { $pretax*$auditTax } else { [decimal]0 }
    [decimal]$nci = if (($pretax-$tax) -gt 0) { $revenue*$auditNciRatio } else { [decimal]0 }
    [decimal]$ni = $pretax-$tax-$nci
    [decimal]$ownerCash = ($ni+$da-$capex-$wc-$other)*$auditStubFraction-$auditRestructuringStub+$netBorrowing
    return [pscustomobject]@{
        NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
        WCInvestment=$wc*$auditStubFraction
        LongLivedInvestment=($annualNetInvestment-$wc)*$auditStubFraction+$auditRestructuringStub
    }
}

function Audit-OperatingOutcome(
    [hashtable]$o,
    [decimal]$debtStart,
    [decimal]$investedCapitalStart,
    [decimal]$financingShare,
    [decimal]$shareCount,
    [bool]$reclassifySecuritization,
    [bool]$useExactTerminal,
    [bool]$holdDAAtYear5,
    [bool]$zeroBorrowing=$false
) {
    $stub = Get-AuditStub $o $debtStart $financingShare $reclassifySecuritization $zeroBorrowing
    [decimal]$debt = $debtStart+$stub.NetBorrowing
    if ($stub.OwnerCash -gt 0) { $debt -= $stub.OwnerCash }
    [decimal]$openingNWC = $auditOpeningNWCReported
    if ($reclassifySecuritization) { $openingNWC -= $securitizationFunding }
    [decimal]$nwc = $openingNWC+$stub.WCInvestment
    [decimal]$longLived = $auditOpeningLongLived+$stub.LongLivedInvestment
    [decimal]$ic = $auditMinimumCash+$nwc+$longLived
    if ([math]::Abs([double](($investedCapitalStart+$stub.NetInvestment)-$ic)) -gt 0.000001) { throw "Opening IC roll failed for $($o.ID)" }
    [decimal]$ttech=$auditSegmentBase.TTech; [decimal]$health=$auditSegmentBase.Health
    [decimal]$digital=$auditSegmentBase.Digital; [decimal]$elim=$auditSegmentBase.Eliminations
    [decimal]$pvCash=0
    $rows=@()

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$nextTTech=$ttech*([decimal]1+$o.TTechGrowth[$i])
        [decimal]$nextHealth=if (($o.SalePeriod -gt 0) -and (($i+1) -gt $o.SalePeriod)) { [decimal]0 } else { $health*([decimal]1+$o.HealthGrowth[$i]) }
        [decimal]$nextDigital=$digital*([decimal]1+$o.DigitalGrowth[$i])
        [decimal]$nextElim=$elim*([decimal]1+$o.ElimGrowth[$i])
        if ($i -eq 0) {
            [decimal]$periodTTech=$ttech*$auditStubFraction+$nextTTech*$auditP1NextFraction
            [decimal]$periodHealth=$health*$auditStubFraction+$nextHealth*$auditP1NextFraction
            [decimal]$periodDigital=$digital*$auditStubFraction+$nextDigital*$auditP1NextFraction
            [decimal]$periodElim=$elim*$auditStubFraction+$nextElim*$auditP1NextFraction
        } else {
            [decimal]$periodTTech=$nextTTech; [decimal]$periodHealth=$nextHealth
            [decimal]$periodDigital=$nextDigital; [decimal]$periodElim=$nextElim
        }
        $ttech=$nextTTech; $health=$nextHealth; $digital=$nextDigital; $elim=$nextElim
        [decimal]$revenue=$periodTTech+$periodHealth+$periodDigital+$periodElim
        [decimal]$fundingCost=if ($reclassifySecuritization) { $securitizationFunding*$o.InterestRate[$i] } else { [decimal]0 }
        [decimal]$ebitda=$periodTTech*$o.TTechMargin[$i]+$periodHealth*$o.HealthMargin[$i]+$periodDigital*$o.DigitalMargin[$i]+$o.Unallocated[$i]-$fundingCost
        [decimal]$daRatio=if ($holdDAAtYear5 -and $i -ge 5) { $o.DARatio[4] } else { $o.DARatio[$i] }
        [decimal]$da=$revenue*$daRatio
        [decimal]$interest=$debt*$o.InterestRate[$i]
        [decimal]$pretax=$ebitda-$da-$interest
        [decimal]$tax=if ($pretax -gt 0) { $pretax*$auditTax } else { [decimal]0 }
        [decimal]$nci=if (($pretax-$tax) -gt 0) { $revenue*$auditNciRatio } else { [decimal]0 }
        [decimal]$ni=$pretax-$tax-$nci
        [decimal]$capex=$revenue*$o.CapexRatio[$i]
        [decimal]$wc=$revenue*$o.WCRatio[$i]
        [decimal]$normalOther=$revenue*$o.OtherRatio[$i]
        if ($i -eq 0) { $normalOther += $auditRestructuringP1 }
        [decimal]$sale=if (($o.SalePeriod -gt 0) -and (($i+1) -eq $o.SalePeriod)) { $o.SaleProceeds } else { [decimal]0 }
        [decimal]$other=$normalOther-$sale
        [decimal]$organicNetInvestment=$capex-$da+$wc+$normalOther
        [decimal]$netInvestment=$organicNetInvestment-$sale
        [decimal]$netBorrowing=if ($zeroBorrowing) { [decimal]0 } else { $financingShare*$organicNetInvestment-$sale }
        [decimal]$ownerCash=$ni+$da-$capex-$wc-$other+$netBorrowing
        [decimal]$icOpen=$ic
        $debt += $netBorrowing
        $nwc += $wc
        $longLived += ($capex-$da+$other)
        $ic=$auditMinimumCash+$nwc+$longLived
        if ([math]::Abs([double](($icOpen+$netInvestment)-$ic)) -gt 0.000001) { throw "IC roll failed for $($o.ID) P$($i+1)" }
        [decimal]$pv=$ownerCash*(Audit-DF $auditRate ($i+1))
        $pvCash += $pv
        $rows += [pscustomobject]@{Period=$i+1; Revenue=$revenue; EBITDA=$ebitda; DA=$da; Interest=$interest; NI=$ni; Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; DebtClose=$debt; ICClose=$ic; PV=$pv}
    }

    $last=$rows[-1]
    [decimal]$terminalRevenue=$last.Revenue*([decimal]1+$auditG)
    [decimal]$terminalMargin=$last.EBITDA/$last.Revenue
    [decimal]$terminalEBITDA=$terminalRevenue*$terminalMargin
    [decimal]$terminalDARatio=if ($holdDAAtYear5) { $o.DARatio[4] } else { $o.DARatio[9] }
    [decimal]$terminalDA=$terminalRevenue*$terminalDARatio
    [decimal]$terminalEBIT=$terminalEBITDA-$terminalDA
    [decimal]$terminalRate=$o.InterestRate[9]
    [decimal]$terminalInterest=$last.DebtClose*$terminalRate
    [decimal]$terminalPretax=$terminalEBIT-$terminalInterest
    [decimal]$terminalTax=if ($terminalPretax -gt 0) { $terminalPretax*$auditTax } else { [decimal]0 }
    [decimal]$terminalNCI=if (($terminalPretax-$terminalTax) -gt 0) { $terminalRevenue*$auditNciRatio } else { [decimal]0 }
    [decimal]$terminalNI=$terminalPretax-$terminalTax-$terminalNCI
    [decimal]$terminalCapex=$terminalRevenue*$o.CapexRatio[9]
    [decimal]$terminalWC=$terminalRevenue*$o.WCRatio[9]
    [decimal]$terminalOther=$terminalRevenue*$o.OtherRatio[9]
    [decimal]$terminalNetInvestment=$terminalCapex-$terminalDA+$terminalWC+$terminalOther
    [decimal]$terminalFinancingShare=if ($zeroBorrowing) { [decimal]0 } else { $financingShare }
    [decimal]$terminalNetBorrowing=$terminalFinancingShare*$terminalNetInvestment
    [decimal]$terminalOwnerCash=$terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalNetBorrowing
    [decimal]$gordonTV=$terminalOwnerCash/($auditRate-$auditG)

    # Exact continuation of the stated terminal schedule. Revenue, operating
    # ratios and net investment grow at g. Debt, however, equals P10 debt plus
    # cumulative L*net investment, so interest contains both a growing and a
    # level component. Discount those two components separately.
    [decimal]$ownerCashBeforeAfterTaxInterest=$terminalEBIT*([decimal]1-$auditTax)-$terminalNCI-([decimal]1-$terminalFinancingShare)*$terminalNetInvestment
    [decimal]$growingComponent=$ownerCashBeforeAfterTaxInterest-$terminalRate*([decimal]1-$auditTax)*$terminalFinancingShare*$terminalNetInvestment/$auditG
    [decimal]$levelComponent=-$terminalRate*([decimal]1-$auditTax)*($last.DebtClose-$terminalFinancingShare*$terminalNetInvestment/$auditG)
    [decimal]$exactTV=$growingComponent/($auditRate-$auditG)+$levelComponent/$auditRate
    if ([math]::Abs([double](($growingComponent+$levelComponent)-$terminalOwnerCash)) -gt 0.000001) { throw "Terminal decomposition failed for $($o.ID)" }
    [decimal]$selectedTV=if ($useExactTerminal) { $exactTV } else { $gordonTV }
    [decimal]$pvTerminal=$selectedTV*(Audit-DF $auditRate 10)
    [decimal]$equity=$pvCash+$pvTerminal+$auditExcessAssets
    [decimal]$perShare=if ($equity -gt 0) { $equity/$shareCount } else { [decimal]0 }
    return [pscustomobject]@{
        ID=$o.ID; Rows=$rows; PVCash=$pvCash; GordonTV=$gordonTV; ExactTV=$exactTV; PVTerminal=$pvTerminal
        Equity=$equity; PerShare=$perShare; TerminalOwnerCash=$terminalOwnerCash
        GrowingComponent=$growingComponent; LevelComponent=$levelComponent
        P10Debt=$last.DebtClose; TerminalNetInvestment=$terminalNetInvestment; TerminalRate=$terminalRate
        TerminalEBIT=$terminalEBIT; P10IC=$last.ICClose
    }
}

function Audit-Restructuring([decimal]$shareCount, [decimal]$debtStart, [bool]$reclassifySecuritization) {
    # The reported model's zero floor binds by C$6.5bn. Reclassification and
    # the corrected denominator cannot make common equity positive. Recompute
    # the three modeled pre-event flows independently to verify the floor.
    $growthT=@([decimal]-0.03,[decimal]-0.06,[decimal]-0.10)
    $growthH=@([decimal]-0.05,[decimal]-0.08,[decimal]-0.15)
    $growthD=@([decimal]-0.12,[decimal]-0.15,[decimal]-0.20)
    $marginT=@([decimal]0.35,[decimal]0.30,[decimal]0.22)
    $marginH=@([decimal]0.10,[decimal]0.05,[decimal]0.00)
    $marginD=@([decimal]0.00,[decimal]-0.05,[decimal]-0.10)
    $daRatio=@([decimal]0.18,[decimal]0.16,[decimal]0.14)
    $capexRatio=@([decimal]0.10,[decimal]0.08,[decimal]0.06)
    $interestRate=@([decimal]0.07,[decimal]0.09,[decimal]0.12)
    $maturities=@([decimal]3854,[decimal]2422,[decimal]1795)
    [decimal]$ttech=$auditSegmentBase.TTech; [decimal]$health=$auditSegmentBase.Health
    [decimal]$digital=$auditSegmentBase.Digital; [decimal]$elim=$auditSegmentBase.Eliminations
    [decimal]$debt=$debtStart; [decimal]$pv=0
    for ($i=0; $i -lt 3; $i++) {
        $ttech*=([decimal]1+$growthT[$i]); $health*=([decimal]1+$growthH[$i]); $digital*=([decimal]1+$growthD[$i]); $elim*=[decimal]0.97
        [decimal]$revenue=$ttech+$health+$digital+$elim
        [decimal]$fundingCost=if ($reclassifySecuritization) { $securitizationFunding*$interestRate[$i] } else { [decimal]0 }
        [decimal]$ebitda=$ttech*$marginT[$i]+$health*$marginH[$i]+$digital*$marginD[$i]-([decimal]200+[decimal]50*$i)-$fundingCost
        [decimal]$da=$revenue*$daRatio[$i]
        [decimal]$interest=$debt*$interestRate[$i]
        [decimal]$ni=$ebitda-$da-$interest
        [decimal]$capex=$revenue*$capexRatio[$i]
        [decimal]$wc=$revenue*[decimal]0.01
        [decimal]$other=$revenue*[decimal]0.005
        if ($i -eq 0) { $other += $auditRestructuringP1 }
        [decimal]$ownerCash=$ni+$da-$capex-$wc-$other-$maturities[$i]
        $pv += $ownerCash*(Audit-DF $auditRate ($i+1))
        $debt -= $maturities[$i]
    }
    [decimal]$unfloored=$pv+$auditExcessAssets
    return [pscustomobject]@{ID='O5'; Equity=$unfloored; PerShare=if ($unfloored -gt 0) { $unfloored/$shareCount } else { [decimal]0 }}
}

$auditSets=[ordered]@{Reported=@(); Reclass=@(); ReclassExact=@(); Corrected=@(); CorrectedZero=@(); DAHold=@()}
foreach ($o in $outcomes) {
    $auditSets.Reported += Audit-OperatingOutcome $o $reportedGrossDebt $reportedInvestedCapital $reportedL $reportedShares $false $false $false
    $auditSets.Reclass += Audit-OperatingOutcome $o $correctedGrossDebt $correctedInvestedCapital $correctedL $reportedShares $true $false $false
    $auditSets.ReclassExact += Audit-OperatingOutcome $o $correctedGrossDebt $correctedInvestedCapital $correctedL $reportedShares $true $true $false
    $auditSets.Corrected += Audit-OperatingOutcome $o $correctedGrossDebt $correctedInvestedCapital $correctedL $correctedShares $true $true $false
    $auditSets.CorrectedZero += Audit-OperatingOutcome $o $correctedGrossDebt $correctedInvestedCapital $correctedL $correctedShares $true $true $false $true
    $auditSets.DAHold += Audit-OperatingOutcome $o $correctedGrossDebt $correctedInvestedCapital $correctedL $correctedShares $true $true $true
}
$auditSets.Reported += Audit-Restructuring $reportedShares $reportedGrossDebt $false
$auditSets.Reclass += Audit-Restructuring $reportedShares $correctedGrossDebt $true
$auditSets.ReclassExact += Audit-Restructuring $reportedShares $correctedGrossDebt $true
$auditSets.Corrected += Audit-Restructuring $correctedShares $correctedGrossDebt $true
$auditSets.CorrectedZero += [pscustomobject]@{ID='O5'; Equity=[decimal]-1; PerShare=[decimal]0}
$auditSets.DAHold += Audit-Restructuring $correctedShares $correctedGrossDebt $true

$probabilities=[ordered]@{O1=[decimal]0.36; O2=[decimal]0.32; O3=[decimal]0.11; O4=[decimal]0.18; O5=[decimal]0.03}
function WeightedValue($set) {
    [decimal]$v=0
    foreach ($x in $set) { $v += $probabilities[$x.ID]*$x.PerShare }
    return $v
}

Write-Output 'Known decimal check: 2 + 3 = 5'
Write-Output 'TTM RECHECK: FY2025 + 9M2026 - 9M2025'
foreach ($line in $auditTTM.Keys) { '{0}|{1}|{2}|{3}|{4}' -f $line,$auditFY[$line],$auditCY[$line],$auditPY[$line],$auditTTM[$line] }
'TTM owner cash|{0}' -f $auditTTMOwnerCash
'Rate|5.15% + 4.41% = {0:P2}' -f $auditRate
'Probability total|{0}' -f (Audit-Sum $probabilities.Values)
'Capital classification|Reported debt {0}; reported IC {1}; reported L {2:P6}; corrected debt {3}; corrected IC {4}; corrected L {5:P6}' -f $reportedGrossDebt,$reportedInvestedCapital,$reportedL,$correctedGrossDebt,$correctedInvestedCapital,$correctedL
Write-Output 'OUTCOME AUDIT'
Write-Output 'ID|Model|Independent model-formula|After R1 reclassification|After R2 exact terminal|After R3 shares|D&A-year5 sensitivity'
for ($i=0; $i -lt 5; $i++) {
    [decimal]$modelValue=$reportedResults[$i].Base.PerShare
    '{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}' -f $auditSets.Reported[$i].ID,$modelValue,$auditSets.Reported[$i].PerShare,$auditSets.Reclass[$i].PerShare,$auditSets.ReclassExact[$i].PerShare,$auditSets.Corrected[$i].PerShare,$auditSets.DAHold[$i].PerShare
}
'Weighted|{0:N6}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}' -f (WeightedValue ($reportedResults | ForEach-Object { $_.Base })),(WeightedValue $auditSets.Reported),(WeightedValue $auditSets.Reclass),(WeightedValue $auditSets.ReclassExact),(WeightedValue $auditSets.Corrected),(WeightedValue $auditSets.DAHold)
Write-Output 'TERMINAL DECOMPOSITION (corrected capital classification)'
Write-Output 'ID|P10 debt|P11 net investment|Terminal debt rate|P11 owner cash|Growing component|Level component|Gordon TV|Exact TV|PV difference'
for ($i=0; $i -lt 4; $i++) {
    $x=$auditSets.ReclassExact[$i]
    [decimal]$pvDiff=($x.ExactTV-$x.GordonTV)*(Audit-DF $auditRate 10)
    '{0}|{1:N3}|{2:N3}|{3:P3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}' -f $x.ID,$x.P10Debt,$x.TerminalNetInvestment,$x.TerminalRate,$x.TerminalOwnerCash,$x.GrowingComponent,$x.LevelComponent,$x.GordonTV,$x.ExactTV,$pvDiff
}
Write-Output 'SEQUENTIAL SIGNED EFFECTS'
Write-Output 'ID|R1 securitization|R2 exact terminal|R3 shares|Combined|R5 D&A sensitivity (not applied)'
for ($i=0; $i -lt 5; $i++) {
    [decimal]$r1=$auditSets.Reclass[$i].PerShare-$auditSets.Reported[$i].PerShare
    [decimal]$r2=$auditSets.ReclassExact[$i].PerShare-$auditSets.Reclass[$i].PerShare
    [decimal]$r3=$auditSets.Corrected[$i].PerShare-$auditSets.ReclassExact[$i].PerShare
    [decimal]$combined=$auditSets.Corrected[$i].PerShare-$auditSets.Reported[$i].PerShare
    [decimal]$r5=$auditSets.DAHold[$i].PerShare-$auditSets.Corrected[$i].PerShare
    '{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}' -f $auditSets.Reported[$i].ID,$r1,$r2,$r3,$combined,$r5
}
'Weighted|{0:N6}|{1:N6}|{2:N6}|{3:N6}|{4:N6}' -f ((WeightedValue $auditSets.Reclass)-(WeightedValue $auditSets.Reported)),((WeightedValue $auditSets.ReclassExact)-(WeightedValue $auditSets.Reclass)),((WeightedValue $auditSets.Corrected)-(WeightedValue $auditSets.ReclassExact)),((WeightedValue $auditSets.Corrected)-(WeightedValue $auditSets.Reported)),((WeightedValue $auditSets.DAHold)-(WeightedValue $auditSets.Corrected))
