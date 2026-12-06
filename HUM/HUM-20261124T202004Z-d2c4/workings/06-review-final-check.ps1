# Humana review-stage independent final-model audit.
# USD millions except per-share values. Inputs expected from the final tables
# are at the top; operating drivers are loaded from the refute-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ExpectedOutcomes = @(
    @{ ID='O1'; Name='Integrated Compounding'; Probability=[decimal]'0.25'; FairValue=[decimal]'683.60' },
    @{ ID='O2'; Name='Insurance Repair'; Probability=[decimal]'0.40'; FairValue=[decimal]'429.04' },
    @{ ID='O3'; Name='Structural Squeeze'; Probability=[decimal]'0.30'; FairValue=[decimal]'14.69' },
    @{ ID='O4'; Name='Capital Restructuring'; Probability=[decimal]'0.05'; FairValue=[decimal]'0.00' }
)
$ExpectedSensitivities = @{
    O1=@{ Minus100=[decimal]'828.23'; Plus100=[decimal]'581.09'; NoBorrowing=[decimal]'618.68'; Frozen=[decimal]'831.88' }
    O2=@{ Minus100=[decimal]'513.06'; Plus100=[decimal]'369.18'; NoBorrowing=[decimal]'378.81'; Frozen=[decimal]'520.98' }
    O3=@{ Minus100=[decimal]'23.04'; Plus100=[decimal]'8.27'; NoBorrowing=[decimal]'0.00'; Frozen=[decimal]'0.00' }
}
$ExpectedFindingEffects = @{
    R1=[decimal]'-4.52'; R2=[decimal]'-6.53'; R3=[decimal]'-2.08'; R4=[decimal]'-0.06'
}

# Load the recorded raw drivers and prior-stage results, suppressing its report.
. $PSScriptRoot\04-refute-recompute.ps1 | Out-Null

# Required decimal and repeated-multiplication checks.
[decimal]$Known = [decimal]'0.10' + [decimal]'0.20'
[decimal]$Repeated = 1.0
for ($i = 1; $i -le 2; $i++) { $Repeated *= [decimal]'1.10' }
if ($Known -ne [decimal]'0.30' -or $Repeated -ne [decimal]'1.2100') { throw 'Decimal arithmetic check failed.' }

function Round2([decimal]$Value) { return [decimal]::Round($Value, 2, [System.MidpointRounding]::ToEven) }
function F1([decimal]$Value) { return $Value.ToString('#,##0.0') }
function F2([decimal]$Value) { return $Value.ToString('#,##0.00') }

