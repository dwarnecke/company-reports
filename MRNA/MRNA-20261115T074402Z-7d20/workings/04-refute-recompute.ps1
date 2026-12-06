# Moderna (MRNA) refute-stage independent recomputation
# USD millions except per-share values. Period t ends November 15 of 2026+t.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$smoke = [decimal]'1.25' + [decimal]'2.75'
if ($smoke -ne [decimal]'4.00') { throw 'Decimal arithmetic smoke test failed.' }

function A([string[]]$Items) {
    $out = @()
    foreach ($item in $Items) { $out += [decimal]$item }
    return $out
}

function DF([decimal]$Rate, [int]$Period) {
    $factor = [decimal]'1'
    for ($i = 1; $i -le $Period; $i++) { $factor *= ([decimal]'1' + $Rate) }
    return $factor
}

function Outcome(
    [string]$ID, [string]$Name, [decimal]$Probability, [decimal]$Growth,
    [decimal[]]$Respiratory, [decimal[]]$Melanoma, [decimal[]]$AdditionalOncology,
    [decimal[]]$OtherRevenue, [decimal[]]$OwnerCashMargin, [decimal[]]$DA,
    [decimal[]]$Capex, [decimal[]]$WC, [decimal[]]$TaxRate, [decimal[]]$ForeignTax,
    [bool]$HasExcessReturnFade
) {
    foreach ($series in @($Respiratory,$Melanoma,$AdditionalOncology,$OtherRevenue,$OwnerCashMargin,$DA,$Capex,$WC,$TaxRate,$ForeignTax)) {
        if ($series.Count -ne 10) { throw "$ID does not have ten periods." }
    }
    [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; Growth=$Growth
        Respiratory=$Respiratory; Melanoma=$Melanoma; AdditionalOncology=$AdditionalOncology
        OtherRevenue=$OtherRevenue; OwnerCashMargin=$OwnerCashMargin; DA=$DA; Capex=$Capex
        WC=$WC; TaxRate=$TaxRate; ForeignTax=$ForeignTax; HasExcessReturnFade=$HasExcessReturnFade
    }
}

$valuationDate = [datetime]'2026-11-15'
$r = [decimal]'0.0515' + [decimal]'0.0441'
$refiRate = [decimal]'0.0848'
$principalDebt = [decimal]'3627'
$balanceSheetDebt = [decimal]'591' + [decimal]'2958' + [decimal]'27'
$bookEquity = [decimal]'6837'
$excessAssets = [decimal]'3976'
$reportedInvestedCapital = $balanceSheetDebt + $bookEquity - $excessAssets
$modeledInvestedCapital = $principalDebt + $bookEquity - $excessAssets
$modeledL = $principalDebt / $modeledInvestedCapital
$correctedL = $balanceSheetDebt / $reportedInvestedCapital
$modeledShares = [decimal]'442.621'
$correctedShares = [decimal]'404.621' + [decimal]'24'
$cashInterest = [decimal]'600' * $refiRate
$openingBlendedRate = $cashInterest / $principalDebt
$probO5 = [decimal]'0.02'

# TTM baseline: latest FY + current YTD - prior YTD.
$baseline = @(
    [pscustomobject]@{Line='Revenue'; FY=[decimal]'1944'; CYTD=[decimal]'1847'; PYTD=[decimal]'1266'},
    [pscustomobject]@{Line='Net income'; FY=[decimal]'-2822'; CYTD=[decimal]'-1963'; PYTD=[decimal]'-1996'},
    [pscustomobject]@{Line='D&A'; FY=[decimal]'215'; CYTD=[decimal]'190'; PYTD=[decimal]'148'},
    [pscustomobject]@{Line='Capex'; FY=[decimal]'192'; CYTD=[decimal]'146'; PYTD=[decimal]'153'},
    [pscustomobject]@{Line='Working-capital investment'; FY=[decimal]'-216'; CYTD=[decimal]'1287'; PYTD=[decimal]'1339'}
)
foreach ($line in $baseline) { $line | Add-Member TTM ($line.FY + $line.CYTD - $line.PYTD) }
$ttmBridgeBeforeBorrowing = [decimal]'-2789' + [decimal]'257' - [decimal]'185' - [decimal]'-268'

