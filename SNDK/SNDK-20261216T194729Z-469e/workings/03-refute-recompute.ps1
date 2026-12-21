
param(
    [decimal]$NewTreasury = .0484,
    [decimal]$NewNanyaMark = ([decimal]138685000 * 300 / [decimal]33.098 / 1000000000),
    [datetime]$NanyaSaleDate = '2029-04-28',
    [switch]$WriteTables
)
$ErrorActionPreference = 'Stop'
$baseline = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$errors = $null
$inputAst = [System.Management.Automation.Language.Parser]::ParseFile($baseline,[ref]$tokens,[ref]$errors)
if ($errors.Count) { throw 'Model inputs did not parse' }
# Read the original economic drivers, stopping before its calculation functions.
foreach ($statement in $inputAst.EndBlock.Statements) {
    if ($statement -isnot [System.Management.Automation.Language.AssignmentStatementAst]) { break }
    . ([scriptblock]::Create($statement.Extent.Text))
}
$erp = [decimal]'.0462'
$originalRate = $rate
$valuationRate = $NewTreasury + $erp
$number = [System.Globalization.CultureInfo]::InvariantCulture

function To-Decimal($x) { [decimal]$x }
function Total($items) {
    $sum = [decimal]0
    foreach ($item in $items) { $sum += [decimal]$item }
    return $sum
}
function Product([decimal]$base, [int]$times) {
    $power = [decimal]1
    for ($i=0; $i -lt $times; $i++) { $power *= $base }
    return $power
}
function ActualDiscount([decimal]$annual, [int]$days) {
    $less = [decimal]1
    $more = 1 + $annual
    for ($i=0; $i -lt 85; $i++) {
        $middle = ($less + $more) / 2
        if ((Product $middle 365) -gt 1 + $annual) { $more = $middle }
        else { $less = $middle }
    }
    Product (($less + $more) / 2) $days
}
function Rounded([decimal]$x) { [decimal]::Round($x,2) }
function Assert-Near([decimal]$x,[decimal]$y,[string]$description) {
    if ([math]::Abs($x-$y) -gt [decimal]'.000000001') { throw "$description expected $y, got $x" }
}
if ((Product ([decimal]'1.10') 2) -ne [decimal]'1.21') { throw 'Known annual compounding check' }
Assert-Near (ActualDiscount ([decimal]'.10') 730) ([decimal]'1.21') 'Known fractional compounding check'

# Reported 2026-10-02 balances and estimated elapsed quarter, separately from the DCF.
$val = [datetime]'2026-12-16'
$q0 = [datetime]'2026-10-02'
$q1 = [datetime]'2027-01-01'
$q4 = [datetime]'2027-10-01'
$q5 = [datetime]'2027-12-31'
$elapsed = ($val-$q0).Days
$quarterDays = ($q1-$q0).Days
$startWeight = [decimal]($q1-$val).Days / $quarterDays
$endWeight = [decimal]($val.AddYears(1)-$q4).Days / ($q5-$q4).Days
$sharesCheck = ([decimal]142289365 + [decimal]5700000) * 8 / 1000000000
Assert-Near $sharesCheck $shares 'Opening share count'
$stubEarnings = ([decimal]'12.4' * [decimal]'.849' - [decimal]'.711') * [decimal]'.857' * $elapsed / $quarterDays
$stubOwner = $stubEarnings - [decimal]'1.990'
$cash = [decimal]'5.136' + $stubOwner - [decimal]'4.045'
$openingTrade = ([decimal]'6.585'+[decimal]'3.016'+[decimal]'.290')-([decimal]'1.285'+[decimal]'.753'+[decimal]'1.529'+[decimal]'1.597')+[decimal]'.900'
$openingTax = [decimal]'1.947' - [decimal]'.227' - [decimal]'.400'
$openingPlant = [decimal]'.705' - [decimal]'.009' + [decimal]'.827' + [decimal]'.800' - [decimal]'.350'
$openingOther = [decimal]'.835' + [decimal]'.168' + [decimal]'.240'
$openingReserve = [decimal]3
$goodwill = [decimal]'4.995'
$openingEquity = $openingPlant+$openingOther+$openingTrade-$openingTax+$openingReserve+$goodwill
$facilityFee = [decimal]1.5 * [decimal]'.00175'
$facilityEnds = [datetime]'2031-09-09'
$stubFeeNet = $facilityFee*$elapsed/365*[decimal]'.857'
$latestCapital = $openingEquity-[decimal]'1.990'
$fundedDebt = [decimal]0
$debtShareCheck = $fundedDebt/$latestCapital

