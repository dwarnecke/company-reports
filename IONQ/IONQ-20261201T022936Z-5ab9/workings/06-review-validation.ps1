$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/03-model-inputs.ps1" # Operating drivers and filed inputs only. Prior solvers are not loaded.

# Previously reported values are comparison targets, not inputs to any valuation.
$reportedModel = [decimal[]]@(14.2425,5.3412,5.8819,6.3776,4.2439,0)
$reportedRefute = [decimal[]]@(14.0924,5.1848,5.7243,6.2203,4.0784,0)
$reportedCompare = [decimal[]]@(14.0895,5.1819,5.7214,6.2174,4.0755,0)
$approvedWeights = [decimal[]]@(.15,.20,.25,.15,.20,.05)
$priorFrozen = [decimal[]]@(12.7661,3.4874,4.7361,4.4362,3.5273)
$otherReportedSensitivities = @(@(17.2119,11.8597,14.0477),@(5.7774,4.7303,5.1678),@(6.1849,5.3870,5.7164),@(6.6870,5.8538,6.2080),@(4.0991,4.0652,4.0791))
$allInOffering = [decimal]'1988.5' # IonQ October prospectus, Use of Proceeds.
$otherNoncurrentMaterials = [decimal]'10.431' # IonQ Q3 10-Q, Note 9.
$carryYears = 40
$tolerance = [decimal]'0.000000001'
$ids = @('A','B','C','D','E','F')

function Total([decimal[]]$Values) {
    [decimal]$result = 0
    foreach ($value in $Values) { $result += $value }
    $result
}

function Check([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt $tolerance) { throw "${Label}: observed $Actual, expected $Expected" }
}

function DiscountFactors([decimal]$Rate, [int]$Periods) {
    [decimal]$factor = 1
    for ($i=0; $i -le $Periods; $i++) {
        $factor
        $factor *= 1+$Rate
    }
}

Check ([decimal]121/(DiscountFactors ([decimal]'.10') 2)[2]) 100 'Independent decimal test'
$baseRate = $treasury+$equityPremium
$marketable = Total @($filed.Cash,$filed.ShortInvest,$filed.LongInvest)
$finLease = $filed.CurrentFinanceLease+$filed.LongFinanceLease
$funded = $filed.Principal+$finLease
$seller = $filed.CurrentEarnouts+$filed.LongEarnouts
$strategic = $filed.PublicStrategic+$filed.PrivateStrategic
$initialCapital = $filed.TotalEquity+$filed.BookDebt+$finLease+$seller+$filed.WarrantCarrying-$marketable-$strategic-$filed.AccruedInterest+$operatingCash
$baseL = $funded/$initialCapital
$coupon = ($filed.ViePrincipal*$cashInterestRates[0]+$filed.ToolsPrincipal*$cashInterestRates[1]+$finLease*$cashInterestRates[2])/$funded
$cashTaxRate = $tax.Federal*$tax.USProfitShare+$tax.Other
$openingWc = $filed.Receivables+$filed.ContractAssets+$filed.CurrentOtherAssets-$filed.PublicStrategic-$filed.AccruedInterest-$filed.CurrentResearch-
    ($filed.Payables+$filed.CurrentAccruals-$filed.CurrentFinanceLease-$filed.CurrentEarnouts-$filed.CurrentOperatingLease+$filed.CurrentContracts+$filed.LongContracts)
$fixedNetOther = $filed.LongOtherAssets-$filed.PrivateStrategic-$filed.LongResearch-$noncurrentInvestmentTaxCredit-
    ($filed.LongOtherLiabilities-$filed.LongFinanceLease-$filed.LongEarnouts+$filed.CurrentOperatingLease)

function Gross([decimal[]]$Streams,[decimal[]]$Margins) {
    Total @(for ($i=0; $i -lt 5; $i++) { $Streams[$i]*$Margins[$i] })
}

