$ErrorActionPreference = 'Stop'

# Published comparison values per Class A common share, plus unfloored values for C and D.
$published = [ordered]@{
    A=@{Name='Convergence Takes Hold'; Probability=0.20d; Value=616.21d; Raw=616.21d}
    B=@{Name='Local Scale Holds'; Probability=0.45d; Value=377.79d; Raw=377.79d}
    C=@{Name='Access Commoditizes'; Probability=0.30d; Value=0.00d; Raw=-92.41d}
    D=@{Name='Debt Restructuring'; Probability=0.05d; Value=0.00d; Raw=-66.31d}
}
[decimal[]]$publishedEffects = @(0.07d,0.02d,0.01d,-1.49d,0d,0d,0.24d,0d,-3.06d)
$publishedSensitivities = [ordered]@{
    A=@(727.09d,532.79d,532.91d,591.04d)
    B=@(443.63d,329.96d,330.51d,366.84d)
    C=@(-114.52d,-75.83d,-92.41d,-37.95d)
    D=@(-68.80d,-63.94d,-66.31d,-66.31d)
}
[decimal]$valuationTreasury = 0.0493
[decimal]$valuationPremium = 0.0441
[decimal]$preferredOctoberCommonParent = 0.43750001d*7.2d
[decimal]$preferredOctoberCox = 48
[decimal]$observedRevolverRate = 0.0398d+0.0125d
[decimal]$tolerance = 0.000001
[decimal]$reportedWeighted = 293.25

function Assert-Amount([string]$description,[decimal]$actual,[decimal]$expected,[decimal]$limit=$tolerance) {
    if ([Math]::Abs($actual-$expected) -gt $limit) {
        throw "$description expected $expected and recomputed $actual."
    }
}
function Price-Factor([decimal]$annual, [int]$years) {
    [decimal]$result = 1
    for ($n=0; $n -lt $years; $n++) { $result *= 1d+$annual }
    $result
}
function Cumulative-Factor([decimal[]]$basisPoints,[int]$years,[decimal]$adjustment=0d) {
    [decimal]$result = 1
    for ($n=0; $n -lt $years; $n++) { $result *= 1d+($basisPoints[$n]+$adjustment)/10000d }
    $result
}
function Close-Cents([decimal]$amount) { [Math]::Round($amount,2,[MidpointRounding]::AwayFromZero) }
Assert-Amount 'Known $121 discount' (121d/(Price-Factor 0.10d 2)) 100d 0d

# Recompute the refuted model from the shared driver manifest and verify outputs with a separate ledger.
. "$PSScriptRoot/04-refute-rebuild.ps1" | Out-Null
$fresh = $stages[-1].Results
Assert-Amount 'Discount rate' $rate ($valuationTreasury+$valuationPremium) 0d
Assert-Amount 'Economic denominator' $shares (177.382160d-12.567840d) 0d
Assert-Amount 'Debt share' $leverageShare (109495d/140653d)
Assert-Amount 'Revolver observation' $openingRevolverRate $observedRevolverRate 0d
Assert-Amount 'October parent distribution, reporting precision' $parentOctober ([Math]::Round($preferredOctoberCommonParent,2)) 0d
Assert-Amount 'October Cox distribution proxy' $coxOctober $preferredOctoberCox 0d

# Rebuild baseline from reopened reported and comparable figures.
[decimal]$historyRevenue = 54774d+42045d-41173d
[decimal]$historyEBIT = 12908d+2745d-9647d
[decimal]$historyFCF = (16077d+12256d-12316d)-(11659d+8753d-8324d)+(586d-488d-239d)
[decimal]$historyComparableRevenue = 16744d+16669d+16546d+16505d
[decimal]$filedQ4Capex = 13000d-(9924d-70d)+80d
Assert-Amount 'Reported trailing revenue' $historyRevenue 55646d 0d
Assert-Amount 'Reported trailing EBIT' $historyEBIT 6006d 0d
Assert-Amount 'Reported trailing issuer FCF' $historyFCF 3788d 0d
Assert-Amount 'Combined trailing revenue' $historyComparableRevenue 66464d 0d
Assert-Amount 'Working Q4 capex' $q4Capex $filedQ4Capex 0d

