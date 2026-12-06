param([ValidateRange(0,2)][int] $Stage=2, [switch] $Export, [switch] $Audit)
$ErrorActionPreference='Stop'

# September 10-Q, FY2025 10-K, and Q3 2026 CFO commentary. USD billions.
$valuationDate=[datetime]'2026-12-04'
$rate=0.0508d+0.0462d
$growth=0.035d
$shares=274.379d+(275.278d-273.748d)
$pastQ4Fraction=65d/92d
$remainingQ4=27d/92d
$fy27Cut=0.267d*$remainingQ4
$annualizedMixBase=4.691982d+1.710d
$q4Sales=1.710d
$q4Margin=0.305d
$q4D=0.036d
$q4A=0.078406d
$q4Cfo=2.0d-1.414436d
$q4Capex=if($Stage -ge 2){0.240d-0.163254d}else{0.065d}
$marketableEquity=0.010530d
$marketableDebt=0.080663d
$prepaid=0.342452d-$marketableEquity
if($Stage -ge 1){$prepaid-=$marketableDebt}
$reportedCash=1.452020d
$private=0.145037d
$floorCash=0.300d
$principal=0.150d+0.500d+1d+1d
$reportedCapital=6.875251d+2.633242d-($reportedCash-$floorCash)-$marketableEquity-$marketableDebt-$private
$L=$principal/$reportedCapital
$excess=$reportedCash+$pastQ4Fraction*($q4Cfo-$q4Capex-0.400d)-$floorCash-0.075d+$marketableEquity+$marketableDebt+$private/2d
$stubNI=($q4Sales*$q4Margin-0.0325d)*0.73d
$stubUses=($stubNI+$q4D+$q4A+0.1368d-$q4Cfo)*$pastQ4Fraction
$recordedWC=$floorCash+1.171491d+0.448824d+$prepaid-0.805365d-1.150533d
$openFixed=0.603189d+($q4Capex-$q4D)*$pastQ4Fraction
$openAcquired=1.792006d-$q4A*$pastQ4Fraction
$openGoodwill=4.926955d
$openWC=$recordedWC+$stubUses
$otherAssetsNet=$reportedCapital-$recordedWC-0.603189d-1.792006d-$openGoodwill
$openingComponents=@($floorCash,(1.171491d+0.60d*$stubUses),(0.448824d+0.40d*$stubUses),$prepaid,0.805365d,1.150533d)
$legacyFY=@(0.294327d,0.286974d,0.261410d,0.216778d,0.194034d,0.11501925d,0.11501925d,0.11501925d,0.11501925d,0d,0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)

# Load the earlier part's literal driver table only. No model calculation,
# generated revenue, valuation, or financial schedule is an audit input.
$earlierPath=Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens=$null
$errors=$null
$parsed=[System.Management.Automation.Language.Parser]::ParseFile($earlierPath,[ref]$tokens,[ref]$errors)
if($errors.Count){throw 'Could not parse driver file'}
$driverNames=@('cases','cycle','distress')
foreach($driverName in $driverNames){
    $statement=$parsed.EndBlock.Statements | Where-Object {
        $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $_.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $_.Left.VariablePath.UserPath -eq $driverName
    }
    if(@($statement).Count -ne 1){throw "Ambiguous literal input $driverName"}
    . ([scriptblock]::Create($statement.Extent.Text))
}

function Capital-Price([int]$T,[decimal]$Spread){
    $refinance=0d
    if($T -ge 9){$refinance=1d}
    elseif($T -ge 4){$refinance=0.62d}
    elseif($T -ge 2){$refinance=0.25d}
    (1d-$refinance)*0.047d+$refinance*(0.055d+$Spread)
}
function Phase-Ratio($Values,[int]$T,$Plan){
    if($T -le $Plan.Fade){
        $w=([decimal]$T-1d)/($Plan.Fade-1)
        return ((1d-$w)*$Values[0]+$w*$Values[1])/100d
    }
    $w=([decimal]$T-$Plan.Fade)/($Plan.Years-$Plan.Fade)
    ((1d-$w)*$Values[1]+$w*$Values[2])/100d
}

