param([switch]$Export)
$ErrorActionPreference = 'Stop'
# The earlier file supplies product assumptions only. No produced earnings, cash-flow,
# capital or valuation schedules are read until the independently rebuilt cases finish.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$actual = @{
    Revenue26Ytd = [decimal]336.447; Revenue25Ytd = [decimal]334.352; Revenue25 = [decimal]447.567
    Operating26Ytd = [decimal]23.544; Common26Ytd = [decimal]15.874; QuarterRevenue = [decimal]112.694
    ShortDebt = [decimal]5.617; LongDebt = [decimal]68.714
    TotalEquity = [decimal]104.129; Nonredeemable = [decimal]6.033; Redeemable = [decimal]1.416
    BasicShares = [decimal]0.896022611; DilutiveShares = [decimal]0.005
    Plant = [decimal]10.950; Intangibles = [decimal]20.377; Receivables = [decimal]20.543 + 27.577
    Prepaid = [decimal]8.926; Claims = [decimal]39.352; Payables = [decimal]39.560; Unearned = [decimal]3.397
    AcquisitionPayable = [decimal]1.5
}
$auditDebt = $actual.ShortDebt + $actual.LongDebt
$auditMinority = $actual.Nonredeemable + $actual.Redeemable
$auditCommonEquity = $actual.TotalEquity - $actual.Nonredeemable
$auditCapital = $auditDebt + $actual.TotalEquity + $actual.Redeemable
$auditNwc = $actual.Receivables + $actual.Prepaid - $actual.Claims - $actual.Payables - $actual.Unearned + $actual.AcquisitionPayable
$auditShares = $actual.BasicShares + $actual.DilutiveShares
$auditL = $auditDebt / $auditCapital
$auditRate = [decimal]0.0508 + [decimal]0.0462
$g = [decimal]0.035
$q = $Fiscal26Quarter4
$qSegments = [decimal[]]@(
    ([decimal]$q.Employer + [decimal]$q.Medicare + [decimal]$q.Medicaid + [decimal]$q.OtherUhc),
    $q.Health,$q.Insight,$q.Rx,(-[decimal]$q.InterOptum - [decimal]$q.Affiliate)
)
[decimal]$qRevenue = 0
foreach ($entry in $qSegments) { $qRevenue += $entry }
$qInvestment = [decimal]$q.Capex + [decimal]$q.NwcUse + [decimal]$q.OperatingCapitalUse - [decimal]$q.DA
$elapsed = [decimal]65/92
$remain = [decimal]27/92
$stressDrop = [decimal]32.358/371.622 - [decimal]18.964/447.567

function Factor([decimal]$rate, [int]$count) {
    [decimal]$factor = 1
    for ($j = 1; $j -le $count; $j++) { $factor *= 1 + $rate }
    return $factor
}
function Close-To([decimal]$x,[decimal]$y,[string]$description) {
    if ([math]::Abs([decimal]($x-$y)) -gt [decimal]0.000000001) { throw "$description $x differs from $y" }
}
Close-To (121 / (Factor 0.10 2)) 100 'Known PV'
Close-To $auditNwc -23.763 'Published opening WC bridge'
Close-To $auditL $DebtShare 'Filed capital structure'
Close-To $auditShares $DilutedShares 'Share count'

$commercialGrowth = [decimal[]]@(-0.025,-0.008,0.004,0.006,0.008,0.006,0.006,0.005,0.004,0.003)
$adminGrowth = [decimal[]]@(0.026,0.023,0.022,0.020,0.019,0.017,0.016,0.015,0.014,0.013)
$generalYield = [decimal[]]@(0.045,0.046,0.045,0.043,0.041,0.040,0.038,0.036,0.035,0.034)
$premiumGrowth = [decimal[]]@(0.053,0.053,0.051,0.049,0.047,0.047,0.041,0.040,0.038,0.037)
$scriptGrowth = [decimal[]]@(0,0.017,0.020,0.019,0.017,0.014,0.013,0.012,0.011,0.010)
$commercialCosts = [decimal[]]@(0.873,0.868,0.861,0.857,0.854,0.899,0.881,0.862,0.858,0.858)
$medicaidCosts = [decimal[]]@(0.943,0.941,0.933,0.930,0.928,0.967,0.951,0.936,0.933,0.933)
$claimsShock = [decimal[]]@(0,0,0,0,0,0.012,0.006,0,0,0)
$capitalSpend = [decimal[]]@(0.0078,0.0081,0.0082,0.0083,0.0082,0.0083,0.0082,0.0080,0.0078,0.0077)
$amortization = [decimal[]]@(0.0090,0.0089,0.0087,0.0085,0.0082,0.0080,0.0079,0.0078,0.0077,0.0077)
$netPayables = [decimal[]]@(-0.051,-0.050,-0.050,-0.049,-0.049,-0.047,-0.047,-0.048,-0.048,-0.048)

