[CmdletBinding()]
param([switch]$AsObject)
$ErrorActionPreference = 'Stop'

# Sources and inputs. Amounts are USD billions, including share count in billions.
# The Model object exposes published drivers. No calculated Model schedules are used.
$original = & "$PSScriptRoot/03-model-owner-cash-flow.ps1" -AsObject -BaseOnly
$valuationDate = [datetime]'2026-12-01'
$discount = .0493d + .0462d
$basicShares = 465847732d + 90277992d
$dilutedShares = ($basicShares + 30e6d + 23e6d*(48d-1.85d)/48d + 4e6d*(48d-1.5495d)/48d)/1e9d
$filedCash = 4.122d
$filedSecurities = .062d
$privateAssets = .356d
$restrictedCash = 2.282d
$filedAR = 4.280d
$filedPrepaids = .937d
$filedAPAndAccruals = 2.928d + 5.641d
$filedAdvances = 2.269d + 7.733d + 2.015d - .100d
$filedPPE = 56.778d
$filedCIP = 9.339d
$filedIntangibles = .233d
$goodwill = 1.101d
$filedOtherAssets = 2.764d
$otherLiabilities = .100d + .319d
$interestPayable = .618d
$filingDebt = 46.873d + .649d
$faceDebt = 47.505d + .649d
$filedEquity = 4.025d
$cashReserve = 3d
$q4Sales = (13d+13.3d)/2 - 8.314d
$decSales = (20d+21d)/24
$octNovNetIncome = .360d - ((1.05d+1.15d)/2)*2/3 - .020d
$octNovCapex = 5d
$octNovPPECharge = 1.55d
$octNovAmortization = .008d
$openingCIP = 9d
$openingCashCycle = $cashReserve + ($filedAR+.4d) + ($filedPrepaids+.1d) - ($filedAPAndAccruals-$interestPayable+.6d) - ($filedAdvances+1.5d)
$openingOwnedInService = $filedPPE+$octNovCapex-$octNovPPECharge-$openingCIP
$openingOther = $filedOtherAssets-$privateAssets-$otherLiabilities-.332d+.25d
$openingLeaseNet = .19d
$openingEquipmentAges = @(@(2.50d,.05d),@(4.25d,.20d),@(5.50d,.75d))
$openingSiteLife = 8.50d
$openingEquipmentFraction = .84d
$renewalUplift = @(.15d,.40d,.50d,.30d,.10d,0d,0d,0d,0d,0d)
$siteCostReduction = @(0d,.002d,.004d,.006d,.008d,.010d,.012d,.012d,.012d,.012d)
$cipRatios = @(.20d,.17d,.15d,.12d,.10d,.09d,.085d,.08d,.08d,.08d)
$intangibleCharges = @(.046d,.043d,.043d,.023d,.012d,.010d,.008d,.006d,.004d,0d)
$normalTax = .24d
$federalTax = .21d
$domestic = .89d
$federalLosses = 4.3d
$federalCredits = .063d
$equipmentBasisGap = 1.330d/($federalTax*(30.557d-9.376d))
$cipInterestRate = .03d
$history = [ordered]@{
    Revenue=@(5.131d,8.314d,3.559d); EBIT=@(-.046d,.014d,.044d); NI=@(-1.167d,-2.075d,-.715d)
    DA=@(2.454d,4.429d,1.633d); Capex=@(10.309d,23.558d,6.249d); SBC=@(.630d,.478d,.473d)
    AR=@(-2.749d,-1.134d,-1.253d); Prepaids=@(-.784d,-1.053d,-.516d)
    AP=@(.253d,.613d,.333d); Advances=@(4.174d,3.492d,1.402d)
    Acquisitions=@(.108d,0d,.056d); OtherReinvestment=@(.104d,1.177d,.123d)
}
$priorCent = @(93.88d,0d,0d,0d)
$rawComparator = @('Before','AfterR1','AfterR2','AfterR3','Corrected')
$culture = [System.Globalization.CultureInfo]::InvariantCulture

