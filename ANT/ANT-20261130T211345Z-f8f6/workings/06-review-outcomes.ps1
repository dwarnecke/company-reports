param([string]$RunDirectory = (Split-Path -Parent $PSScriptRoot))
$ErrorActionPreference = 'Stop'

# USD billions and share counts in billions unless indicated. Inputs come from the
# final prospectus, closing 8-K, and stated Model and Refute operating assumptions.
$yield = [decimal]0.0493
$erp = [decimal]0.0441
$rate = $yield + $erp
$tol = [decimal]0.000000001
$caseIds = 'A','B','C','D','E'
$names = @('Workflow Platform','Competitive Inference','Restricted Frontier','Adoption Plateau','Funding Restructuring')
$odds = [decimal[]]@(0.35,0.35,0.15,0.10,0.05)
$growth = [decimal[]]@(0.035,0.03,0.025,0.02)
$lending = [decimal[]]@(0.066,0.07,0.075,0.08)
$workflowReturn = [decimal]0.16
$federalRate = [decimal]0.21
$otherTaxRate = [decimal]0.03
$lowerTax = [decimal]0.0015
$creditThreshold = [decimal]0.000025
$serviceLife = 5
$commissioningDelayMix = [decimal]0.5
$decemberRevenue = [decimal]7.30
$decemberUsage = [decimal]0.79
$monthWeights = @(3,3,3,2)
$fadeYear = 5
$year0 = 2026
$filedTreasuryShares = [decimal]62208882
$shareCount = ([decimal]7730665959 + [decimal]4818538050 + [decimal]1774342693 + [decimal]1026660010 +
    [decimal]47041287 + [decimal]1590190 + ([decimal]1840444962 - [decimal]292768653) + [decimal]553441297 - $filedTreasuryShares)/[decimal]1e9
$minimumCash = [decimal]5
$accountDebt = [decimal]0.349+[decimal]1.325
$normalizedPayables = [decimal]9.426 - ([decimal]0.349+[decimal]0.907+[decimal]1.960+[decimal]0.450+[decimal]0.071)
$septemberWc = $minimumCash+[decimal]7.892+[decimal]1.283-[decimal]0.050+[decimal]0.684-$normalizedPayables-[decimal]1.971
$advances = [decimal]4.265-([decimal]0.684+[decimal]0.094+[decimal]1.128+[decimal]0.894)
$netEquipment = [decimal]3.061+$advances
$existingIntangibles = @(
    @{ Book=[decimal]0.079; Life=[decimal]1.7 }
    @{ Book=[decimal]0.015; Life=[decimal]1.2 }
)
$otherOperatingAssets = [decimal]0.595+$existingIntangibles[0].Book+$existingIntangibles[1].Book
$netLeaseAsset = [decimal]2.839-[decimal]2.810
$sepInvested = $septemberWc+$netEquipment+$otherOperatingAssets+$netLeaseAsset
$borrowShare = $accountDebt/$sepInvested
$stubDAndA = [decimal]0.350
$stubCapex = [decimal]6.000
$stubWc = [decimal]1.250
$stubOther = [decimal]0.100
$stubFunding = [decimal]1.000
$stubMovement = ([decimal]6.5+[decimal]7.2)*[decimal]-0.08+[decimal]0.950+$stubDAndA-
    $accountDebt*$lending[0]/[decimal]6-[decimal]0.050-$stubCapex-$stubWc-$stubOther+$stubFunding+[decimal]1.100-[decimal]0.450
$excess = [decimal]232.351+([decimal]0.147*[decimal]83)+$stubMovement-$minimumCash-
    ([decimal]0.907+[decimal]1.974-[decimal]1.325)
$startingWc = $septemberWc+$stubWc
$startingOwned = $netEquipment+$stubCapex-$stubDAndA
$startingOther = $otherOperatingAssets+$stubOther
$startingDebt = $accountDebt+$stubFunding
$stubYears = [decimal]2/[decimal]12
$ttm = [ordered]@{
    Revenue=@(4.585,2.545,33.242); EBIT=@(-8.060,-5.224,-1.260); NI=@(-41.965,-25.107,-104.039)
    DA=@(0.040,0.024,0.250); SBC=@(1.165,0.591,3.255); PPandE=@(0.131,0.111,0.925)
    EquipmentAdvances=@(0.054,0.051,1.955); FinanceLeaseAdditions=@(0,0,1.759); AcquisitionConsideration=@(0.171,0,0.589)
    Receivables=@(-0.834,-0.500,-7.076); Prepaids=@(1.771,0.779,1.435); Payables=@(2.079,1.867,4.377)
    DeferredRevenue=@(0.241,0.194,1.702)
}