$outcomes = @(
    (Outcome 'O1' 'Oncology Platform' ([decimal]'0.34') ([decimal]'0.03') `
        (A @('2850','3000','3120','3245','3300','3350','3400','3450','3480','3500')) `
        (A @('100','500','1100','1600','1900','1900','1900','1900','1900','1900')) `
        (A @('0','0','150','500','900','1500','2000','2400','2750','3000')) `
        (A @('150','200','230','255','300','350','400','450','520','600')) `
        (A @('-0.56','-0.30','-0.10','0.05','0.12','0.16','0.20','0.22','0.24','0.25')) `
        (A @('250','277.5','322','364','384','411.8','431.2','442.8','449.8','450')) `
        (A @('200','259','345','420','448','511.2','569.8','623.2','674.7','720')) `
        (A @('62','74','92','112','128','127.8','115.5','98.4','86.5','90')) `
        (A @('0','0','0','0','0.05','0.10','0.15','0.18','0.20','0.20')) `
        (A @('25','25','25','25','0','0','0','0','0','0')) $true),
    (Outcome 'O2' 'Melanoma Franchise' ([decimal]'0.41') ([decimal]'0.03') `
        (A @('2800','2900','3050','3150','3200','3300','3400','3500','3700','3800')) `
        (A @('50','350','700','900','950','1000','1050','1100','1150','1200')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('150','150','150','150','150','150','150','150','200','200')) `
        (A @('-0.58','-0.38','-0.20','-0.05','0.05','0.08','0.10','0.12','0.13','0.14')) `
        (A @('250','255','253.5','231','215','213.6','211.6','209','212.1','208')) `
        (A @('200','204','214.5','210','215','222.5','230','237.5','252.5','260')) `
        (A @('60','51','58.5','50.4','43','44.5','46','47.5','50.5','52')) `
        (A @('0','0','0','0','0','0.05','0.10','0.15','0.18','0.20')) `
        (A @('25','25','25','25','20','0','0','0','0','0')) $true),
    (Outcome 'O3' 'Vaccine Pivot' ([decimal]'0.17') ([decimal]'0.02') `
        (A @('2550','2700','2825','2925','2925','3000','3050','3075','3100','3100')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('150','150','175','175','175','200','200','200','200','200')) `
        (A @('-0.60','-0.40','-0.25','-0.10','0','0.02','0.03','0.04','0.045','0.05')) `
        (A @('250','228','210','186','155','153.6','149.5','144.1','138.6','132')) `
        (A @('160','142.5','120','108.5','93','112','130','147.375','189.75','206.58')) `
        (A @('27','28.5','30','31','31','32','32.5','32.75','33','33')) `
        (A @('0','0','0','0','0','0','0','0.10','0.15','0.20')) `
        (A @('20','20','20','20','20','15','10','0','0','0')) $false),
    (Outcome 'O4' 'Funded Retrenchment' ([decimal]'0.06') ([decimal]'0.01') `
        (A @('2200','2050','1950','1850','1800','1750','1700','1680','1680','1700')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('100','100','100','100','100','100','100','100','100','100')) `
        (A @('-1.15','-0.90','-0.65','-0.40','-0.25','-0.18','-0.12','-0.08','-0.06','-0.05')) `
        (A @('250','215','184.5','156','133','111','90','80.1','74.76','72')) `
        (A @('125','86','61.5','39','38','27.75','21.6','17.8','17.8','18')) `
        (A @('-23','-21.5','-20.5','-9.75','0','0','0','0','0','0')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('20','20','20','20','15','15','10','10','10','10')) $false)
)

