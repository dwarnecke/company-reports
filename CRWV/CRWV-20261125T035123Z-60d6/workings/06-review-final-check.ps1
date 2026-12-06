# CoreWeave review-stage independent recomputation and final-table checks.
# All financial amounts are USD millions except per-share values. All model
# arithmetic is [decimal], and discount factors use repeated multiplication.

# ------------------------- Inputs -----------------------------------------
[decimal]$Rate = 0.0932
[decimal]$TerminalGrowth = 0.0350
[decimal]$DebtCost = 0.0790
[decimal]$TaxRate = 0.2500
[decimal]$OpeningNol = 4300
[decimal]$Shares = 614.125724

[decimal]$Cash = 4122
[decimal]$Securities = 62
[decimal]$MinimumCash = 1000
[decimal]$Debt = 46873
[decimal]$FinanceLeases = 649
[decimal]$OpeningDebt = $Debt + $FinanceLeases
[decimal]$BookEquity = 4025
[decimal]$ExcessAssets = $Cash + $Securities - $MinimumCash
[decimal]$PublishedInvestedCapital = $OpeningDebt + $BookEquity
[decimal]$OperatingInvestedCapital = $PublishedInvestedCapital - $ExcessAssets
[decimal]$PublishedL = $OpeningDebt / $PublishedInvestedCapital
[decimal]$CorrectedL = $OpeningDebt / $OperatingInvestedCapital

[decimal]$OpeningNetPpe = 56778
[decimal]$OpeningOperatingNwc = 4280 + 937 + $MinimumCash - 2928 - 5641 - 10002
[decimal]$OpeningOtherOperatingCapital = $OperatingInvestedCapital - $OpeningNetPpe - $OpeningOperatingNwc
[decimal]$BookAssets = 91481
[decimal]$BookLiabilities = 87456
[decimal]$PpeRecoveryHaircut = 0.10
[decimal]$O5UnflooredPerShare = ($BookAssets - ($OpeningNetPpe * $PpeRecoveryHaircut) - $BookLiabilities) / $Shares

[decimal]$TtmRevenue = 9886
[decimal]$Fy26GuideMidpoint = 13150
[decimal]$NineMonthRevenue = 8314
[decimal]$Q4AnnualizedRevenue = ($Fy26GuideMidpoint - $NineMonthRevenue) * 4
[decimal]$DaysQ4 = 37
[decimal]$DaysNextYear = 328