$q4Sales = ($fyGuidanceLow+$fyGuidanceHigh)/2-$ytdRevenue
$q4 = $q4FirstFourRevenue + ($q4Sales-(Total $q4FirstFourRevenue))
$dec = [decimal[]]@(for ($i=0; $i -lt 5; $i++) { $q4[$i] / $(if ($i -eq 2) {2} else {3}) })
$elapsedSales = [decimal[]]@(for ($i=0; $i -lt 5; $i++) { $q4[$i]-$dec[$i] })
$elapsedGross = Gross $elapsedSales $q4GrossRates
$elapsedCashCosts = ((Total $q4Cost[0..2])+$q4OneTimeCash)*$elapsedQuarterFraction
$elapsedInterest = $funded*$coupon*$elapsedQuarterFraction*$q4YearFraction
$elapsedPrincipal = ($q4PrincipalDue+$q4FinanceLeaseCashDue-$finLease*$cashInterestRates[2]*$q4YearFraction)*$elapsedQuarterFraction
$elapsedResearch = $q4ResearchRunoff*$elapsedQuarterFraction
$elapsedDA = $q4PhysicalDA*$elapsedQuarterFraction
$elisityMonthlyAmort = $elisityIntangibles/$elisityUsefulLife/12
$elapsedAmortization = $q4ExistingAmort*$elapsedQuarterFraction+$elisityMonthlyAmort

function OpenFor([int]$Stage) {
    $offering = $octoberOffering
    if ($Stage -eq 2) { $offering = $allInOffering }
    $elapsedTax = $tax.NearTermCashTaxFloor*$elapsedQuarterFraction*$q4YearFraction
    $treasuryIncome = $elapsedInvestmentYield*($marketable*2+$offering*$offeringMonthsInvested)/12
    $liquid = $marketable+$offering+$filed.AccruedInterest+$elapsedGross-$elapsedCashCosts-$elapsedInterest-$elapsedPrincipal-
        $elapsedTax-$elapsedQuarterFraction*($q4WorkingCapitalUse+$q4CashCapex+$q4CashSoftware)+$treasuryIncome
    $stubPretax = $elapsedGross-$elapsedCashCosts-$elapsedInterest-$elapsedDA-$elapsedAmortization-$q4Cost[3]*$elapsedQuarterFraction
    if ($Stage -eq 0) { $liquid += $elapsedResearch } else { $stubPretax -= $elapsedResearch }
    $sheet = @{
        Liquid=$liquid; Surplus=$liquid-$operatingCash+$filed.PublicStrategic*$publicInvestmentRecovery+$filed.PrivateStrategic*$privateInvestmentRecovery-$seller
        Debt=$funded-$elapsedPrincipal; NWC=$openingWc+$q4WorkingCapitalUse*$elapsedQuarterFraction
        PPE=$filed.PPE+$q4CashCapex*$elapsedQuarterFraction-$elapsedDA
        Intangibles=$filed.Intangibles+$elisityIntangibles+$q4CashSoftware*$elapsedQuarterFraction-$elapsedAmortization
        Research=$filed.CurrentResearch+$filed.LongResearch-$elapsedResearch; Refund=$noncurrentInvestmentTaxCredit
        Goodwill=$filed.Goodwill+$elisityConsideration-$elisityIntangibles
        NOL=$tax.FederalLossOpening+($ytdNormalizedOperatingLoss-$stubPretax)*$elapsedTaxDeductibleLossShare*$tax.USProfitShare
        Credit=$tax.CreditOpening
    }
    $sheet.Capital = $operatingCash+$sheet.NWC+$sheet.PPE+$sheet.Intangibles+$sheet.Research+$sheet.Refund+$sheet.Goodwill+$fixedNetOther
    $sheet.Common = $sheet.Capital-$sheet.Debt-$filed.Minority
    $sheet
}