# Derive operating EBIT independently from the stated revenue components, owner-cash bridge,
# taxes, and the originally stated debt-rate path. The operating schedule then stays fixed while
# financing errors are tested separately.
function Get-OperatingBase([pscustomobject]$Outcome) {
    $rows = @()
    $debt = $principalDebt
    for ($i=0; $i -lt 10; $i++) {
        $revenue = $Outcome.Respiratory[$i] + $Outcome.Melanoma[$i] + $Outcome.AdditionalOncology[$i] + $Outcome.OtherRevenue[$i]
        $ownerCash = $revenue * $Outcome.OwnerCashMargin[$i]
        $targetNI = $ownerCash - $Outcome.DA[$i] + $Outcome.Capex[$i] + $Outcome.WC[$i]
        $interestRate = if ($i -lt 5) { $openingBlendedRate } else { $refiRate }
        $interest = $debt * $interestRate
        if ($targetNI -gt 0 -and $Outcome.TaxRate[$i] -gt 0) {
            $pretax = $targetNI / ([decimal]'1' - $Outcome.TaxRate[$i])
        } else {
            $pretax = $targetNI + $Outcome.ForeignTax[$i]
        }
        $ebit = $pretax + $interest
        $netInvestment = $Outcome.Capex[$i] - $Outcome.DA[$i] + $Outcome.WC[$i]
        $debt += $modeledL * $netInvestment
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1); Revenue=$revenue; EBIT=$ebit
            DA=$Outcome.DA[$i]; Capex=$Outcome.Capex[$i]; WC=$Outcome.WC[$i]
            TaxRate=$Outcome.TaxRate[$i]; ForeignTax=$Outcome.ForeignTax[$i]
            NetInvestment=$netInvestment
        }
    }
    return $rows
}

