param([decimal]$YieldOverride=-1d,[string[]]$CostOfEquityOnly=@(),[switch]$Detailed)
$ErrorActionPreference = 'Stop'

# Import the existing assumptions only. The published forecast functions and saved schedules are never called.
$parseTokens=$null
$parseErrors=$null
$modelPath=Join-Path $PSScriptRoot '02-model-dcf.ps1'
$modelAst=[System.Management.Automation.Language.Parser]::ParseFile($modelPath,[ref]$parseTokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'The model inputs could not be parsed.' }
foreach ($statement in $modelAst.EndBlock.Statements) {
    if ($statement -is [System.Management.Automation.Language.FunctionDefinitionAst] -and $statement.Name -eq 'Blend') { break }
    if ($statement -is [System.Management.Automation.Language.AssignmentStatementAst]) {
        . ([scriptblock]::Create($statement.Extent.Text))
    }
}
foreach ($statement in $modelAst.EndBlock.Statements) {
    if ($statement -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $statement.Left.Extent.Text -in @('$failurePeriod','$failureRecoveries','$failureClaims')) {
        . ([scriptblock]::Create($statement.Extent.Text))
    }
}

# Independent filing and Treasury cross-check inputs. Sales and income in USD billions.
$confirmedTreasury=0.0508d
$confirmedERP=0.0462d
$confirmedH1Sales=4.887234d
$confirmedPriorH1Sales=4.895879d
$confirmedFY25Sales=11.102600d
$confirmedFY25Operating=2.210615d
$confirmedH1Operating=0.730599d
$confirmedPriorH1Operating=0.962439d
$confirmedCash=1.389737d
$confirmedCommon=105594064d
$confirmedExchangeable=5115961d
$observedIncrementalWeightedAwards=21000d
$reportedTariffRefund=0.1345d
$salesGuideLow=10.350d
$salesGuideHigh=10.500d
$q3SalesGuideLow=2.290d
$q3SalesGuideHigh=2.320d
$reportValues=@{ A=216.58d; B=128.78d; C=49.38d; D=110.23d; E=0.00d }
$effectiveP=@{}
foreach ($key in $starting.Keys) { $effectiveP[$key]=$starting[$key] }
foreach ($key in $updated.Keys) { $effectiveP[$key]=$updated[$key] }