[decimal]$q4RevenueCheck = $q4B2BOther[0]+$q4B2BOther[1]+$q4B2BOther[2]+$q4B2BOther[3]+$q4B2BOther[4]
[decimal[]]$price4 = @(0,0,0,0)
[decimal[]]$q4ByProduct = @(0,0,0,0,0,0,0,0,0)
for ($j=0; $j -lt 4; $j++) {
    $q4ByProduct[$j] = $q3Product[$j]*$q4PriceAdj[$j]*($q3Units[$j]+$decUnits[$j])/($q2Units[$j]+$q3Units[$j])
    $q4RevenueCheck += $q4ByProduct[$j]
    $price4[$j] = 2d*$q3Product[$j]*$q4PriceAdj[$j]/(3d*($q2Units[$j]+$q3Units[$j]))
}
for ($j=4; $j -lt 9; $j++) { $q4ByProduct[$j] = $q4B2BOther[$j-4] }
Assert-Amount 'Q4 revenue from customers and prices' $decemberRevenue $q4RevenueCheck
[decimal]$q4EbitCheck = $q4RevenueCheck-(Sum-Decimal $q4Costs)-$q4TangibleDA-$q4CustomerDA-1696d*0.0486d/4d
[decimal]$q4InterestCheck = (108574d*0.053d+1897d*0.055d)/4d
[decimal]$stub = ($q4EbitCheck-$q4InterestCheck-$stubCashTax+$q4TangibleDA+$q4CustomerDA-$filedQ4Capex-$stubNetWorkingInvestment-$stubStrategicSpend)*2d/3d-51.15d
[decimal]$retiredPrincipal = 1274d+917d+528d
[decimal]$retiredCoupon = 1274d*0.0385d+917d*0.0395d+528d*0.037d
[decimal]$tenderCashCheck = 1274d*0.54371d+917d*0.54883d+528d*0.57670d+25d
[decimal]$revolverCheck = 550d-573d-$stub+$tenderCashCheck
[decimal]$totalDebtOpening = 108574d-$retiredPrincipal+$revolverCheck+1897d
Assert-Amount 'P0 tender and interest/fee estimate' $tenderCash $tenderCashCheck
Assert-Amount 'P0 cash earned' $fresh.B.StubCash $stub
Assert-Amount 'P0 financing' $fresh.B.OpeningDebt $totalDebtOpening
[decimal]$termLoanB4Bullet = 1945d-16d*5d
[decimal]$termLoanB5Bullet = 2456d-20d*6.25d
Assert-Amount 'December 2030 bullet' $decemberB4 $termLoanB4Bullet 0d
Assert-Amount 'December 2031 bullet' $decemberB5 $termLoanB5Bullet 0d
[decimal[]]$checkMaturities = @(2380d,6516d,7183d,14723d,8917d,8868d,6117d,6001d,2650d,3500d)

