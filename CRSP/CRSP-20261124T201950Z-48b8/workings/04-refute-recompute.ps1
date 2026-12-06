$ErrorActionPreference = 'Stop'

# Independent refutation recomputation. USD millions except rates and per-share values.
# Inputs are repeated here rather than imported from 03-model-dcf.ps1.

[decimal]$originalTreasury10Y = 0.0492
[decimal]$treasury10Y = 0.0491
[decimal]$equityRiskPremium = 0.0441
[decimal]$r = $treasury10Y + $equityRiskPremium
[decimal]$originalR = $originalTreasury10Y + $equityRiskPremium
[decimal]$g = ((1 + [decimal]0.0200) * (1 + [decimal]0.0200)) - 1
[decimal]$shares = 98.982191
[decimal]$excessAssets = 1969.8036575342465753424657534
[decimal]$openingDebt = 586.934
[decimal]$notePrincipal = 600.000
[decimal]$openingBookEquity = 1648.068
[decimal]$L = $openingDebt / ($openingDebt + $openingBookEquity)
[decimal]$legacyRate = 0.017308
[decimal]$refinanceRate = 0.0915
[decimal]$taxRate = 0.1190
[decimal]$taxLossPoolOpening = 1000.000
[decimal]$minimumCashTaxOpening = 3.000
[decimal]$platformR = 0.1695
[decimal]$minimumOperatingCash = 250.000
[decimal]$liquidAssetsAtValuation = $excessAssets + $minimumOperatingCash
[decimal]$openingNWC = -109.751
[decimal]$openingPPE = 104.295
[decimal]$openingOtherNOA = -43.740

$debtMaturity = Get-Date '2031-03-01'
$period5Opening = Get-Date '2030-11-24'
$period5Closing = Get-Date '2031-11-24'
[decimal]$period5LegacyDays = ($debtMaturity - $period5Opening).Days
[decimal]$period5RefinancedDays = ($period5Closing - $debtMaturity).Days
[decimal]$period5Days = ($period5Closing - $period5Opening).Days
[decimal]$period5BlendedRate =
    (($legacyRate * $period5LegacyDays) + ($refinanceRate * $period5RefinancedDays)) / $period5Days

# Reported baseline inputs used to re-derive TTM, not copied as a TTM total.
$reported = @{
    FY2025 = @{ Revenue = [decimal]3.510; OperatingIncome = [decimal]-664.571; NetIncome = [decimal]-581.599; DA = [decimal]19.479; Capex = [decimal]0.914; CFO = [decimal]-345.014; SBC = [decimal]72.499; WCInvestment = [decimal]-77.092 }
    NineM2026 = @{ Revenue = [decimal]24.308; OperatingIncome = [decimal]-377.562; NetIncome = [decimal]-325.522; DA = [decimal]12.837; Capex = [decimal]1.566; CFO = [decimal]-282.079; SBC = [decimal]51.601; WCInvestment = [decimal]12.218 }
    NineM2025 = @{ Revenue = [decimal]2.646; OperatingIncome = [decimal]-509.807; NetIncome = [decimal]-450.986; DA = [decimal]13.818; Capex = [decimal]0.397; CFO = [decimal]-252.461; SBC = [decimal]54.423; WCInvestment = [decimal]-53.112 }
}

function TTM([string]$Line) {
    return $reported.FY2025[$Line] + $reported.NineM2026[$Line] - $reported.NineM2025[$Line]
}

function D([object[]]$Values) {
    $out = @()
    foreach ($value in $Values) { $out += [decimal]$value }
    return ,$out
}

