$ErrorActionPreference = 'Stop'

# Review-stage independent recomputation. Currency is USD billions except per-share
# values. Driver arrays and constants are imported from the corrected model, but
# all schedules, discounting, effects, table checks, and JSON checks are rebuilt here.
$null = . .\04-refute-recompute.ps1

# PowerShell's built-in `rd` alias shadows function names case-insensitively.
Remove-Item Alias:rd -Force -ErrorAction SilentlyContinue
function RDecimal([string]$x) { [decimal]$x }
Set-Alias -Name RD -Value RDecimal -Scope Script -Force
function RF([decimal]$x,[int]$n=6) { $x.ToString("N$n",[Globalization.CultureInfo]::InvariantCulture) }
function RAbs([decimal]$x) { if ($x -lt 0) { -$x } else { $x } }
function Assert-Close([string]$label,[decimal]$actual,[decimal]$expected,[decimal]$tol=(RD '.000001')) {
    $e = RAbs ($actual-$expected)
    if ($e -gt $tol) { throw "$label failed: actual=$actual expected=$expected error=$e" }
    $e
}

if (((RD '100')/(RD '4')) -ne (RD '25')) { throw 'Known decimal calculation failed' }

function Review-Case {
    param($C,[decimal]$StartingIC,[decimal]$L,[string]$FundingMode,[bool]$LossTax)

    $ppe = $JunePPE + $StubCapex - $StubDA
    $nwc = $JuneNWC + $StubWC
    $other = ($StartingIC-$JunePPE-$JuneNWC) + $StubOther
    $debt = $OpeningDebt
    $priorGW = RD '1.85'
    $lossRate = (RD '.146')/(RD '1.220')
    $rows = @()
    $repeatCount=0; $platformResolved=0; $impairmentEver=0; $capacityGrowthCount=0

    for ($i=0;$i -lt 10;$i++) {
        $p=$i+1
        if ($C.RestructurePeriod -gt 0 -and $p -gt $C.RestructurePeriod) {
            $avg=RD '0'; $core=RD '0'; $rev=RD '0'; $priorGW=RD '0'
            $debt=RD '0'; $ppe=RD '0'; $nwc=RD '0'; $other=RD '0'; $debtOpen=RD '0'
        } else {
            $avg=($priorGW+$C.EndGW[$i])/(RD '2')
            $core=$avg*$C.UnitRevenue[$i]
            $rev=$core+$C.PlatformRevenue[$i]
            $debtOpen=$debt
        }
        $ebit=$rev*$C.OpMargin[$i]
        $interest=$debtOpen*$C.Interest[$i]
        $pretax=$ebit-$interest
        if ($pretax -gt 0) { $tax=$pretax*$C.Tax[$i] }
        elseif ($LossTax) { $tax=(-$pretax)*$lossRate }
        else { $tax=RD '0' }
        $ni=$pretax-$tax
        $netInv=$C.Capex[$i]-$C.DA[$i]+$C.WC[$i]+$C.Other[$i]
        if ($FundingMode -eq 'Original' -and ($C.Id -eq 'O1' -or $C.Id -eq 'O2')) { $share=RD '.80' }
        elseif (($C.Id -eq 'O4' -or $C.Id -eq 'O5') -and $i -gt 0) { $share=RD '0' }
        else { $share=$L }
        $nb=$share*$netInv
        if (($debtOpen+$nb) -lt 0) { $nb=-$debtOpen }
        $debtClose=$debtOpen+$nb
        $owner=$ni-$netInv+$nb
        $ppeClose=$ppe+$C.Capex[$i]-$C.DA[$i]; if($ppeClose -lt 0){$ppeClose=RD '0'}
        $nwcClose=$nwc+$C.WC[$i]
        $otherClose=$other+$C.Other[$i]
        $icClose=$ppeClose+$nwcClose+$otherClose

        $ownerMargin=if($rev -ne 0){$owner/$rev}else{RD '0'}
        $platRevShare=if($rev -ne 0){$C.PlatformRevenue[$i]/$rev}else{RD '0'}
        $gp=$core*$C.CoreGP+$C.PlatformRevenue[$i]*$C.PlatformGP
        $platGPShare=if($gp -ne 0){$C.PlatformRevenue[$i]*$C.PlatformGP/$gp}else{RD '0'}
        $platformScale=($platRevShare -ge (RD '.15') -or $platGPShare -ge (RD '.20'))
        $single=($platformScale -and $C.PlatformRepeat[$i] -eq 1 -and $ownerMargin -ge (RD '.10') -and $nb -le 0)
        if($single){$repeatCount++}else{$repeatCount=0}; if($repeatCount -ge 2){$platformResolved=1}
        $growth=[int]($C.EndGW[$i] -gt $priorGW)
        if($p -ge 6 -and $p -le 10 -and $growth){$capacityGrowthCount++}
        $capacityByP5=if($p -ge 5){[int]($C.EndGW[4] -ge (RD '3'))}else{0}
        $renewed=if($p -ge 4){[int](($C.Renewal[3..$i]|Measure-Object -Sum).Sum -gt 0)}else{0}
        $capacityPass=[int]($p -eq 10 -and $capacityByP5 -eq 1 -and $renewed -eq 1 -and $capacityGrowthCount -ge 3 -and $C.Reusable[$i] -eq 1)
        $impair=[int]($C.LossPct[$i] -ge (RD '.10')); if($impair){$impairmentEver=1}
        $residual=[int]($p -eq 10 -and $C.Restructure[$i] -eq 0 -and $impairmentEver -eq 0 -and $platformResolved -eq 0 -and $capacityPass -eq 0)

        $rows += [pscustomobject]@{
            P=$p; End=$ValuationDate.AddYears($p); Revenue=$rev; EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; NI=$ni
            DA=$C.DA[$i]; Capex=$C.Capex[$i]; WC=$C.WC[$i]; Other=$C.Other[$i]; NetInv=$netInv; Share=$share; NB=$nb; OwnerCash=$owner
            PPE=$ppeClose; NWC=$nwcClose; OtherCap=$otherClose; IC=$icClose; Debt=$debtClose
            PlatformResolved=$platformResolved; CapacityPass=$capacityPass; Residual=$residual; Impairment=$impairmentEver; Restructure=$C.Restructure[$i]
        }
        $debt=$debtClose; $ppe=$ppeClose; $nwc=$nwcClose; $other=$otherClose; $priorGW=$C.EndGW[$i]
    }

    $terminal=$null
    if($C.RestructurePeriod -eq 0) {
        $last=$rows[9]
        $termRev=$last.Revenue*((RD '1')+$C.G)
        $tda=$termRev*($last.DA/$last.Revenue)
        $twc=($termRev-$last.Revenue)*($last.WC/$last.Revenue)
        $tother=$termRev*($last.Other/$last.Revenue)
        $tinv=$C.G*$last.IC
        $tcapex=$tda+$tinv-$twc-$tother
        $tebit=$termRev*$C.TerminalMargin
        $tinterest=$last.Debt*$C.TerminalInterest
        $tpretax=$tebit-$tinterest
        if($tpretax -gt 0){$ttax=$tpretax*$C.TerminalTax}elseif($LossTax){$ttax=(-$tpretax)*$lossRate}else{$ttax=RD '0'}
        $tni=$tpretax-$ttax
        if($FundingMode -eq 'Original' -and ($C.Id -eq 'O1' -or $C.Id -eq 'O2')){$tshare=RD '.80'}else{$tshare=$L}
        $tnb=$tshare*$tinv; if(($last.Debt+$tnb)-lt 0){$tnb=-$last.Debt}
        $toc=$tni-$tinv+$tnb
        $terminal=[pscustomobject]@{Revenue=$termRev;DA=$tda;Capex=$tcapex;WC=$twc;Other=$tother;NetInv=$tinv;NI=$tni;NB=$tnb;OwnerCash=$toc}
    }

    $factor=RD '1'; $pv=RD '0'
    foreach($z in $rows){$factor=$factor*((RD '1')+$R);$pv+=$z.OwnerCash/$factor}
    $tv=RD '0';$pvtv=RD '0'
    if($terminal){$tv=$terminal.OwnerCash/($R-$C.G);$pvtv=$tv/$factor}
    $unfloored=$pv+$pvtv+$ExcessAssets
    $value=if($unfloored -lt 0){RD '0'}else{$unfloored/$Shares}
    [pscustomobject]@{Id=$C.Id;Name=$C.Name;Probability=$C.Probability;Rows=$rows;Terminal=$terminal;PVExplicit=$pv;TV=$tv;PVTV=$pvtv;Unfloored=$unfloored/$Shares;Value=$value}
}

