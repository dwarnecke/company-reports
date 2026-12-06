$ErrorActionPreference = 'Stop'

# DUOL refute-stage independent recomputation. USD millions except per-share data.
# Primary filing inputs are stated here; no modeled output file is imported.
$ValuationDate = [datetime]'2026-11-14'
$Treasury10Y = [decimal]'0.0515'
$ImpliedERP = [decimal]'0.0441'
$R = $Treasury10Y + $ImpliedERP
$BookTaxRate = [decimal]'0.24'
$Shares = [decimal]'50.8'
$ReportedExcessAssets = [decimal]'1232.597'
$PostBalanceSheetBuybacks = [decimal]'5.300'
$CorrectedExcessAssets = $ReportedExcessAssets - $PostBalanceSheetBuybacks
$OpeningNWC = [decimal]'-320.017'
$OpeningNetFixed = [decimal]'79.236'
$OpeningDTA = [decimal]'203.605'
$OperatingCash = [decimal]'250.000'
$Goodwill = [decimal]'40.341'
$Debt = [decimal]'0'

# Nine-month 2026 tax split: book provision 32.702 less deferred tax 23.727
# equals current tax provision 8.975 on pretax income 136.485.
$Actual9MPreTax = [decimal]'136.485'
$Actual9MBookTax = [decimal]'32.702'
$Actual9MDeferredTax = [decimal]'23.727'
$Actual9MCurrentTax = $Actual9MBookTax - $Actual9MDeferredTax
$ObservedCurrentTaxRate = $Actual9MCurrentTax / $Actual9MPreTax

# Required decimal arithmetic smoke test.
$Known = [decimal]'100' + [decimal]'50' - [decimal]'25'
if ($Known -ne [decimal]'125') { throw 'Decimal arithmetic check failed' }

# TTM = FY2025 + 9M2026 - 9M2025.
$TTMInputs = [ordered]@{
    Revenue = @([decimal]'1037.589',[decimal]'899.428',[decimal]'754.721')
    NetIncome = @([decimal]'414.065',[decimal]'103.783',[decimal]'372.111')
    DandA = @([decimal]'14.391',[decimal]'12.718',[decimal]'10.583')
    Capex = @([decimal]'27.399',[decimal]'26.719',[decimal]'13.853')
    WCInvestment = @([decimal]'-52.997',[decimal]'-62.040',[decimal]'-39.133')
}

function D([string[]]$Values) {
    $a = @()
    foreach ($v in $Values) { $a += [decimal]$v }
    return ,$a
}

function Lin([decimal]$Start,[decimal]$End,[int]$Count) {
    $a = @()
    for ($i=0; $i -lt $Count; $i++) {
        $a += $Start + ($End-$Start)*[decimal]$i/[decimal]($Count-1)
    }
    return ,$a
}

$Q4 = [ordered]@{
    Subscription=[decimal]'281.750'; Advertising=[decimal]'22.500'; DET=[decimal]'10.500'
    IAP=[decimal]'5.800'; Other=[decimal]'1.450'
}
$FY26 = [ordered]@{
    Subscription=[decimal]'1060.678'; Advertising=[decimal]'84.986'; DET=[decimal]'41.780'
    IAP=[decimal]'29.128'; Other=[decimal]'4.856'
}