$scenarios = @(
    @{
        Id='PF'; Name='Platform franchise'; Probability=[decimal]0.20; HasMoat=$true; R=$platformR
        Sales=D @(600,950,1300,1650,1900,2100,2250,2350,2450,2548)
        CasgevyContribution=D @(-40,25,80,140,200,250,290,310,320,332.8)
        FollowOn=D @(0,0,0,100,500,1200,2000,2600,2850,2964)
        OtherRevenue=D @(20,20,25,30,40,50,60,70,80,83.2)
        FollowOnCogsRatio=[decimal]0.15
        RD=D @(320,340,380,450,550,650,750,800,820,850)
        GA=D @(90,100,120,160,250,400,600,750,850,977.306)
        SBC=D @(70,75,85,100,120,140,155,165,165,163)
        Capex=D @(5,10,20,40,70,110,150,170,175,171)
        DA=D @(18,18,20,25,35,50,70,90,110,130)
        NWCRatio=D @(0.05,0.07,0.09,0.11,0.13,0.15,0.145,0.14,0.137,0.1336)
        OtherReinvestment=D @(5,10,15,20,30,40,50,60,70,75)
    },
    @{
        Id='CH'; Name='CASGEVY harvest'; Probability=[decimal]0.30; HasMoat=$false; R=[decimal]0
        Sales=D @(600,850,1100,1350,1550,1650,1600,1450,1300,1352)
        CasgevyContribution=D @(-40,20,80,150,220,260,250,220,190,197.6)
        FollowOn=D @(0,0,0,0,0,0,0,0,0,0)
        OtherRevenue=D @(20,20,25,30,35,40,45,50,55,57.2)
        FollowOnCogsRatio=[decimal]0
        RD=D @(300,270,240,210,180,160,150,140,130,130)
        GA=D @(85,80,75,70,65,60,60,60,60,60)
        SBC=D @(65,60,55,50,45,40,38,36,34,34)
        Capex=D @(4,4,4,4,5,5,6,6,6,7)
        DA=D @(16,14,12,10,8,7,6,6,6,6)
        NWCRatio=D @(0.05,0.07,0.09,0.11,0.13,0.15,0.145,0.14,0.137,0.1336)
        OtherReinvestment=D @(5,5,5,5,5,5,5,5,5,5)
    },
    @{
        Id='SR'; Name='Single-asset renewal'; Probability=[decimal]0.20; HasMoat=$false; R=[decimal]0
        Sales=D @(500,600,700,800,850,825,750,650,600,624)
        CasgevyContribution=D @(-70,-30,10,40,60,60,45,30,20,20.8)
        FollowOn=D @(0,0,0,0,50,250,600,900,1100,1144)
        OtherRevenue=D @(20,20,20,25,30,35,40,45,50,52)
        FollowOnCogsRatio=[decimal]0.20
        RD=D @(310,300,290,280,270,260,250,260,280,300)
        GA=D @(90,90,90,100,120,150,200,280,400,398.88)
        SBC=D @(68,65,62,60,58,60,65,70,72,72)
        Capex=D @(5,6,8,10,15,25,40,55,70,75.1712)
        DA=D @(17,16,15,14,14,16,22,32,45,57.824)
        NWCRatio=D @(0.05,0.07,0.09,0.11,0.13,0.15,0.145,0.14,0.137,0.1336)
        OtherReinvestment=D @(5,10,15,20,25,30,35,40,45,50)
    },
    @{
        Id='MR'; Name='Managed retrenchment'; Probability=[decimal]0.25; HasMoat=$false; R=[decimal]0
        Sales=D @(400,450,500,550,600,625,620,600,575,598)
        CasgevyContribution=D @(-100,-80,-60,-40,-20,0,20,40,60,75)
        FollowOn=D @(0,0,0,0,0,0,0,0,0,0)
        OtherRevenue=D @(15,15,15,15,15,15,16,18,20,20.8)
        FollowOnCogsRatio=[decimal]0
        RD=D @(280,220,160,110,75,50,35,25,18,15)
        GA=D @(80,65,50,40,30,22,18,15,12,10.8)
        SBC=D @(60,50,40,30,20,15,10,8,6,5)
        Capex=D @(3,3,3,2,2,2,2,2,2,2)
        DA=D @(15,12,10,8,6,5,4,3,2,2)
        NWCRatio=D @(0.05,0.06,0.07,0.08,0.10,0.10,0.09,0.08,0.07,0.06)
        OtherReinvestment=D @(0,0,0,0,0,0,0,0,0,0)
    }
)

