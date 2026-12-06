param([switch]$SkipExport)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Primary-source anchors. AMD Q3 10-Q: balance sheet, Note 9, and diluted EPS.
# AMD November 23 S-3: 1,656,317,509 common plus 466,267 equivalents.
# AMD November 3 prepared remarks, pp. 4-6 and 8: revised FY27 direction and Q4 mix.
$valuationDate = [datetime]'2026-12-04'
$lastReported = [datetime]'2026-09-26'
$fiscal26End = [datetime]'2026-12-26'
$fiscal27End = [datetime]'2027-12-25'
$reportedStock = [decimal]1656317509
$exchangeableStock = [decimal]466267
$dilutionProxy = [decimal]25000000
$shortTermCash = [decimal]'15.776'
$facePrincipal = [decimal[]]('.625','1.250','.750','1.500','.500','1.000','1.000','.500')
$noteCoupons = [decimal[]]('.04319','.046','.02375','.05','.03924','.0525','.055','.04393')
$fy26Ytd = [decimal]'35.166'
$fy26Q4Guidance = [decimal]17
$minimumOpenAIExercise = [decimal]'.05'
$revisedQ4Mix = [decimal[]]('12.819','2.453','.520','1.208')
$revisedFY27Units = '20 .27 1.20 3.80 .73 6 10.95 .90 227 .225 .196 27 .079 7 .30 2000 7.5 310'
$stageNames = @('Original','Opening ramp','Terminal returns','Contract timing')

function Parse($line) {
    foreach ($token in $line -split ' ') { [decimal]::Parse($token, [Globalization.CultureInfo]::InvariantCulture) }
}
function Sum($items) {
    [decimal]$result = 0
    foreach ($item in $items) { $result += $item }
    $result
}
function Dot($a,$b) {
    [decimal]$result = 0
    for ($i=0; $i -lt $a.Count; $i++) { $result += $a[$i] * $b[$i] }
    $result
}
function Blend($first,$second,[decimal]$share) {
    for ($j=0; $j -lt $first.Count; $j++) { (1-$share)*$first[$j] + $share*$second[$j] }
}
function PlannedPath($first,$center,$last,[int]$p,[int]$pre,[int]$end) {
    if ($p -le $pre) {
        Blend (Parse $first) (Parse $center) (([decimal]$p-1)/($pre-1))
    } else {
        Blend (Parse $center) (Parse $last) (([decimal]$p-$pre)/($end-$pre))
    }
}
function ProductSales($u) {
    $u[0]*$u[1]*$u[2]*$u[3]
    $u[4]*$u[5]*$u[6]
    $u[4]*$u[5]*$u[7]
    $u[8]*$u[9]*$u[10]
    $u[11]*$u[12]
    $u[13]*$u[14]
    $u[15]*$u[16]*$u[17]/[decimal]1000000
}
function CaseDrivers($knots,$first,[int]$p,[int]$end) {
    if ($p -eq 1) { Parse $first; return }
    if ($p -eq $end-1) {
        $endDrivers = @(Parse $knots[$end])
        foreach ($column in 0,4,8,11,13,15) { $endDrivers[$column] /= [decimal]'1.046' }
        return $endDrivers
    }
    $left = 1
    $leftDrivers = $first
    foreach ($right in ($knots.Keys | Sort-Object)) {
        if ($p -le $right) {
            Blend (Parse $leftDrivers) (Parse $knots[$right]) (([decimal]$p-$left)/($right-$left))
            return
        }
        $left = $right
        $leftDrivers = $knots[$right]
    }
    throw "Missing sales drivers for year $p."
}
function Denominator([decimal]$discount,[int]$years) {
    [decimal]$out = 1
    for ($n=0; $n -lt $years; $n++) { $out *= 1+$discount }
    $out
}
function Check([string]$name,[decimal]$actual,[decimal]$expected,[decimal]$tolerance = [decimal]'0.000000001') {
    if ([Math]::Abs($actual-$expected) -gt $tolerance) { throw "${name}: expected $expected, found $actual." }
}
Check '121 discounted for two years at 10%' (121/(Denominator ([decimal]'.10') 2)) 100 0