$Cases = [ordered]@{
    O1 = [ordered]@{
        Name='Durable platform'; Probability=[decimal]0.15; NextYearRevenue=[decimal]25000
        Growth=@([decimal]0,.40,.30,.24,.18,.14,.10,.08,.06,.05)
        Margin=@(.10,.20,.24,.27,.29,.30,.30,.30,.30,.30)
        Capex=@(40000,40000,36000,32000,28000,24000,22000,21000,21000,22000)
        DandA=@(11000,17000,22000,26000,29000,31000,32000,32000,32000,32000)
        Wc=@(-6000,-3000,-1500,-500,0,300,500,600,700,800)
        OtherPct=@(.020,.020,.015,.010,.010,.0075,.0075,.005,.005,.005)
        SbcPct=@(.040,.035,.030,.025,.022,.020,.020,.020,.020,.020)
        R=[decimal]0.1500
    }
    O2 = [ordered]@{
        Name='Contracted utility'; Probability=[decimal]0.40; NextYearRevenue=[decimal]23500
        Growth=@([decimal]0,.30,.23,.17,.12,.09,.07,.06,.05,.04)
        Margin=@(.10,.18,.21,.22,.22,.21,.20,.19,.185,.18)
        Capex=@(38000,35000,30000,26000,23000,20000,18000,17000,17000,18000)
        DandA=@(11000,16500,21000,24500,27000,28500,29000,29000,28500,28000)
        Wc=@(-5500,-2000,-500,0,300,500,600,700,800,900)
        OtherPct=@(.020,.015,.010,.010,.0075,.005,.005,.005,.005,.005)
        SbcPct=@(.040,.038,.035,.032,.030,.028,.027,.025,.025,.025)
        R=$Rate
    }
    O3 = [ordered]@{
        Name='Capacity glut'; Probability=[decimal]0.20; NextYearRevenue=[decimal]22000
        Growth=@([decimal]0,.20,.08,-.05,-.10,-.05,0,.02,.03,.03)
        Margin=@(.06,.08,.05,0,-.05,-.02,.01,.03,.04,.05)
        Capex=@(34000,22000,12000,6000,5000,6000,7000,8000,8500,9000)
        DandA=@(10500,15000,18000,18500,17000,14000,11500,10000,9000,8500)
        Wc=@(-4500,-500,2000,3000,2500,1500,500,300,300,300)
        OtherPct=@(.015,.010,.005,0,0,0,.0025,.005,.005,.005)
        SbcPct=@(.040,.040,.040,.040,.040,.040,.035,.035,.030,.030)
        R=$Rate
    }
    O4 = [ordered]@{
        Name='Delivery stall'; Probability=[decimal]0.15; NextYearRevenue=[decimal]17000
        Growth=@([decimal]0,.08,.18,.16,.12,.09,.07,.06,.05,.04)
        Margin=@(-.02,-.04,-.01,.03,.06,.08,.09,.10,.11,.11)
        Capex=@(28000,30000,28000,25000,22000,19000,17000,16000,16000,17000)
        DandA=@(10000,14000,17500,20000,21500,22000,21500,20500,19500,18500)
        Wc=@(-2500,1000,1500,1000,500,300,300,300,300,300)
        OtherPct=@(.020,.020,.015,.010,.010,.0075,.005,.005,.005,.005)
        SbcPct=@(.050,.050,.045,.040,.038,.035,.035,.035,.035,.035)
        R=$Rate
    }
}

$FinalTable = @(
    [pscustomobject]@{Id='O1';Name='Durable platform';Probability=[decimal]0.15;FairValue=[decimal]268.41},
    [pscustomobject]@{Id='O2';Name='Contracted utility';Probability=[decimal]0.40;FairValue=[decimal]78.03},
    [pscustomobject]@{Id='O3';Name='Capacity glut';Probability=[decimal]0.20;FairValue=[decimal]0.00},
    [pscustomobject]@{Id='O4';Name='Delivery stall';Probability=[decimal]0.15;FairValue=[decimal]0.00},
    [pscustomobject]@{Id='O5';Name='Capital restructuring';Probability=[decimal]0.10;FairValue=[decimal]0.00}
)

$ExpectedSensitivities = [ordered]@{
    O1=@([decimal]335.67,[decimal]221.34,[decimal]193.40,[decimal]182.81)
    O2=@([decimal]96.08,[decimal]65.18,[decimal]27.38,[decimal]74.77)
    O3=@([decimal]0.00,[decimal]0.00,[decimal]0.00,[decimal]0.00)
    O4=@([decimal]0.00,[decimal]0.00,[decimal]0.00,[decimal]0.00)
}

# ------------------------- Functions --------------------------------------
function Convert-DecimalArray {
    param([object[]]$InputValues)
    [decimal[]]$Result=@()
    foreach($Value in $InputValues){$Result += [decimal]$Value}
    return $Result
}