function Get-Terminal(
    [pscustomobject[]]$Rows, [pscustomobject]$Outcome, [decimal]$Leverage,
    [decimal]$DebtAtYear10, [decimal]$FadeDurationYears
) {
    $y10 = $Rows[9]
    $g = $Outcome.Growth
    $nopat10 = if ($y10.EBIT -gt 0) { $y10.EBIT * ([decimal]'1' - $y10.TaxRate) } else { $y10.EBIT }
    $actualRatio = $y10.NetInvestment / $y10.Revenue
    $reinvestmentRate = if ($nopat10 -ne 0) { $y10.NetInvestment / $nopat10 } else { [decimal]'0' }
    $ronic = if ($reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { [decimal]'0' }
    $simpleNI11 = $y10.NetIncome * ([decimal]'1' + $g)
    $simpleInvestment11 = $y10.NetInvestment * ([decimal]'1' + $g)
    $unfadedTV10 = ($simpleNI11 - $simpleInvestment11 + $Leverage*$simpleInvestment11) / ($r-$g)

    if (-not $Outcome.HasExcessReturnFade -or $ronic -le $r) {
        return [pscustomobject]@{TV10=$unfadedTV10; UnfadedTV10=$unfadedTV10; NOPAT10=$nopat10; RONIC=$ronic; ReinvestmentRate=$reinvestmentRate; FadeYears=[decimal]'0'}
    }

    $stableRatio = (($nopat10*$g)/$r) / $y10.Revenue
    $horizon = [int][math]::Ceiling([double]$FadeDurationYears)
    $revenue = $y10.Revenue
    $debt = $DebtAtYear10
    $pv10 = [decimal]'0'
    for ($j=1; $j -le $horizon; $j++) {
        $revenue *= ([decimal]'1'+$g)
        $mix = [decimal]$j / $FadeDurationYears
        if ($mix -gt 1) { $mix = [decimal]'1' }
        $ratio = $actualRatio + ($stableRatio-$actualRatio)*$mix
        $netInvestment = $revenue*$ratio
        $netBorrowing = $Leverage*$netInvestment
        $ebit = $revenue*($y10.EBIT/$y10.Revenue)
        $interest = $debt*$refiRate
        $pretax = $ebit-$interest
        $tax = if ($pretax -gt 0) { $pretax*$y10.TaxRate } else { [decimal]'0' }
        $ni = $pretax-$tax
        $fcfe = $ni-$netInvestment+$netBorrowing
        $pv10 += $fcfe/(DF $r $j)
        $debt += $netBorrowing
    }
    $nextRevenue = $revenue*([decimal]'1'+$g)
    $nextInvestment = $nextRevenue*$stableRatio
    $nextBorrowing = $Leverage*$nextInvestment
    $nextEBIT = $nextRevenue*($y10.EBIT/$y10.Revenue)
    $nextPretax = $nextEBIT-$debt*$refiRate
    $nextTax = if ($nextPretax -gt 0) { $nextPretax*$y10.TaxRate } else { [decimal]'0' }
    $nextFCFE = ($nextPretax-$nextTax)-$nextInvestment+$nextBorrowing
    $pv10 += ($nextFCFE/($r-$g))/(DF $r $horizon)
    [pscustomobject]@{TV10=$pv10; UnfadedTV10=$unfadedTV10; NOPAT10=$nopat10; RONIC=$ronic; ReinvestmentRate=$reinvestmentRate; FadeYears=$FadeDurationYears}
}

function Evaluate(
    [pscustomobject]$Outcome, [decimal]$Leverage, [decimal]$Shares,
    [bool]$CorrectTrancheInterest, [bool]$CorrectConvertibleTiming, [decimal]$FadeDurationYears,
    [decimal]$OpeningOtherCapital
) {
    $base = Get-OperatingBase $Outcome
    $rows = @()
    $debt = $principalDebt
    $termDebt=[decimal]'600';$convertDebt=[decimal]'3000'
    $nwc=[decimal]'127'; $ppe=[decimal]'2036'; $other=$OpeningOtherCapital
    $pv=[decimal]'0'
    $convertRefiDate=[datetime]'2032-03-01'
    $period6Start=[datetime]'2031-11-15'
    $period6End=[datetime]'2032-11-15'
    $postMaturityFraction=[decimal](($period6End-$convertRefiDate).Days)/[decimal](($period6End-$period6Start).Days)
    for ($i=0; $i -lt 10; $i++) {
        $b=$base[$i]
        if ($CorrectTrancheInterest -and $i -lt 5) {
            $interest=$termDebt*$refiRate
        } elseif ($CorrectTrancheInterest -and $i -eq 5 -and $CorrectConvertibleTiming) {
            $interest=$termDebt*$refiRate+$convertDebt*$refiRate*$postMaturityFraction
        } elseif ($i -lt 5) {
            $interest=$debt*$openingBlendedRate
        } elseif ($i -eq 5 -and $CorrectConvertibleTiming) {
            $nonconvert=$debt-[decimal]'3000'
            $interest=$nonconvert*$refiRate+[decimal]'3000'*$refiRate*$postMaturityFraction
        } else {
            $interest=$debt*$refiRate
        }
        $pretax=$b.EBIT-$interest
        $tax=if($pretax -gt 0 -and $b.TaxRate -gt 0){$pretax*$b.TaxRate}else{$b.ForeignTax}
        $ni=$pretax-$tax
        $netBorrowing=$Leverage*$b.NetInvestment
        $ocf=$ni+$b.DA-$b.Capex-$b.WC
        $fcfe=$ocf+$netBorrowing
        $pv += $fcfe/(DF $r ($i+1))
        $debt += $netBorrowing
        if($CorrectTrancheInterest -and $i -lt 5){
            $termDebt += $netBorrowing
            if($termDebt -lt 0){$convertDebt += $termDebt;$termDebt=[decimal]'0'}
        }
        $nwc += $b.WC; $ppe += $b.Capex-$b.DA
        $ic=[decimal]'4000'+$nwc+$ppe+$other
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$b.Revenue; EBIT=$b.EBIT; Interest=$interest; TaxRate=$b.TaxRate; Tax=$tax; NetIncome=$ni
            DA=$b.DA; Capex=$b.Capex; WC=$b.WC; NetInvestment=$b.NetInvestment
            NetBorrowing=$netBorrowing; OwnerCashBeforeBorrowing=$ocf; FCFE=$fcfe
            ClosingDebt=$debt; ClosingInvestedCapital=$ic; NetOperatingEquity=$ic-$debt
        }
    }
    $terminal=Get-Terminal $rows $Outcome $Leverage $debt $FadeDurationYears
    $terminalPV=$terminal.TV10/(DF $r 10)
    $equity=$pv+$terminalPV+$excessAssets
    $unfloored=$equity/$Shares
    $perShare=if($unfloored -lt 0){[decimal]'0'}else{$unfloored}
    [pscustomobject]@{Rows=$rows; ExplicitPV=$pv; TerminalPV=$terminalPV; Equity=$equity; Unfloored=$unfloored; PerShare=$perShare; Terminal=$terminal}
}

