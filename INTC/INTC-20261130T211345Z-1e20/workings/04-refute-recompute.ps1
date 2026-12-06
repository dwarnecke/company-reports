param([switch]$ShowAnnual)

$ErrorActionPreference = 'Stop'

# Load the written forecast assumptions only. Never run or import the model calculation.
. "$PSScriptRoot/03-model-inputs.ps1"

# Financial statement data in USD billions. Columns follow FY25, 9M25 and 9M26.
# Intel FY25 10-K, pp. 60, 63 and Note 3. Intel Q3 FY26 10-Q, pp. 3, 6 and Notes 2, 5 and 8.
$filed = [ordered]@{
    Sales=@(52.853,39.179,46.218); GrossProfit=@(18.375,13.432,18.952)
    EBIT=@(-2.214,-2.794,1.182); ConsolidatedNI=@(.026,.359,-11.609)
    CommonNI=@(-.267,.324,-11.441); Depreciation=@(10.757,7.971,8.933)
    IntangibleAmortization=@(.949,.708,.659); InvestingPPE=@(14.646,11.158,10.216)
    FinancingPPE=@(3.026,2.493,1.618); ARFlow=@(-.449,.162,-.281)
    InventoryFlow=@(-.138,-.009,-1.450); APFlow=@(.297,-.281,.821)
    CompFlow=@(.788,.541,-.207); OtherWCFlow=@(-1.250,-1.423,-1.749)
    SBC=@(2.434,1.896,1.894); RD=@(13.774,10.555,10.233); SGA=@(4.624,3.450,3.243)
    Client=@(32.228,24.035,24.701); Server=@(16.919,12.182,18.632)
    Foundry=@(.307,.085,.878); ReportedFoundry=@(17.826,13.319,17.883)
    FoundryEBIT=@(-10.318,-7.809,-6.379); LeasePrincipal=@(.105,.103,.951)
}
$changes = @{
    Q4GAAPOperatingExpense=[decimal]4.9
    QuarterlyConstructionInterest=[decimal]0.264
    AlteraCurrentPayable=[decimal]0.169; AlteraLongPayable=[decimal]0.046
    ClassifiedTaxReceipts=[decimal[]]@(7.4,2.5,0)
    X86Return=[decimal]0.11
}
[decimal]$treasuryRechecked = .0493
[decimal]$erpRechecked = .0441
[decimal]$discount = $treasuryRechecked + $erpRechecked
[decimal]$independentDebt = [decimal]3.817 + [decimal]46.317
[decimal]$independentCapital = $independentDebt + [decimal]131.556 + [decimal]13.700 - [decimal]21.846 - [decimal]32.159 - [decimal]8.798 - [decimal]0.552 - [decimal]0.478 + [decimal]0.215 + [decimal]10
[decimal]$debtFraction = $independentDebt / $independentCapital
[decimal]$independentShares = [decimal]5.315 + [decimal]0.066 + [decimal]0.063 - [decimal]0.005
[decimal]$small = .00000000001

function Get-Factor {
    param([decimal]$Rate, [int]$Year)
    [decimal]$factor = 1
    for ($index=0; $index -lt $Year; $index++) { $factor *= 1 + $Rate }
    $factor
}

function Get-DecimalTotal {
    param([decimal[]]$Values)
    [decimal]$total = 0
    foreach ($value in $Values) { $total += $value }
    $total
}

if ([decimal]121 / (Get-Factor .10 2) -ne 100) { throw 'Known discount calculation failed.' }
$trailing = [ordered]@{}
foreach ($entry in $filed.GetEnumerator()) {
    [decimal[]]$v = $entry.Value
    $trailing[$entry.Key] = $v[0] - $v[1] + $v[2]
}
$trailing.Other = $trailing.Sales - $trailing.Client - $trailing.Server - $trailing.Foundry
$trailing.DA = $trailing.Depreciation + $trailing.IntangibleAmortization
$trailing.Capex = $trailing.InvestingPPE + $trailing.FinancingPPE
$trailing.CoreWC = -($trailing.ARFlow + $trailing.InventoryFlow + $trailing.APFlow + $trailing.CompFlow)
$trailing.BroadWC = $trailing.CoreWC - $trailing.OtherWCFlow
$trailing.GM = $trailing.GrossProfit / $trailing.Sales
$trailing | Format-Table -AutoSize