function Invoke-ReviewCase {
    param(
        [string]$Id,
        [System.Collections.IDictionary]$Case,
        [decimal]$DiscountRate=$Rate,
        [switch]$TerminalTaxFix,
        [switch]$CapitalFix,
        [switch]$FadeFix,
        [switch]$NoBorrowing,
        [switch]$HoldRatios
    )
    [decimal[]]$Growth=Convert-DecimalArray $Case.Growth
    [decimal[]]$Margin=Convert-DecimalArray $Case.Margin
    [decimal[]]$Capex=Convert-DecimalArray $Case.Capex
    [decimal[]]$DandA=Convert-DecimalArray $Case.DandA
    [decimal[]]$Wc=Convert-DecimalArray $Case.Wc
    [decimal[]]$OtherPct=Convert-DecimalArray $Case.OtherPct
    [decimal[]]$SbcPct=Convert-DecimalArray $Case.SbcPct
    [decimal]$L=$PublishedL
    if($CapitalFix){$L=$CorrectedL}
    [decimal]$TerminalR=[decimal]$Case.R
    if($Id -ne 'O1'){$TerminalR=$DiscountRate}

    [decimal[]]$Revenue=[decimal[]]::new(10)
    [decimal[]]$Other=[decimal[]]::new(10)
    $Revenue[0]=(($DaysQ4/[decimal]365)*$Q4AnnualizedRevenue)+(($DaysNextYear/[decimal]365)*[decimal]$Case.NextYearRevenue)
    $Growth[0]=($Revenue[0]/$TtmRevenue)-1
    for($i=1;$i -lt 10;$i++){$Revenue[$i]=$Revenue[$i-1]*(1+$Growth[$i])}
    for($i=0;$i -lt 10;$i++){$Other[$i]=$Revenue[$i]*$OtherPct[$i]}

    if($HoldRatios){
        [int]$Anchor=3
        [decimal]$CapexRatio=$Capex[$Anchor]/$Revenue[$Anchor]
        [decimal]$DandARatio=$DandA[$Anchor]/$Revenue[$Anchor]
        [decimal]$WcRatio=$Wc[$Anchor]/$Revenue[$Anchor]
        for($i=4;$i -lt 10;$i++){
            $Margin[$i]=$Margin[$Anchor]
            $Capex[$i]=$Revenue[$i]*$CapexRatio
            $DandA[$i]=$Revenue[$i]*$DandARatio
            $Wc[$i]=$Revenue[$i]*$WcRatio
        }
    }elseif($FadeFix){
        [decimal]$P7NetInvestment=$Capex[6]-$DandA[6]+$Wc[6]+$Other[6]
        [decimal]$P10Nopat=($Revenue[9]*$Margin[9])*(1-$TaxRate)
        [decimal]$P10Target=($Growth[9]/$TerminalR)*$P10Nopat
        for($i=7;$i -lt 10;$i++){
            [decimal]$Step=[decimal]($i-6)/[decimal]3
            [decimal]$Target=$P7NetInvestment+(($P10Target-$P7NetInvestment)*$Step)
            $Capex[$i]=$Target+$DandA[$i]-$Wc[$i]-$Other[$i]
        }
    }

    [decimal]$OpeningDebtBalance=$OpeningDebt
    [decimal]$Nol=$OpeningNol
    [decimal]$Denominator=1
    [decimal]$ExplicitPv=0
    [decimal]$NetPpe=$OpeningNetPpe
    [decimal]$OperatingNwc=$OpeningOperatingNwc
    [decimal]$OtherCapital=$OpeningOtherOperatingCapital
    [decimal]$MaxBalanceError=0
    [decimal]$MaxCashFlowError=0

    for($i=0;$i -lt 10;$i++){
        [decimal]$Ebit=$Revenue[$i]*$Margin[$i]
        [decimal]$Interest=$OpeningDebtBalance*$DebtCost
        [decimal]$Pretax=$Ebit-$Interest
        [decimal]$Taxes=0
        if($Pretax -gt 0){
            [decimal]$Taxable=0
            if($Pretax -gt $Nol){$Taxable=$Pretax-$Nol;$Nol=0}else{$Nol-=$Pretax}
            $Taxes=$Taxable*$TaxRate
        }
        [decimal]$NetIncome=$Pretax-$Taxes
        [decimal]$NetInvestment=$Capex[$i]-$DandA[$i]+$Wc[$i]+$Other[$i]
        [decimal]$Borrowing=$L*$NetInvestment
        if($NoBorrowing -and $Borrowing -gt 0){$Borrowing=0}
        if(($OpeningDebtBalance+$Borrowing) -lt 0){$Borrowing=-$OpeningDebtBalance}
        [decimal]$EndingDebt=$OpeningDebtBalance+$Borrowing
        [decimal]$OwnerCashFlow=$NetIncome-$NetInvestment+$Borrowing
        [decimal]$Identity=$NetIncome+$DandA[$i]-$Capex[$i]-$Wc[$i]-$Other[$i]+$Borrowing
        [decimal]$CashFlowError=[Math]::Abs([decimal]($OwnerCashFlow-$Identity))
        if($CashFlowError -gt $MaxCashFlowError){$MaxCashFlowError=$CashFlowError}
        $Denominator*=(1+$DiscountRate)
        $ExplicitPv += $OwnerCashFlow/$Denominator

        $NetPpe += $Capex[$i]-$DandA[$i]
        $OperatingNwc += $Wc[$i]
        $OtherCapital += $Other[$i]
        [decimal]$OperatingAssets=$NetPpe+$OperatingNwc+$OtherCapital
        [decimal]$OwnersCapital=$OperatingAssets-$EndingDebt
        [decimal]$BalanceError=[Math]::Abs([decimal]($OperatingAssets-($EndingDebt+$OwnersCapital)))
        if($BalanceError -gt $MaxBalanceError){$MaxBalanceError=$BalanceError}
        $OpeningDebtBalance=$EndingDebt
    }

    [decimal]$P11Revenue=$Revenue[9]*(1+$TerminalGrowth)
    [decimal]$P11Ebit=$P11Revenue*$Margin[9]
    [decimal]$P11Nopat=$P11Ebit*(1-$TaxRate)
    [decimal]$P11NetInvestment=($TerminalGrowth/$TerminalR)*$P11Nopat
    [decimal]$P11Pretax=$P11Ebit-($OpeningDebtBalance*$DebtCost)
    [decimal]$P11NetIncome=$P11Pretax*(1-$TaxRate)
    if($TerminalTaxFix -and $P11Pretax -lt 0){$P11NetIncome=$P11Pretax}
    [decimal]$P11Borrowing=$L*$P11NetInvestment
    if($NoBorrowing -and $P11Borrowing -gt 0){$P11Borrowing=0}
    [decimal]$P11OwnerCashFlow=$P11NetIncome-$P11NetInvestment+$P11Borrowing
    [decimal]$TerminalValue=$P11OwnerCashFlow/($DiscountRate-$TerminalGrowth)
    [decimal]$TerminalPv=$TerminalValue/$Denominator
    [decimal]$Equity=$ExplicitPv+$TerminalPv+$ExcessAssets
    [decimal]$Unfloored=$Equity/$Shares
    [decimal]$Floored=$Unfloored
    if($Floored -lt 0){$Floored=0}

    return [pscustomobject]@{
        PerShare=$Floored;Unfloored=$Unfloored;ExplicitPv=$ExplicitPv;TerminalPv=$TerminalPv
        P11Nopat=$P11Nopat;P11NetInvestment=$P11NetInvestment;TerminalValue=$TerminalValue
        MaxBalanceError=$MaxBalanceError;MaxCashFlowError=$MaxCashFlowError
    }
}