$Cases = @(
    [ordered]@{
        ID='O1'; Name='Platform expansion'; P=[decimal]'0.25'; G=[decimal]'0.030'; OldRONIC=[decimal]'0.150'
        Subscription=(D @('0.160','0.180','0.170','0.150','0.130','0.110','0.090','0.070','0.050','0.040'))
        Advertising=(D @('0.180','0.250','0.280','0.260','0.220','0.180','0.150','0.120','0.080','0.050'))
        DET=(D @('0.120','0.180','0.200','0.180','0.150','0.120','0.100','0.080','0.060','0.040'))
        IAP=(D @('0.450','0.350','0.300','0.250','0.200','0.150','0.120','0.100','0.070','0.040'))
        Other=(D @('0.200','0.220','0.220','0.180','0.150','0.120','0.100','0.080','0.060','0.040'))
        OpMargin=(D @('0.140','0.170','0.200','0.230','0.250','0.270','0.285','0.295','0.300','0.300'))
        DA=(Lin ([decimal]'0.0145') ([decimal]'0.0250') 10)
        Capex=(Lin ([decimal]'0.0360') ([decimal]'0.0730') 10)
        NWC=(Lin ([decimal]'-0.2600') ([decimal]'-0.2000') 10)
    },
    [ordered]@{
        ID='O2'; Name='Language flywheel'; P=[decimal]'0.50'; G=[decimal]'0.0275'; OldRONIC=[decimal]'0.130'
        Subscription=(D @('0.145','0.135','0.125','0.105','0.095','0.085','0.075','0.065','0.055','0.048'))
        Advertising=(D @('0.100','0.090','0.080','0.070','0.060','0.050','0.050','0.040','0.040','0.030'))
        DET=(D @('0.030','0.040','0.040','0.040','0.040','0.030','0.030','0.030','0.030','0.030'))
        IAP=(D @('-0.050','0.000','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020'))
        Other=(D @('0.050','0.050','0.050','0.050','0.040','0.040','0.040','0.030','0.030','0.030'))
        OpMargin=(D @('0.130','0.160','0.180','0.200','0.220','0.230','0.240','0.245','0.250','0.250'))
        DA=(Lin ([decimal]'0.0145') ([decimal]'0.0230') 10)
        Capex=(Lin ([decimal]'0.0330') ([decimal]'0.0650') 10)
        NWC=(Lin ([decimal]'-0.2600') ([decimal]'-0.2000') 10)
    },
    [ordered]@{
        ID='O3'; Name='Free-user ceiling'; P=[decimal]'0.20'; G=[decimal]'0.0250'; OldRONIC=$R
        Subscription=(D @('0.090','0.060','0.040','0.030','0.030','0.030','0.030','0.030','0.030','0.030'))
        Advertising=(D @('0.000','-0.020','-0.020','0.000','0.010','0.020','0.030','0.030','0.030','0.030'))
        DET=(D @('-0.020','0.000','0.000','0.010','0.010','0.010','0.020','0.020','0.020','0.020'))
        IAP=(D @('-0.200','-0.100','-0.050','0.000','0.000','0.010','0.020','0.020','0.020','0.020'))
        Other=(D @('0.000','0.000','0.000','0.010','0.010','0.010','0.020','0.020','0.020','0.020'))
        OpMargin=(D @('0.105','0.120','0.115','0.115','0.120','0.125','0.130','0.135','0.140','0.140'))
        DA=(Lin ([decimal]'0.0145') ([decimal]'0.0220') 10)
        Capex=(Lin ([decimal]'0.0300') ([decimal]'0.0520') 10)
        NWC=(Lin ([decimal]'-0.2600') ([decimal]'-0.1200') 10)
    },
    [ordered]@{
        ID='O4'; Name='AI displacement'; P=[decimal]'0.05'; G=[decimal]'0.0100'; OldRONIC=$R
        Subscription=(D @('0.030','-0.060','-0.100','-0.120','-0.080','-0.050','-0.030','-0.010','0.000','0.010'))
        Advertising=(D @('-0.050','-0.100','-0.150','-0.150','-0.100','-0.060','-0.040','-0.020','0.000','0.010'))
        DET=(D @('-0.050','-0.080','-0.100','-0.100','-0.050','-0.030','-0.020','-0.010','0.000','0.010'))
        IAP=(D @('-0.200','-0.200','-0.200','-0.150','-0.100','-0.050','-0.030','-0.010','0.000','0.010'))
        Other=(D @('-0.050','-0.080','-0.100','-0.100','-0.050','-0.030','-0.020','-0.010','0.000','0.010'))
        OpMargin=(D @('0.050','0.020','-0.040','-0.080','-0.080','-0.050','-0.020','0.000','0.020','0.040'))
        DA=(Lin ([decimal]'0.0145') ([decimal]'0.0150') 10)
        Capex=(Lin ([decimal]'0.0260') ([decimal]'0.0190') 10)
        NWC=(Lin ([decimal]'-0.2600') ([decimal]'-0.0500') 10)
    }
)

function YearDays([int]$Year) { return ([datetime]::new($Year+1,1,1)-[datetime]::new($Year,1,1)).Days }

