param([switch]$ShowAnnual)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Read forecast judgments only. 03-model-dcf.ps1 and its output are not used.
$forecast = & {
    . (Join-Path $PSScriptRoot '03-model-inputs.ps1')
    $scenarios
}
# Independent transcription from the 2025 10-K and September 2026 10-Q.
# Geographic rows are Brazil, Mexico, Argentina and Other. Columns are
# total commerce, financial services before devices, devices, and credit.
$annual = @((9184d,2829d,30d,3158d),(4185d,897d,23d,1370d),(2034d,2609d,4d,1315d),(891d,343d,6d,15d))
$oldNine = @((6412d,1997d,22d,2133d),(2819d,599d,16d,945d),(1489d,1938d,3d,920d),(596d,232d,4d,9d))
$newNine = @((9815d,2664d,24d,3802d),(4098d,1041d,18d,1585d),(1908d,2156d,3d,1288d),(950d,371d,6d,35d))
$quarterThree = @((3659d,953d,8d,1381d),(1453d,384d,6d,586d),(678d,701d,1d,438d),(351d,134d,2d,15d))
$baselineFacts = [ordered]@{
    Revenue = 28893d,29764d,20134d; EBIT = 3201d,1970d,2312d; NI = 1997d,1331d,1438d
    DandA = 818d,844d,580d; Capex = 1327d,1215d,900d; GAAPCapex = 1343d,1215d,916d
    Provision = 3091d,3862d,2108d; Pretax=2842d,1786d,2058d; BookTax=845d,455d,620d
    Receivables=-1508d,-2173d,-1103d; Inventories=-235d,-444d,-187d; OtherAssets=-491d,-434d,-234d
    TradeAndAccruals=1487d,1612d,718d; OtherLiabilities=145d,-33d,256d
    WalletPayables=5341d,3816d,2607d; SettlementPayables=1592d,1648d,766d; OperatingLeases=-408d,-403d,-276d
    LoanInvestment=6659d,6212d,4586d; CashFlow=12116d,8687d,6907d
    OtherAdjustments=-15d,38d,70d; RestrictedAssets=4986d,3574d,2528d; FintechFunding=2352d,2719d,1755d
    SharePay=1d,1d,1d; CashRetention=303d,235d,252d
}
$treasuryYield=.0493d
$monthlyERP=.0441d
$discount=$treasuryYield+$monthlyERP
$issued=50696802d
$directorIncrement=112d
$shares=($issued+$directorIncrement)/1000000d
$weights=[ordered]@{ A=.55d;B=.15d;C=.15d;D=.10d;E=.05d }
$modeledDisplay=[ordered]@{ A=2533.63d;B=2188.93d;C=140.21d;D=3149.38d;E=0d }
$oldSensitivity = @{
    A=(3105.28d,2126.47d,2158.10d,2048.84d)
    B=(2650.75d,1855.19d,1935.22d,1520.23d)
    C=(160.24d,125.17d,42.15d,62.93d)
    D=(3945.43d,2599.59d,2629.98d,2546.33d)
}
$claims=49054d
$recoveryCosts=750d
$recoveryTiming=2
$assetRecovery=@((18721d,1d),(4669d,.95d),(9200d,.85d),(13040d,.70d),(439d,.80d),(1028d,.60d),(2998d,.50d),(1642d,.35d),(5517d,0d))
$bookEquity=8200d
$reportedCashEligible=4010d
$reportedTotalCash=4162d
$trappedInCash=226d
$restrictedCash=14559d
$reportedInvestments=3213d+1456d
$investmentsEligible=2740d+1376d
$cardReceivables=9055d+145d
$settleLiabs=17400d+5464d+165d
$loanNet=12451d+589d
$assetLiabs=4164d+3119d
$corporateDebt=6909d+6281d-$assetLiabs
$fixedNet=2998d+11d
$goodwill=172d
$leaseAsset=2932d
$leaseLiability=599d+2365d
$deferredAsset=2402d
$deferredLiab=385d
$otherLongAsset=438d
$otherLongLiab=436d
$ordinaryAssets=439d+1028d+1204d
$ordinaryLiabs=6231d+1034d+1221d+564d
$minCashFloor=2500d
$minCashAtBaseline=4000d
$sepCashSurplus=$reportedCashEligible+$investmentsEligible-$trappedInCash-$minCashAtBaseline
$sepInvested=$bookEquity-$sepCashSurplus+$corporateDebt
$leverage=$corporateDebt/$sepInvested
$settlementAssets0=$reportedTotalCash-$reportedCashEligible+$trappedInCash+$restrictedCash+$reportedInvestments-$investmentsEligible+$cardReceivables
$sepSettleNet=$settlementAssets0-$settleLiabs
$sepOtherBalance=$loanNet-$assetLiabs
$sepOrdinary=$ordinaryAssets-$ordinaryLiabs
$pairedNet=$goodwill+$leaseAsset-$leaseLiability+$deferredAsset-$deferredLiab+$otherLongAsset-$otherLongLiab
# Published judgment assumptions for the common Q4 stub checked independently.
$q4change = (46d,37d,66d,35d,47d,54d,29d,20d,36d,55d,53d,120d)
$q4Costs = (.414d,.118d,.067d,.035d,.56d,.0024d)
$calendarShare=2d/3d
$taxBenefitYear=54d
$fxAnchors=.0035d,.003d,.0027d,.0025d
$tilts=0d,.012d,-.018d,.035d
$tiltScales=1d,.65d,.35d
$rejectTolerance=.000001d
$loansPast90=457d,453d,403d,395d,419d,351d,331d,331d,317d
$grossLoans=17884d
$early2023TaxCatchup=351d
$current2023Tax=70d
$filed2023EBIT=2207d