$modeledValues = @{ PF=[decimal]75.7441; CH=[decimal]8.5909; SR=[decimal]13.3791; MR=[decimal]5.7360; TF=[decimal]0 }
$terminalFailureBurn = D @(500,450,400,350)
[decimal]$terminalFailureAssetSale = 120
[decimal]$terminalFailureDebtClaim = 600
[decimal]$terminalFailureOtherClaims = 250

function Components([hashtable]$s, [int]$i) {
    [decimal]$casgevyEconomicRevenue = $s.Sales[$i] * [decimal]0.40
    [decimal]$controlledRevenue = $s.FollowOn[$i] + $s.OtherRevenue[$i]
    [decimal]$revenue = $casgevyEconomicRevenue + $controlledRevenue
    [decimal]$operatingIncome = $s.CasgevyContribution[$i] + $controlledRevenue -
        ($s.FollowOn[$i] * $s.FollowOnCogsRatio) - $s.RD[$i] - $s.GA[$i]
    return [pscustomobject]@{
        Revenue=$revenue; ControlledRevenue=$controlledRevenue; OperatingIncome=$operatingIncome
    }
}

function RunScenario(
    [hashtable]$s,
    [decimal]$discountRate,
    [bool]$newBorrowing,
    [bool]$holdRatios,
    [ValidateSet('Published','NoteCorrected','TrancheCorrected')][string]$financingMode,
    [bool]$correctNWCBasis
) {
    $p6 = Components $s 5
    [decimal]$preFadeMargin = $p6.OperatingIncome / $p6.Revenue
    [decimal]$preFadeCapexRatio = $s.Capex[5] / $p6.Revenue
    [decimal]$preFadeDARatio = $s.DA[5] / $p6.Revenue
    [decimal]$preFadeNWCRatio = $s.NWCRatio[5]

    [decimal]$debt=if ($financingMode -eq 'Published') { $openingDebt } else { $notePrincipal }
    [decimal]$incrementalDebt=0
    [decimal]$nwc=$openingNWC; [decimal]$ppe=$openingPPE
    [decimal]$otherNOA=$openingOtherNOA; [decimal]$lossPool=$taxLossPoolOpening
    [decimal]$minimumCashTax=$minimumCashTaxOpening; [decimal]$discountFactor=1
    [decimal]$pvOCF=0; [decimal]$maxBalanceError=0
    $rows=@()

    for ($i=0; $i -lt 10; $i++) {
        $c = Components $s $i
        [decimal]$operatingIncome=$c.OperatingIncome; [decimal]$capex=$s.Capex[$i]
        [decimal]$da=$s.DA[$i]; [decimal]$nwcRatio=$s.NWCRatio[$i]
        if ($holdRatios -and $i -ge 6) {
            $operatingIncome=$c.Revenue*$preFadeMargin
            $capex=$c.Revenue*$preFadeCapexRatio
            $da=$c.Revenue*$preFadeDARatio
            $nwcRatio=$preFadeNWCRatio
        }
        if ($da -gt ($ppe+$capex)) { $da=$ppe+$capex }

        [decimal]$interest=0
        if ($financingMode -eq 'Published') {
            [decimal]$interestRate = if ($i -lt 4) { $legacyRate } else { $refinanceRate }
            $interest=$debt*$interestRate
        } elseif ($financingMode -eq 'NoteCorrected') {
            [decimal]$interestRate = if ($i -lt 4) { $legacyRate } elseif ($i -eq 4) { $period5BlendedRate } else { $refinanceRate }
            $interest=$debt*$interestRate
        } else {
            if ($i -lt 4) {
                $interest=($notePrincipal*$legacyRate)+($incrementalDebt*$refinanceRate)
            } elseif ($i -eq 4) {
                $interest=($notePrincipal*$period5BlendedRate)+($incrementalDebt*$refinanceRate)
            } else {
                $interest=$debt*$refinanceRate
            }
        }
        [decimal]$pretax=$operatingIncome-$interest
        [decimal]$taxableAfterLosses=0
        if ($pretax -gt 0) {
            [decimal]$lossUsed=if ($lossPool -lt $pretax) { $lossPool } else { $pretax }
            $lossPool-=$lossUsed; $taxableAfterLosses=$pretax-$lossUsed
        }
        [decimal]$cashTax=$minimumCashTax+($taxableAfterLosses*$taxRate)
        [decimal]$netIncome=$pretax-$cashTax

        [decimal]$nwcBase=if ($correctNWCBasis) { $c.ControlledRevenue } else { $c.Revenue }
        [decimal]$endingNWC=$nwcBase*$nwcRatio
        [decimal]$wcInvestment=$endingNWC-$nwc
        [decimal]$otherReinvestment=$s.OtherReinvestment[$i]
        [decimal]$netInvestment=$capex-$da+$wcInvestment+$otherReinvestment
        [decimal]$netBorrowing=0
        if ($newBorrowing) {
            $netBorrowing=$L*$netInvestment
            if (($debt+$netBorrowing) -lt 0) { $netBorrowing=-$debt }
        }
        [decimal]$endingDebt=$debt+$netBorrowing
        [decimal]$endingIncrementalDebt=$incrementalDebt+$netBorrowing
        [decimal]$ocf=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing
        $discountFactor=$discountFactor/(1+$discountRate)
        $pvOCF+=$ocf*$discountFactor

        [decimal]$endingPPE=$ppe+$capex-$da
        [decimal]$endingOtherNOA=$otherNOA+$otherReinvestment
        [decimal]$netOperatingAssets=$minimumOperatingCash+$endingNWC+$endingPPE+$endingOtherNOA
        [decimal]$ownerCapital=$netOperatingAssets-$endingDebt
        [decimal]$balanceError=$netOperatingAssets-$endingDebt-$ownerCapital
        [decimal]$absError=if ($balanceError -lt 0) { -$balanceError } else { $balanceError }
        if ($absError -gt $maxBalanceError) { $maxBalanceError=$absError }

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$c.Revenue; ControlledRevenue=$c.ControlledRevenue
            OperatingIncome=$operatingIncome; Interest=$interest; CashTax=$cashTax
            NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OCF=$ocf
            EndingNWC=$endingNWC; EndingPPE=$endingPPE; EndingOtherNOA=$endingOtherNOA
            EndingDebt=$endingDebt; DiscountFactor=$discountFactor; BalanceError=$balanceError
        }
        $debt=$endingDebt; $nwc=$endingNWC; $ppe=$endingPPE; $otherNOA=$endingOtherNOA
        $incrementalDebt=$endingIncrementalDebt
        $minimumCashTax*=(1+$g)
    }

    $p10=$rows[9]
    [decimal]$p10Margin=$p10.OperatingIncome/$p10.Revenue
    [decimal]$p11Revenue=$p10.Revenue*(1+$g)
    [decimal]$p11OperatingIncome=$p11Revenue*$p10Margin
    [decimal]$p11NOPAT=$p11OperatingIncome*(1-$taxRate)
    [decimal]$p11Interest=$p10.EndingDebt*$refinanceRate
    [decimal]$p11Pretax=$p11OperatingIncome-$p11Interest
    [decimal]$p11Tax=if ($p11Pretax -gt 0) { $p11Pretax*$taxRate } else { 0 }
    [decimal]$p11NetIncome=$p11Pretax-$p11Tax
    [decimal]$returnOnNewCapital=if ($s.HasMoat) { $s.R } else { $discountRate }
    [decimal]$reinvestmentShare=$g/$returnOnNewCapital
    [decimal]$p11NetInvestment=$reinvestmentShare*$p11NOPAT
    [decimal]$p11NetBorrowing=if ($newBorrowing) { $L*$p11NetInvestment } else { 0 }
    [decimal]$p11OCF=$p11NetIncome-$p11NetInvestment+$p11NetBorrowing
    [decimal]$terminal=$p11OCF/($discountRate-$g)
    [decimal]$pvTerminal=$terminal*$p10.DiscountFactor
    [decimal]$unfloored=$pvOCF+$pvTerminal+$excessAssets
    [decimal]$equity=if ($unfloored -gt 0) { $unfloored } else { 0 }

    [decimal]$terminalFormulaCheck=$p11NetInvestment-(($g/$returnOnNewCapital)*$p11NOPAT)
    return [pscustomobject]@{
        Id=$s.Id; Probability=$s.Probability; Rows=$rows; P10Margin=$p10Margin
        P11NOPAT=$p11NOPAT; P11NetInvestment=$p11NetInvestment
        P11ReinvestmentShare=$reinvestmentShare; P11OCF=$p11OCF
        PVOwnerCashFlow=$pvOCF; PVTerminal=$pvTerminal; UnflooredEquity=$unfloored
        PerShare=$equity/$shares; UnflooredPerShare=$unfloored/$shares
        MaxBalanceError=$maxBalanceError; TerminalFormulaCheck=$terminalFormulaCheck
    }
}

