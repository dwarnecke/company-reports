$ErrorActionPreference = 'Stop'

# Import operating assumptions, never the earlier valuation implementations.
. "$PSScriptRoot/03-model-inputs.ps1"

# Reopened primary-source inputs and previously recorded judgments. Amounts are USD billions.
[decimal]$reviewRate = [decimal]0.0493 + [decimal]0.0441
[decimal]$reviewShares = [decimal]5.315 + [decimal]0.066 + [decimal]0.063 - [decimal]0.005
[decimal]$reviewDebt = [decimal]3.817 + [decimal]46.317
[decimal]$reportedLiquidity = [decimal]21.846 + [decimal]32.159
[decimal]$capitalAtFiling = $reviewDebt + [decimal]131.556 + [decimal]13.700 - $reportedLiquidity - [decimal]8.798 - [decimal]0.552 - [decimal]0.478 + [decimal]0.215 + $minCash
[decimal]$reviewL = $reviewDebt / $capitalAtFiling
[decimal]$quarterInterestInCapex = 0.264
[decimal]$q4GuidedExpense = 4.90
[decimal]$q4GuidedGrossCapex = [decimal]20 - [decimal]10.216 - [decimal]1.618
[decimal]$sxProceeds = 0.500
[decimal]$sxShort = 0.169
[decimal]$sxLong = 0.046
[decimal[]]$taxReceipts = @(7.4,2.5,0)
[decimal]$existingMoatReturn = 0.11
[decimal]$tol = 0.00000000001

function Assert-Amount {
    param([decimal]$Actual, [decimal]$Expected, [string]$Item)
    if ([math]::Abs($Actual-$Expected) -gt $tol) { throw "$Item mismatch. Calculated $Actual and expected $Expected." }
}

function Get-ReviewDiscount {
    param([decimal]$Rate, [int]$Periods)
    [decimal]$factor=1
    for ($index=0; $index -lt $Periods; $index++) { $factor *= 1+$Rate }
    $factor
}

Assert-Amount ([decimal]121/(Get-ReviewDiscount 0.10 2)) 100 'Known decimal discount test'

function Sum-ReviewDecimal {
    param([decimal[]]$Items)
    [decimal]$sum=0
    foreach ($item in $Items) { $sum += $item }
    $sum
}

