$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Load only the frozen driver assumptions. Never execute the earlier model or read its schedules.
$tokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile((Join-Path $PSScriptRoot '02-model-dcf.ps1'), [ref]$tokens, [ref]$parseErrors)
if ($parseErrors.Count -ne 0) { throw 'Unable to read the archived driver assumptions.' }
$inputAssignments = $ast.EndBlock.Statements | Where-Object {
    $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and $_.Left.Extent.Text -eq '$scenarios'
}
foreach ($assignment in $inputAssignments) { . ([scriptblock]::Create($assignment.Extent.Text)) }

# USD millions. Primary inputs independently transcribed.
$fromDate = [datetime]'2026-12-21'
$reportedDate = [datetime]'2026-10-31'
$yearEnd = [datetime]'2027-01-31'
$rate = 0.0498 + 0.0462
$shares = 85.580297 + (87.035 - 85.551)
$cash = 262.553
$cashAbroad = 95.8
$minimumCash = 45.0
$asppReserve = 23.8
$taxRate = .266
$q4CFO = 83.0
$q4Sales = 225.0
$q4CapexOld = 3.0
$q4CapexGuided = 2.0
$q4SBC = 7.8
$ownedProForma = 654.699
$ownedFiscalBase = $ownedProForma + $q4Sales
$annualForwardRevenue = $ownedFiscalBase * 1.075
$elapsed = ($fromDate-$reportedDate).Days / ($yearEnd-$reportedDate).Days
$remaining = 1 - $elapsed
$forwardWeight = ($fromDate.AddYears(1)-$yearEnd).Days / 365
$periodOneSales = $q4Sales*$remaining + $annualForwardRevenue*$forwardWeight
$openingWC = 45 + 70.732 + 28.128 + 42.255 - 20.645 - (121.974-23.8-17.687) - 130.698
$legacyAmort = @(23.2,85.1,76.5,64.2,50.4,36,28,21,13,8,5.199)
$legacyEarn = @(10,7.687,0,0,0,0,0,0,0,0)
$taxRelief = @(2,2,1.5,1,.5,0,0,0,0,0)
$freightVolume = @(0,0,.08,.03,0,0,0,0,0,0)
$freightCost = @(0,0,.02,.0075,0,0,0,0,0,0)
$newDealCashTaxRatio = 16.572 / (56.122 + 78.471 + 3.3 + 1.750)
$foreignCashHaircut = .15
$serviceMix = .932
$caseWeights = [ordered]@{DG1=.40; DG2=.20; DG3=.15; DG4=.20; DG5=.04; DG6=.01}

function Expand-Curve($anchors) {
    $points = @(1,3,6,10)
    for ($span=0; $span -lt 3; $span++) {
        $length = $points[$span+1] - $points[$span]
        for ($step=0; $step -lt $length; $step++) {
            (1 - $step/$length)*$anchors[$span] + ($step/$length)*$anchors[$span+1]
        }
    }
    $anchors[-1]
}

function Measure-Amort($outlays, $year, $life) {
    $charge = 0.0
    for ($vintage=0; $vintage -le $year; $vintage++) {
        $age = $year - $vintage
        $time = [Math]::Min([double]$life,$age+.5) - [Math]::Max(0.0,[Math]::Min([double]$life,$age-.5))
        $charge += $outlays[$vintage] * $time / $life
    }
    $charge
}

function Measure-ExcessCash($fixes) {
    $stubCapex = if ($fixes -contains 'Guidance') { $q4CapexGuided } else { $q4CapexOld }
    $cashAtCutoff = $cash + ($q4CFO-$stubCapex)*$elapsed
    $foreignAtCutoff = $cashAtCutoff * $cashAbroad / $cash
    $foreignDeduction = if ($fixes -contains 'ForeignCash') { $foreignAtCutoff*$foreignCashHaircut } else { $foreignAtCutoff }
    $cashAtCutoff - $foreignDeduction - $asppReserve - $minimumCash
}