function Sum-Decimal([decimal[]]$List) {
    $sum=0d
    foreach($value in $List){$sum+=$value}
    $sum
}
function Confirm-Amount([decimal]$Actual,[decimal]$Expected,[string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt $rejectTolerance) { throw "$Label - actual $Actual expected $Expected" }
}
function Rate-At([object[]]$Series,[int]$Number,[int]$Column) {
    $lowerIndex=[int][math]::Floor(($Number-1d)/3d)
    if($lowerIndex -eq 3){return [decimal](@($Series[3])[$Column])}
    $lower=[decimal](@($Series[$lowerIndex])[$Column])
    $higher=[decimal](@($Series[$lowerIndex+1])[$Column])
    $offset=[decimal](($Number-1)%3)/3d
    return $lower*(1d-$offset)+$higher*$offset
}
function Read-Aggregates([decimal[]]$Revenue) {
    [pscustomobject]@{
        Sales=(Sum-Decimal $Revenue)
        Commerce=(Sum-Decimal $Revenue[0,3,6,9])
        Payments=(Sum-Decimal $Revenue[1,4,7,10])
        Credit=(Sum-Decimal $Revenue[2,5,8,11])
    }
}
function Test-PublishedAnnual([object[]]$Annual, [string[]]$PublishedRows, [string]$Label) {
    if ($PublishedRows.Count -ne 10) { throw "$Label annual row count: $($PublishedRows.Count)" }
    $differences = 0
    for ($i = 0; $i -lt $Annual.Count; $i++) {
        $actual = $Annual[$i]
        $costs = $actual.Costs
        $expected = @($actual.Period, $actual.Revenue) + $actual.Geographies + @(
            ($actual.Growth*100d), $actual.Gross, $costs[0], $costs[1], $costs[2], $costs[3],
            $actual.EBIT, ($actual.Margin*100d), $actual.Interest, $actual.FX, $actual.Tax, $actual.Income,
            $actual.DandA, $actual.Capex, $actual.WC, $actual.Other, $actual.NewFinance, $actual.Owner,
            $actual.GrossAssets, $actual.OperatingLiabs, $actual.Debt, $actual.Equity
        )
        $line = $PublishedRows[$i].Replace([char]0x2212, [char]45).Replace(',', '')
        $numbers = [regex]::Matches($line, '-?\d+(?:\.\d+)?')
        if ($numbers.Count -ne $expected.Count) { throw "$Label annual row $($i+1) column count: $($numbers.Count), expected $($expected.Count)" }
        for ($j = 0; $j -lt $numbers.Count; $j++) {
            $digits = if ($j -in 6,13) { 2 } else { 0 }
            $published = [decimal]::Parse($numbers[$j].Value, [Globalization.CultureInfo]::InvariantCulture)
            $recomputed = [decimal]::Round($expected[$j], $digits)
            if ($published -ne $recomputed) {
                Write-Host "$Label row $($i+1), column $($j+1): published $published; recomputed $recomputed"
                $differences++
            }
        }
    }
    $differences
}
function Collapse-Source([object[]]$Rows) {
    $cols=foreach($row in $Rows){
        [decimal]$row[0]
        [decimal]$row[1]+[decimal]$row[2]
        [decimal]$row[3]
    }
    return ,([decimal[]]$cols)
}
$historicalAnnual=Collapse-Source $annual
$historicalNine=Collapse-Source $oldNine
$currentNine=Collapse-Source $newNine
$currentThird=Collapse-Source $quarterThree
$baseRun=[decimal[]]@(foreach($index in 0..11){$historicalAnnual[$index]-$historicalNine[$index]+$currentNine[$index]})
$oldFourth=[decimal[]]@(foreach($index in 0..11){$historicalAnnual[$index]-$historicalNine[$index]})
$newFourth=[decimal[]]@(foreach($index in 0..11){$oldFourth[$index]*(100d+$q4change[$index])/100d})
$novRun=[decimal[]]@(foreach($index in 0..11){$baseRun[$index]+($newFourth[$index]-$oldFourth[$index])*$calendarShare})
$base=Read-Aggregates $baseRun
$nov=Read-Aggregates $novRun
$quarter=Read-Aggregates $newFourth
Confirm-Amount (Sum-Decimal $oldFourth) 8759d 'Q4 2025 reconstructed'
Confirm-Amount (Sum-Decimal $currentThird) 10750d 'Q3 2026 reported revenue'
Confirm-Amount $base.Sales 38523d 'Trailing revenue'
Confirm-Amount (Sum-Decimal ([decimal[]]@($weights.Values))) 1d 'Probability sum'
Confirm-Amount (121d/1.1d/1.1d) 100d 'Decimal discount test'
Confirm-Amount ($sepOrdinary+$sepSettleNet+$sepOtherBalance+$pairedNet+$fixedNet+$minCashAtBaseline) $sepInvested 'Opening adjusted invested capital'
Confirm-Amount ($minCashAtBaseline+$ordinaryAssets+$settlementAssets0+$loanNet+$leaseAsset+$fixedNet+$goodwill+$deferredAsset+$otherLongAsset+$sepCashSurplus) 57254d 'September gross reported assets'
Confirm-Amount ($ordinaryLiabs+$settleLiabs+$assetLiabs+$leaseLiability+$deferredLiab+$otherLongLiab+$corporateDebt) $claims 'September gross reported liabilities'

