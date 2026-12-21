param([switch]$WriteSchedules, [switch]$CheckOriginal)
$ErrorActionPreference = 'Stop'

# Load explicitly the original driver declarations, without executing any of the prior model functions.
$modelFile = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tree = [System.Management.Automation.Language.Parser]::ParseFile($modelFile,[ref]$null,[ref]$null)
foreach ($statement in $tree.EndBlock.Statements) {
    if ($statement -is [System.Management.Automation.Language.FunctionDefinitionAst]) { break }
    if ($statement -is [System.Management.Automation.Language.AssignmentStatementAst]) {
        . ([scriptblock]::Create($statement.Extent.Text))
    }
}

# Independent source checks: Treasury December 15, Damodaran December 1, Q3 Form 10-Q, and credit amendment.
$auditTreasury = 0.0484d
$auditErp = 0.0462d
$auditRate = $auditTreasury + $auditErp
$reportedFy25 = 1944d
$fy26GuidanceGrowth = 0.20d
$reportedYtd26 = 1847d
$issuedCommon = 404.620975d
$incrementalAwards = 24d
$auditShares = $issuedCommon+$incrementalAwards
$valuationDay = [datetime]'2026-12-16'
$termMaturity = [datetime]'2031-11-24'
$convertMaturity = [datetime]'2032-03-01'
$stubEnd = [datetime]'2026-12-31'
$q4Start = [datetime]'2026-09-30'
$auditStub = ([decimal]($stubEnd-$valuationDay).Days)/([decimal]($stubEnd-$q4Start).Days)
$fy27Weight = 1d-([decimal]($stubEnd-$valuationDay).Days)/365d
$auditStubRevenue = ($reportedFy25*(1d+$fy26GuidanceGrowth)-$reportedYtd26)*$auditStub
$auditPriorLiquidity = 1195d+3976d+2805d
$auditBookDebt = 591d+2958d+27d
$auditBookEquity = 6837d
$auditIC = $auditBookEquity+$auditBookDebt-$auditPriorLiquidity+$minimumCash+$unavailableCash
$auditBookLeverage = $auditBookDebt/$auditIC
$auditOpeningDebt = 600d+3000d+27d
$auditOpeningNwc = 520d+230d+285d-245d-525d-315d
$auditOpeningIC = $auditOpeningNwc+2010d+90d+$minimumCash+$operatingLeaseAsset-$operatingLeaseLiability
# Recordati sublicense covers PA only. Published royalty tiers and milestone trigger allocations are undisclosed.
$paCaseMix = @(1d,1d,1d,0.85d,0.75d,0.67d,0.60d,0.55d,0.52d,0.50d)
$paRoyaltyMidpoint = 0.20d
$paMilestones = @(0d,55d,25d,0d,0d,0d,0d,0d,0d,0d)
# Paid ex-melanoma thousands of courses after allowing for regulatory review and launch.
$revisedExpandedCourses = @(0d,0d,0d,0d,12d,31d,56d,77d,90d,94.35d)

function Sum-Decimal($values) {
    $total = 0d
    foreach ($value in $values) { $total += [decimal]$value }
    $total
}
function Portion([decimal]$a,[decimal]$b) { if ($a -le $b) { return $a }; $b }
function Floor([decimal]$a,[decimal]$b) { if ($a -ge $b) { return $a }; $b }

