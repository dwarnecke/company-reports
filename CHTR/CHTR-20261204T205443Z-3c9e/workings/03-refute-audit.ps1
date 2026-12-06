param([switch]$Save)
$ErrorActionPreference='Stop'
# Sources are documented in the refute findings. Units are USD bn / million units.
$curves = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-drivers.csv')
$priorPrinted = @{A=[decimal]'726.05'; B=[decimal]'394.59'; C=[decimal]0; D=[decimal]0}
$weights = @{A=[decimal]'.25'; B=[decimal]'.50'; C=[decimal]'.20'; D=[decimal]'.05'}
$rates = @{A=[decimal]'.061'; B=[decimal]'.066'; C=[decimal]'.074'}
$returns = @{A=[decimal]'.106'; B=[decimal]'.101'}
$growth = [decimal]'.02'
$referenceRate = [decimal]'.0508'+[decimal]'.0462'
$revisedRate = $referenceRate
$originalShares = [decimal]'114.454220'+[decimal]'1.217542'+[decimal]'15.511283'+[decimal]'33.6'
$verifiedShares = $originalShares
$capital = [decimal]'107.052'+[decimal]'1.180'+[decimal]'1.0'+[decimal]'29.820'+[decimal]'.159'+[decimal]'1.842'
$principalSeptember = [decimal]'108.574'+[decimal]'1.180'+[decimal]'1.0'
$nominalLoanRate = [decimal]'.0535'
$leverage = ([decimal]'107.052'+[decimal]'1.180'+[decimal]'1.0')/$capital
$seriesA = [decimal]'.0126'
$seriesFace = [decimal]'.18'
$coxCoupon = [decimal]'.4125'
$coxShareEquivalents = [decimal]6000/[decimal]'477.41'
$initialWorking = [decimal]'4.396'+[decimal]'1.249'-[decimal]'14.644'+[decimal]'1.180'+[decimal]'1.455'
$retainedFinancing = [decimal]'1.455'+[decimal]'.387'+[decimal]'5.852'+[decimal]'.159'
$amortRoadmap = [decimal[]]@('1.005','.990','.970','.940','.915','.895','.635','.010','.005','0')
$taxRoadmap = [decimal[]]@('.177','.185','.195','.205','.215','.225','.232','.238','.24','.24')
$maturityPrincipal = [decimal[]]@('2.305','6.516','7.183','16.588','9.383','6.537','6.117','6.001','3.900','2.441')
$verifiedMaturityInterest = @{
    1=[decimal]'2.000'*[decimal]'.0431'+[decimal]'.305'*[decimal]'.0618'
    2=[decimal]'5.874'*[decimal]'.0477'+[decimal]'.642'*[decimal]'.0630'
    3=[decimal]'6.903'*[decimal]'.0517'+[decimal]'.280'*[decimal]'.0618'
    4=[decimal]'6.550'*[decimal]'.0431'+[decimal]'10.038'*[decimal]'.0619'
}
$seriesRedemptionDate = [datetime]'2039-03-09'
$terminalAsOf = [datetime]'2036-12-04'
$labels = @{A='Bundle Recovery';B='Footprint Stabilization';C='Access Displacement';D='Balance-Sheet Restructuring'}
$shapeBenchmark = @{A=@('71.236','82.368');B=@('63.472','65.096');C=@('53.154','46.576')}

if ([decimal]121/([decimal]'1.10'*[decimal]'1.10') -ne [decimal]100) { throw 'Basic discount calculation failed' }
if ($weights.A+$weights.B+$weights.C+$weights.D -ne [decimal]1) { throw 'Probabilities do not sum to one' }

function Interpolate-Inputs($id, $period) {
    $c = @($curves | Where-Object ID -eq $id)
    $left = @($c | Where-Object { [int]$_.Year -le $period })[-1]
    $right = @($c | Where-Object { [int]$_.Year -ge $period })[0]
    $part = [decimal]0
    if ([int]$right.Year -gt [int]$left.Year) {
        $part = ([decimal]$period-[decimal]$left.Year)/([decimal]$right.Year-[decimal]$left.Year)
    }
    $output = @{}
    foreach ($column in $left.PSObject.Properties) {
        if ($column.Name -in 'ID','Year') { continue }
        $a = [decimal]$column.Value
        $b = [decimal]$right.($column.Name)
        $output[$column.Name] = ([decimal]1-$part)*$a+$part*$b
    }
    $takeLeft = [decimal]$left.InternetAccounts/[decimal]$left.Passings
    $takeRight = [decimal]$right.InternetAccounts/[decimal]$right.Passings
    $output.InternetAccounts = $output.Passings*($takeLeft*([decimal]1-$part)+$takeRight*$part)
    return $output
}