function Test-Value([string]$id, [decimal]$discount, [decimal]$mark, [bool]$precise, [bool]$hold, [bool]$noBorrow, [bool]$includeFee = $false) {
    if ($id -eq 'F') {
        $receipts = [decimal]'.40' + [decimal]'6.585' * [decimal]'.62' + [decimal]'3.016' * [decimal]'.37' + [decimal]'.827' * [decimal]'.40' + [decimal]'1.10' + [decimal]'.50'
        $senior = [decimal]'1.50' + [decimal]'1.95' + [decimal]'2.10' + [decimal]'1.65' + [decimal]'1.30'
        $raw = ($receipts-$senior-[decimal]'.75')/(Product (1+$discount) 3)/$sharesCheck
        return [pscustomobject]@{ Id=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Rows=@(); Gross=$receipts; Claims=$senior }
    }
    $branch = if ($id -in 'D','E') { 'A' } else { $id }
    $drivers = $plans[$branch]
    $p1 = foreach ($j in 0..2) {
        [decimal]$quarterGuided[$j]*$startWeight + [decimal]$quarters[$branch][0][$j] + [decimal]$quarters[$branch][1][$j] +
        [decimal]$quarters[$branch][2][$j] + [decimal]$quarters[$branch][3][$j]*$endWeight
    }
    $plant = $openingPlant
    $otherAsset = $openingOther
    $trade = $openingTrade
    $taxLiability = $openingTax
    $reserve = $openingReserve
    $equityCheck = $openingEquity
    $heldAt = if ($id -eq 'E') { 9 } else { [int]$drivers.FadeStart }
    $rows = [System.Collections.Generic.List[object]]::new()
    $oldDebt = $fundedDebt
    $policyL = if ($noBorrow) { [decimal]0 } else { $debtShareCheck }
    $df = [decimal]1
    for ($i=0; $i -lt 10; $i++) {
        $period = $i+1
        $merchant = $id -eq 'E' -and $period -ge 9
        $m = $period - 9
        # Density appears in both bit and price indices and cancels in sales.
        $dcSales = $p1[0] * [decimal]$drivers.DCBits[$i] * [decimal]$drivers.DCPrice[$i]
        $edgeSales = $p1[1] * [decimal]$drivers.EdgeBits[$i] * [decimal]$drivers.EdgePrice[$i]
        $consumerSales = $p1[2] * [decimal]$common.ConsumerBits[$i] * [decimal]$common.ConsumerPrice[$i]
        $hbfSales = [decimal]0
        $additionalResearch = [decimal]0
        $newProductCost = [decimal]0
        if ($id -eq 'D') {
            $hbfSales = [decimal]$hbfBits[$i] * [decimal]$hbfPrice[$i]
            $additionalResearch = [decimal]$hbfRD[$i]
            $newProductCost = $hbfSales * [decimal]$hbfCost[$i]
        }
        $costScale = 1 - [decimal]'.03' * $i / 9
        if ($merchant) {
            $dcSales *= [decimal]$merchantDC[$m]
            $edgeSales *= [decimal]$merchantEdge[$m]
            $consumerSales *= [decimal]$merchantRetail[$m]
            $cashProductCost = ($dcSales+$edgeSales+$consumerSales) * [decimal]$merchantGrossCashCost[$m] * $costScale
            $fixed = [decimal]$merchantFixed[$m]
            $idle = [decimal]0
            $overhead = [decimal]$merchantOpex[$m]
            $comp = [decimal]$merchantSbc[$m]
            $transition = [decimal]$merchantTransition[$m]
            $depRate = [decimal]$merchantDep[$m]
            $capRate = [decimal]$merchantCap[$m]
            $prepaidRate = [decimal]$merchantOther[$m]
            $arDays = [decimal]$merchantArDays[$m]
            $inventoryDays = [decimal]$merchantInvDays[$m]
            $payableDays = [decimal]$merchantPayDays[$m]
            $depositRatio = [decimal]$merchantAdvance[$m]
        } else {
            $dcUnitCost = [decimal]'.135' * [decimal]$drivers.CostDC[$i]
            $edgeUnitCost = [decimal]'.160' * [decimal]$drivers.CostEdge[$i]
            $consumerUnitCost = [decimal]'.500' * (1 - [decimal]'.041' * $i)
            $cashProductCost = $costScale*(
                $p1[0]*[decimal]$drivers.DCBits[$i]*[decimal]$densityDC[$i]*$dcUnitCost +
                $p1[1]*[decimal]$drivers.EdgeBits[$i]*[decimal]$densityEdge[$i]*$edgeUnitCost +
                $p1[2]*[decimal]$common.ConsumerBits[$i]*$consumerUnitCost) + $newProductCost
            $fixed = [decimal]$drivers.Fixed[$i]
            $idle = [decimal]$drivers.Idle[$i]
            $overhead = [decimal]$drivers.RD[$i]+[decimal]$drivers.SG[$i]+$additionalResearch
            $comp = [decimal]$drivers.Sbc[$i]
            $transition = [decimal]0
            $depRate = [decimal]$drivers.Dep[$i]
            $capRate = [decimal]$drivers.Cap[$i]
            $prepaidRate = [decimal]$drivers.Other[$i]
            $arDays = [decimal]$drivers.ArDays[$i]
            $inventoryDays = [decimal]$drivers.InvDays[$i]
            $payableDays = [decimal]$drivers.PayDays[$i]
            $depositRatio = [decimal]$drivers.Advance[$i]
        }
        $nandSales = $dcSales+$edgeSales+$consumerSales
        $sales = $nandSales+$hbfSales
        $da = $nandSales*$depRate+$hbfSales*[decimal]'.040'
        $capex = $nandSales*$capRate+$hbfSales*[decimal]'.105'
        $prepaidInvestment = $nandSales*$prepaidRate+$hbfSales*[decimal]'.026'
        $ebit = $sales-$cashProductCost-$fixed-$idle-$da-$overhead-$comp-$transition
        $workingTrade = $sales*($arDays/365-$depositRatio-[decimal]'.018') + ($cashProductCost+$fixed)*($inventoryDays-$payableDays)/365
        if ($hold -and $period -gt $heldAt) {
            $anchor = $rows[$heldAt-1]
            $ebit = $sales*$anchor.EBIT/$anchor.Revenue
            $capex = $sales*$anchor.Capex/$anchor.Revenue
            $da = $sales*$anchor.DA/$anchor.Revenue
            $workingTrade = $sales*$anchor.Trade/$anchor.Revenue
        }
        $periodStart = $val.AddYears($i)
        $periodEnd = $val.AddYears($period)
        $fee = [decimal]0
        if ($includeFee -and $periodStart -lt $facilityEnds) {
            $chargeEnd = if ($periodEnd -lt $facilityEnds) { $periodEnd } else { $facilityEnds }
            $fee = $facilityFee*($chargeEnd-$periodStart).Days/($periodEnd-$periodStart).Days
        }
        $interest = $oldDebt*[decimal]'.0615'+$fee
        $effectiveTax = [decimal]$common.CashTax[$i]
        $tax = [math]::Max([decimal]0,($ebit-$interest)*$effectiveTax)
        $income = $ebit-$interest-$tax
        $endingTax = $tax*[decimal]'.12'
        $endingReserve = [math]::Max([decimal]3,$sales*[decimal]'.06')
        $changeWC = ($workingTrade-$endingTax+$endingReserve)-($trade-$taxLiability+$reserve)
        $investment = $capex-$da+$changeWC+$prepaidInvestment
        $newDebt = $investment*$policyL
        $cashToCommon = $income+$da-$capex-$changeWC-$prepaidInvestment+$newDebt
        $writeOff = [decimal]0
        if ($merchant -and $period -eq 9) {
            $writeOff = $plant*[decimal]'.45'+$otherAsset*[decimal]'.30'
            $plant *= [decimal]'.55'
            $otherAsset *= [decimal]'.70'
        }
        $plant += $capex-$da
        $otherAsset += $prepaidInvestment
        $trade = $workingTrade
        $taxLiability = $endingTax
        $reserve = $endingReserve
        $oldDebt += $newDebt
        $equityCheck += $income-$cashToCommon-$writeOff
        $operatingCapital = $plant+$otherAsset+$trade-$taxLiability+$reserve+$goodwill
        $residual = $operatingCapital-$oldDebt-$equityCheck
        Assert-Near $residual 0 "Independent balance sheet $id P$period"
        $df *= (1+$discount)
        $rows.Add([pscustomobject]@{ ID=$id; Period=$period; End=$val.AddYears($period).ToString('yyyy-MM-dd');
            Revenue=$sales; EBIT=$ebit; DA=$da; Capex=$capex; WC=$changeWC; Other=$prepaidInvestment;
            OwnerCash=$cashToCommon; PV=$cashToCommon/$df; Trade=$trade; Tax=$tax; TaxRate=$effectiveTax;
            NetIncome=$income; Plant=$plant; OtherAsset=$otherAsset; TaxLiability=$taxLiability;
            Reserve=$reserve; Debt=$oldDebt; Equity=$equityCheck; Capital=$operatingCapital;
            Investment=$investment; Fee=$fee; DiscountDenominator=$df; Balance=$residual; WriteOff=$writeOff })
    }
    $last = $rows[9]
    $terminalEbit = $last.EBIT*(1+$g)
    $multipliers = if ($id -eq 'C') { $terminalCycle.LowCost } else { $terminalCycle.Ordinary }
    Assert-Near ((Total $multipliers)/$multipliers.Count) 1 "Mean cycle pricing $id"
    Assert-Near ((Total $terminalCycle.Idle)/$multipliers.Count) 1 "Mean cycle idle $id"
    $terminalNopat = $terminalEbit*(1-$last.TaxRate)
    $terminalIncome = $terminalNopat-$oldDebt*[decimal]'.0615'*(1-$last.TaxRate)
    $required = $g/$discount*$terminalNopat
    $terminalCash = $terminalIncome-(1-$policyL)*$required
    $terminal = $terminalCash/($discount-$g)
    Assert-Near $terminal ($terminalNopat/$discount) "Unlevered r=R terminal identity $id"
    $pvTerminal = $terminal/$df
    $pvCash = Total $rows.PV
    $nanyaDiscount = Product (1+$discount) 3
    if ($precise) { $nanyaDiscount = ActualDiscount $discount ($NanyaSaleDate-$val).Days }
    $locked = ($mark-($mark-[decimal]'.970')*[decimal]'.21')/$nanyaDiscount
    $assetSurplus = $cash + [decimal]'.070' - [decimal]3 + $locked + [decimal]'.103'
    if ($includeFee) { $assetSurplus -= $stubFeeNet }
    $raw = ($pvCash+$pvTerminal+$assetSurplus)/$sharesCheck
    return [pscustomobject]@{ Id=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); ExplicitPV=$pvCash;
        TerminalPV=$pvTerminal; Terminal=$terminal; TermEbit=$terminalEbit; TermNopat=$terminalNopat;
        TermInvestment=$required; TermCash=$terminalCash; NanyaPV=$locked; Surplus=$assetSurplus; Rows=$rows }
}