function Measure-ReviewPath {
    param([string]$Id, [int]$Through, [decimal]$Rate, [ValidateSet('Base','NoNew','Freeze')][string]$Mode='Base', [switch]$LegacyAllocation)

    $plan=$case[$Id]
    [decimal]$g=$plan.G
    [decimal]$marginalReturn=$plan.Return
    if ($Id -eq 'D') { $marginalReturn=$Rate }
    elseif ($Through -ge 5) { $marginalReturn=$existingMoatReturn }
    [decimal]$p10Return=$marginalReturn
    if ($Id -eq 'D') { $p10Return=$reviewRate }

    [decimal]$stillFY26=($fy26Close-$valuationDate).Days/[decimal]($fy26Close-$balanceDate).Days
    [decimal]$elapsed=1-$stillFY26
    [decimal]$elapsedFY27Q4=($valuationDate.AddYears(1)-$fy27ThirdClose).Days/[decimal]($fy27Close-$fy27ThirdClose).Days
    [decimal]$q4Sales=Sum-ReviewDecimal $q426.Rev
    [decimal]$q4Expense=Sum-ReviewDecimal @($q426.RD,$q426.SG,$q426.Special)
    if ($Through -ge 1) { $q4Expense=$q4GuidedExpense }
    [decimal]$capexAdjustment=0
    if ($Through -ge 2) { $capexAdjustment=$quarterInterestInCapex }
    [decimal]$q4Capex=$q4GuidedGrossCapex-$capexAdjustment
    [decimal]$q4Ebit=$q4Sales*[decimal]$q426.GM-$q4Expense
    [decimal]$q4Common=$q4Ebit-$reviewDebt*[decimal]$q426.InterestRate/4-[decimal]$q426.Tax-[decimal]$q426.Nci
    [decimal]$q4WC=[decimal]$q426.TradeChange+[decimal]$q426.SupplyChange
    [decimal]$q4Other=[decimal]$q426.License+[decimal]$q426.Lease
    [decimal]$q4NetInvest=$q4Capex-[decimal]$q426.DA+$q4WC+$q4Other
    [decimal]$stubCash=($q4Common-$q4NetInvest)*$elapsed

    [decimal]$settlementPV=($sxProceeds-$sxShort-$sxLong)/(Get-ReviewDiscount $Rate 2)
    if ($Through -ge 3) { $settlementPV=($sxProceeds-$sxLong)/(Get-ReviewDiscount $Rate 2)-$sxShort/(Get-ReviewDiscount $Rate 1) }
    [decimal]$excess=$reportedLiquidity+$stubCash-$minCash-$unavailableCash+[decimal]$opening.EquityInvest*$stakeRealization+$settlementPV
    [decimal]$reportedWC=[decimal]$opening.AR+[decimal]$opening.Inventory-[decimal]$opening.AP-[decimal]$opening.PayComp+[decimal]$opening.SupplyPrepay-[decimal]$opening.CustomerDeposit
    [decimal]$wc=$reportedWC+$q4WC*$elapsed
    [decimal]$receivable=$opening.Receivable
    [decimal]$legalReserve=$opening.ClaimReserve
    [decimal]$ppe=[decimal]$opening.Plant+($q4Capex-[decimal]$q426.DA+[decimal]0.225)*$elapsed
    [decimal]$otherNet=$capitalAtFiling-$minCash-[decimal]$opening.Plant-$reportedWC-$receivable+$legalReserve+($q4Other-[decimal]0.225)*$elapsed
    [decimal]$minority=$opening.NCI
    [decimal]$debt=$reviewDebt
    [decimal]$commonEquity=$capitalAtFiling+$q4NetInvest*$elapsed-$debt-$minority
    Assert-Amount ($minCash+$ppe+$wc+$receivable-$legalReserve+$otherNet) ($debt+$minority+$commonEquity) "$Id opening balance"

    [decimal[]]$segment=@(0,0,0,0)
    [decimal]$discountFactor=1
    [decimal]$pvYears=0
    $freeze=@{}
    $rows=foreach ($year in 1..10) {
        $f=$year-1
        [decimal]$ebit=0
        [decimal]$capex=0
        [decimal]$da=0
        if ($year -eq 1) {
            $quarters=@($q127,$q227,$plan.Q3,$plan.Q4)
            [decimal[]]$quarterWeights=@(1,1,1,$elapsedFY27Q4)
            for ($s=0; $s -lt $segment.Count; $s++) { $segment[$s]=[decimal]$q426.Rev[$s]*$stillFY26 }
            $ebit=$q4Ebit*$stillFY26
            $capex=$q4Capex*$stillFY26
            $da=[decimal]$q426.DA*$stillFY26
            for ($i=0; $i -lt $quarters.Count; $i++) {
                [decimal[]]$q=$quarters[$i]
                [decimal]$slice=$quarterWeights[$i]
                for ($s=0; $s -lt $segment.Count; $s++) { $segment[$s]+=$q[$s]*$slice }
                $ebit+=($q[4]*(Sum-ReviewDecimal $q[0..3])-$q[5]-$q[6]-$q[7])*$slice
                $capex+=($q[9]-$capexAdjustment)*$slice
                $da+=$q[8]*$slice
            }
            [decimal]$sales=Sum-ReviewDecimal $segment
        } else {
            $p=$year-2
            [decimal[]]$segmentGrowth=@($plan.Client[$p],$plan.Server[$p],$plan.Foundry[$p],$plan.Other[$p])
            for ($s=0; $s -lt $segment.Count; $s++) { $segment[$s]*=1+$segmentGrowth[$s] }
            $sales=Sum-ReviewDecimal $segment
            $ebit=$sales*([decimal]$plan.GM[$p]-[decimal]$plan.RD[$p]-[decimal]$plan.SG[$p])-[decimal]$plan.Special[$p]
            $da=$sales*[decimal]$plan.DA[$p]
            $capex=$sales*[decimal]$plan.Cap[$p]
        }
        [decimal]$newWC=$sales*[decimal]$plan.WC[$f]+[decimal]$plan.Supply[$f]
        if ($year -eq 6) { $freeze=@{ OM=$ebit/$sales; DA=$da/$sales; Capex=$capex/$sales; WC=$newWC/$sales } }
        if ($year -ge 7 -and $Mode -eq 'Freeze') {
            $ebit=$sales*$freeze.OM; $da=$sales*$freeze.DA; $capex=$sales*$freeze.Capex; $newWC=$sales*$freeze.WC
        }
        [decimal]$license=$licensesByYear[$f]
        [decimal]$lease=$leasePayments[$f]
        [decimal]$rateTax=$plan.TaxRate[$f]
        if ($year -eq 10) {
            $license=$sales*[decimal]$unleveredLicenseRatioP10[$Id]
            if ($Mode -ne 'Freeze') { $capex=$da+$g/$p10Return*$ebit*(1-$rateTax)-$newWC*$g/(1+$g)-$license-$lease }
        }
        [decimal]$licenseForAllocation=$license
        if ($LegacyAllocation -and $year -eq 10) { $licenseForAllocation=$licensesByYear[$f] }
        [decimal]$intangibleAmort=[math]::Min([decimal]0.70,$licenseForAllocation+[decimal]0.15)
        [decimal]$taxCollection=$grantReceipts[$f]
        if ($Through -ge 4) { $taxCollection=$taxReceipts[$f] }
        [decimal]$legalPayment=$claimPayments[$f]
        [decimal]$partnership=$plan.Partner[$f]
        [decimal]$disposalProceeds=$plan.Sale[$f]
        [decimal]$disposalBook=$plan.PlantRemoved[$f]
        [decimal]$acquisition=0
        if ($year -eq 1) { $acquisition=$classiqCash }
        [decimal]$otherInvestment=$license+$lease+$legalPayment+$acquisition-$taxCollection-$partnership-$disposalProceeds
        [decimal]$annualInvestment=$capex-$da+($newWC-$wc)+$otherInvestment
        [decimal]$netBorrow=[math]::Max(-$debt,$reviewL*$annualInvestment)
        if ($Mode -eq 'NoNew') { $netBorrow=[math]::Min([decimal]0,$netBorrow) }
        [decimal]$pretax=$ebit-$debt*[decimal]$plan.Rate[$f]
        [decimal]$tax=[math]::Max([decimal]$plan.TaxFloor[$f],$pretax*$rateTax-[decimal]$plan.Credit[$f])
        [decimal]$commonNI=$pretax-$tax-[decimal]$plan.Nci[$f]
        [decimal]$ownerFlow=$commonNI-$annualInvestment+$netBorrow
        $discountFactor*=1+$Rate
        $pvYears+=$ownerFlow/$discountFactor
        $ppe+=$capex-($da-$intangibleAmort)-$disposalBook
        $otherNet+=$license+$lease+$acquisition-$intangibleAmort
        $receivable-=$taxCollection
        $legalReserve-=$legalPayment
        $minority+=$partnership
        $debt+=$netBorrow
        $wc=$newWC
        $commonEquity+=$commonNI-$ownerFlow-($disposalBook-$disposalProceeds)
        [decimal]$capital=$minCash+$ppe+$otherNet+$wc+$receivable-$legalReserve
        Assert-Amount $capital ($debt+$minority+$commonEquity) "$Id P$year operating balance"
        [pscustomobject][ordered]@{ P=$year; Sales=$sales; EBIT=$ebit; Capex=$capex; DA=$da; WC=$wc; Owner=$ownerFlow; Debt=$debt; IntangibleAmort=$intangibleAmort; PPE=$ppe; OtherNet=$otherNet; OperatingCapital=$capital }
    }

    [decimal]$p11Ebit=$rows[-1].EBIT*(1+$g)
    [decimal]$p11Nopat=$p11Ebit*(1-[decimal]$plan.TaxRate[-1])
    [decimal]$p11Invest=$p11Nopat*$g/$marginalReturn
    if ($Mode -eq 'Base' -and $Rate -eq $reviewRate) {
        [decimal]$carryRatios=($rows[-1].Capex-$rows[-1].DA+$license+$lease)*(1+$g)+$wc*$g
        Assert-Amount $carryRatios $p11Invest "$Id P11 investment"
    }
    [decimal]$p11Borrow=$reviewL*$p11Invest
    if ($Mode -eq 'NoNew') { $p11Borrow=[math]::Min([decimal]0,$p11Borrow) }
    [decimal]$pretax11=$p11Ebit-$debt*[decimal]$plan.Rate[-1]
    [decimal]$p11Tax=[math]::Max([decimal]$plan.TaxFloor[-1]*(1+$g),$pretax11*[decimal]$plan.TaxRate[-1])
    [decimal]$p11Common=$pretax11-$p11Tax-[decimal]$plan.Nci[-1]*(1+$g)
    [decimal]$p11Owner=$p11Common-$p11Invest+$p11Borrow
    [decimal]$terminal=$p11Owner/($Rate-$g)
    [decimal]$pvTerminal=$terminal/$discountFactor
    [decimal]$raw=($pvYears+$pvTerminal+$excess)/$reviewShares
    [pscustomobject][ordered]@{ ID=$Id; R=$marginalReturn; Stub=$stubCash; Excess=$excess; P11Nopat=$p11Nopat; P11Investment=$p11Invest; P11Owner=$p11Owner; Terminal=$terminal; PVYears=$pvYears; PVTerminal=$pvTerminal; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Rows=$rows }
}

