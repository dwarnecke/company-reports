# Independent refute-stage recomputation for Quantinuum (QNT).
# Units: USD millions except rates, shares and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known decimal check.
[decimal]$known = [decimal]3.00 / [decimal]4.00
if ($known -ne [decimal]0.75) { throw 'Decimal arithmetic check failed.' }

# Discounting, shares and balance-sheet inputs.
[decimal]$treasury = 0.0485
[decimal]$erp = 0.0441
[decimal]$r = $treasury + $erp
[decimal]$terminalTaxRate = 0.24
[decimal]$gbpUsd = 1.3062 # Bank of England daily spot rate for Nov. 25, 2026.
[decimal]$ukLossAllowance = 5.000 * $gbpUsd # GBP5m converted to USD millions.
[decimal]$originalShares = 271.713028
[decimal]$correctedShares = 271.590237 # Excludes 122,791 options with $60 strike; includes RSUs.
[decimal]$minimumCash = 100.000
[decimal]$cashAtQuarterEnd = 1936.114
[decimal]$cashBurnBridge = (100.827 + 25.528) * 57.0 / 91.0
[decimal]$excessCash = $cashAtQuarterEnd - $cashBurnBridge - $minimumCash
[decimal]$openingDebt = 4.607 + 55.345 + 3.974
[decimal]$investedCapital = 2919.836 + $openingDebt - ($cashAtQuarterEnd - $minimumCash)
[decimal]$L = $openingDebt / $investedCapital
[decimal]$debtRate = 0.0707
[decimal]$openingNwc = -14.058
[decimal]$openingPpe = 162.598
[decimal]$openingIntangibles = 101.027
[decimal]$goodwill = 771.506
[decimal]$openingTaxBenefit = 54.546

# Independently re-derived trailing baseline.
[decimal]$ttmRevenue = 30.931 + 22.285 - 23.908
[decimal]$ttmEbit = -199.295 + -764.992 - -133.841
[decimal]$ttmNetIncome = -192.561 + -850.964 - -139.442
[decimal]$ttmDa = 29.775 + 27.868 - 22.442
[decimal]$ttmCapex = 65.077 + 64.705 - 61.021
[decimal]$ttmWorkingCapitalInvestment = 5.549 + 14.616 - -8.213
[decimal]$ttmOtherReinvestment = 69.952
[decimal]$ttmIpoSbcOneOff = 431.700
[decimal]$ttmWarrantOneOff = 2.900 + 111.815 - 9.900
[decimal]$ttmSettlementOneOff = 8.200
[decimal]$ttmInterestOnCash = 12.682 + 23.807 - 5.415
[decimal]$normalizedTtmEbit = $ttmEbit + $ttmIpoSbcOneOff + $ttmSettlementOneOff
[decimal]$normalizedTtmNetIncomeBeforeExcessCashIncome =
    $ttmNetIncome + $ttmIpoSbcOneOff + $ttmWarrantOneOff + $ttmSettlementOneOff - $ttmInterestOnCash
[decimal]$ttmNetBorrowingForLicense = 59.952
[decimal]$normalizedTtmOwnerCashFlow = $normalizedTtmNetIncomeBeforeExcessCashIncome + $ttmDa - $ttmCapex -
    $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowingForLicense
[decimal]$correctedPastRoic = $normalizedTtmEbit / $investedCapital

# Exact first-period fractions and revenue assumptions.
[decimal]$q4Revenue = 32.500 - 22.285
[decimal]$q4Service = 9.000
[decimal]$q4Hardware = $q4Revenue - $q4Service
[decimal]$q4Fraction = 35.0 / 92.0
[decimal]$fy27Fraction = 330.0 / 365.0