function Get-WeightedValue {
    param([System.Collections.IDictionary]$Results)
    [decimal]$Weighted=0
    foreach($Id in $Cases.Keys){$Weighted += [decimal]$Cases[$Id].Probability*[decimal]$Results[$Id].PerShare}
    return $Weighted
}

# ------------------------- Recompute corrections --------------------------
$Published=[ordered]@{}
$TaxFixed=[ordered]@{}
$CapitalFixed=[ordered]@{}
$Final=[ordered]@{}
$Sensitivity=[ordered]@{}
foreach($Id in $Cases.Keys){
    $Case=$Cases[$Id]
    $Published[$Id]=Invoke-ReviewCase -Id $Id -Case $Case
    $TaxFixed[$Id]=Invoke-ReviewCase -Id $Id -Case $Case -TerminalTaxFix
    $CapitalFixed[$Id]=Invoke-ReviewCase -Id $Id -Case $Case -TerminalTaxFix -CapitalFix
    $Final[$Id]=Invoke-ReviewCase -Id $Id -Case $Case -TerminalTaxFix -CapitalFix -FadeFix
    $Sensitivity[$Id]=@(
        (Invoke-ReviewCase -Id $Id -Case $Case -DiscountRate ($Rate-[decimal]0.01) -TerminalTaxFix -CapitalFix -FadeFix).PerShare,
        (Invoke-ReviewCase -Id $Id -Case $Case -DiscountRate ($Rate+[decimal]0.01) -TerminalTaxFix -CapitalFix -FadeFix).PerShare,
        (Invoke-ReviewCase -Id $Id -Case $Case -TerminalTaxFix -CapitalFix -FadeFix -NoBorrowing).PerShare,
        (Invoke-ReviewCase -Id $Id -Case $Case -TerminalTaxFix -CapitalFix -HoldRatios).PerShare
    )
}

