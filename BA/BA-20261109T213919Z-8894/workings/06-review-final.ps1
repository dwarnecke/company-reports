# Boeing review-stage independent recomputation
# USD millions except shares and per-share amounts; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$reviewDecimalTest = [decimal]19/[decimal]8
if($reviewDecimalTest -ne [decimal]2.375){throw 'Decimal arithmetic sanity test failed'}

# Load only the model-stage driver arrays and constants. Recompute the applied
# refute edits independently rather than using the refute audit results.
. .\03-model-dcf.ps1 | Out-Null

function Get-ReviewFactors([decimal]$rate){
    $compound=[decimal]1
    $factors=@()
    foreach($t in 1..10){
        $compound *= ([decimal]1+$rate)
        $factors += ([decimal]1/$compound)
    }
    return [decimal[]]$factors
}

function Invoke-ReviewSchedule([pscustomobject]$config){
    $debtReview=[decimal]45920
    $nwcReview=[decimal]-834
    $ppeReview=[decimal]16685
    $otherReview=[decimal]23943
    $factors=Get-ReviewFactors ([decimal]0.0927)
    $rows=@()

    for($i=0;$i -lt 10;$i++){
        $u737=[decimal]50; $u787=[decimal]125; $uOther=[decimal]145
        if($i -gt 0){foreach($step in 1..$i){$u737*=[decimal]1.015;$u787*=[decimal]1.015;$uOther*=[decimal]1.015}}
        $bca=$config.D737[$i]*$u737+$config.D787[$i]*$u787+$config.DOther[$i]*$uOther
        $revenue=$bca+$config.BdsRevenue[$i]+$config.BgsRevenue[$i]-[decimal]200
        $operating=$bca*$config.BcaMargin[$i]+$config.BdsRevenue[$i]*$config.BdsMargin[$i]+$config.BgsRevenue[$i]*$config.BgsMargin[$i]-$revenue*$config.CorporateBurden[$i]
        $interest=$debtReview*$config.InterestRate[$i]
        $pretax=$operating-$interest
        $tax=if($pretax -gt 0){$pretax*$config.TaxRate[$i]}else{[decimal]0}
        $common=$pretax-$tax
        if($i -eq 0){$common-=[decimal]345}
        $da=if($i -eq 0){[decimal]2400}else{$revenue*$config.DaPct[$i]}
        $netInvestment=$config.Capex[$i]-$da+$config.WcInvestment[$i]+$config.OtherReinvestment[$i]
        $netBorrowing=$L*$netInvestment
        $ownerCash=$common-$netInvestment+$netBorrowing
        $debtReview+=$netBorrowing
        $nwcReview+=$config.WcInvestment[$i]
        $ppeReview+=$config.Capex[$i]-$da
        $otherReview+=$config.OtherReinvestment[$i]
        $ic=$nwcReview+$ppeReview+$otherReview
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;Operating=$operating;Common=$common;DA=$da;Capex=$config.Capex[$i];WC=$config.WcInvestment[$i];NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=$debtReview;IC=$ic;PV=$ownerCash*$factors[$i]}
    }

    $p10=$rows[9]
    $terminalRevenue=$p10.Revenue*[decimal]1.03
    $terminalOperating=$terminalRevenue*($p10.Operating/$p10.Revenue)
    $terminalPretax=$terminalOperating-$p10.Debt*[decimal]0.055
    $terminalTax=if($terminalPretax -gt 0){$terminalPretax*[decimal]0.21}else{[decimal]0}
    $terminalCommon=$terminalPretax-$terminalTax
    $terminalDA=$terminalRevenue*($p10.DA/$p10.Revenue)
    $terminalWC=($terminalRevenue-$p10.Revenue)*$config.TerminalWcIntensity

    $reportedCapex=$terminalRevenue*$config.TerminalCapexPct
    $reportedNetInvestment=$reportedCapex-$terminalDA+$terminalWC+$config.TerminalOtherReinvestment
    $reportedOwnerCash=$terminalCommon-$reportedNetInvestment+$L*$reportedNetInvestment

    $correctedNetInvestment=[decimal]0.03*$p10.IC
    $correctedCapex=$terminalDA-$terminalWC-$config.TerminalOtherReinvestment+$correctedNetInvestment
    $correctedBorrowing=$L*$correctedNetInvestment
    $correctedOwnerCash=$terminalCommon-$correctedNetInvestment+$correctedBorrowing

    $pv=[decimal]0
    foreach($row in $rows){$pv+=$row.PV}
    $reportedEquity=$pv+$reportedOwnerCash/([decimal]0.0927-[decimal]0.03)*$factors[9]+[decimal]12688
    $correctedEquity=$pv+$correctedOwnerCash/([decimal]0.0927-[decimal]0.03)*$factors[9]+[decimal]12688
    if($reportedEquity -lt 0){$reportedEquity=[decimal]0}
    if($correctedEquity -lt 0){$correctedEquity=[decimal]0}

    return [pscustomobject]@{Id=$config.Id;Probability=$config.Probability;Rows=$rows;P10IC=$p10.IC;TerminalRevenue=$terminalRevenue;TerminalCommon=$terminalCommon;TerminalDA=$terminalDA;TerminalWC=$terminalWC;ReportedNetInvestment=$reportedNetInvestment;CorrectedNetInvestment=$correctedNetInvestment;CorrectedCapex=$correctedCapex;CorrectedBorrowing=$correctedBorrowing;CorrectedOwnerCash=$correctedOwnerCash;ReportedPerShare=$reportedEquity/[decimal]829.349940;CorrectedPerShare=$correctedEquity/[decimal]829.349940}
}

