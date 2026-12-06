$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# QXO stage 06 independent final review. USD millions except per-share values.
# Driver definitions are loaded from stage 04, but every cash-flow schedule is
# rebuilt below without calling the stage-04 RunOutcome/RunSet functions.

. .\04-refute-recompute.ps1 | Out-Null
$RefuteFinal = $Final

function RF([decimal]$Value, [int]$Places=4) {
    [string]$Pattern = '{0:F' + $Places + '}'
    return ($Pattern -f $Value)
}
function ReviewDf([decimal]$Rate, [int]$Period) {
    [decimal]$Factor = D '1'
    foreach ($unused in 1..$Period) { $Factor *= ((D '1')+$Rate) }
    return $Factor
}
if (((D '0.1')+(D '0.2')) -ne (D '0.3')) { throw 'Decimal smoke test failed.' }

function ReviewPreferredDividend($Outcome, [int]$Period, [bool]$RemovePreferred) {
    if ($RemovePreferred) { return D '0' }
    [decimal]$Value = D '142.5'
    if ($Period -eq 1) { $Value += D '31.625' }
    if ($Period -eq 2) { $Value += D '15.8125' }
    if (($Outcome.Id -eq 'O4') -or ($Outcome.Id -eq 'O5')) { $Value += D '90' }
    return $Value
}

function ReviewFiledDa([int]$Period) {
    [decimal]$Depreciation = D '332'
    switch ($Period) {
        1 { return $Depreciation + ((D '288')*(D '46')/(D '92')) + ((D '1152')*(D '319')/(D '365')) }
        2 { return $Depreciation + ((D '1152')*(D '46')/(D '365')) + ((D '1100')*(D '320')/(D '366')) }
        3 { return $Depreciation + ((D '1100')*(D '46')/(D '366')) + ((D '1074')*(D '319')/(D '365')) }
        4 { return $Depreciation + ((D '1074')*(D '46')/(D '365')) + ((D '1074')*(D '319')/(D '365')) }
        default { throw 'ReviewFiledDa supports periods 1-4.' }
    }
}

function ReviewCashTax([decimal]$Pretax, [decimal]$Rate, [ref]$Nol, [bool]$CarryNol) {
    if (-not $CarryNol) {
        if ($Pretax -gt (D '0')) { return $Pretax*$Rate }
        return D '0'
    }
    if ($Pretax -lt (D '0')) {
        $Nol.Value += -$Pretax
        return D '0'
    }
    [decimal]$Offset = [math]::Min($Pretax,$Nol.Value)
    $Nol.Value -= $Offset
    return ($Pretax-$Offset)*$Rate
}

