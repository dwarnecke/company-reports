$ErrorActionPreference = 'Stop'
$Rate = .096
$Growth = .0225
$Shares = 668.523
$DebtStart = 1004
$Excess = 1156
$Pension = (789+107+16-150)*.75
$Leverage = 1004/(12489-58)
$Preferred = 1.673*4.50+.7*3.50
$CashSales9M = 5357
$CashEbitda9M = 943
$Sales4Q = 1940
$Ebitda4Q = 1112.5-943
$Sales26 = $CashSales9M+$Sales4Q
$FixedFactory = 695
$FixedSelling = 530
$VariableSelling = .107
$RAndD26 = 346 + .066*$Sales4Q
$CashSelling9M = 1011 - .006*$CashSales9M
$CashSelling4Q = $FixedSelling/4+$VariableSelling*$Sales4Q
$Factory26 = $Sales26-$CashEbitda9M-$Ebitda4Q-$RAndD26-$CashSelling9M-$CashSelling4Q-.006*$Sales26
$VariableFactory = ($Factory26-$FixedFactory)/$Sales26
$GrowthPath = @(.014,.041,.036,.032,.031,.026,.024,.024,.024,.024)
$PricePath = @(-.016,.000,.000,.001,.001,.001,.001,.001,.001,.001)
$CostSavings = @(25,55,90,110,125,125,130,140,142,145)
$OldAmort = @(151,128,105,97,96,77,65,58,46,39)
$Legacy = @(235,130,90,60,50,35,30,29,27,25)
$DClaim = @(950,550,400,300,-300,100,50,0,0,0)
$AR = @(.579,.573,.561,.551,.543,.570,.554,.546,.542,.542)
$InvLessAP = @(.342,.339,.331,.325,.322,.392,.345,.328,.322,.325)
$Rebates = @(.197,.196,.194,.192,.191,.181,.188,.190,.191,.190)
$Credit = @(10,10,5,5,0,0,0,0,0,0)
$Cases = [ordered]@{
 A=@{Prior=9.60; Change=@(0,0,0,0,0,0,0,0,0,0); RD=.065; Mix=0; Rights=.006; AddRight=100; Tax=.26; Cap=.028}
 B=@{Prior=12.11; Change=@(0,85,285,550,930,1100,1315,1530,1700,1790); RD=.069; Mix=-.012; Rights=.010; AddRight=130; Tax=.26; Cap=.030}
 C=@{Prior=7.00; Change=@(0,0,-280,-585,-795,-885,-955,-1030,-1110,-1170); RD=.067; Mix=.006; Rights=.007; AddRight=47; Tax=.27; Cap=.028}
 D=@{Prior=6.29; Change=@(0,-30,-65,-130,-210,-265,-315,-360,-400,-430); RD=.062; Mix=.005; Rights=.0045; AddRight=95; Tax=.27; Cap=.026}
 F=@{Prior=9.17; Change=@(0,0,0,-30,-140,-162,-175,-185,-195,-195); RD=.065; Mix=.002; Rights=.006; AddRight=92; Tax=.26; Cap=.028}
 G=@{Prior=8.88; Change=@(0,-30,-100,-170,-220,-240,-255,-265,-275,-280); RD=.065; Mix=.003; Rights=.006; AddRight=91; Tax=.26; Cap=.028}
 H=@{Prior=0; Change=@(0,-15,-40,-85,-160,-235,-325,-410,-475,-510); RD=.066; Mix=.004; Rights=.006; AddRight=85; Tax=.26; Cap=.028}
}

function Round-Data($Value) { [math]::Round($Value,2) }