function Invoke-Rebuild($s,$discount,$fixes,$peak=$null,$reference=$null) {
    $series = @{}
    foreach ($line in @('Staff','Vendor','Other','SBC','Capex','AR','Advance')) { $series[$line] = @(Expand-Curve $s[$line]) }
    $subscriptions = $periodOneSales*$serviceMix*.78
    $usage = $periodOneSales*$serviceMix*.22
    $dealAncillaryAdjustment = 0.0
    $dealBookIP = @($s.Deal | ForEach-Object { $_*.5 })
    $rights = @($s.Maintenance.Clone())
    $explicitR = if ($s.R -eq 0) { $rate } else { $s.R }
    $stubCapex = if ($fixes -contains 'Guidance') { $q4CapexGuided } else { $q4CapexOld }
    $ppe = 15.869 + ($stubCapex-1.8)*$elapsed
    $intangible = 410.599 - 23.2*$elapsed
    $goodwill = 1175.782
    $fixedAssets = 8.658 + 28.054 + 6.393
    $fixedLiabs = 8.812 + 65.341
    $wcPrior = $openingWC
    $earnoutBalance = 17.687
    $bookCapital = $openingWC + $ppe + $intangible + $goodwill + $fixedAssets - $fixedLiabs - $earnoutBalance
    $rows = @()

    for ($y=0; $y -lt 10; $y++) {
        $oldServices = $subscriptions + $usage
        $dealContribution = $s.Deal[$y] / (2*$s.Multiple)
        if ($y -gt 0) {
            $i = $y-1
            $openingSub = $subscriptions
            $subscriptions -= $openingSub*$s.Churn[$i]/100
            $subscriptions *= 1 + ($s.Price[$i]+$s.Module[$i])/100
            $subscriptions += $openingSub*$s.New[$i]/100
            $usage *= (1+$s.Volume[$i]/100)*(1+$s.Yield[$i]/100)
            $dealContribution += $s.Deal[$i] / (2*$s.Multiple)
        }
        $dealAncillaryAdjustment *= ($subscriptions+$usage)/$oldServices
        $dealAncillaryAdjustment += $dealContribution*(.95*(1-$serviceMix)/$serviceMix-.05)
        $subscriptions += .80*$dealContribution
        $usage += .15*$dealContribution
        $billedUsage = $usage*(1-$freightVolume[$y])
        $ancillary = ($subscriptions+$billedUsage)*(1-$serviceMix)/$serviceMix
        if ($fixes -contains 'DealMix') { $ancillary -= $dealAncillaryAdjustment }
        $auto = $s.Paid[$y]*$s.PaidPrice
        $sales = $subscriptions+$billedUsage+$ancillary+$auto
        $labor = $sales*$series.Staff[$y]
        $stockPay = $sales*$series.SBC[$y]
        $network = .091*$subscriptions + .135*$billedUsage + $ancillary*(.061*.070+.007*.04)/.068 +
            $s.Paid[$y]*$s.PaidUnitCost
        $vendor = $sales*$series.Vendor[$y]
        $other = $sales*($series.Other[$y]+$freightCost[$y])+$s.Remediation[$y]+.025*$s.Deal[$y]
        $capex = $sales*$series.Capex[$y]
        if (($fixes -contains 'Guidance') -and $y -eq 0) {
            $stockPay += ($q4SBC-$q4Sales*$series.SBC[0])*$remaining
            $capex += ($q4CapexGuided-$q4Sales*$series.Capex[0])*$remaining
        }
        $depreciation = .0088*$sales
        $earlyWeight = if ($y -eq 0) { $remaining } else { 1-$forwardWeight }
        $lateWeight = $forwardWeight
        if (($fixes -contains 'Calendar') -and $y -gt 0) {
            $fiscalMiddle = $yearEnd.AddYears($y)
            $earlyWeight = ($fiscalMiddle-$fromDate.AddYears($y)).Days / ($fiscalMiddle-$yearEnd.AddYears($y-1)).Days
            $lateWeight = ($fromDate.AddYears($y+1)-$fiscalMiddle).Days / ($yearEnd.AddYears($y+1)-$fiscalMiddle).Days
        }
        if ($null -ne $peak) { $rights[$y] = $reference[$y].Rights }
        $purchaseAmort = Measure-Amort $dealBookIP $y 7
        $amort = $legacyAmort[$y]*$earlyWeight + $legacyAmort[$y+1]*$lateWeight + $purchaseAmort + (Measure-Amort $rights $y 7)
        $cashTaxAdjustment = if ($fixes -contains 'TaxBasis') { $purchaseAmort*$newDealCashTaxRatio } else { 0.0 }
        $ebit = $sales-$labor-$stockPay-$network-$vendor-$other-$depreciation-$amort
        $wc = $sales*($minimumCash/$ownedFiscalBase+$series.AR[$y]+.032+.031-$series.Advance[$y]) + 15.062 -
            ($labor+$network+$vendor+$other)*.038 - $labor*.26 - $other*.11
        if ($null -ne $peak -and ($y+1) -ge $peak.P) {
            $scale = $sales/$peak.Revenue
            $ebit = $peak.Ebit*$scale
            $capex = $peak.Capex*$scale
            $depreciation = $peak.Dep*$scale
            $amort = $peak.Amort*$scale
            $wc = $peak.WC*$scale
        }
        $wcChange = $wc-$wcPrior
        $investment = $capex-$depreciation-$amort+$wcChange+$s.Deal[$y]+$legacyEarn[$y]+$rights[$y]
        if ($y -ge 7 -and $null -eq $peak) {
            $ratio = $s.G/$explicitR
            $fundingGap = (($ebit*(1-$taxRate)-$cashTaxAdjustment)*$ratio-$investment) / ((13/14)+$ratio*(1-$taxRate)/14)
            $unphased = if ($fixes -contains 'Precision') { [Math]::Max(0.0,$fundingGap) } else { [Math]::Max(0,$fundingGap) }
            $newIP = (($y-6)/3)*$unphased
            $rights[$y] += $newIP
            $amort += $newIP/14
            $ebit -= $newIP/14
            $investment += (13/14)*$newIP
        }
        $grossTax = ($ebit-1)*$taxRate-$taxRelief[$y]
        $tax = if ($fixes -contains 'Precision') { [Math]::Max(0.0,$grossTax) } else { [Math]::Max(0,$grossTax) }
        $income = $ebit-1-$tax
        $owner = $income-$cashTaxAdjustment-$investment
        $wcPrior = $wc
        $ppe += $capex-$depreciation
        $intangible += $dealBookIP[$y]+$rights[$y]-$amort
        $goodwill += $s.Deal[$y]-$dealBookIP[$y]
        $earnoutBalance -= $legacyEarn[$y]
        $bookCapital += $investment
        $check = $ppe+$intangible+$goodwill+$fixedAssets-$fixedLiabs-$earnoutBalance+$wc
        if ([Math]::Abs($check-$bookCapital) -gt 1e-6) { throw 'Operating capital roll failed.' }
        $rows += [pscustomobject]@{
            P=$y+1; Revenue=$sales; Subscription=$subscriptions; Usage=$billedUsage; OtherSales=$ancillary; Auto=$auto
            Staff=$labor; SBC=$stockPay; Network=$network; Vendor=$vendor; OtherCost=$other
            Ebit=$ebit; Margin=$ebit/$sales; Tax=$tax; TaxBasis=$cashTaxAdjustment; Income=$income
            Capex=$capex; Dep=$depreciation; Amort=$amort; WC=$wc; DeltaWC=$wcChange
            Deal=$s.Deal[$y]; Rights=$rights[$y]; Earnout=$legacyEarn[$y]; Invest=$investment
            Owner=$owner; PV=$owner/[Math]::Pow(1+$discount,$y+1); OIC=$check
        }
    }
    $last = $rows[-1]
    $terminalR = if ($s.R -eq 0) { $discount } else { $s.R }
    $terminalNopat = ($last.Ebit*(1-$taxRate)-$last.TaxBasis)*(1+$s.G)
    $terminalInvestment = $terminalNopat*$s.G/$terminalR
    $terminalOwner = $terminalNopat-(1-$taxRate)-$terminalInvestment
    $pvOfTerminal = $terminalOwner / ($discount-$s.G) / [Math]::Pow(1+$discount,10)
    $pvOfYears = ($rows.PV | Measure-Object -Sum).Sum
    $excess = Measure-ExcessCash $fixes
    [pscustomobject]@{
        Rows=$rows; Value=($pvOfYears+$pvOfTerminal+$excess)/$shares; PVYears=$pvOfYears; PVTerminal=$pvOfTerminal
        TerminalNopat=$terminalNopat; TerminalInvestment=$terminalInvestment; TerminalOwner=$terminalOwner; Excess=$excess
    }
}