function Check([decimal]$a,[decimal]$b,[string]$what) {
    if ([math]::Abs($a-$b) -gt .000000001d) { throw "$what differs ($a compared with $b)" }
}
function Discount-Divisor([decimal]$rate,[int]$years) {
    $divisor = 1d
    for ($t=0; $t -lt $years; $t++) { $divisor *= 1d+$rate }
    return $divisor
}
function Money([decimal]$number) { return [decimal]::Round($number,2,[MidpointRounding]::AwayFromZero) }
function Dollars([decimal]$number) {
    $sign = ''
    if ($number -lt 0d) { $sign = [string][char]0x2212 }
    return $sign+'$'+[math]::Abs((Money $number)).ToString('F2',$culture)
}
function Cumulative-DA([decimal]$amount,[decimal]$life,[decimal]$age) {
    return [math]::Max(0d,[math]::Min(1d,$age/$life))*$amount
}

Check (121d/(Discount-Divisor .10d 2)) 100d 'Known present value'
$ttm = [ordered]@{}
foreach ($key in $history.Keys) {
    $observations = $history[$key]
    $ttm[$key] = $observations[0]+$observations[1]-$observations[2]
}
$ttm.WCInvestment = -($ttm.AR+$ttm.Prepaids+$ttm.AP+$ttm.Advances)
$filedOperatingCapital = $filingDebt+$filedEquity+$interestPayable-($filedCash+$filedSecurities+$privateAssets-$cashReserve)
$leverage = $filingDebt/$filedOperatingCapital
$excess = $filedCash+$filedSecurities+$privateAssets/2-$cashReserve
$openingIntangibles = $filedIntangibles-$octNovAmortization
$openingInvestedCapital = $openingOwnedInService+$openingCIP+$openingIntangibles+$goodwill+
    $openingCashCycle+$openingOther+$restrictedCash+$openingLeaseNet
$openingDebt = $faceDebt+$openingInvestedCapital-$filedOperatingCapital-$octNovNetIncome
$openingEquity = $openingInvestedCapital-$openingDebt-$interestPayable

# This ledger handles one year's current interest, NOL use and credit use. In the
# continuation it runs in actual dollars so finite tax attributes cannot grow with sales.
function Step-Tax([decimal]$base,[decimal]$current,[decimal]$ceiling,[decimal]$outsideFederal,
    [decimal]$minimum,[bool]$cashBasis,$attributes,[switch]$FiniteTail) {
    $used = [math]::Min($attributes.Interest,[math]::Max(0d,$ceiling-$current))
    $attributes.Interest -= $used
    if (-not $FiniteTail) { $attributes.Interest += [math]::Max(0d,$current-$ceiling) }
    $income = $base-$used
    $lossUsed = [math]::Min($attributes.NOL,.8d*[math]::Max(0d,$income))
    $creditUsed = [math]::Min($attributes.Credit,.75d*$federalTax*[math]::Max(0d,$income-$lossUsed))
    $attributes.NOL -= $lossUsed
    if (-not $FiniteTail) { $attributes.NOL += [math]::Max(0d,-$income) }
    $attributes.Credit -= $creditUsed
    if ($cashBasis) { return $outsideFederal+[math]::Max(0d,($income-$lossUsed)*$federalTax-$creditUsed) }
    return [math]::Max($minimum,($income-$lossUsed)*$normalTax-$creditUsed)
}