$priorWC=$sepOrdinary*$nov.Sales/$base.Sales
$priorSettle=$sepSettleNet*$nov.Payments/$base.Payments
$priorLoanNet=$loanNet*$nov.Credit/$base.Credit
$priorLoanLiab=$assetLiabs*$nov.Credit/$base.Credit
$priorCash=$minCashFloor+($minCashAtBaseline-$minCashFloor)*$nov.Sales/$base.Sales
$priorPPE=$fixedNet+(600d-335d)*$calendarShare
$novCapital=$priorWC+$priorSettle+$priorLoanNet-$priorLoanLiab+$priorCash+$priorPPE+$pairedNet
$pastInvestment=$novCapital-$sepInvested
$pastDebt=$leverage*$pastInvestment
$pastEBIT=$calendarShare*($quarter.Sales*($q4Costs[0]-$q4Costs[1]-$q4Costs[2]-$q4Costs[3]-$q4Costs[5])-$quarter.Credit*$q4Costs[4])
$pastPretax=$pastEBIT-$corporateDebt*.06d/6d-$calendarShare*$quarter.Sales*.004d
$pastTax=[math]::Max(0d,$pastPretax*.315d-$taxBenefitYear/6d)
$pastNI=$pastPretax-$pastTax
$pastOwner=$pastNI-$pastInvestment+$pastDebt
$equity0=$novCapital-$corporateDebt-$pastDebt
$excess=$sepCashSurplus+$pastOwner



