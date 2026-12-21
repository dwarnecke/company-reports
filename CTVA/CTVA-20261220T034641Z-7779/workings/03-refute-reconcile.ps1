$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$Published = [ordered]@{A=9.60; B=12.11; C=7.00; D=6.29; E=0.00; F=9.17; G=8.88}
$Findings = @('F1','F2','F3','F4','F5','F9','F10')
$Consensus = @{
    AnnualSales=@(7347.0,7393.0,7589.0)
    AnnualNet=@(420.8,456.4,550.9)
    Q4Sales26=1987.0
    Q4Net26=21.3
    NineSales27=@(1855,1873,1639)
    NineNet27=@(225.2,148.7,43.86)
    ShareOfQuarter=12/92
}
$OutsidePaths=@(@(300,420,500,540,560),@(450,600,670,700,720))
$OutsideRate=.096
$OutsideGrowth=.0225
$OutsideBridge=500-239-789-400

function Display([double]$Value,[int]$Places=2){
    $Value.ToString("F$Places",[System.Globalization.CultureInfo]::InvariantCulture)
}

function Cells($Values,[int]$Places=0){
    ($Values | ForEach-Object { Display $_ $Places }) -join '/'
}

function Value-Weight($Stage){
    $Total=[decimal]0
    foreach($Id in $Stage.Cases.Keys){
        $Total+=([decimal](Display $Stage.Models[$Id].Value))*([decimal](Display $Stage.Cases[$Id].Probability))
    }
    return $Total
}