$sequential=@{}
$priorWeighted=[decimal]0
foreach ($stage in 0..5) {
    [decimal]$weightTotal=$distress.P
    [decimal]$resultWeighted=0
    $stageValues=@{}
    foreach ($id in $case.Keys) {
        $run=Measure-ReviewPath $id $stage $reviewRate
        $stageValues[$id]=$run
        $weightTotal += [decimal]$case[$id].P
        $resultWeighted += [decimal]$case[$id].P*$run.Value
    }
    Assert-Amount $weightTotal 1 'Probability sum'
    $sequential[$stage]=$stageValues
    if ($stage -gt 0) { [pscustomobject]@{ Finding="R$stage"; WeightedEffect=$resultWeighted-$priorWeighted } | Format-List }
    $priorWeighted=$resultWeighted
}

# Check all numerical before/after rows in the Refute Markdown against the independent sequence.
$logRows=Get-Content -Encoding utf8 "$PSScriptRoot/../04-refute.md" | Where-Object { $_ -match '^\| R[1-5] \| [A-D] \|' }
if ($logRows.Count -ne 18) { throw 'Refute change-log row count differs from the expected affected cases.' }
foreach ($line in $logRows) {
    $parts=$line.Trim('|').Split('|').Trim()
    $step=[int]$parts[0].Substring(1)
    $id=$parts[1]
    [decimal[]]$printed=($parts[3] -replace '\$','') -split '\s+\u2192\s+'
    Assert-Amount ([math]::Round($sequential[$step-1][$id].Value,2)) $printed[0] "$id R$step change-log before"
    Assert-Amount ([math]::Round($sequential[$step][$id].Value,2)) $printed[1] "$id R$step change-log after"
    foreach ($loggedWeight in ($parts[2] -split '\s+\u2192\s+')) { Assert-Amount ([decimal]$case[$id].P) ([decimal]$loggedWeight) "$id R$step change-log weight" }
}