function Review-Set([string]$Name,[decimal]$IC,[decimal]$L,[string]$Funding,[bool]$LossTax){
    $results=@();foreach($c in $Cases){$results+=Review-Case $c $IC $L $Funding $LossTax}
    $weighted=RD '0';foreach($x in $results){$weighted+=$x.Probability*$x.Value}
    [pscustomobject]@{Name=$Name;Results=$results;Weighted=$weighted}
}

# Re-derive the applied findings from filed balance-sheet inputs and the model drivers.
$reviewOldIC=$Assets-$ExcessAssets-$OldOperatingLiabilities
$reviewCorrectIC=$Assets-$ExcessAssets-($OldOperatingLiabilities+$OperatingLeaseLiabilities+$FinanceLeaseLiabilities)
$reviewOldL=$Debt/$reviewOldIC
$reviewCorrectL=$Debt/$reviewCorrectIC
$reviewSets=@(
    (Review-Set 'PRE_REFUTE' $reviewOldIC $reviewOldL 'Original' $false),
    (Review-Set 'R1' $reviewCorrectIC $reviewCorrectL 'Original' $false),
    (Review-Set 'R2' $reviewCorrectIC $reviewCorrectL 'BalanceSheetL' $false),
    (Review-Set 'R3_FINAL' $reviewCorrectIC $reviewCorrectL 'BalanceSheetL' $true)
)