function Measure-IndependentCase {
    param([string]$Id, [decimal]$Rate, [int]$ThroughFinding, [ValidateSet('Base','NoNew','FrozenFormula','FrozenLiteral')][string]$Mode = 'Base')

    $forecast = $case[$Id]
    [decimal]$g = $forecast.G
    [decimal]$return = $forecast.Return
    if ($Id -eq 'D') { $return = $Rate }
    elseif ($ThroughFinding -ge 5) { $return = $changes.X86Return }
    [decimal]$capitalReturn = $return
    if ($Id -eq 'D') { $capitalReturn = $discount }
    if ($capitalReturn -le 0 -or $Rate -le 0) { throw "Invalid rate for $Id in stage $ThroughFinding - discount $Rate, capital $capitalReturn, scenario keys $($case.Keys)." }

    $firstQ4Start = [datetime]'2026-09-26'
    $firstQ4End = [datetime]'2026-12-26'
    [decimal]$p1Early = ($firstQ4End-$valuationDate).Days / [decimal]($firstQ4End-$firstQ4Start).Days
    [decimal]$p1Late = ($valuationDate.AddYears(1)-[datetime]'2027-09-25').Days / [decimal]91
    [decimal]$q4Sales = Get-DecimalTotal $q426.Rev
    [decimal]$q4Expenses = [decimal]$q426.RD + [decimal]$q426.SG + [decimal]$q426.Special
    [decimal]$q4Capex = 20 - [decimal]$filed.InvestingPPE[2] - [decimal]$filed.FinancingPPE[2]
    [decimal]$quarterInterest = $independentDebt*[decimal]0.05/4
    [decimal]$q4SaleCost = $q4Sales*(1-[decimal]$q426.GM)
    if ($ThroughFinding -ge 1) { $q4Expenses = $changes.Q4GAAPOperatingExpense }
    if ($ThroughFinding -ge 2) { $q4Capex -= $changes.QuarterlyConstructionInterest }
    [decimal]$q4Income = $q4Sales - $q4SaleCost - $q4Expenses - $quarterInterest - [decimal]$q426.Tax - [decimal]$q426.Nci
    [decimal]$q4PrimaryWorking = [decimal]$q426.TradeChange + [decimal]$q426.SupplyChange
    [decimal]$q4Other = [decimal]$q426.Lease + [decimal]$q426.License
    [decimal]$investedInStub = ($q4Capex-[decimal]$q426.DA+$q4PrimaryWorking+$q4Other)*(1-$p1Early)
    [decimal]$stubOwner = $q4Income*(1-$p1Early) - $investedInStub
    [decimal]$nonOp = [decimal]54.005 + $stubOwner - $minCash - $unavailableCash + [decimal]8.798*$stakeRealization
    if ($ThroughFinding -ge 3) {
        $nonOp += ([decimal]0.500 - $changes.AlteraLongPayable)/(Get-Factor $Rate 2) - $changes.AlteraCurrentPayable/(Get-Factor $Rate 1)
    } else { $nonOp += [decimal]0.285/(Get-Factor $Rate 2) }

    [decimal]$debt = $independentDebt
    [decimal]$wc = [decimal]4.093 + [decimal]13.068 - [decimal]8.831 - [decimal]3.905 + [decimal]1.2 - [decimal]1.7 + $q4PrimaryWorking*(1-$p1Early)
    [decimal]$property = [decimal]105.314 + ($q4Capex-[decimal]$q426.DA+[decimal]0.225)*(1-$p1Early)
    [decimal]$taxAsset = 9.9
    [decimal]$legalReserve = 1.312
    [decimal]$otherAssets = $independentCapital - $minCash - [decimal]105.314 - ($wc-$q4PrimaryWorking*(1-$p1Early)) - $taxAsset + $legalReserve + ($q4Other-[decimal]0.225)*(1-$p1Early)
    [decimal]$minority = 16.642
    [decimal]$commonBook = $independentCapital + $investedInStub - $debt - $minority
    [decimal]$pvFlows = 0
    [decimal[]]$segmentSales = @(0,0,0,0)
    [decimal]$lastSales = 0
    [decimal]$lastEBIT = 0
    $preFade = @{}
    $rows = foreach ($t in 1..10) {
        $yearIndex = $t-1
        if ($t -eq 1) {
            for ($j=0; $j -lt 4; $j++) { $segmentSales[$j] = [decimal]$q426.Rev[$j]*$p1Early }
            [decimal]$costOfSales = $q4SaleCost*$p1Early
            [decimal]$opex = $q4Expenses*$p1Early
            [decimal]$da = [decimal]$q426.DA*$p1Early
            [decimal]$capex = $q4Capex*$p1Early
            $quarters = @($q127,$q227,$forecast.Q3,$forecast.Q4)
            [decimal[]]$calendarWeights = @(1,1,1,$p1Late)
            for ($i=0; $i -lt 4; $i++) {
                [decimal[]]$q = $quarters[$i]
                [decimal]$days = $calendarWeights[$i]
                [decimal]$seasonSales = 0
                for ($j=0; $j -lt 4; $j++) {
                    $seasonSales += $q[$j]
                    $segmentSales[$j] += $days*$q[$j]
                }
                $costOfSales += $days*$seasonSales*(1-$q[4])
                $opex += $days*($q[5]+$q[6]+$q[7])
                $da += $days*$q[8]
                [decimal]$grossCapexQ = $q[9]
                if ($ThroughFinding -ge 2) { $grossCapexQ -= $changes.QuarterlyConstructionInterest }
                $capex += $days*$grossCapexQ
            }
            [decimal]$sales = Get-DecimalTotal $segmentSales
            [decimal]$ebit = $sales - $costOfSales - $opex
            [decimal]$grossMargin = 1-$costOfSales/$sales
        } else {
            $p = $t-2
            [decimal[]]$growth = @($forecast.Client[$p],$forecast.Server[$p],$forecast.Foundry[$p],$forecast.Other[$p])
            for ($j=0; $j -lt 4; $j++) { $segmentSales[$j] += $segmentSales[$j]*$growth[$j] }
            $sales = Get-DecimalTotal $segmentSales
            $grossMargin = [decimal]$forecast.GM[$p]
            $opex = $sales*([decimal]$forecast.RD[$p]+[decimal]$forecast.SG[$p])+[decimal]$forecast.Special[$p]
            $ebit = $sales*$grossMargin-$opex
            $da = $sales*[decimal]$forecast.DA[$p]
            $capex = $sales*[decimal]$forecast.Cap[$p]
        }
        [decimal]$targetWC = $sales*[decimal]$forecast.WC[$yearIndex] + [decimal]$forecast.Supply[$yearIndex]
        if ($t -eq 6) { $preFade = @{Operating=$ebit/$sales; DA=$da/$sales; Capex=$capex/$sales; WC=$targetWC/$sales} }
        if ($Mode.StartsWith('Frozen') -and $t -ge 7) {
            $ebit=$sales*$preFade.Operating; $da=$sales*$preFade.DA; $capex=$sales*$preFade.Capex; $targetWC=$sales*$preFade.WC
        }
        [decimal]$wcInvestment = $targetWC-$wc
        [decimal]$license = $licensesByYear[$yearIndex]
        [decimal]$lease = $leasePayments[$yearIndex]
        [decimal]$statTaxRate = $forecast.TaxRate[$yearIndex]
        if ($t -eq 10) {
            $license = $sales*[decimal]$unleveredLicenseRatioP10[$Id]
            if (!$Mode.StartsWith('Frozen')) {
                [decimal]$terminalTarget = ($ebit*(1-$statTaxRate))*$g/$capitalReturn
                $capex = $da+$terminalTarget-($targetWC-$targetWC/(1+$g))-$license-$lease
            }
        }
        [decimal]$amort = [math]::Min([decimal]0.7,$license+[decimal]0.15)
        [decimal]$grant = $grantReceipts[$yearIndex]
        if ($ThroughFinding -ge 4) { $grant = $changes.ClassifiedTaxReceipts[$yearIndex] }
        [decimal]$legal = $claimPayments[$yearIndex]
        [decimal]$partner = $forecast.Partner[$yearIndex]
        [decimal]$disposalCash = $forecast.Sale[$yearIndex]
        [decimal]$disposalBook = $forecast.PlantRemoved[$yearIndex]
        [decimal]$acquisition = 0
        if ($t -eq 1) { $acquisition = $classiqCash }
        [decimal]$otherReinvestment = $lease+$license+$acquisition+$legal-$grant-$partner-$disposalCash
        [decimal]$netInvestment = $capex+$wcInvestment+$otherReinvestment-$da
        [decimal]$interest = $debt*[decimal]$forecast.Rate[$yearIndex]
        [decimal]$pretax = $ebit-$interest
        [decimal]$tax = [math]::Max([decimal]$forecast.TaxFloor[$yearIndex],$pretax*$statTaxRate-[decimal]$forecast.Credit[$yearIndex])
        [decimal]$commonIncome = $pretax-$tax-[decimal]$forecast.Nci[$yearIndex]
        [decimal]$newDebt = [math]::Max(-$debt,$debtFraction*$netInvestment)
        if ($Mode -eq 'NoNew') { $newDebt = [math]::Min([decimal]0,$newDebt) }
        [decimal]$ownerFlow = $commonIncome+$da-$capex-$wcInvestment-$otherReinvestment+$newDebt
        [decimal]$annualPV = $ownerFlow/(Get-Factor $Rate $t)
        $pvFlows += $annualPV
        $debt += $newDebt
        $property += $capex-$da+$amort-$disposalBook
        $otherAssets += $license+$lease+$acquisition-$amort
        $taxAsset -= $grant
        $legalReserve -= $legal
        $wc = $targetWC
        $minority += $partner
        $commonBook += $commonIncome-$ownerFlow-($disposalBook-$disposalCash)
        [decimal]$operatingAssets = $minCash+$property+$wc+$otherAssets+$taxAsset-$legalReserve
        [decimal]$funding = $debt+$minority+$commonBook
        if ([math]::Abs($operatingAssets-$funding) -gt $small) { throw "Operating balance sheet failed for $Id P$t." }
        [decimal]$incrementalMargin = 0
        if ($t -gt 1) { $incrementalMargin = ($ebit-$lastEBIT)/($sales-$lastSales) }
        $lastSales = $sales; $lastEBIT = $ebit
        [pscustomobject][ordered]@{ ID=$Id; P=$t; Sales=$sales; GM=$grossMargin; EBIT=$ebit; IncrementalMargin=$incrementalMargin; Interest=$interest; Tax=$tax; NI=$commonIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; Other=$otherReinvestment; Investment=$netInvestment; Borrow=$newDebt; Owner=$ownerFlow; PV=$annualPV; PPE=$property; WC=$wc; OtherAssets=$otherAssets; TaxAsset=$taxAsset; Claims=$legalReserve; Capital=$operatingAssets; Debt=$debt; Minority=$minority; CommonBook=$commonBook; Funding=$funding }
    }

    [decimal]$terminalEBIT = $rows[-1].EBIT*(1+$g)
    [decimal]$nopat = $terminalEBIT*(1-[decimal]$forecast.TaxRate[-1])
    [decimal]$invest11 = $nopat*$g/$return
    [decimal]$ratioInvest = ($rows[-1].Capex-$rows[-1].DA+$license+$lease)*(1+$g) + $wc*$g
    if ($Mode -eq 'FrozenLiteral') { $invest11 = $ratioInvest }
    if ($Mode -eq 'Base' -and $Rate -eq $discount -and [math]::Abs($ratioInvest-$invest11) -gt $small) { throw "Terminal identity failed for $Id." }
    [decimal]$interest11 = $debt*[decimal]$forecast.Rate[-1]
    [decimal]$tax11 = [math]::Max([decimal]$forecast.TaxFloor[-1]*(1+$g),($terminalEBIT-$interest11)*[decimal]$forecast.TaxRate[-1])
    [decimal]$common11 = $terminalEBIT-$interest11-$tax11-[decimal]$forecast.Nci[-1]*(1+$g)
    [decimal]$newDebt11 = $debtFraction*$invest11
    if ($Mode -eq 'NoNew') { $newDebt11 = [math]::Min([decimal]0,$newDebt11) }
    [decimal]$owner11 = $common11-$invest11+$newDebt11
    [decimal]$terminal = $owner11/($Rate-$g)
    [decimal]$pvTerminal = $terminal/(Get-Factor $Rate 10)
    [decimal]$raw = ($pvFlows+$pvTerminal+$nonOp)/$independentShares
    [pscustomobject][ordered]@{ID=$Id; Weight=[decimal]$forecast.P; Stage=$ThroughFinding; R=$return; P1Sales=$rows[0].Sales; P1EBIT=$rows[0].EBIT; P1Capex=$rows[0].Capex; P1Owner=$rows[0].Owner; P10Capex=$rows[-1].Capex; P11NOPAT=$nopat; P11Investment=$invest11; RatioInvestment=$ratioInvest; P11Income=$common11; P11Borrow=$newDebt11; P11Owner=$owner11; TV=$terminal; PVFlows=$pvFlows; PVTerminal=$pvTerminal; Excess=$nonOp; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Rows=$rows; Q4Operating=$q4Expenses; Q4Capex=$q4Capex; Q4Income=$q4Income; ElapsedCash=$stubOwner}
}