[decimal]$distressNominal=([decimal]8+7+30+4)-(46+7+5+4)
[decimal]$distressRaw=$distressNominal/(Get-ReviewDiscount $reviewRate 4)/$reviewShares
[decimal]$distressFloor=[math]::Max([decimal]0,$distressRaw)
$expected=@{ A=36.6502361631866; B=25.1116357642418; C=24.6251940683022; D=5.96940562160926 }
$finalRows=foreach ($id in $case.Keys) {
    $path=$sequential[5][$id]
    $legacy=Measure-ReviewPath $id 5 $reviewRate -LegacyAllocation
    Assert-Amount $path.Value ([decimal]$expected[$id]) "$id Refute and Compare value"
    Assert-Amount $path.Value $legacy.Value "$id reclassification valuation effect"
    Assert-Amount $path.Rows[-1].OperatingCapital $legacy.Rows[-1].OperatingCapital "$id reclassification total capital"
    $under=Measure-ReviewPath $id 5 ($reviewRate-[decimal]0.01)
    $over=Measure-ReviewPath $id 5 ($reviewRate+[decimal]0.01)
    $noNew=Measure-ReviewPath $id 5 $reviewRate NoNew
    $frozen=Measure-ReviewPath $id 5 $reviewRate Freeze
    [pscustomobject][ordered]@{
        ID=$id; Name=$case[$id].Name; Probability=[decimal]$case[$id].P; Value=$path.Value
        P1Sales=$path.Rows[0].Sales; P1EBIT=$path.Rows[0].EBIT; P1Capex=$path.Rows[0].Capex; P1Owner=$path.Rows[0].Owner
        P11NOPAT=$path.P11Nopat; P11Investment=$path.P11Investment; P11Owner=$path.P11Owner; Terminal=$path.Terminal
        PVYears=$path.PVYears; PVTerminal=$path.PVTerminal; Minus100=$under.Value; Plus100=$over.Value; NoNew=$noNew.Value; Frozen=$frozen.Value
        PriorIntangibleAmort=$legacy.Rows[-1].IntangibleAmort; IntangibleAmort=$path.Rows[-1].IntangibleAmort
        PriorPPE=$legacy.Rows[-1].PPE; PPE=$path.Rows[-1].PPE; PriorOtherNet=$legacy.Rows[-1].OtherNet; OtherNet=$path.Rows[-1].OtherNet; OperatingCapital=$path.Rows[-1].OperatingCapital
    }
}
$finalRows | Format-List
[pscustomobject]@{ Rate=$reviewRate; L=$reviewL; Shares=$reviewShares; ElapsedCash=$sequential[5].A.Stub; ExcessAssets=$sequential[5].A.Excess; DistressUnfloored=$distressRaw; DistressFloored=$distressFloor; FullPrecisionWeighted=$priorWeighted } | Format-List