[decimal]$annualCoupon = Dot $facePrincipal $noteCoupons
[decimal]$openingDebt = Sum $facePrincipal
[decimal]$sharesAtDate = ($reportedStock + $exchangeableStock + $dilutionProxy)/1000000000
[decimal]$quarterDays = ($fiscal26End-$lastReported).Days
[decimal]$elapsed = ($valuationDate-$lastReported).Days/$quarterDays
[decimal]$priorStub = 1-$elapsed
[decimal]$excludedStub = ($fiscal27End-$valuationDate.AddYears(1)).Days/[decimal]91
[decimal]$reportedWC = [decimal]$September.AR + [decimal]$September.Inv + [decimal]$September.Pre - [decimal]$September.AP - [decimal]$September.Acc
[decimal]$invested = $MinCash + $reportedWC + [decimal]$September.PPE + [decimal]$September.Int + [decimal]$September.Good + [decimal]$September.OtherAssets - [decimal]$September.OtherLiab - $ExtraLiquid
[decimal]$debtShare = $openingDebt/$invested
[decimal]$stubCash = $elapsed * (([decimal]$PostQuarter.Q4EBIT-$annualCoupon/4)*(1-[decimal]$PostQuarter.Q4Tax) + [decimal]$PostQuarter.Q4DA - [decimal]$PostQuarter.Q4Capex - [decimal]$PostQuarter.Q4WC)
[decimal]$liquidAssets = $shortTermCash + $ExtraLiquid + $stubCash - [decimal]$PostQuarter.OctEquity - [decimal]$PostQuarter.TaalasCash - $MinCash
Check 'notes at face' $openingDebt 7.125
Check 'annual note coupons' $annualCoupon .32639125
Check 'share denominator' $sharesAtDate 1.681783776
Check 'September invested capital' $invested 63.044
Check 'calendar pro rata included Q4 days' ($priorStub*$quarterDays) 22
Check 'calendar excluded Q4 FY27 days' ($excludedStub*91) 21
Check 'discount rate' ($Treasury+$Erp) .097
Check 'Q4 midpoint' (Sum $revisedQ4Mix) $fy26Q4Guidance