function Rebuild($case,[int]$correction,[decimal]$rate,[string]$sensitivity='Base') {
    $annual = @()
    $placements = @()
    $assets = $openingInvestedCapital
    $oldWorking = $openingCashCycle
    $otherAssets = $openingOther
    $oldRestricted = $restrictedCash
    $netLease = $openingLeaseNet
    $netPPE = $openingOwnedInService+$openingCIP
    $oldCIP = $openingCIP
    $intangibles = $openingIntangibles
    $debt = $openingDebt
    $equity = $openingEquity
    $taxPool = @{Interest=0d; NOL=$federalLosses; Credit=$federalCredits}
    $explicitPV = 0d
    $cashBasis = $correction -ge 3
    $netInterest = $correction -ge 4
    $isWorkflow = $case.ID -eq 'A'
    foreach ($period in 1..10) {
        $i = $period-1
        $baseSales = [decimal]$case.Capacity[$i]*[decimal]$case.Yield[$i]
        $priceIncrement = 0d
        if ($case.ID -in @('A','B')) { $priceIncrement = [decimal]$case.Capacity[$i]*$renewalUplift[$i] }
        $capex = [decimal]$case.Capex[$i]
        if ($period -eq 1) {
            $baseSales = $decSales+$baseSales*11/12
            $priceIncrement *= 11d/12
            $capex += 2.45d
        }
        $sales = $baseSales+$priceIncrement
        $rent = [decimal]$case.Rent[$i]*$sales
        if ($correction -ge 2) { $rent = [decimal]$case.Rent[$i]*$baseSales }
        $freeze = $period -gt 7 -and $sensitivity -eq 'PreFade'
        $j = $i
        if ($freeze) { $j=6; $capex=$annual[6].Capex*$sales/$annual[6].Revenue }
        $cip = $capex*$cipRatios[$j]
        $placed = $capex+$oldCIP-$cip
        $placements += $placed
        $openEquipmentDA = 0d
        foreach ($pool in $openingEquipmentAges) {
            $basis = $openingOwnedInService*$openingEquipmentFraction*$pool[1]
            $openEquipmentDA += (Cumulative-DA $basis $pool[0] $period)-(Cumulative-DA $basis $pool[0] $i)
        }
        $openingSiteBasis = $openingOwnedInService*(1d-$openingEquipmentFraction)
        $equipmentDA = $openEquipmentDA
        $siteDA = (Cumulative-DA $openingSiteBasis $openingSiteLife $period)-(Cumulative-DA $openingSiteBasis $openingSiteLife $i)
        for ($v=0; $v -le $i; $v++) {
            $age = $period-$v-.5d
            $equipmentBasis = $placements[$v]*$case.EquipmentShare
            $siteBasis = $placements[$v]-$equipmentBasis
            $equipmentDA += (Cumulative-DA $equipmentBasis $case.EquipmentLife $age)-(Cumulative-DA $equipmentBasis $case.EquipmentLife ($age-1d))
            $siteDA += (Cumulative-DA $siteBasis $case.SiteLife $age)-(Cumulative-DA $siteBasis $case.SiteLife ($age-1d))
        }
        $amortization = [math]::Min($intangibleCharges[$i],$intangibles-.03d)
        $da = $equipmentDA+$siteDA+$amortization
        if ($freeze) {
            $frozenDA = $annual[6].DA*$sales/$annual[6].Revenue
            $equipmentDA = ($frozenDA-$amortization)*$equipmentDA/($da-$amortization)
            $da = $frozenDA
        }
        $ebit = $sales-$rent-$da
        foreach ($expense in @('Site','Platform','RD','Sales','GA','SBC')) { $ebit -= $sales*[decimal]$case[$expense][$i] }
        if ($isWorkflow) { $ebit += $sales*$siteCostReduction[$i] }
        if ($freeze) { $ebit=$annual[6].EBIT*$sales/$annual[6].Revenue }
        $interest = $debt*[decimal]$case.Interest[$i]
        $interestCapitalized = 0d
        if ($netInterest) {
            $interestCapitalized = [math]::Min($interest,$cipInterestRate*(($oldCIP+$cip)/2))
            $interest -= $interestCapitalized
        }
        $interestRoom = [math]::Max(0d,.30d*($ebit+$da))
        $ordinaryBase = $ebit-[math]::Min($interest,$interestRoom)
        $taxBase = $ordinaryBase
        $minimumTax = .002d*$sales
        $taxElsewhere = 0d
        if ($cashBasis) {
            $taxElsewhere = [math]::Max($minimumTax,($ordinaryBase-[math]::Min($taxPool.Interest,[math]::Max(0d,$interestRoom-$interest)))*($normalTax-$federalTax*$domestic))
            # In the published convention the consolidated deduction bank is
            # allocated to U.S. taxable income at the same fraction as income.
            $taxBase = $domestic*($ordinaryBase-$placed*$case.EquipmentShare+$equipmentDA-$openEquipmentDA)+$equipmentBasisGap*$openEquipmentDA
            $taxPool.Interest *= $domestic
            $tax = Step-Tax $taxBase ($interest*$domestic) ($interestRoom*$domestic) $taxElsewhere $minimumTax $true $taxPool
            $taxPool.Interest /= $domestic
        } else {
            $tax = Step-Tax $taxBase $interest $interestRoom 0d $minimumTax $false $taxPool
        }
        $ni = $ebit-$interest-$tax
        $working = [math]::Max($cashReserve,.06d*$sales)+$sales*([decimal]$case.Receivables[$j]+.035d-[decimal]$case.Payables[$j])-[decimal]$case.Advances[$i]
        if ($freeze) { $working = $annual[6].WC*$sales/$annual[6].Revenue }
        $otherAssets += [decimal]$case.Other[$i]
        $currentRestricted = [math]::Max($restrictedCash,.03d*$sales)
        $otherInvestment = [decimal]$case.Other[$i]+$currentRestricted-$oldRestricted-.30d*$netLease
        $netLease *= .70d
        $netPPE += $capex-($da-$amortization)
        $intangibles -= $amortization
        $closingAssets = $netPPE+$intangibles+$working+$otherAssets+$currentRestricted+$netLease+$goodwill
        $investment = $capex-$da+($working-$oldWorking)+$otherInvestment
        Check ($closingAssets-$assets) $investment "$($case.ID) P$period operating capital movement"
        $borrowing = [math]::Max(-$debt,$leverage*$investment)
        if ($sensitivity -eq 'NoNew') { $borrowing = [math]::Min(0d,$borrowing) }
        $ownerCF = $ni+$da-$capex-($working-$oldWorking)-$otherInvestment+$borrowing
        $debt += $borrowing
        $equity += $ni-$ownerCF
        Check ($debt+$equity+$interestPayable) $closingAssets "$($case.ID) P$period balance sheet"
        $explicitPV += $ownerCF/(Discount-Divisor $rate $period)
        $annual += [pscustomobject]@{
            End=$valuationDate.AddYears($period); Revenue=$sales; Rent=$rent; EBIT=$ebit; DA=$da; Capex=$capex; WC=$working
            Tax=$tax; NI=$ni; Interest=$interest; CapitalizedInterest=$interestCapitalized; Invest=$investment; Draw=$borrowing
            OwnerCF=$ownerCF; Capital=$closingAssets; Debt=$debt; Equity=$equity
        }
        $assets=$closingAssets; $oldWorking=$working; $oldRestricted=$currentRestricted; $oldCIP=$cip
    }

    $growth = $case.Growth
    $newCapitalReturn = $rate
    if ($isWorkflow -and $correction -lt 1) { $newCapitalReturn=$case.MoatReturn }
    $sales11 = $sales*(1d+$growth)
    $ebit11 = $ebit*(1d+$growth)
    $da11 = $da*(1d+$growth)
    $nopat = $ebit11*(1d-$normalTax)
    $investment11 = ($growth*$nopat)/$newCapitalReturn
    $operatingNonPPE = $oldWorking+$otherAssets+$oldRestricted+$netLease
    $capex11 = $investment11+$da11-$growth*$operatingNonPPE
    Check ($capex11-$da11+$growth*$operatingNonPPE) $investment11 "$($case.ID) P11 investment"
    $interest11 = $debt*[decimal]$case.Interest[9]
    if ($netInterest) { $interest11-=[math]::Min($interest11,$cipInterestRate*$oldCIP*(1d+$growth/2)) }
    $allowance11 = [math]::Max(0d,.30d*($ebit11+$da11))
    $beforeBonus = $ebit11-[math]::Min($interest11,$allowance11)
    $taxBase11 = $beforeBonus
    $outside11 = 0d
    if ($cashBasis) {
        $taxBase11 = $domestic*($beforeBonus-($capex11-$growth*$oldCIP)*$case.EquipmentShare+$equipmentDA*(1d+$growth))
        $outside11 = [math]::Max(.002d*$sales11,$beforeBonus*($normalTax-$domestic*$federalTax))
        $taxPool.Interest *= $domestic
        $interestForTax = $interest11*$domestic
        $allowance11 *= $domestic
        $recurringTax = $outside11+$federalTax*[math]::Max(0d,$taxBase11)
    } else {
        $interestForTax = $interest11
        $recurringTax = [math]::Max(.002d*$sales11,$normalTax*$taxBase11)
    }
    $tail = 0d
    $scale = 1d
    for ($t=1; $t -le 100 -and $taxPool.NOL+$taxPool.Credit+$taxPool.Interest -gt 0; $t++) {
        $taxAfterAttributes = Step-Tax ($taxBase11*$scale) ($interestForTax*$scale) ($allowance11*$scale) ($outside11*$scale) (.002d*$sales11*$scale) $cashBasis $taxPool -FiniteTail
        $tail += ($recurringTax*$scale-$taxAfterAttributes)/(Discount-Divisor $rate $t)
        $scale *= 1d+$growth
    }
    $draw11 = $investment11*$leverage
    if ($sensitivity -eq 'NoNew') { $draw11 = [math]::Min(0d,$draw11) }
    $normalizedCF11 = $ebit11-$interest11-$recurringTax-$investment11+$draw11
    $terminal = $normalizedCF11/($rate-$growth)+$tail
    $terminalPV = $terminal/(Discount-Divisor $rate 10)
    $raw = ($explicitPV+$terminalPV+$excess)/$dilutedShares
    return [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Annual=$annual; NOPAT11=$nopat; R=$newCapitalReturn
        TerminalInvestment=$investment11; TerminalCash=$normalizedCF11+($rate-$growth)*$tail; Terminal=$terminal
        PVTerminal=$terminalPV; PVExplicit=$explicitPV; Raw=$raw; Value=[math]::Max(0d,$raw); Tail=$tail
    }
}