$earlier = @{ A=126.95; B=222.32; C=65.38; D=168.35; E=80.16; F=0 }
$priorMinus = @{A=142.35; B=253.38; C=72.49; D=191.71; E=85.79; F=0}
$priorPlus = @{A=114.61; B=197.65; C=59.65; D=149.76; E=75.43; F=0}
$priorHold = @{A=160.58; B=275.28; C=81.83; D=193.31; E=73.99; F=0}
$old = [ordered]@{}
$lockup = [ordered]@{}
$remark = [ordered]@{}
$feeCase = [ordered]@{}
$result = [ordered]@{}
$pred = [ordered]@{}
foreach ($id in $probabilities.Keys) {
    $old[$id] = Test-Value $id $originalRate $filing.Nanya $false $false $false
    $lockup[$id] = Test-Value $id $originalRate $filing.Nanya $true $false $false
    $remark[$id] = Test-Value $id $originalRate $NewNanyaMark $true $false $false
    $feeCase[$id] = Test-Value $id $originalRate $NewNanyaMark $true $false $false $true
    $result[$id] = Test-Value $id $valuationRate $NewNanyaMark $true $false $false $true
    Assert-Near (Rounded $old[$id].Value) ([decimal]$earlier[$id]) "Independent base equity value $id"
    Assert-Near (Rounded (Test-Value $id ($originalRate-[decimal]'.01') $filing.Nanya $false $false $false).Value) ([decimal]$priorMinus[$id]) "Independent old minus 100 bp $id"
    Assert-Near (Rounded (Test-Value $id ($originalRate+[decimal]'.01') $filing.Nanya $false $false $false).Value) ([decimal]$priorPlus[$id]) "Independent old plus 100 bp $id"
    Assert-Near (Rounded (Test-Value $id $originalRate $filing.Nanya $false $true $false).Value) ([decimal]$priorHold[$id]) "Independent old pre-fade hold $id"
    $pred[$id] = [pscustomobject]@{
        Minus=(Test-Value $id ($valuationRate-[decimal]'.01') $NewNanyaMark $true $false $false $true).Value
        Plus=(Test-Value $id ($valuationRate+[decimal]'.01') $NewNanyaMark $true $false $false $true).Value
        NoBorrow=(Test-Value $id $valuationRate $NewNanyaMark $true $false $true $true).Value
        Hold=(Test-Value $id $valuationRate $NewNanyaMark $true $true $false $true).Value
    }
}
foreach ($id in $probabilities.Keys) { Assert-Near $pred[$id].NoBorrow $result[$id].Value "Zero-funded borrowing sensitivity $id" }
# Only here read the previous outputs. Compare 50 rows and their major roll-forwards.
$previous = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$mapping = @{Revenue='Revenue'; EBIT='EBIT'; DA='Dep'; Capex='Capex'; WC='WCInvestment'; Other='OtherInvestment';
    OwnerCash='OwnerCash'; PV='PV'; Trade='Trade'; Tax='Tax'; NetIncome='NetIncome'; Plant='NetPlant';
    OtherAsset='OtherOperatingAssets'; TaxLiability='TaxPayable'; Reserve='OperatingCash'; Debt='Debt'; Equity='Equity';
    Capital='Capital'; Investment='NetInvestment'; DiscountDenominator='DiscountDenominator'; WriteOff='Impairment'}