function Rebuild([string]$id, [int]$stage, [decimal]$discount, [switch]$Freeze, [switch]$UnleveredFunding) {
    $case = $Paths[$id]
    $debtShareForCase = if ($UnleveredFunding) { [decimal]0 } else { $auditL }
    $fund = [decimal]0.052 + [decimal]$case.FundingSpread
    $debt = $auditDebt + $qInvestment * $elapsed * $auditL
    $common = $auditCommonEquity + $qInvestment * $elapsed * (1 - $auditL)
    $plant = $actual.Plant + $elapsed * ([decimal]$q.Capex - [decimal]0.65)
    $intang = $actual.Intangibles - $elapsed * [decimal]0.42
    $wc = $auditNwc + $elapsed * [decimal]$q.NwcUse
    $other = $debt + $common + $auditMinority - $plant - $intang - $wc
    [decimal]$prevNew = 0
    [decimal]$prevPremium = 332
    [decimal]$prevSales = $actual.Revenue26Ytd + $qRevenue
    [decimal]$periodPV = 0
    [decimal]$cycle = 0
    [decimal]$caseReturn = $case.R
    if ($stage -ge 1 -and $id -eq 'C') { $caseReturn = $script:scopeC }
    if ($stage -ge 2 -and $id -eq 'D') { $caseReturn = $script:scopeD }
    $factorProduct = @{}
    foreach ($k in 'rv','rp','av','ap','mp','sup','kp','global','float','hc','vis','vf','tx','tf','seat','sf','proj','bank','rx','drug','fee') {
        $factorProduct[$k] = [decimal]1
    }
    $data = for ($n=1; $n -le 10; $n++) {
        $i = $n-1
        $infl = $generalYield[$i]
        $aso = $adminGrowth[$i]
        $trade = [decimal]$case.Premium[$i] - [decimal]$Paths.A.Premium[$i]
        $lag = $claimsShock[$i]
        $trend = @{
            rv=$commercialGrowth[$i]+$trade/5; rp=$premiumGrowth[$i]; av=$aso+$trade/5
            ap=$infl-0.012; mp=$case.Premium[$i]; sup=$infl; kp=$premiumGrowth[$i]+$trade/4
            global=$infl; float=$infl; hc=$infl+$trade/3; vis=$aso/2+$trade/2; vf=$infl
            tx=$aso+$trade/3; tf=$infl-0.008; seat=$aso+$trade/3; sf=$infl; proj=$infl+$trade/3
            bank=$infl+0.008; rx=$scriptGrowth[$i]+$trade/3; drug=$infl+0.003; fee=$infl+$scriptGrowth[$i]
        }
        foreach ($k in $trend.Keys) { $factorProduct[$k] *= 1 + [decimal]$trend[$k] }
        $risk = [decimal]66 * $factorProduct.rv * $factorProduct.rp
        $administrative = [decimal]9.102 * $factorProduct.av * $factorProduct.ap
        $senior = [decimal]$case.MA[$i] * [decimal]19.65 * $factorProduct.mp + [decimal]21 * $factorProduct.sup
        $state = [decimal]$case.Medicaid[$i]*[decimal]14.25*$factorProduct.kp
        $insured = $senior+$state+$risk
        $global = [decimal]3.90*$factorProduct.global
        $insuranceRevenue = $insured+$administrative+$global+[decimal]2.20*$factorProduct.float
        $insuranceEbit = $insuranceRevenue*(1-[decimal]0.0016) -
            $risk*($commercialCosts[$i]+$lag+[decimal]0.079) -
            $senior*([decimal]$case.MAClaims[$i]+$lag+[decimal]0.073) -
            $state*($medicaidCosts[$i]+$lag+[decimal]0.045) -
            $administrative*[decimal]0.82 - $global*[decimal]0.92
        $newRisk = [decimal]$case.NewExternal[$i] * ([decimal]14+[decimal]0.8*[math]::Max(0,$n-5))
        $oldRisk = [decimal]$case.HealthLives[$i]*[decimal]14.15*$factorProduct.hc
        $visits = [decimal]35.7*$factorProduct.vis*$factorProduct.vf
        $clinical = $oldRisk+$newRisk+$visits
        $clinicalEbit = ($oldRisk+$newRisk)*(1-[decimal]$case.HealthClaims[$i]-[decimal]0.041) +
            $visits*([decimal]0.070-$lag) - $newRisk*[decimal]0.014 - ($newRisk-$prevNew)*[decimal]0.035
        $platform = [decimal]10.6*$factorProduct.tx*$factorProduct.tf + [decimal]4.68*$factorProduct.seat*$factorProduct.sf
        $projects = [decimal]4.90*$factorProduct.proj
        $bank = [decimal]15.75*[decimal]0.079*$factorProduct.bank
        $insight = $platform+$projects+$bank
        $insightEbit = $platform*([decimal]0.256-$lag/3)+$projects*[decimal]0.11+$bank*[decimal]0.36
        $scriptSales = [decimal]150.72*$factorProduct.rx*$factorProduct.drug
        $fees = [decimal]2.80*$factorProduct.fee
        $pharmaGross = $scriptSales+$fees
        $lost = $pharmaGross*[decimal]0.388*(1-[decimal]$case.FeeRetention[$i])
        $rx = $pharmaGross-$lost
        $rxEbit = $scriptSales*(1-[decimal]$case.RxAcquisition-[decimal]0.001-[decimal]0.036-$lag/4)+
            $fees*[decimal]0.31-$lost*[decimal]0.077
        $eliminations = ($clinical-$newRisk)*[decimal]0.620+$insight*[decimal]0.635+$pharmaGross*[decimal]0.612
        $full = $insuranceRevenue+$clinical+$insight+$rx-$eliminations
        $op = $insuranceEbit+$clinicalEbit+$insightEbit+$rxEbit-[decimal]$case.Separation[$i]
        if ($n -eq 6) { $op = [math]::Min([decimal]$op,[decimal]($full*($peakMargin-$stressDrop))) }
        if ($n -ge 4 -and $n -le 9) { $cycle += $op/$full }
        if ($n -eq 10) { $op = [math]::Min([decimal]$op,[decimal]($full*$cycle/6)) }
        $slice = if ($n -eq 1) { 1-$remain*[decimal]0.255 } else { [decimal]1 }
        $revenue = $full*$slice
        $op *= $slice
        if ($n -eq 1) { $revenue += $qRevenue*$remain; $op += [decimal]$q.Operating*$remain }
        if ($n -ge 6 -and $Freeze) { $op = $revenue*$peakMargin }
        if ($n -eq 5) { $peakMargin = $op/$revenue }
        $capRatio = $capitalSpend[$i]+$newRisk/$revenue*[decimal]0.003
        $daRatio = $amortization[$i]
        $wcRatio = $netPayables[$i]
        if ($n -ge 6 -and $Freeze) { $capRatio=$peakCap; $daRatio=$peakDa; $wcRatio=$peakWC }
        if ($n -eq 5) { $peakCap=$capRatio; $peakDa=$daRatio; $peakWC=$wcRatio }
        $cap = $full*$slice*$capRatio
        $da = $full*$slice*$daRatio
        $interest = $debt*$fund
        if ($n -eq 1) {
            $cap += $remain*[decimal]$q.Capex
            $da += $remain*[decimal]$q.DA
            $interest += $debt*$remain*[decimal]0.25*([decimal]0.0517-$fund)
        }
        $minorityIncome = $revenue*[decimal]0.00165
        $tax = ($op-$interest)*[decimal]0.235-[decimal]$NolBenefit[$i]
        $income = $op-$interest-$tax-$minorityIncome
        $nextWc = $revenue*$wcRatio
        $working = $nextWc-$wc
        $support = ($insured-$prevPremium)*[decimal]0.105+$revenue*[decimal]0.0018 +
            ($newRisk-$prevNew)*[decimal]0.12+[decimal]$case.OtherCap*(1+[decimal]$n/20)
        if ($n -eq 1) { $support = $support*$slice+$remain*[decimal]$q.OperatingCapitalUse+$actual.AcquisitionPayable }
        $net = $cap-$da+$working+$support
        if ($n -ge 9) {
            $maturity = [decimal]0.25*($n-8)
            $net = $net*(1-$maturity)+($op*[decimal]0.765*$g/$caseReturn)*$maturity
        }
        $borrowing = $net*$debtShareForCase
        $investOther = $net-$cap+$da-$working
        $owner = $income+$da-$cap-$working-$investOther+$borrowing
        $pv = $owner/(Factor $discount $n)
        $periodPV += $pv
        $debt += $borrowing
        $common += $income - $owner
        $plant += $cap-[decimal]0.68*$da
        $amort = [decimal]0.32*$da
        $refill = [math]::Max([decimal]0,[decimal](10-($intang-$amort)))
        $intang += $refill-$amort
        $other += $investOther-$refill
        $wc = $nextWc
        $invested = $plant+$intang+$other+$wc
        Close-To $invested ($debt+$common+$auditMinority) "$id stage $stage balance sheet P$n"
        [pscustomobject]@{
            ID=$id; Period=$n; End=$ValuationDate.AddYears($n).ToString('yyyy-MM-dd')
            UHC=$insuranceRevenue*$slice+$(if($n-eq 1){$qSegments[0]*$remain}else{0})
            Health=$clinical*$slice+$(if($n-eq 1){$qSegments[1]*$remain}else{0})
            Insight=$insight*$slice+$(if($n-eq 1){$qSegments[2]*$remain}else{0})
            Rx=$rx*$slice+$(if($n-eq 1){$qSegments[3]*$remain}else{0})
            Eliminations=$eliminations*$slice-$(if($n-eq 1){$qSegments[4]*$remain}else{0})
            Revenue=$revenue; Growth=$revenue/$prevSales-1; Operating=$op; Margin=$op/$revenue
            Interest=$interest; Tax=$tax; Minority=$minorityIncome; NetCommon=$income
            DA=$da; Capex=$cap; WC=$working; Other=$investOther; Borrow=$borrowing; FCFE=$owner; PV=$pv
            PPE=$plant; Intangible=$intang; NWC=$wc; OtherCapital=$other
            Invested=$invested; Debt=$debt; Common=$common; NCI=$auditMinority
            RxContribution=$rxEbit; NewClinicalContribution=$newRisk*(1-[decimal]$case.HealthClaims[$i]-[decimal]0.014-[decimal]0.041) -
                ($newRisk-$prevNew)*[decimal]0.035
        }
        $prevPremium=$insured; $prevNew=$newRisk; $prevSales=$revenue
    }
    $last = $data[-1]
    $nextSales = $last.Revenue*(1+$g)
    $nextOperating = $nextSales*$last.Margin
    $nopat = $nextOperating*[decimal]0.765
    $nextInvestment = $g*$nopat/$caseReturn
    $nextDebt = $nextInvestment*$debtShareForCase
    # Geometric sums separated by source. Debt P10 is refinanced, and subsequent
    # incremental borrowing creates a growing interest stream.
    $payoutBeforeInterest = $nopat-$nextSales*[decimal]0.00165-$nextInvestment+$nextDebt
    $pvInterest = [decimal]0.765*$fund*($last.Debt/$discount+$nextDebt/($discount*($discount-$g)))
    $owner11 = $payoutBeforeInterest-$last.Debt*$fund*[decimal]0.765
    $tv = if ($stage -ge 3) {
        $owner11/($discount-$g)
    } else {
        $payoutBeforeInterest/($discount-$g)-$pvInterest
    }
    $terminalDcf = $tv/(Factor $discount 10)
    $raw = ($periodPV+$terminalDcf)/$auditShares
    [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=[decimal]$case.Probability; Value=[math]::Max([decimal]0,[decimal]$raw)
        Raw=$raw; Annual=$data; Explicit=$periodPV; Terminal=$terminalDcf; R=$caseReturn
        NOPAT11=$nopat; Investment11=$nextInvestment; Borrow11=$nextDebt
        Owner11=$owner11; TV=$tv
    }
}