function Evaluate-PreFadeHold([pscustomobject]$Outcome) {
    $base = Get-OperatingBase $Outcome
    $y5 = $base[4]
    $ebitRatio=$y5.EBIT/$y5.Revenue; $daRatio=$y5.DA/$y5.Revenue
    $capexRatio=$y5.Capex/$y5.Revenue; $wcRatio=$y5.WC/$y5.Revenue
    for($i=5;$i -lt 10;$i++){
        $base[$i].EBIT=$base[$i].Revenue*$ebitRatio
        $base[$i].DA=$base[$i].Revenue*$daRatio
        $base[$i].Capex=$base[$i].Revenue*$capexRatio
        $base[$i].WC=$base[$i].Revenue*$wcRatio
        $base[$i].TaxRate=$y5.TaxRate
        $base[$i].NetInvestment=$base[$i].Capex-$base[$i].DA+$base[$i].WC
    }
    $rows=@();$debt=$principalDebt;$pv=[decimal]'0'
    for($i=0;$i -lt 10;$i++){
        $b=$base[$i]
        $interest=if($i -lt 5){$debt*$openingBlendedRate}else{$debt*$refiRate}
        $pretax=$b.EBIT-$interest
        $tax=if($pretax -gt 0 -and $b.TaxRate -gt 0){$pretax*$b.TaxRate}else{$b.ForeignTax}
        $ni=$pretax-$tax;$borrow=$modeledL*$b.NetInvestment
        $fcfe=$ni+$b.DA-$b.Capex-$b.WC+$borrow
        $pv+=$fcfe/(DF $r ($i+1));$debt+=$borrow
        $rows += [pscustomobject]@{Revenue=$b.Revenue;EBIT=$b.EBIT;TaxRate=$b.TaxRate;NetIncome=$ni;NetInvestment=$b.NetInvestment;ClosingDebt=$debt}
    }
    $holdOutcome=$Outcome.PSObject.Copy();$holdOutcome.HasExcessReturnFade=$false
    $terminal=Get-Terminal $rows $holdOutcome $modeledL $debt ([decimal]'0')
    $equity=$pv+$terminal.TV10/(DF $r 10)+$excessAssets
    $unfloored=$equity/$modeledShares
    if($unfloored -lt 0){return [decimal]'0'}else{return $unfloored}
}

$patentExpiry=[datetime]'2040-03-13'
$period10End=$valuationDate.AddYears(10)
$patentFadeYears=[decimal](($patentExpiry-$period10End).Days)/[decimal]'365'

$stages = [ordered]@{
    Modeled = [pscustomobject]@{L=$modeledL; Shares=$modeledShares; Tranches=$false; Timing=$false; Fade=[decimal]'5'; OtherCapital=[decimal]'325'}
    R1 = [pscustomobject]@{L=$correctedL; Shares=$modeledShares; Tranches=$false; Timing=$false; Fade=[decimal]'5'; OtherCapital=[decimal]'274'}
    R2 = [pscustomobject]@{L=$correctedL; Shares=$modeledShares; Tranches=$true; Timing=$false; Fade=[decimal]'5'; OtherCapital=[decimal]'274'}
    R3 = [pscustomobject]@{L=$correctedL; Shares=$modeledShares; Tranches=$true; Timing=$true; Fade=[decimal]'5'; OtherCapital=[decimal]'274'}
    R5 = [pscustomobject]@{L=$correctedL; Shares=$modeledShares; Tranches=$true; Timing=$true; Fade=$patentFadeYears; OtherCapital=[decimal]'274'}
    R6 = [pscustomobject]@{L=$correctedL; Shares=$correctedShares; Tranches=$true; Timing=$true; Fade=[decimal]'5'; OtherCapital=[decimal]'274'}
}