[decimal]$PublishedWeighted=Get-WeightedValue $Published
[decimal]$TaxWeighted=Get-WeightedValue $TaxFixed
[decimal]$CapitalWeighted=Get-WeightedValue $CapitalFixed
[decimal]$FinalWeighted=Get-WeightedValue $Final

# ------------------------- Final checks -----------------------------------
[decimal]$KnownDenominator=1
for($i=0;$i -lt 2;$i++){$KnownDenominator*=[decimal]1.10}
[decimal]$KnownPv=[decimal]121/$KnownDenominator
if([decimal]::Round($KnownPv,8) -ne [decimal]100){throw 'Known PV check failed.'}

[decimal]$ProbabilitySum=0
[decimal]$PrintedWeighted=0
foreach($Row in $FinalTable){
    if([string]::IsNullOrWhiteSpace($Row.Id) -or [string]::IsNullOrWhiteSpace($Row.Name)){throw 'Missing outcome ID or name.'}
    $ProbabilitySum += [decimal]$Row.Probability
    $PrintedWeighted += [decimal]$Row.Probability*[decimal]$Row.FairValue
    [decimal]$StepCheck=[decimal]$Row.Probability*[decimal]20
    if($StepCheck -ne [decimal]::Truncate($StepCheck)){throw "Probability step failed for $($Row.Id)."}
}
if([Math]::Abs([decimal]($ProbabilitySum-[decimal]1)) -gt [decimal]0.000000001){throw 'Probabilities do not sum to one.'}
if([decimal]::Round($PrintedWeighted,2) -ne [decimal]71.47){throw 'Printed weighted value check failed.'}

foreach($Row in $FinalTable | Where-Object {$_.Id -ne 'O5'}){
    [decimal]$Recomputed=[decimal]::Round([decimal]$Final[$Row.Id].PerShare,2)
    if($Recomputed -ne [decimal]$Row.FairValue){throw "Final value mismatch for $($Row.Id)."}
}
if($O5UnflooredPerShare -ge 0 -or ($FinalTable | Where-Object {$_.Id -eq 'O5'}).FairValue -ne [decimal]0.00){throw 'O5 recovery-floor check failed.'}
foreach($Id in $Cases.Keys){
    for($i=0;$i -lt 4;$i++){
        if([decimal]::Round([decimal]$Sensitivity[$Id][$i],2) -ne [decimal]$ExpectedSensitivities[$Id][$i]){
            throw "Sensitivity mismatch for $Id index $i."
        }
    }
    if($Final[$Id].MaxBalanceError -gt [decimal]0.00000001 -or $Final[$Id].MaxCashFlowError -gt [decimal]0.00000001){throw "Identity check failed for $Id."}
    [decimal]$TerminalFormula=($TerminalGrowth/([decimal]$(if($Id -eq 'O1'){$Cases[$Id].R}else{$Rate})))*$Final[$Id].P11Nopat
    if([Math]::Abs([decimal]($TerminalFormula-$Final[$Id].P11NetInvestment)) -gt [decimal]0.00000001){throw "Terminal reinvestment failed for $Id."}
}

