param([string]$OutputDirectory, [hashtable]$Change = @{}, [switch]$SkipRanges)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

if ([decimal]::Round(100d / (1.1d * 1.1d), 6) -ne 82.644628d) {
    throw 'Discount-factor check failed.'
}

function Interpolate($points, [int]$year) {
    if ($year -le 5) { return $points[0] + ($points[1] - $points[0]) * ($year - 1) / 4 }
    $points[1] + ($points[2] - $points[1]) * ($year - 5) / 5
}

function IncomeTax([decimal]$earnings, [decimal]$rate) {
    if ($earnings -gt 0) { return $earnings * $rate }
    return 0d
}

function Add-Up($values) {
    $sum = 0d
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

function Get-Opening($p) {
    $financialDebt = ($balance.Debt - $balance.Warehouse - $balance.DebtHedge + $balance.InterestPayable) * $fx
    $bookInvestments = ($balance.Investments + $balance.RealEstateJv) * $fx
    $sepExcess = $balance.Cash * $fx - $p.MinOpCash
    $netCapital = $financialDebt + ($balance.TotalEquity + $balance.DividendPayable) * $fx - $sepExcess - $bookInvestments
    $wc = ($balance.Receivables + $balance.TaxesReceivable + $balance.Stock + $balance.Contract +
        $balance.AcquisitionCost + $balance.Prepaid - $balance.Payables + $balance.InterestPayable -
        $balance.TaxesPayable - $balance.Advances + $balance.DeviceLong - $balance.Warehouse) * $fx
    $fixed = ($balance.PPE + $balance.Intangible + $balance.Goodwill) * $fx
    $stubCash = ($q4Eb - .100d - $q4Amort - $q4NetInterest) * (1 - $q4TaxRate) -
        $q4Minority + $q4Amort - $q4Capex - $q4Wc
    $cash = $balance.Cash * $fx + $stubCash * $q4Elapsed - $octCashDividendCad * $fx
    $stubInvestment = ($q4Capex - $q4Amort + $q4Wc) * $q4Elapsed
    $opCash = [math]::Min($p.MinOpCash, $cash)
    [pscustomobject]@{
        L=$financialDebt / $netCapital; LatestCapital=$netCapital; LatestDebt=$financialDebt
        Debt=$financialDebt; Fixed=$fixed + ($q4Capex - $q4Amort) * $q4Elapsed
        WC=$wc + $q4Wc * $q4Elapsed; OpCash=$opCash
        Other=$netCapital - $fixed - $wc - $p.MinOpCash
        Nci=$balance.Nci * $fx; Cash=$cash
        Excess=($cash - $opCash) + $bookInvestments * $p.CashSaleFraction
        Capital=$netCapital + $stubInvestment + $opCash - $p.MinOpCash
        StubCash=$stubCash
    }
}

function Get-OperatingPlan([string]$id, [int]$year, $p) {
    $path = $paths[$id]
    # Entrants have fewer retained customer lines, but still have network costs.
    $priceRamp = ($year - 1d) / 9
    $phone = (Interpolate $path[0..2] $year) + ($p.PhoneLinesEnd - 12.10d) * $priceRamp
    $wired = (Interpolate $path[6..8] $year) + ($p.InternetLinesEnd - 3.80d) * $priceRamp
    $phonePrice = (Interpolate $path[3..5] $year) + ($p.PhoneEnd - 43d) * $priceRamp
    $wiredPrice = (Interpolate $path[9..11] $year) + ($p.FixedEnd - 56d) * $priceRamp
    $handsets = (Interpolate $devices $year) * $phone / 10.55d
    $iot = (Interpolate $iotLines $year) * (Interpolate $iotArpu $year) * .012d
    $otherCore = (Interpolate $enterpriseContracts $year) * (Interpolate $enterpriseRevenuePer $year) + (Interpolate $legacyOther $year)
    $ag = Interpolate @(.25d,0d,0d) $year
    $health = Interpolate @(1.17d,0d,0d) $year
    $digital = (Interpolate $digitalVolume $year) * (Interpolate $digitalRate $year)
    $digital += ($p.DigitalEnd - 1.70d) * $priceRamp
    $ai = Interpolate @(.04d,.15d,.30d) $year
    $directPenalty = 0d
    $extraOverhead = 0d
    $ratePremium = 0d
    $extraNetwork = 0d
    $extraWc = 0d
    $extraDa = 0d
    $minority = .032d + .003d * $year
    switch ($id) {
        'B' {
            $phone += ($p.ErosionPhoneLines - 10d) * $priceRamp
            $wired += ($p.ErosionPhoneLines - 10d) * .35d * $priceRamp
            $coreLoss = Interpolate @(0d,.08d,.38d) $year
            if ($year -gt 5) {
                # Displacements happen when the competing footprint opens.
                # After it has cleared the susceptible cohort the losses taper.
                $coreLoss = @(.17d,.25d,.33d,.38d,.38d)[$year-6]
                $phone -= @(.03d,.06d,.08d,.08d,0d)[$year-6]
                if ($year -eq 9) {
                    $phonePrice -= .17d
                    $wiredPrice -= .20d
                }
            }
            $otherCore -= $coreLoss
            $directPenalty = Interpolate @(.002d,.023d,.029d) $year
            $extraOverhead = Interpolate @(0d,.013d,.016d) $year
            $ratePremium = .004d
            $extraNetwork = -.055d
            $extraWc = .060d
        }
        'C' {
            $ai = Interpolate @(.05d,.70d,$p.AiSales) $year
            if ($year -gt 5) {
                $ai = .70d + ($p.AiSales - .70d) * @(.23d,.46d,.68d,.87d,1d)[$year-6]
            }
            $minority += [math]::Max(0d, $ai - .15d) * .035d
        }
        'D' {
            $ag = Interpolate @(.27d,.32d,.40d) $year
            $health = (Interpolate $healthSites $year) * (Interpolate $healthYield $year)
            $health -= Interpolate @(.27d,.10d,.105d) $year
            $health += ($p.RetainedHealthAg - 2.05d) * $priceRamp
            $extraOverhead = .004d
            $ratePremium = .002d
        }
        'E' {
            $iot *= 1.10d
            $otherCore += Interpolate @(1.1d,.90d,.80d) $year
            $handsets *= .94d
            $extraOverhead = Interpolate @(.010d,.002d,(-$p.DealOverheadSaving)) $year
            $directPenalty = .004d
            $extraNetwork = .30d
            $extraDa = .65d
            $extraWc = .19d
            $ratePremium = .004d
        }
        'G' {
            $digital = ((Interpolate @(.91d,.53d,$p.DigitalRunoffYield) $year) * (Interpolate $digitalRate $year)) +
                ($p.DigitalEnd - 1.70d) * $priceRamp * .30d
            $extraOverhead = Interpolate @(.002d,.006d,.003d) $year
            $ratePremium = .002d
        }
    }
    if ($id -ne 'D') {
        # The RBS carve-out is in P1 and the residual exits occur across P2 and P3.
        $health = Interpolate @(1.17d,0d,0d) $year
        if ($year -eq 2) { $health = .64d }
        if ($year -eq 3) { $health = .25d }
        if ($year -ge 4) { $health = 0d }
        if ($year -eq 3) { $ag = .07d }
        if ($year -ge 4) { $ag = 0d }
    }
    # The filed phone ARPU reconciles to the entire observed mobile network
    # revenue. Carve baseline connected devices out before adding their path.
    $phoneSales = $phone * $phonePrice * .012d - $embeddedNetworkIot
    $fixedSales = $wired * $wiredPrice * .012d
    $coreSales = $phoneSales + $fixedSales + $handsets + $iot + $otherCore
    $sales = @($phoneSales,$fixedSales,$handsets,$iot,$otherCore,$ag,$health,$digital,$ai)
    $revenue = Add-Up $sales
    $direct = .171d * $phoneSales + .275d * $fixedSales + .934d * $handsets + .44d * $iot +
        .375d * $otherCore + $directPenalty * ($phoneSales + $fixedSales) + $p.DirectCostShift * $priceRamp * $coreSales
    $overheadRate = (Interpolate @(.249d,.238d,$p.IndirectEnd) $year) + $extraOverhead
    $coreOverhead = $coreSales * $overheadRate + .031d
    $savingsCost = Interpolate @(.13d,.065d,.048d) $year
    $techEb = $coreSales - $direct - $coreOverhead + .12d * $ag - $savingsCost
    $healthEb = $health * (Interpolate @(.147d,.155d,$p.HealthMargin) $year)
    $digitalMargin = Interpolate @(.090d,.115d,.125d) $year
    if ($id -eq 'G') { $digitalMargin = Interpolate @(.065d,.046d,.09d) $year }
    $digitalEb = $digital * $digitalMargin - (Interpolate @(.045d,.029d,.026d) $year)
    $aiEb = $ai * (Interpolate @(.10d,.25d,$p.ComputeMargin) $year)
    $eb = $techEb + $healthEb + $digitalEb + $aiEb
    $coreDep = (Interpolate @(2.30d,2.19d,2.38d) $year) * ($phone + $wired) / (Interpolate @(13.46d,14.50d,15.90d) $year)
    if ($id -eq 'E') { $coreDep = Interpolate @(2.30d,2.19d,2.38d) $year }
    $acqAmort = Interpolate @(.28d,.11d,$p.PurchaseAmortization) $year
    $otherDep = $ongoingDigitalDa * $digital / 1.80d + .07d * $health + .20d * $ai
    $da = $coreDep + $acqAmort + $otherDep + $extraDa
    $mobileCost = (Interpolate @(68d,70d,$p.MobileRenewal) $year) * $phone / 1000
    $fixedCost = (Interpolate @(185d,190d,$p.FixedRenewal) $year) * $wired / 1000
    $lastMileGrowth = (Interpolate @(.100d,.084d,.090d) $year) * 680d / 1000
    $systems = Interpolate @(.390d,.325d,.340d) $year
    $spectrum = Interpolate @(.17d,.145d,.160d) $year
    $rou = Interpolate @(.365d,.330d,.345d) $year
    $otherCapex = .065d * $digital + .09d * $health + .11d * $ag
    $aiCapex = .40d * $ai
    if ($id -eq 'C') {
        $newAiSales = .16d
        if ($year -gt 5) { $newAiSales = ($p.AiSales - .70d) * @(.23d,.23d,.22d,.19d,.13d)[$year-6] }
        $aiCapex = $p.ComputeReplacement * $ai + .90d * $newAiSales + (Interpolate @(.08d,.12d,0d) $year)
    }
    $capex = $mobileCost + $fixedCost + $lastMileGrowth + $systems + $spectrum + $rou + $otherCapex + $aiCapex + $extraNetwork
    $wcTarget = .028d * ($revenue - $handsets) + .19d * $handsets + $extraWc +
        ($p.WcDays - 12d) * $revenue * $priceRamp / 365
    $otherInvestment = Interpolate @(.050d,$p.OtherInvestment,$p.OtherInvestment) $year
    [pscustomobject]@{
        Sales=$sales; Revenue=$revenue; Eb=$eb; Da=$da; Capex=$capex; WcTarget=$wcTarget
        OtherInvestment=$otherInvestment; Minority=$minority
        Rate=(Interpolate @(.049d, (.049d + ($p.DebtRate - .049d) * .65d), $p.DebtRate) $year) + $ratePremium
        Direct=$direct; Indirect=$coreOverhead; TechEb=$techEb; HealthEb=$healthEb
        DigitalEb=$digitalEb; AiEb=$aiEb; Spectrum=$spectrum; Rou=$rou
        MobileCapex=$mobileCost; FixedCapex=$fixedCost + $lastMileGrowth
        Phone=$phone; PhonePrice=$phonePrice; Fixed=$wired; FixedPrice=$wiredPrice
    }
}

function Value-Path([string]$id, $p, [decimal]$rate, [string]$mode) {
    $opening = Get-Opening $p
    if ($id -eq 'F') {
        $asset = $p.DistressCash / ($rate - $distress.Growth) + $distress.OtherRecovery + $opening.Excess
        $priority = $opening.Debt + $distress.Costs + $distress.Priority
        $discount = 1d
        for ($i=1; $i -le $distress.Years; $i++) { $discount *= 1d + $rate }
        $unfloored = ($asset - $priority) / $discount / $shares
        return [pscustomobject]@{ ID=$id; Value=[math]::Max(0d,$unfloored); Raw=$unfloored;
            RecoveryAssets=$asset; RecoveryClaims=$priority }
    }
    $debt = $opening.Debt
    $fixed = $opening.Fixed
    $wc = $opening.WC
    $other = $opening.Other
    $opCash = $opening.OpCash
    $minorityCapital = $opening.Nci
    $commonBook = $opening.Capital - $debt - $minorityCapital
    $discount = 1d
    $pv = 0d
    $rows = @()
    $oldHolderFraction = $p.DealExchange * $shares / ($qbrShares + $p.DealExchange * $shares)
    $acquisitionDebt = $p.CashDealCad * $fx * $shares
    $transactionPv = 0d
    $snapshot = $null
    $previousRevenue = 0d
    for ($year=1; $year -le 10; $year++) {
        $planId = $id
        if ($id -eq 'E' -and $year -le $closingPeriod) { $planId = 'A' }
        $plan = Get-OperatingPlan $planId $year $p
        $dealCapital = 0d
        $dealDebt = 0d
        $interestDebt = $debt
        if ($id -eq 'E' -and $year -eq $closingPeriod + 1) {
            $dealDebt = $qbrNetDebtCad * $fx + $acquisitionDebt
            $dealCapital = $qbrOtherOpCapital
            $debt += $dealDebt
            $interestDebt = $debt
            $fixed += $dealCapital
            $commonBook += $dealCapital - $dealDebt
        }
        if ($year -eq 1) {
            for ($i=0; $i -lt $q4Sales.Count; $i++) {
                $plan.Sales[$i] = $q4Sales[$i] * (1d - $q4Elapsed) + $plan.Sales[$i] * $fy27Weight
            }
            $plan.Eb = ($q4Eb - .100d) * (1d - $q4Elapsed) + $plan.Eb * $fy27Weight
            $plan.Da = $q4Amort * (1d - $q4Elapsed) + $plan.Da * $fy27Weight
            $plan.Capex = $q4Capex * (1d - $q4Elapsed) + $plan.Capex * $fy27Weight
            $plan.Minority = $q4Minority * (1d - $q4Elapsed) + $plan.Minority * $fy27Weight
            $plan.Direct = .93d * (1d - $q4Elapsed) + $plan.Direct * $fy27Weight
            $plan.Indirect = .65d * (1d - $q4Elapsed) + $plan.Indirect * $fy27Weight
            $plan.TechEb = 1.064d * (1d - $q4Elapsed) + $plan.TechEb * $fy27Weight
            $plan.HealthEb = .060d * (1d - $q4Elapsed) + $plan.HealthEb * $fy27Weight
            $plan.DigitalEb = .035d * (1d - $q4Elapsed) + $plan.DigitalEb * $fy27Weight
            $plan.AiEb = .006d * (1d - $q4Elapsed) + $plan.AiEb * $fy27Weight
            $plan.Spectrum *= $fy27Weight
            $plan.Rou = $q4RentAsset * (1d - $q4Elapsed) + $plan.Rou * $fy27Weight
            $plan.MobileCapex = .135d * (1d - $q4Elapsed) + $plan.MobileCapex * $fy27Weight
            $plan.FixedCapex = .150d * (1d - $q4Elapsed) + $plan.FixedCapex * $fy27Weight
        }
        $rev = Add-Up $plan.Sales
        $sale = 0d
        $disposedBook = 0d
        if ($year -eq 1) { $sale = $rbNet; $disposedBook = $saleBook[0] }
        if ($id -ne 'D' -and $year -eq 2) { $sale = $p.Proceeds * .75d; $disposedBook = $saleBook[1] }
        if ($id -ne 'D' -and $year -eq 3) { $sale = $p.Proceeds * .25d; $disposedBook = $saleBook[2] }
        $integration = 0d
        if ($id -eq 'E' -and $year -eq $closingPeriod + 1) { $integration = $p.DealIntegration }
        $ebit = $plan.Eb - $plan.Da - $integration
        $da = $plan.Da
        $capex = $plan.Capex
        $targetWC = $plan.WcTarget
        if ($year -eq 1) { $targetWC = $wc + .040d + ($targetWC - $wc) * .35d }
        $targetCash = $p.MinOpCash * $rev / 14.05d
        if ($year -eq 5) {
            $snapshot = @{Margin=$ebit/$rev; Da=$da/$rev; Capex=$capex/$rev; WC=$targetWC/$rev; Cash=$targetCash/$rev}
        }
        if ($mode -eq 'Frozen' -and $year -gt 5) {
            $ebit = $snapshot.Margin * $rev
            $da = $snapshot.Da * $rev
            $capex = $snapshot.Capex * $rev
            $targetWC = $snapshot.WC * $rev
            $targetCash = $snapshot.Cash * $rev
        }
        $wcInvestment = $targetWC - $wc + $targetCash - $opCash
        $organicInvestment = $capex - $da + $wcInvestment + $plan.OtherInvestment
        $organicBorrowing = $opening.L * $organicInvestment
        if ($mode -eq 'NoBorrow') { $organicBorrowing = [math]::Min(0d,$organicBorrowing) }
        $borrowing = $organicBorrowing - $sale
        $interest = $interestDebt * $plan.Rate
        $tax = IncomeTax ($ebit - $interest) $p.TaxRate
        $ni = $ebit - $interest - $tax - $plan.Minority
        $netInvestment = $organicInvestment - $sale
        $owner = $ni - $netInvestment + $borrowing
        $debt += $borrowing
        $fixed += $capex - $da - $disposedBook
        $other += $plan.OtherInvestment
        $commonBook += $ni - $owner + $sale - $disposedBook
        $wc = $targetWC
        $opCash = $targetCash
        $capital = $fixed + $wc + $other + $opCash
        $check = $capital - $debt - $commonBook - $minorityCapital
        if ([math]::Abs($check) -gt .000000001d) { throw "Balance mismatch for $id period ${year}: $check" }
        $discount *= 1d + $rate
        $fraction = 1d
        if ($id -eq 'E' -and $year -gt $closingPeriod) { $fraction = $oldHolderFraction }
        $periodPv = $owner / $discount * $fraction
        $pv += $periodPv
        if ($id -eq 'E' -and $year -eq $closingPeriod) { $transactionPv = $acquisitionDebt / $discount }
        $growth = $null
        if ($previousRevenue -ne 0d) { $growth = $rev / $previousRevenue - 1d }
        $previousRevenue = $rev
        $rows += [pscustomobject]@{
            ID=$id; P=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Phone=$plan.Sales[0]; Broadband=$plan.Sales[1]; Equipment=$plan.Sales[2]
            IoT=$plan.Sales[3]; OtherCore=$plan.Sales[4]; Agriculture=$plan.Sales[5]
            Health=$plan.Sales[6]; Digital=$plan.Sales[7]; AI=$plan.Sales[8]
            Revenue=$rev; Growth=$growth; Direct=$plan.Direct; Indirect=$plan.Indirect; EBITDA=$ebit+$da
            EBIT=$ebit; Margin=$ebit/$rev; Interest=$interest; Tax=$tax; MinorityIncome=$plan.Minority; NI=$ni
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$plan.OtherInvestment
            Sale=$sale; NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCF=$owner
            Discount=$discount; PV=$periodPv; InterestDebt=$interestDebt; Debt=$debt
            FixedAssets=$fixed; WorkingCapital=$wc; OperatingCash=$opCash; OtherAssets=$other
            InvestedCapital=$capital; CommonBook=$commonBook; NciBook=$minorityCapital; BalanceCheck=$check
            DealDebt=$dealDebt; DealCapital=$dealCapital; PhoneLines=$plan.Phone; PhoneArpu=$plan.PhonePrice
            FixedLines=$plan.Fixed; FixedArpu=$plan.FixedPrice; TechEb=$plan.TechEb
            HealthEb=$plan.HealthEb; DigitalEb=$plan.DigitalEb; AiEb=$plan.AiEb
            MobileCapex=$plan.MobileCapex; FixedCapex=$plan.FixedCapex; Spectrum=$plan.Spectrum; Rou=$plan.Rou
        }
    }
    $last = $rows[-1]
    $growth = $p.Growth
    $return = $p.CoreReturn
    if ($return -lt ($treasury + $erp)) { throw 'Terminal return below the base discount rate.' }
    $terminalEbit = $last.EBIT * (1d + $growth)
    $terminalNopat = $terminalEbit * (1d - $p.TaxRate)
    $terminalInterest = $last.Debt * $plan.Rate
    $terminalTax = IncomeTax ($terminalEbit - $terminalInterest) $p.TaxRate
    $terminalNi = $terminalEbit - $terminalInterest - $terminalTax - $last.MinorityIncome * (1d + $growth)
    $terminalInvestment = $growth / $return * $terminalNopat
    $terminalBorrowing = $opening.L * $terminalInvestment
    if ($mode -eq 'NoBorrow') { $terminalBorrowing = 0d }
    $terminalOwner = $terminalNi - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalOwner / ($rate - $growth)
    $terminalFraction = 1d
    if ($id -eq 'E') { $terminalFraction = $oldHolderFraction }
    $terminalPv = $terminalValue / $discount * $terminalFraction
    $raw = ($pv + $terminalPv + $opening.Excess + $transactionPv) / $shares
    [pscustomobject]@{
        ID=$id; Value=[math]::Max(0d,$raw); Raw=$raw; Rows=$rows; P5=$rows[4].Revenue; P10=$last.Revenue
        Return=$return; Reinvestment=$growth/$return; PvYears=$pv; PvTerminal=$terminalPv; TransactionPv=$transactionPv
        TerminalRevenue=$last.Revenue*(1d+$growth); TerminalEBIT=$terminalEbit; TerminalNOPAT=$terminalNopat
        TerminalNI=$terminalNi; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax
        TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing
        TerminalOwner=$terminalOwner; TerminalValue=$terminalValue
        TransferFraction=$oldHolderFraction
    }
}

function Value-All($settings, [decimal]$discountRate, [string]$mode) {
    $weighted = 0d
    $output = [ordered]@{}
    foreach ($id in $probabilities.Keys) {
        $res = Value-Path $id $settings $discountRate $mode
        $output[$id] = $res
        $weighted += $probabilities[$id] * $res.Value
    }
    [pscustomobject]@{ Weighted=$weighted; Outcomes=$output }
}

$r = $treasury + $erp
if ((Add-Up $probabilities.Values) -ne 1d) { throw 'Probability sum failed.' }
foreach ($key in $Change.Keys) {
    if (!$base.Contains($key)) { throw "Unknown setting $key" }
    $base[$key] = [decimal]$Change[$key]
}
$opening = Get-Opening $base
$val = Value-All $base $r 'Base'
$low = Value-All $base ($r - .01d) 'Base'
$high = Value-All $base ($r + .01d) 'Base'
$stop = Value-All $base $r 'NoBorrow'
$frozen = Value-All $base $r 'Frozen'
$sensitivities = foreach ($id in $probabilities.Keys) {
    $res = $val.Outcomes[$id]
    [pscustomobject]@{
        ID=$id; Probability=$probabilities[$id]; Value=$res.Value; Raw=$res.Raw
        Minus100=$low.Outcomes[$id].Value; Plus100=$high.Outcomes[$id].Value
        NoBorrow=$stop.Outcomes[$id].Value; Frozen=$frozen.Outcomes[$id].Value
        P5=$res.P5; P10=$res.P10; ResearchP5=$roughP5[$id]; ResearchP10=$roughP10[$id]
        LastMargin=$(if ($id -ne 'F') {$res.Rows[-1].Margin})
        LastGrowth=$(if ($id -ne 'F') {$res.Rows[-1].Growth})
    }
}
foreach ($res in $sensitivities) {
    if ($res.ID -eq 'F') { continue }
    if ([math]::Abs($res.P5 / $res.ResearchP5 - 1d) -gt .25d -or
        [math]::Abs($res.P10 / $res.ResearchP10 - 1d) -gt .25d) {
        Write-Warning "Research size comparison exceeds 25 percent for $($res.ID)."
    }
}
$rangesOutput = @()
if (!$SkipRanges) {
    foreach ($key in $ranges.Keys) {
        $original = $base[$key]
        $base[$key] = $ranges[$key][0]
        $bottom = (Value-All $base $r 'Base').Weighted
        $base[$key] = $ranges[$key][1]
        $top = (Value-All $base $r 'Base').Weighted
        $base[$key] = $original
        $rangesOutput += [pscustomobject]@{ Assumption=$key; Base=$original; Low=$ranges[$key][0]; High=$ranges[$key][1];
            ValueLow=$bottom; ValueHigh=$top; Span=[math]::Abs($top-$bottom) }
    }
    $rangesOutput = $rangesOutput | Sort-Object Span -Descending
}
"Weighted value {0:N4}, r {1:P2}, L {2:P4}, excess {3:N4}, shares {4:N3}" -f $val.Weighted,$r,$opening.L,$opening.Excess,$shares
$opening | Format-List | Out-String
$sensitivities | Format-Table -AutoSize | Out-String -Width 240
$rangesOutput | Format-Table -AutoSize | Out-String -Width 240
if ($OutputDirectory) {
    $val.Outcomes.Values | Select-Object ID,Value,Raw,P5,P10,Return,Reinvestment,PvYears,PvTerminal,TransactionPv,
        TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalNI,TerminalInterest,TerminalTax,TerminalInvestment,
        TerminalBorrowing,TerminalOwner,TerminalValue,TransferFraction,RecoveryAssets,RecoveryClaims |
        Export-Csv -Path (Join-Path $OutputDirectory '02-model-terminal.csv') -NoTypeInformation
    $val.Outcomes.Values | Where-Object ID -ne 'F' | ForEach-Object {$_.Rows} |
        Export-Csv -Path (Join-Path $OutputDirectory '02-model-schedules.csv') -NoTypeInformation
    $sensitivities | Export-Csv -Path (Join-Path $OutputDirectory '02-model-sensitivities.csv') -NoTypeInformation
    $rangesOutput | Export-Csv -Path (Join-Path $OutputDirectory '02-model-assumption-ranges.csv') -NoTypeInformation
}

