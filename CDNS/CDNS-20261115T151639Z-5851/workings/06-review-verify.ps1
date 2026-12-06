Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent Review-stage reconstruction of every outcome changed by Refute.
# Monetary figures are USD millions except per-share values. Percentages are
# decimals. No model result is imported from the Refute or Compare scripts.

function DecArray([string[]]$values) {
    [decimal[]]$result=@()
    foreach($value in $values){$result += [decimal]$value}
    return $result
}

function Fade([decimal]$start,[decimal]$finish){
    [decimal[]]$result=@($start,$start,$start,$start,$start)
    foreach($step in 1..5){$result += $start+(($finish-$start)*[decimal]$step/[decimal]5)}
    return $result
}

# Decimal-arithmetic control.
[decimal]$DecimalTest=([decimal]1+[decimal]2)/[decimal]3

# Common valuation and filed balance-sheet inputs.
$ValuationDate=[datetime]'2026-11-15'
[decimal]$R=[decimal]'.0515'+[decimal]'.0441'
[decimal]$G=[decimal]'.038'
[decimal]$Shares=[decimal]'275.909'
[decimal]$ExcessAssets=[decimal]'688.213'
[decimal]$Debt=[decimal]'150'+[decimal]'498.809'+[decimal]'1984.433'
[decimal]$TotalAssets=[decimal]'12224.774'
[decimal]$TotalLiabilities=[decimal]'2466.479'+[decimal]'2883.044'
[decimal]$OperatingLiabilities=$TotalLiabilities-$Debt
[decimal]$OpeningIC=$TotalAssets-$ExcessAssets-$OperatingLiabilities
[decimal]$L=$Debt/$OpeningIC
[decimal]$OpeningWC=[decimal]'1110.591'+[decimal]'448.824'+[decimal]'342.452'-[decimal]'805.365'-[decimal]'1012.305'
[decimal]$OpeningFixed=$OpeningIC-$OpeningWC

# Timing and revenue starting point.
[decimal]$FY26=[decimal]'6402'
[decimal]$Q4FY26=[decimal]'1710'
[decimal]$Q4Stub=[decimal]'46'/[decimal]'92'
[decimal]$NextYearShare=([decimal]'1474'+[decimal]'1584'+[decimal]'1633'+($Q4FY26*$Q4Stub))/([decimal]'1474'+[decimal]'1584'+[decimal]'1633'+$Q4FY26)
[decimal[]]$Mix=DecArray @('.69','.15','.16')
[decimal[]]$Tax=DecArray @('.27','.265','.26','.255','.25','.25','.25','.25','.25','.25')
[decimal[]]$Interest=DecArray @('.046','.048','.050','.059','.059','.059','.059','.059','.059','.059')

