$ErrorActionPreference = 'Stop'

# ADNT review-stage independent rebuild of the only changed outcomes, O1 and O2.
# USD millions except per-share figures. Driver arrays are loaded from the
# refute script; all statement, cash-flow, discount and terminal formulas below
# are independently implemented for this review.

function D([string]$x) { [decimal]$x }
function R2([decimal]$x) { [math]::Round($x,2) }
if ((D '7') / (D '2') -ne (D '3.5')) { throw 'Decimal arithmetic test failed' }

$null = . .\04-refute-audit.ps1

$reviewRate=(D '.0510')+(D '.0441')
$reviewShares=D '76.1'
$reviewExcessCash=D '86'
$reviewLeverage=(D '2352')/(D '4281')
$dayWeight1=(D '322')/(D '365')
$dayWeight2=(D '43')/(D '365')
$segmentBase=@{Americas=D '7369';EMEA=D '4742';Asia=D '3148';Corp=D '-91'}

function Fiscal-Revenue($case) {
    $out=@{}
    foreach($seg in @('Americas','EMEA','Asia','Corp')) {
        $values=@();$value=$segmentBase[$seg]
        foreach($growth in $case.Growth[$seg]) {$value=$value*((D '1')+$growth);$values+=$value}
        $out[$seg]=$values
    }
    $out
}

function Stub([decimal[]]$a,[int]$i) {$a[$i]*$dayWeight1+$a[$i+1]*$dayWeight2}