function Invoke-AuditCase([string]$id,[decimal]$discountRate,[int]$corrections,[bool]$noNew=$false,[bool]$freeze=$false,[hashtable]$overrides=@{}) {
    $m = @{}
    foreach ($key in $baseInputs.Keys) { $m[$key] = $baseInputs[$key] }
    foreach ($key in $verifiedAdjustments.Keys) { $m[$key] = $verifiedAdjustments[$key] }
    foreach ($key in $overrides.Keys) { $m[$key] = $overrides[$key] }
    $discount = 1d
    if ($id -eq 'F') {
        for ($p = 1; $p -le $distressYear; $p++) { $discount /= 1d+$discountRate }
        $recovery = (650d+300d+70d+540d+700d+105d)-(600d+3000d+450d+225d)
        $rawRecovery = $recovery*$discount/$auditShares
        return @{ Raw=$rawRecovery; Price=(Floor 0d $rawRecovery); Rows=@() }
    }
    $driver = $cases[$id]
    $history = @()
    $netWorking = $auditOpeningNwc
    $plant = 2010d
    $license = 90d
    $balanceDebt = $auditOpeningDebt
    $balanceEquity = $auditOpeningIC-$balanceDebt
    $oldCapital = $auditOpeningIC
    $lossPool = $m.StartingNol
    $creditPool = 85d
    $pv = 0d
    $legacyLoan = 600d
    $rollDebt = 0d
    $p7 = $null

    for ($p = 1; $p -le 10; $p++) {
        $j = $p-1
        $ramp = Portion 1d ($p/5d)
        $doseScale = $driver.Vaccine[$j]*((1d-$ramp)+$ramp*$m.VaccineVolume)
        $priceScale = (1d-$ramp)+$ramp*$m.VaccinePrice
        $units = @(
            $eligibleUS[$j]*$covidUptake[$j]*$covidShare[$j]
            $governmentDoses[$j]
            $foreignCommercialDoses[$j]
            $fluDoses[$j]
            $combinationDoses[$j]
            $rsvDoses[$j]
        )
        $prices = @(
            $covidUSPrice[$j]
            $governmentPrice[$j]
            $foreignCommercialPrice[$j]
            $fluPrice[$j]+$fluPremium[$j]*$m.FluPremium
            $combinationPrice[$j]
            $rsvPrice[$j]
        )
        $annualProduct = @()
        $unitExpense = 0d
        for ($k=0; $k -lt 6; $k++) {
            $paidDoses = $units[$k]*$doseScale
            $annualProduct += $paidDoses*$prices[$k]*$priceScale
            $unitExpense += $paidDoses*$vaccinePackCost[$k]*(1d-0.013d*$j)
        }
        $product = $annualProduct.Clone()
        $other = $driver.Other[$j]
        if ($p -eq 1) {
            $stubComponents = @(($auditStubRevenue-41d),25d,9d,2d,0d,0d)
            for ($k=0; $k -lt 6; $k++) { $product[$k] = $annualProduct[$k]*$fy27Weight+$stubComponents[$k] }
            $other = $other*$fy27Weight+5d
        }
        $vax = Sum-Decimal $product
        $melanomaPatients = $driver.Mel[$j]*$m.MelVolume
        $otherOncologyPatients = $driver.Lung[$j]*$m.LungVolume
        if (($corrections -band 16) -and $id -eq 'B') { $otherOncologyPatients = $revisedExpandedCourses[$j]*$m.LungVolume/0.85d }
        $paidCourses = $melanomaPatients+$otherOncologyPatients
        $oncology = $paidCourses*$coursePriceCurve[$j]*$m.OncologyPrice/2d
        $rarePatients = $driver.Rare[$j]*$m.RareVolume
        $rareSales = $rarePatients*$rareNetPrice[$j]
        $rareOwnPatients = $rarePatients
        $paGross = 0d
        $paReceipt = 0d
        $paMilestone = 0d
        if (($corrections -band 8) -and $id -eq 'E') {
            $paGross = $rareSales*$paCaseMix[$j]
            $royalty = $paRoyaltyMidpoint
            if ($overrides.ContainsKey('PARoyalty')) { $royalty = $overrides.PARoyalty }
            $paReceipt = $paGross*$royalty
            $rareSales += $paReceipt-$paGross
            # Commercial supply is provisionally counted at cost on both sides, with no credited margin.
            $rareOwnPatients *= 1d-$paCaseMix[$j]
            $paMilestone = $paMilestones[$j]
        }
        $sales = $vax+$oncology+$rareSales+$other
        $royaltyProducts = $product
        $royaltyOther = $other
        if (($corrections -band 1) -and $p -eq 1) { $royaltyProducts = $annualProduct; $royaltyOther = $driver.Other[$j] }
        $production = $unitExpense+$driver.VaccineFixed[$j]+$driver.OncoFixed[$j]+$paidCourses*$courseCostCurve[$j]*$m.OncologyUnitCost/2d+$rareOwnPatients*$rareUnitCost
        $production += (Sum-Decimal $royaltyProducts)*$vaccineRoyalties+($royaltyProducts[3]+$royaltyProducts[4])*$blackstone+$royaltyOther*0.28d
        $rndWeight = Portion 1d ((Floor 0d ($p-2d))/5d)
        $rnd = ($driver.Rv[$j]+$driver.Ro[$j]+$driver.Rx[$j])*((1d-$rndWeight)+$rndWeight*$m.SustainingRD)
        $sga = $driver.Sga[$j]*((1d-$ramp)+$ramp*$m.SellingCost)
        $dP = $driver.Dap[$j]
        $dI = $driver.Dai[$j]
        $sbc = $driver.Sbc[$j]
        $initialCourses = $driver.Mel[$j]+$driver.Lung[$j]
        $factoryIncrement = ($oncology-$initialCourses*90d*$coursePriceCurve[$j]/2d)*$freshFactoryCapexPct
        if ($corrections -band 4) { $factoryIncrement = ($paidCourses-$initialCourses)*90d*$coursePriceCurve[$j]/2d*$freshFactoryCapexPct }
        $grossCapex = $driver.BaseCap[$j]+$driver.GrowthCap[$j]*$m.OncologyCapex+$factoryIncrement
        $rightsSpend = $driver.OtherInv[$j]*$m.OtherInvestment
        if ($p -eq 1) {
            $production = $production*$fy27Weight+33d
            $rnd = $rnd*$fy27Weight+103d
            $sga = $sga*$fy27Weight+39d
            $dP = $dP*$fy27Weight+9d
            $dI *= $fy27Weight
            $sbc = $sbc*$fy27Weight+17d
            $grossCapex = $grossCapex*$fy27Weight+9d
        }
        $receivables = $sales*$arPct[$j]*$m.WorkingCapital
        $stock = $production*$invPct[$j]*$m.WorkingCapital
        $prepaid = $sales*$otherPct
        $trade = $production*$apPct
        $accrual = ($production+$rnd+$sga)*$accruedPct
        $advances = $vax*$deferredVaccinePct
        if ($freeze -and $p -gt 7) {
            $ratio = $sales/$p7.Revenue
            $production = $p7.COGS*$ratio
            $rnd = $p7.RD*$ratio
            $sga = $p7.SGA*$ratio
            $dP = $p7.DAP*$ratio
            $dI = $p7.DAI*$ratio
            $grossCapex = $p7.Capex*$ratio
            $receivables = $p7.AR*$ratio
            $stock = $p7.Inventory*$ratio
            $prepaid = $p7.OtherOp*$ratio
            $trade = $p7.AP*$ratio
            $accrual = $p7.Accrued*$ratio
            $advances = $p7.Deferred*$ratio
        }

        $ebit = $sales-($production+$rnd+$sga)
        $interest = $legacyLoan*$securedRate+$rollDebt*$m.RefinancingRate
        $netFunding = 0d
        if ($p -eq 1) { $interest += 27d*0.042d; $netFunding = -27d }
        if ($p -eq 2 -and -not $noNew) { $netFunding = $driver.Draw }
        if ($p -eq 5) {
            $newTerm = $legacyLoan*$driver.SecuredRoll
            if ($corrections -band 2) {
                $endDate = $valuationDay.AddYears(5)
                $fraction = ([decimal]($endDate-$termMaturity).Days)/([decimal]($endDate-$valuationDay.AddYears(4)).Days)
                $interest += ($newTerm*$m.RefinancingRate-$legacyLoan*$securedRate)*$fraction
            }
            $netFunding = $newTerm-$legacyLoan
            $rollDebt += $newTerm
            $legacyLoan = 0d
        }
        if ($p -eq 6) {
            $newNotes = 3000d*$driver.NotesRoll
            $fraction = 290d/365d
            if ($corrections -band 2) {
                $endDate = $valuationDay.AddYears(6)
                $fraction = ([decimal]($endDate-$convertMaturity).Days)/([decimal]($endDate-$valuationDay.AddYears(5)).Days)
            }
            $interest += $newNotes*$m.RefinancingRate*$fraction
            $netFunding = $newNotes-3000d
            $rollDebt += $newNotes
        }
        if ($p -eq 2 -and -not $noNew) { $legacyLoan += $driver.Draw }
        # Approval/development milestones are cash and taxable in the modeled year, without perpetual revenue.
        $pbt = $ebit-$interest+$paMilestone
        $domestic = 0.78d*$pbt
        $tax = Floor (0.01d*$sales) (0.22d*$pbt*0.24d)
        if ($domestic -gt 0d) {
            $used = Portion $lossPool ($domestic*0.8d)
            $lossPool -= $used
            $federal = 0.21d*($domestic-$used)
            $credit = 0d
            if ($p -le 8) { $credit = Portion $creditPool ($federal/2d) }
            $creditPool -= $credit
            $tax += $federal-$credit+0.03d*$domestic
        } else { $lossPool -= 0.75d*$domestic }
        $netIncome = $pbt-$tax
        $nwc = $receivables+$stock+$prepaid-$trade-$accrual-$advances
        $deltaNwc = $nwc-$netWorking
        $netWorking = $nwc
        $plant += $grossCapex-$dP
        $license += $rightsSpend-$dI
        $depreciation = $dP+$dI
        $netInvestment = $grossCapex+$deltaNwc+$rightsSpend-$depreciation
        $beforeClaim = $netIncome+$netFunding-$netInvestment
        $claim = 0d
        if ($p -eq 2) { $claim = $m.LegalCash }
        $owner = $beforeClaim-$claim
        $discount /= 1d+$discountRate
        $pv += $discount*$owner
        $capital = $minimumCash+$nwc+$plant+$license+$operatingLeaseAsset-$operatingLeaseLiability
        $balanceDebt += $netFunding
        $balanceEquity += $netIncome-$beforeClaim
        if ([math]::Abs($capital-$balanceDebt-$balanceEquity) -gt 0.00000001d -or [math]::Abs($capital-$oldCapital-$netInvestment) -gt 0.00000001d) { throw "Audit balance failed for $id/$p" }
        $oldCapital = $capital
        $record = [pscustomobject][ordered]@{ ID=$id; P=$p; Revenue=$sales; COGS=$production; RD=$rnd; SGA=$sga; SBC=$sbc; EBIT=$ebit; Interest=$interest; Taxes=$tax; NI=$netIncome; DAP=$dP; DAI=$dI; DA=$depreciation; Capex=$grossCapex; WC=$deltaNwc; OtherInv=$rightsSpend; NetInv=$netInvestment; Borrow=$netFunding; Legal=$claim; Owner=$owner; PV=$discount*$owner; AR=$receivables; Inventory=$stock; OtherOp=$prepaid; AP=$trade; Accrued=$accrual; Deferred=$advances; NWC=$nwc; PPE=$plant; Intangible=$license; Capital=$capital; Debt=$balanceDebt; Equity=$balanceEquity; NOL=$lossPool; Credit=$creditPool; OtherOncologyPatients=$otherOncologyPatients; Oncology=$oncology; PAGross=$paGross; PARoyalty=$paReceipt; PAOneTimeMilestone=$paMilestone; OwnRareSales=($rareSales-$paReceipt) }
        $history += $record
        if ($p -eq 7) { $p7 = $record }
    }
    $forecastGrowth = $m.G
    $end = $history[-1]
    $forwardOperatingProfit = $end.EBIT*(1d+$forecastGrowth)
    $nopat = $forwardOperatingProfit*0.76d
    $requiredInvestment = $nopat*$forecastGrowth/$discountRate
    $incrementalDebt = 0d
    if (-not $noNew -and $requiredInvestment -gt 0d) { $incrementalDebt = Portion ($forecastGrowth*$balanceDebt) $requiredInvestment }
    $forwardPbt = $forwardOperatingProfit-$balanceDebt*$m.RefinancingRate
    $forwardNet = $forwardPbt-(Floor 0d ($forwardPbt*0.24d))
    $forwardOwner = $forwardNet-$requiredInvestment+$incrementalDebt
    $pvTerminal = $discount*$forwardOwner/($discountRate-$forecastGrowth)
    $pvTax = 0d
    $federalPbt = $forwardPbt*0.78d
    $df = $discount
    for ($n=0; $n -lt 40 -and $lossPool -gt 0d -and $federalPbt -gt 0d; $n++) {
        $df /= 1d+$discountRate
        $drawn = Portion ($federalPbt*0.8d) $lossPool
        $lossPool -= $drawn
        $pvTax += $df*$drawn*0.21d
        $federalPbt *= 1d+$forecastGrowth
    }
    $excess = $m.DecemberLiquidity-$minimumCash-$unavailableCash
    $raw = ($pv+$pvTerminal+$pvTax+$excess)/$auditShares
    @{ Raw=$raw; Price=(Floor 0d $raw); Rows=$history; TNI=$forwardNet; NOPAT=$nopat; Investment=$requiredInvestment; TBorrow=$incrementalDebt; TOwner=$forwardOwner; PVOwner=$pv; PVTerminal=$pvTerminal; PVTax=$pvTax }
}