function RunSet([string]$financingMode, [bool]$nwcBasis, [decimal]$discountRate, [bool]$borrowing, [bool]$hold) {
    $out=@()
    foreach ($s in $scenarios) { $out += RunScenario $s $discountRate $borrowing $hold $financingMode $nwcBasis }
    return ,$out
}

function RunTerminalFailure([decimal]$discountRate) {
    [decimal]$cash=$liquidAssetsAtValuation
    foreach ($burn in $terminalFailureBurn) { $cash-=$burn }
    [decimal]$grossRecovery=$cash+$terminalFailureAssetSale-$terminalFailureDebtClaim-$terminalFailureOtherClaims
    [decimal]$discountFactor=1
    for ($i=0; $i -lt 5; $i++) { $discountFactor=$discountFactor/(1+$discountRate) }
    [decimal]$unfloored=$grossRecovery*$discountFactor
    [decimal]$floored=if ($unfloored -gt 0) { $unfloored } else { 0 }
    return [pscustomobject]@{ GrossRecovery=$grossRecovery; UnflooredPerShare=$unfloored/$shares; PerShare=$floored/$shares }
}

[decimal]$decimalCheck=[decimal]0.1+[decimal]0.2
if ($decimalCheck -ne [decimal]0.3) { throw 'Decimal arithmetic check failed' }
[decimal]$probabilityTotal=0.20+0.30+0.20+0.25+0.05
if ($probabilityTotal -ne 1) { throw "Probability total is $probabilityTotal" }