$steps = [ordered]@{
    F1=@('DealMix','Calendar','Precision')
    F2=@('DealMix','Calendar','Precision','Guidance')
    F3=@('DealMix','Calendar','Precision','Guidance','TaxBasis')
    F4=@('DealMix','Calendar','Precision','Guidance','TaxBasis','ForeignCash')
}
$results=@()
$changes=@()
$schedules=@()
$baselineAudit=@()
foreach ($entry in $scenarios.GetEnumerator()) {
    $id=$entry.Key
    $s=$entry.Value
    $independent=Invoke-Rebuild $s $rate @()
    $baselineAudit += $independent.Rows | Select-Object @{n='ID';e={$id}},*
    $prior=$independent
    foreach ($pass in $steps.GetEnumerator()) {
        $calc=Invoke-Rebuild $s $rate $pass.Value
        $changes += [pscustomobject]@{
            Finding=$pass.Key; ID=$id; ProbBefore=$s.P; ProbAfter=$s.P
            Before=$prior.Value; After=$calc.Value; Effect=$s.P*($calc.Value-$prior.Value)
        }
        $prior=$calc
    }
    $final=$prior
    $peak=$final.Rows | Sort-Object @{Expression='Margin';Descending=$true},P | Select-Object -First 1
    $results += [pscustomobject]@{
        ID=$id; Name=$s.Name; Probability=$caseWeights[$id]; OriginalP=$s.P; RebuiltOriginal=$independent.Value; Fair=$final.Value
        Rev1=$final.Rows[0].Revenue; NI1=$final.Rows[0].Income; Rev2=$final.Rows[1].Revenue; NI2=$final.Rows[1].Income
        Sales5=$final.Rows[4].Revenue; Size5=$s.Size[0]; Sales10=$final.Rows[9].Revenue; Size10=$s.Size[1]
        PVYears=$final.PVYears; PVTerminal=$final.PVTerminal; TerminalNopat=$final.TerminalNopat
        TerminalInvest=$final.TerminalInvestment; TerminalOwner=$final.TerminalOwner; Peak=$peak.P
        RateDown=(Invoke-Rebuild $s ($rate-.01) $steps.F4).Value; RateUp=(Invoke-Rebuild $s ($rate+.01) $steps.F4).Value
        NoBorrow=$final.Value; PeakValue=(Invoke-Rebuild $s $rate $steps.F4 $peak $final.Rows).Value
    }
    if ($s.P -ne $caseWeights[$id]) {
        $changes += [pscustomobject]@{
            Finding='F5'; ID=$id; ProbBefore=$s.P; ProbAfter=$caseWeights[$id]
            Before=$final.Value; After=$final.Value; Effect=($caseWeights[$id]-$s.P)*$final.Value
        }
    }
    $schedules += $final.Rows | Select-Object @{n='ID';e={$id}},*
}
$unfloored = 400+55+44+8-385-90-33-11
$noBorrowRecovery = (400-100+55+44+8-90-33)/[Math]::Pow(1+$rate,5)/$shares
$results += [pscustomobject]@{
    ID='DG6'; Name='Financial Restructuring'; Probability=$caseWeights.DG6; OriginalP=.01
    RebuiltOriginal=[Math]::Max(0,$unfloored)/[Math]::Pow(1+$rate,5)/$shares; Fair=0
    Rev1=$null; NI1=$null; Rev2=$null; NI2=$null; Sales5=$null; Size5=$null; Sales10=$null; Size10=$null
    PVYears=$null; PVTerminal=$null; TerminalNopat=$null; TerminalInvest=$null; TerminalOwner=$null; Peak=$null
    RateDown=0; RateUp=0; NoBorrow=$noBorrowRecovery; PeakValue=0
}
$results | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
$changes | Export-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation -Encoding UTF8
$schedules | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation -Encoding UTF8
$baselineAudit | Export-Csv (Join-Path $PSScriptRoot '03-refute-baseline-audit.csv') -NoTypeInformation -Encoding UTF8