function CashTax([decimal]$Income,[int]$Year,$Ledger) {
    if ($Income -le 0) {
        $Ledger.NOL -= $Income*$tax.USProfitShare*$tax.LossConversion
        return $tax.NearTermCashTaxFloor
    }
    $us = $Income*$tax.USProfitShare
    $used = [math]::Min([decimal]$Ledger.NOL,[math]::Min($tax.AnnualLossUseCap,$us*$tax.LossUseFraction))
    $Ledger.NOL -= $used
    $federal = ($us-$used)*$tax.Federal
    if ($Year -gt $tax.CreditLastYear) { $Ledger.Credit = [decimal]0 }
    $credit = [math]::Min([decimal]$Ledger.Credit,[math]::Min($tax.AnnualCreditUseCap,$tax.CreditUseFraction*$federal))
    $Ledger.Credit -= $credit
    [math]::Max($tax.NearTermCashTaxFloor,$federal-$credit+$Income*$tax.Other)
}

function PriceCase($Case,[decimal]$Rate,[int]$Stage,[switch]$NoNewBorrowing,[switch]$Freeze,[switch]$FreezeRecurringOnly) {
    $end = OpenFor $Stage
    $shareDebt = $baseL
    if ($NoNewBorrowing) { $shareDebt = [decimal]0 }
    $return = $Rate
    $capexReturn = $baseRate
    if ($null -ne $Case.R) { $return = $Case.R; $capexReturn = $Case.R }
    $g = $Case.G
    $ratesByStream = @($Case.Hardware,$Case.Services,$Case.Security,$Case.Advanced,$Case.CMOS)
    $forecast = @{}
    $forecast[1] = [decimal[]]@(for ($i=0; $i -lt 5; $i++) { $dec[$i]+$Case.FY27[$i]*11/12 })
    for ($y=2; $y -le 10; $y++) {
        $forecast[$y] = [decimal[]]@(for ($i=0; $i -lt 5; $i++) { $forecast[$y-1][$i]*(1+$ratesByStream[$i][$y-2]) })
    }
    $sales10 = Total $forecast[10]
    $endDa = $sales10*$Case.Dep[3]+$Case.Amort[3]
    $core10 = (Gross $forecast[10] $Case.Gross[3])-$sales10*(Total $Case.Spend[3])-$endDa
    $endCapex = $endDa/$sales10+($g/$capexReturn)*(1-$cashTaxRate)*$core10/$sales10-$Case.WC[3]*$g/(1+$g)-$Case.Software[3]
    $capexPlan = $Case.Capex+$endCapex
    $expensePlan = @($Case.Spend[0],$Case.Spend[1],$Case.Spend[2],([decimal[]]@($Case.Spend[3]|ForEach-Object { [decimal]$_*$sales10 })))
    $future = DiscountFactors $Rate (10+$carryYears)
    $rows = @{}
    [decimal]$pvYears = 0
    for ($y=1; $y -le 10; $y++) {
        $start = [math]::Min(2,[int][math]::Floor(([decimal]$y-1)/3))
        $mix = ([decimal]$y-1)/3-$start
        $next = $start+1
        $sales = Total $forecast[$y]
        $margins = [decimal[]]@(for ($i=0; $i -lt 5; $i++){ $Case.Gross[$start][$i]+$mix*($Case.Gross[$next][$i]-$Case.Gross[$start][$i]) })
        $expenses = [decimal[]]@(for ($i=0; $i -lt 4; $i++){ $expensePlan[$start][$i]+$mix*($expensePlan[$next][$i]-$expensePlan[$start][$i]) })
        $capex = $sales*($capexPlan[$start]+$mix*($capexPlan[$next]-$capexPlan[$start]))
        $dep = $sales*($Case.Dep[$start]+$mix*($Case.Dep[$next]-$Case.Dep[$start]))
        $amort = $Case.Amort[$start]+$mix*($Case.Amort[$next]-$Case.Amort[$start])
        $software = $sales*($Case.Software[$start]+$mix*($Case.Software[$next]-$Case.Software[$start]))
        $wc = $sales*($Case.WC[$start]+$mix*($Case.WC[$next]-$Case.WC[$start]))
        $operatingGross = Gross $forecast[$y] $margins
        $release = [math]::Min([decimal]$end.Research,$filed.CurrentResearch)
        $refund = [decimal]0
        if ($y -eq 1) {
            $fySales = Total $Case.FY27
            $operatingGross = (Gross $dec $q4GrossRates)+(Gross $Case.FY27 $margins)*11/12
            for ($i=0; $i -lt 4; $i++) { $expenses[$i]=$q4Cost[$i]/3+$expenses[$i]*11/12 }
            $expenses[2]+=$q4OneTimeCash/3
            $capex=$q4CashCapex/3+$fySales*$Case.Capex[0]*11/12
            $dep=$q4PhysicalDA/3+$fySales*$Case.Dep[0]*11/12
            $amort=$q4ExistingAmort/3+$elisityMonthlyAmort+$amort*11/12
            $software=$q4CashSoftware/3+$fySales*$Case.Software[0]*11/12
            $refund=$end.Refund
        }
        $core = $operatingGross-(Total $expenses)-$dep-$amort
        $ebit = $core
        if ($Stage -gt 0) { $ebit -= $release }
        $terminalMarginBasis = $core
        if ($Freeze -and $y -gt 7) {
            $held = $rows[7]
            $ratio = $sales/$held.Sales
            $capex=$held.Capex*$ratio; $dep=$held.Dep*$ratio; $amort=$held.Amort*$ratio; $wc=$held.WC*$ratio
            $ebit = $held.EBIT*$ratio
            $terminalMarginBasis = $ebit
            if ($FreezeRecurringOnly) {
                $terminalMarginBasis = $held.Core*$ratio
                $ebit = $terminalMarginBasis-$release
            } else {
                Check ($ebit/$sales) ($held.EBIT/$held.Sales) "$($Case.Name) frozen operating margin in year $y"
            }
            Check ($capex/$sales) ($held.Capex/$held.Sales) 'Frozen capex ratio'
            Check (($dep+$amort)/$sales) (($held.Dep+$held.Amort)/$held.Sales) 'Frozen D&A ratio'
            Check ($wc/$sales) ($held.WC/$held.Sales) 'Frozen operating WC ratio'
        }
        $interest = $end.Debt*$coupon
        $net = $ebit-$interest-(CashTax ($ebit-$interest) ($valuationDate.Year+$y) $end)-[math]::Max([decimal]0,$ebit*(1-$cashTaxRate)*$minorityProfitShare)
        $reinvest = $capex-$dep-$amort+$wc-$end.NWC+$software-$release-$refund
        $loan = [math]::Max(-[decimal]$end.Debt,$shareDebt*$reinvest)
        $cashflow = $net-$reinvest+$loan
        $pvYears += $cashflow/$future[$y]
        $end.PPE += $capex-$dep; $end.Intangibles += $software-$amort; $end.Research -= $release; $end.Refund -= $refund
        $end.NWC=$wc; $end.Debt+=$loan; $end.Common+=$net-$cashflow
        $currentCapital = $operatingCash+$end.NWC+$end.PPE+$end.Intangibles+$end.Research+$end.Refund+$end.Goodwill+$fixedNetOther
        Check ($currentCapital-$end.Capital) $reinvest "$($Case.Name) investment roll $y"
        Check ($end.Common+$end.Debt+$filed.Minority) $currentCapital "$($Case.Name) balance $y"
        $end.Capital=$currentCapital
        $rows[$y]=[pscustomobject]@{Sales=$sales; EBIT=$ebit; Core=$core; Dep=$dep; Amort=$amort; Capex=$capex; WC=$wc; CashFlow=$cashflow; TerminalEBIT=$terminalMarginBasis}
    }
    if ([math]::Abs($rows[10].Sales/$rows[9].Sales-1-$g) -gt [decimal]'.02') { throw 'Year-10 growth did not fade to the terminal rate' }
    $y11Ebit=$rows[10].TerminalEBIT*(1+$g)
    $y11Nopat=$y11Ebit-[math]::Max([decimal]0,$y11Ebit)*$cashTaxRate
    $y11Pretax=$y11Ebit-$end.Debt*$coupon
    $y11Net=$y11Pretax-[math]::Max([decimal]0,$y11Pretax)*$cashTaxRate-[math]::Max([decimal]0,$y11Nopat)*$minorityProfitShare
    $y11Invest=$g/$return*$y11Nopat
    if ($Rate -eq $baseRate -and !$Freeze) {
        $annualCashReinvest=($rows[10].Capex-$rows[10].Dep-$rows[10].Amort+$rows[10].Sales*$Case.Software[3])*(1+$g)+$rows[10].WC*$g
        Check $annualCashReinvest $y11Invest 'Terminal reinvestment tied to final operating ratios'
    }
    $tv=($y11Net-(1-$shareDebt)*$y11Invest)/($Rate-$g)
    [decimal]$pvTaxOffsets=0
    if ($y11Pretax -gt 0) {
        $taxable=$y11Pretax
        for ($y=11; $y -le 10+$carryYears -and ($end.NOL -gt 0 -or $end.Credit -gt 0); $y++) {
            $pvTaxOffsets += [math]::Max([decimal]0,$taxable*$cashTaxRate-(CashTax $taxable ($valuationDate.Year+$y) $end))/$future[$y]
            $taxable *= 1+$g
        }
    }
    $raw=($end.Surplus+$pvYears+$tv/$future[10]+$pvTaxOffsets)/$shares
    [pscustomobject]@{Value=[math]::Max([decimal]0,$raw); Raw=$raw; PV10=$pvYears; TV=$tv; PVTV=$tv/$future[10]; PVTax=$pvTaxOffsets; Invest11=$y11Invest; Years=$rows}
}