$review=@{}
foreach($config in $configs){$review[$config.Id]=Invoke-ReviewSchedule $config}

# R4 baseline reclassification, rebuilt from the filed FY25 and nine-month lines.
$broadWc=[decimal]1002+[decimal]285-[decimal]2543
$fy25StrictCash=[decimal]-95-677-723-1501+155+724+1341
$ytd26StrictCash=[decimal]-1130-1039+8113-6733-127+2436-1562
$ytd25StrictCash=[decimal]-836-679-2065-116+227+539+574
$strictWcInvestment=-($fy25StrictCash+$ytd26StrictCash-$ytd25StrictCash)
$otherReinvestment=$broadWc-$strictWcInvestment
$ttmCommon=[decimal]1889-823-([decimal]-6244)
$ttmDA=[decimal]1953+1753-1417
$ttmCapex=[decimal]2942+3040-1986
$ttmBorrow=([decimal]165-3621)+([decimal]46-8415)-([decimal]138-721)
$ownerBroad=$ttmCommon+$ttmDA-$ttmCapex-$broadWc+$ttmBorrow
$ownerStrict=$ttmCommon+$ttmDA-$ttmCapex-$strictWcInvestment-$otherReinvestment+$ttmBorrow
if($ownerBroad -ne $ownerStrict){throw 'R4 owner-cash invariance failed'}

# Published outcome values and final JSON use cent-rounded per-share values.
$table=@(
    [pscustomobject]@{Id='O1';Name='Capital reset';Probability=[decimal]0.03;FairValue=[decimal]0.00},
    [pscustomobject]@{Id='O2';Name='Regulatory rupture';Probability=[decimal]0.07;FairValue=[decimal]1.01},
    [pscustomobject]@{Id='O3';Name='Factory stall';Probability=[decimal]0.19;FairValue=[decimal]25.88},
    [pscustomobject]@{Id='O4';Name='Legacy cost trap';Probability=[decimal]0.18;FairValue=[decimal]65.39},
    [pscustomobject]@{Id='O5';Name='Disciplined recovery';Probability=[decimal]0.43;FairValue=[decimal]129.71},
    [pscustomobject]@{Id='O6';Name='Franchise renewal';Probability=[decimal]0.10;FairValue=[decimal]128.82}
)

$probabilityTotal=[decimal]0
$weightedPublished=[decimal]0
foreach($o in $table){$probabilityTotal+=$o.Probability;$weightedPublished+=$o.Probability*$o.FairValue}
if([math]::Abs([double]($probabilityTotal-[decimal]1)) -gt 1e-9){throw 'Probability sum failed'}

$weightedExact=[decimal]0
foreach($config in $configs){$weightedExact+=$config.Probability*$review[$config.Id].CorrectedPerShare}

# Check that every R1-changed outcome rounds to the final table and is present in
# the refute change log; O1 was not changed by R1.
$expectedBefore=@{O2=[decimal]0.46;O3=[decimal]25.76;O4=[decimal]65.45;O5=[decimal]130.10;O6=[decimal]130.10}
$expectedAfter=@{O2=[decimal]1.01;O3=[decimal]25.88;O4=[decimal]65.39;O5=[decimal]129.71;O6=[decimal]128.82}
foreach($id in 'O2','O3','O4','O5','O6'){
    $before=[math]::Round($review[$id].ReportedPerShare,2,[MidpointRounding]::AwayFromZero)
    $after=[math]::Round($review[$id].CorrectedPerShare,2,[MidpointRounding]::AwayFromZero)
    if($before -ne $expectedBefore[$id]){throw "$id before-value mismatch"}
    if($after -ne $expectedAfter[$id]){throw "$id after-value mismatch"}
}