function Get-OperatingInputs($d,[decimal]$amort) {
    $i = $d.InternetYield*$d.InternetAccounts*[decimal]'.012'
    $m = $d.MobileLines*$d.MobileYield*[decimal]'.012'
    $v = $d.VideoAccounts*$d.VideoYield*[decimal]'.012'
    $w = $d.VoiceAccounts*$d.VoiceYield*[decimal]'.012'
    $s = $d.SmallAccounts*$d.SmallYield*[decimal]'.012'
    $e = $d.EnterpriseSites*$d.EnterpriseYield*[decimal]'.012'
    $equipment = $d.Devices*$d.DevicePrice/[decimal]1000
    $incidental = $d.Ads+$d.OtherRevenue
    $rev = $i+$m+$v+$w+$s+$e+$equipment+$incidental
    $cogs = $v*$d.VideoCostPct + ($d.MobileLines*$d.MobileCost+[decimal]'2.4'*$d.InternetAccounts)*[decimal]'.012' +
        $equipment*[decimal]'.70'+($s+$e)*[decimal]'.25'+$incidental*[decimal]'.54'
    $service = [decimal]'6.72'*$d.FieldIndex +
        (($d.InternetAccounts+$d.SmallAccounts+[decimal]'1.3')*$d.CareCost+$d.InternetAccounts*$d.SalesCost)*[decimal]'.012'
    $da = $d.TangibleDA+$amort
    $totalCapex = $d.CustomerEquipment+$d.Scalable+$d.Upgrade+$d.Support+$d.Extensions
    $sbcCost = $rev*$d.SbcPct
    $ebit = $rev-$cogs-$service-$d.Overhead-$sbcCost+$d.NetSaving-$da
    return @{
        Revenue=$rev; EBIT=$ebit; DA=$da; Amort=$amort; Capex=$totalCapex
        SBC=$sbcCost; Other=$d.OtherCapital; Integrate=$d.Integration; Internet=$i; Mobile=$m; Video=$v; Voice=$w
        SMB=$s; Enterprise=$e; Remaining=$incidental+$equipment
    }
}

$qDriver = Interpolate-Inputs Q 0
$qAnnual = Get-OperatingInputs $qDriver ([decimal]'.870')
$q = @{}
foreach ($key in $qAnnual.Keys) { $q[$key] = $qAnnual[$key]/[decimal]4 }
$qPretax = $q.EBIT-$principalSeptember*$nominalLoanRate/[decimal]4
$qTaxesCash = $qPretax*[decimal]'.16'
$qGrossFcfe = $qPretax-$qTaxesCash-$coxCoupon/[decimal]4-$seriesA/[decimal]4 +
    $q.DA-$q.Capex-[decimal]'.22'-$q.Other-$q.Integrate
$preValueFraction = [decimal]65/[decimal]92
$openingDebt = $principalSeptember-$qGrossFcfe*$preValueFraction
$restQ4 = [decimal]27/[decimal]92
$fy27Window = [decimal]338/[decimal]365

function Multiply-Power([decimal]$base,[int]$exponent) {
    $value=[decimal]1
    while ($exponent -gt 0) {
        if ($exponent % 2 -eq 1) { $value *= $base }
        $exponent = $exponent -shr 1
        if ($exponent -gt 0) { $base *= $base }
    }
    return $value
}