$bridge = foreach ($stage in 0..5) {
    $runs = foreach ($id in 'A','B','C','D') { Measure-IndependentCase $id $discount $stage }
    [decimal]$weighted = 0
    [decimal]$weights = $distress.P
    foreach ($run in $runs) { $weighted += $run.Value*$run.Weight; $weights += $run.Weight }
    if ($weights -ne 1) { throw 'Probability check failed.' }
    if ($stage -eq 5) { $corrected = $runs }
    [pscustomobject][ordered]@{Stage=$stage; A=$runs[0].Value; B=$runs[1].Value; C=$runs[2].Value; D=$runs[3].Value; E=0; Weighted=$weighted}
}
$bridge | Format-List
$findingDeltas = foreach ($index in 1..5) {
    $before = $bridge[$index-1]
    $after = $bridge[$index]
    [pscustomobject][ordered]@{
        Finding="R$index"; WeightedDelta=$after.Weighted-$before.Weighted
        ADelta=$after.A-$before.A; BDelta=$after.B-$before.B
        CDelta=$after.C-$before.C; DDelta=$after.D-$before.D
    }
}
$findingDeltas | Format-List
$corrected | Select-Object * -ExcludeProperty Rows | Format-List
if ($ShowAnnual) { $corrected.Rows | ConvertTo-Csv -NoTypeInformation }