function Get-Portfolio([int]$corrections,[decimal]$discount=$auditRate,[bool]$noNew=$false,[bool]$freeze=$false,[hashtable]$overrides=@{}) {
    $results=[ordered]@{}
    $weighted = 0d
    foreach ($id in 'A','B','C','D','E','F') {
        $case = Invoke-AuditCase $id $discount $corrections $noNew $freeze $overrides
        $results[$id]=$case
        $weighted += $case.Price*$probabilities[$id]
    }
    @{ Results=$results; Weighted=$weighted }
}

if ([decimal]::Round(100d/(1.1d*1.1d),2) -ne 82.64d) { throw 'Known decimal check failed' }
if ((Sum-Decimal $probabilities.Values) -ne 1d -or $auditRate -ne $riskFree+$equityPremium -or $auditShares -ne $shares) { throw 'Inputs failed' }
$original = Get-Portfolio 0
$c1 = Get-Portfolio 1
$c2 = Get-Portfolio 3
$c3 = Get-Portfolio 7
$c4 = Get-Portfolio 15
$corrected = Get-Portfolio 31
$lower = Get-Portfolio 31 ($auditRate-0.01d)
$upper = Get-Portfolio 31 ($auditRate+0.01d)
$unfunded = Get-Portfolio 31 $auditRate $true
$held = Get-Portfolio 31 $auditRate $false $true
$paLow = Invoke-AuditCase E $auditRate 31 $false $false @{ PARoyalty=0.12d }
$paHigh = Invoke-AuditCase E $auditRate 31 $false $false @{ PARoyalty=0.25d }
if ($CheckOriginal) {
    foreach ($row in Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')) {
        $delta = ([decimal]$row.Value)-$original.Results[$row.ID].Price
        if ([math]::Abs($delta) -gt 0.00000001d) { throw "Independent valuation failed to replicate $($row.ID): $delta" }
    }
    foreach ($id in 'A','B','C','D','E') {
        $originalRows = @(Import-Csv (Join-Path $PSScriptRoot "02-model-$id-schedule.csv"))
        for ($i=0; $i -lt 10; $i++) {
            foreach ($field in 'Revenue','Interest','NI','Owner','PV','Capital','Debt','Equity','WC','Capex','COGS','NOL') {
                $delta = [decimal]$originalRows[$i].$field-$original.Results[$id].Rows[$i].$field
                if ([math]::Abs($delta) -gt 0.00000001d) { throw "Independent row failed to replicate $id $i $field`: $delta" }
            }
        }
    }
}
$outputRows = foreach ($id in $probabilities.Keys) {
    $v = $corrected.Results[$id]
    $o = $original.Results[$id]
    [pscustomobject][ordered]@{ ID=$id; Name=$names[$id]; Probability=$probabilities[$id]; Original=$o.Price; AfterCogs=$c1.Results[$id].Price; AfterTiming=$c2.Results[$id].Price; AfterRecordati=$c4.Results[$id].Price; Final=$v.Price;
        Raw=$v.Raw; Minus100=$lower.Results[$id].Price; Plus100=$upper.Results[$id].Price; NoNew=$unfunded.Results[$id].Price; PreFade=$held.Results[$id].Price;
        PVExplicit=$v.PVOwner; PVTerminal=$v.PVTerminal; PVNol=$v.PVTax; TNI=$v.TNI; NOPAT=$v.NOPAT; TInvestment=$v.Investment; TBorrow=$v.TBorrow; TOwner=$v.TOwner }
}
if ($WriteSchedules) {
    $outputRows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
    foreach ($id in 'A','B','C','D','E') { $corrected.Results[$id].Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv") }
}
$printWeighted = 0d
foreach ($row in $outputRows) { $printWeighted += $row.Probability*[decimal]::Round($row.Final,2) }
if ([math]::Abs($printWeighted-$corrected.Weighted) -gt 0.0050000001d) { throw 'Printed values differ by more than one half cent before rounding' }
"Rates: Treasury $auditTreasury, ERP $auditErp, r $auditRate, shares $auditShares, opening book L $auditBookLeverage"
"Weighted original $($original.Weighted); COGS $($c1.Weighted); timing $($c2.Weighted); capex independence $($c3.Weighted); Recordati $($c4.Weighted); oncology calendar $($corrected.Weighted); from printed prices $printWeighted"
"Corrections: COGS $($c1.Weighted-$original.Weighted); timing $($c2.Weighted-$c1.Weighted); capex independence $($c3.Weighted-$c2.Weighted); Recordati $($c4.Weighted-$c3.Weighted); oncology calendar $($corrected.Weighted-$c4.Weighted)"
"E royalty endpoint values at 12% and 25%: $($paLow.Price) / $($paHigh.Price)"
$outputRows | Format-Table ID,@{L='Original';E={'{0:F6}' -f $_.Original}},@{L='COGS';E={'{0:F6}' -f $_.AfterCogs}},@{L='Final';E={'{0:F6}' -f $_.Final}},@{L='Minus100';E={'{0:F2}' -f $_.Minus100}},@{L='Plus100';E={'{0:F2}' -f $_.Plus100}},@{L='NoNew';E={'{0:F2}' -f $_.NoNew}},@{L='PreFade';E={'{0:F2}' -f $_.PreFade}} -AutoSize
if ($WriteSchedules) {
    $invariant = [cultureinfo]::InvariantCulture
    $output = '[' + "`r`n" + (($outputRows | ForEach-Object {
        $jsonName = ConvertTo-Json -InputObject $_.Name -Compress
        '  {"name": ' + $jsonName + ', "probability": ' + $_.Probability.ToString('0.00',$invariant) + ', "fair_value": ' + $_.Final.ToString('0.00',$invariant) + '}'
    }) -join ",`r`n") + "`r`n]"
    $parsedResult = ConvertFrom-Json -InputObject $output
    $parsed = @($parsedResult)
    if ($parsed.Count -ne $outputRows.Count) { throw 'JSON entries failed' }
    for ($i=0; $i -lt $parsed.Count; $i++) {
        if (@($parsed[$i].PSObject.Properties.Name).Count -ne 3 -or $parsed[$i].name -ne $outputRows[$i].Name -or [decimal]$parsed[$i].probability -ne $outputRows[$i].Probability -or [decimal]$parsed[$i].fair_value -ne [decimal]::Round($outputRows[$i].Final,2)) { throw 'JSON validation failed' }
    }
    $jsonWeighted = 0d
    foreach ($item in $parsed) { $jsonWeighted += [decimal]$item.probability*[decimal]$item.fair_value }
    if ($jsonWeighted -ne $printWeighted -or [math]::Abs((Sum-Decimal $parsed.probability)-1d) -gt 0.000000001d) { throw 'JSON portfolio check failed' }
    "Final weighted fair value from the validated JSON: $('{0:F2}' -f $jsonWeighted)"
    $output | Set-Content -Encoding ASCII -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json')
}