function Get-SeriesADatedPV([decimal]$rate) {
    $annual=[decimal]1+$rate
    $daily=[decimal]1+$rate/[decimal]365
    foreach ($step in 1..8) {
        $daily-=((Multiply-Power $daily 365)-$annual)/([decimal]365*(Multiply-Power $daily 364))
    }
    $pv=[decimal]0
    $last=[datetime]'2036-10-15'
    foreach ($year in 2037..2039) {
        foreach ($month in 1,4,7,10) {
            $date=[datetime]::new($year,$month,15)
            if ($date -ge $seriesRedemptionDate) { break }
            if ($date.DayOfWeek -eq 'Saturday') { $date=$date.AddDays(2) }
            if ($date.DayOfWeek -eq 'Sunday') { $date=$date.AddDays(1) }
            if ($month -eq 1 -and $date.DayOfWeek -eq 'Monday' -and $date.Day -ge 15 -and $date.Day -le 21) {
                $date=$date.AddDays(1)
            }
            $pv+=($seriesA/[decimal]4)/(Multiply-Power $daily ($date-$terminalAsOf).Days)
            $last=[datetime]::new($year,$month,15)
        }
    }
    $accrued=$seriesA*[decimal]($seriesRedemptionDate-$last).Days/[decimal]365
    return $pv+($seriesFace+$accrued)/(Multiply-Power $daily ($seriesRedemptionDate-$terminalAsOf).Days)
}