$expected=@(
    @((RD '56.943485'),(RD '9.817900'),(RD '0'),(RD '0'),(RD '0'),(RD '12.468683')),
    @((RD '57.756295'),(RD '10.630711'),(RD '0'),(RD '0'),(RD '0'),(RD '12.915729')),
    @((RD '60.945630'),(RD '17.646057'),(RD '0'),(RD '0'),(RD '0'),(RD '16.200267')),
    @((RD '60.205214'),(RD '16.895020'),(RD '0'),(RD '0'),(RD '0'),(RD '15.788790'))
)
$maxExpectedError=RD '0';$maxPriorScheduleError=RD '0'
for($s=0;$s -lt 4;$s++){
    for($i=0;$i -lt 5;$i++){
        $e=Assert-Close "$($reviewSets[$s].Name)-$($Cases[$i].Id)" $reviewSets[$s].Results[$i].Value $expected[$s][$i]
        if($e -gt $maxExpectedError){$maxExpectedError=$e}
        $prior=$Sets[$s].Results[$i]
        $e=Assert-Close "prior-schedule-$s-$i" $reviewSets[$s].Results[$i].Value $prior.Value (RD '.000000000001')
        if($e -gt $maxPriorScheduleError){$maxPriorScheduleError=$e}
    }
    $e=Assert-Close "$($reviewSets[$s].Name)-weighted" $reviewSets[$s].Weighted $expected[$s][5]
    if($e -gt $maxExpectedError){$maxExpectedError=$e}
}

# Check every owner-cash bridge, operating-balance-sheet identity, date, and final partition assignment.
$maxBridge=RD '0';$maxBS=RD '0';$dateErrors=0
$class=@{O1='';O2='';O3='';O4='';O5=''}
foreach($x in $reviewSets[3].Results){
    foreach($z in $x.Rows){
        $be=RAbs (($z.NI+$z.DA-$z.Capex-$z.WC-$z.Other+$z.NB)-$z.OwnerCash);if($be -gt $maxBridge){$maxBridge=$be}
        $bse=RAbs (($z.PPE+$z.NWC+$z.OtherCap)-$z.IC);if($bse -gt $maxBS){$maxBS=$bse}
        if($z.End -ne $ValuationDate.AddYears($z.P)){$dateErrors++}
    }
    $p10=$x.Rows[9]
    # Apply the stated ordered partition: restructuring, impairment, platform,
    # capacity, then residual. Raw conditions may coexist, but assignments cannot.
    if($p10.Restructure -eq 1){$class[$x.Id]='O5'}
    elseif($p10.Impairment -eq 1){$class[$x.Id]='O4'}
    elseif($p10.PlatformResolved -eq 1){$class[$x.Id]='O1'}
    elseif($p10.CapacityPass -eq 1){$class[$x.Id]='O2'}
    else{$class[$x.Id]='O3'}
    if($class[$x.Id] -ne $x.Id){throw "Partition classification failure for $($x.Id): $($class[$x.Id])"}
}
Assert-Close 'owner-bridge' $maxBridge (RD '0') (RD '.000000000000000000000001') | Out-Null
Assert-Close 'operating-bs' $maxBS (RD '0') (RD '.000000000000000000000001') | Out-Null
if($dateErrors -ne 0){throw "Date check failed: $dateErrors"}

# Check sequential change-log effects.
$r1=$reviewSets[1].Weighted-$reviewSets[0].Weighted
$r2=$reviewSets[2].Weighted-$reviewSets[1].Weighted
$r3=$reviewSets[3].Weighted-$reviewSets[2].Weighted
Assert-Close 'R1 weighted effect' $r1 (RD '.447046') | Out-Null
Assert-Close 'R2 weighted effect' $r2 (RD '3.284539') | Out-Null
Assert-Close 'R3 weighted effect' $r3 (RD '-.411477') | Out-Null