$proceeds = ($filedPPE-$filedCIP)*.56d+$filedCIP*.30d+$filedAR*.75d+$filedPrepaids*.20d+
    $filedCash+$filedSecurities+$restrictedCash+($filedOtherAssets-$privateAssets)*.25d+$filedIntangibles*.10d+$privateAssets*.45d
$claims = $faceDebt+$filedAPAndAccruals+$filedAdvances*.45d+5d+$otherLiabilities+1.5d
$discountedDeficiency = ($proceeds-$claims)/(Discount-Divisor $discount 2)
$restructuring = [pscustomobject]@{
    ID='D'; Name='Creditor Restructuring'; Probability=.20d; Proceeds=$proceeds; Claims=$claims
    PayoutDate=$valuationDate.AddYears(2); Deficiency=$discountedDeficiency; Raw=$discountedDeficiency/$dilutedShares
    Value=[math]::Max(0d,$discountedDeficiency/$dilutedShares)
}

# The published benchmark enters only after the independent recomputation.
$published = & "$PSScriptRoot/05-refute-independent-valuation.ps1" -AsObject
Check $discount $published.Rate 'Discount rate'
Check $dilutedShares $published.Shares 'Diluted shares'
Check $excess $published.Excess 'Excess assets'
Check $leverage $published.L 'Debt funding share'
Check $openingDebt $published.OpeningDebt 'Opening face debt'
Check $openingInvestedCapital $published.OpeningCapital 'Opening invested capital'
Check $q4Sales $published.Q4Revenue 'Q4 revenue midpoint'
Check $decSales $published.DecRevenue 'December revenue implied by ARR'
Check $ttm.WCInvestment ($published.TTM.WCInvestment/1000) 'Baseline working capital'
Check $restructuring.Raw $published.Corrected.Values[-1].Raw 'D recovery per share'
$path = @()
foreach ($stage in 0..4) {
    $values = @(foreach ($case in $original.Inputs) { Rebuild $case $stage $discount }) + @($restructuring)
    $weighted = 0d
    $comparison = $published.($rawComparator[$stage])
    for ($j=0; $j -lt $values.Count; $j++) {
        $test = $values[$j]
        $old = $comparison.Values[$j]
        Check $test.Raw $old.Raw "$($test.ID) valuation after correction $stage"
        $weighted += $test.Probability*$test.Value
        if ($test.ID -eq 'D') { continue }
        foreach ($line in @('NOPAT11','TerminalInvestment','TerminalCash','Terminal','PVTerminal','PVExplicit')) {
            Check $test.$line $old.$line "$($test.ID) $line after correction $stage"
        }
        for ($y=0; $y -lt 10; $y++) {
            if ($test.Annual[$y].End.ToString('yyyy-MM-dd') -ne $old.Annual[$y].End) { throw 'Timing mismatch' }
            foreach ($line in @('Revenue','Rent','EBIT','DA','Capex','WC','Tax','NI','Interest','CapitalizedInterest','Invest','Draw','OwnerCF','Capital','Debt','Equity')) {
                Check $test.Annual[$y].$line $old.Annual[$y].$line "$($test.ID) P$($y+1) $line after correction $stage"
            }
        }
    }
    $change = 0d
    if ($stage -gt 0) { $change=$weighted-$path[-1].Weighted }
    $path += [pscustomobject]@{Step=$rawComparator[$stage]; Values=$values; Weighted=$weighted; Change=$change}
}