function Distress([decimal]$discount) {
    $raw = ([decimal]206.415*[decimal]0.40+[decimal]0.303-[decimal]77.681-[decimal]3.397-[decimal]33.736-8)/
        (Factor $discount 4)/$auditShares
    [pscustomobject]@{ID='E'; Name='Holding Distress'; Probability=[decimal]0.02; Value=[decimal]0; Raw=$raw}
}

$baselineRuns = @(foreach ($id in $Paths.Keys) { Rebuild $id 0 $auditRate })
$baselineRuns += Distress $auditRate
$tracked = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
foreach ($calc in $baselineRuns) {
    $published = $tracked | Where-Object ID -eq $calc.ID
    Close-To $calc.Value ([decimal]$published.Base) "$($calc.ID) independent valuation"
    Close-To $calc.Raw ([decimal]$published.Unfloored) "$($calc.ID) unfloored"
    if ($calc.ID -eq 'E') { continue }
    foreach ($row in $calc.Annual) {
        Close-To $row.Revenue ($row.UHC+$row.Health+$row.Insight+$row.Rx-$row.Eliminations) "$($calc.ID) P$($row.Period) segment total"
    }
    $collapsed = Rebuild $calc.ID 0 $auditRate -Freeze
    Close-To $collapsed.Value ([decimal]$published.PreFade) "$($calc.ID) original pre-fade"
    Close-To (Rebuild $calc.ID 0 ($auditRate-0.01)).Value ([decimal]$published.Minus100) "$($calc.ID) lower rate"
    Close-To (Rebuild $calc.ID 0 ($auditRate+0.01)).Value ([decimal]$published.Plus100) "$($calc.ID) higher rate"
    Close-To (Rebuild $calc.ID 0 $auditRate -UnleveredFunding).Value ([decimal]$published.NoBorrow) "$($calc.ID) no new borrowing"
    Close-To $calc.Investment11 ($g/$calc.R*$calc.NOPAT11) "$($calc.ID) terminal reinvestment"
}