$jsonLines=@('[')
$weightTotal=[decimal]0
$printedWeighted=[decimal]0
for ($i=0; $i -lt $results.Count; $i++) {
    $row=$results[$i]
    $prob=[decimal]$row.Probability
    $price=[decimal]::Round([decimal]$row.Fair,2)
    $weightTotal += $prob
    $printedWeighted += $prob*$price
    $comma=if ($i -lt ($results.Count-1)) { ',' } else { '' }
    $jsonLines += ('  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}{3}' -f $row.Name,$prob,$price,$comma)
}
$jsonLines += ']'
if ($weightTotal -ne 1) { throw 'Probability sum failed.' }
$decoded=($jsonLines -join [Environment]::NewLine) | ConvertFrom-Json
if ([decimal]::Round(($decoded | ForEach-Object {[decimal]$_.probability*[decimal]$_.fair_value} | Measure-Object -Sum).Sum,2) -ne
    [decimal]::Round($printedWeighted,2)) { throw 'Printed JSON reconciliation failed.' }
$jsonLines | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$results | Format-Table ID,RebuiltOriginal,Fair,RateDown,RateUp,NoBorrow,PeakValue,Sales5,Sales10 -AutoSize
$changes | Group-Object Finding | ForEach-Object { '{0} {1:+0.0000;-0.0000;0.0000}' -f $_.Name,(($_.Group.Effect | Measure-Object -Sum).Sum) }
'Printed outcome weighted value: {0:0.00}' -f $printedWeighted