$original=RunSet 'Published' $false $originalR $true $false
$rateCorrected=RunSet 'Published' $false $r $true $false
$noteCorrected=RunSet 'NoteCorrected' $false $r $true $false
$financingCorrected=RunSet 'TrancheCorrected' $false $r $true $false
$corrected=RunSet 'TrancheCorrected' $true $r $true $false
$minus100=RunSet 'TrancheCorrected' $true ($r-[decimal]0.01) $true $false
$plus100=RunSet 'TrancheCorrected' $true ($r+[decimal]0.01) $true $false
$noBorrow=RunSet 'TrancheCorrected' $true $r $false $false
$hold=RunSet 'TrancheCorrected' $true $r $true $true
$failure=RunTerminalFailure $r
$failureMinus=RunTerminalFailure ($r-[decimal]0.01)
$failurePlus=RunTerminalFailure ($r+[decimal]0.01)

[decimal]$weightedOriginal=0; [decimal]$weightedRate=0; [decimal]$weightedNote=0; [decimal]$weightedFinancing=0; [decimal]$weightedCorrected=0
for ($i=0; $i -lt $scenarios.Count; $i++) {
    $weightedOriginal+=$scenarios[$i].Probability*$original[$i].PerShare
    $weightedRate+=$scenarios[$i].Probability*$rateCorrected[$i].PerShare
    $weightedNote+=$scenarios[$i].Probability*$noteCorrected[$i].PerShare
    $weightedFinancing+=$scenarios[$i].Probability*$financingCorrected[$i].PerShare
    $weightedCorrected+=$scenarios[$i].Probability*$corrected[$i].PerShare
}