function Forecast([string]$Id,[decimal]$DiscountRate=$rate,[bool]$ZeroBorrowing=$false,[bool]$LockRatios=$false,[decimal]$Reach=0d){
    $plan=$cases[$Id]
    $parts=[decimal[]]@(
        ($annualizedMixBase*0.69d*0.82d),($annualizedMixBase*0.69d*0.18d),
        ($annualizedMixBase*0.15d*0.87d),($annualizedMixBase*0.15d*0.13d),
        ($annualizedMixBase*0.16d*0.85d),($annualizedMixBase*0.16d*0.15d)
    )
    $loanShare=if($ZeroBorrowing){0d}else{$L}
    $prior=[pscustomobject]@{
        WC=$openWC; PP=$openFixed; IA=$openAcquired; GW=$openGoodwill; Debt=$principal
        Equity=$openWC+$openFixed+$openAcquired+$openGoodwill+$otherAssetsNet-$principal
    }
    $advanceRoyalties=0.16d
    $year10Factors=@()
    $acquisitionVintages=[System.Collections.Generic.List[decimal]]::new()
    $rows=[System.Collections.Generic.List[object]]::new()
    $legacyRemaining=$openAcquired
    $cycleLoad=0d
    foreach($Cost in $plan.CashCycle){$cycleLoad+=[decimal]$Cost/1000d}
    $pv=0d
    $compound=1d
    $fy27=0d

    for($T=1;$T -le $plan.Years;$T++){
        $i=$T-1
        $postFade=0d
        if($T -gt $plan.Fade){$postFade=([decimal]$T-$plan.Fade)/($plan.Years-$plan.Fade)}
        $factors=$null
        if($T -le 10){
            $geographyReduction=0d
            if($Id -eq 'D' -and $T -le 3){$geographyReduction=@(0.062d,0.040d,0.026d)[$i]}
            $lostNewWork=0d
            if($Id -eq 'F' -and $T -ge 2 -and $T -le 7){$lostNewWork=0.018d}
            $cohortReach=0d
            if($Id -eq 'B' -and $T -ge 3){$cohortReach=$Reach}
            $seatVolume=$plan.Renew[0]/100d+$plan.Core[$i]/100d-$cycle.Core[$i]-$geographyReduction-$lostNewWork-$cohortReach
            $hwUnits=1d+$plan.Hardware[$i]/100d-$cycle.Hardware[$i]-1.3d*$geographyReduction-1.2d*$cohortReach
            $wins=$plan.Ip[$i]/100d-$cycle.Ip[$i]-1.35d*$geographyReduction-$lostNewWork-0.8d*$cohortReach
            $sdaSeats=$plan.Renew[1]/100d+$plan.System[$i]/100d-$cycle.System[$i]-0.28d*$geographyReduction-0.4d*$lostNewWork-$cohortReach
            $sdaFactor=$sdaSeats*(1d+$plan.Price[3]/100d)
            $factors=@(
                ($seatVolume*(1d+$plan.Price[0]/100d)),
                ($hwUnits*(1d+$plan.Price[1]/100d)),
                ((1d+$wins)*(1d+$plan.Price[2]/100d)),
                ((1d+0.68d*$advanceRoyalties-0.40d*$geographyReduction)*1.008d),
                $sdaFactor,
                (1d+0.73d*($sdaFactor-1d))
            )
            $advanceRoyalties=$wins
        }
        if($T -gt 10){$factors=$year10Factors}
        if($T -gt 10 -or ($T -gt $plan.Fade -and $plan.Years -eq 10)){
            $transition=if($T -gt 10){([decimal]$T-10d)/10d}else{$postFade*$postFade}
            $terminalTargets=@(0d,-0.006d,0.003d,0d,0.006d,-0.002d)
            $faded=[decimal[]]::new(6)
            for($j=0;$j -lt 6;$j++){
                $target=1d+$plan.TerminalGrowth/100d+$terminalTargets[$j]
                $faded[$j]=(1d-$transition)*$factors[$j]+$transition*$target
            }
            $factors=$faded
        }
        if($T -eq 10){$year10Factors=$factors.Clone()}
        $revenue=0d
        for($j=0;$j -lt 6;$j++){
            $oldPart=$parts[$j]
            $calendarPart=$oldPart*$factors[$j]
            if($T -eq 1){
                $fy27+=$calendarPart
                $parts[$j]=(1d-$fy27Cut)*$calendarPart+$oldPart/$annualizedMixBase*$q4Sales*$remainingQ4
            }else{$parts[$j]=$calendarPart}
            $revenue+=$parts[$j]
        }
        $core=$parts[0]+$parts[1]
        $ip=$parts[2]+$parts[3]
        $sda=$parts[4]+$parts[5]
        $cyclicExpense=if($T -le 5){[decimal]$plan.CashCycle[$i]/100d}else{$cycleLoad*$postFade}

        $direct=($parts[0]*$plan.CashCosts[0]+$parts[1]*$plan.CashCosts[1]+$ip*$plan.CashCosts[2]+$parts[4]*$plan.CashCosts[3])/100d+$parts[5]*0.45d
        $research=$revenue*((Phase-Ratio $plan.RnD $T $plan)+0.60d*$cyclicExpense)
        $selling=$revenue*((Phase-Ratio $plan.Sell $T $plan)+0.25d*$cyclicExpense)
        $general=$revenue*((Phase-Ratio $plan.Ga $T $plan)+0.15d*$cyclicExpense)
        $sbc=$revenue*((Phase-Ratio $plan.Sbc $T $plan)+0.003d)
        $integration=$revenue*(0.009d-0.005d*([decimal]$T-1d)/($plan.Years-1))
        $capRate=Phase-Ratio $plan.Capex $T $plan
        $capex=$revenue*$capRate
        if($T -eq 1 -and $Stage -ge 2){$capex+=($q4Capex-$q4Sales*$capRate)*$remainingQ4}
        $ppeDep=0.20d*$prior.PP+0.10d*$capex
        $prevLegacy=if($T -eq 1){$q4A*$remainingQ4}else{$legacyFY[$i-1]*27d/365d}
        $legacyAm=$prevLegacy+$legacyFY[$i]*338d/365d
        if($legacyAm -gt $legacyRemaining){$legacyAm=$legacyRemaining}
        $legacyRemaining-=$legacyAm
        $acqAm=$legacyAm
        foreach($origin in $acquisitionVintages){$acqAm+=$origin/8d}

        $balances=[decimal[]]@(
            ($revenue*0.047d),
            ($revenue*($plan.Wc[0]/100d+0.15d*$cyclicExpense)),
            ($parts[1]*($plan.Wc[1]/100d+2d*$cyclicExpense)),
            ($revenue*$plan.Wc[2]/100d),
            (($revenue*$plan.Wc[3]+$parts[1]*$plan.Wc[4])/100d),
            (($parts[0]+$sda)*$plan.Wc[5]*0.57d)
        )
        if($T -eq 1){
            $costWeight=$q4Sales*$remainingQ4/$revenue
            $operatingCost=$direct+$research+$selling+$general+$sbc+$integration
            $blendedTotal=($operatingCost+$ppeDep+$acqAm)*(1d-$costWeight)+$q4Sales*$remainingQ4*(1d-$q4Margin)
            $scale=($blendedTotal-$ppeDep-$acqAm)/$operatingCost
            $direct*=$scale
            $research*=$scale
            $selling*=$scale
            $general*=$scale
            $sbc*=$scale
            $integration*=$scale
            for($j=1;$j -lt 6;$j++){
                $balances[$j]=0.65d*$balances[$j]+0.35d*$openingComponents[$j]*$revenue/$annualizedMixBase
            }
        }
        if($LockRatios -and $T -gt $plan.Fade){
            $reference=$rows[$plan.Fade-1]
            $m=$revenue/$reference.Revenue
            $direct=$m*$reference.Direct
            $research=$m*$reference.Research
            $selling=$m*$reference.Selling
            $general=$m*$reference.General
            $sbc=$m*$reference.Sbc
            $integration=$m*$reference.Integration
            $ppeDep=$m*$reference.PpeDep
            $acqAm=$m*$reference.AcqAm
            if($acqAm -gt $prior.IA){$acqAm=$prior.IA}
            $capex=$m*$reference.Capex
            for($j=0;$j -lt 6;$j++){$balances[$j]=$m*$reference.Balances[$j]}
        }

        $DA=$ppeDep+$acqAm
        $ebit=$revenue-($direct+$research+$selling+$general+$sbc+$integration+$DA)
        $tRate=if($T -eq 1){0.270d}elseif($T -eq 2){0.265d}else{0.260d}
        $taxBenefit=if($T -le 3){@(0.028d,0.022d,0.012d)[$i]}else{0d}
        $interest=$prior.Debt*(Capital-Price $T $plan.RefSpread)
        $tax=[math]::Max(0d,($ebit-$interest)*$tRate-$taxBenefit)
        $ni=$ebit-$interest-$tax
        $endingWc=$balances[0]+$balances[1]+$balances[2]+$balances[3]-$balances[4]-$balances[5]
        $changeWc=$endingWc-$prior.WC
        $other=($revenue*(Phase-Ratio $plan.Other $T $plan))
        if($T -gt ($plan.Years-3)){
            $returnOnNew=if($plan.R -gt 0d){$plan.R}else{$rate}
            $required=$growth/$returnOnNew*$ebit*(1d-$tRate)
            $remaining=[math]::Max(0d,$required-$capex+$DA-$endingWc*$growth/(1d+$growth))
            $weight=([decimal]$T-($plan.Years-3))/3d
            $other=(1d-$weight)*$other+$weight*$remaining
        }
        $investment=$capex-$DA+$changeWc+$other
        $loanFlow=$loanShare*$investment
        $owner=$ni+$DA-$capex-$changeWc-$other+$loanFlow
        $acquisitionVintages.Add($other*0.60d)
        if($acquisitionVintages.Count -gt 8){$acquisitionVintages.RemoveAt(0)}
        $afterPP=$prior.PP+$capex-$ppeDep
        $afterIA=$prior.IA+$other*0.60d-$acqAm
        $afterGW=$prior.GW+$other*0.40d
        $afterDebt=$prior.Debt+$loanFlow
        $afterEquity=$prior.Equity+$ni-$owner
        $capital=$endingWc+$afterPP+$afterIA+$afterGW+$otherAssetsNet
        if([math]::Abs($capital-$afterDebt-$afterEquity) -gt 0.000000001d){throw "Balance fails $Id P$T"}
        if($LockRatios -and $T -gt $plan.Fade){
            $reference=$rows[$plan.Fade-1]
            foreach($item in @('EBIT','DA','Capex','WC')){
                if($item -eq 'EBIT'){$check=$ebit}
                elseif($item -eq 'DA'){$check=$DA}
                elseif($item -eq 'Capex'){$check=$capex}
                else{$check=$endingWc}
                if([math]::Abs($check/$revenue-$reference.$item/$reference.Revenue) -gt 0.000000001d){throw "Fade ratio $item not frozen in $Id P$T"}
            }
        }
        $compound*=1d+$DiscountRate
        $pv+=$owner/$compound
        $rows.Add([pscustomobject]@{
            ID=$Id; P=$T; Date=$valuationDate.AddYears($T).ToString('yyyy-MM-dd')
            Core=$core; IP=$ip; SDA=$sda; Revenue=$revenue; Direct=$direct; Research=$research; Selling=$selling
            General=$general; SBC=$sbc; Integration=$integration; PpeDep=$ppeDep; AcqAm=$acqAm; DA=$DA
            EBIT=$ebit; Interest=$interest; Tax=$tax; NI=$ni; Capex=$capex; WC=$endingWc; ChangeWC=$changeWc
            Other=$other; NewBorrowing=$loanFlow; Owner=$owner; PV=$owner/$compound; Capital=$capital
            PP=$afterPP; IA=$afterIA; GW=$afterGW; Debt=$afterDebt; Equity=$afterEquity; Balances=$balances.Clone()
        })
        $prior=[pscustomobject]@{WC=$endingWc; PP=$afterPP; IA=$afterIA; GW=$afterGW; Debt=$afterDebt; Equity=$afterEquity}
    }

    $end=$rows[$rows.Count-1]
    $terminalReturn=if($plan.R -gt 0d){$plan.R}else{$DiscountRate}
    $terminalNopat=$end.EBIT*(1d+$growth)*0.74d
    $terminalNet=$terminalNopat-0.74d*((Capital-Price ($end.P+1) $plan.RefSpread)*$prior.Debt)
    $terminalInvestment=($growth/$terminalReturn)*$terminalNopat
    $terminalOwner=$terminalNet-$terminalInvestment+$loanShare*$terminalInvestment
    $terminalFx=$terminalOwner/($DiscountRate-$growth)
    $raw=1000d/$shares*($pv+$terminalFx/$compound+$excess)
    [pscustomobject]@{
        Id=$Id; Name=$plan.Name; P=$plan.P; FY27=$fy27; Rows=$rows.ToArray(); TerminalReturn=$terminalReturn
        NOPAT=$terminalNopat; TerminalNI=$terminalNet; TerminalInvestment=$terminalInvestment; TerminalOwner=$terminalOwner
        Terminal=$terminalFx; PVTerm=$terminalFx/$compound; PVExplicit=$pv; Raw=$raw; Value=[math]::Max(0d,$raw)
    }
}