if ($previous.Count -ne 50) { throw 'Expected 50 prior periods' }
foreach ($record in $previous) {
    $row = $old[$record.ID].Rows[([int]$record.Year-1)]
    if ($row.End -ne $record.End) { throw 'Period date mismatch' }
    foreach ($key in $mapping.Keys) {
        Assert-Near $row.$key ([decimal]::Parse($record.($mapping[$key]),$number)) "$($record.ID) P$($record.Year) $key"
    }
}
function Weighted($outcomes) {
    $products = foreach ($id in $probabilities.Keys) { [decimal]$probabilities[$id]*(Rounded $outcomes[$id].Value) }
    Rounded (Total $products)
}
if ((Total $probabilities.Values) -ne 1) { throw 'Bad probability sum' }
foreach ($p in $probabilities.Values) {
    $p = [decimal]$p
    if ($p -ge [decimal]'.10' -and ($p % [decimal]'.05') -ne 0) { throw 'Invalid probability step' }
    if (($p % [decimal]'.01') -ne 0) { throw 'Invalid small probability step' }
}
$output = foreach ($id in $probabilities.Keys) {
    [pscustomobject]@{ ID=$id; Name=$names[$id]; Probability=[decimal]$probabilities[$id];
        Original=(Rounded $old[$id].Value); Timing=(Rounded $lockup[$id].Value); Mark=(Rounded $remark[$id].Value); Fee=(Rounded $feeCase[$id].Value);
        Final=(Rounded $result[$id].Value); Raw=(Rounded $result[$id].Raw);
        Minus=(Rounded $pred[$id].Minus); Plus=(Rounded $pred[$id].Plus); NoBorrow=(Rounded $pred[$id].NoBorrow);
        Hold=(Rounded $pred[$id].Hold) }
}
$oldWeight = Weighted $old
$newTimingWeight = Weighted $lockup
$newMarkWeight = Weighted $remark
$feeWeight = Weighted $feeCase
$finalWeight = Weighted $result
$fy25Capital = [decimal]'9.216' + [decimal]'1.829' + [decimal]'.020' - [decimal]'1.481'
$fy26Capital = [decimal]'15.736' - [decimal]'4.762' - [decimal]'1.777'
$fy25Roic = [decimal]'.507'*[decimal]'.79'/$fy25Capital
$fy26Roic = [decimal]'12.468'*[decimal]'.79'/(($fy25Capital+$fy26Capital)/2)
"Opening Fiscal bridge days elapsed=$elapsed, weights=$startWeight/$endWeight; income=$stubEarnings, owner=$stubOwner, cash=$cash; L=$debtShareCheck and latest capital=$latestCapital"
"FY25/FY26 historical capital=$fy25Capital/$fy26Capital; ROIC=$fy25Roic/$fy26Roic"
"Reproduced 50 period ends and $($mapping.Count) financial fields each. Rate $originalRate to $valuationRate."
"Original/timing/mark/fee/final weighted values: $oldWeight/$newTimingWeight/$newMarkWeight/$feeWeight/$finalWeight"
"Asset bridge Nanya original/timing/mark/final: $($old.A.NanyaPV)/$($lockup.A.NanyaPV)/$($remark.A.NanyaPV)/$($result.A.NanyaPV); excess final $($result.A.Surplus)"
$output | Format-Table -AutoSize
foreach ($id in 'A','B','C','D','E') {
    $case=$result[$id]
    '{0}: P1/2 sales {1:N5}/{2:N5}; P1/2 NI {3:N5}/{4:N5}; P5/10 rev {5:N5}/{6:N5}; terminal NOPAT/net investment/cash/TV {7:N5}/{8:N5}/{9:N5}/{10:N5}; PVs explicit/TV {11:N5}/{12:N5}' -f $id,
        $case.Rows[0].Revenue,$case.Rows[1].Revenue,$case.Rows[0].NetIncome,$case.Rows[1].NetIncome,
        $case.Rows[4].Revenue,$case.Rows[9].Revenue,$case.TermNopat,$case.TermInvestment,$case.TermCash,
        $case.Terminal,$case.ExplicitPV,$case.TerminalPV
}
foreach ($period in 1,2) {
    $rev=[decimal]0
    $ni=[decimal]0
    foreach ($id in 'A','B','C','D','E') {
        $rev += $result[$id].Rows[$period-1].Revenue*[decimal]$probabilities[$id]
        $ni += $result[$id].Rows[$period-1].NetIncome*[decimal]$probabilities[$id]
    }
    "P$period weighted revenue=$rev NI=$ni EPS=$($ni/$sharesCheck)"
}
$changedSchedule = foreach ($i in 0..5) {
    $a = $old.A.Rows[$i]
    $b = $feeCase.A.Rows[$i]
    [pscustomobject]@{ P=($i+1); Fee=$b.Fee; DeltaTax=$b.Tax-$a.Tax; DeltaIncome=$b.NetIncome-$a.NetIncome;
        DeltaWC=$b.WC-$a.WC; DeltaCF=$b.OwnerCash-$a.OwnerCash; DeltaPV=$b.PV-$a.PV;
        DeltaClosingTax=$b.TaxLiability-$a.TaxLiability; DeltaEquity=$b.Equity-$a.Equity }
}
$changedSchedule | Format-Table -AutoSize
if ($WriteTables) {
    $changedSchedule | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-schedule.csv') -NoTypeInformation -Encoding UTF8
    $output | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv') -NoTypeInformation -Encoding UTF8
    $objects = foreach ($entry in $output) {
        '{"name": "' + $entry.Name + '", "probability": ' + $entry.Probability.ToString('0.00',$number) +
        ', "fair_value": ' + $entry.Final.ToString('0.00',$number) + '}'
    }
    $json = '['+[environment]::NewLine + ($objects -join (','+[environment]::NewLine)) + [environment]::NewLine+']'
    $parsed = ConvertFrom-Json -InputObject $json
    if ($parsed.Count -ne $output.Count) { throw 'JSON row count differs' }
    $jsonWeighted = [decimal]0
    for ($i=0; $i -lt $parsed.Count; $i++) {
        $entry=$parsed[$i]
        $fields=$entry.PSObject.Properties.Name -join ','
        if ($fields -ne 'name,probability,fair_value' -or $entry.name -ne $output[$i].Name) { throw 'JSON shape differs' }
        if ([decimal]$entry.probability -ne $output[$i].Probability -or [decimal]$entry.fair_value -ne $output[$i].Final) { throw 'JSON numbers differ' }
        $jsonWeighted += [decimal]$entry.probability*[decimal]$entry.fair_value
    }
    Assert-Near (Rounded $jsonWeighted) $finalWeight 'JSON weighted value'
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Encoding UTF8
}