$outcomes=@(foreach ($row in $finalRows) { [pscustomobject]@{ name=$row.Name; probability=$row.Probability; fair_value=[math]::Round($row.Value,2) } })
$outcomes+= [pscustomobject]@{ name='Financial Restructuring'; probability=[decimal]$distress.P; fair_value=[math]::Round($distressFloor,2) }
$culture=[cultureinfo]::InvariantCulture
$jsonLines=foreach ($outcome in $outcomes) {
    $quotedName=ConvertTo-Json -InputObject $outcome.name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $quotedName,$outcome.probability.ToString('0.00',$culture),$outcome.fair_value.ToString('0.00',$culture)
}
$json="[`n"+($jsonLines -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $json
if (!$json.StartsWith('[') -or $parsed.Count -ne $outcomes.Count) { throw 'Outcome JSON requires one array entry per outcome.' }
[decimal]$printedWeighted=0
[decimal]$printedProbabilities=0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $record=$parsed[$i]
    if (($record.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or !$record.name) { throw 'Outcome JSON has invalid fields.' }
    if ($record.name -cne $outcomes[$i].name) { throw 'Outcome JSON name mismatch.' }
    Assert-Amount $record.probability $outcomes[$i].probability 'Outcome JSON probability'
    Assert-Amount $record.fair_value $outcomes[$i].fair_value 'Outcome JSON value'
    [decimal]$weight=$record.probability
    [decimal]$stepSize=0.05
    if ($weight -lt [decimal]0.10) { $stepSize=0.01 }
    if ($weight -le 0 -or $weight % $stepSize -ne 0) { throw "Invalid probability step for $($record.name)." }
    $printedProbabilities+=$weight
    $printedWeighted+=$weight*[decimal]$record.fair_value
}
Assert-Amount $printedProbabilities 1 'Printed probabilities sum'
Assert-Amount ([math]::Round($printedWeighted,2)) ([math]::Round($priorWeighted,2)) 'Rounded weighted fair value'
"Printed weighted value before rounding: $printedWeighted"
$json