if(110d/1.1d -ne 100d -or 121d/(1.1d*1.1d) -ne 100d -or (100d*0.10d/0.20d) -ne 50d){throw 'Known arithmetic failed'}
$lower=0d
$upper=0.15d
for($i=0;$i -lt 25;$i++){
    $reach=($lower+$upper)/2d
    $test=Forecast B $rate $false $false $reach
    if($test.Rows[9].Revenue -gt $cases.B.Size10){$lower=$reach}else{$upper=$reach}
}
$shortfall=$distress.Cash+$distress.MonetizedNwc+$distress.Ppe+$distress.OperatingIpAndContracts-$principal-$distress.TradeAndCure-$distress.LegalAndAdministration-$distress.IncrementalPriorityClaims
$eventDiscount=1d
for($i=0;$i -lt $distress.Year;$i++){$eventDiscount*=1d+$rate}
$defaultRaw=$shortfall/$eventDiscount*1000d/$shares
$weighted=0d
$rowsForExport=[System.Collections.Generic.List[object]]::new()
$values=[System.Collections.Generic.List[object]]::new()
$prob=$distress.P
foreach($id in $cases.Keys){
    $a=Forecast $id $rate $false $false $reach
    $low=Forecast $id ($rate-0.01d) $false $false $reach
    $high=Forecast $id ($rate+0.01d) $false $false $reach
    $flatDebt=Forecast $id $rate $true $false $reach
    $frozen=Forecast $id $rate $false $true $reach
    $weighted+=$a.Value*$a.P
    $prob+=$a.P
    $rounded=[math]::Round($a.Value,2,[MidpointRounding]::AwayFromZero)
    'CASE {0}: {1:N4} / P1 {2:N5}, {3:N5} / P2 {4:N5}, {5:N5} / P5 {6:N4}, P10 {7:N4} / PV explicit {8:N5}, PV terminal {9:N5} / R {10:P2}, NOPAT {11:N5}, term reinvestment {12:N5}, term owner {13:N5} / r- {14:N2}, r+ {15:N2}, no loan {16:N2}, freeze {17:N2}' -f $id,$a.Raw,$a.Rows[0].Revenue,$a.Rows[0].NI,$a.Rows[1].Revenue,$a.Rows[1].NI,$a.Rows[4].Revenue,$a.Rows[9].Revenue,$a.PVExplicit,$a.PVTerm,$a.TerminalReturn,$a.NOPAT,$a.TerminalInvestment,$a.TerminalOwner,$low.Value,$high.Value,$flatDebt.Value,$frozen.Value
    $values.Add([pscustomobject]@{ID=$id;Name=$a.Name;P=$a.P;Display=$rounded;Value=$a.Value;RateDown=$low.Value;RateUp=$high.Value;NoBorrow=$flatDebt.Value;NoFade=$frozen.Value})
    foreach($line in $a.Rows){$rowsForExport.Add($line)}
}
if([math]::Abs($prob-1d) -gt 0.000000001d){throw 'Probability sum fails'}
$values.Add([pscustomobject]@{ID='E';Name=$distress.Name;P=$distress.P;Display=0d;Value=0d;RateDown=0d;RateUp=0d;NoBorrow=0d;NoFade=0d})
$printedWeight=0d
foreach($v in $values){$printedWeight+=$v.Display*$v.P}
$openingCapital=$openWC+$openFixed+$openAcquired+$openGoodwill+$otherAssetsNet
'OPEN STAGE {0}: r={1:P2}, debt share={2:P6}, excess={3:N9}, net WC={4:N9}, capital={5:N9}, prepaids={6:N9}, Q4 capex={7:N9}, B reach={8:P6}' -f $Stage,$rate,$L,$excess,$openWC,$openingCapital,$prepaid,$q4Capex,$reach
'E unfloored {0:N4}. Weighted exact {1:N6}. Weighted from rounded cases {2:N6}.' -f $defaultRaw,$weighted,$printedWeight
if($Audit){
    # Only after the independent run. The saved outputs are comparison targets.
    $published=Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $publishedValues=Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
    $differences=[System.Collections.Generic.List[string]]::new()
    $fields=@{Revenue='Sales'; EBIT='Ebit'; NI='NetIncome'; WC='Nwc'; ChangeWC='Wc'; DA='Da'; Interest='Interest'; Capex='Capex'; Other='Other'; NewBorrowing='Borrow'; Owner='Owner'; Capital='Invested'; Debt='Debt'; Equity='Equity'}
    foreach($row in $rowsForExport){
        $reference=$published | Where-Object {$_.Case -eq $row.ID -and [int]$_.Year -eq $row.P}
        if(@($reference).Count -ne 1){throw "Missing comparison $($row.ID) P$($row.P)"}
        foreach($column in $fields.Keys){
            if([math]::Abs([decimal]$row.$column-[decimal]$reference.($fields[$column])) -gt 0.000000001d){
                $differences.Add("$($row.ID) P$($row.P) $column")
            }
        }
    }
    foreach($value in $values){
        $reference=$publishedValues | Where-Object Id -eq $value.ID
        foreach($field in @{Value='Value';RateDown='Minus100';RateUp='Plus100';NoBorrow='NoNewDebt';NoFade='NoFade'}.GetEnumerator()){
            if([math]::Abs([decimal]$value.($field.Key)-[decimal]$reference.($field.Value)) -gt 0.0000001d){
                $differences.Add("$($value.ID) $($field.Key)")
            }
        }
    }
    'Comparisons exceeding tolerance: {0}' -f $differences.Count
    $differences | Select-Object -First 8
    if($differences.Count){throw 'Audit baseline did not reproduce saved model'}
}
if($Export){
    $rowsForExport | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-stage-$Stage-schedules.csv") -NoTypeInformation
    $values | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-stage-$Stage-values.csv") -NoTypeInformation
}