function Get-Case($id,[decimal]$r,[decimal]$shares,[string]$mode,[hashtable]$flags) {
    $discounts = @([decimal]1)
    foreach ($n in 1..13) { $discounts += $discounts[-1]/([decimal]1+$r) }
    if ($id -eq 'D') {
        $estate = [decimal]7/$r
        $senior = $openingDebt+[decimal]'1.842'+[decimal]'6.18'+[decimal]2
        $raw = ($estate-$senior)*$discounts[4]*[decimal]1000/$shares
        return [pscustomobject]@{ID=$id; Fair=[math]::Max([decimal]0,$raw); Raw=$raw; Estate=$estate; Claims=$senior}
    }
    $lambda = $leverage
    if ($mode -eq 'NoBorrow') { $lambda = [decimal]0 }
    $balances = @{
        PPE=[decimal]'62.786'+($q.Capex-$q.DA+$q.Amort)*$preValueFraction
        Intang=[decimal]'6.091'-$q.Amort*$preValueFraction
        WC=$initialWorking+[decimal]'.22'*$preValueFraction
        Other=$capital-[decimal]'62.786'-[decimal]'6.091'-[decimal]'97.663'-$initialWorking+
            [decimal]'18.819'+$q.Other*$preValueFraction
        DTL=[decimal]'18.819'+($qPretax*[decimal]'.24'-$qTaxesCash)*$preValueFraction
        Debt=$openingDebt
    }
    $fixedAssets = [decimal]'97.663'
    $equity = $balances.PPE+$balances.Intang+$balances.WC+$balances.Other+$fixedAssets-$balances.DTL-
        $balances.Debt-$retainedFinancing
    $secured = [decimal]'81.840'
    $annualInterestCost = $openingDebt*$nominalLoanRate
    $rows = @()
    $frozen = @{}
    foreach ($n in 1..10) {
        $d = Interpolate-Inputs $id $n
        $amort = [math]::Min($balances.Intang,$amortRoadmap[$n-1])
        $o = Get-OperatingInputs $d $amort
        if ($n -eq 1) {
            foreach ($key in @($o.Keys)) { $o[$key]=$fy27Window*$o[$key]+$restQ4*$q[$key] }
        }
        $rev = $o.Revenue
        $targetWC = $initialWorking+[decimal]'.22'+[decimal]'.08'*($rev-$qAnnual.Revenue)+
            [decimal]'.14'*($d.MobileLines-$qDriver.MobileLines)
        if ($n -eq 6) {
            $frozen = @{EBIT=$o.EBIT/$rev; Capex=$o.Capex/$rev; DA=$o.DA/$rev; WC=$targetWC/$rev; Other=$o.Other/$rev}
        }
        if ($mode -eq 'Freeze' -and $n -gt 6) {
            $o.EBIT=$rev*$frozen.EBIT
            $o.Capex=$rev*$frozen.Capex
            $o.DA=$rev*$frozen.DA
            $targetWC=$rev*$frozen.WC
        }
        $deduction = $annualInterestCost+$seriesA
        if ($flags.PreferredTax) { $deduction = $annualInterestCost }
        $taxable = [math]::Max([decimal]0,$o.EBIT-$deduction)
        $accrualTax = $taxable*[decimal]'.24'
        $cashTax = $taxable*$taxRoadmap[$n-1]
        $earnings = $o.EBIT-$annualInterestCost-$seriesA-$coxCoupon-$accrualTax
        $working = $targetWC-$balances.WC
        $other = $o.Other+$o.Integrate+$cashTax-$accrualTax
        $netSpend = $o.Capex-$o.DA+$working+$other
        $loanChange = $lambda*$netSpend
        if ($id -eq 'C') {
            $cashEarnings = $o.EBIT+$o.DA
            $maxDebt = [decimal]'5.75'*$cashEarnings
            $maxSecured = [decimal]'3.90'*$cashEarnings
            $required = [math]::Max($balances.Debt-$maxDebt,$secured-$maxSecured)
            if ($required -gt 0) { $loanChange=[math]::Min($loanChange,-$required) }
            if ($flags.FundingCap) { $loanChange=[math]::Min($loanChange,$maxDebt-$balances.Debt) }
            if ($loanChange -lt 0) { $secured=[math]::Max([decimal]0,$secured+$loanChange) }
        }
        $owner = $earnings+$o.DA-$o.Capex-$working-$other+$loanChange
        $openingFinancialDebt = $balances.Debt
        $interestThisYear = $annualInterestCost+$seriesA
        $due = $maturityPrincipal[$n-1]
        $furtherRetirements = [math]::Max([decimal]0,-$loanChange-$due)
        $couponRemoved = $due*$nominalLoanRate+$furtherRetirements*$nominalLoanRate
        if ($flags.Maturity -and $verifiedMaturityInterest.ContainsKey($n)) {
            $couponRemoved = $verifiedMaturityInterest[$n]+$furtherRetirements*$nominalLoanRate
        }
        $newIssues = [math]::Max([decimal]0,$due+$loanChange)
        $annualInterestCost = $annualInterestCost-$couponRemoved+$newIssues*$rates[$id]
        $balances.PPE += $o.Capex-$o.DA+$o.Amort
        $balances.Intang -= $o.Amort
        $balances.WC = $targetWC
        $balances.Other += $o.Other
        $balances.DTL += $accrualTax-$cashTax
        $balances.Debt += $loanChange
        $equity += $earnings-$o.Integrate-$owner
        $assets = $balances.PPE+$balances.Intang+$balances.WC+$balances.Other-$balances.DTL+$fixedAssets
        $funding = $equity+$balances.Debt+$retainedFinancing
        if ([math]::Abs($assets-$funding) -gt [decimal]'.000000001') { throw "Unbalanced $id $n" }
        $rows += [pscustomobject]@{
            ID=$id; Period=$n; Revenue=$rev; EBIT=$o.EBIT; EBITDA=$o.EBIT+$o.DA; DA=$o.DA; Capex=$o.Capex
            SBC=$o.SBC; Interest=$interestThisYear; BookTax=$accrualTax; CashTax=$cashTax; CommonNI=$earnings
            WCChange=$working; OtherInvestment=$other; NetInvestment=$netSpend
            NetBorrowing=$loanChange; OwnerCash=$owner; PV=$owner*$discounts[$n]
            PPE=$balances.PPE; Intang=$balances.Intang; WC=$balances.WC; OtherAssetsNet=$balances.Other-$balances.DTL
            OpeningDebt=$openingFinancialDebt; Debt=$balances.Debt; CommonBook=$equity; Assets=$assets; Funding=$funding
            BalanceError=$assets-$funding
        }
    }
    $final = $rows[-1]
    $tRev = $final.Revenue*([decimal]1+$growth)
    $tEbit = $final.EBIT*([decimal]1+$growth)
    $reinvReturn = $r
    if ($returns.ContainsKey($id)) { $reinvReturn = [math]::Max($r,$returns[$id]) }
    $tNopat = $tEbit*[decimal]'.76'
    $invest = $tNopat*$growth/$reinvReturn
    if ($mode -eq 'Freeze') {
        $invest = ($frozen.Capex-$frozen.DA+$frozen.Other)*$tRev+$frozen.WC*($tRev-$final.Revenue)
    }
    $tTaxBase = $tEbit-$annualInterestCost-$seriesA
    if ($flags.PreferredTax) { $tTaxBase += $seriesA }
    $tTax = [math]::Max([decimal]0,$tTaxBase)*[decimal]'.24'
    $tNI = $tEbit-$annualInterestCost-$seriesA-$coxCoupon-$tTax
    $tCash = $tNI-([decimal]1-$lambda)*$invest
    $terminal = $tCash/($r-$growth)
    $couponsFixed = [decimal]0
    foreach ($year in 11..13) { $couponsFixed+=$seriesA*$discounts[$year] }
    $seriesCorrection = $seriesA/($r-$growth)*$discounts[10]-$couponsFixed-$seriesFace*$discounts[13]
    if ($flags.PreferredDate) {
        $seriesCorrection=($seriesA/($r-$growth)-(Get-SeriesADatedPV $r))*$discounts[10]
    }
    $coxCorrection = $coxCoupon*$discounts[10]*([decimal]1/($r-$growth)-[decimal]1/$r)
    $periodPV = [decimal]0
    foreach ($entry in $rows) { $periodPV += $entry.PV }
    $pvTerminal = $terminal*$discounts[10]
    $preOption = $periodPV+$pvTerminal+$seriesCorrection+$coxCorrection
    $option = [decimal]0
    $conversionFraction = $coxShareEquivalents/($shares+$coxShareEquivalents)
    $pastCash = [decimal]0
    foreach ($j in 0..10) {
        $aheadCoupon = $coxCoupon/$r*$discounts[$j]
        $conversion = ($preOption-$pastCash+$aheadCoupon)*$conversionFraction
        if ($conversion/$discounts[$j] -gt [decimal]6) {
            $option = [math]::Max($option,$conversion-$aheadCoupon)
        }
        if ($j -lt 10) { $pastCash += $rows[$j].PV }
    }
    $raw = ($preOption-$option)*[decimal]1000/$shares
    return [pscustomobject]@{
        ID=$id; Fair=[math]::Max([decimal]0,$raw); Raw=$raw; ExplicitPV=$periodPV; TerminalPV=$pvTerminal
        TerminalValue=$terminal; TerminalRevenue=$tRev; TerminalEBIT=$tEbit; TerminalTax=$tTax
        TerminalNI=$tNI; TerminalInterest=$annualInterestCost+$seriesA; TerminalInvestment=$invest
        TerminalReinvestReturn=$reinvReturn; TerminalNOPAT=$tNopat; TerminalCash=$tCash
        OptionPV=$option; PrefPV=$seriesCorrection+$coxCorrection; Rows=$rows
    }
}