# Independently reconstruct one outcome rather than calling Build-Valuation.
function Review-Outcome($Scenario, [decimal]$Rate, [bool]$AllowBorrowing, [bool]$FreezePreFadeRatios) {
    [decimal]$OpeningDebtReview = $ReportedDebt - $TenderCarryingReduction
    [decimal]$PriorWC = $OpeningCurrentOperatingCapitalBeforeTender - $TenderCash
    [decimal]$PriorLongTermAssets = $OpeningNetLongTermOperatingAssetsBeforeExcess - $ExcessAssets + $PostQ3JVLiabilityReduction
    [decimal]$PriorDebtReview = $OpeningDebtReview
    [decimal]$NOL = 0.0
    [decimal]$DiscountDenominator = 1.0
    [decimal]$PVExplicitReview = 0.0
    [decimal]$FrozenMargin = 0.0
    [decimal]$Period5ReinvestmentShare = 0.0

    [decimal]$InsuranceRevenueReview = (($FY2026InsuranceRevenue - $NineMonth2026InsuranceRevenue) * $DaysRemaining2026 / $DaysInQ4) + ($Scenario.FY2027Insurance * $DaysFrom2027 / $DaysInYear)
    [decimal]$CenterWellRevenueReview = (($FY2026CenterWellRevenue - $NineMonth2026CenterWellRevenue) * $DaysRemaining2026 / $DaysInQ4) + ($Scenario.FY2027CenterWell * $DaysFrom2027 / $DaysInYear)
    [decimal]$EliminationRevenueReview = (($FY2026EliminationRevenue - $NineMonth2026EliminationRevenue) * $DaysRemaining2026 / $DaysInQ4) + ($Scenario.FY2027Elim * $DaysFrom2027 / $DaysInYear)
    $AuditRows = @()

    for ($p = 1; $p -le 10; $p++) {
        [int]$Index = $p - 1
        if ($p -gt 1) {
            $InsuranceRevenueReview *= 1.0 + $Scenario.InsuranceGrowth[$Index]
            $CenterWellRevenueReview *= 1.0 + $Scenario.CenterWellGrowth[$Index]
            $EliminationRevenueReview = -1.0 * $CenterWellRevenueReview * $Scenario.ElimRatio[$Index]
        }
        [decimal]$RevenueReview = $InsuranceRevenueReview + $CenterWellRevenueReview + $EliminationRevenueReview

        if ($p -eq 1) {
            [decimal]$InsuranceOIReview = (($FY2026InsuranceOIGuidance - $NineMonth2026InsuranceOI) * $DaysRemaining2026 / $DaysInQ4) + (($Scenario.FY2027Insurance * $Scenario.InsuranceMargin[0]) * $DaysFrom2027 / $DaysInYear)
            [decimal]$CenterWellOIReview = (($FY2026CenterWellOIGuidanceMidpoint - $NineMonth2026CenterWellOI) * $DaysRemaining2026 / $DaysInQ4) + (($Scenario.FY2027CenterWell * $Scenario.CenterWellMargin[0]) * $DaysFrom2027 / $DaysInYear)
            [decimal]$FY2027TotalRevenue = $Scenario.FY2027Insurance + $Scenario.FY2027CenterWell + $Scenario.FY2027Elim
            [decimal]$CorporateOIReview = ($LatestQuarterEliminationCorporateOI * $DaysRemaining2026 / $DaysInQ4) - (($FY2027TotalRevenue * $Scenario.CorporateCostRatio[0]) * $DaysFrom2027 / $DaysInYear)
        }
        else {
            $InsuranceOIReview = $InsuranceRevenueReview * $Scenario.InsuranceMargin[$Index]
            $CenterWellOIReview = $CenterWellRevenueReview * $Scenario.CenterWellMargin[$Index]
            $CorporateOIReview = -1.0 * $RevenueReview * $Scenario.CorporateCostRatio[$Index]
        }
        [decimal]$OperatingIncomeReview = $InsuranceOIReview + $CenterWellOIReview + $CorporateOIReview
        if ($p -eq 5) { $FrozenMargin = $OperatingIncomeReview / $RevenueReview }
        if ($FreezePreFadeRatios -and $p -ge 6) { $OperatingIncomeReview = $RevenueReview * $FrozenMargin }

        [int]$RatioIndex = $Index
        if ($FreezePreFadeRatios -and $p -ge 6) { $RatioIndex = 4 }
        [decimal]$TaxRateReview = $Scenario.TaxRate[$Index]
        [decimal]$InterestReview = $PriorDebtReview * $Scenario.DebtRate
        [decimal]$PretaxReview = $OperatingIncomeReview - $InterestReview
        [decimal]$TaxReview = 0.0
        if ($PretaxReview -lt 0.0) {
            $NOL += -1.0 * $PretaxReview
        }
        else {
            [decimal]$TaxBase = $PretaxReview
            if ($NOL -gt 0.0) {
                [decimal]$NOLUsedReview = $TaxBase
                if ($NOLUsedReview -gt $NOL) { $NOLUsedReview = $NOL }
                $TaxBase -= $NOLUsedReview
                $NOL -= $NOLUsedReview
            }
            $TaxReview = $TaxBase * $TaxRateReview
        }
        [decimal]$NetIncomeReview = $PretaxReview - $TaxReview
        [decimal]$DAReview = $RevenueReview * $Scenario.DARatio[$RatioIndex]
        [decimal]$CapexReview = $RevenueReview * $Scenario.CapexRatio[$RatioIndex]
        [decimal]$TargetWC = $RevenueReview * $Scenario.WorkingCapitalRatio[$RatioIndex]
        [decimal]$WCInvestmentReview = $TargetWC - $PriorWC
        [decimal]$OtherReinvestmentReview = $RevenueReview * $Scenario.OtherReinvestmentRatio[$Index]
        [decimal]$NetInvestmentReview = $CapexReview - $DAReview + $WCInvestmentReview + $OtherReinvestmentReview
        [decimal]$NOPATReview = $OperatingIncomeReview * (1.0 - $TaxRateReview)

        if ($p -eq 5 -and $Scenario.CorrectFade) { $Period5ReinvestmentShare = $NetInvestmentReview / $NOPATReview }
        if ($p -ge 6 -and $Scenario.CorrectFade) {
            [decimal]$TargetShare = $TerminalGrowth / $Scenario.ReturnOnNewCapital
            [decimal]$Progress = [decimal]($p - 5) / 6.0
            [decimal]$FadeShare = $Period5ReinvestmentShare + (($TargetShare - $Period5ReinvestmentShare) * $Progress)
            $NetInvestmentReview = $NOPATReview * $FadeShare
            $OtherReinvestmentReview = $NetInvestmentReview - $CapexReview + $DAReview - $WCInvestmentReview
        }

        [decimal]$BorrowingReview = 0.0
        if ($AllowBorrowing) { $BorrowingReview = $DebtShare * $NetInvestmentReview }
        [decimal]$ClosingDebtReview = $PriorDebtReview + $BorrowingReview
        [decimal]$OwnerCashFlowReview = $NetIncomeReview - $NetInvestmentReview + $BorrowingReview
        [decimal]$ClosingLongTermAssets = $PriorLongTermAssets + $CapexReview - $DAReview + $OtherReinvestmentReview
        [decimal]$InvestedCapitalReview = $TargetWC + $ClosingLongTermAssets
        [decimal]$CommonCapitalReview = $InvestedCapitalReview - $ClosingDebtReview
        if ($InvestedCapitalReview - ($ClosingDebtReview + $CommonCapitalReview) -ne 0.0) { throw "Balance failed for $($Scenario.ID) P$p" }

        $DiscountDenominator *= 1.0 + $Rate
        [decimal]$DiscountFactorReview = 1.0 / $DiscountDenominator
        $PVExplicitReview += $OwnerCashFlowReview * $DiscountFactorReview

        $AuditRows += [pscustomobject]@{
            Period=$p; Revenue=$RevenueReview; OperatingIncome=$OperatingIncomeReview; NetIncome=$NetIncomeReview;
            OwnerCashFlow=$OwnerCashFlowReview; Debt=$ClosingDebtReview; NOL=$NOL; TaxRate=$TaxRateReview;
            DiscountFactor=$DiscountFactorReview; NetInvestment=$NetInvestmentReview
        }
        $PriorWC = $TargetWC
        $PriorLongTermAssets = $ClosingLongTermAssets
        $PriorDebtReview = $ClosingDebtReview
    }

    $P10 = $AuditRows[-1]
    [decimal]$P11Revenue = $P10.Revenue * (1.0 + $TerminalGrowth)
    [decimal]$P11OperatingMargin = $P10.OperatingIncome / $P10.Revenue
    [decimal]$P11OperatingIncome = $P11Revenue * $P11OperatingMargin
    [decimal]$P11Pretax = $P11OperatingIncome - ($P10.Debt * $Scenario.DebtRate)
    [decimal]$P11NOPAT = $P11OperatingIncome * (1.0 - $P10.TaxRate)
    [decimal]$TerminalReturn = $Scenario.ReturnOnNewCapital
    if (-not $Scenario.HasTerminalMoat) { $TerminalReturn = $Rate }
    [decimal]$P11NetInvestment = ($TerminalGrowth / $TerminalReturn) * $P11NOPAT
    [decimal]$P11Borrowing = 0.0
    if ($AllowBorrowing) { $P11Borrowing = $DebtShare * $P11NetInvestment }

    # Normalize any remaining NOL out of perpetuity and value the finite shield separately.
    [decimal]$P11NormalNetIncome = $P11Pretax - ($P11Pretax * $P10.TaxRate)
    [decimal]$P11OwnerCashFlow = $P11NormalNetIncome - $P11NetInvestment + $P11Borrowing
    [decimal]$NOLShieldReview = 0.0
    if ($P10.NOL -gt 0.0) {
        [decimal]$RemainingNOLReview = $P10.NOL
        [decimal]$FuturePretaxReview = $P11Pretax
        [decimal]$ShieldDF = $P10.DiscountFactor
        [int]$ShieldYear = 11
        while ($RemainingNOLReview -gt 0.0 -and $ShieldYear -le 100) {
            $ShieldDF /= 1.0 + $Rate
            [decimal]$Use = $FuturePretaxReview
            if ($Use -gt $RemainingNOLReview) { $Use = $RemainingNOLReview }
            if ($Use -lt 0.0) { $Use = 0.0 }
            $NOLShieldReview += $Use * $P10.TaxRate * $ShieldDF
            $RemainingNOLReview -= $Use
            $FuturePretaxReview *= 1.0 + $TerminalGrowth
            $ShieldYear++
        }
    }
    [decimal]$TerminalValueReview = $P11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PVTerminalReview = $TerminalValueReview * $P10.DiscountFactor
    [decimal]$UnflooredReview = $PVExplicitReview + $PVTerminalReview + $NOLShieldReview + $ExcessAssets
    [decimal]$PerShareReview = $UnflooredReview / $DilutedShares
    if ($PerShareReview -lt 0.0) { $PerShareReview = 0.0 }

    return [pscustomobject]@{
        PerShare=$PerShareReview; PVExplicit=$PVExplicitReview; PVTerminal=$PVTerminalReview; NOLShield=$NOLShieldReview;
        TerminalValue=$TerminalValueReview; P11OwnerCashFlow=$P11OwnerCashFlow; P11NetInvestment=$P11NetInvestment;
        P10Margin=$P11OperatingMargin; Rows=$AuditRows
    }
}