function Get-ReviewProducts($assumption,[int]$year) {
    $volumePaths = @($assumption.InternetVol,$assumption.MobileVol,$assumption.VideoVol,$assumption.VoiceVol)
    $pricePaths = @($assumption.InternetPrice,$assumption.MobilePrice,$assumption.VideoPrice)
    [decimal[]]$product = [decimal[]]::new(9)
    [decimal]$avgMobile = 0
    for ($j=0; $j -lt 4; $j++) {
        [decimal]$volume = $decUnits[$j]*(Cumulative-Factor $volumePaths[$j] ($year-1))
        [decimal]$meanVolume = $volume*(1d+$volumePaths[$j][$year-1]/20000d)
        [decimal]$priceFactor = Price-Factor 0.02d $year
        if ($j -lt 3) { $priceFactor = Cumulative-Factor $pricePaths[$j] $year }
        $product[$j] = 12d*$meanVolume*$price4[$j]*$priceFactor
        if ($j -eq 1) { $avgMobile = $meanVolume }
    }
    $product[4] = 4d*$q3Product[4]*(Cumulative-Factor $assumption.SmallGrowth $year)
    $product[5] = 4d*$q3Product[5]*(Cumulative-Factor $assumption.BusinessGrowth $year)
    $product[6] = 4d*$q3Product[6]*(Cumulative-Factor $assumption.BusinessGrowth $year (-40d))
    $product[7] = $baselineAds*(Price-Factor $adsCoreGrowth $year)+$electionIncrement[$year-1]
    [decimal]$refMobile = ($q2Units[1]+$q3Units[1])/2d
    $product[8] = 4d*$q3Product[8]*((1d-$equipmentRevenueShare)*(Price-Factor $otherCoreGrowth $year)+$equipmentRevenueShare*[Math]::Min(1.85d,$avgMobile/$refMobile))-$ruralSubsidyRunoff[$year-1]
    $product
}