function Value-Independent([object]$Case,[decimal]$RequiredRate,[decimal]$FinanceFraction,[bool]$Freeze,[decimal[]]$RevenuePath,[Nullable[decimal]]$RevenuePathBase) {
    $debt=$corporateDebt+$pastDebt
    $netPPE=$priorPPE
    $equity=$equity0
    $lastCapital=$novCapital
    $oldOrdinary=$priorWC
    $oldSettlement=$priorSettle
    $oldCash=$priorCash
    $oldLoanInvestment=$priorLoanNet-$priorLoanLiab
    $oldRevenue=$nov.Sales
    $sellingRevenue=$null
    $runningPV=0d
    $discountPower=1d
    $largestBalanceResidual=0d
    $largestCashResidual=0d
    $annuals=New-Object 'System.Collections.Generic.List[object]'
    $p4margin=0d
    foreach($p in 1..10) {
        $revenueComponents=[decimal[]]@(foreach($i in 0..11){
            $channel=$i%3
            $country=[int][math]::Floor($i/3d)
            $activity = @([decimal]$Case.OneGrowth[$i])
            foreach($step in 0..2){
                $activity+=($Case.LaterGrowth[$step][$channel]+$tilts[$country]*$tiltScales[$step])
            }
            $combined=(1d+(Rate-At $activity $p 0))*(1d+(Rate-At $Case.Unit $p $channel))
            if($p -eq 1){
                $december=$newFourth[$i]/3d
                $firstEleven=$currentNine[$i]+$newFourth[$i]*$calendarShare
                $december+$firstEleven*$combined
            }
            else{$sellingRevenue[$i]*$combined}
        })
        if ($null -ne $RevenuePath -and $RevenuePath.Count -gt 0) {
            $openingSales = if ($p -eq 1 -and $null -ne $RevenuePathBase) { $RevenuePathBase } else { $oldRevenue }
            $scale = $openingSales * (1d+$RevenuePath[$p-1]) / (Sum-Decimal $revenueComponents)
            $revenueComponents = [decimal[]]@($revenueComponents | ForEach-Object { $_*$scale })
        }
        $sellingRevenue=$revenueComponents
        $mixed=Read-Aggregates $sellingRevenue
        $growth=$mixed.Sales/$oldRevenue-1d
        $oldRevenue=$mixed.Sales
        $incomeRate=Rate-At $Case.Tax $p 0
        $fxCharge=Rate-At $fxAnchors $p 0
        $loanCoupon=Rate-At $Case.Coupon $p 0
        $grossRate=Rate-At $Case.Profit $p 0
        $salesRate=Rate-At $Case.Profit $p 1
        $devRate=Rate-At $Case.Profit $p 2
        $overhead=Rate-At $Case.Profit $p 3
        $badCredit=Rate-At $Case.Profit $p 4
        $otherLoss=Rate-At $Case.Profit $p 5
        $ebit=($grossRate-$salesRate-$devRate-$overhead-$otherLoss)*$mixed.Sales-$badCredit*$mixed.Credit
        if($p -eq 4){$p4margin=$ebit/$mixed.Sales}
        $capitalPeriod=$p
        if($Freeze -and $p -gt 4){$ebit=$mixed.Sales*$p4margin; $capitalPeriod=4}
        $cap=$mixed.Sales*(Rate-At $Case.Intensity $capitalPeriod 0)
        $da=$mixed.Sales*(Rate-At $Case.Intensity $capitalPeriod 1)
        $wc=$mixed.Sales*(Rate-At $Case.Intensity $capitalPeriod 2)
        $settle=$mixed.Payments*(Rate-At $Case.Intensity $capitalPeriod 3)
        $loans=$mixed.Credit*(Rate-At $Case.Intensity $p 4)
        $operatingFunding=$loans*(Rate-At $Case.Intensity $p 5)
        $bankCash=$loans*(Rate-At $Case.Intensity $p 6)
        $creditInvestment=$loans-$operatingFunding+$bankCash
        $opCash=$minCashFloor+($minCashAtBaseline-$minCashFloor)*$mixed.Sales/$base.Sales
        $netPPE+=$cap-$da
        $workingUse=$wc+$settle+$opCash-($oldOrdinary+$oldSettlement+$oldCash)
        $otherUse=$creditInvestment-$oldLoanInvestment
        $interest=$debt*$loanCoupon
        $pretax=$ebit-$interest-$mixed.Sales*$fxCharge
        $promotion=if($p -le 3){$taxBenefitYear}elseif($p -eq 4){$taxBenefitYear/12d}else{0d}
        $tax=[math]::Max(0d,$pretax*$incomeRate-$promotion)
        $net=$pretax-$tax

        # Calculate net capital from a gross operating balance sheet, independent of the income/cash flow.
        $operatingLeaseLiab=$leaseLiability*$mixed.Sales/$base.Sales
        $operatingLeaseAsset=$operatingLeaseLiab+$leaseAsset-$leaseLiability
        $actualCoreAssets=$ordinaryAssets*$mixed.Sales/$base.Sales
        $actualSettlementAssets=$settlementAssets0*$mixed.Payments/$base.Payments
        $operatingAssets=$opCash+$actualCoreAssets+$actualSettlementAssets+$loans+$bankCash+$netPPE+$goodwill+$deferredAsset+$otherLongAsset+$operatingLeaseAsset
        $opLiability=$actualCoreAssets-$wc+$actualSettlementAssets-$settle+$operatingFunding+$operatingLeaseLiab+$deferredLiab+$otherLongLiab
        $capital=$operatingAssets-$opLiability
        $investment=$capital-$lastCapital
        $newFinance=$FinanceFraction*$investment
        $distribution=$net-$investment+$newFinance
        $flowCheck=$distribution-($net+$da-$cap-$workingUse-$otherUse+$newFinance)
        $equity+=$net-$distribution
        $debt+=$newFinance
        $balanceCheck=$operatingAssets-$opLiability-$debt-$equity
        $largestCashResidual=[math]::Max($largestCashResidual,[math]::Abs($flowCheck))
        $largestBalanceResidual=[math]::Max($largestBalanceResidual,[math]::Abs($balanceCheck))
        Confirm-Amount $balanceCheck 0d "$($Case.Name) balance sheet period $p"
        Confirm-Amount $flowCheck 0d "$($Case.Name) cash flow period $p"
        $discountPower/=(1d+$RequiredRate)
        $runningPV+=$distribution*$discountPower
        $annuals.Add([pscustomobject]@{
            Period=$p; Revenue=$mixed.Sales; EBIT=$ebit; Margin=($ebit/$mixed.Sales); Growth=$growth
            Commerce=$mixed.Commerce; Payments=$mixed.Payments; Credit=$mixed.Credit
            Geographies=@((Sum-Decimal $sellingRevenue[0,1,2]),(Sum-Decimal $sellingRevenue[3,4,5]),(Sum-Decimal $sellingRevenue[6,7,8]),(Sum-Decimal $sellingRevenue[9,10,11]))
            Gross=$grossRate*$mixed.Sales
            Costs=@(($salesRate*$mixed.Sales),($devRate*$mixed.Sales),($overhead*$mixed.Sales),($otherLoss*$mixed.Sales+$badCredit*$mixed.Credit))
            FX=$mixed.Sales*$fxCharge; Tax=$tax
            Interest=$interest; Income=$net; DandA=$da; Capex=$cap; WC=$workingUse; Other=$otherUse
            NewFinance=$newFinance; Owner=$distribution; GrossAssets=$operatingAssets; OperatingLiabs=$opLiability
            Debt=$debt; Equity=$equity; BalanceResidual=$balanceCheck
            IncrementalMargin=(($ebit-$pastComparableEBIT)/($mixed.Sales-$pastComparableSales))
        })
        $pastComparableEBIT=$ebit
        $pastComparableSales=$mixed.Sales
        $lastCapital=$capital
        $oldOrdinary=$wc
        $oldSettlement=$settle
        $oldCash=$opCash
        $oldLoanInvestment=$creditInvestment
    }
    $pace=$Case.TerminalGrowth
    $R=if($null -eq $Case.MarginalReturn){$RequiredRate}else{$Case.MarginalReturn}
    $last=$annuals[9]
    if($null -eq $RevenuePath -and [math]::Abs($last.Growth-$pace) -gt .02d){throw 'Period 10 revenue growth check'}
    $steadyEBIT=$last.EBIT*(1d+$pace)
    $steadyNOPAT=$steadyEBIT*(1d-$incomeRate)
    $steadyInvestment=$steadyNOPAT*$pace/$R
    $investmentAtFinalRatios=($last.Capex-$last.DandA)*(1d+$pace)+$pace*($wc+$settle+$opCash-$minCashFloor+$creditInvestment)
    $steadyPretax=$steadyEBIT-$debt*$loanCoupon-$last.Revenue*(1d+$pace)*$fxCharge
    $steadyTax=[math]::Max(0d,$steadyPretax*$incomeRate)
    $steadyNet=$steadyPretax-$steadyTax
    $terminalFlow=$steadyNet-$steadyInvestment*(1d-$FinanceFraction)
    $terminalValue=$terminalFlow/($RequiredRate-$pace)
    $terminalPV=$terminalValue*$discountPower
    $raw=($runningPV+$terminalPV+$excess)/$shares
    [pscustomobject]@{
        Value=[math]::Max(0d,$raw); Unfloored=$raw; PvExplicit=$runningPV; PVTerminal=$terminalPV
        TerminalFlow=$terminalFlow; TerminalValue=$terminalValue; NOPAT=$steadyNOPAT
        TerminalInvest=$steadyInvestment; AtFinalRatios=$investmentAtFinalRatios; Rate=$RequiredRate; MarginalReturn=$R; g=$pace
        DiscountPower=$discountPower; Annual=$annuals; BalanceResidual=$largestBalanceResidual
        CashResidual=$largestCashResidual
    }
}