function Review-DCF($case,[bool]$blendAllTiming,[bool]$rebuildTerminal) {
    $fiscal=Fiscal-Revenue $case
    $debt=D '2352';$df=D '1';$pv=D '0';$rows=@()
    for($i=0;$i -lt 10;$i++) {
        $rev=@{};foreach($seg in @('Americas','EMEA','Asia','Corp')){$rev[$seg]=Stub $fiscal[$seg] $i}
        $revenue=$rev.Americas+$rev.EMEA+$rev.Asia+$rev.Corp
        $fiscalEbitda=@();$fiscalDA=@();$fiscalCapex=@();$fiscalWC=@();$fiscalOther=@();$fiscalSBC=@();$fiscalNCI=@()
        for($j=0;$j -lt 11;$j++) {
            $fyRevenue=$fiscal.Americas[$j]+$fiscal.EMEA[$j]+$fiscal.Asia[$j]+$fiscal.Corp[$j]
            $fiscalEbitda += $fiscal.Americas[$j]*$case.Margin.Americas[$j]+$fiscal.EMEA[$j]*$case.Margin.EMEA[$j]+$fiscal.Asia[$j]*$case.Margin.Asia[$j]+$case.Corp[$j]
            $fiscalDA += $fyRevenue*$case.DA[$j];$fiscalCapex += $fyRevenue*$case.Capex[$j]
            $fiscalWC += $fyRevenue*$case.WC[$j];$fiscalOther += $fyRevenue*$case.Other[$j]
            $fiscalSBC += $fyRevenue*$case.SBC[$j];$fiscalNCI += $fiscal.Asia[$j]*$case.NCI[$j]
        }
        $ebitda=Stub $fiscalEbitda $i;$da=Stub $fiscalDA $i;$capex=Stub $fiscalCapex $i
        $wc=Stub $fiscalWC $i;$other=Stub $fiscalOther $i;$sbc=Stub $fiscalSBC $i;$nci=Stub $fiscalNCI $i
        if($blendAllTiming) {
            $interestRate=$case.InterestRate[$i]*$dayWeight1+$case.InterestRate[$i+1]*$dayWeight2
            $taxRate=$case.TaxRate[$i]*$dayWeight1+$case.TaxRate[$i+1]*$dayWeight2
            $taxFloor=$case.TaxFloor[$i]*$dayWeight1+$case.TaxFloor[$i+1]*$dayWeight2
        } else {
            $interestRate=$case.InterestRate[$i];$taxRate=$case.TaxRate[$i];$taxFloor=$case.TaxFloor[$i]
        }
        $ebit=$ebitda-$da-$sbc;$interest=$debt*$interestRate;$pretax=$ebit-$interest
        $tax=$taxFloor;if($pretax -gt 0 -and $pretax*$taxRate -gt $tax){$tax=$pretax*$taxRate}
        $ni=$pretax-$tax-$nci;$netInvestment=$capex-$da+$wc+$other;$borrowing=$reviewLeverage*$netInvestment
        $ownerCash=$ni+$da-$capex-$wc-$other+$borrowing
        $debt += $borrowing;$df *= ((D '1')+$reviewRate);$pvCash=$ownerCash/$df;$pv += $pvCash
        $rows += [pscustomobject]@{P=$i+1;EndDate=(Get-Date '2027-11-12').AddYears($i).ToString('yyyy-MM-dd');Revenue=$revenue;EBITDA=$ebitda;NI=$ni;
            NetInvestment=$netInvestment;Borrowing=$borrowing;OwnerCash=$ownerCash;PV=$pvCash;Debt=$debt;DF=$df;
            DA=$da;Capex=$capex;WC=$wc;Other=$other;SBC=$sbc;NCI=$nci;EBIT=$ebit;Interest=$interest;Tax=$tax}
    }
    $last=$rows[9];$g=$case.G
    $terminalRevenue=$last.Revenue*((D '1')+$g);$terminalEBITDA=$last.EBITDA*((D '1')+$g)
    $terminalDA=$last.DA*((D '1')+$g);$terminalCapex=$last.Capex*((D '1')+$g)
    $terminalWC=$last.WC*((D '1')+$g);$terminalOther=$last.Other*((D '1')+$g);$terminalSBC=$last.SBC*((D '1')+$g)
    $terminalNetInvestment=$terminalCapex-$terminalDA+$terminalWC+$terminalOther
    $terminalBorrowing=$reviewLeverage*$terminalNetInvestment
    if($rebuildTerminal) {
        $terminalEBIT=$terminalEBITDA-$terminalDA-$terminalSBC
        $terminalInterest=$last.Debt*$case.InterestRate[10];$terminalPretax=$terminalEBIT-$terminalInterest
        $terminalTax=$case.TaxFloor[10];if($terminalPretax -gt 0 -and $terminalPretax*$case.TaxRate[10] -gt $terminalTax){$terminalTax=$terminalPretax*$case.TaxRate[10]}
        $terminalNCI=$last.NCI*((D '1')+$g);$terminalNI=$terminalPretax-$terminalTax-$terminalNCI
    } else {$terminalNI=$last.NI*((D '1')+$g)}
    $terminalOwnerCash=$terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrowing
    $terminalValue=$terminalOwnerCash/($reviewRate-$g);$pvTerminal=$terminalValue/$last.DF
    $equity=$pv+$pvTerminal+$reviewExcessCash;if($equity -lt 0){$equity=D '0'}
    [pscustomobject]@{Rows=$rows;PVExplicit=$pv;TerminalRevenue=$terminalRevenue;TerminalNI=$terminalNI;TerminalOwnerCash=$terminalOwnerCash;
        TerminalValue=$terminalValue;PVTerminal=$pvTerminal;Equity=$equity;PerShare=$equity/$reviewShares}
}

$review=@{};$timingOnly=@{};$originalFormula=@{}
foreach($case in @($o1,$o2)) {
    $originalFormula[$case.ID]=Review-DCF $case $false $false
    $timingOnly[$case.ID]=Review-DCF $case $true $false
    $review[$case.ID]=Review-DCF $case $true $true
}