foreach ($id in 'A','B','C','D') {
    $before = Measure-IndependentCase $id $discount 0
    $beforeFrozen = Measure-IndependentCase $id $discount 0 FrozenLiteral
    $beforeFormula = Measure-IndependentCase $id $discount 0 FrozenFormula
    $minus = Measure-IndependentCase $id ($discount-[decimal]0.01) 5
    $plus = Measure-IndependentCase $id ($discount+[decimal]0.01) 5
    $noNew = Measure-IndependentCase $id $discount 5 NoNew
    $frozen = Measure-IndependentCase $id $discount 5 FrozenFormula
    $literal = Measure-IndependentCase $id $discount 5 FrozenLiteral
    [pscustomobject][ordered]@{
        ID=$id; RecomputedBase=$before.Value; RecomputedMinus=(Measure-IndependentCase $id ($discount-[decimal]0.01) 0).Value
        RecomputedPlus=(Measure-IndependentCase $id ($discount+[decimal]0.01) 0).Value
        RecomputedNoNew=(Measure-IndependentCase $id $discount 0 NoNew).Value
        RecomputedLiteral=$beforeFrozen.Value; RecomputedFormula=$beforeFormula.Value
        P6Margin=$before.Rows[5].EBIT/$before.Rows[5].Sales; P6Capex=$before.Rows[5].Capex/$before.Rows[5].Sales
        P6DA=$before.Rows[5].DA/$before.Rows[5].Sales; P6WC=$before.Rows[5].WC/$before.Rows[5].Sales
        P1toP6IncrementalMargin=($before.Rows[5].EBIT-$before.Rows[0].EBIT)/($before.Rows[5].Sales-$before.Rows[0].Sales)
        P6toP10IncrementalMargin=($before.Rows[9].EBIT-$before.Rows[5].EBIT)/($before.Rows[9].Sales-$before.Rows[5].Sales)
        CorrectedMinus=$minus.Value; CorrectedPlus=$plus.Value; CorrectedNoNew=$noNew.Value
        CorrectedFrozen=$frozen.Value; CorrectedLiteral=$literal.Value; LiteralInvestment=$literal.P11Investment
    } | Format-List
}

[decimal]$distressAssets = [decimal]8+7+30+4
[decimal]$distressClaims = [decimal]46+7+5+4
[decimal]$distressPerShare = ($distressAssets-$distressClaims)/(Get-Factor $discount 4)/$independentShares
[pscustomobject][ordered]@{ DistressAssets=$distressAssets; DistressClaims=$distressClaims; DistressRaw=$distressPerShare; DistressFinal=[math]::Max([decimal]0,$distressPerShare); Rate=$discount; Shares=$independentShares; L=$debtFraction } | Format-List