function Run-Audit([decimal]$r,[decimal]$shares,[hashtable]$flags) {
    $total=[decimal]0
    $cases=@{}
    foreach ($id in 'A','B','C','D') {
        $result=Get-Case $id $r $shares 'Base' $flags
        $cases[$id]=$result
        $total+=$weights[$id]*$result.Fair
    }
    return [pscustomobject]@{Cases=$cases; Weighted=$total}
}

$baseline=Run-Audit $referenceRate $originalShares @{}
foreach ($id in 'A','B','C','D') {
    if ([math]::Round($baseline.Cases[$id].Fair,2) -ne $priorPrinted[$id]) { throw "Baseline reproduction fails for $id" }
    '{0}, baseline {1:N4}, raw {2:N4}' -f $id,$baseline.Cases[$id].Fair,$baseline.Cases[$id].Raw
}
'Baseline weighted {0:N6}; Q4 revenue {1:N6}; Q4 capex {2:N6}; opening debt {3:N6}; L {4:P8}' -f $baseline.Weighted,$q.Revenue,$q.Capex,$openingDebt,$leverage

$stages = @()
$finalFlags = @{}
$finalRate = $referenceRate
$finalShares = $originalShares
$stages += [pscustomobject]@{Finding='Baseline'; Run=$baseline}
foreach ($entry in @(@('F1','Maturity'), @('F2','PreferredTax'), @('F3','PreferredDate'), @('F4','FundingCap'))) {
    $finalFlags[$entry[1]]=$true
    $stages += [pscustomobject]@{Finding=$entry[0]; Run=(Run-Audit $finalRate $finalShares $finalFlags)}
}