$results=[ordered]@{}
$stageOutput = @(
foreach($stageName in $stages.Keys){
    $results[$stageName]=[ordered]@{}
    foreach($outcome in $outcomes){
        $s=$stages[$stageName]
        $results[$stageName][$outcome.ID]=Evaluate $outcome $s.L $s.Shares $s.Tranches $s.Timing $s.Fade $s.OtherCapital
    }
}

foreach($o in $outcomes){
    foreach($row in $results.R6[$o.ID].Rows){
        $bridgeCheck=$row.NetIncome+$row.DA-$row.Capex-$row.WC+$row.NetBorrowing-$row.FCFE
        $balanceCheck=$row.ClosingDebt+$row.NetOperatingEquity-$row.ClosingInvestedCapital
        if($bridgeCheck -ne 0){throw "Owner-cash bridge failed for $($o.ID) period $($row.Period)."}
        if($balanceCheck -ne 0){throw "Balance sheet failed for $($o.ID) period $($row.Period)."}
    }
}

# O5 is valued on its restructuring mechanism and remains floored at zero.
$o5Flows=@(
    [pscustomobject]@{Period=1; NI=[decimal]'-2700'; DA=[decimal]'250'; Capex=[decimal]'100'; WC=[decimal]'-50'; Borrow=[decimal]'900'},
    [pscustomobject]@{Period=2; NI=[decimal]'-2550'; DA=[decimal]'220'; Capex=[decimal]'70'; WC=[decimal]'-100'; Borrow=[decimal]'0'},
    [pscustomobject]@{Period=3; NI=[decimal]'-1950'; DA=[decimal]'180'; Capex=[decimal]'40'; WC=[decimal]'-10'; Borrow=[decimal]'0'}
)
$o5PV=[decimal]'0'
foreach($f in $o5Flows){$f | Add-Member FCFE ($f.NI+$f.DA-$f.Capex-$f.WC+$f.Borrow); $o5PV += $f.FCFE/(DF $r $f.Period)}
$o5Unfloored=($o5PV+$excessAssets)/$modeledShares
$o5UnflooredCorrected=($o5PV+$excessAssets)/$correctedShares

function Weighted([string]$Stage){
    $total=[decimal]'0'
    foreach($o in $outcomes){$total += $o.Probability*$results[$Stage][$o.ID].PerShare}
    return $total # O5 contributes zero.
}

$probabilityTotal=$probO5
foreach($o in $outcomes){$probabilityTotal+=$o.Probability}

Write-Output 'DECIMAL TEST'
Write-Output ("1.25 + 2.75 = {0}" -f $smoke)
Write-Output "`nBASELINE"
$baseline | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("TTM owner cash before borrowing = {0}" -f $ttmBridgeBeforeBorrowing)
Write-Output "`nCONSTANT CHECKS"
[pscustomobject]@{
    Treasury=[decimal]'0.0515'; ERP=[decimal]'0.0441'; R=$r; ProbabilityTotal=$probabilityTotal
    PrincipalDebt=$principalDebt; BalanceSheetDebt=$balanceSheetDebt
    ModeledInvestedCapital=$modeledInvestedCapital; ReportedInvestedCapital=$reportedInvestedCapital
    ModeledL=$modeledL; CorrectedL=$correctedL; ModeledShares=$modeledShares; CorrectedShares=$correctedShares
    PatentFadeYears=$patentFadeYears; O5Unfloored=$o5Unfloored; O5UnflooredCorrected=$o5UnflooredCorrected
} | Format-List | Out-String | Write-Output

Write-Output "`nRECOMPUTED STAGES"
foreach($stageName in $stages.Keys){
    foreach($o in $outcomes){
        $v=$results[$stageName][$o.ID]
        [pscustomobject]@{Stage=$stageName;Outcome=$o.ID;ExplicitPV=$v.ExplicitPV;TerminalPV=$v.TerminalPV;Unfloored=$v.Unfloored;PerShare=$v.PerShare}
    }
    [pscustomobject]@{Stage=$stageName;Outcome='Weighted';ExplicitPV=$null;TerminalPV=$null;Unfloored=$null;PerShare=(Weighted $stageName)}
})
$stageOutput | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nINCREMENTAL FINDING EFFECTS"
$links=@(@('R1','Modeled','R1'),@('R2','R1','R2'),@('R3','R2','R3'),@('R5','R3','R5'),@('R6','R3','R6'))
$effectOutput = @(
foreach($link in $links){
    $finding=$link[0];$before=$link[1];$after=$link[2]
    foreach($o in $outcomes){
        [pscustomobject]@{Finding=$finding;Outcome=$o.ID;Before=$results[$before][$o.ID].PerShare;After=$results[$after][$o.ID].PerShare;Effect=$results[$after][$o.ID].PerShare-$results[$before][$o.ID].PerShare}
    }
    [pscustomobject]@{Finding=$finding;Outcome='Weighted';Before=(Weighted $before);After=(Weighted $after);Effect=(Weighted $after)-(Weighted $before)}
})
$effectOutput | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nTERMINAL CHECKS (CORRECTED)"
$terminalOutput = @(
foreach($o in $outcomes){
    $v=$results.R6[$o.ID]
    $y10=$v.Rows[9]
    [pscustomobject]@{Outcome=$o.ID;Revenue10=$y10.Revenue;NetIncome10=$y10.NetIncome;DA10=$y10.DA;Capex10=$y10.Capex;WC10=$y10.WC;NOPAT10=$v.Terminal.NOPAT10;NetInvestment10=$y10.NetInvestment;RONIC=$v.Terminal.RONIC;FadeYears=$v.Terminal.FadeYears}
})
$terminalOutput | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nOWNER-CASH BRIDGES AND BALANCE CHECKS (CORRECTED)"
$bridgeOutput = @(
foreach($o in $outcomes){
    $v=$results.R6[$o.ID]
    foreach($row in $v.Rows){
        $bridgeCheck=$row.NetIncome+$row.DA-$row.Capex-$row.WC+$row.NetBorrowing-$row.FCFE
        $balanceCheck=$row.ClosingDebt+$row.NetOperatingEquity-$row.ClosingInvestedCapital
        [pscustomobject]@{Outcome=$o.ID;Period=$row.Period;NI=$row.NetIncome;DA=$row.DA;Capex=$row.Capex;WC=$row.WC;NetBorrowing=$row.NetBorrowing;FCFE=$row.FCFE;BridgeCheck=$bridgeCheck;BalanceCheck=$balanceCheck}
    }
})
$bridgeOutput | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nPERIOD 1 CHECK"
$period1Output = @(
foreach($o in $outcomes){
    $row=$results.R6[$o.ID].Rows[0]
    [pscustomobject]@{Outcome=$o.ID;Revenue=$row.Revenue;NetMargin=$row.NetIncome/$row.Revenue;Capex=$row.Capex;DA=$row.DA;Tax=$row.Tax}
})
$period1Output | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nPRE-FADE YEAR-5 RATIO HOLD"
$holdOutput=@()
foreach($o in $outcomes){$holdOutput += [pscustomobject]@{Outcome=$o.ID;PerShare=(Evaluate-PreFadeHold $o)}}
$holdOutput | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nKEY VALUES"
foreach($stageName in $stages.Keys){
    $line="$stageName"
    foreach($o in $outcomes){$line += (" {0}={1:N8}" -f $o.ID,$results[$stageName][$o.ID].PerShare)}
    $line += (" Weighted={0:N8}" -f (Weighted $stageName))
    Write-Output $line
}