function PriceDistress([bool]$AddSpares) {
    $materials=$filed.Materials+$filed.Inventory
    if ($AddSpares) { $materials+=$otherNoncurrentMaterials }
    $recovery=$distress.Cash+($filed.Receivables+$filed.ContractAssets)*$distress.ReceivableRate+$materials*$distress.InventoryRate+
        ($filed.PPE-$filed.FinanceLeaseAsset)*$distress.PPESaleRate+$distress.LeaseAssetNetProceeds+($filed.Intangibles+$elisityIntangibles)*$distress.IntangibleRate+$strategic*$distress.StrategicRate
    $trade=$filed.Payables+$filed.CurrentAccruals-$filed.CurrentFinanceLease-$filed.CurrentOperatingLease-$filed.CurrentEarnouts
    $claims=$funded+$trade+($filed.CurrentContracts+$filed.LongContracts)*$distress.CustomerClaimRate+$filed.OperatingLease*$distress.LeaseRejectionRate+$seller+$filed.Pension+$distress.WindDown+$distress.OtherClaims
    $raw=($recovery-$claims)/(DiscountFactors $baseRate $distress.Year)[$distress.Year]/$shares
    [pscustomobject]@{Value=[math]::Max([decimal]0,$raw); Raw=$raw; Proceeds=$recovery; Claims=$claims}
}