function RunCase([string]$id,[int]$stage,[string]$mode='Base') {
    [decimal]$rate = $Treasury+$Erp
    if ($mode -eq 'Minus100') { $rate -= [decimal]'.01' }
    if ($mode -eq 'Plus100') { $rate += [decimal]'.01' }
    if ($id -eq 'F') {
        [decimal]$residual = (Sum $Recovery.Assets)-(Sum $Recovery.Claims)
        [decimal]$price = $residual/(Denominator $rate $Recovery.Year)/$sharesAtDate
        return [pscustomobject]@{ID=$id;Name='Commitment Restructuring';Prob=$Recovery.Prob;Mode=$mode;Stage=$stage;Value=[Math]::Max([decimal]0,$price);Unfloored=$price;Rows=@()}
    }

    $profile = $Profiles[$id]
    [int]$end = $profile.Years
    [int]$pre = $profile.Pre
    [decimal]$return = $profile.Return
    if ($return -eq 0 -or ($stage -ge 2 -and $id -in 'B','C','G')) { $return = $rate }
    [decimal]$funding = $debtShare
    if ($mode -eq 'NoNewDebt') { $funding = 0 }
    $first = $CommonP1
    $q4Mix = $Q4Revenue
    if ($stage -ge 1) { $first = $revisedFY27Units; $q4Mix = $revisedQ4Mix }
    $fiscal27Sales = @(ProductSales (Parse $first))
    $groups = @(0,0,0,1,2,2,3)
    $segment27Sales = @((Sum $fiscal27Sales[0..2]), $fiscal27Sales[3], (Sum $fiscal27Sales[4..5]), $fiscal27Sales[6])
    $inputAdditions = @(Parse $profile.Add)
    $committedCharges = @(Parse $profile.Loss)
    $shock = [decimal[]]('.12','.25','.25','.22','.11','.11','.08')
    $goodwill = [decimal]$September.Good + [decimal]'5.77'
    $q4NewIntangibles = [decimal]$PostQuarter.WorldLabsStock + [decimal]$PostQuarter.TaalasCash + [decimal]$PostQuarter.TaalasStock - [decimal]'5.77'
    [decimal]$intangibles = [decimal]$September.Int + $q4NewIntangibles - $elapsed*[decimal]'.85'
    [decimal]$plant = [decimal]$September.PPE + $elapsed*([decimal]$PostQuarter.Q4Capex-[decimal]'.30')
    [decimal]$otherAssets = [decimal]$September.OtherAssets + [decimal]$PostQuarter.OctEquity - $ExtraLiquid
    [decimal]$fixedLiabilities = $September.OtherLiab
    [decimal]$receivables = [decimal]$September.AR + $elapsed*[decimal]$PostQuarter.Q4WC
    [decimal]$inventory = $September.Inv
    [decimal]$prepaid = $September.Pre
    [decimal]$payables = $September.AP
    [decimal]$accrued = $September.Acc
    [decimal]$debt = $openingDebt
    [decimal]$interest = $annualCoupon
    [decimal]$equity = $MinCash+$receivables+$inventory+$prepaid+$plant+$intangibles+$goodwill+$otherAssets-$payables-$accrued-$fixedLiabilities-$debt
    [decimal]$priorSales = $fy26Ytd + $fy26Q4Guidance
    $rows = [Collections.Generic.List[object]]::new()

    for ($p=1; $p -le $end; $p++) {
        $physicalUnits = @(CaseDrivers $Drivers[$id] $first $p $end)
        $normalSales = @(ProductSales $physicalUnits)
        [decimal]$cycle = 0
        if ($p -eq 2) { $cycle = 1 }
        if ($p -eq 3) { $cycle = [decimal]'.34' }
        if ($end -eq 20 -and $LaterCycles.ContainsKey($p)) { $cycle = [decimal]$LaterCycles[$p] }
        $actualSales = @(
            for ($j=0; $j -lt 7; $j++) {
                $seg = $groups[$j]
                if ($p -eq 1) {
                    $annual = $normalSales[$j]
                    $q4Share = $annual/$segment27Sales[$seg]
                    $annual - $annual*$FY27Q4Share[$seg]*$excludedStub + $q4Mix[$seg]*$q4Share*$priorStub
                } else { $normalSales[$j]*(1-$cycle*$shock[$j]) }
            }
        )
        [decimal]$sales = Sum $actualSales
        [decimal]$dc = Sum $actualSales[0..2]
        [decimal]$designScale = $sales
        if ($p -ne 1) { $designScale += [decimal]'.58'*((Sum $normalSales)-$sales) }
        $bom = @(PlannedPath $StartCost $profile.CostPre $profile.CostEnd $p $pre $end)
        $ops = @(PlannedPath $StartOp $profile.OpPre $profile.OpEnd $p $pre $end)
        $working = @(PlannedPath $StartWC $profile.WcPre $profile.WcEnd $p $pre $end)
        $invest = @(PlannedPath $StartCap $profile.CapPre $profile.CapEnd $p $pre $end)
        [decimal]$cogs = (Dot $actualSales $bom) + [decimal]'.018'*$cycle*$sales
        if ($id -eq 'E' -and $p -in 2,3,4) { $cogs += [decimal]'.085'*$sales }
        [decimal]$research = $designScale*$ops[0]
        [decimal]$selling = $designScale*$ops[1]
        [decimal]$employeeEquity = $designScale*$ops[2]
        [decimal]$capex = $sales*$invest[0] + $dc*$invest[1]
        [decimal]$intAmort = [Math]::Min($intangibles,$AcquiredAmortization[$p-1])
        [decimal]$depr = [Math]::Min($plant+$capex,($plant+$capex/2)*$PhysicalDecay)
        [decimal]$charges = $sales*[decimal]'.002'
        [decimal]$additional = 0
        if ($p -le 5) { $charges=$committedCharges[$p-1]; $additional=$inputAdditions[$p-1] }
        [decimal]$previousWC = $receivables+$inventory+$prepaid-$payables-$accrued
        $receivables = $sales*$working[0]/365
        $inventory = $cogs*($working[1]+19*$cycle)/365
        $payables = $cogs*$working[2]/365
        $prepaid = $sales*$working[3]
        $accrued = $sales*$working[4]
        if ($mode -eq 'PreFade' -and $p -gt $pre) {
            $freeze = $rows[$pre-1]
            [decimal]$scale = $sales/$freeze.Revenue
            $receivables=$freeze.AR*$scale; $inventory=$freeze.Inv*$scale
            $payables=$freeze.AP*$scale; $prepaid=$freeze.Prepaid*$scale; $accrued=$freeze.Acc*$scale
            $capex=$freeze.Capex*$scale
            $intAmort = [Math]::Min($intAmort,$freeze.DA*$scale)
            $depr = $freeze.DA*$scale-$intAmort
            if ($depr -gt $plant+$capex) { throw "Fixed-asset balance exhausted in $id, $p." }
        }
        [decimal]$da = $depr+$intAmort
        [decimal]$ebit = $sales-($cogs+$research+$selling+$employeeEquity+$charges+$da)
        if ($p -eq 1) {
            [decimal]$periodContribution = $priorStub*([decimal]$PostQuarter.Q4EBIT - $fy26Q4Guidance*($ebit+$charges)/$sales)
            $selling -= $periodContribution
            $ebit += $periodContribution
        }
        if ($mode -eq 'PreFade' -and $p -gt $pre) {
            $selling += $ebit-$sales*$freeze.Margin
            $ebit = $sales*$freeze.Margin
        }
        [decimal]$wc = $receivables+$inventory+$prepaid-$payables-$accrued
        [decimal]$deltaWC = $wc-$previousWC
        [decimal]$taxRate = $CashRateStart + ($CashRateEnd-$CashRateStart)*([Math]::Min($p,8)-1)/7
        [decimal]$credit = 0
        if ($p -le $TaxBenefits.Count) { $credit = $TaxBenefits[$p-1] }
        [decimal]$tax = [Math]::Max([decimal]0,($ebit-$interest)*$taxRate-$credit)
        [decimal]$net = $ebit-$interest-$tax
        [decimal]$otherReinvestment = $sales*$invest[2]+$additional
        if ($p -gt $pre) {
            [decimal]$netTarget = $Growth/$return*[Math]::Max([decimal]0,$ebit*(1-$taxRate))
            [decimal]$otherTarget = [Math]::Max([decimal]0,$netTarget-$capex+$da-$deltaWC)
            [decimal]$fade = ([decimal]$p-$pre)/($end-$pre)
            $otherReinvestment = (1-$fade)*$otherReinvestment+$fade*$otherTarget
        }
        [decimal]$netUses = $capex-$da+$deltaWC+$otherReinvestment
        [decimal]$newDebt = [Math]::Max(-$debt,$funding*$netUses)
        [decimal]$ownerCash = $net+$da-$capex-$deltaWC-$otherReinvestment+$newDebt
        $debt += $newDebt
        $equity += $net-$ownerCash
        $plant += $capex-$depr
        $intangibles -= $intAmort
        $otherAssets += $otherReinvestment
        [decimal]$assets = $MinCash+$receivables+$inventory+$prepaid+$plant+$intangibles+$goodwill+$otherAssets
        [decimal]$liabilities = $payables+$accrued+$fixedLiabilities
        [decimal]$identity = $assets-$liabilities-$debt-$equity
        Check "$id P$p asset identity" $identity 0
        [decimal]$disc = Denominator $rate $p
        $rows.Add([pscustomobject]@{
            ID=$id;Period=$p;Date=$valuationDate.AddYears($p).ToString('yyyy-MM-dd');Revenue=$sales;Growth=$sales/$priorSales-1;
            DC=$dc;CPU=$actualSales[0];GPU=$actualSales[1];Systems=$actualSales[2];Client=$actualSales[3];Gaming=(Sum $actualSales[4..5]);Embedded=$actualSales[6];
            Cycle=$cycle;CashCOGS=$cogs;Research=$research;SalesAdmin=$selling;SBC=$employeeEquity;NetLeaseCloudExpense=$charges;
            DA=$da;PhysicalDA=$depr;IntDA=$intAmort;EBIT=$ebit;Margin=$ebit/$sales;Interest=$interest;CashTax=$tax;NI=$net;
            Capex=$capex;ChangeWC=$deltaWC;Other=$otherReinvestment;NetInvestment=$netUses;NetBorrow=$newDebt;Owner=$ownerCash;
            DiscountFactor=$disc;PV=$ownerCash/$disc;Cash=$MinCash;AR=$receivables;Inv=$inventory;Prepaid=$prepaid;AP=$payables;
            Acc=$accrued;PPE=$plant;Intangible=$intangibles;Goodwill=$goodwill;OtherOpAssets=$otherAssets;OtherOpLiab=$fixedLiabilities;
            Assets=$assets;Liab=$liabilities;NWC=$wc;Debt=$debt;Equity=$equity;BalanceCheck=$identity
        })
        $interest += $newDebt*$NewCoupon
        if ($Maturity.ContainsKey($p)) { $interest += [decimal]$Maturity[$p]*($NewCoupon-[decimal]$MaturityCoupon[$p]) }
        $priorSales = $sales
    }
    $last = $rows[$end-1]
    [decimal]$terminalRevenue = $last.Revenue*(1+$Growth)
    [decimal]$terminalEBIT = $last.EBIT*(1+$Growth)
    [decimal]$nopat = $terminalEBIT*(1-$CashRateEnd)
    [decimal]$terminalNI = $nopat-$interest*(1-$CashRateEnd)
    [decimal]$terminalUse = $nopat*$Growth/$return
    [decimal]$terminalNB = $funding*$terminalUse
    [decimal]$terminalFlow = $terminalNI-$terminalUse+$terminalNB
    [decimal]$terminalValue = $terminalFlow/($rate-$Growth)
    [decimal]$terminalPV = $terminalValue/(Denominator $rate $end)
    [decimal]$explicitPV = Sum $rows.PV
    [decimal]$warrants = [decimal]$profile.Warrants/1000
    [decimal]$latePV = Sum @($rows | Where-Object Period -gt $WarrantYr | ForEach-Object PV)
    [decimal]$strike = $sharesAtDate*[decimal]'.01'/(Denominator $rate $WarrantYr)
    [decimal]$claim = [Math]::Max([decimal]0,($terminalPV+$latePV-$strike)*$warrants/($sharesAtDate+$warrants))
    if ($stage -ge 3 -and $id -eq 'A') {
        Check 'minimum early expiration pool' ([decimal]$profile.Warrants/1000-[decimal]'.160') $minimumOpenAIExercise
        $claim += $rows[$WarrantYr-1].PV*$minimumOpenAIExercise/($sharesAtDate+$minimumOpenAIExercise)
    }
    [decimal]$price = ($explicitPV+$terminalPV+$liquidAssets-$claim)/$sharesAtDate
    [pscustomobject]@{
        ID=$id;Name=$profile.Name;Prob=[decimal]$profile.Prob;Mode=$mode;Stage=$stage;Value=[Math]::Max([decimal]0,$price);
        Unfloored=$price;R=$return;Reinvest=$Growth/$return;Rate=$rate;G=$Growth;L=$funding;Years=$end;Pre=$pre;
        P1=$rows[0].Revenue;P5=$rows[4].Revenue;P10=$rows[9].Revenue;Last=$last;
        PVFlows=$explicitPV;TerminalRevenue=$terminalRevenue;TerminalEBIT=$terminalEBIT;TerminalNOPAT=$nopat;
        TerminalNI=$terminalNI;TerminalInvestment=$terminalUse;TerminalBorrow=$terminalNB;TerminalFlow=$terminalFlow;
        TerminalValue=$terminalValue;TerminalPV=$terminalPV;Excess=$liquidAssets;Claim=$claim;Warrants=$warrants;Rows=$rows.ToArray()
    }
}
function Mark([decimal]$amount) { [Math]::Round($amount,2,[MidpointRounding]::AwayFromZero) }
function Portfolio($cases,[switch]$Printed) {
    [decimal]$total = 0
    foreach ($case in $cases) {
        if ($Printed) { $total += $case.Prob*(Mark $case.Value) }
        else { $total += $case.Prob*$case.Value }
    }
    $total
}