function RunCase($S,[string]$TaxMode,[bool]$RemoveExcessRONIC,[decimal]$ExcessAssets,[decimal]$Rate) {
    $streams=@('Subscription','Advertising','DET','IAP','Other')
    $fy=@(); $prior=@{}
    foreach($stream in $streams){$prior[$stream]=$FY26[$stream]}
    for($i=0;$i -lt 10;$i++){
        $x=[ordered]@{Year=2027+$i}
        foreach($stream in $streams){
            $x[$stream]=$prior[$stream]*([decimal]'1'+$S[$stream][$i])
            $prior[$stream]=$x[$stream]
        }
        $fy += [pscustomobject]$x
    }

    $rows=@(); $openNWC=$OpeningNWC; $openFixed=$OpeningNetFixed; $openDTA=$OpeningDTA
    $factor=[decimal]'1'; $pv=[decimal]'0'; $maxICResidual=[decimal]'0'; $maxRollResidual=[decimal]'0'
    for($t=1;$t -le 10;$t++){
        $period=@{}
        foreach($stream in $streams){
            if($t -eq 1){
                $period[$stream]=$Q4[$stream]*[decimal]'47'/[decimal]'92'+$fy[0].$stream*[decimal]'318'/[decimal]'365'
            } else {
                $currentYear=2026+$t-1; $nextYear=$currentYear+1
                $nextPartDays=([datetime]::new($nextYear,11,15)-[datetime]::new($nextYear,1,1)).Days
                $period[$stream]=$fy[$t-2].$stream*[decimal]'47'/[decimal](YearDays $currentYear)+$fy[$t-1].$stream*[decimal]$nextPartDays/[decimal](YearDays $nextYear)
            }
        }
        $revenue=[decimal]'0'; foreach($stream in $streams){$revenue += $period[$stream]}
        $opIncome=$revenue*$S.OpMargin[$t-1]
        $bookTax=if($opIncome -gt 0){$opIncome*$BookTaxRate}else{[decimal]'0'}
        if($TaxMode -eq 'Model'){
            $dtaUse=if($bookTax -gt $openDTA){$openDTA}else{$bookTax}
            $cashTax=$bookTax-$dtaUse
        } else {
            $normalizedCurrentTax=if($opIncome -gt 0){$opIncome*$ObservedCurrentTaxRate}else{[decimal]'0'}
            $potentialDTAUse=$bookTax-$normalizedCurrentTax
            $dtaUse=if($potentialDTAUse -gt $openDTA){$openDTA}else{$potentialDTAUse}
            $cashTax=$bookTax-$dtaUse
        }
        $closeDTA=$openDTA-$dtaUse
        $netIncome=$opIncome-$cashTax
        $da=$revenue*$S.DA[$t-1]; $capex=$revenue*$S.Capex[$t-1]
        $closeNWC=$revenue*$S.NWC[$t-1]; $wcInv=$closeNWC-$openNWC
        $ownerCash=$netIncome+$da-$capex-$wcInv
        $closeFixed=$openFixed+$capex-$da
        $ic=$OperatingCash+$closeNWC+$closeFixed+$Goodwill+$closeDTA
        $icResidual=$ic-($OperatingCash+$closeNWC+$closeFixed+$Goodwill+$closeDTA)
        $rollResidual=$closeFixed-($openFixed+$capex-$da)
        $absIC=if($icResidual -lt 0){-$icResidual}else{$icResidual}
        $absRoll=if($rollResidual -lt 0){-$rollResidual}else{$rollResidual}
        if($absIC -gt $maxICResidual){$maxICResidual=$absIC}
        if($absRoll -gt $maxRollResidual){$maxRollResidual=$absRoll}
        $factor=$factor*([decimal]'1'+$Rate); $pvCash=$ownerCash/$factor; $pv += $pvCash
        $rows += [pscustomobject]@{P=$t;End=$ValuationDate.AddYears($t).ToString('yyyy-MM-dd');Revenue=$revenue;Margin=$S.OpMargin[$t-1];OpIncome=$opIncome;CashTax=$cashTax;NetIncome=$netIncome;DA=$da;Capex=$capex;WCInv=$wcInv;OwnerCash=$ownerCash;PV=$pvCash;DTA=$closeDTA;NWC=$closeNWC;Fixed=$closeFixed;IC=$ic}
        $openNWC=$closeNWC; $openFixed=$closeFixed; $openDTA=$closeDTA
    }
    $last=$rows[9]
    $ronic=if($RemoveExcessRONIC){$R}else{$S.OldRONIC}
    $terminalNOPAT=$last.OpIncome*([decimal]'1'-$BookTaxRate)
    $reinvRate=$S.G/$ronic; $terminalNetInv=$terminalNOPAT*$reinvRate
    $terminalWCInv=$last.NWC*$S.G
    $terminalCapex=$terminalNetInv+$last.DA-$terminalWCInv
    $terminalOwnerCash=$terminalNOPAT-$terminalNetInv
    $tv=$terminalOwnerCash*([decimal]'1'+$S.G)/($Rate-$S.G)
    $pvTV=$tv/$factor
    $equity=$pv+$pvTV+$ExcessAssets-$Debt
    $perShare=if($equity -gt 0){$equity/$Shares}else{[decimal]'0'}
    # Required fade test: retain P5 margin, D&A, capex and NWC ratios in terminal.
    $preNOPAT=$last.Revenue*$S.OpMargin[4]*([decimal]'1'-$BookTaxRate)
    $preDA=$last.Revenue*$S.DA[4]
    $preCapex=$last.Revenue*$S.Capex[4]
    $preWCInv=$last.Revenue*$S.NWC[4]*$S.G
    $preOCF=$preNOPAT+$preDA-$preCapex-$preWCInv
    $preTV=$preOCF*([decimal]'1'+$S.G)/($Rate-$S.G)
    $preEquity=$pv+$preTV/$factor+$ExcessAssets-$Debt
    $prePS=if($preEquity -gt 0){$preEquity/$Shares}else{[decimal]'0'}
    return [pscustomobject]@{ID=$S.ID;Name=$S.Name;P=$S.P;Rows=$rows;PVFlows=$pv;PVTV=$pvTV;Equity=$equity;PerShare=$perShare;PreFadePerShare=$prePS;TerminalRONIC=$ronic;TerminalNOPAT=$terminalNOPAT;TerminalReinvestment=$terminalNetInv;TerminalCapex=$terminalCapex;TerminalOCF=$terminalOwnerCash;ClosingDTA=$last.DTA;MaxICResidual=$maxICResidual;MaxRollResidual=$maxRollResidual}
}