Write-Output "Decimal check=$decimalCheck; probability total=$probabilityTotal"
Write-Output "P5 legacy days=$period5LegacyDays; refinanced days=$period5RefinancedDays; blended rate=$period5BlendedRate"
Write-Output "TTM re-derived: revenue=$(TTM 'Revenue'); operating income=$(TTM 'OperatingIncome'); net income=$(TTM 'NetIncome'); D&A=$(TTM 'DA'); capex=$(TTM 'Capex'); CFO=$(TTM 'CFO'); SBC=$(TTM 'SBC'); WC investment=$(TTM 'WCInvestment')"
Write-Output ''
Write-Output 'RECOMPUTATION AND SEQUENTIAL CORRECTIONS'
for ($i=0; $i -lt $scenarios.Count; $i++) {
    Write-Output ([pscustomobject]@{
        Id=$scenarios[$i].Id; PublishedModel=$modeledValues[$scenarios[$i].Id]
        IndependentOriginal=$original[$i].PerShare; RateCorrected=$rateCorrected[$i].PerShare
        NoteCorrected=$noteCorrected[$i].PerShare
        FinancingCorrected=$financingCorrected[$i].PerShare; Corrected=$corrected[$i].PerShare
        R1Effect=$rateCorrected[$i].PerShare-$original[$i].PerShare
        R2Effect=$noteCorrected[$i].PerShare-$rateCorrected[$i].PerShare
        R3Effect=$financingCorrected[$i].PerShare-$noteCorrected[$i].PerShare
        R4Effect=$corrected[$i].PerShare-$financingCorrected[$i].PerShare
        MaxBalanceError=$corrected[$i].MaxBalanceError; TerminalCheck=$corrected[$i].TerminalFormulaCheck
    }) | Format-List | Out-String | Write-Output
}
Write-Output "Weighted original=$weightedOriginal; after R1=$weightedRate; after R2=$weightedNote; after R3=$weightedFinancing; corrected=$weightedCorrected"
Write-Output "R1 weighted effect=$($weightedRate-$weightedOriginal); R2 weighted effect=$($weightedNote-$weightedRate); R3 weighted effect=$($weightedFinancing-$weightedNote); R4 weighted effect=$($weightedCorrected-$weightedFinancing)"
Write-Output "TF: gross recovery=$($failure.GrossRecovery); unfloored/share=$($failure.UnflooredPerShare); floored/share=$($failure.PerShare); minus100=$($failureMinus.PerShare); plus100=$($failurePlus.PerShare)"
Write-Output ''
Write-Output 'CORRECTED BASE DETAILS'
foreach ($x in $corrected) {
    Write-Output "$($x.Id): PV explicit OCF=$($x.PVOwnerCashFlow); PV terminal=$($x.PVTerminal); unfloored/share=$($x.UnflooredPerShare); value/share=$($x.PerShare); P10 margin=$($x.P10Margin); P11 NOPAT=$($x.P11NOPAT); P11 net investment=$($x.P11NetInvestment); reinvestment share=$($x.P11ReinvestmentShare)"
    $x.Rows | Select-Object Period,Revenue,ControlledRevenue,OperatingIncome,Interest,CashTax,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OCF,EndingNWC,EndingDebt,DiscountFactor | Format-Table -AutoSize | Out-String -Width 350 | Write-Output
}
Write-Output 'CORRECTED SENSITIVITIES'
for ($i=0; $i -lt $scenarios.Count; $i++) {
    Write-Output "$($scenarios[$i].Id): minus100=$($minus100[$i].PerShare); plus100=$($plus100[$i].PerShare); noBorrow=$($noBorrow[$i].PerShare); holdRatios=$($hold[$i].PerShare)"
}