function Check-OperatingOutcome([string]$id) {
    $run = $fresh[$id]
    $driver = $cases[$id]
    [decimal[]]$priorFiscalProduct = $q4ByProduct | ForEach-Object { 4d*$_ }
    [decimal]$lastWorkingCapital = $openingTrade+$openingDevice
    [decimal]$lastDebt = $totalDebtOpening
    [decimal]$lastCommon = $minimumCash+$openingPPE+$openingCustomer+$goodwillFranchises+$lastWorkingCapital+$openingOther-$openingDTL-$lastDebt-$constantClaims
    [decimal]$fundedPresent = 0
    [decimal]$compound = 1
    [decimal]$legacyPrincipal = 108574d-$retiredPrincipal
    [decimal]$legacyCoupon = 108574d*0.053d-$retiredCoupon
    [decimal]$replacementBalance = $revolverCheck
    [decimal]$replacementCoupon = $revolverCheck*$observedRevolverRate
    [decimal]$priorPPE = $openingPPE
    [decimal]$priorCustomer = $openingCustomer
    [decimal]$priorOther = $openingOther
    [decimal]$priorDTL = $openingDTL
    [decimal]$oldDevice = $openingDevice
    for ($year=1; $year -le 10; $year++) {
        $row = $run.Rows[$year-1]
        if ($row.P -ne $year -or $row.Date -ne $valuationDate.AddYears($year).ToString('yyyy-MM-dd')) {
            throw "Payment date mismatch in $id period $year."
        }
        [decimal[]]$fiscalProduct = Get-ReviewProducts $driver $year
        for ($j=0; $j -lt 9; $j++) {
            Assert-Amount "$id sales product $j year $year" $row.Sales[$j] ($priorFiscalProduct[$j]/12d+$fiscalProduct[$j]*11d/12d)
        }
        $priorFiscalProduct = $fiscalProduct
        [decimal]$expectedDAndA = $priorPPE*$ppeDepRate+$priorCustomer-$row.Customer
        [decimal]$expectedDeviceInterest = $sep.EIPFunding*$deviceRate*$oldDevice/$openingDevice
        [decimal]$expectedInterest = $legacyCoupon+$replacementCoupon+1897d*0.055d
        Assert-Amount "$id opening interest $year" $row.Interest $expectedInterest
        Assert-Amount "$id P&L depreciation and amortization $year" $row.DA $expectedDAndA
        Assert-Amount "$id EIP interest $year" $row.DeviceInterest $expectedDeviceInterest
        Assert-Amount "$id interest-inclusive EBIT $year" $row.EBIT ($row.Revenue-(Sum-Decimal $row.Costs)-$expectedDAndA-$expectedDeviceInterest)
        [decimal]$preFinancingEBIT = $row.EBIT+$expectedDeviceInterest
        [decimal]$businessInterest = $expectedInterest+$expectedDeviceInterest
        [decimal]$interestAllowed = [Math]::Min($businessInterest,[Math]::Max(0d,0.30d*($preFinancingEBIT+$expectedDAndA)))
        [decimal]$taxableIncome = $preFinancingEBIT-$interestAllowed
        [decimal]$currentTax = [Math]::Max(0d,$taxableIncome*$cashTaxRates[$year-1]-$carryforwardCashUse[$year-1])
        [decimal]$bookTax = [Math]::Max(0d,$taxableIncome)*0.235d
        [decimal]$income = $row.EBIT-$expectedInterest-$bookTax-425.1d
        [decimal]$investment = $row.Capex-$expectedDAndA+$row.WC-$lastWorkingCapital+$row.Other-$bookTax+$currentTax
        Assert-Amount "$id book tax $year" $row.Tax $bookTax
        Assert-Amount "$id cash tax $year" $row.CashTax $currentTax
        Assert-Amount "$id common earnings $year" $row.NI $income
        Assert-Amount "$id net reinvestment $year" $row.NetInvestment $investment
        [decimal]$beforeBorrowing = $income-$investment
        [decimal]$ebitda = $row.EBIT+$expectedDAndA+$row.Costs[6]+$row.Costs[7]+$expectedDeviceInterest
        [decimal]$room = $driver.DebtCeiling[$year-1]*$ebitda-($lastDebt-1897d-550d)
        [decimal]$permitted = $room
        if ($room -lt 0d) { $permitted = [Math]::Max($room,-0.80d*[Math]::Max(0d,$beforeBorrowing)) }
        [decimal]$borrow = [Math]::Min($leverageShare*$investment,$permitted)
        Assert-Amount "$id incremental debt $year" $row.Borrowing $borrow
        [decimal]$owner = $beforeBorrowing+$borrow
        Assert-Amount "$id owner cash $year" $row.FCFE $owner
        $compound *= 1d+$rate
        Assert-Amount "$id end discount $year" $row.Discount (1d/$compound)
        $fundedPresent += $owner/$compound

        [decimal]$maturity = $checkMaturities[$year-1]
        [decimal]$removedCoupon = $calendarCoupons[$year-1]-$decemberCoupon[$year-1]
        if ($year -gt 1) { $removedCoupon += $decemberCoupon[$year-2] }
        $legacyPrincipal -= $maturity
        $legacyCoupon -= $removedCoupon
        Assert-Amount "$id principal refinanced $year" $row.Refinance $maturity
        [decimal]$paydown = [Math]::Max(0d,-$borrow)
        if ($year -eq 1) {
            [decimal]$openingDrawRepaid = [Math]::Min($revolverCheck,$paydown)
            $replacementBalance -= $openingDrawRepaid
            $replacementCoupon -= $observedRevolverRate*$openingDrawRepaid
            $paydown -= $openingDrawRepaid
        }
        [decimal]$newFunds = $maturity+[Math]::Max(0d,$borrow)
        [decimal]$grossReplacement = $replacementBalance+$newFunds
        [decimal]$afterPaydown = $grossReplacement-$paydown
        if ($afterPaydown -ge 0d) {
            $replacementCoupon = ($replacementCoupon+$driver.Refinancing[$year-1]*$newFunds)*$afterPaydown/$grossReplacement
            $replacementBalance = $afterPaydown
        } else {
            $legacyCoupon *= ($legacyPrincipal+$afterPaydown)/$legacyPrincipal
            $legacyPrincipal += $afterPaydown
            $replacementCoupon = 0d
            $replacementBalance = 0d
        }
        Assert-Amount "$id ending debt $year" $row.Debt ($legacyPrincipal+$replacementBalance+1897d)
        Assert-Amount "$id debt cash bridge $year" $row.Debt ($lastDebt+$borrow)
        Assert-Amount "$id plant and amortizable assets roll $year" ($row.PPE+$row.Customer) ($priorPPE+$priorCustomer+$row.Capex-$expectedDAndA)
        Assert-Amount "$id other assets roll $year" $row.OtherAsset ($priorOther+$row.Other)
        Assert-Amount "$id deferred tax roll $year" $row.DTL ($priorDTL+$bookTax-$currentTax)
        Assert-Amount "$id common roll $year" $row.Common ($lastCommon+$income-$owner)
        Assert-Amount "$id operating balance sheet $year" ($minimumCash+$row.PPE+$row.Customer+$goodwillFranchises+$row.WC+$row.OtherAsset-$row.DTL) ($row.Debt+$constantClaims+$row.Common)
        $lastCommon = $row.Common
        $lastWorkingCapital = $row.WC
        $lastDebt = $row.Debt
        $priorPPE = $row.PPE
        $priorCustomer = $row.Customer
        $priorOther = $row.OtherAsset
        $priorDTL = $row.DTL
        $oldDevice = $row.Device
    }
    $end = $run.Rows[-1]
    [decimal]$growth = $driver.G
    [decimal]$newReturn = $driver.R
    if ($newReturn -eq 0d) { $newReturn = $rate }
    [decimal]$ebit = $end.EBIT*(1d+$growth)
    [decimal]$nopat = $ebit*0.765d
    [decimal]$invest = $nopat*$growth/$newReturn
    [decimal]$financing = $leverageShare*$invest
    if ($id -eq 'C') {
        [decimal]$terminalDebtRoom = 4.25d*$end.EBITDA*(1d+$growth)-($end.Debt-1897d-550d)
        Assert-Amount 'C terminal underwriting headroom' $run.Headroom11 $terminalDebtRoom
        if ($terminalDebtRoom -ge 0d) { throw 'C terminal underwriting no longer binds.' }
        $financing = 0d
    }
    [decimal]$interest = $legacyCoupon+$replacementCoupon+1897d*0.055d
    [decimal]$opInterest = $end.DeviceInterest*(1d+$growth)
    [decimal]$taxableTerminal = $ebit+$opInterest-[Math]::Min($interest+$opInterest,0.30d*($ebit+$opInterest+$end.DA*(1d+$growth)))
    [decimal]$incomeBeforeCox = $ebit-$interest-[Math]::Max(0d,$taxableTerminal)*0.235d-12.6d
    [decimal]$enteringYield = $rate-$growth
    [decimal]$conversion = (12.567840d/177.382160d)*($incomeBeforeCox-$invest+$financing)
    [decimal]$preferredCost = 412.5d
    if ($conversion -gt [Math]::Max(6000d*$enteringYield,412.5d)) { $preferredCost = $conversion }
    [decimal]$terminalCash = $incomeBeforeCox-$preferredCost-$invest+$financing
    [decimal]$terminal = $terminalCash/$enteringYield
    [decimal]$rawValue = ($fundedPresent+$terminal/$compound+94d)/164.814320d
    Assert-Amount "$id terminal interest" $run.Interest11 $interest
    Assert-Amount "$id terminal investment" $run.NetInvestment11 $invest
    Assert-Amount "$id terminal financing" $run.Borrowing11 $financing
    Assert-Amount "$id terminal cash" $run.FCFE11 $terminalCash
    Assert-Amount "$id terminal value" $run.FutureValue $terminal
    Assert-Amount "$id explicit PV" $run.PVFlows $fundedPresent
    Assert-Amount "$id raw value" $run.Raw $rawValue
    [pscustomobject]@{ID=$id; Raw=$rawValue; Value=[Math]::Max(0d,$rawValue); PV=$fundedPresent; TerminalPV=$terminal/$compound}
}