function RunSet([string]$Label,[string]$TaxMode,[bool]$RemoveExcessRONIC,[decimal]$ExcessAssets,[decimal]$Rate){
    $set=@(); $weighted=[decimal]'0'
    foreach($c in $Cases){$result=RunCase $c $TaxMode $RemoveExcessRONIC $ExcessAssets $Rate; $set += $result; $weighted += $result.P*$result.PerShare}
    return [pscustomobject]@{Label=$Label;Results=$set;Weighted=$weighted}
}

$Original=RunSet 'Original reproduced' 'Model' $false $ReportedExcessAssets $R
$AfterR1=RunSet 'After R1: terminal RONIC=r' 'Model' $true $ReportedExcessAssets $R
$AfterR2=RunSet 'After R2: observed current tax' 'Observed' $true $ReportedExcessAssets $R
$Final=RunSet 'After R3: known buyback cash' 'Observed' $true $CorrectedExcessAssets $R
$FinalMinus100=RunSet 'Final r-100bp' 'Observed' $true $CorrectedExcessAssets ($R-[decimal]'0.0100')
$FinalPlus100=RunSet 'Final r+100bp' 'Observed' $true $CorrectedExcessAssets ($R+[decimal]'0.0100')

Write-Output "KNOWN_DECIMAL_TEST=$Known"
Write-Output "R=$R TREASURY=$Treasury10Y ERP=$ImpliedERP PROBABILITY_SUM=$(($Cases|ForEach-Object{$_.P}|Measure-Object -Sum).Sum)"
Write-Output "CURRENT_TAX=$Actual9MCurrentTax CURRENT_TAX_RATE=$ObservedCurrentTaxRate"
Write-Output "EXCESS_ASSETS_REPORTED=$ReportedExcessAssets BUYBACK_CASH=$PostBalanceSheetBuybacks EXCESS_ASSETS_CORRECTED=$CorrectedExcessAssets"
$Q3Revenue=[decimal]'309.007'; $Q3RunRate=$Q3Revenue*[decimal]'4'
$Q3NormalizedOpMargin=([decimal]'24.196'+[decimal]'0.257'+[decimal]'0.365'+[decimal]'1.556'+[decimal]'5.000')/$Q3Revenue
$Q3DARunRate=[decimal]'4.280'*[decimal]'4'
$Q3CapexRunRate=([decimal]'10.973'+[decimal]'3.131')*[decimal]'4'
$Q3TaxRate=[decimal]'8.402'/[decimal]'35.567'
Write-Output "Q3_RUN_RATE REVENUE=$Q3RunRate NORM_OP_MARGIN=$Q3NormalizedOpMargin DA=$Q3DARunRate CAPEX=$Q3CapexRunRate TAX_RATE=$Q3TaxRate"
foreach($key in $TTMInputs.Keys){$v=$TTMInputs[$key]; Write-Output ("TTM {0}: {1}+{2}-{3}={4}" -f $key,$v[0],$v[1],$v[2],($v[0]+$v[1]-$v[2]))}
$ttmNI=$TTMInputs.NetIncome[0]+$TTMInputs.NetIncome[1]-$TTMInputs.NetIncome[2]
$ttmDA=$TTMInputs.DandA[0]+$TTMInputs.DandA[1]-$TTMInputs.DandA[2]
$ttmCapex=$TTMInputs.Capex[0]+$TTMInputs.Capex[1]-$TTMInputs.Capex[2]
$ttmWC=$TTMInputs.WCInvestment[0]+$TTMInputs.WCInvestment[1]-$TTMInputs.WCInvestment[2]
$ttmOther=[decimal]'5.006'
$ttmOwner=$ttmNI+$ttmDA-$ttmCapex-$ttmWC-$ttmOther
Write-Output "TTM_OWNER_CASH=$ttmNI+$ttmDA-$ttmCapex-($ttmWC)-$ttmOther=$ttmOwner"