# Outcome drivers as left by Refute and Compare.
$Cases=@(
 [pscustomobject]@{ID='O1';Name='Agentic platform';Probability=[decimal]'.24';RONIC=[decimal]'.30';Other0=[decimal]'.01';
 Core=DecArray @('.14','.14','.135','.13','.13','.10','.09','.08','.065','.048');IP=DecArray @('.13','.13','.125','.125','.125','.095','.085','.075','.06','.046');SDA=DecArray @('.18','.17','.16','.15','.145','.11','.10','.09','.07','.05');
 Margin=DecArray @('.305','.315','.325','.33','.335','.338','.34','.34','.34','.34');DA=DecArray @('.062','.060','.057','.054','.052','.050','.048','.047','.046','.045');Capex=DecArray @('.0375','.04','.04','.04','.038','.037','.036','.035','.035','.035');WC=DecArray @('.01','.01','.01','.01','.01','.01','.01','.01','.01','.01');Prior=[decimal]'166.8442522770132055155637039';PreRefute=[decimal]'165.33987314854268396934621852'},
 [pscustomobject]@{ID='O2';Name='Renewal engine';Probability=[decimal]'.43';RONIC=[decimal]'.25';Other0=[decimal]'.015';
 Core=DecArray @('.095','.09','.085','.08','.08','.065','.06','.055','.05','.046');IP=DecArray @('.09','.085','.08','.08','.08','.065','.06','.055','.05','.045');SDA=DecArray @('.11','.10','.09','.085','.085','.07','.065','.06','.055','.048');
 Margin=DecArray @('.295','.297','.299','.30','.30','.30','.30','.30','.30','.30');DA=DecArray @('.064','.061','.058','.055','.052','.050','.048','.047','.046','.045');Capex=DecArray @('.0375','.0375','.037','.037','.036','.036','.035','.035','.035','.035');WC=DecArray @('.015','.015','.015','.015','.015','.015','.015','.015','.015','.015');Prior=[decimal]'109.34613370135520778366082214';PreRefute=[decimal]'107.4752493204416895065610875'},
 [pscustomobject]@{ID='O3';Name='Acquisition treadmill';Probability=[decimal]'.15';RONIC=[decimal]'.12';Other0=[decimal]'.04';
 Core=DecArray @('.06','.058','.055','.052','.05','.048','.046','.044','.042','.04');IP=DecArray @('.05','.05','.048','.046','.045','.044','.043','.042','.041','.04');SDA=DecArray @('.04','.045','.05','.05','.048','.046','.044','.042','.041','.04');
 Margin=DecArray @('.275','.27','.265','.255','.25','.25','.25','.25','.25','.25');DA=DecArray @('.066','.064','.062','.060','.058','.056','.054','.052','.051','.05');Capex=DecArray @('.0375','.0375','.037','.037','.036','.036','.035','.035','.035','.035');WC=DecArray @('.015','.015','.015','.015','.015','.015','.015','.015','.015','.015');Prior=[decimal]'66.673137382129774846390561268';PreRefute=[decimal]'64.962828415160847908663052738'},
 [pscustomobject]@{ID='O4';Name='Open workflow shift';Probability=[decimal]'.10';RONIC=$R;Other0=[decimal]'.015';
 Core=DecArray @('.01','0','-.01','0','.005','.01','.015','.02','.02','.02');IP=DecArray @('.02','.01','0','.005','.01','.015','.02','.02','.02','.02');SDA=DecArray @('.03','.02','.01','.01','.015','.02','.02','.02','.02','.02');
 Margin=DecArray @('.27','.25','.23','.21','.19','.19','.19','.19','.19','.19');DA=DecArray @('.068','.064','.060','.056','.052','.049','.046','.044','.042','.04');Capex=DecArray @('.0375','.037','.036','.035','.035','.035','.035','.035','.035','.035');WC=DecArray @('.005','.005','.005','.005','.005','.005','.005','.005','.005','.005');Prior=[decimal]'39.681587566053280820633910927';PreRefute=[decimal]'39.013533786196072985638811934'},
 [pscustomobject]@{ID='O5';Name='China decoupling';Probability=[decimal]'.08';RONIC=[decimal]'.22';Other0=[decimal]'.015';
 Core=DecArray @('-.02','-.01','.02','.06','.065','.06','.055','.05','.045','.042');IP=DecArray @('-.03','-.02','.02','.06','.065','.06','.055','.05','.045','.041');SDA=DecArray @('.01','0','.02','.07','.07','.065','.06','.055','.05','.045');
 Margin=DecArray @('.25','.21','.21','.22','.23','.24','.25','.26','.26','.26');DA=DecArray @('.068','.066','.063','.060','.057','.054','.051','.048','.046','.045');Capex=DecArray @('.0375','.0375','.037','.037','.036','.036','.035','.035','.035','.035');WC=DecArray @('.005','.005','.0075','.01','.0125','.015','.015','.015','.015','.015');Prior=[decimal]'67.46084541168941461370743688';PreRefute=[decimal]'66.451366344769361299772378038'}
)