Write-Output 'CHANGED OUTCOME SCHEDULES'
foreach($id in @('O1','O2')) {
    Write-Output $id
    $review[$id].Rows | Select-Object P,EndDate,@{N='Revenue';E={R2 $_.Revenue}},@{N='EBITDA';E={R2 $_.EBITDA}},@{N='NI';E={R2 $_.NI}},
        @{N='NetInv';E={R2 $_.NetInvestment}},@{N='Borrow';E={R2 $_.Borrowing}},@{N='OwnerCash';E={R2 $_.OwnerCash}},@{N='PV';E={R2 $_.PV}},@{N='Debt';E={R2 $_.Debt}} |
        Format-Table -AutoSize | Out-String -Width 200 | Write-Output
    [pscustomobject]@{Outcome=$id;PVExplicit=R2 $review[$id].PVExplicit;TerminalRevenue=R2 $review[$id].TerminalRevenue;
        TerminalNI=R2 $review[$id].TerminalNI;TerminalOwnerCash=R2 $review[$id].TerminalOwnerCash;
        TerminalValue=R2 $review[$id].TerminalValue;PVTerminal=R2 $review[$id].PVTerminal;
        Equity=R2 $review[$id].Equity;PerShare=R2 $review[$id].PerShare} | Format-List | Out-String | Write-Output
}

Write-Output 'APPLIED FINDING REPRODUCTION'
$findingRows=@(foreach($id in @('O1','O2')) {
    [pscustomobject]@{Outcome=$id;Original=R2 $originalFormula[$id].PerShare;AfterR1=R2 $timingOnly[$id].PerShare;
        FinalAfterR2=R2 $review[$id].PerShare;R1Effect=R2 ($timingOnly[$id].PerShare-$originalFormula[$id].PerShare);
        R2Effect=R2 ($review[$id].PerShare-$timingOnly[$id].PerShare)}
})
$findingRows | Format-Table -AutoSize | Out-String -Width 160 | Write-Output

$finalOutcomes=@(
    [pscustomobject]@{ID='O1';Name='Localized renewal';Probability=D '.27';FairValue=R2 $review.O1.PerShare}
    [pscustomobject]@{ID='O2';Name='Managed stagnation';Probability=D '.48';FairValue=R2 $review.O2.PerShare}
    [pscustomobject]@{ID='O3';Name='Customer squeeze';Probability=D '.22';FairValue=D '0.00'}
    [pscustomobject]@{ID='O4';Name='Refinancing failure';Probability=D '.03';FairValue=D '0.00'}
)
$probabilitySum=($finalOutcomes | Measure-Object Probability -Sum).Sum
$weightedRounded=D '0';foreach($outcome in $finalOutcomes){$weightedRounded += $outcome.Probability*$outcome.FairValue}
$weightedExact=$o1.Probability*$review.O1.PerShare+$o2.Probability*$review.O2.PerShare
if([math]::Abs([double]($probabilitySum-(D '1'))) -gt 1e-9){throw 'Probability sum failed'}
if((R2 $weightedRounded) -ne (D '22.22') -or (R2 $weightedExact) -ne (D '22.22')){throw 'Weighted value failed'}

$jsonText=@'
[
  {"name": "Localized renewal", "probability": 0.27, "fair_value": 46.07},
  {"name": "Managed stagnation", "probability": 0.48, "fair_value": 20.38},
  {"name": "Customer squeeze", "probability": 0.22, "fair_value": 0.00},
  {"name": "Refinancing failure", "probability": 0.03, "fair_value": 0.00}
]
'@
$parsed=$jsonText | ConvertFrom-Json
if($parsed.Count -ne 4){throw 'JSON outcome count failed'}
for($i=0;$i -lt 4;$i++) {
    $keys=@($parsed[$i].PSObject.Properties.Name | Sort-Object)
    if(($keys -join ',') -ne 'fair_value,name,probability'){throw 'JSON schema failed'}
    if($parsed[$i].name -ne $finalOutcomes[$i].Name -or [decimal]$parsed[$i].probability -ne $finalOutcomes[$i].Probability -or
       [decimal]$parsed[$i].fair_value -ne $finalOutcomes[$i].FairValue){throw "JSON/table mismatch at $i"}
}

[pscustomobject]@{ProbabilitySum=$probabilitySum;WeightedFromRoundedTable=$weightedRounded;WeightedExact=$weightedExact;
    WeightedToCent=R2 $weightedExact;JsonParses=$true;JsonSchema='exact';JsonMatchesTable=$true} | Format-List | Out-String | Write-Output
Get-FileHash -Algorithm SHA256 $PSCommandPath | Format-List | Out-String | Write-Output