# Baseline touched by R1.
$BaselineReview = [pscustomobject]@{
    Revenue=$FY2025Revenue+$NineMonth2026Revenue-$NineMonth2025Revenue
    OperatingIncome=$FY2025OperatingIncome+$NineMonth2026OperatingIncome-$NineMonth2025OperatingIncome
    NetIncome=$FY2025NetIncome+$NineMonth2026NetIncome-$NineMonth2025NetIncome
    DA=$FY2025DA+$NineMonth2026DA-$NineMonth2025DA
    Capex=$FY2025Capex+$NineMonth2026Capex-$NineMonth2025Capex
    SBC=$FY2025SBC+$NineMonth2026SBC-$NineMonth2025SBC
    WorkingCapitalInvestment=$FY2025WorkingCapitalInvestment+$NineMonth2026WorkingCapitalInvestment-$NineMonth2025WorkingCapitalInvestment
    Acquisitions=$FY2025Acquisitions+$NineMonth2026Acquisitions-$NineMonth2025Acquisitions
}

$ReviewResults = @{}
$ReviewSensitivities = @{}
foreach ($Scenario in $Scenarios) {
    $ReviewResults[$Scenario.ID] = Review-Outcome $Scenario $DiscountRate $true $false
    $ReviewSensitivities[$Scenario.ID] = [pscustomobject]@{
        Minus100=(Review-Outcome $Scenario ($DiscountRate-[decimal]'0.0100') $true $false)
        Plus100=(Review-Outcome $Scenario ($DiscountRate+[decimal]'0.0100') $true $false)
        NoBorrowing=(Review-Outcome $Scenario $DiscountRate $false $false)
        Frozen=(Review-Outcome $Scenario $DiscountRate $true $true)
    }
}