$sensitivities = @(for ($j=0; $j -lt $original.Inputs.Count; $j++) {
    $case = $original.Inputs[$j]
    $tests = [ordered]@{
        Minus=(Rebuild $case 4 ($discount-.01d)); Plus=(Rebuild $case 4 ($discount+.01d))
        NoNew=(Rebuild $case 4 $discount 'NoNew'); PreFade=(Rebuild $case 4 $discount 'PreFade')
    }
    foreach ($name in $tests.Keys) { Check $tests[$name].Raw $published.Sensitivities[$j].$name.Raw "$($case.ID) $name sensitivity" }
    [pscustomobject]@{ID=$case.ID; Minus=$tests.Minus.Raw; Plus=$tests.Plus.Raw; NoNew=$tests.NoNew.Raw; PreFade=$tests.PreFade.Raw}
})

$table = @($path[-1].Values | ForEach-Object {
    [pscustomobject]@{ID=$_.ID; Name=$_.Name; Probability=$_.Probability; Value=(Money $_.Value)}
})
$totalProbability = 0d
$tableWeighted = 0d
$jsonRows = @(for ($i=0; $i -lt $table.Count; $i++) {
    $row = $table[$i]
    if (-not $row.ID -or -not $row.Name -or $null -eq $row.Value -or $row.Probability -le 0d -or $row.Probability -gt 1d) { throw 'Incomplete outcome' }
    $step = .05d
    if ($row.Probability -lt .10d) { $step=.01d }
    Check ($row.Probability % $step) 0d "$($row.ID) probability increment"
    Check $row.Value $priorCent[$i] "$($row.ID) printed value"
    $totalProbability += $row.Probability
    $tableWeighted += $row.Probability*$row.Value
    $jsonName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {"name": ' + $jsonName + ', "probability": ' + $row.Probability.ToString('F2',$culture) + ', "fair_value": ' + $row.Value.ToString('F2',$culture) + '}'
})
Check $totalProbability 1d 'Probability sum'
Check (Money $tableWeighted) (Money $path[-1].Weighted) 'Printed and unrounded weighted value to the cent'

