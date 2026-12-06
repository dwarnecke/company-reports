$ErrorActionPreference='Stop'
$null = . "$PSScriptRoot\03-model-dcf.ps1"

function N3($x){ if($null -eq $x){return ''}; return ([decimal]$x).ToString('0.000') }
function N2($x){ if($null -eq $x){return ''}; return ([decimal]$x).ToString('0.00') }
function PC1($x){ if($null -eq $x){return ''}; return (([decimal]$x)*100).ToString('0.0')+'%' }

"CONSTANTS|r=$(PC1 $R)|Treasury=$(PC1 $Treasury10Y)|ERP=$(PC1 $ImpliedERP)|sharesmm=$(N3 $SharesMM)|excess=$(N3 $ExcessAssets)|IC0=$(N3 $InvestedCapital0)|L=$(PC1 $L)|weighted=$(N2 $WeightedPerShare)"
"SUMMARY"
foreach($s in $Summary){
    "$($s.ID)|$($s.Name)|$(PC1 $s.Probability)|$(N2 $s.PerShare)|$(N2 $s.ZeroBorrowPerShare)|$(N2 $s.RateMinus100bp)|$(N2 $s.RatePlus100bp)|$(N2 $s.PreFadeRatios)|$(N3 $s.UnflooredEquity)"
}

$guideMid=(([decimal]1.944*[decimal]1.15)+([decimal]1.944*[decimal]1.25))/2
$q4Guide=$guideMid-[decimal]1.847
$remainingStub=$q4Guide*[decimal]52/[decimal]92
$year2027Fraction=[decimal]313/[decimal]365
"PERIOD1_STUB|guideMid=$(N3 $guideMid)|q4=$(N3 $q4Guide)|remaining=$(N3 $remainingStub)|fraction2027=$(PC1 $year2027Fraction)"
foreach($o in $Outcomes){
    $row=$Results[$o.Id].Rows[0]
    $fy27=($row.Revenue-$remainingStub)/$year2027Fraction
    "P1|$($o.Id)|rev=$(N3 $row.Revenue)|netmargin=$(PC1 ($row.NetIncome/$row.Revenue))|capex=$(N3 $row.Capex)|da=$(N3 $row.DA)|tax=$(N3 $row.Tax)|fy27eq=$(N3 $fy27)"
}

foreach($o in $Outcomes){
    $res=$Results[$o.Id]
    "INCOME|$($o.Id)|$($o.Name)"
    foreach($x in $res.Rows){
        "$($x.P)|$($x.End)|$(N3 $x.Covid)|$(N3 $x.RSV)|$(N3 $x.Flu)|$(N3 $x.INT)|$(N3 $x.Alt)|$(N3 $x.Other)|$(N3 $x.Revenue)|$(N3 $x.COGS)|$(N3 $x.RD)|$(N3 $x.SGA)|$(N3 $x.EBIT)|$(N3 $x.Interest)|$(N3 $x.Tax)|$(N3 $x.NetIncome)|$(N3 $x.SBC)"
    }
    "CASHBS|$($o.Id)"
    foreach($x in $res.Rows){
        "$($x.P)|$(N3 $x.NetIncome)|$(N3 $x.DA)|$(N3 $x.Capex)|$(N3 $x.WCInv)|$(N3 $x.OtherReinv)|$(N3 $x.NetBorrowing)|$(N3 $x.FCFE)|$(N3 $x.PVFCFE)|$(N3 $x.OpCash)|$(N3 $x.NWC)|$(N3 $x.FixedAssets)|$(N3 $x.InvestedCapital)|$(N3 $x.Debt)"
    }
    "TESTS|$($o.Id)"
    foreach($x in $res.Rows){
        "$($x.P)|$($x.Distress)|$($x.Melanoma)|$($x.SecondTumor)|$($x.AltApproval)|$($x.AltRecurring)|$($x.TwoYearPositive)|$($x.VaccineFranchises)|$($x.ExternalFunding)|$($x.AssignmentPass)"
    }
    if($null -ne $res.Terminal){
        $t=$res.Terminal
        "TERMINAL|$($o.Id)|rev=$(N3 $t.Revenue)|margin=$(PC1 $t.EBITMargin)|da=$(N3 $t.DA)|capex=$(N3 $t.Capex)|wc=$(N3 $t.WCInv)|other=$(N3 $t.OtherReinv)|netinv=$(N3 $t.NetInvestment)|reinv=$(PC1 $t.ReinvestmentRate)|ronic=$(PC1 $t.RONIC)|bsronic=$(PC1 $t.BalanceRONIC)|ic=$(N3 $t.InvestedCapital)|netborrow=$(N3 $t.NetBorrowing)|fcfe=$(N3 $t.FCFE)|tv=$(N3 $t.TV)|pvtv=$(N3 $t.PVTV)"
    } else {
        "TERMINAL|$($o.Id)|none; common recovery=0 judgment"
    }
}