# Table checks, including the value calculated from values as printed.
[decimal]$ProbabilityTotal = 0.0
[decimal]$PrintedWeighted = 0.0
foreach ($Expected in $ExpectedOutcomes) {
    $ProbabilityTotal += $Expected.Probability
    $PrintedWeighted += $Expected.Probability * $Expected.FairValue
    if ($Expected.Probability * 100.0 -ne [decimal]::Truncate($Expected.Probability * 100.0)) { throw "Probability step failed for $($Expected.ID)" }
    if ($Expected.ID -ne 'O4') {
        if ((Round2 $ReviewResults[$Expected.ID].PerShare) -ne $Expected.FairValue) { throw "Independent value mismatch for $($Expected.ID)" }
    }
    elseif ($Expected.FairValue -ne 0.0) { throw 'O4 table value mismatch.' }
}
[decimal]$ProbabilityDifference = $ProbabilityTotal - 1.0
if ($ProbabilityDifference -lt 0.0) { $ProbabilityDifference *= -1.0 }
if ($ProbabilityDifference -gt [decimal]'0.000000001') { throw 'Probability sum failed.' }
if ((Round2 $PrintedWeighted) -ne [decimal]'346.92') { throw 'Printed weighted value failed.' }

# Finding-effect checks from the recorded before/after modes, using unrounded values.
[decimal]$R1Effect = (Get-Weighted 'R1') - (Get-Weighted 'Original')
[decimal]$R2Effect = (Get-Weighted 'R1R2') - (Get-Weighted 'R1')
[decimal]$R3Effect = 0.0
foreach ($Scenario in $Scenarios) { $R3Effect += ($Results.R1R2R4[$Scenario.ID].PerShare - $Results.R1R2[$Scenario.ID].PerShare) * $Scenario.Probability }
[decimal]$R4Effect = (Get-Weighted 'Final') - (Get-Weighted 'R1R2R4')
$EffectChecks = @{ R1=$R1Effect; R2=$R2Effect; R3=$R3Effect; R4=$R4Effect }
foreach ($Finding in $ExpectedFindingEffects.Keys) {
    if ((Round2 $EffectChecks[$Finding]) -ne $ExpectedFindingEffects[$Finding]) { throw "Finding effect failed for $Finding" }
}