function Require-Near([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([math]::Abs($actual-$expected) -gt $tol) { throw "$label differs: $actual instead of $expected" }
}
Require-Near ([decimal]121/([decimal]1.1*[decimal]1.1)) 100 'Two-year discount check'
$history = [ordered]@{}
foreach ($key in $ttm.Keys) {
    $source = $ttm[$key]
    $history[$key] = [decimal]$source[0]-[decimal]$source[1]+[decimal]$source[2]
}
$history.WorkingCapitalInvestment = -($history.Receivables+$history.Prepaids+$history.Payables+$history.DeferredRevenue)

function Read-Table([string]$source, [string]$heading, [string]$rowStart) {
    $lines = @(Get-Content -LiteralPath $source -Encoding UTF8)
    $header = -1
    for ($index=0; $index -lt $lines.Count; $index++) {
        if ($lines[$index].StartsWith($heading)) { $header=$index; break }
    }
    if ($header -lt 0) { throw "Missing table in $source ($heading)" }
    for ($index=$header+2; $index -lt $lines.Count -and $lines[$index].StartsWith($rowStart); $index++) {
        ,@($lines[$index].Trim('|').Split('|') | ForEach-Object { $_.Trim() })
    }
}
function Get-Decimals([string]$s) {
    foreach ($part in $s.Split(',')) {
        [decimal]::Parse(($part.Replace([char]0x2212,[char]45) -replace '[%*\s]',''),[Globalization.CultureInfo]::InvariantCulture)
    }
}
$model = Join-Path $RunDirectory '03-model.md'
$refute = Join-Path $RunDirectory '04-refute.md'
$compare = Join-Path $RunDirectory '05-compare.md'
$monthly = @(Read-Table $model ('| ID | Jan'+[char]0x2013+'Mar monthly') '| ')
$revenue = @(Read-Table $model '| ID | Paid workload volume' '| ')
$costs = @(Read-Table $model '| ID | Cost of revenue' '| ')
$ratios = @(Read-Table $model '| ID | SBC within costs' '| ')

function New-CreditBalances {
    @{ LegacyNol=[decimal]8.2; OngoingNol=[decimal]0; StateNol=[decimal]4.2;
       FederalCredit=[decimal]0.656; StateCredit=[decimal]0.343 }
}

function Get-CashTax([decimal]$sales, [decimal]$income, [int]$p, [hashtable]$carry, [int]$version) {
    $minimumTax = $sales*$lowerTax
    if ($income -le 0) { $carry.OngoingNol -= $income; return $minimumTax }
    $budget = $income*[decimal]0.80
    $oldLoss = [math]::Min([math]::Min($carry.LegacyNol, [decimal]2),$budget)
    $nextLoss = [math]::Min($carry.OngoingNol,$budget-$oldLoss)
    $carry.LegacyNol -= $oldLoss
    $carry.OngoingNol -= $nextLoss
    if ($p+$year0 -gt 2033) { $carry.StateNol=[decimal]0 }
    $stateLoss = [math]::Min($carry.StateNol,[math]::Min($income,[decimal]1))
    $carry.StateNol -= $stateLoss
    $federal = ($income-$oldLoss-$nextLoss)*$federalRate
    $state = ($income-$stateLoss)*$otherTaxRate
    $permittedFederal = $federal
    if ($version -ge 2) { $permittedFederal -= [decimal]0.25*[math]::Max([decimal]0,$federal-$creditThreshold) }
    $federalUsed = [math]::Min([math]::Min($carry.FederalCredit,[decimal]0.25),$permittedFederal)
    $stateUsed = [math]::Min([math]::Min($carry.StateCredit,[decimal]0.15),$state)
    if ($version -ge 1) {
        $creditRoom = [math]::Max([decimal]0,$federal+$state-$minimumTax)
        $federalUsed = [math]::Min($federalUsed,$creditRoom)
        $stateUsed = [math]::Min($stateUsed,$creditRoom-$federalUsed)
    }
    $carry.FederalCredit -= $federalUsed
    $carry.StateCredit -= $stateUsed
    return [math]::Max($minimumTax,$federal+$state-$federalUsed-$stateUsed)
}

function Add-Equipment([System.Collections.Generic.List[object]]$register, [decimal]$outlay, [int]$endPeriod) {
    $register.Add(@{ Start=$endPeriod+1; Amount=$outlay*([decimal]1-$commissioningDelayMix) })
    $register.Add(@{ Start=$endPeriod+2; Amount=$outlay*$commissioningDelayMix })
}

function Get-LegacyAmortization([decimal]$elapsed, [decimal]$window) {
    [decimal]$charge = 0
    foreach ($asset in $existingIntangibles) {
        $overlap = [math]::Max([decimal]0,[math]::Min($asset.Life-$elapsed,$window))
        $charge += $asset.Book*$overlap/$asset.Life
    }
    return $charge
}
$stubAmortization=Get-LegacyAmortization 0 $stubYears

function Get-Path([int]$i, [int]$version, [decimal]$discount=$rate, [bool]$borrowing=$true, [bool]$freeze=$false) {
    $monthlyData=$monthly[$i]
    [decimal]$janNov = 0
    for ($j=0; $j -lt $monthWeights.Count; $j++) {
        $janNov += (Get-Decimals $monthlyData[$j+1]) * $monthWeights[$j]
    }
    Require-Near $janNov (Get-Decimals $monthlyData[5]) 'January-November revenue'
    $usage = $decemberRevenue * $decemberUsage + $janNov * (Get-Decimals $monthlyData[6])/[decimal]100
    $subscriptions = $decemberRevenue + $janNov - $usage
    $revenueDrivers = @($revenue[$i][1..4] | ForEach-Object { ,@(Get-Decimals $_) })
    $expenseDrivers = @($costs[$i][1..4] | ForEach-Object { ,@(Get-Decimals $_) })
    $investDrivers = @($ratios[$i][2..5] | ForEach-Object { ,@(Get-Decimals $_) })
    $g=$growth[$i]
    $localReturn=$discount
    $baseReturn=$rate
    if ($i -eq 0) { $localReturn=$workflowReturn; $baseReturn=$workflowReturn }
    $combinedTax=$federalRate+$otherTaxRate
    $taxCarry=New-CreditBalances
    $register=[System.Collections.Generic.List[object]]::new()
    $wc=$startingWc
    $book=$startingOwned
    $otherAssets=$startingOther
    if ($version -ge 4) {
        $book += $stubAmortization
        $otherAssets -= $stubAmortization
    }
    Add-Equipment $register $book 0
    $debt=$startingDebt
    $netCommon=$wc+$book+$otherAssets+$netLeaseAsset-$debt
    [decimal]$discountFactor=1
    [decimal]$forecastPv=0
    $annual = foreach ($p in 1..10) {
        if ($p -gt 1) {
            $usage *= ([decimal]1+$revenueDrivers[0][$p-2]/100)*([decimal]1+$revenueDrivers[1][$p-2]/100)
            $subscriptions *= ([decimal]1+$revenueDrivers[2][$p-2]/100)*([decimal]1+$revenueDrivers[3][$p-2]/100)
        }
        $sales = $usage+$subscriptions
        $k = $p-1
        if ($freeze -and $p -gt $fadeYear) { $k=$fadeYear-1 }
        $originalDAndA=$sales*$investDrivers[0][$k]/100
        $depreciation=$originalDAndA
        if ($version -ge 3) {
            $depreciation=[decimal]0
            foreach ($asset in $register) {
                if ($p -ge $asset.Start -and $p -lt $asset.Start+$serviceLife) { $depreciation += $asset.Amount/$serviceLife }
            }
            if ($freeze -and $p -gt $fadeYear) { $depreciation=$yearFiveDaShare*$sales }
        }
        if ($p -eq $fadeYear) { $yearFiveDaShare=$depreciation/$sales }
        $amortization=[decimal]0
        if ($version -ge 4) { $amortization=Get-LegacyAmortization ($stubYears+$p-1) 1 }
        [decimal]$expenseShare=0
        foreach ($expense in $expenseDrivers) { $expenseShare += $expense[$k]/100 }
        $ebit=$sales*([decimal]1-$expenseShare)+$originalDAndA-$depreciation-$amortization
        $endWc=$sales*$investDrivers[2][$k]/100
        $extraInvestment=$sales*$investDrivers[3][$p-1]/100
        $capex=$sales*$investDrivers[1][$k]/100
        if ($p -eq 10 -and -not $freeze) {
            $netReinvestment=$g/$baseReturn*$ebit*([decimal]1-$combinedTax)
            $capex=$depreciation+$netReinvestment-($endWc-$endWc/([decimal]1+$g))-$extraInvestment
        }
        $interest=$debt*$lending[$i]
        $incomeBeforeTax=$ebit-$interest
        $tax=Get-CashTax $sales $incomeBeforeTax $p $taxCarry $version
        $income=$incomeBeforeTax-$tax
        $reinvestment=$capex-$depreciation-$amortization+$endWc-$wc+$extraInvestment
        $netDebt=[decimal]0
        if ($borrowing) { $netDebt=[math]::Max(-$debt,$reinvestment*$borrowShare) }
        $ownerCash=$income-$reinvestment+$netDebt
        $discountFactor *= [decimal]1+$discount
        $forecastPv += $ownerCash/$discountFactor
        $book += $capex-$depreciation
        $otherAssets += $extraInvestment-$amortization
        $netCommon += $income-$ownerCash
        $debt += $netDebt
        $wc=$endWc
        Add-Equipment $register $capex $p
        Require-Near ($book+$otherAssets+$wc+$netLeaseAsset) ($netCommon+$debt) ('Balance '+$caseIds[$i]+' '+$p)
        if ($version -ge 3 -and -not $freeze) {
            [decimal]$vintageBook = 0
            foreach ($asset in $register) {
                $consumedYears=[Math]::Max(0,[Math]::Min($serviceLife,$p-$asset.Start+1))
                $vintageBook += $asset.Amount*([decimal]1-[decimal]$consumedYears/$serviceLife)
            }
            Require-Near $book $vintageBook 'Depreciation by vintage'
        }
        [pscustomobject]@{ Period=$p; Date=([datetime]::new($year0+$p,11,30)); Sales=$sales; EBIT=$ebit;
            DAndA=$depreciation+$amortization; Amortization=$amortization; Capex=$capex; NetIncome=$income;
            OwnerCash=$ownerCash; Equipment=$book; OtherAssets=$otherAssets; Debt=$debt; Common=$netCommon;
            NetBorrowing=$netDebt; Interest=$interest; CashTax=$tax }
    }
    $p11Revenue=$annual[-1].Sales*([decimal]1+$g)
    $p11Ebit=$annual[-1].EBIT*([decimal]1+$g)
    $p11Pretax=$p11Ebit-$debt*$lending[$i]
    $p11Nopat=$p11Ebit*([decimal]1-$combinedTax)
    $terminalInvestment=($g/$localReturn)*$p11Nopat
    $p11Tax=[math]::Max($p11Revenue*$lowerTax,$p11Pretax*$combinedTax)
    $p11Cash=$p11Pretax-$p11Tax-$terminalInvestment
    if ($borrowing) { $p11Cash += $borrowShare*$terminalInvestment }
    $terminalValue=$p11Cash/($discount-$g)
    $pvTerminal=$terminalValue/$discountFactor
    [decimal]$pvCarry=0
    for ($p=11; $p -le 110 -and $p11Pretax -gt 0; $p++) {
        $discountFactor *= [decimal]1+$discount
        $normalizedTax=[math]::Max($p11Revenue*$lowerTax,$p11Pretax*$combinedTax)
        $pvCarry += ($normalizedTax-(Get-CashTax $p11Revenue $p11Pretax $p $taxCarry $version))/$discountFactor
        $p11Revenue *= [decimal]1+$g
        $p11Pretax *= [decimal]1+$g
    }
    $totalEquity=$forecastPv+$pvTerminal+$pvCarry+$excess
    [pscustomobject]@{ Value=[math]::Max([decimal]0,$totalEquity)/$shareCount; Annual=$annual;
        ForecastPV=$forecastPv; TerminalValue=$terminalValue; TerminalPV=$pvTerminal; FiniteTaxPV=$pvCarry;
        P11Investment=$terminalInvestment; P11NOPAT=$p11Nopat; P11Cash=$p11Cash }
}

function Read-DisplayedOutcomes([string]$file) {
    @(Read-Table $file '| ID | Name | Probability | Per-share value |' '| ' | Where-Object { $_[0] -in $caseIds })
}

$refuteOutcomes=Read-DisplayedOutcomes $refute
$compareOutcomes=Read-DisplayedOutcomes $compare
$refuteSensitivity=@(Read-Table $refute '| ID | Base minus 100 bp' '| ')
$refuteLog=@(Read-Table $refute '| Finding | ID | Probability before' '| ')
$payout=[decimal]80-([decimal]15+[decimal]56+[decimal]30+[decimal]5+[decimal]5.5903)
$factor=[decimal]1
foreach ($p in 1..4) { $factor *= [decimal]1+$rate }
$eUnfloored=$payout/$factor/$shareCount
$eValue=[math]::Max([decimal]0,$eUnfloored)

$outcomes=@()
$jsonLines=@()
$results=@()
$changedAnnual=@()
$weightedStages=[decimal[]]@(0,0,0,0,0)
[decimal]$printedWeighted=0
[decimal]$totalProbability=0
for ($i=0; $i -lt $caseIds.Count; $i++) {
    $id=$caseIds[$i]
    $probability=$odds[$i]
    $oddsStep=[decimal]0.05
    if ($probability -lt [decimal]0.10) { $oddsStep=[decimal]0.01 }
    if ($probability % $oddsStep -ne 0) { throw "$id has invalid probability precision." }
    $totalProbability += $probability
    $value=$eValue
    $verifiedValue=$eValue
    if ($id -ne 'E') {
        $steps=@(foreach ($version in 0..4) { Get-Path $i $version })
        $old=$steps[3]
        $new=$steps[4]
        $verifiedValue=$old.Value
        $value=$new.Value
        foreach ($version in 0..4) { $weightedStages[$version]+=$probability*$steps[$version].Value }
        $sensitivity=@((Get-Path $i 3 ($rate-[decimal]0.01)).Value,(Get-Path $i 3 ($rate+[decimal]0.01)).Value,
            (Get-Path $i 3 $rate $false).Value,(Get-Path $i 3 $rate $true $true).Value)
        for ($j=0; $j -lt $sensitivity.Count; $j++) {
            Require-Near ([decimal]::Round($sensitivity[$j],2)) ([decimal]$refuteSensitivity[$i][$j+1].TrimStart('$')) "Sensitivity $id"
        }
        foreach ($version in 1,3) {
            $record=@($refuteLog | Where-Object { $_[0] -eq "R$version" -and $_[1] -eq $id })
            if ($record.Count -ne 1) { throw "Missing or duplicate log row for R$version $id" }
            $record=$record[0]
            $logValues=@(($record[3] -split [char]0x2192) | ForEach-Object { [decimal]$_.Trim().TrimStart('$') })
            $logOdds=@(($record[2] -split [char]0x2192) | ForEach-Object { [decimal]$_.Trim() })
            Require-Near $logOdds[0] $probability "Prior odds $id"
            Require-Near $logOdds[1] $probability "Later odds $id"
            Require-Near $logValues[0] ([decimal]::Round($steps[$version-1].Value,2)) "Prior R$version value $id"
            Require-Near $logValues[1] ([decimal]::Round($steps[$version].Value,2)) "Later R$version value $id"
        }
        Require-Near $steps[1].Value $steps[2].Value "R2 $id"
        $revisedSensitivity=@((Get-Path $i 4 ($rate-[decimal]0.01)).Value,(Get-Path $i 4 ($rate+[decimal]0.01)).Value,
            (Get-Path $i 4 $rate $false).Value,(Get-Path $i 4 $rate $true $true).Value)
        $results += [pscustomobject]@{ ID=$id; P1Sales=$new.Annual[0].Sales; PriorP1OwnerCash=$old.Annual[0].OwnerCash; P1OwnerCash=$new.Annual[0].OwnerCash;
            FirstEnd=$new.Annual[0].Date.ToString('yyyy-MM-dd'); LastEnd=$new.Annual[-1].Date.ToString('yyyy-MM-dd');
            P10Book=$new.Annual[-1].Equipment; P11NOPAT=$new.P11NOPAT; P11Investment=$new.P11Investment;
            P11OwnerCash=$new.P11Cash; ForecastPV=$new.ForecastPV; TerminalValue=$new.TerminalValue;
            TerminalPV=$new.TerminalPV; FiniteTaxPV=$new.FiniteTaxPV; R0=$steps[0].Value; R1=$steps[1].Value; R2=$steps[2].Value; R3=$verifiedValue;
            V1=$value; V1Effect=$value-$verifiedValue; Minus100=$revisedSensitivity[0]; Plus100=$revisedSensitivity[1];
            NoBorrowing=$revisedSensitivity[2]; FixedRatios=$revisedSensitivity[3] }
        Require-Near ($stubAmortization+$new.Annual[0].Amortization+$new.Annual[1].Amortization) ([decimal]0.094) "Legacy intangible roll $id"
        for ($p=0; $p -lt $new.Annual.Count; $p++) {
            $updated=$new.Annual[$p]
            $prior=$old.Annual[$p]
            $changedAnnual += [pscustomobject]@{ ID=$id; Period=$updated.Period; Amortization=$updated.Amortization;
                DAChange=$updated.DAndA-$prior.DAndA; EBITChange=$updated.EBIT-$prior.EBIT; InterestChange=$updated.Interest-$prior.Interest;
                TaxChange=$updated.CashTax-$prior.CashTax; NetIncomeChange=$updated.NetIncome-$prior.NetIncome;
                NetBorrowingChange=$updated.NetBorrowing-$prior.NetBorrowing; OwnerCashChange=$updated.OwnerCash-$prior.OwnerCash;
                EquipmentChange=$updated.Equipment-$prior.Equipment; OtherAssetsChange=$updated.OtherAssets-$prior.OtherAssets;
                DebtChange=$updated.Debt-$prior.Debt; CommonChange=$updated.Common-$prior.Common }
        }
    }
    $rounded=[decimal]::Round($value,2)
    foreach ($priorTable in $refuteOutcomes,$compareOutcomes) {
        $row=$priorTable[$i]
        if ($row[0] -ne $id -or $row[1] -cne $names[$i]) { throw "Outcome identity mismatch for $id." }
        Require-Near ([decimal]$row[2]) $probability "Outcome probability $id"
        Require-Near ([decimal]$row[3].TrimStart('$')) ([decimal]::Round($verifiedValue,2)) "Prior outcome value $id"
    }
    $printedWeighted += $rounded*$probability
    $outcomes += [pscustomobject]@{Name=$names[$i]; Probability=$probability; Value=$rounded}
    $culture=[Globalization.CultureInfo]::InvariantCulture
    $jsonLines += ('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $names[$i],$probability.ToString('F2',$culture),$rounded.ToString('F2',$culture))
}
Require-Near $totalProbability 1 'Total probability'
Require-Near ([decimal]::Round($weightedStages[4],2)) ([decimal]::Round($printedWeighted,2)) 'Rounded weighted value'
$json="[`n"+($jsonLines -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $caseIds.Count) { throw 'JSON length mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $row=$parsed[$i]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $row.name -cne $outcomes[$i].Name) { throw 'JSON shape mismatch.' }
    Require-Near ([decimal]$row.probability) $outcomes[$i].Probability 'JSON probability'
    Require-Near ([decimal]$row.fair_value) $outcomes[$i].Value 'JSON value'
}
[pscustomobject]$history | ConvertTo-Csv -NoTypeInformation
$results | ConvertTo-Csv -NoTypeInformation
$changedAnnual | ConvertTo-Csv -NoTypeInformation
[pscustomobject]@{ DiscountRate=$rate; ShareCount=$shareCount; ExcessAssets=$excess; DebtShare=$borrowShare; EUnfloored=$eUnfloored;
    R1=$weightedStages[1]-$weightedStages[0]; R2=$weightedStages[2]-$weightedStages[1]; R3=$weightedStages[3]-$weightedStages[2];
    V1=$weightedStages[4]-$weightedStages[3]; StubAmortization=$stubAmortization; Unrounded=$weightedStages[4];
    PrintedWeighted=$printedWeighted; ReportedFairValue=[decimal]::Round($printedWeighted,2) } | ConvertTo-Csv -NoTypeInformation
$json