[decimal]$totalProbability = 0
foreach ($calc in $baselineRuns) {
    $totalProbability += $calc.Probability
    $allowedStep = if ($calc.Probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($calc.Probability % $allowedStep -ne 0) { throw "Invalid probability step for $($calc.ID)" }
}
Close-To $totalProbability 1 'Probability'
$p1 = $baselineRuns[0].Annual[0]
'Filed re-derivation: TTM revenue {0}; equity {1}; debt {2}; shares {3}' -f
    ($actual.Revenue25+$actual.Revenue26Ytd-$actual.Revenue25Ytd),$auditCommonEquity,$auditDebt,$auditShares
'Phase baseline: Q4 modeled sales {0}, FY sales {1}, FY EBIT {2}, P1 A sales {3:N3}, P1 A common {4:N3}' -f
    $qRevenue,($qRevenue+$actual.Revenue26Ytd),([decimal]$q.Operating+$actual.Operating26Ytd),$p1.Revenue,$p1.NetCommon
$baselineRuns | Select-Object ID,Value,Raw,R,NOPAT11,Investment11,Owner11 | Format-Table -AutoSize

$c10 = ($baselineRuns | Where-Object ID -eq 'C').Annual[-1]
$d10 = ($baselineRuns | Where-Object ID -eq 'D').Annual[-1]
$rxShare = $c10.RxContribution/$c10.Operating
$capitationShare = $d10.NewClinicalContribution/$d10.Operating
$script:scopeC = 1/($rxShare/$auditRate+(1-$rxShare)/[decimal]$Paths.C.R)
$script:scopeD = 1/($capitationShare/[decimal]$Paths.D.R+(1-$capitationShare)/[decimal]$Paths.A.R)
$scopeRuns = @(foreach ($id in $Paths.Keys) { Rebuild $id 2 $auditRate })
$scopeRuns += Distress $auditRate
$corrected = @(foreach ($id in $Paths.Keys) { Rebuild $id 3 $auditRate })
$corrected += Distress $auditRate

function Round-Money([decimal]$value) { return [decimal]::Round($value,2,[MidpointRounding]::AwayFromZero) }
[decimal]$oldWeighted = 0
[decimal]$newWeighted = 0
$results = for ($i=0; $i-lt $corrected.Count; $i++) {
    $b = $baselineRuns[$i]
    $c = $corrected[$i]
    $oldValue = Round-Money $b.Value
    $scopedValue = Round-Money $scopeRuns[$i].Value
    $newValue = Round-Money $c.Value
    $oldWeighted += $oldValue*$b.Probability
    $newWeighted += $newValue*$c.Probability
    if ($c.ID -eq 'E') {
        $lo=[decimal]0; $hi=[decimal]0; $no=[decimal]0; $held=[decimal]0
    } else {
        $lo = (Rebuild $c.ID 3 ($auditRate-0.01)).Value
        $hi = (Rebuild $c.ID 3 ($auditRate+0.01)).Value
        $no = (Rebuild $c.ID 3 $auditRate -UnleveredFunding).Value
        $held = (Rebuild $c.ID 3 $auditRate -Freeze).Value
        Close-To $c.Investment11 ($g/$c.R*$c.NOPAT11) "$($c.ID) corrected terminal reinvestment"
        Close-To ($c.TV*($auditRate-$g)) $c.Owner11 "$($c.ID) terminal formula"
        Close-To ($c.Value*$auditShares) ($c.Explicit+$c.TV/(Factor $auditRate 10)) "$($c.ID) recomputed final value"
        foreach ($annual in $c.Annual) {
            Close-To $annual.Revenue ($annual.UHC+$annual.Health+$annual.Insight+$annual.Rx-$annual.Eliminations) 'Corrected segment total'
        }
    }
    [pscustomobject]@{
        ID=$c.ID; Name=$c.Name; Probability=$c.Probability; Prior=$oldValue; Scoped=$scopedValue; Final=$newValue; Raw=$c.Raw
        ScopeEffect=($scopedValue-$oldValue)*$c.Probability; TVEffect=($newValue-$scopedValue)*$c.Probability
        Minus100=(Round-Money $lo); Plus100=(Round-Money $hi)
        NoBorrow=(Round-Money $no); Held=(Round-Money $held)
        R=$c.R; NOPAT11=$c.NOPAT11; Investment11=$c.Investment11
        ExplicitPV=$c.Explicit; TerminalPV=$c.Terminal; Owner11=$c.Owner11; TV=$c.TV
    }
}
'Scope weights from P10 operating contribution: Rx in C {0:P4}, external capitation in D {1:P4}' -f $rxShare,$capitationShare
$results | Format-Table ID,Prior,Scoped,Final,ScopeEffect,TVEffect,Minus100,Plus100,NoBorrow,Held -AutoSize
'Weighted from displayed per-share cents: {0:N2} -> {1:N2}' -f (Round-Money $oldWeighted),(Round-Money $newWeighted)
$researchSizes = @{A=@(622.60,844.40);B=@(538.60,668.20);C=@(563.50,722.10);D=@(663.00,944.90)}
$operatingChecks = foreach ($c in ($corrected | Where-Object ID -ne 'E')) {
    [pscustomobject]@{
        ID=$c.ID; P1Sales=$c.Annual[0].Revenue; P1Income=$c.Annual[0].NetCommon
        P2Sales=$c.Annual[1].Revenue; P2Income=$c.Annual[1].NetCommon
        P5=$c.Annual[4].Revenue; P10=$c.Annual[9].Revenue
        P5Gap=$c.Annual[4].Revenue/[decimal]$researchSizes[$c.ID][0]-1
        P10Gap=$c.Annual[9].Revenue/[decimal]$researchSizes[$c.ID][1]-1
    }
}
$operatingChecks | Format-Table -AutoSize

if ($Export) {
    $results | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
    $operatingChecks | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-operating-checks.csv')
    foreach ($c in ($corrected | Where-Object ID -in 'C','D')) {
        $c.Annual | Where-Object Period -ge 9 |
            Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-$($c.ID)-changes.csv")
    }
    $jsonLines = @('[')
    foreach ($item in $results) {
        $suffix = if ($item.ID -eq 'E') { '' } else { ',' }
        $jsonLines += '  {{"name": {0}, "probability": {1}, "fair_value": {2}{3}' -f
            ($item.Name | ConvertTo-Json -Compress),$item.Probability.ToString('0.00',[cultureinfo]::InvariantCulture),
            $item.Final.ToString('0.00',[cultureinfo]::InvariantCulture),('}'+$suffix)
    }
    $jsonLines += ']'
    $draft = $jsonLines -join [Environment]::NewLine
    $parsed = $draft | ConvertFrom-Json
    Close-To $parsed.Count $results.Count 'JSON outcome count'
    $allowed = 'name|probability|fair_value'
    [decimal]$jsonWeighted = 0
    for ($i=0; $i-lt $parsed.Count; $i++) {
        if (($parsed[$i].PSObject.Properties.Name -join '|') -ne $allowed -or $parsed[$i].name -ne $results[$i].Name) {
            throw 'JSON schema or name mismatch'
        }
        Close-To ([decimal]$parsed[$i].probability) $results[$i].Probability 'JSON probability'
        Close-To ([decimal]$parsed[$i].fair_value) $results[$i].Final 'JSON per-share value'
        $jsonWeighted += [decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
    }
    Close-To (Round-Money $jsonWeighted) (Round-Money $newWeighted) 'JSON weighted value'
    $draft | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
}