# Cross-check the printed changes and both prior outcome tables, including the
# rounded raw changes recorded for outcomes already at the equity floor.
$refuteText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '../05-refute.md')
$compareText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '../06-compare.md')
$section = $refuteText.Substring($refuteText.IndexOf('## Change log'))
$publishedChanges = @([regex]::Matches($section,'(?m)^\| R[1-5] \| [A-D] \|.*$') | ForEach-Object { $_.Value.Trim() })
$checkedChanges = 0
$arrow = ' '+[string][char]0x2192+' '
foreach ($step in 1..4) {
    foreach ($index in 0..3) {
        $start = $path[$step-1].Values[$index]
        $finish = $path[$step].Values[$index]
        if ((Money $start.Raw) -eq (Money $finish.Raw) -and $start.Probability -eq $finish.Probability) { continue }
        $probabilities = $start.Probability.ToString('F2',$culture)+$arrow+$finish.Probability.ToString('F2',$culture)
        $values = (Dollars $start.Value)+$arrow+(Dollars $finish.Value)
        if ($start.Value -eq 0d -and $finish.Value -eq 0d) { $values += ', unfloored '+(Dollars $start.Raw)+$arrow+(Dollars $finish.Raw) }
        $expected = "| R$step | $($finish.ID) | $probabilities | $values |"
        if ($expected -cnotin $publishedChanges) { throw "Refute change log mismatch: $expected" }
        $checkedChanges++
    }
}
if ($checkedChanges -ne $publishedChanges.Count -or $compareText -match '(?m)^\| C\d+ \| [A-D] \|') { throw 'Unexpected prior change log entry' }
foreach ($row in $table) {
    $probability = $row.Probability.ToString('F2',$culture)
    $currency = Dollars $row.Value
    $expected = "| $($row.ID) | $($row.Name) | $probability | $currency |"
    if (-not $refuteText.Contains($expected) -or -not $compareText.Contains($expected)) { throw "Prior published outcome differs: $expected" }
}