function Rebuild($case){
    # Solve terminal other reinvestment so growth/RONIC equals the stated
    # terminal reinvestment rate after correcting WC to a target balance.
    [decimal]$terminalNopatMargin=$case.Margin[9]*([decimal]1-[decimal]'.25')
    [decimal]$terminalRequiredInvestmentRatio=($script:G/$case.RONIC)*$terminalNopatMargin
    [decimal]$terminalWCInvestmentRatio=$case.WC[9]*$script:G/([decimal]1+$script:G)
    [decimal]$terminalOtherRatio=$terminalRequiredInvestmentRatio-$case.Capex[9]+$case.DA[9]-$terminalWCInvestmentRatio
    [decimal[]]$otherRatio=Fade $case.Other0 $terminalOtherRatio

    [decimal[]]$categoryRevenue=DecArray @('0','0','0')
    [decimal]$openingDebt=$script:Debt
    [decimal]$wcBalance=$script:OpeningWC
    [decimal]$fixedBalance=$script:OpeningFixed
    [object[]]$rows=@()

    foreach($i in 0..9){
        if($i -eq 0){
            foreach($category in 0..2){
                $categoryGrowth=if($category-eq0){$case.Core}elseif($category-eq1){$case.IP}else{$case.SDA}
                $categoryRevenue[$category]=($script:Q4FY26*$script:Q4Stub*$script:Mix[$category])+($script:FY26*$script:Mix[$category]*([decimal]1+$categoryGrowth[$i])*$script:NextYearShare)
            }
        } else {
            foreach($category in 0..2){
                $categoryGrowth=if($category-eq0){$case.Core}elseif($category-eq1){$case.IP}else{$case.SDA}
                $categoryRevenue[$category]*=([decimal]1+$categoryGrowth[$i])
            }
        }
        [decimal]$revenue=$categoryRevenue[0]+$categoryRevenue[1]+$categoryRevenue[2]
        [decimal]$operatingIncome=$revenue*$case.Margin[$i]
        [decimal]$interestExpense=$openingDebt*$script:Interest[$i]
        [decimal]$netIncome=($operatingIncome-$interestExpense)*([decimal]1-$script:Tax[$i])
        [decimal]$da=$revenue*$case.DA[$i]
        [decimal]$capex=$revenue*$case.Capex[$i]
        [decimal]$wcEnding=$revenue*$case.WC[$i]
        [decimal]$wcInvestment=$wcEnding-$wcBalance
        [decimal]$otherInvestment=$revenue*$otherRatio[$i]
        [decimal]$netInvestment=$capex-$da+$wcInvestment+$otherInvestment
        [decimal]$netBorrowing=$script:L*$netInvestment
        [decimal]$ownerCash=$netIncome+$da-$capex-$wcInvestment-$otherInvestment+$netBorrowing
        $fixedBalance += $capex-$da+$otherInvestment
        [decimal]$investedCapital=$fixedBalance+$wcEnding
        [decimal]$priorIC=if($rows.Count -eq 0){$script:OpeningIC}else{$rows[-1].InvestedCapital}
        [decimal]$balanceError=$investedCapital-($priorIC+$netInvestment)
        [decimal]$endingDebt=$openingDebt+$netBorrowing
        $rows += [pscustomobject]@{Period=$i+1;End=$script:ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$revenue;NetIncome=$netIncome;DA=$da;Capex=$capex;WCEnding=$wcEnding;WCInvestment=$wcInvestment;OtherInvestment=$otherInvestment;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=$endingDebt;InvestedCapital=$investedCapital;BalanceError=$balanceError}
        $openingDebt=$endingDebt; $wcBalance=$wcEnding
    }

    $p10=$rows[9]
    [decimal]$terminalRevenue=$p10.Revenue*([decimal]1+$script:G)
    [decimal]$terminalOpIncome=$terminalRevenue*$case.Margin[9]
    [decimal]$terminalNetIncome=($terminalOpIncome-($p10.Debt*$script:Interest[9]))*([decimal]1-[decimal]'.25')
    [decimal]$terminalDA=$terminalRevenue*$case.DA[9]
    [decimal]$terminalCapex=$terminalRevenue*$case.Capex[9]
    [decimal]$terminalWCEnding=$terminalRevenue*$case.WC[9]
    [decimal]$terminalWCInvestment=$terminalWCEnding-$p10.WCEnding
    [decimal]$terminalOther=$terminalRevenue*$terminalOtherRatio
    [decimal]$terminalNetInvestment=$terminalCapex-$terminalDA+$terminalWCInvestment+$terminalOther
    [decimal]$terminalBorrowing=$script:L*$terminalNetInvestment
    [decimal]$terminalOwnerCash=$terminalNetIncome+$terminalDA-$terminalCapex-$terminalWCInvestment-$terminalOther+$terminalBorrowing
    [decimal]$terminalNopat=$terminalOpIncome*([decimal]1-[decimal]'.25')
    [decimal]$terminalRONIC=$script:G/($terminalNetInvestment/$terminalNopat)

    [decimal]$discountFactor=1; [decimal]$explicitPV=0
    foreach($row in $rows){$discountFactor*=([decimal]1+$script:R);$explicitPV+=$row.OwnerCash/$discountFactor}
    [decimal]$terminalValue=$terminalOwnerCash/($script:R-$script:G)
    [decimal]$terminalPV=$terminalValue/$discountFactor
    [decimal]$perShare=($explicitPV+$terminalPV+$script:ExcessAssets)/$script:Shares
    return [pscustomobject]@{ID=$case.ID;Name=$case.Name;Probability=$case.Probability;Rows=$rows;TerminalRevenue=$terminalRevenue;TerminalWCInvestment=$terminalWCInvestment;TerminalOther=$terminalOther;TerminalOwnerCash=$terminalOwnerCash;TerminalRONIC=$terminalRONIC;ExplicitPV=$explicitPV;TerminalValue=$terminalValue;TerminalPV=$terminalPV;PerShare=$perShare}
}