$independent = [ordered]@{}
foreach ($id in $cases.Keys) { $independent[$id] = Check-OperatingOutcome $id }
$distressBase = $fresh.C.Rows[3]
[decimal]$distressEVCheck = $distressBase.EBITDA*0.75d*15400d/2493d
[decimal]$residual = $distressEVCheck+94d-$distressBase.Debt-8022d-1200d
[decimal]$dRaw = $residual/(Price-Factor $rate 4)/164.814320d
Assert-Amount 'D present value using P4 recovery' $fresh.D.Raw $dRaw
$independent.D = [pscustomobject]@{ID='D';Raw=$dRaw;Value=[Math]::Max(0d,$dRaw);PV=$null;TerminalPV=$null}

# Cross-check the signed weighted effect of every numeric Refute finding.
for ($n=1; $n -lt $stages.Count; $n++) {
    Assert-Amount "R$n printed weighted impact" (Close-Cents ($stages[$n].Weighted-$stages[$n-1].Weighted)) $publishedEffects[$n-1] 0d
}

# Verify every Refute change-log row against its successive rerun.
$priorReport = Join-Path (Split-Path $PSScriptRoot -Parent) '04-refute.md'
$minusSign = [char]0x2212
$numberPattern = '[-\u2212]?\$[0-9,.]+'
$refuteLogPattern = '^\| R([1-9]) \| ([A-D]) \| ([\d.]+) \u2192 ([\d.]+) \| (.+) \|'
$checkedLogRows = 0
foreach ($line in (Get-Content -LiteralPath $priorReport -Encoding utf8)) {
    if ($line -notmatch $refuteLogPattern) { continue }
    $revision = [int]$Matches[1]
    $id = $Matches[2]
    Assert-Amount "R$revision $id probability before" ([decimal]$Matches[3]) $published[$id].Probability 0d
    Assert-Amount "R$revision $id probability after" ([decimal]$Matches[4]) $published[$id].Probability 0d
    $values = [regex]::Matches($Matches[5],$numberPattern)
    if ($values.Count -ne 2) { throw "R$revision $id unparseable change log." }
    for ($endpoint=0; $endpoint -lt 2; $endpoint++) {
        [decimal]$recorded = $values[$endpoint].Value.Replace('$','').Replace($minusSign,[char]'-').Replace(',','')
        [decimal]$expected = $stages[$revision-1+$endpoint].Results[$id].Raw
        Assert-Amount "R$revision $id change log endpoint $endpoint" $recorded (Close-Cents $expected) 0d
    }
    $checkedLogRows++
}
if ($checkedLogRows -ne 25) { throw "Expected 25 log rows but verified $checkedLogRows." }