$casesByStage = @{}
$casesInOrder = 'A','B','C','D','E','F','G'
foreach ($stage in 0..3) { $casesByStage[$stage] = @(foreach ($id in $casesInOrder) { RunCase $id $stage }) }
$recovered = $casesByStage[0]
$final = $casesByStage[3]
Check 'probabilities' (Sum $final.Prob) 1 0
foreach ($case in $final) {
    if ($case.Prob -ge [decimal]'.10') { Check "$($case.ID) probability step" ($case.Prob%[decimal]'.05') 0 0 }
    else { Check "$($case.ID) minimum probability step" ($case.Prob%[decimal]'.01') 0 0 }
    if ($case.ID -ne 'F') { Check "$($case.ID) terminal reinvestment" $case.TerminalInvestment ($case.G/$case.R*$case.TerminalNOPAT) }
}

$originalValues = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$originalSchedules = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$fields = @('Revenue','Growth','DC','CPU','GPU','Systems','Client','Gaming','Embedded','Cycle','CashCOGS','Research','SalesAdmin','SBC','NetLeaseCloudExpense','DA','PhysicalDA','IntDA','EBIT','Margin','Interest','CashTax','NI','Capex','ChangeWC','Other','NetInvestment','NetBorrow','Owner','DiscountFactor','PV','Cash','AR','Inv','Prepaid','PPE','Intangible','Goodwill','OtherOpAssets','AP','Acc','OtherOpLiab','Assets','Liab','NWC','Debt','Equity','BalanceCheck')
$comparison = foreach ($case in $recovered) {
    $original = $originalValues | Where-Object ID -eq $case.ID
    [decimal]$maxDiff = 0
    $fileRows = @($originalSchedules | Where-Object ID -eq $case.ID)
    for ($i=0; $i -lt $case.Rows.Count; $i++) {
        foreach ($field in $fields) {
            [decimal]$gap = $case.Rows[$i].$field-[decimal]$fileRows[$i].$field
            $maxDiff = [Math]::Max($maxDiff,[Math]::Abs($gap))
        }
    }
    Check "$($case.ID) independently reconstructed model value" ($case.Value-[decimal]$original.Value) 0
    Check "$($case.ID) independently reconstructed model rows" $maxDiff 0
    [pscustomobject]@{ID=$case.ID;Modeled=[decimal]$original.Value;Recomputed=$case.Value;Delta=$case.Value-[decimal]$original.Value;MaxScheduleDifference=$maxDiff;Cells=$case.Rows.Count*$fields.Count}
}
$sens = foreach ($id in $casesInOrder) {
    [pscustomobject]@{ID=$id;Minus100=(RunCase $id 3 'Minus100').Value;Plus100=(RunCase $id 3 'Plus100').Value;
        NoNewDebt=(RunCase $id 3 'NoNewDebt').Value;PreFade=(RunCase $id 3 'PreFade').Value}
}
$log = foreach ($p in 1..3) {
    for ($i=0; $i -lt $final.Count; $i++) {
        $old=$casesByStage[$p-1][$i]
        $new=$casesByStage[$p][$i]
        if ([Math]::Abs($old.Value-$new.Value) -lt [decimal]'.000000001') { continue }
        [pscustomobject]@{Finding="F$p";ID=$old.ID;BeforeProbability=$old.Prob;AfterProbability=$new.Prob;Before=(Mark $old.Value);After=(Mark $new.Value)}
    }
}
foreach ($case in $final) {
    $rerun = RunCase $case.ID 3
    Check "$($case.ID) corrected rerun value" $rerun.Value $case.Value 0
    if ($case.ID -eq 'F') { continue }
    foreach ($row in $rerun.Rows) {
        Check "$($case.ID) P$($row.Period) income identity" ($row.EBIT-$row.Interest-$row.CashTax) $row.NI
        Check "$($case.ID) P$($row.Period) owner identity" ($row.NI+$row.DA-$row.Capex-$row.ChangeWC-$row.Other+$row.NetBorrow) $row.Owner
        Check "$($case.ID) P$($row.Period) revenue identity" ($row.DC+$row.Client+$row.Gaming+$row.Embedded) $row.Revenue
    }
    $directValue = ((Sum $rerun.Rows.PV) + $rerun.TerminalFlow/($rerun.Rate-$rerun.G)/(Denominator $rerun.Rate $rerun.Years) + $rerun.Excess - $rerun.Claim)/$sharesAtDate
    Check "$($case.ID) independently summed DCF" $directValue $case.Unfloored
}
$jsonLines = foreach ($case in $final) {
    '  {"name": "'+$case.Name+'", "probability": '+$case.Prob.ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)+', "fair_value": '+(Mark $case.Value).ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)+'}'
}
$json = "[`n"+($jsonLines -join ",`n")+"`n]"
$parsed = $json | ConvertFrom-Json
[decimal]$checkJson=0
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $parsed[$i].name -ne $final[$i].Name) { throw 'JSON shape or name check failed.' }
    Check 'JSON probability' ([decimal]$parsed[$i].probability) $final[$i].Prob 0
    Check 'JSON value' ([decimal]$parsed[$i].fair_value) (Mark $final[$i].Value) 0
    $checkJson += [decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
}
Check 'JSON reconstruction of displayed weighted value' $checkJson (Portfolio $final -Printed) 0

if (!$SkipExport) {
    $recovered.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-original-rebuild.csv') -NoTypeInformation
    $final.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-schedules.csv') -NoTypeInformation
    $final | Select-Object * -ExcludeProperty Rows,Last | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $sens | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $log | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-check.json') -Encoding UTF8
}
'Started from individually reported principal, coupons, September working capital and November shares.'
"r=$($Treasury+$Erp) shares=$sharesAtDate leverage=$debtShare excess=$liquidAssets cash bridge=$stubCash"
"Original compared line by line before reading outside views"
$comparison | Format-Table -AutoSize
foreach ($p in 0..3) {
    $stageCases=$casesByStage[$p]
    [decimal]$printed=Portfolio $stageCases -Printed
    "{0} | {1:N8} unrounded | {2:N5} from printed rows | {3:N2} displayed" -f $stageNames[$p],(Portfolio $stageCases),$printed,(Mark $printed)
}
$final | Select-Object ID,Name,Prob,Value,P1,P5,P10,R,TerminalNOPAT,TerminalInvestment,TerminalPV,PVFlows,Claim | Format-Table -AutoSize
$sens | Format-Table -AutoSize