$Results = [ordered]@{}
$AuditRows = @()
foreach($Id in $Cases.Keys){
    $Case=$Cases[$Id]
    $TrendSales=$Sales26
    $PriceIndex=1.0
    $Debt=$DebtStart
    $Working=4320-58
    $LastSales=$Sales26
    $RightHistory=@()
    $Present=0.0
    for($Index=0;$Index -lt 10;$Index++){
        $Y=$Index+1
        $TrendSales*=1+$GrowthPath[$Index]
        $PriceIndex*=1+$PricePath[$Index]
        $Sales=$TrendSales+$Case.Change[$Index]
        $CyclePrice=1.0
        if($Y -eq 6){$Sales=.87*$LastSales;$CyclePrice=.945}
        if($Y -eq 7){$Sales*=.94;$CyclePrice=.975}
        if($Y -eq 8){$Sales*=.985;$CyclePrice=.993}
        $FixedScale=[math]::Pow(1+$Growth,$Y)
        $Factory=($Sales/($PriceIndex*$CyclePrice))*$VariableFactory*[math]::Pow(.998,$Y)*(1-(1-$CyclePrice)*.4)+$FixedFactory*$FixedScale-$CostSavings[$Index]
        if($Case.Change[$Index] -ne 0){$Factory+=$Case.Mix*$Sales}
        if($Y -eq 6){$Factory+=.002*$Sales}
        if($Y -eq 10){$Factory+=.017*$Sales}
        $Selling=$FixedSelling*$FixedScale+$VariableSelling*$Sales
        $RandD=$Case.RD*$Sales
        if($Y -eq 1){
            $NewLastDays=$Sales*(2173/7592)*(12/92)
            $OldLastDays=$Sales4Q*(12/92)
            $CashCostStub=$Sales4Q-$Ebitda4Q-$CashSelling4Q-.066*$Sales4Q-.006*$Sales4Q
            $Factory+=$CashCostStub*(12/92)-$Factory*($NewLastDays/$Sales)
            $Selling+=$CashSelling4Q*(12/92)-$Selling*($NewLastDays/$Sales)
            $RandD+=.066*$OldLastDays-$Case.RD*$NewLastDays
            $Sales+=$OldLastDays-$NewLastDays
        }
        $Depreciation=.0265*$Sales
        $Capex=$Case.Cap*$Sales
        if($Y -eq 6 -or $Y -eq 7){$Capex-=.002*$Sales}
        $Rights = $Case.Rights*$Sales
        if($Y -ge 8){$Rights+=$Case.AddRight*@(.25,.60,1)[$Y-8]}
        $Amortization=$OldAmort[$Index]+$Rights/18
        foreach($Vintage in $RightHistory){
            $Age=$Y-$Vintage.Year
            if($Age -lt 9){$Amortization+=$Vintage.Amount/9}
            if($Age -eq 9){$Amortization+=$Vintage.Amount/18}
        }
        $RightHistory+=@{Year=$Y; Amount=$Rights}
        $Ebitda=$Sales-$Factory-$Selling-$RandD-$Sales*.006
        $Ebit=$Ebitda-$Depreciation-$Amortization
        $ARRate=$AR[$Index]
        if($Id -eq 'D' -and $Y -le 5){$ARRate-=.011}
        $CloseWorking=$Sales*($ARRate-$Rebates[$Index]-.012)+($Factory+$Depreciation)*$InvLessAP[$Index]
        $Invest=$Capex-$Depreciation-$Amortization+($CloseWorking-$Working)+$Rights
        $Loan=$Leverage*$Invest
        $CostOfDebt=.0585
        if($Id -eq 'D' -and $Y -le 5){$CostOfDebt=.0725}
        if($Id -eq 'D' -and $Y -ge 6 -and $Y -le 8){$CostOfDebt=.066}
        $Interest=$CostOfDebt*$Debt
        $TaxRate=$Case.Tax
        if($Y -le 2){$TaxRate=.27}
        $Tax=($Ebit-$Interest)*$TaxRate-$Credit[$Index]
        $NI=$Ebit-$Interest-$Tax-$Preferred
        $Claim=$Legacy[$Index]
        if($Id -eq 'D'){$Claim+=$DClaim[$Index]}
        $Owner=$NI-$Invest+$Loan-$Claim
        $Present+=$Owner/[math]::Pow(1+$Rate,$Y)
        $Debt+=$Loan
        $Working=$CloseWorking
        $LastSales=$Sales
        $AuditRows+=[pscustomobject]@{ID=$Id; Period=$Y; Sales=$Sales; Manufacturing=$Factory; Selling=$Selling; Research=$RandD; SBC=.006*$Sales; EBITDA=$Ebitda; DA=$Depreciation+$Amortization; EBIT=$Ebit; Tax=$Tax; NI=$NI; WC=$Working; Investment=$Invest; Debt=$Debt; OwnerCash=$Owner}
    }
    $Nopat=$Ebit*(1+$Growth)*(1-$Case.Tax)
    $TermCash=$Nopat-$Debt*.0585*(1-$Case.Tax)-$Preferred-($Growth/$Rate*$Nopat)*(1-$Leverage)
    $Value=($Present+($TermCash/($Rate-$Growth)-180)/[math]::Pow(1+$Rate,10)+$Excess-$Pension)/$Shares
    $Results[$Id]=Round-Data $Value
}
$Stress = $AuditRows | Where-Object {$_.ID -eq 'D' -and $_.Period -eq 6}
$Early = $AuditRows | Where-Object {$_.ID -eq 'D' -and $_.Period -eq 1}
$DollarsBeforeFloor=$Early.Sales*.87*($Stress.EBITDA/$Stress.Sales)*6.25+1156-1004-(789+107+16-150)-239-8250-325-200
$Results['E']=Round-Data ([math]::Max(0,$DollarsBeforeFloor)/[math]::Pow(1+$Rate,2)/$Shares)
$AuditRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-independent-schedules.csv') -NoTypeInformation
$Lines=@('Independent reforecast from filings and driver assumptions, without importing projected model rows.','')
$Lines+="FY26 cash factory $([math]::Round($Factory26,2)); variable factory ratio $([math]::Round($VariableFactory,6)); E raw stressed residual $([math]::Round($DollarsBeforeFloor,2))."
$Lines+=''
$Lines+='| ID | P1 revenue / EBITDA / NI | P5 / P10 revenue | Independent value |'
$Lines+='|---|---|---|---:|'
foreach($Id in @('A','B','C','D','E','F','G','H')){
    if($Id -eq 'E'){$Lines+='| E | Recovery only | -- | 0.00 |';continue}
    $CaseRows=@($AuditRows | Where-Object {$_.ID -eq $Id})
    $Lines+="| $Id | $([math]::Round($CaseRows[0].Sales)) / $([math]::Round($CaseRows[0].EBITDA)) / $([math]::Round($CaseRows[0].NI)) | $([math]::Round($CaseRows[4].Sales)) / $([math]::Round($CaseRows[9].Sales)) | $($Results[$Id]) |"
}
$Lines | Set-Content (Join-Path $PSScriptRoot '03-refute-02-independent.md') -Encoding utf8
$Lines