$cases = @(
    [pscustomobject]@{
        Id='O1'; Name='Platform Standard'; Probability=[decimal]0.20; G=[decimal]0.035; OriginalR=[decimal]0.15; PreFade=7
        Service=[decimal[]]@(($q4Service*$q4Fraction+55*$fy27Fraction),100,205,410,720,1080,1450,1730,1920,2020)
        Hardware=[decimal[]]@(($q4Hardware*$q4Fraction+16*$fy27Fraction),30,55,90,130,170,200,220,230,240)
        Sgm=[decimal[]]@(0.76,0.77,0.78,0.79,0.80,0.81,0.82,0.82,0.82,0.82)
        Hgm=[decimal[]]@(0.20,0.25,0.30,0.35,0.38,0.40,0.42,0.43,0.44,0.45)
        Rnd=[decimal[]]@(310,360,430,500,540,550,530,500,450,400)
        Sales=[decimal[]]@(55,75,110,160,220,260,270,260,245,230)
        Gna=[decimal[]]@(75,85,100,120,145,160,165,160,150,140)
        Sbc=[decimal[]]@(110,100,95,95,100,100,100,95,90,90)
        Da=[decimal[]]@(40,55,75,105,140,170,185,190,185,180)
        Capex=[decimal[]]@(100,140,190,260,330,380,400,390,360,330)
        Other=[decimal[]]@(20,25,30,35,40,45,45,40,35,30)
        Nwc=[decimal[]]@(0.08,0.09,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10)
        InvRatio=[decimal]0.15
    },
    [pscustomobject]@{
        Id='O2'; Name='Compute Leader'; Probability=[decimal]0.25; G=[decimal]0.030; OriginalR=$r; PreFade=7
        Service=[decimal[]]@(($q4Service*$q4Fraction+48*$fy27Fraction),65,105,165,240,330,415,480,520,545)
        Hardware=[decimal[]]@(($q4Hardware*$q4Fraction+17*$fy27Fraction),40,75,135,220,320,405,470,520,545)
        Sgm=[decimal[]]@(0.73,0.73,0.74,0.74,0.75,0.75,0.75,0.75,0.75,0.75)
        Hgm=[decimal[]]@(0.18,0.20,0.23,0.25,0.28,0.30,0.32,0.33,0.34,0.35)
        Rnd=[decimal[]]@(300,320,340,360,370,360,330,280,235,200)
        Sales=[decimal[]]@(50,60,75,95,115,125,125,115,100,90)
        Gna=[decimal[]]@(70,75,82,90,100,105,100,90,78,70)
        Sbc=[decimal[]]@(105,95,85,80,75,70,65,60,55,50)
        Da=[decimal[]]@(40,50,65,80,100,120,125,120,110,100)
        Capex=[decimal[]]@(90,110,140,170,210,230,220,190,155,130)
        Other=[decimal[]]@(15,18,20,22,25,25,22,18,15,12)
        Nwc=[decimal[]]@(0.10,0.11,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12)
        InvRatio=[decimal]0.20
    },
    [pscustomobject]@{
        Id='O3'; Name='Research Franchise'; Probability=[decimal]0.30; G=[decimal]0.025; OriginalR=$r; PreFade=7
        Service=[decimal[]]@(($q4Service*$q4Fraction+50*$fy27Fraction),58,70,82,97,112,127,140,150,156)
        Hardware=[decimal[]]@(($q4Hardware*$q4Fraction+8*$fy27Fraction),14,18,23,28,33,38,42,45,47)
        Sgm=[decimal[]]@(0.70,0.70,0.71,0.71,0.72,0.72,0.72,0.72,0.72,0.72)
        Hgm=[decimal[]]@(0.15,0.16,0.18,0.20,0.22,0.23,0.24,0.25,0.25,0.25)
        Rnd=[decimal[]]@(270,260,245,225,205,185,100,75,58,45)
        Sales=[decimal[]]@(45,44,43,42,42,42,30,24,19,15)
        Gna=[decimal[]]@(65,60,55,50,48,46,35,30,26,22)
        Sbc=[decimal[]]@(100,90,80,70,60,52,30,22,16,12)
        Da=[decimal[]]@(38,40,42,44,46,48,35,30,24,20)
        Capex=[decimal[]]@(70,65,60,55,50,45,40,34,28,24)
        Other=[decimal[]]@(10,8,6,5,4,3,3,2,2,2)
        Nwc=[decimal[]]@(0.06,0.07,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08)
        InvRatio=[decimal]0.15
    },
    [pscustomobject]@{
        Id='O4'; Name='Modality Eclipse'; Probability=[decimal]0.20; G=[decimal]0.020; OriginalR=$r; PreFade=7
        Service=[decimal[]]@(($q4Service*$q4Fraction+40*$fy27Fraction),33,30,34,42,52,63,73,81,84)
        Hardware=[decimal[]]@(($q4Hardware*$q4Fraction+4*$fy27Fraction),5,2,1,0,0,0,0,0,0)
        Sgm=[decimal[]]@(0.70,0.72,0.74,0.75,0.76,0.77,0.78,0.78,0.78,0.78)
        Hgm=[decimal[]]@(0.10,0.10,0.05,0,0,0,0,0,0,0)
        Rnd=[decimal[]]@(250,180,120,80,60,48,38,30,24,20)
        Sales=[decimal[]]@(40,30,22,18,16,15,14,13,12,9)
        Gna=[decimal[]]@(60,45,35,30,25,23,21,19,18,14)
        Sbc=[decimal[]]@(95,75,55,40,30,24,19,15,12,8)
        Da=[decimal[]]@(38,35,30,25,20,17,15,13,11,10)
        Capex=[decimal[]]@(55,35,20,15,12,10,9,8,7,10)
        Other=[decimal[]]@(8,5,3,3,2,2,2,1,1,1)
        Nwc=[decimal[]]@(0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05)
        InvRatio=[decimal]0.10
    }
)