foreach($set in @($Original,$AfterR1,$AfterR2,$Final)){
    Write-Output "`nSET=$($set.Label) WEIGHTED=$($set.Weighted)"
    foreach($x in $set.Results){Write-Output ("{0} PS={1} PVF={2} PVTV={3} EQ={4} DTA10={5} TERM_RONIC={6} TERM_REINV={7} TERM_CAPEX={8} PREFADE_PS={9} IC_RESID={10} ROLL_RESID={11}" -f $x.ID,$x.PerShare,$x.PVFlows,$x.PVTV,$x.Equity,$x.ClosingDTA,$x.TerminalRONIC,$x.TerminalReinvestment,$x.TerminalCapex,$x.PreFadePerShare,$x.MaxICResidual,$x.MaxRollResidual)}
}

Write-Output "`nINCREMENTAL_EFFECTS"
for($i=0;$i -lt 4;$i++){
    Write-Output ("{0} R1={1} R2={2} R3={3} FINAL={4} RATE_MINUS100={5} RATE_PLUS100={6}" -f $Cases[$i].ID,($AfterR1.Results[$i].PerShare-$Original.Results[$i].PerShare),($AfterR2.Results[$i].PerShare-$AfterR1.Results[$i].PerShare),($Final.Results[$i].PerShare-$AfterR2.Results[$i].PerShare),$Final.Results[$i].PerShare,$FinalMinus100.Results[$i].PerShare,$FinalPlus100.Results[$i].PerShare)
}
Write-Output ("WEIGHTED R1={0} R2={1} R3={2} FINAL={3}" -f ($AfterR1.Weighted-$Original.Weighted),($AfterR2.Weighted-$AfterR1.Weighted),($Final.Weighted-$AfterR2.Weighted),$Final.Weighted)
Write-Output ("WEIGHTED_RATE_SENSITIVITY MINUS100={0} BASE={1} PLUS100={2}" -f $FinalMinus100.Weighted,$Final.Weighted,$FinalPlus100.Weighted)
$P10Factor=[decimal]'1'; 1..10 | ForEach-Object {$P10Factor=$P10Factor*([decimal]'1'+$R)}
$O4DTAMaxPerShare=$Final.Results[3].ClosingDTA/$P10Factor/$Shares
Write-Output "O4_DTA_MAX_BOUND_PER_SHARE=$O4DTAMaxPerShare WEIGHTED_MAX_BOUND=$($O4DTAMaxPerShare*$Final.Results[3].P)"
foreach($x in $Final.Results){
    $p1=$x.Rows[0]
    Write-Output ("P1_COMPARE {0} REVENUE_DEV={1} MARGIN_DEV={2} CAPEX_RATIO={3} DA_RATIO={4}" -f $x.ID,($p1.Revenue/$Q3RunRate-[decimal]'1'),($p1.Margin/$Q3NormalizedOpMargin-[decimal]'1'),($p1.Capex/$p1.Revenue),($p1.DA/$p1.Revenue))
}

foreach($x in $Final.Results){
    Write-Output "`nFINAL_SCHEDULE $($x.ID) $($x.Name)"
    foreach($row in $x.Rows){Write-Output ("P{0} {1} REV={2} M={3} OI={4} TAX={5} NI={6} DA={7} CAPEX={8} WCINV={9} OCF={10} PV={11} DTA={12} IC={13}" -f $row.P,$row.End,$row.Revenue,$row.Margin,$row.OpIncome,$row.CashTax,$row.NetIncome,$row.DA,$row.Capex,$row.WCInv,$row.OwnerCash,$row.PV,$row.DTA,$row.IC)}
    Write-Output ("TERMINAL NOPAT={0} REINV={1} CAPEX={2} CAPEX_RATIO={3} OCF={4} RONIC={5}" -f $x.TerminalNOPAT,$x.TerminalReinvestment,$x.TerminalCapex,($x.TerminalCapex/$x.Rows[9].Revenue),$x.TerminalOCF,$x.TerminalRONIC)
}