$ttm=@{}
foreach($metric in $baselineFacts.Keys){
    $values=$baselineFacts[$metric]
    $ttm[$metric]=$values[0]+$values[1]-$values[2]
}
$ordinaryFlow=-($ttm.Receivables+$ttm.Inventories+$ttm.OtherAssets+$ttm.TradeAndAccruals+$ttm.OtherLiabilities)
$allWorking=$ordinaryFlow-$ttm.WalletPayables-$ttm.SettlementPayables-$ttm.OperatingLeases
$reportedAdjustedFCF=$ttm.CashFlow+$ttm.OtherAdjustments-$ttm.RestrictedAssets-$ttm.Capex-$ttm.LoanInvestment+$ttm.FintechFunding
$pastComparableEBIT=$ttm.EBIT+$pastEBIT-(3201d-2312d)*$calendarShare
$pastComparableSales=$nov.Sales
'Independent TTM: sales {0}; EBIT {1}; NI {2}; D&A {3}; operating capex {4}; GAAP capex {5}; doubtful accounts {6}; ordinary WC use {7}; all WC use {8}; loan investment {9}; adjusted FCF {10}; SBC equity line {11}; cash retention {12}' -f $ttm.Revenue,$ttm.EBIT,$ttm.NI,$ttm.DandA,$ttm.Capex,$ttm.GAAPCapex,$ttm.Provision,$ordinaryFlow,$allWorking,$ttm.LoanInvestment,$reportedAdjustedFCF,$ttm.SharePay,$ttm.CashRetention
'3Q EBIT margin {0:P2}; 4Q forecast revenue {1:F4}; 4Q EBIT margin {2:P2}; opening excess {3:F4}, L {4:F10}; r {5:F4}; shares {6:F6}' -f (676d/10750d),$quarter.Sales,($pastEBIT/($calendarShare*$quarter.Sales)),$excess,$leverage,$discount,$shares
'Operating opening: September minimum cash {0}; ordinary net {1}; settlement net {2}; loan and funding net {3}; other paired net {4}; net PPE {5}; IC {6}; borrowing {7}' -f $minCashAtBaseline,$sepOrdinary,$sepSettleNet,$sepOtherBalance,$pairedNet,$fixedNet,$sepInvested,$corporateDebt
'October-November owner cash {0:F4}, new financing {1:F4}, EBIT {2:F4}, net income {3:F4}; opening IC {4:F4}, equity {5:F4}' -f $pastOwner,$pastDebt,$pastEBIT,$pastNI,$novCapital,$equity0
'Historical incremental EBIT margin: FY25 vs FY24 {0:P2}, 9M26 vs 9M25 {1:P2}' -f ((3201d-2631d)/(28893d-20777d)),((1970d-2312d)/(29764d-20134d))
'Credit aging: {0} gross loans more than 90 days past due, {1:P2} of total; normalized FY23 EBIT {2}' -f (Sum-Decimal $loansPast90),((Sum-Decimal $loansPast90)/$grossLoans),($filed2023EBIT+$early2023TaxCatchup-$current2023Tax)