$Results=@()
foreach($case in $Cases){$Results += Rebuild $case}

# Structural and arithmetic checks.
if($DecimalTest-ne[decimal]1){throw "Decimal test failed: $DecimalTest"}
if($OpeningWC-ne[decimal]'84.197'){throw "Opening WC failed: $OpeningWC"}
if([math]::Abs([double]($L-[decimal]'.2985440372'))-gt 0.0000000001){throw "Leverage failed: $L"}
if([math]::Abs([double]($NextYearShare-[decimal]'0.866427120762380878'))-gt 0.000000000000000001){throw "Timing share failed: $NextYearShare"}

[decimal]$probabilitySum=0; [decimal]$weightedExact=0; [decimal]$weightedRoundedTable=0
$ReviewRows=@()
foreach($i in 0..($Cases.Count-1)){
    $case=$Cases[$i]; $result=$Results[$i]
    $probabilitySum += $case.Probability
    $weightedExact += $case.Probability*$result.PerShare
    [decimal]$rounded=[decimal]::Round($result.PerShare,2,[MidpointRounding]::AwayFromZero)
    $weightedRoundedTable += $case.Probability*$rounded
    [decimal]$difference=$result.PerShare-$case.Prior
    if([math]::Abs([double]$difference)-gt 0.000000000001){throw "Prior-value mismatch $($case.ID): $difference"}
    if($result.Rows.Count-ne 10){throw "Period count failed $($case.ID)"}
    if($result.Rows[0].End-ne'2027-11-15' -or $result.Rows[9].End-ne'2036-11-15'){throw "Timing failed $($case.ID)"}
    foreach($row in $result.Rows){if([math]::Abs([double]$row.BalanceError)-gt 0.0000001){throw "Balance error $($case.ID) P$($row.Period): $($row.BalanceError)"}}
    if([math]::Abs([double]($result.TerminalRONIC-$case.RONIC))-gt 0.0000000001){throw "Terminal RONIC failed $($case.ID)"}
    $ReviewRows += [pscustomobject]@{ID=$case.ID;Name=$case.Name;Probability=$case.Probability;PriorValue=$case.Prior;ReviewValue=$result.PerShare;Difference=$difference;Rounded=$rounded;PreRefute=$case.PreRefute;RefuteEffect=$result.PerShare-$case.PreRefute;P1End=$result.Rows[0].End;P10End=$result.Rows[9].End;ExplicitPV=$result.ExplicitPV;TerminalValue=$result.TerminalValue;TerminalPV=$result.TerminalPV;TerminalOwnerCash=$result.TerminalOwnerCash}
}
if([math]::Abs([double]($probabilitySum-[decimal]1))-gt 0.000000001){throw "Probability sum failed: $probabilitySum"}
if([decimal]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero)-ne[decimal]'106.43'){throw "Weighted exact failed: $weightedExact"}
if([decimal]::Round($weightedRoundedTable,2,[MidpointRounding]::AwayFromZero)-ne[decimal]'106.43'){throw "Weighted table failed: $weightedRoundedTable"}