$distressBefore=PriceDistress $false
$distressAfter=PriceDistress $true
Check $distressBefore.Raw ([decimal]'-.0742411081614180') 'Distress original unfloored value'
Check $distressAfter.Raw ([decimal]'-.0723274143240837') 'Distress corrected unfloored value'
$audit = for ($i=0; $i -lt 5; $i++) {
    $id=$ids[$i]; $case=$operatingCases[$id]
    Check $case.Probability $approvedWeights[$i] "$id original probability"
    $model=PriceCase $case $baseRate 0
    $refute=PriceCase $case $baseRate 1
    $compare=PriceCase $case $baseRate 2
    Check ([math]::Round($model.Value,4)) $reportedModel[$i] "$id Model published value"
    Check ([math]::Round($refute.Value,4)) $reportedRefute[$i] "$id Refute published value"
    Check ([math]::Round($compare.Value,4)) $reportedCompare[$i] "$id Compare published value"
    $lower=(PriceCase $case ($baseRate-[decimal]'.01') 2).Value
    $upper=(PriceCase $case ($baseRate+[decimal]'.01') 2).Value
    $unfinanced=(PriceCase $case $baseRate 2 -NoNewBorrowing).Value
    $oldFrozen=(PriceCase $case $baseRate 2 -Freeze -FreezeRecurringOnly).Value
    $fixed=PriceCase $case $baseRate 2 -Freeze
    Check ([math]::Round($oldFrozen,4)) $priorFrozen[$i] "$id Compare recurring-only freeze"
    $observed=@($lower,$upper,$unfinanced)
    for ($t=0; $t -lt 3; $t++) { Check ([math]::Round($observed[$t],4)) ([decimal]$otherReportedSensitivities[$i][$t]) "$id previous sensitivity $t" }
    [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Model=$model.Value; Refute=$refute.Value; Compare=$compare.Value
        Lower=$lower; Upper=$upper; NoBorrow=$unfinanced; PriorFreeze=$oldFrozen; Freeze=$fixed.Value
        Year7Margin=$fixed.Years[7].EBIT/$fixed.Years[7].Sales; PriorYear7CoreMargin=$fixed.Years[7].Core/$fixed.Years[7].Sales
        Period1Sales=$compare.Years[1].Sales; PV10=$compare.PV10; Terminal=$compare.TV; PVTerminal=$compare.PVTV; PVTax=$compare.PVTax
    }
}
$audit += [pscustomobject]@{ID='F'; Name=$distress.Name; Probability=$distress.Probability; Model=$distressBefore.Value; Refute=$distressAfter.Value; Compare=$distressAfter.Value}
Check $distress.Probability $approvedWeights[5] 'F original probability'
Check (Total $audit.Probability) 1 'Probability sum'
foreach ($outcome in $audit) { if ($outcome.Probability % [decimal]'.05' -ne 0 -or !$outcome.ID -or !$outcome.Name -or $null -eq $outcome.Compare) { throw 'Bad outcome table row' } }