Write-Output "`nCORRECTED VALUE WITH NET BORROWING SET TO ZERO"
foreach($o in $outcomes){
    $zeroBorrow=Evaluate $o ([decimal]'0') $correctedShares $true $true ([decimal]'5') ([decimal]'274')
    Write-Output ("{0}|PerShare={1:N8}|Unfloored={2:N8}" -f $o.ID,$zeroBorrow.PerShare,$zeroBorrow.Unfloored)
}

Write-Output "`nCORRECTED SCHEDULE LINES"
foreach($o in $outcomes){
    foreach($row in $results.R6[$o.ID].Rows){
        Write-Output ("{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}" -f $o.ID,$row.Period,$row.Revenue,$row.NetIncome,$row.DA,$row.Capex,$row.WC,$row.NetBorrowing,$row.FCFE)
    }
}

Write-Output "`nTERMINAL KEY LINES"
foreach($o in $outcomes){
    $v=$results.R6[$o.ID];$y10=$v.Rows[9]
    Write-Output ("{0}|NOPAT10={1:N4}|NetInv10={2:N4}|ReinvestRate={3:P4}|RONIC={4:P4}|ExplicitPV={5:N4}|TerminalPV={6:N4}|Unfloored={7:N4}|PerShare={8:N4}" -f $o.ID,$v.Terminal.NOPAT10,$y10.NetInvestment,$v.Terminal.ReinvestmentRate,$v.Terminal.RONIC,$v.ExplicitPV,$v.TerminalPV,$v.Unfloored,$v.PerShare)
}

Write-Output "`nO5 FLOWS"
$o5Flows | Format-Table -AutoSize | Out-String | Write-Output