$published = @{ A=@(); B=@(); C=@(); D=@() }
$publishedCase = $null
foreach ($line in Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-model.md') -Encoding UTF8) {
    if ($line -match '^### ([A-D])\b') { $publishedCase = $Matches[1] }
    elseif ($line -match '^### ') { $publishedCase = $null }
    elseif ($null -ne $publishedCase -and $line -match '^\| \d{1,2} \|') { $published[$publishedCase] += $line }
}
$weightedValue=0d
foreach($letter in 'A','B','C','D'){
    $case=$forecast[$letter]
    Confirm-Amount $case.Probability $weights[$letter] "Weight for outcome $letter"
    $result=Value-Independent $case $discount $leverage $false
    $less=Value-Independent $case ($discount-.01d) $leverage $false
    $more=Value-Independent $case ($discount+.01d) $leverage $false
    $noNew=Value-Independent $case $discount 0d $false
    $held=Value-Independent $case $discount $leverage $true
    $computed=@($less.Value,$more.Value,$noNew.Value,$held.Value)
    Confirm-Amount ([decimal]::Round($result.Value,2)) $modeledDisplay[$letter] "$letter displayed value"
    foreach($i in 0..3){Confirm-Amount ([decimal]::Round($computed[$i],2)) $oldSensitivity[$letter][$i] "$letter sensitivity $i"}
    $weightedValue+=$result.Value*$weights[$letter]
    $first=$result.Annual[0]
    $last=$result.Annual[9]
    $four=$result.Annual[3]
    $six=$result.Annual[5]
    $scheduleDifferences=Test-PublishedAnnual $result.Annual $published[$letter] $letter
    "Case $letter annual display differences: $scheduleDifferences"
    'Case {0}: {1:F2}, sensitivities {2:F2}/{3:F2}/{4:F2}/{5:F2}; explicit PV {6:F4}; terminal PV {7:F4}; balance residual {8:E2}; cash residual {9:E2}' -f $letter,$result.Value,$less.Value,$more.Value,$noNew.Value,$held.Value,$result.PvExplicit,$result.PVTerminal,$result.BalanceResidual,$result.CashResidual
    'Case {0}: Y1 rev {1:F2}, EBIT {2:F2}, NI {3:F2}, owner {4:F2}; Y10 margin {5:P2}, growth {6:P2}, commerce share {7:P2}; EBIT per extra revenue Y4 {8:P2}, Y6 {9:P2}, Y10 {10:P2}' -f $letter,$first.Revenue,$first.EBIT,$first.Income,$first.Owner,$last.Margin,$last.Growth,($last.Commerce/$last.Revenue),$four.IncrementalMargin,$six.IncrementalMargin,$last.IncrementalMargin
    'Case {0}: Y11 NOPAT {1:F4}, net investment {2:F4}, owner flow {3:F4}, TV {4:F4}, discount factor {5:F10}, g/R {6:P4}' -f $letter,$result.NOPAT,$result.TerminalInvest,$result.TerminalFlow,$result.TerminalValue,$result.DiscountPower,($result.g/$result.MarginalReturn)
    $minCoverage=($result.Annual | ForEach-Object {$_.EBIT/$_.Interest} | Measure-Object -Minimum).Minimum
    $cashDeficitYears=@($result.Annual | Where-Object {$_.Owner -lt 0d}).Count
    'Case {0}: investment continuing year-10 ratios {1:F4}; min interest coverage {2:F2}; negative owner cash years {3}; terminal share of equity PV {4:P2}' -f $letter,$result.AtFinalRatios,$minCoverage,$cashDeficitYears,($result.PVTerminal/($result.PvExplicit+$result.PVTerminal+$excess))
    if($ShowAnnual){
        $result.Annual | Format-Table Period,Revenue, EBIT, Owner, GrossAssets,OperatingLiabs,Debt,Equity,BalanceResidual
    }
}
$grossAssets=0d
$proceeds=0d
foreach($asset in $assetRecovery){$grossAssets+=$asset[0];$proceeds+=$asset[0]*$asset[1]}
Confirm-Amount $grossAssets 57254d 'Recovery carrying asset total'
$recoveryFactor=1d
foreach($i in 1..$recoveryTiming){$recoveryFactor/=(1d+$discount)}
$rawRecovery=($proceeds-$claims-$recoveryCosts)*$recoveryFactor/$shares
$recoveryValue=[math]::Max(0d,$rawRecovery)
$weightedValue+=$recoveryValue*$weights.E
'Case E: asset proceeds {0:F2}, common residual before floor {1:F2}, unfloored value {2:F2}, value {3:F2}' -f $proceeds,($proceeds-$claims-$recoveryCosts),$rawRecovery,$recoveryValue
'Weighted value {0:F2}' -f $weightedValue