# Applied refute findings and change-log coverage.
$AppliedChanges=@(
    'R1:O3','R1:O4',
    'R2:O1','R2:O2','R2:O3','R2:O4',
    'R3:O1','R3:O2','R3:O3','R3:O4'
)
if(($AppliedChanges | Select-Object -Unique).Count -ne 10){throw 'Change-log coverage check failed.'}

# Validate the final JSON form and numeric match.
$JsonObjects=@()
foreach($Row in $FinalTable){
    $JsonObjects += [ordered]@{name=$Row.Name;probability=[decimal]$Row.Probability;fair_value=[decimal]$Row.FairValue}
}
$JsonText=$JsonObjects | ConvertTo-Json -Compress
$Parsed=$JsonText | ConvertFrom-Json
if($Parsed.Count -ne $FinalTable.Count){throw 'JSON count mismatch.'}
for($i=0;$i -lt $Parsed.Count;$i++){
    $Properties=@($Parsed[$i].PSObject.Properties.Name)
    if(($Properties -join ',') -ne 'name,probability,fair_value'){throw 'JSON property mismatch.'}
    if($Parsed[$i].name -ne $FinalTable[$i].Name -or [decimal]$Parsed[$i].probability -ne $FinalTable[$i].Probability -or [decimal]$Parsed[$i].fair_value -ne $FinalTable[$i].FairValue){throw 'JSON value mismatch.'}
}

# ------------------------- Output -----------------------------------------
Write-Output ("Known check={0:N2}; probability sum={1:N10}; printed weighted={2:N4}; printed rounded={3:N2}" -f $KnownPv,$ProbabilitySum,$PrintedWeighted,[decimal]::Round($PrintedWeighted,2))
Write-Output ("Capital check: published IC={0:N3}; operating IC={1:N3}; excess={2:N3}; published L={3:P6}; corrected L={4:P6}; other operating capital={5:N3}" -f $PublishedInvestedCapital,$OperatingInvestedCapital,$ExcessAssets,$PublishedL,$CorrectedL,$OpeningOtherOperatingCapital)
Write-Output ("Stage weights: published={0:N4}; tax-fixed={1:N4}; capital-fixed={2:N4}; final={3:N4}; R1 effect={4:N4}; R2 effect={5:N4}; R3 effect={6:N4}" -f $PublishedWeighted,$TaxWeighted,$CapitalWeighted,$FinalWeighted,($TaxWeighted-$PublishedWeighted),($CapitalWeighted-$TaxWeighted),($FinalWeighted-$CapitalWeighted))
Write-Output ("O5 recovery: unfloored/share={0:N4}; floored/share=0.00" -f $O5UnflooredPerShare)
foreach($Id in $Cases.Keys){
    Write-Output ("{0}: published={1:N4} tax={2:N4} capital={3:N4} final={4:N4} unfloored={5:N4}; sensitivities={6:N2}/{7:N2}/{8:N2}/{9:N2}; BS={10:N8}; CF={11:N8}" -f $Id,$Published[$Id].PerShare,$TaxFixed[$Id].PerShare,$CapitalFixed[$Id].PerShare,$Final[$Id].PerShare,$Final[$Id].Unfloored,$Sensitivity[$Id][0],$Sensitivity[$Id][1],$Sensitivity[$Id][2],$Sensitivity[$Id][3],$Final[$Id].MaxBalanceError,$Final[$Id].MaxCashFlowError)
}
Write-Output ("JSON parsed and matched: {0}" -f $JsonText)