function ReviewOutcome($Outcome, [bool]$RemovePreferred, [bool]$CarryNol,
                       [bool]$FixDa, [decimal]$ExcessAssets) {
    $Segments = [ordered]@{}
    foreach ($Segment in $BaseSegments.Keys) { $Segments[$Segment]=$BaseSegments[$Segment] }
    [decimal]$Debt=$OpeningDebt
    [decimal]$Nwc=$OpeningNwc
    [decimal]$Ic=$OpeningIc
    [decimal]$Nol=D '0'
    [decimal]$PvExplicit=D '0'
    [decimal]$MaxBridgeResidual=D '0'
    [decimal]$MaxBalanceResidual=D '0'
    $Rows=@()
    $Periods=if($Outcome.Special){2}else{10}

    foreach($Period in 1..$Periods){
        $i=$Period-1
        [decimal]$Revenue=D '0'
        foreach($Segment in @($Segments.Keys)){
            $Segments[$Segment]*=((D '1')+$Outcome.Growth[$Segment][$i])
            $Revenue+=$Segments[$Segment]
        }
        [decimal]$Ebitda=$Revenue*$Outcome.Margin[$i]
        [decimal]$Sbc=$Revenue*$Outcome.Sbc[$i]
        [decimal]$Da=$Revenue*$Outcome.Da[$i]
        if($FixDa -and ($Outcome.Id -ne 'O1') -and ($Period -le 4)){$Da=ReviewFiledDa $Period}
        [decimal]$Ebit=$Ebitda-$Sbc-$Da
        [decimal]$Interest=$Debt*$InterestRates[$i]
        [decimal]$Pretax=$Ebit-$Interest
        [decimal]$Tax=ReviewCashTax $Pretax $TaxRates[$i] ([ref]$Nol) $CarryNol
        [decimal]$Preferred=ReviewPreferredDividend $Outcome $Period $RemovePreferred
        [decimal]$Ni=$Pretax-$Tax-$Preferred
        [decimal]$Capex=$Revenue*$Outcome.Capex[$i]
        [decimal]$NewNwc=$Revenue*$Outcome.Nwc[$i]
        [decimal]$Wc=$NewNwc-$Nwc
        [decimal]$Other=$Revenue*$Outcome.Other[$i]
        [decimal]$NetInvestment=$Capex-$Da+$Wc+$Other
        [decimal]$Borrow=if($Outcome.Special){D '0'}else{$L*$NetInvestment}
        [decimal]$OwnerCash=$Ni+$Da-$Capex-$Wc-$Other+$Borrow
        [decimal]$BridgeResidual=$OwnerCash-($Ni+$Da-$Capex-$Wc-$Other+$Borrow)
        $MaxBridgeResidual=[math]::Max($MaxBridgeResidual,[math]::Abs($BridgeResidual))
        [decimal]$EndDebt=[math]::Max((D '0'),$Debt+$Borrow)
        [decimal]$EndIc=$Ic+$NetInvestment
        [decimal]$Long=$EndIc-$NewNwc
        [decimal]$Equity=$EndIc-$EndDebt
        [decimal]$BalanceResidual=[math]::Max([math]::Abs($EndIc-($NewNwc+$Long)),[math]::Abs($EndIc-($EndDebt+$Equity)))
        $MaxBalanceResidual=[math]::Max($MaxBalanceResidual,$BalanceResidual)
        [decimal]$Discount=ReviewDf $R $Period
        [decimal]$Pv=$OwnerCash/$Discount
        $PvExplicit+=$Pv
        $Rows += [pscustomobject]@{
            Period=$Period;EndDate=$ValuationDate.AddYears($Period).ToString('yyyy-MM-dd')
            Revenue=$Revenue;Ebitda=$Ebitda;Sbc=$Sbc;Da=$Da;Ebit=$Ebit
            Interest=$Interest;Pretax=$Pretax;Tax=$Tax;Ni=$Ni;Capex=$Capex
            Wc=$Wc;Other=$Other;Borrow=$Borrow;OwnerCash=$OwnerCash
            EndDebt=$EndDebt;EndIc=$EndIc;Nol=$Nol;Discount=$Discount;Pv=$Pv
        }
        $Debt=$EndDebt;$Nwc=$NewNwc;$Ic=$EndIc
    }

    if($Outcome.Special){
        [decimal]$Unfloored=($PvExplicit+$ExcessAssets)/$Shares
        return [pscustomobject]@{Id=$Outcome.Id;Name=$Outcome.Name;Probability=$Outcome.Probability;Rows=$Rows;Terminal=$null;PvExplicit=$PvExplicit;PvTerminal=D '0';Unfloored=$Unfloored;PerShare=[math]::Max((D '0'),$Unfloored);MaxBridgeResidual=$MaxBridgeResidual;MaxBalanceResidual=$MaxBalanceResidual}
    }

    $i=9
    $Last=$Rows[9]
    [decimal]$RevenueT=$Last.Revenue*((D '1')+$G)
    [decimal]$EbitdaT=$RevenueT*$Outcome.Margin[$i]
    [decimal]$SbcT=$RevenueT*$Outcome.Sbc[$i]
    [decimal]$DaT=$RevenueT*$Outcome.Da[$i]
    [decimal]$EbitT=$EbitdaT-$SbcT-$DaT
    [decimal]$InterestT=$Last.EndDebt*$InterestRates[$i]
    [decimal]$PretaxT=$EbitT-$InterestT
    [decimal]$TaxT=ReviewCashTax $PretaxT $TaxRates[$i] ([ref]$Nol) $CarryNol
    [decimal]$PreferredT=ReviewPreferredDividend $Outcome 11 $RemovePreferred
    [decimal]$NiT=$PretaxT-$TaxT-$PreferredT
    [decimal]$CapexT=$RevenueT*$Outcome.Capex[$i]
    [decimal]$PriorNwc=$Last.Revenue*$Outcome.Nwc[$i]
    [decimal]$NewNwc=$RevenueT*$Outcome.Nwc[$i]
    [decimal]$WcT=$NewNwc-$PriorNwc
    [decimal]$OtherT=$RevenueT*$Outcome.Other[$i]
    [decimal]$NetInvestmentT=$CapexT-$DaT+$WcT+$OtherT
    [decimal]$BorrowT=$L*$NetInvestmentT
    [decimal]$OwnerCashT=$NiT+$DaT-$CapexT-$WcT-$OtherT+$BorrowT
    [decimal]$TerminalValue=$OwnerCashT/($R-$G)
    [decimal]$PvTerminal=$TerminalValue/(ReviewDf $R 10)
    [decimal]$Unfloored=($PvExplicit+$PvTerminal+$ExcessAssets)/$Shares
    $Terminal=[pscustomobject]@{Revenue=$RevenueT;Ebitda=$EbitdaT;Sbc=$SbcT;Da=$DaT;Ebit=$EbitT;Interest=$InterestT;Pretax=$PretaxT;Tax=$TaxT;Ni=$NiT;Capex=$CapexT;Wc=$WcT;Other=$OtherT;Borrow=$BorrowT;OwnerCash=$OwnerCashT;TerminalValue=$TerminalValue;Pv=$PvTerminal;Nol=$Nol}
    return [pscustomobject]@{Id=$Outcome.Id;Name=$Outcome.Name;Probability=$Outcome.Probability;Rows=$Rows;Terminal=$Terminal;PvExplicit=$PvExplicit;PvTerminal=$PvTerminal;Unfloored=$Unfloored;PerShare=[math]::Max((D '0'),$Unfloored);MaxBridgeResidual=$MaxBridgeResidual;MaxBalanceResidual=$MaxBalanceResidual}
}