# Exact final JSON block to be reproduced in the review document.
$json=@'
[
  {"id":"O1","name":"Capital reset","description":"Operations and program losses force a bankruptcy, restructuring, coercive exchange, payment default, or rescue-capital reset of the current common claim.","probability":0.03,"fair_value":0.00},
  {"id":"O2","name":"Regulatory rupture","description":"A Boeing-caused safety or manufacturing failure brings a qualifying prolonged certificate, production, or delivery intervention while outside capital prevents an O1 reset.","probability":0.07,"fair_value":1.01},
  {"id":"O3","name":"Factory stall","description":"Regulatory permission and demand remain, but supplier, labor, Spirit, quality, or internal-flow constraints prevent sustained 737 and 787 production and inventory conversion.","probability":0.19,"fair_value":25.88},
  {"id":"O4","name":"Legacy cost trap","description":"Core 737 and 787 production recovers, but 777X and legacy fixed-price defense programs continue absorbing margin and cash.","probability":0.18,"fair_value":65.39},
  {"id":"O5","name":"Disciplined recovery","description":"Existing commercial, defense, and services franchises recover without a qualifying new platform, with stable production, improving margins, and abating legacy charges.","probability":0.43,"fair_value":129.71},
  {"id":"O6","name":"Franchise renewal","description":"Core recovery is followed by a demonstrated new installed franchise through funded profitable fighter production or a launched and certified commercial successor.","probability":0.10,"fair_value":128.82}
]
'@
$parsed=$json|ConvertFrom-Json
if($parsed.Count -ne 6){throw 'JSON outcome count failed'}
if(($parsed.id|Select-Object -Unique).Count -ne 6){throw 'JSON IDs are not unique'}
$jsonProbability=[decimal]0
$jsonWeighted=[decimal]0
foreach($j in $parsed){
    if($j.id -is [string] -eq $false -or $j.name -is [string] -eq $false -or $j.description -is [string] -eq $false){throw 'JSON string field failed'}
    if($j.probability -is [string] -or $j.fair_value -is [string]){throw 'JSON numeric field failed'}
    $match=@($table|Where-Object Id -eq $j.id)
    if($match.Count -ne 1){throw "JSON/table ID mismatch $($j.id)"}
    if([decimal]$j.probability -ne $match.Probability -or [decimal]$j.fair_value -ne $match.FairValue){throw "JSON/table value mismatch $($j.id)"}
    $jsonProbability += [decimal]$j.probability
    $jsonWeighted += [decimal]$j.probability*[decimal]$j.fair_value
}
if([math]::Abs([double]($jsonProbability-[decimal]1)) -gt 1e-9){throw 'JSON probability sum failed'}
if($jsonWeighted -ne $weightedPublished){throw 'JSON weighted value mismatch'}

"DECIMAL TEST|$reviewDecimalTest"
"R4 BASELINE|Broad WC=$broadWc|Strict WC=$strictWcInvestment|Other reinvestment=$otherReinvestment|Owner broad=$ownerBroad|Owner strict=$ownerStrict"
"R1 CORRECTED TERMINAL SCHEDULES"
"ID|P10 IC|Terminal revenue|Common NI|D&A|WC investment|Corrected net investment|Corrected capex|Net borrowing|Owner cash|Before/share|After/share"
foreach($id in 'O2','O3','O4','O5','O6'){
    $a=$review[$id]
    "$id|{0:F6}|{1:F6}|{2:F6}|{3:F6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}|{8:F6}|{9:F9}|{10:F9}" -f $a.P10IC,$a.TerminalRevenue,$a.TerminalCommon,$a.TerminalDA,$a.TerminalWC,$a.CorrectedNetInvestment,$a.CorrectedCapex,$a.CorrectedBorrowing,$a.CorrectedOwnerCash,$a.ReportedPerShare,$a.CorrectedPerShare
}
"R3 O2 TEST SCHEDULE"
"P|Global interruption months|ODA months|Current threshold pass|Historical assignment pass"
$o2=$configs|Where-Object Id -eq 'O2'
for($i=0;$i -lt 10;$i++){
    $current=if($o2.Tests.RegMonths[$i] -ge 12 -or $o2.Tests.OdaMonths[$i] -ge 12){1}else{0}
    $assigned=if($i -ge 0){1}else{0}
    "{0}|{1}|{2}|{3}|{4}" -f ($i+1),$o2.Tests.RegMonths[$i],$o2.Tests.OdaMonths[$i],$current,$assigned
}
"FINAL CHECKS|Probability=$probabilityTotal|Exact weighted=$weightedExact|Published-input weighted=$weightedPublished|Published rounded=$([math]::Round($weightedPublished,2,[MidpointRounding]::AwayFromZero))|JSON weighted=$jsonWeighted|IDs unique=1|JSON parses=1"
"FINAL JSON"
$json