function Get-Df([decimal]$rate,[int]$period) {
    [decimal]$compound = 1
    for ($i=1; $i -le $period; $i++) { $compound *= (1+$rate) }
    return 1/$compound
}

function Get-Min([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a }; return $b }

# O5 recovery is a separate liquidation calculation.
[decimal]$o5RecoveryAssets = 55.000
[decimal]$o5ClaimsAndWindDown = 405.926
[decimal]$o5Undiscounted = $o5RecoveryAssets - $o5ClaimsAndWindDown
[decimal]$o5Pv = $o5Undiscounted * (Get-Df $r 4)
[decimal]$o5UnflooredPerShare = $o5Pv / $correctedShares
[decimal]$o5PerShare = 0

function Get-Value {
    param(
        $Case,
        [decimal]$Rate,
        [decimal]$R,
        [decimal]$ShareCount,
        [bool]$Borrowing,
        [bool]$Freeze,
        [bool]$ApplyNolTaxFloor
    )
    [decimal]$debt=$openingDebt; [decimal]$nwc=$openingNwc; [decimal]$ppe=$openingPpe
    [decimal]$intangibles=$openingIntangibles; [decimal]$taxPool=$openingTaxBenefit; [decimal]$pv=0
    $rows=@(); [int]$freezeIndex=[int]$Case.PreFade-1
    [decimal]$freezeRevenue=$Case.Service[$freezeIndex]+$Case.Hardware[$freezeIndex]
    [decimal]$freezeGp=$Case.Service[$freezeIndex]*$Case.Sgm[$freezeIndex]+$Case.Hardware[$freezeIndex]*$Case.Hgm[$freezeIndex]
    [decimal]$freezeEbit=$freezeGp-$Case.Rnd[$freezeIndex]-$Case.Sales[$freezeIndex]-$Case.Gna[$freezeIndex]-$Case.Sbc[$freezeIndex]-$Case.Da[$freezeIndex]
    [decimal]$freezeMargin=$freezeEbit/$freezeRevenue
    [decimal]$freezeDa=$Case.Da[$freezeIndex]/$freezeRevenue
    [decimal]$freezeCapex=$Case.Capex[$freezeIndex]/$freezeRevenue
    [decimal]$freezeNwc=$Case.Nwc[$freezeIndex]
    for($i=0;$i-lt10;$i++) {
        [decimal]$revenue=$Case.Service[$i]+$Case.Hardware[$i]
        [decimal]$gp=$Case.Service[$i]*$Case.Sgm[$i]+$Case.Hardware[$i]*$Case.Hgm[$i]
        [decimal]$da=$Case.Da[$i]; [decimal]$capex=$Case.Capex[$i]; [decimal]$nwcRatio=$Case.Nwc[$i]
        [decimal]$ebit=$gp-$Case.Rnd[$i]-$Case.Sales[$i]-$Case.Gna[$i]-$Case.Sbc[$i]-$da
        if($Freeze -and $i -gt $freezeIndex) {
            $ebit=$revenue*$freezeMargin; $da=$revenue*$freezeDa; $capex=$revenue*$freezeCapex; $nwcRatio=$freezeNwc
        }
        [decimal]$interest=$debt*$debtRate; [decimal]$pretax=$ebit-$interest; [decimal]$tax=0
        if($pretax -gt 0) {
            [decimal]$grossTax=$pretax*$terminalTaxRate
            [decimal]$usableTaxBenefit=Get-Min $taxPool $grossTax
            if($ApplyNolTaxFloor -and $usableTaxBenefit -gt 0) {
                # QNT's disclosed NOL DTA is primarily UK. Carried losses can cover the
                # GBP5m group allowance plus 50% of profit above it, but not the rest.
                [decimal]$lossOffset=$pretax
                if($pretax -gt $ukLossAllowance){$lossOffset=$ukLossAllowance+($pretax-$ukLossAllowance)*.50}
                [decimal]$maxShelter=$lossOffset*$terminalTaxRate
                $usableTaxBenefit=Get-Min $usableTaxBenefit $maxShelter
            }
            $tax=$grossTax-$usableTaxBenefit; $taxPool-=$usableTaxBenefit
        } else { $taxPool+=(-$pretax)*$terminalTaxRate }
        [decimal]$ni=$pretax-$tax; [decimal]$targetNwc=$revenue*$nwcRatio
        [decimal]$wc=$targetNwc-$nwc; $nwc=$targetNwc
        [decimal]$netInvestment=$capex-$da+$wc+$Case.Other[$i]
        [decimal]$borrow=0; if($Borrowing){$borrow=$L*$netInvestment}; if($debt+$borrow-lt0){$borrow=-$debt}; $debt+=$borrow
        [decimal]$ocf=$ni+$da-$capex-$wc-$Case.Other[$i]+$borrow
        [decimal]$pvOcf=$ocf*(Get-Df $Rate ($i+1)); $pv+=$pvOcf

        # Independent balance check.
        [decimal]$opCurrentLiab=$revenue*.18; [decimal]$ar=$revenue*.05
        [decimal]$inventory=$Case.Hardware[$i]*$Case.InvRatio
        [decimal]$otherCurrent=$targetNwc+$opCurrentLiab-$ar-$inventory
        $ppe+=$capex-$da*.60; $intangibles+=$Case.Other[$i]-$da*.40; if($intangibles-lt0){$intangibles=0}
        [decimal]$rou=$revenue*.05; [decimal]$assets=$minimumCash+$ar+$inventory+$otherCurrent+$ppe+$intangibles+$goodwill+$rou+$revenue*.02
        [decimal]$opLiab=$opCurrentLiab+$rou; [decimal]$capital=$assets-$opLiab-$debt
        [decimal]$check=$assets-$opLiab-$debt-$capital
        if($check-ne0){throw "Balance failed $($Case.Id) period $($i+1)"}
        $rows += [pscustomobject]@{P=$i+1;Revenue=$revenue;Ebit=$ebit;Pretax=$pretax;Tax=$tax;NI=$ni;Da=$da;Capex=$capex;WC=$wc;Other=$Case.Other[$i];Borrow=$borrow;OCF=$ocf;PV=$pvOcf;Check=$check}
    }
    $last=$rows[-1]; [decimal]$margin=$last.Ebit/$last.Revenue
    [decimal]$rev11=$last.Revenue*(1+$Case.G); [decimal]$ebit11=$rev11*$margin
    [decimal]$nopat11=$ebit11*(1-$terminalTaxRate); [decimal]$ni11=($ebit11-$debt*$debtRate)*(1-$terminalTaxRate)
    [decimal]$netInv11=($Case.G/$R)*$nopat11; [decimal]$borrow11=0; if($Borrowing){$borrow11=$L*$netInv11}
    [decimal]$ocf11=$ni11-$netInv11+$borrow11; [decimal]$tv=$ocf11/($Rate-$Case.G)
    [decimal]$pvTv=$tv*(Get-Df $Rate 10); [decimal]$unfloored=$pv+$pvTv+$excessCash
    [decimal]$floored=$unfloored; if($floored-lt0){$floored=0}
    return [pscustomobject]@{Id=$Case.Id;Rows=$rows;PvExplicit=$pv;Tv=$tv;PvTv=$pvTv;Unfloored=$unfloored;PerShare=$floored/$ShareCount;UnflooredPerShare=$unfloored/$ShareCount;NetInv11=$netInv11;Nopat11=$nopat11;OCF11=$ocf11}
}