function Interpolate([decimal]$Origin,[decimal]$Target,[decimal]$Fraction) {
    return $Origin*(1d-$Fraction)+$Target*$Fraction
}
function Interpolate-Path([decimal[]]$Knots,[int]$P) {
    for ($i=0; $i -lt $driverYears.Count-1; $i++) {
        if ($P -le $driverYears[$i+1]) {
            [decimal]$fraction=([decimal]$P-$driverYears[$i])/($driverYears[$i+1]-$driverYears[$i])
            return (Interpolate $Knots[$i] $Knots[$i+1] $fraction)/100d
        }
    }
    throw 'A driver knot is missing.'
}
function Add-Decimals($Numbers) {
    [decimal]$aggregate=0d
    foreach ($item in $Numbers) { $aggregate += [decimal]$item }
    return $aggregate
}
function Floor-Zero([decimal]$Number) {
    if ($Number -lt 0d) { return 0d }
    return $Number
}
function Get-IndependentScenario([string]$ID,[decimal]$Discount,[decimal]$DebtShare,[bool]$Hold) {
    if ($ID -eq 'E') {
        $factor=1d
        for ($i=0;$i -lt $failurePeriod;$i++) { $factor*=1d+$Discount }
        $residual=(Add-Decimals $failureRecoveries.Values)-(Add-Decimals $failureClaims.Values)
        $beforeFloor=$residual/$factor/$shares
        return [pscustomobject]@{Raw=$beforeFloor;Value=(Floor-Zero $beforeFloor)}
    }
    $c=$cases[$ID]
    $fy26Quarter4=0..2 | ForEach-Object { $fy26[$_]-$h1[$_]-$q3[$_] }
    $h1Normal=$halfIncome-(0.86d*0.112919d)
    $fy26NormalIncome=( (9.48d+9.73d)/2d-0.86d )*$fy26AverageShares
    $q3Income=((0.93d+0.98d)/2d)*$shares
    $q4NormalOperating=($fy26NormalIncome-$h1Normal-$q3Income)/(1d-$fy26Tax)
    $endDoors=@($storeCounts[0],$storeCounts[1],$storeCounts[2])
    $revenuePerDoor=@(0..2 | ForEach-Object { $fy26[$_]*$storeShare[$_]/$storeCounts[$_] })
    $digital=@(0..2 | ForEach-Object { $fy26[$_]*$digitalShare[$_] })
    $partner=@(0..2 | ForEach-Object { $fy26[$_]-$fy26[$_]*($storeShare[$_]+$digitalShare[$_]) })
    $ledger=[System.Collections.Generic.List[object]]::new()
    $baseEquity=$operatingCash+$beginWC+$beginPPE+$beginOtherAssets+$beginROU-$beginLease+$goodwillAndOtherNet-$latestDebt
    $lastWC=$beginWC; $fixedPlant=$beginPPE; $fixedOther=$beginOtherAssets; $fundedDebt=$latestDebt
    $leaseDiff=$beginROU-$beginLease
    $presentValues=0d; $factor=1d; $prevSales=Add-Decimals $fy26
    for ($p=1;$p -le 10;$p++) {
        $stretch=$persistencePace[$p-1]
        $costStretch=$costSensitivityPace[$p-1]
        $shock=0d
        if ($p -eq 3) { $shock=$effectiveP.Cycle/$p3Depth }
        $lagDoors=0d
        $baseGross=0d
        $baseSales=0d; $calendarSales=0d; $costOfProduct=0d; $grossOther=0d; $regionOpex=0d
        $p1NextQ4BaseSales=0d
        $revenueByRegion=@()
        for ($region=0;$region -lt 3;$region++) {
            $d=$c.Regions[$region]
            $nextDoors=$endDoors[$region]*(1d+(Interpolate-Path $d.Open $p))
            $lagDoors+=Floor-Zero ($nextDoors-$endDoors[$region])
            $ticket=1d+(Interpolate-Path $d.Ticket $p)
            $traffic=1d+(Interpolate-Path $d.Mature $p)
            if ($region -eq 0) { $traffic += $effectiveP.AmDemand*$sensitivityPace[$p-1] }
            else { $traffic += $effectiveP.OverseasDemand*$sensitivityPace[$p-1] }
            $revenuePerDoor[$region] *= $traffic*$ticket
            $averageDoors=($nextDoors+$endDoors[$region])/2d
            $endDoors[$region]=$nextDoors
            $owned=$averageDoors*$revenuePerDoor[$region]
            $digital[$region] *= $ticket*($traffic+(Interpolate-Path $d.Digital $p))
            $partner[$region] *= $ticket*($traffic+(Interpolate-Path $d.Other $p))
            $rawRegion=$owned+$digital[$region]+$partner[$region]
            $transferred=$owned*$p3PhysicalLoss*$shock
            $actualRegion=$rawRegion-$transferred*(1d-$p3DigitalRecapture)-$digital[$region]*$p3DigitalDemandLoss*$shock-$partner[$region]*$p3Depth*$shock
            $productRatio=(Interpolate $startProduct[$region] $c.Landed[$region] $stretch)+$effectiveP.ProductCost*$costStretch+$p3MarkdownCost*$shock
            $otherRatio=Interpolate $startOther[$region] $c.OtherCost[$region] $stretch
            $sgaRatio=Interpolate $startChannel[$region] $c.ChannelSga[$region] $stretch
            $productDollars=$actualRegion*$productRatio
            $otherDollars=($actualRegion*0.53d+$rawRegion*0.47d)*$otherRatio
            $sgaDollars=($actualRegion*0.56d+$rawRegion*0.44d)*$sgaRatio
            $baseGross += $actualRegion-$productDollars-$otherDollars-$sgaDollars
            if ($p -eq 1) {
                $p1NextQ4BaseSales += $rawRegion*$q4NextSalesWeight[$region]
                $added=$fy26Quarter4[$region]*$q4OutstandingFraction-$rawRegion*$q4NextSalesWeight[$region]*$q4NextOutsideFraction
                $actualRegion += $added
                $productDollars += $added*$q4LandedCostRates[$region]
                $otherDollars += $added*$otherRatio
                $sgaDollars += $added*$sgaRatio
            }
            $calendarSales += $actualRegion
            $baseSales += $rawRegion
            $costOfProduct += $productDollars
            $grossOther += $otherDollars
            $regionOpex += $sgaDollars
            $revenueByRegion += $actualRegion
        }
        $centralShare=(Interpolate $startCentral $c.Central $stretch)+$effectiveP.CentralCost*$costStretch
        $sbcShare=Interpolate $baseSbc 0.009d $stretch
        $sbc=$sbcShare*$calendarSales
        $central=($centralShare-$sbcShare)*(0.35d*$calendarSales+0.65d*$baseSales)
        $ebit=$calendarSales-$costOfProduct-$grossOther-$regionOpex-$sbc-$central
        if ($p -eq 1) {
            $fy27Profit=$baseGross-$centralShare*$baseSales
            $fy27Q4=$p1NextQ4BaseSales*($fy27Profit/$baseSales+$q4NextProfitPremium)
            $calendarOperatingProfit=$fy27Profit+$q4NormalOperating*$q4OutstandingFraction-$fy27Q4*$q4NextOutsideFraction
            $central+=$ebit-$calendarOperatingProfit
            $ebit=$calendarOperatingProfit
        }
        $targetCapex=(Add-Decimals $endDoors)*$c.Remodel+($c.Systems+$effectiveP.Maintenance)*$calendarSales+$lagDoors*$c.Fitout
        $capitalSpending=(Interpolate $capexFirstYear $targetCapex $stretch)*(1d-(1d-$p3CapexFactor)*$shock)
        $amort=Interpolate $baseDandA ($fixedPlant*$depreciationOfOpeningPPE+$capitalSpending*0.30d) $stretch
        $stockDaysUsed=(Interpolate 177d $c.StockDays $stretch)+$effectiveP.StockDays*$costStretch+8d*$shock
        $inventory=$costOfProduct*$stockDaysUsed/365d
        $receivables=$calendarSales*$otherReceiptsRate
        $supplier=$costOfProduct*$payableDays/365d
        $accrued=$calendarSales*$accrualRate
        if ($p -eq 1) {
            $inventory=Interpolate $beginInventory $inventory $workingCapitalRamp
            $receivables=Interpolate $beginReceivablesPrepaid $receivables $workingCapitalRamp
            $supplier=Interpolate $beginPayables $supplier $workingCapitalRamp
            $accrued=Interpolate $beginAccruals $accrued $workingCapitalRamp
        }
        $currentWC=$inventory+$receivables-$supplier-$accrued
        if ($Hold -and $p -gt 7) {
            $reference=$ledger[6]
            $scale=$calendarSales/$reference.Revenue
            $frozenOperatingProfit=$reference.Ebit*$scale
            $central += $ebit-$frozenOperatingProfit
            $ebit=$frozenOperatingProfit
            $amort=$reference.DA*$scale
            $capitalSpending=$reference.Capex*$scale
            $inventory=$reference.Inventory*$scale
            $receivables=$reference.Receivables*$scale
            $supplier=$reference.Supplier*$scale
            $accrued=$reference.Accrued*$scale
            $currentWC=$reference.WC*$scale
        }
        $otherInvestment=$c.OtherNet*$calendarSales
        $changeInWC=$currentWC-$lastWC
        $netReinvestment=($capitalSpending-$amort)+$changeInWC+$otherInvestment
        $borrowing=$DebtShare*$netReinvestment
        $interest=$fundedDebt*$borrowingRate
        $taxPaid=(Floor-Zero ($ebit-$interest))*$effectiveP.Tax
        $earnings=$ebit-$interest-$taxPaid
        $owner=$earnings+$amort-$capitalSpending-$changeInWC-$otherInvestment+$borrowing
        $lastWC=$currentWC
        $fixedPlant+=$capitalSpending-$amort
        $fixedOther+=$otherInvestment
        $lease=$leaseYield*$calendarSales
        $fundedDebt+=$borrowing
        $baseEquity+=$earnings-$owner
        $operatingAssets=$operatingCash+$inventory+$receivables+$fixedPlant+$fixedOther+($lease+$leaseDiff)+$goodwillAndOtherNet
        $liabilitiesAndEquity=$supplier+$accrued+$lease+$fundedDebt+$baseEquity
        if ([math]::Abs($operatingAssets-$liabilitiesAndEquity) -gt 0.000000001d) { throw "Audit roll-forward does not balance at $ID/$p." }
        $factor *= 1d+$Discount
        $presentValues += $owner/$factor
        $ledger.Add([pscustomobject]@{Period=$p;Revenue=$calendarSales;RegionSales=$revenueByRegion;Growth=$calendarSales/$prevSales-1d;Product=$costOfProduct;OtherCost=$grossOther;Selling=$regionOpex;Central=$central;SBC=$sbc;Ebit=$ebit;Tax=$taxPaid;NetIncome=$earnings;Owner=$owner;PV=$owner/$factor;WC=$currentWC;ChangeWC=$changeInWC;OtherInv=$otherInvestment;DA=$amort;Capex=$capitalSpending;Inventory=$inventory;Supplier=$supplier;Receivables=$receivables;Accrued=$accrued;Assets=$operatingAssets;Funding=$liabilitiesAndEquity})
        $prevSales=$calendarSales
    }
    $last=$ledger[9]
    $R=$Discount
    if ($c.Moat -and $ID -notin $CostOfEquityOnly) { $R=$effectiveP.Return }
    $g=$effectiveP.Growth
    $terminalOperating=$last.Ebit*(1d+$g)
    $terminalNopat=$terminalOperating*(1d-$effectiveP.Tax)
    $terminalIncome=($terminalOperating-$fundedDebt*$borrowingRate)*(1d-$effectiveP.Tax)
    $terminalReinvestment=$terminalNopat*$g/$R
    $terminalOwner=$terminalIncome-$terminalReinvestment*(1d-$DebtShare)
    $discountedTerminal=$terminalOwner/(($Discount-$g)*$factor)
    $cashBridge=$confirmedCash-$disclosedBuybacks+$unknownNetCashMovement-$operatingCash-$restrictedByLocation+$effectiveP.Excess
    $beforeFloor=($presentValues+$discountedTerminal+$cashBridge)/$shares
    return [pscustomobject]@{Rows=$ledger;Raw=$beforeFloor;Value=(Floor-Zero $beforeFloor);PVExplicit=$presentValues;PVTerminal=$discountedTerminal;R=$R;Nopat=$terminalNopat;TerminalInvestment=$terminalReinvestment;TerminalOwner=$terminalOwner;TerminalFace=$terminalOwner/($Discount-$g);DiscountFactor=1d/$factor}
}
function Format-Value([decimal]$Number,[int]$Digits=4) { [decimal]::Round($Number,$Digits).ToString([Globalization.CultureInfo]::InvariantCulture) }