$weightModel=Total @(foreach ($row in $audit) { $row.Probability*$row.Model })
$weightRefute=Total @(foreach ($row in $audit) { $row.Probability*$row.Refute })
$weightCompare=Total @(foreach ($row in $audit) { $row.Probability*$row.Compare })
$weightPrinted=Total @(foreach ($row in $audit) { $row.Probability*[math]::Round($row.Compare,2) })
Check ([math]::Round($weightPrinted,2)) ([math]::Round($weightCompare,2)) 'Rounded table recomputes to cent'
Check ([math]::Round($weightRefute-$weightModel,4)) ([decimal]'-.1499') 'R1 weighted value effect'
Check ([math]::Round($weightCompare-$weightRefute,4)) ([decimal]'-.0028') 'C1 weighted value effect'

$refuteReport=Get-Content -LiteralPath (Join-Path $PSScriptRoot '../04-refute.md') -Encoding UTF8 -Raw
$compareReport=Get-Content -LiteralPath (Join-Path $PSScriptRoot '../05-compare.md') -Encoding UTF8 -Raw
$weighReport=Get-Content -LiteralPath (Join-Path $PSScriptRoot '../02-weigh.md') -Encoding UTF8 -Raw
$arrow=' '+[char]0x2192+' '
foreach ($row in $audit) {
    $id=$row.ID
    $scenarioLine='(?m)^\| '+$id+' \| '+[regex]::Escape($row.Name)+' \| [^|]+ \| '+$row.Probability.ToString('F2').Replace('.','\.')+' \|'
    if ($weighReport -notmatch $scenarioLine) { throw "Outcome $id no longer matches Weigh" }
    if ($id -eq 'F') {
        $logF='| R2 | F | 0.05'+$arrow+'0.05 | $0.00'+$arrow+'$0.00 floored |'
        if (!$refuteReport.Contains($logF)) { throw 'Missing F Refute change log' }
        continue
    }
    $m=$row.Model.ToString('F2',[cultureinfo]::InvariantCulture)
    $r=$row.Refute.ToString('F2',[cultureinfo]::InvariantCulture)
    $logR='| R1 | '+$id+' | '+$row.Probability.ToString('F2')+$arrow+$row.Probability.ToString('F2')+' | $'+$m+$arrow+'$'+$r+' |'
    $logC='| C1 | '+$id+' | '+$row.Probability.ToString('F2')+$arrow+$row.Probability.ToString('F2')+' | $'+$row.Refute.ToString('F4')+$arrow+'$'+$row.Compare.ToString('F4')+' |'
    if (!$refuteReport.Contains($logR) -or !$compareReport.Contains($logC)) { throw "Missing or inconsistent $id prior change log" }
}
if (!$compareReport.Contains(('| C7 | A'+[char]0x2013+'F | Unchanged |'))) { throw 'Missing C7 prospective-change log' }