[decimal]$sumProbability = 0
[decimal]$weightedDisplayed = 0
[decimal]$weightedUnrounded = 0
$outputLines = @()
$sensitivityKeys = @('Minus','Plus','NoBorrow','PreFade')
$invariant = [System.Globalization.CultureInfo]::InvariantCulture
foreach ($id in $published.Keys) {
    $record = $published[$id]
    $result = $independent[$id]
    if ([string]::IsNullOrWhiteSpace($record.Name) -or [string]::IsNullOrWhiteSpace($id)) { throw 'Missing outcome label.' }
    Assert-Amount "$id printed fair value" (Close-Cents $result.Value) $record.Value 0d
    Assert-Amount "$id printed raw value" (Close-Cents $result.Raw) $record.Raw 0d
    Assert-Amount "$id probability" $weights[$id] $record.Probability 0d
    if ($record.Probability % 0.05d -ne 0d) { throw "Off-step probability for $id." }
    for ($n=0; $n -lt 4; $n++) {
        [decimal]$s = $sensitivity[$id][$sensitivityKeys[$n]].Raw
        Assert-Amount "$id sensitivity $n" (Close-Cents $s) $publishedSensitivities[$id][$n] 0d
    }
    $sumProbability += $record.Probability
    $weightedDisplayed += $record.Probability*$record.Value
    $weightedUnrounded += $record.Probability*$result.Value
    $nameJson = ConvertTo-Json -InputObject $record.Name -Compress
    $probabilityJson = $record.Probability.ToString('F2',$invariant)
    $valueJson = $record.Value.ToString('F2',$invariant)
    $outputLines += '  {"name": '+$nameJson+', "probability": '+$probabilityJson+', "fair_value": '+$valueJson+'}'
}
Assert-Amount 'Probability total' $sumProbability 1d 0.000000001d
Assert-Amount 'Printed weighted value to the cent' (Close-Cents $weightedDisplayed) $reportedWeighted 0d
Assert-Amount 'Unrounded weighted value' $weightedUnrounded $stages[-1].Weighted
$outcomeJson = "["+[Environment]::NewLine+($outputLines -join (','+[Environment]::NewLine))+[Environment]::NewLine+"]"
$parsed = $outcomeJson | ConvertFrom-Json
if ($parsed.Count -ne $published.Count) { throw 'JSON outcome count mismatch.' }
for ($n=0; $n -lt $parsed.Count; $n++) {
    $object = $parsed[$n]
    $publishedRow = @($published.Values)[$n]
    if (($object.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $object.name -ne $publishedRow.Name -or $object.probability -is [string] -or $object.fair_value -is [string]) {
        throw "Invalid JSON form or name for outcome $n."
    }
    Assert-Amount "JSON probability $n" ([decimal]$object.probability) $publishedRow.Probability 0d
    Assert-Amount "JSON value $n" ([decimal]$object.fair_value) $publishedRow.Value 0d
}

# Two adopted Compare reconciliations affect presentation only, and satellite is a qualitative condition.
Assert-Amount 'C1 grossed-up combined revenue change' ((16505d+286d)/(16764d+106d)-1d) (-0.004682868999d)
Assert-Amount 'C1 grossed-up programming cost change' (-271d+286d-106d) (-91d) 0d
Assert-Amount 'C2 FY2025 standardized FCF' (16077d-11659d) 4418d 0d
Assert-Amount 'C2 FY2025 company-defined FCF' (16077d-11659d+586d) 5004d 0d
Assert-Amount 'C2 trailing standardized FCF' (16017d-12088d) 3929d 0d
Assert-Amount 'C2 trailing company-defined FCF' (16017d-12088d-141d) 3788d 0d
$comparisonReport = Join-Path (Split-Path $PSScriptRoot -Parent) '05-compare.md'
$appliedComparisonRows = @(Get-Content -LiteralPath $comparisonReport -Encoding utf8 | Where-Object { $_ -match '^\| C[1-3] \| A\u2013C,' })
if ($appliedComparisonRows.Count -ne 3) { throw 'Compare change log incomplete.' }
foreach ($row in $appliedComparisonRows) {
    if ($row -notmatch '0\.20 / 0\.45 / 0\.30 \u2192 0\.20 / 0\.45 / 0\.30' -or
        $row -notmatch '\$616\.21 / \$377\.79 / \$0\.00 \u2192 \$616\.21 / \$377\.79 / \$0\.00') {
        throw "Compare impact mismatch: $row"
    }
}

# R8 keeps the base intact and uses shocked R=r in C's explicit capex convergence.
foreach ($name in @('Minus','Plus')) {
    $variant = $sensitivity.C[$name]
    [decimal]$shock = $rate-0.01d
    if ($name -eq 'Plus') { $shock = $rate+0.01d }
    $entry = $variant.Rows[5]
    [decimal]$target = $entry.DA+$cases.C.G*$entry.EBIT*0.765d/$shock-$cases.C.G*$entry.WC-$entry.Other
    [decimal]$rawCapex = ($cases.C.Capex[4]+11d*$cases.C.Capex[5])/12d
    Assert-Amount "R8 C $name return" $variant.R $shock 0d
    Assert-Amount "R8 C $name first fade" $entry.Capex (0.80d*$rawCapex+0.20d*$target)
}

$independent.Values | Format-Table ID,Raw,Value,PV,TerminalPV -AutoSize
"Verified Refute change-log rows: $checkedLogRows"
"Verified Compare change-log rows: $($appliedComparisonRows.Count)"
"Weighted from printed rows before rounding: $weightedDisplayed"
"Weighted from recomputed unrounded outcome values: $weightedUnrounded"
$outcomeJson