$final = $stages[-1].Run
foreach ($stage in $stages) {
    '{0}: weighted {1:N6}, A {2:N4}, B {3:N4}, C {4:N4}, D {5:N4}, raw C {6:N4}' -f $stage.Finding,$stage.Run.Weighted,
        $stage.Run.Cases.A.Fair,$stage.Run.Cases.B.Fair,$stage.Run.Cases.C.Fair,$stage.Run.Cases.D.Fair,$stage.Run.Cases.C.Raw
}
foreach ($id in 'A','B','C','D') {
    $case=$final.Cases[$id]
    $minus=Get-Case $id ($finalRate-[decimal]'.01') $finalShares 'Base' $finalFlags
    $plus=Get-Case $id ($finalRate+[decimal]'.01') $finalShares 'Base' $finalFlags
    $unleveredFunding=Get-Case $id $finalRate $finalShares 'NoBorrow' $finalFlags
    $freeze=Get-Case $id $finalRate $finalShares 'Freeze' $finalFlags
    '{0} fair {1:N2}; raw {2:N2}; sensitivities {3:N2}/{4:N2}/{5:N2}/{6:N2}; raw sensitivity {7:N2}/{8:N2}/{9:N2}/{10:N2}' -f
        $id,$case.Fair,$case.Raw,$minus.Fair,$plus.Fair,$unleveredFunding.Fair,$freeze.Fair,
        $minus.Raw,$plus.Raw,$unleveredFunding.Raw,$freeze.Raw
    if ($null -eq $case.Rows) { 'D estate {0:N4}, claims {1:N4}' -f $case.Estate,$case.Claims; continue }
    $p1=$case.Rows[0]; $p2=$case.Rows[1]; $p5=$case.Rows[4]; $p10=$case.Rows[9]
    $gap5=$p5.Revenue/[decimal]$shapeBenchmark[$id][0]-[decimal]1
    $gap10=$p10.Revenue/[decimal]$shapeBenchmark[$id][1]-[decimal]1
    if ([math]::Abs($gap5) -gt [decimal]'.25' -or [math]::Abs($gap10) -gt [decimal]'.25') { throw 'Revenue size outside band' }
    if ($case.TerminalInvestment -ne ($case.TerminalNOPAT*$growth/$case.TerminalReinvestReturn)) { throw 'P11 reinvestment failed' }
    '  P1 Rev/NI {0:N6}/{1:N6}; P2 {2:N6}/{3:N6}; P5 {4:N6} ({5:P4}); P10 {6:N6} ({7:P4}); P11 inv/NOPAT/R {8:N6}/{9:N6}/{10:P4}; period PV {11:N6}; terminal PV {12:N6}; option {13:N6}' -f
        $p1.Revenue,$p1.CommonNI,$p2.Revenue,$p2.CommonNI,$p5.Revenue,$gap5,$p10.Revenue,$gap10,
        $case.TerminalInvestment,$case.TerminalNOPAT,$case.TerminalReinvestReturn,$case.ExplicitPV,$case.TerminalPV,$case.OptionPV
    '  P11 interest {0:N6}, common NI {1:N6}, owner cash {2:N6}; preferred PV adjustment {3:N6}' -f
        $case.TerminalInterest,$case.TerminalNI,$case.TerminalCash,$case.PrefPV
    if ($Save) { $case.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv") }
}

$outcomes = @()
$roundedWeighted=[decimal]0
foreach ($id in 'A','B','C','D') {
    $rounded = [math]::Round($final.Cases[$id].Fair,2)
    $outcomes += [pscustomobject][ordered]@{name=$labels[$id];probability=$weights[$id];fair_value=$rounded}
    $roundedWeighted += $weights[$id]*$rounded
}
$lines=@('[')
foreach ($n in 0..3) {
    $tail=''
    if ($n -lt 3) { $tail=',' }
    $o=$outcomes[$n]
    $probabilityText=$o.probability.ToString('F2',[cultureinfo]::InvariantCulture)
    $fairText=$o.fair_value.ToString('F2',[cultureinfo]::InvariantCulture)
    $lines+=('  {"name":"'+$o.name+'","probability":'+$probabilityText+',"fair_value":'+$fairText+'}'+$tail)
}
$lines+=']'
$payload=$lines -join [Environment]::NewLine
$parsed=ConvertFrom-Json -InputObject $payload
if ($parsed.Count -ne 4) { throw 'Unexpected outcome count' }
$verify=[decimal]0
for ($n=0; $n -lt $parsed.Count; $n++) {
    $test=$parsed[$n]
    if (($test.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $test.name -ne $outcomes[$n].name -or
        [decimal]$test.probability -ne $outcomes[$n].probability -or [decimal]$test.fair_value -ne $outcomes[$n].fair_value) {
        throw 'JSON fails verification'
    }
    $verify+=[decimal]$test.probability*[decimal]$test.fair_value
}
if ($verify -ne $roundedWeighted) { throw 'Weighted printed table does not match JSON' }
'Weighted from printed values {0:F2}' -f $verify
$payload
if ($Save) { Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Value $payload -Encoding UTF8 }