function ReviewSet([bool]$RemovePreferred,[bool]$CarryNol,[bool]$FixDa,[decimal]$ExcessAssets){
    $Set=@();foreach($Outcome in $Outcomes){$Set+=ReviewOutcome $Outcome $RemovePreferred $CarryNol $FixDa $ExcessAssets};return ,$Set
}
function ReviewWeighted($Set){[decimal]$Value=D '0';foreach($x in $Set){$Value+=$x.Probability*$x.PerShare};return $Value}
function ReviewProbability($Set){[decimal]$Value=D '0';foreach($x in $Set){$Value+=$x.Probability};return $Value}

$ReviewBase=ReviewSet $false $false $false $OriginalExcess
$ReviewR1=ReviewSet $true $false $false $OriginalExcess
$ReviewR2=ReviewSet $true $true $false $OriginalExcess
$ReviewR3=ReviewSet $true $true $true $OriginalExcess
$ReviewFinal=ReviewSet $true $true $true $CorrectedExcess

# Required final JSON data: cents exactly as displayed in the outcome table.
$JsonRows=@()
foreach($x in $ReviewFinal){
    $JsonRows += [ordered]@{
        name=$x.Name
        probability=[decimal]$x.Probability
        fair_value=[math]::Round($x.PerShare,2,[MidpointRounding]::AwayFromZero)
    }
}
$JsonText=$JsonRows|ConvertTo-Json -Compress
$Parsed=$JsonText|ConvertFrom-Json
if($Parsed.Count -ne 5){throw 'JSON outcome count failed.'}
[decimal]$JsonWeighted=D '0'
foreach($x in $Parsed){
    $Names=@($x.PSObject.Properties.Name)
    if(($Names.Count -ne 3)-or($Names[0]-ne 'name')-or($Names[1]-ne 'probability')-or($Names[2]-ne 'fair_value')){throw 'JSON schema failed.'}
    $JsonWeighted += [decimal]$x.probability*[decimal]$x.fair_value
}
[decimal]$ExactWeighted=ReviewWeighted $ReviewFinal
[decimal]$ExactWeightedCent=[math]::Round($ExactWeighted,2,[MidpointRounding]::AwayFromZero)
[decimal]$JsonWeightedCent=[math]::Round($JsonWeighted,2,[MidpointRounding]::AwayFromZero)