$json = "[`n"+($jsonRows -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $table.Count) { throw 'JSON count differs from outcome table' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $row = $parsed[$i]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $row.name -cne $table[$i].Name) { throw 'JSON schema or name differs from outcome table' }
    Check ([decimal]$row.probability) $table[$i].Probability 'JSON probability'
    Check ([decimal]$row.fair_value) $table[$i].Value 'JSON per-share value'
}
$rentA = $path[1].Values[0].Annual[2].Rent-$path[2].Values[0].Annual[2].Rent
$rentB = $path[1].Values[1].Annual[2].Rent-$path[2].Values[1].Annual[2].Rent
$result = [pscustomobject]@{
    Rate=$discount; Shares=$dilutedShares; ExcessAssets=$excess; L=$leverage; TTM=$ttm; Table=$table
    Path=$path; Restructuring=$restructuring; Sensitivities=$sensitivities; P3RentReliefA=$rentA; P3RentReliefB=$rentB
    ProbabilityTotal=$totalProbability; PrintedWeighted=$tableWeighted; WeightedFairValue=(Money $tableWeighted)
    PriorChangeLogRowsChecked=$checkedChanges; Json=$json
}
if ($AsObject) { $result } else {
    $table | Format-Table -AutoSize
    $path | Select-Object Step,Weighted,Change | Format-Table -AutoSize
    $sensitivities | Format-Table -AutoSize
    $result | Format-List Rate,Shares,ExcessAssets,L,TTM,P3RentReliefA,P3RentReliefB,ProbabilityTotal,PrintedWeighted,WeightedFairValue,PriorChangeLogRowsChecked
    $json
}