# Sensitivity checks.
foreach ($ID in @('O1','O2','O3')) {
    $S = $ReviewSensitivities[$ID]
    $E = $ExpectedSensitivities[$ID]
    if ((Round2 $S.Minus100.PerShare) -ne $E.Minus100 -or
        (Round2 $S.Plus100.PerShare) -ne $E.Plus100 -or
        (Round2 $S.NoBorrowing.PerShare) -ne $E.NoBorrowing -or
        (Round2 $S.Frozen.PerShare) -ne $E.Frozen) { throw "Sensitivity failed for $ID" }
}

# Final JSON parse and exact schema/value check.
$Json = '[{"name":"Integrated Compounding","probability":0.25,"fair_value":683.60},{"name":"Insurance Repair","probability":0.40,"fair_value":429.04},{"name":"Structural Squeeze","probability":0.30,"fair_value":14.69},{"name":"Capital Restructuring","probability":0.05,"fair_value":0.00}]'
$Parsed = $Json | ConvertFrom-Json
if ($Parsed.Count -ne 4) { throw 'JSON outcome count failed.' }
for ($i = 0; $i -lt $Parsed.Count; $i++) {
    $Properties = @($Parsed[$i].PSObject.Properties.Name)
    if ($Properties.Count -ne 3 -or $Properties[0] -ne 'name' -or $Properties[1] -ne 'probability' -or $Properties[2] -ne 'fair_value') { throw "JSON schema failed at $i" }
    if ($Parsed[$i].name -ne $ExpectedOutcomes[$i].Name -or [decimal]$Parsed[$i].probability -ne $ExpectedOutcomes[$i].Probability -or [decimal]$Parsed[$i].fair_value -ne $ExpectedOutcomes[$i].FairValue) { throw "JSON value failed at $i" }
}

Write-Output ('CHECK decimal=' + $Known.ToString('0.00') + '; repeated=' + $Repeated.ToString('0.0000') + '; probabilities=' + $ProbabilityTotal.ToString('0.00') + '; printed weighted=' + (F2 $PrintedWeighted))
Write-Output ('BASELINE revenue=' + (F1 $BaselineReview.Revenue) + '; OI=' + (F1 $BaselineReview.OperatingIncome) + '; NI=' + (F1 $BaselineReview.NetIncome) + '; D&A=' + (F1 $BaselineReview.DA) + '; capex=' + (F1 $BaselineReview.Capex) + '; WC=' + (F1 $BaselineReview.WorkingCapitalInvestment) + '; SBC=' + (F1 $BaselineReview.SBC) + '; acquisitions=' + (F1 $BaselineReview.Acquisitions))
foreach ($Scenario in $Scenarios) {
    $R = $ReviewResults[$Scenario.ID]
    $Prior = $Results.Final[$Scenario.ID]
    Write-Output ($Scenario.ID + ' prior=' + (F2 $Prior.PerShare) + '; review=' + (F2 $R.PerShare) + '; explicit PV=' + (F1 $R.PVExplicit) + '; PVTV=' + (F1 $R.PVTerminal) + '; NOL PV=' + (F1 $R.NOLShield) + '; TV=' + (F1 $R.TerminalValue) + '; P11 OCF=' + (F1 $R.P11OwnerCashFlow))
}
Write-Output ('FINDING EFFECTS R1=' + (F2 $R1Effect) + '; R2=' + (F2 $R2Effect) + '; R3=' + (F2 $R3Effect) + '; R4=' + (F2 $R4Effect))
foreach ($ID in @('O1','O2','O3')) {
    $S = $ReviewSensitivities[$ID]
    Write-Output ($ID + ' sensitivities=' + (F2 $S.Minus100.PerShare) + '/' + (F2 $S.Plus100.PerShare) + '/' + (F2 $S.NoBorrowing.PerShare) + '/' + (F2 $S.Frozen.PerShare))
}
Write-Output ('JSON=' + $Json)