if ([decimal]::Round(100d/(1.1d*1.1d),4) -ne 82.6446d) { throw 'Known decimal discount check failed.' }
if ($confirmedTreasury -ne $Treasury -or $confirmedERP -ne $ERP -or (Add-Decimals $h1) -ne $confirmedH1Sales) { throw 'A published model constant differs from the verified source.' }
$reportedShares=($confirmedCommon+$confirmedExchangeable+$observedIncrementalWeightedAwards)/1000000000d
if ($reportedShares -ne $shares) { throw 'Diluted share proxy fails reconciliation.' }
$reportedTtmSales=$confirmedFY25Sales+$confirmedH1Sales-$confirmedPriorH1Sales
$reportedTtmEbit=$confirmedFY25Operating+$confirmedH1Operating-$confirmedPriorH1Operating
$annualSalesMid=($salesGuideLow+$salesGuideHigh)/2d
$q3Mid=($q3SalesGuideLow+$q3SalesGuideHigh)/2d
if ((Add-Decimals $fy26) -ne $annualSalesMid -or (Add-Decimals $q3) -ne $q3Mid) { throw 'The revenue bridge fails to add to guidance.' }
$rate=$confirmedTreasury+$confirmedERP
if ($YieldOverride -ge 0d) { $rate=$YieldOverride+$confirmedERP }
$knownDebtShare=$latestDebt/$latestInvestedCapital
$probabilities=[ordered]@{ A=$cases.A.Prob; B=$cases.B.Prob; C=$cases.C.Prob; D=$cases.D.Prob; E=0.01d }
if ([math]::Abs((Add-Decimals $probabilities.Values)-1d) -gt 0.000000001d) { throw 'Invalid probability total.' }
$weighted=0d; $weightedFromCents=0d; $weightedPeriodNI=@(0d,0d); $weightedPeriodSales=@(0d,0d)
$disclosedSchedules=@{}
if ($Detailed) {
    $report=Join-Path (Split-Path $PSScriptRoot -Parent) '02-model.md'
    $reportCase=''
    foreach ($line in [IO.File]::ReadAllLines($report,[Text.Encoding]::UTF8)) {
        if ($line -match '^### ([A-D])\.') { $reportCase=$Matches[1]; continue }
        if ($line -match '^### ' -or $line -match '^## ') { $reportCase=''; continue }
        if ($reportCase -and $line -match '^\| (\d+) \|') {
            $disclosedSchedules["$reportCase/$($Matches[1])"]=$line
        }
    }
    if ($disclosedSchedules.Count -ne 40) { throw "Expected 40 published rows, got $($disclosedSchedules.Count)." }
}
"Source checks | r $rate | shares $reportedShares | cash $confirmedCash | TTM sales $reportedTtmSales | EBIT $reportedTtmEbit | refund-normalized EBIT $($reportedTtmEbit-$reportedTariffRefund) | H1 refund-normalized EBIT margin $(Format-Value (($confirmedH1Operating-$reportedTariffRefund)/$confirmedH1Sales))"
"Q4 revenue midpoint | $(Format-Value ($annualSalesMid-$confirmedH1Sales-$q3Mid) 6)"
foreach ($id in $probabilities.Keys) {
    $base=Get-IndependentScenario $id $rate $knownDebtShare $false
    $less=Get-IndependentScenario $id ($rate-0.01d) $knownDebtShare $false
    $more=Get-IndependentScenario $id ($rate+0.01d) $knownDebtShare $false
    $noBorrow=Get-IndependentScenario $id $rate 0d $false
    $frozen=Get-IndependentScenario $id $rate $knownDebtShare $true
    $cents=[decimal]::Round($base.Value,2)
    $weighted+=$probabilities[$id]*$base.Value
    $weightedFromCents+=$probabilities[$id]*$cents
    "Value | $id | $($probabilities[$id]) | $($reportValues[$id]) | $(Format-Value $base.Raw 6) | $cents | $(Format-Value $less.Value 2) | $(Format-Value $more.Value 2) | $(Format-Value $noBorrow.Value 2) | $(Format-Value $frozen.Value 2)"
    if ($id -eq 'E') { continue }
    for ($j=0;$j -lt 2;$j++) {
        $weightedPeriodNI[$j]+=$probabilities[$id]*$base.Rows[$j].NetIncome
        $weightedPeriodSales[$j]+=$probabilities[$id]*$base.Rows[$j].Revenue
        "Early | $id | $($j+1) | $(Format-Value $base.Rows[$j].Revenue 6) | $(Format-Value $base.Rows[$j].NetIncome 6) | $(Format-Value ($base.Rows[$j].NetIncome/$shares) 6)"
    }
    "Scale | $id | $(Format-Value $base.Rows[4].Revenue 6) | $(Format-Value $base.Rows[9].Revenue 6) | $(Format-Value $base.Rows[9].Growth 6)"
    "Terminal | $id | R $($base.R) | NOPAT $(Format-Value $base.Nopat 6) | investment $(Format-Value $base.TerminalInvestment 6) | owner $(Format-Value $base.TerminalOwner 6) | PV $(Format-Value $base.PVTerminal 6) | explicit PV $(Format-Value $base.PVExplicit 6) | factor $(Format-Value $base.DiscountFactor 8)"
    if ($Detailed) {
        foreach ($w in $base.Rows) {
            "Ledger | $id | $($w.Period) | $($w.Revenue) | $($w.Ebit) | $($w.NetIncome) | $($w.Owner) | $($w.PV) | $($w.Assets) | $($w.Funding)"
            $sourceLine=$disclosedSchedules["$id/$($w.Period)"].Replace([char]0x2212,[char]0x2D)
            $printed=@([regex]::Matches($sourceLine,'-?\d+(?:\.\d+)?') | ForEach-Object { [decimal]$_.Value })
            $proper=@($w.Period)+$w.RegionSales+@($w.Revenue,$w.Product,$w.OtherCost,$w.Selling,$w.Central,$w.SBC,$w.Ebit,(100d*$w.Ebit/$w.Revenue),$w.Tax,$w.NetIncome,$w.DA,$w.Capex,$w.ChangeWC,$w.OtherInv,$w.Owner,$w.PV)
            if ($printed.Count -ne $proper.Count) { throw "Unrecognized printed row at $id/$($w.Period)." }
            $columnNames=@('Period','Americas sales','China sales','Rest of World sales','Total sales','Product costs','Other regional cost','Regional SG&A','Central cost','SBC','EBIT','EBIT margin (%)','Cash tax','Common income','D&A','Capex','Working capital investment','Other reinvestment','Owner CF','PV of owner CF')
            for ($n=1;$n -lt $printed.Count;$n++) {
                $expected=[decimal]::Round($proper[$n],2)
                if ($printed[$n] -ne $expected) {
                    "Print correction | $id | $($w.Period) | $($columnNames[$n]) | $(Format-Value $printed[$n] 2) | $(Format-Value $expected 2)"
                }
            }
        }
    }
}
for ($j=0;$j -lt 2;$j++) {
    "Weighted early | $($j+1) | $(Format-Value $weightedPeriodSales[$j] 6) | $(Format-Value $weightedPeriodNI[$j] 6) | $(Format-Value ($weightedPeriodNI[$j]/$shares) 6)"
}
"Weighted | unrounded $(Format-Value $weighted 8) | from printed cents $(Format-Value $weightedFromCents 6) | fair value $(Format-Value $weightedFromCents 2)"