$Engine=Join-Path $PSScriptRoot '03-refute-corrected-dcf.ps1'
$Previous=& $Engine -Correction 0 -DataOnly
foreach($Id in $Published.Keys){
    if([decimal](Display $Previous.Models[$Id].Value) -ne [decimal]$Published[$Id]){throw "Unreconciled baseline $Id"}
}
$PriorPublishedWeight=Value-Weight $Previous
$Changes=@('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---:|---:|')
$Effects=@()
for($i=1;$i -le $Findings.Count;$i++){
    $Next=& $Engine -Correction $i -DataOnly
    $Finding=$Findings[$i-1]
    $NextWeighted=Value-Weight $Next
    $PriorWeighted=Value-Weight $Previous
    $Effects+="$Finding signed weighted change $($NextWeighted-$PriorWeighted), exact $($Next.Weight-$Previous.Weight)"
    foreach($Id in $Next.Cases.Keys){
        $NewProbability=Display $Next.Cases[$Id].Probability
        $NewValue=Display $Next.Models[$Id].Value
        if($Previous.Cases.Contains($Id)){
            $OldProbability=Display $Previous.Cases[$Id].Probability
            $OldValue=Display $Previous.Models[$Id].Value
        }else{
            $OldProbability='0.00'
            $OldValue='--'
        }
        if($OldProbability -ne $NewProbability -or $OldValue -ne $NewValue){
            $Changes+="| $Finding | $Id | $OldProbability -> $NewProbability | $OldValue -> $NewValue |"
        }
    }
    $Previous=$Next
}
$Final=$Previous
$FinalWeighted=Value-Weight $Final
$Json=@('[')
$Table=@('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$Number=0
foreach($Id in $Final.Cases.Keys){
    $Number++
    $Case=$Final.Cases[$Id]
    $Value=Display $Final.Models[$Id].Value
    $Probability=Display $Case.Probability
    $Comma=if($Number -lt $Final.Cases.Count){','}else{''}
    $Json+='  {"name": "'+$Case.Name+'", "probability": '+$Probability+', "fair_value": '+$Value+'}'+$Comma
    $Table+="| $Id | $($Case.Name) | $Probability | $Value |"
}
$Json+=']'
$Readback=($Json -join "`n") | ConvertFrom-Json
$ProbabilitySum=0d
$JsonWeight=0d
foreach($Row in $Readback){
    $ProbabilitySum+=[decimal]$Row.probability
    $JsonWeight+=([decimal]$Row.probability)*([decimal]$Row.fair_value)
}
if($ProbabilitySum -ne 1d -or $JsonWeight -ne $FinalWeighted -or (Display $JsonWeight) -ne (Display $Final.Weight)){
    throw 'The outcome table, full precision DCF and JSON do not agree to the cent'
}

$OutsideRebased=@(foreach($CashPath in $OutsidePaths){
    $OutsidePV=0.0
    for($i=0;$i -lt $CashPath.Count;$i++){
        $OutsidePV+=$CashPath[$i]/[math]::Pow(1+$OutsideRate,($i+1)+(12/365))
    }
    $OutsideTerminal=$CashPath[-1]*(1+$OutsideGrowth)/($OutsideRate-$OutsideGrowth)
    $OutsidePV+=$OutsideTerminal/[math]::Pow(1+$OutsideRate,$CashPath.Count+(12/365))
    Display (($OutsidePV+$OutsideBridge)/$Final.Shares)
})

$Q4Sales27=$Consensus.AnnualSales[1]-($Consensus.NineSales27 | Measure-Object -Sum).Sum
$Q4Net27=$Consensus.AnnualNet[1]-($Consensus.NineNet27 | Measure-Object -Sum).Sum
$Q4Sales28=$Consensus.AnnualSales[2]*($Q4Sales27/$Consensus.AnnualSales[1])
$Q4Net28=$Consensus.AnnualNet[2]*($Q4Net27/$Consensus.AnnualNet[1])
$SalesStub=@($Consensus.Q4Sales26,$Q4Sales27,$Q4Sales28)
$NetStub=@($Consensus.Q4Net26,$Q4Net27,$Q4Net28)
$Cons=@('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
foreach($Period in @(1,2)){
    $i=$Period-1
    $Sales=$Consensus.AnnualSales[$Period]+$Consensus.ShareOfQuarter*($SalesStub[$i]-$SalesStub[$Period])
    $NI=$Consensus.AnnualNet[$Period]+$Consensus.ShareOfQuarter*($NetStub[$i]-$NetStub[$Period])
    $Cons+="| $Period | Rebased consensus | $(Display $Sales 1) | $(Display $NI 1) | $(Display ($NI/$Final.Shares)) |"
    $WeightedSales=0.0
    $WeightedNI=0.0
    foreach($Id in $Final.Cases.Keys){
        $Probability=$Final.Cases[$Id].Probability
        if($Id -eq 'E'){
            $EstateSales=if($Period -eq 1){$Final.Models['D'].Rows[0].Sales}else{$Final.Models['E'].Sales}
            $WeightedSales+=$Probability*$EstateSales
        }else{
            $WeightedSales+=$Probability*$Final.Models[$Id].Rows[$i].Sales
            $WeightedNI+=$Probability*$Final.Models[$Id].Rows[$i].Income
        }
    }
    $Cons+="| $Period | Weighted model | $(Display $WeightedSales 1) | $(Display $WeightedNI 1) | $(Display ($WeightedNI/$Final.Shares)) |"
    $A=$Final.Models['A'].Rows[$i]
    $Cons+="| $Period | A Portfolio Renewal | $(Display $A.Sales 1) | $(Display $A.Income 1) | $(Display ($A.Income/$Final.Shares)) |"
}

$Compact=@()
foreach($Id in $Final.Cases.Keys){
    if($Id -eq 'E'){continue}
    $Compact+="`n### $Id $($Final.Cases[$Id].Name)`n"
    $Compact+='| P | Sales | Cash costs | D&A / EBIT | Interest / tax / NI | Capex / change in WC / other / investment / borrowing | WC / PP&E / intangibles / debt / common | Finite / owner / PV |'
    $Compact+='|---:|---:|---|---|---|---|---|---|'
    foreach($R in $Final.Models[$Id].Rows){
        $Compact+="| $($R.Year) | $(Display $R.Sales 0) | $(Cells @($R.CashCOGS,$R.CashSGA,$R.RD,$R.SBC)) | $(Cells @($R.DA,$R.EBIT)) | $(Cells @($R.Interest,$R.Tax,$R.Income)) | $(Cells @($R.Capex,$R.WCInvest,($R.Rights+$R.PrepayInvestment),$R.Invest,$R.Borrow)) | $(Cells @($R.WC,$R.PPE,$R.Intangibles,$R.Debt,$R.Common)) | $(Cells @($R.Finite,$R.Owner,$R.PV)) |"
    }
}
$Compact | Set-Content (Join-Path $PSScriptRoot '03-refute-06-compact-schedules.md') -Encoding utf8
$Output=@("Baseline from printed outcome values: $PriorPublishedWeight", "Final from printed outcome values: $FinalWeighted, to cent $(Display $FinalWeighted)", "Final exact-weighted model: $($Final.Weight)","Q4 revenue 2026/2027/2028 $(Cells $SalesStub 2); Q4 net income $(Cells $NetStub 2)","Outside diagnostic with aligned rate, date, growth and share count: $($OutsideRebased -join ' / ')",'')+$Effects+@('')+$Changes+@('')+$Cons+@('')+$Table+@('','```json')+$Json+@('```')
$Output | Set-Content (Join-Path $PSScriptRoot '03-refute-07-reconciliation.md') -Encoding utf8
$Output