$prob=RD '0';foreach($c in $Cases){$prob+=$c.Probability};Assert-Close 'probability sum' $prob (RD '1') (RD '.000000001') | Out-Null
$weightedExact=$reviewSets[3].Weighted
$weightedRounded=[math]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero)

$descriptions=@{
    O1='Platform products reach repeatable scale while capital spending slows and owner-cash margins become sustainably positive.'
    O2='Core AI-cloud capacity continues compounding through renewals and reusable assets, but platform products do not independently break out.'
    O3='The company harvests existing contracts and reusable capacity without sustained expansion, impairment, or restructuring.'
    O4='Contract losses or underutilization impair assets and operating economics, but the company avoids a capital restructuring.'
    O5='Funding or covenant pressure causes a restructuring by the end of period 10, with no modeled recovery for common equity.'
}
$jsonRows=@()
foreach($x in $reviewSets[3].Results){
    $jsonRows += [ordered]@{id=$x.Id;name=$x.Name;description=$descriptions[$x.Id];probability=$x.Probability;fair_value=[math]::Round($x.Value,2,[MidpointRounding]::AwayFromZero)}
}
$json=$jsonRows|ConvertTo-Json -Depth 4
$parsed=$json|ConvertFrom-Json
if($parsed.Count -ne 5){throw 'JSON row-count failure'}
if((@($parsed.id|Sort-Object -Unique)).Count -ne 5){throw 'JSON ID uniqueness failure'}
$jsonProb=RD '0';$jsonWeighted=RD '0'
for($i=0;$i -lt 5;$i++){
    if($parsed[$i].probability -is [string] -or $parsed[$i].fair_value -is [string]){throw 'JSON numeric-type failure'}
    if($parsed[$i].id -ne $jsonRows[$i].id -or $parsed[$i].name -ne $jsonRows[$i].name){throw 'JSON identity failure'}
    $jp=[decimal]$parsed[$i].probability;$jv=[decimal]$parsed[$i].fair_value
    Assert-Close "JSON probability $i" $jp $jsonRows[$i].probability (RD '.000000001')|Out-Null
    Assert-Close "JSON value $i" $jv $jsonRows[$i].fair_value (RD '.000000001')|Out-Null
    $jsonProb+=$jp;$jsonWeighted+=$jp*$jv
}
Assert-Close 'JSON probability sum' $jsonProb (RD '1') (RD '.000000001')|Out-Null
if([math]::Round($jsonWeighted,2,[MidpointRounding]::AwayFromZero) -ne $weightedRounded){throw 'Rounded JSON weighted-value mismatch'}

Write-Output "KNOWN 100/4=25.00"
Write-Output "SOURCE_INPUTS old_ic=$(RF $reviewOldIC 3) corrected_ic=$(RF $reviewCorrectIC 3) corrected_L=$(RF $reviewCorrectL 9)"
foreach($s in $reviewSets){
    Write-Output "SET $($s.Name) weighted=$(RF $s.Weighted 6)"
    foreach($x in $s.Results){Write-Output "VALUE $($x.Id)=$(RF $x.Value 6) pv_explicit=$(RF $x.PVExplicit 6) pv_terminal=$(RF $x.PVTV 6) unfloored=$(RF $x.Unfloored 6)"}
}
Write-Output "EFFECTS R1=$(RF $r1 6) R2=$(RF $r2 6) R3=$(RF $r3 6)"
Write-Output "CHECK max_expected_error=$(RF $maxExpectedError 12) max_prior_schedule_error=$(RF $maxPriorScheduleError 12) bridge=$(RF $maxBridge 12) operating_bs=$(RF $maxBS 12) date_errors=$dateErrors probability=$(RF $prob 12)"
Write-Output "PARTITION O1=$($class.O1) O2=$($class.O2) O3=$($class.O3) O4=$($class.O4) O5=$($class.O5)"
Write-Output "FINAL weighted_exact=$(RF $weightedExact 6) weighted_rounded=$(RF $weightedRounded 2) json_weighted=$(RF $jsonWeighted 6)"
Write-Output "R3_REVERSAL_BOUND O1=$(RF ($reviewSets[2].Results[0].Value-$reviewSets[3].Results[0].Value) 6) O2=$(RF ($reviewSets[2].Results[1].Value-$reviewSets[3].Results[1].Value) 6) weighted=$(RF (-$r3) 6)"
Write-Output 'JSON_BEGIN'
Write-Output $json
Write-Output 'JSON_END'