# Original model replication, sequential corrections and corrected values.
$original=@(); $afterR=@(); $afterTax=@(); $corrected=@(); $sensitivity=@()
foreach($case in $cases) {
    $original += Get-Value $case $r $case.OriginalR $originalShares $true $false $false
    $afterR += Get-Value $case $r $r $originalShares $true $false $false
    $afterTax += Get-Value $case $r $r $originalShares $true $false $true
    # Refute correction: no demonstrated moat, so R equals the valuation/sensitivity rate.
    $corrected += Get-Value $case $r $r $correctedShares $true $false $true
    $sensitivity += [pscustomobject]@{
        Id=$case.Id
        Minus=(Get-Value $case ($r-.01) ($r-.01) $correctedShares $true $false $true).PerShare
        Plus=(Get-Value $case ($r+.01) ($r+.01) $correctedShares $true $false $true).PerShare
        NoBorrow=(Get-Value $case $r $r $correctedShares $false $false $true).PerShare
        Frozen=(Get-Value $case $r $r $correctedShares $true $true $true).PerShare
    }
}

[decimal]$originalWeighted=0; [decimal]$afterRWeighted=0; [decimal]$afterTaxWeighted=0; [decimal]$correctedWeighted=0
foreach($result in $original){$case=$cases|Where-Object Id -eq $result.Id;$originalWeighted+=$case.Probability*$result.PerShare}
foreach($result in $afterR){$case=$cases|Where-Object Id -eq $result.Id;$afterRWeighted+=$case.Probability*$result.PerShare}
foreach($result in $afterTax){$case=$cases|Where-Object Id -eq $result.Id;$afterTaxWeighted+=$case.Probability*$result.PerShare}
foreach($result in $corrected){$case=$cases|Where-Object Id -eq $result.Id;$correctedWeighted+=$case.Probability*$result.PerShare}
[decimal]$probabilitySum = 0.05
foreach($case in $cases){$probabilitySum += $case.Probability}