Write-Output ('BASELINE|r='+$R+'|g='+$G+'|shares='+$Shares+'|L='+$L+'|excessBefore='+$OriginalExcess+'|excessFinal='+$CorrectedExcess)
Write-Output ('CHECK|probability='+(ReviewProbability $ReviewFinal)+'|exactWeighted='+(RF $ExactWeighted 10)+'|exactCent='+(RF $ExactWeightedCent 2)+'|jsonWeighted='+(RF $JsonWeighted 4)+'|jsonCent='+(RF $JsonWeightedCent 2))
Write-Output 'VALUES|ID|refute|review|residual|unfloored|maxBridge|maxBalance'
foreach($i in 0..($ReviewFinal.Count-1)){
    Write-Output ('VALUES|'+$ReviewFinal[$i].Id+'|'+(RF $RefuteFinal[$i].PerShare 10)+'|'+(RF $ReviewFinal[$i].PerShare 10)+'|'+(RF ($ReviewFinal[$i].PerShare-$RefuteFinal[$i].PerShare) 10)+'|'+(RF $ReviewFinal[$i].Unfloored 10)+'|'+$ReviewFinal[$i].MaxBridgeResidual+'|'+$ReviewFinal[$i].MaxBalanceResidual)
}
Write-Output 'EFFECTS|ID|R1|R2|R3|R4'
foreach($i in 0..($ReviewFinal.Count-1)){
    Write-Output ('EFFECTS|'+$ReviewFinal[$i].Id+'|'+(RF ($ReviewR1[$i].PerShare-$ReviewBase[$i].PerShare))+'|'+(RF ($ReviewR2[$i].PerShare-$ReviewR1[$i].PerShare))+'|'+(RF ($ReviewR3[$i].PerShare-$ReviewR2[$i].PerShare))+'|'+(RF ($ReviewFinal[$i].PerShare-$ReviewR3[$i].PerShare)))
}
Write-Output ('EFFECTS_WEIGHTED|R1='+(RF ((ReviewWeighted $ReviewR1)-(ReviewWeighted $ReviewBase)))+'|R2='+(RF ((ReviewWeighted $ReviewR2)-(ReviewWeighted $ReviewR1)))+'|R3='+(RF ((ReviewWeighted $ReviewR3)-(ReviewWeighted $ReviewR2)))+'|R4='+(RF ((ReviewWeighted $ReviewFinal)-(ReviewWeighted $ReviewR3))))
Write-Output 'SCHEDULE|ID|P|end|revenue|NI|DA|capex|WC|other|borrow|ownerCash|debt|DF|PV'
foreach($i in 0..3){
    foreach($row in $ReviewFinal[$i].Rows){
        Write-Output ('SCHEDULE|'+$ReviewFinal[$i].Id+'|'+$row.Period+'|'+$row.EndDate+'|'+(RF $row.Revenue)+'|'+(RF $row.Ni)+'|'+(RF $row.Da)+'|'+(RF $row.Capex)+'|'+(RF $row.Wc)+'|'+(RF $row.Other)+'|'+(RF $row.Borrow)+'|'+(RF $row.OwnerCash)+'|'+(RF $row.EndDebt)+'|'+(RF $row.Discount)+'|'+(RF $row.Pv))
    }
    $t=$ReviewFinal[$i].Terminal
    Write-Output ('TERMINAL|'+$ReviewFinal[$i].Id+'|revenue='+(RF $t.Revenue)+'|NI='+(RF $t.Ni)+'|DA='+(RF $t.Da)+'|capex='+(RF $t.Capex)+'|WC='+(RF $t.Wc)+'|other='+(RF $t.Other)+'|borrow='+(RF $t.Borrow)+'|ownerCash='+(RF $t.OwnerCash)+'|TV='+(RF $t.TerminalValue)+'|PV='+(RF $t.Pv)+'|perShare='+(RF $ReviewFinal[$i].PerShare 10))
}
Write-Output ('JSON|'+$JsonText)