# Validate Refute's displayed R1 effects to the cent and R2's zero numerical effect.
$ExpectedEffects=@{O1=[decimal]'1.50';O2=[decimal]'1.87';O3=[decimal]'1.71';O4=[decimal]'.67';O5=[decimal]'1.01'}
foreach($row in $ReviewRows){
    [decimal]$effectRounded=[decimal]::Round($row.RefuteEffect,2,[MidpointRounding]::AwayFromZero)
    if($effectRounded-ne$ExpectedEffects[$row.ID]){throw "Refute effect mismatch $($row.ID): $effectRounded"}
}
[decimal]$preRefuteWeighted=0
foreach($case in $Cases){$preRefuteWeighted += $case.Probability*$case.PreRefute}
[decimal]$r1WeightedEffect=$weightedExact-$preRefuteWeighted
if([decimal]::Round($r1WeightedEffect,2,[MidpointRounding]::AwayFromZero)-ne[decimal]'1.57'){throw "R1 weighted effect failed: $r1WeightedEffect"}
[decimal]$r2NumericalEffect=0

# Construct and parse the exact final JSON form. IDs and weighted value are
# intentionally excluded from the JSON deliverable.
$JsonObjects=@()
foreach($row in $ReviewRows){
    $JsonObjects += [ordered]@{name=$row.Name;probability=$row.Probability;fair_value=$row.Rounded}
}
$JsonText=$JsonObjects | ConvertTo-Json -Depth 3 -Compress
$Parsed=$JsonText | ConvertFrom-Json
if(@($Parsed).Count-ne5){throw "JSON outcome count failed"}
foreach($i in 0..4){
    $propertyNames=@($Parsed[$i].PSObject.Properties.Name)
    if(($propertyNames -join ',')-ne'name,probability,fair_value'){throw "JSON schema failed ${i}: $($propertyNames -join ',')"}
    if($Parsed[$i].name-ne$ReviewRows[$i].Name){throw "JSON name mismatch $i"}
    if([decimal]$Parsed[$i].probability-ne$ReviewRows[$i].Probability){throw "JSON probability mismatch $i"}
    if([decimal]$Parsed[$i].fair_value-ne$ReviewRows[$i].Rounded){throw "JSON value mismatch $i"}
}

"DECIMAL TEST: (1+2)/3 = {0:N12}" -f $DecimalTest
"BASELINE CHECK: operating WC={0:N6}; debt={1:N6}; invested capital={2:N6}; L={3:P8}" -f $OpeningWC,$Debt,$OpeningIC,$L
"TIMING CHECK: Q4 stub={0:P8}; next-year share={1:P8}; all schedules 2027-11-15 through 2036-11-15" -f $Q4Stub,$NextYearShare
"OUTCOME RECOMPUTATION"
$ReviewRows | Select-Object ID,Name,Probability,PriorValue,ReviewValue,Difference,Rounded,ExplicitPV,TerminalValue,TerminalPV,TerminalOwnerCash,RefuteEffect | Format-Table -AutoSize | Out-String -Width 260
"PROBABILITY SUM={0:N12}; weighted exact={1:N12}; weighted from rounded table={2:N12}; both round to {3:N2}" -f $probabilitySum,$weightedExact,$weightedRoundedTable,([decimal]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero))
"R1 weighted effect={0:N12} (rounds {1:N2}); R2 numerical effect={2:N2}" -f $r1WeightedEffect,([decimal]::Round($r1WeightedEffect,2,[MidpointRounding]::AwayFromZero)),$r2NumericalEffect
"JSON parse/schema/match=PASS"
$JsonText