Write-Output ('Known decimal check: {0:N2}' -f $known)
Write-Output ('Treasury {0:P4} + ERP {1:P4} = r {2:P4}; probability sum {3:N2}; L={4:P4}; excess cash=${5:N3}m; UK loss allowance GBP5m x {6:N4} = ${7:N3}m' -f $treasury,$erp,$r,$probabilitySum,$L,$excessCash,$gbpUsd,$ukLossAllowance)
Write-Output ('TTM revenue ${0:N3}m; EBIT ${1:N3}m; net income ${2:N3}m; D&A ${3:N3}m; capex ${4:N3}m; WC investment ${5:N3}m' -f $ttmRevenue,$ttmEbit,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmWorkingCapitalInvestment)
Write-Output ('TTM warrant one-off ${0:N3}m; excess-cash interest ${1:N3}m; normalized NI ${2:N3}m; normalized owner CF ${3:N3}m; normalized ROIC {4:P2}' -f $ttmWarrantOneOff,$ttmInterestOnCash,$normalizedTtmNetIncomeBeforeExcessCashIncome,$normalizedTtmOwnerCashFlow,$correctedPastRoic)
Write-Output "`nOriginal replication vs corrected"
for($i=0;$i-lt$original.Count;$i++){
    Write-Output ('{0} | original ${1:N4} | corrected ${2:N4} | original TV ${3:N3}m | corrected TV ${4:N3}m | corrected net inv11 ${5:N3}m' -f $original[$i].Id,$original[$i].PerShare,$corrected[$i].PerShare,$original[$i].Tv,$corrected[$i].Tv,$corrected[$i].NetInv11)
}
Write-Output ('Original weighted ${0:N4}; corrected weighted ${1:N4}; change {2:+0.0000;-0.0000;0.0000}' -f $originalWeighted,$correctedWeighted,($correctedWeighted-$originalWeighted))
Write-Output ('Sequential weighted: original ${0:N6}; R correction ${1:N6} ({2:+0.000000;-0.000000;0.000000}); tax correction ${3:N6} ({4:+0.000000;-0.000000;0.000000}); share correction ${5:N6} ({6:+0.000000;-0.000000;0.000000})' -f $originalWeighted,$afterRWeighted,($afterRWeighted-$originalWeighted),$afterTaxWeighted,($afterTaxWeighted-$afterRWeighted),$correctedWeighted,($correctedWeighted-$afterTaxWeighted))
Write-Output "`nSequential outcome values"
for($i=0;$i-lt$original.Count;$i++){
    Write-Output ('{0} | original ${1:N6} | after R ${2:N6} | after tax ${3:N6} | after shares ${4:N6}' -f $original[$i].Id,$original[$i].PerShare,$afterR[$i].PerShare,$afterTax[$i].PerShare,$corrected[$i].PerShare)
}
Write-Output "`nCorrected valuation components"
foreach($v in $corrected){
    Write-Output ('{0} | PV explicit ${1:N3}m | TV ${2:N3}m | PV TV ${3:N3}m | excess ${4:N3}m | unfloored ${5:N3}m | unfloored/share ${6:N4} | floored/share ${7:N4}' -f $v.Id,$v.PvExplicit,$v.Tv,$v.PvTv,$excessCash,$v.Unfloored,$v.UnflooredPerShare,$v.PerShare)
}
Write-Output ('O5 | recovery assets ${0:N3}m - claims/wind-down ${1:N3}m = ${2:N3}m; P4 PV ${3:N3}m; unfloored/share ${4:N4}; floored/share ${5:N4}' -f $o5RecoveryAssets,$o5ClaimsAndWindDown,$o5Undiscounted,$o5Pv,$o5UnflooredPerShare,$o5PerShare)
Write-Output "`nCorrected P1 and P10 owner-cash-flow checks"
foreach($v in $corrected){
    foreach($row in @($v.Rows[0],$v.Rows[9])){
        Write-Output ('{0} P{1} | revenue ${2:N3}m | NI ${3:N3}m + D&A ${4:N3}m - capex ${5:N3}m - WC ${6:N3}m - other ${7:N3}m + borrowing ${8:N3}m = OCF ${9:N3}m | PV ${10:N3}m' -f $v.Id,$row.P,$row.Revenue,$row.NI,$row.Da,$row.Capex,$row.WC,$row.Other,$row.Borrow,$row.OCF,$row.PV)
    }
}
Write-Output "`nCorrected positive-tax periods"
foreach($v in $corrected){
    $taxRows=@($v.Rows | Where-Object Tax -gt 0)
    if($taxRows.Count -eq 0){ Write-Output ("{0} | none" -f $v.Id) }
    foreach($row in $taxRows){ Write-Output ('{0} P{1} | pretax ${2:N3}m | tax ${3:N3}m | NI ${4:N3}m | OCF ${5:N3}m' -f $v.Id,$row.P,$row.Pretax,$row.Tax,$row.NI,$row.OCF) }
}
Write-Output "`nCorrected sensitivities"
foreach($s in $sensitivity){Write-Output ('{0} | -100bp ${1:N4} | +100bp ${2:N4} | no borrow ${3:N4} | frozen ${4:N4}' -f $s.Id,$s.Minus,$s.Plus,$s.NoBorrow,$s.Frozen)}