$audit | Format-List
[pscustomobject]@{
    BaseRate=$baseRate; SepInvestedCapital=$initialCapital; DebtShare=$baseL; Q4Sales=$q4Sales; DecemberSales=(Total $dec)
    OriginalExcess=(OpenFor 0).Surplus; RefuteExcess=(OpenFor 1).Surplus; CompareExcess=(OpenFor 2).Surplus; RefuteOpeningNOL=(OpenFor 1).NOL
    FProceeds=$distressAfter.Proceeds; FClaims=$distressAfter.Claims; FUnfloored=$distressAfter.Raw
    WeightedModel=$weightModel; WeightedRefute=$weightRefute; WeightedCompare=$weightCompare; WeightedPrinted=$weightPrinted
    HistoricalComparableGross=(1-([decimal]'288.761'-([decimal]'21.806'+[decimal]'46.289'-[decimal]'7.125'))/[decimal]'380.439')
} | Format-List

$expectedJsonRows=foreach ($row in $audit) {
    '  {"name": '+(ConvertTo-Json -InputObject $row.Name -Compress)+', "probability": '+$row.Probability.ToString('F2',[cultureinfo]::InvariantCulture)+', "fair_value": '+$row.Compare.ToString('F2',[cultureinfo]::InvariantCulture)+'}'
}
$finalJson="[`n"+($expectedJsonRows -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $finalJson
$parsed=@($parsed)
Check $parsed.Count $audit.Count 'JSON row count'
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $parsed[$i].name -ne $audit[$i].Name) { throw 'JSON fields or name inconsistent' }
    Check ([decimal]$parsed[$i].probability) $audit[$i].Probability 'JSON probability'
    Check ([decimal]$parsed[$i].fair_value) ([math]::Round($audit[$i].Compare,2)) 'JSON fair value'
}
Check (Total $parsed.probability) 1 'JSON total probability'
Check (Total @(for ($i=0; $i -lt $parsed.Count; $i++) { [decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value })) $weightPrinted 'JSON weighted value matches rounded table'
Write-Output 'Final Markdown rows'
foreach ($row in $audit) {
    '| '+$row.ID+' | '+$row.Name+' | '+$row.Probability.ToString('F2',[cultureinfo]::InvariantCulture)+' | $'+$row.Compare.ToString('F2',[cultureinfo]::InvariantCulture)+' |'
}
$finalJson
