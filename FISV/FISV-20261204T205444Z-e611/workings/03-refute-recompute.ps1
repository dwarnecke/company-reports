param([switch]$SkipComparison, [switch]$ContractTerms)
$ErrorActionPreference = 'Stop'
$in = & (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Re-entered from Treasury/H.15, Damodaran, Fiserv 2026 Q3 10-Q and Q3 release.
# USD billions, except shares expressed in billions and yields as decimals.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$r = $treasury + $erp
$shares = ([decimal]532047720 + [decimal]1800000) / [decimal]1000000000
$cash = [decimal]0.545
$assets = [decimal]72.587
$liabilities = [decimal]51.503
$minority = [decimal]0.024
$common = [decimal]21.060
$debt = [decimal]1.254 + [decimal]25.809 - [decimal]0.641
$nonopBook = [decimal]0.109
$investment = $debt + $common + $minority - $nonopBook
$L = $debt / $investment
$yearFraction = [decimal]27 / 365
$remainingQuarter = [decimal]27 / 92
$elapsed = 1 - $remainingQuarter
$g = [decimal]0.0325

if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) {
    throw 'Known present-value control failed.'
}
if ($assets - $liabilities - $common - $minority -ne 0) { throw 'Filed balance sheet does not balance.' }

$stub = $in.Stub
$stubIncome = ([decimal]$stub.QuarterEbit - $debt * [decimal]0.05 / 4) *
    (1 - [decimal]$stub.QuarterlyTaxRate) + [decimal]$stub.QuarterAffiliate - [decimal]$stub.QuarterMinority
$grossStubCapex = [decimal]$stub.QuarterCashCapex + [decimal]$stub.QuarterFundedCapex
$stubInvestment = ($grossStubCapex - [decimal]$stub.QuarterDA + [decimal]$stub.QuarterWorkingCapital +
    [decimal]$stub.QuarterOtherReinvestment) * $elapsed
$excess = [decimal]0.080 + $stubIncome * $elapsed - $stubInvestment
$baseWorking = @{
    Receivables = [decimal]3.826
    Other = [decimal]3.030 - [decimal]1.354 + [decimal]1.056 + [decimal]$stub.QuarterWorkingCapital * $elapsed
    Payables = [decimal]4.435 + [decimal]0.751
    Advances = [decimal]1.354; Funding = [decimal]0.641; Cash = $cash
}
$openingWc = $baseWorking.Receivables + $baseWorking.Other + $baseWorking.Advances + $cash -
    $baseWorking.Payables - $baseWorking.Funding
$otherAssets = [decimal]2.885 + [decimal]1.122 - $nonopBook
$otherLiabilities = [decimal]1.434 + [decimal]0.263 + [decimal]1.218
$openingPlant = [decimal]3.367 + [decimal]3.450 +
    ($grossStubCapex - [decimal]$stub.QuarterDA * [decimal]0.64) * $elapsed
$openingPurchased = [decimal]4.274 + [decimal]5.190 - [decimal]3.450 +
    ([decimal]$stub.QuarterOtherReinvestment * [decimal]0.60 - [decimal]$stub.QuarterDA * [decimal]0.36) * $elapsed
$openingGoodwill = [decimal]30.953 + [decimal]$stub.QuarterOtherReinvestment * [decimal]0.40 * $elapsed
$openingCommon = $common - $nonopBook + $stubInvestment

$history = [ordered]@{
    Sales = [decimal]21.193 + [decimal]15.515 - [decimal]15.909
    EBIT = [decimal]5.818 - [decimal]3.561 - [decimal]4.527
    CommonIncome = [decimal]3.480 - [decimal]4.743 - [decimal]2.669
    DandA = [decimal]3.161 + [decimal]1.595 + [decimal]0.923 - [decimal]1.365 - [decimal]0.993
    SBC = [decimal]0.357 + [decimal]0.345 - [decimal]0.302
    CashCapex = [decimal]1.763 + [decimal]1.438 - [decimal]1.321
    CashFromOperations = [decimal]6.062 + [decimal]3.094 - [decimal]4.118
}

function Expand-Calendar($policy) {
    $seed = $in.Fiscal26
    $f = [ordered]@{}
    foreach ($key in $seed.Keys) { $f[$key] = [decimal]$seed[$key] }
    $observations = [System.Collections.Generic.List[object]]::new()
    for ($year = 0; $year -le 10; $year++) {
        if ($year -gt 0) {
            $i = $year - 1
            $m = [decimal]$in.Macro[$i]
            $changes = @{
                CloverLocations = $policy.Locations[$i]
                CloverSpend = [decimal]$policy.Spend[$i] + $m
                CloverFees = $policy.Yield[$i]
                CloverServices = $policy.Attach[$i]
                CloverHardwareAndCredit = 1.8
                SmbVolume = [decimal]$policy.Smb[$i] + $m
                EnterpriseVolume = [decimal]$policy.Enterprise[$i] + $m
                WholesaleVolume = [decimal]$policy.Wholesale[$i] + $m
                SmbYield = $policy.LegacyYield[$i]
                EnterpriseYield = $policy.LegacyYield[$i]
                WholesaleYield = $policy.LegacyYield[$i]
                CoreAccounts = [decimal]$policy.CoreAdds[$i] - [decimal]$policy.CoreLosses[$i]
                CoreDollars = $policy.CorePrice[$i]
                IssuerIndex = [decimal]$policy.Issuer[$i] + $m / 2
                DigitalIndex = [decimal]$policy.Digital[$i] + $m / 2
                IssuerYield = $policy.FinYield[$i]
                DigitalYield = $policy.FinYield[$i]
                Postage = -0.6
            }
            foreach ($key in $changes.Keys) { $f[$key] += $f[$key] * [decimal]$changes[$key] / 100 }
        }
        $cloverVolume = $f.CloverLocations * $f.CloverSpend
        $observations.Add([ordered]@{
            Locations = $f.CloverLocations; CloverVolume = $cloverVolume
            SMBVolume = $f.SmbVolume; EnterpriseVolume = $f.EnterpriseVolume; WholesaleVolume = $f.WholesaleVolume
            BankAccounts = $f.CoreAccounts; IssuerIndex = $f.IssuerIndex; DigitalIndex = $f.DigitalIndex
            Clover = $cloverVolume * $f.CloverFees + $f.CloverLocations *
                ($f.CloverServices + $f.CloverHardwareAndCredit)
            SMB = $f.SmbVolume * $f.SmbYield; Enterprise = $f.EnterpriseVolume * $f.EnterpriseYield
            Wholesale = $f.WholesaleVolume * $f.WholesaleYield
            Banking = $f.CoreAccounts * $f.CoreDollars / 1000
            Issuing = $f.IssuerIndex * $f.IssuerYield
            Digital = $f.DigitalIndex * $f.DigitalYield; Postage = $f.Postage
        })
    }
    $observations.ToArray()
}

function Blend-Periods($calendar) {
    $base = $calendar[0]
    $merchant = $base.Clover + $base.SMB + $base.Enterprise + $base.Wholesale
    $financial = $base.Banking + $base.Issuing + $base.Digital
    for ($year = 1; $year -le 10; $year++) {
        $row = [ordered]@{}
        $previous = $calendar[$year - 1]
        $current = $calendar[$year]
        foreach ($key in $base.Keys) {
            $weight = $yearFraction
            if ($year -eq 1) {
                if ($key -in @('Clover','SMB','Enterprise','Wholesale')) {
                    $weight = ($merchant - [decimal]7.502) / $merchant * $remainingQuarter
                } elseif ($key -in @('Banking','Issuing','Digital')) {
                    $weight = ($financial - [decimal]6.988) / $financial * $remainingQuarter
                } elseif ($key -eq 'Postage') {
                    $weight = ($base.Postage - [decimal]1.025) / $base.Postage * $remainingQuarter
                }
            }
            $row[$key] = $previous[$key] * $weight + $current[$key] * (1 - $yearFraction)
        }
        $row
    }
}

function Rebuild-Case($id, [decimal]$discount, [switch]$NoGrowthDebt, [switch]$HoldRatios) {
    $p = $in.Outcomes[$id]
    $c = $in.Costs
    $disc = [decimal]1
    $lenderShare = $L
    if ($NoGrowthDebt) { $lenderShare = [decimal]0 }
    if ($id -eq 'F') {
        for ($k = 1; $k -le $p.Year; $k++) { $disc /= 1 + $discount }
        $residual = [decimal]$p.DistressedEbitda * [decimal]$p.SaleMultiple + $excess -
            $debt - [decimal]$p.PriorityDrain
        $raw = $residual * $disc / $shares
        return [pscustomobject]@{ ID = $id; Fair = [math]::Max([decimal]0, $raw); Raw = $raw
            Probability = [decimal]$p.Probability; Rows = @(); Recovery = $residual }
    }
    $fy = @(Expand-Calendar $p)
    $projection = @(Blend-Periods $fy)
    $base = $fy[0]
    $baseM = $base.Clover + $base.SMB + $base.Enterprise + $base.Wholesale
    $baseF = $base.Banking + $base.Issuing + $base.Digital
    $plant = $openingPlant
    $purchased = $openingPurchased
    $goodwill = $openingGoodwill
    $book = $openingCommon
    $financing = $debt
    $wcapital = $openingWc
    $npv = [decimal]0
    $laborFactor = [decimal]1
    $networkFactor = [decimal]1
    $stable = @{}
    $records = [System.Collections.Generic.List[object]]::new()
    $frontLoad = @(1, 0.75, 0.45, 0.20, 0.10, 0, 0, 0, 0, 0)
    $savingsPhase = @(0.18, 0.42, 0.70, 0.85, 0.93, 1, 1, 1, 1, 1)
    $exitPhase = @(0, 0, 0.15, 0.35, 0.62, 0.78, 0.90, 0.97, 1, 1)
    $creditPhase = @(0.5, 0.3, 0.2, 0, 0, 0, 0, 0, 0, 0)
    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $x = $projection[$i]
        $mRev = $x.Clover + $x.SMB + $x.Enterprise + $x.Wholesale
        $fRev = $x.Banking + $x.Issuing + $x.Digital
        $economicRevenue = $mRev + $fRev
        $sales = $economicRevenue + $x.Postage
        $change = $economicRevenue / ($baseM + $baseF) - 1
        $financialScale = $fRev / $baseF
        $creditScale = [decimal]0.72 * $x.SMBVolume / $base.SMBVolume +
            [decimal]0.28 * $x.CloverVolume / $base.CloverVolume
        $scale = 1 + $change * [decimal]$p.WorkingIntensity
        $requiredCash = [decimal]0.352 + [decimal]0.193 * (1 + $change)
        $receivables = $baseWorking.Receivables * $scale
        $otherWorking = $baseWorking.Other * $scale
        $advances = $baseWorking.Advances * $creditScale
        $matchedFunding = $baseWorking.Funding * $creditScale
        $payables = ($baseWorking.Payables - [decimal]1.015) * (1 + [decimal]0.92 * $change) +
            [decimal]1.015 * $financialScale
        $endWc = $requiredCash + $receivables + $otherWorking + $advances - $matchedFunding - $payables

        $laborFactor *= [decimal]1.025
        $networkFactor *= [decimal]1.009
        $mVolume = [decimal]0.38 * $x.CloverVolume / $base.CloverVolume +
            [decimal]0.32 * $x.SMBVolume / $base.SMBVolume +
            [decimal]0.22 * $x.EnterpriseVolume / $base.EnterpriseVolume +
            [decimal]0.08 * $x.WholesaleVolume / $base.WholesaleVolume
        $fActivity = [decimal]0.36 * $x.BankAccounts / $base.BankAccounts +
            [decimal]0.34 * $x.IssuerIndex / $base.IssuerIndex +
            [decimal]0.30 * $x.DigitalIndex / $base.DigitalIndex
        $platformChange = 1 + ([decimal]$p.PartnerCost - 1) * $year / 10
        $creditRisk = [decimal]$c.ChargebackRate * $mRev
        $direct = ([decimal]$c.MerchantDirect - [decimal]$c.ChargebackRate * $baseM) *
            $mVolume * $platformChange * $networkFactor + $creditRisk +
            [decimal]$c.FinancialDirect * $fActivity * $networkFactor
        $staffAndOverhead = ([decimal]$c.MerchantPersonnel - [decimal]$c.MerchantSbc) *
            ([decimal]0.64 + [decimal]0.36 * $x.Locations / $base.Locations)
        $staffAndOverhead += [decimal]$c.MerchantOther * ([decimal]0.65 + [decimal]0.35 * $mVolume)
        $staffAndOverhead += [decimal]$c.MerchantAllocated * ([decimal]0.72 + [decimal]0.28 * $mVolume)
        $staffAndOverhead += ([decimal]$c.FinancialPersonnel - [decimal]$c.FinancialSbc) *
            ([decimal]0.56 + [decimal]0.44 * $fActivity)
        $staffAndOverhead += [decimal]$c.FinancialOther * ([decimal]0.70 + [decimal]0.30 * $fActivity)
        $staffAndOverhead += [decimal]$c.FinancialAllocated * ([decimal]0.64 + [decimal]0.36 * $fActivity)
        $staffAndOverhead += [decimal]$c.CorporateCash - [decimal]$c.CorporateSbc
        $sbc = [decimal]$c.SbcSales * $sales
        $runRateSavings = [decimal]$c.Savings * [decimal]$p.ServiceFactor * [decimal]$savingsPhase[$i]
        $exitSavings = [decimal]$p.ConsolidationSavings * [decimal]$exitPhase[$i]
        $buildout = [decimal]0.075 * [math]::Max([decimal]0, $x.Clover - $base.Clover)
        $extraSupport = (1 - [decimal]$p.ServiceFactor) * [decimal]0.55 *
            (1 - [decimal]0.04 * $year)
        $cashCosts = $direct + $staffAndOverhead * $laborFactor + $sbc + $buildout + $extraSupport +
            $matchedFunding * [decimal]$c.AdvanceFundingRate - $runRateSavings - $exitSavings
        $plantDa = $plant * [decimal]$c.DAPhysicalRate
        $purchasedDa = $purchased * [decimal]$c.DAAcquiredRate
        $da = $plantDa + $purchasedDa
        $ebit = $economicRevenue - $cashCosts - $da
        $capex = $economicRevenue * ([decimal]$c.CoreCapexRate + [decimal]$p.CapexAdd +
            [decimal]$c.EarlyCapexAdd * [decimal]$frontLoad[$i])
        if ($year -eq 7) {
            $stable = @{ Ebit = $ebit / $sales; Capex = $capex / $sales; PlantDa = $plantDa / $sales
                PurchasedDa = $purchasedDa / $sales; WC = $endWc / $sales }
        }
        if ($HoldRatios -and $year -gt 7) {
            $ebit = $stable.Ebit * $sales
            $capex = $stable.Capex * $sales
            $plantDa = $stable.PlantDa * $sales
            $purchasedDa = $stable.PurchasedDa * $sales
            $da = $plantDa + $purchasedDa
            $otherWorking += $stable.WC * $sales - $endWc
            $endWc = $stable.WC * $sales
        }
        $additional = $economicRevenue * [decimal]$c.NetOtherReinvestment * [decimal]$p.InvestScale
        if ($id -eq 'E' -and $year -in @(3,4,5)) { $additional -= [decimal]0.32 }
        $wcMovement = $endWc - $wcapital
        $spend = $capex + $additional + $wcMovement - $da
        $borrowing = $lenderShare * $spend
        if ($p.ContainsKey('DebtCap')) {
            $creditIncome = $ebit + $da + $sbc
            $creditCash = [decimal]0
            if ($ContractTerms) {
                # Exhibit 4.1 sections 1.01 and 6.05. The model puts these borrowing
                # costs in operating income, but the covenant adds interest back.
                # Give credit for modeled available cash only, without adding
                # uncertain regulatory balances, prospective savings or escrow.
                $creditIncome += $matchedFunding * [decimal]$c.AdvanceFundingRate
                $creditCash = $requiredCash - [decimal]0.352
            }
            $creditCap = [decimal]$p.DebtCap * $creditIncome + $creditCash - $matchedFunding
            $borrowing = [math]::Min($borrowing, $creditCap - $financing)
        }
        $rate = [decimal]0.05 + ([decimal]$p.DebtRate - [decimal]0.05) *
            [math]::Min([decimal]1, [decimal]$i / 5)
        $interest = $financing * $rate
        $preTax = $ebit - $interest
        $taxRate = [decimal]$c.BaseTax + [decimal]$c.EarlyTaxLoad * [decimal]$frontLoad[$i]
        $tax = [math]::Max([decimal]0, $preTax * $taxRate - [decimal]$c.CreditRelief * [decimal]$creditPhase[$i])
        $affiliate = [decimal]$c.AffiliateIncome * $financialScale
        $groupIncome = $preTax - $tax + $affiliate
        $commonIncome = $groupIncome - [math]::Max([decimal]0, $groupIncome * [decimal]$c.MinorityShare)
        $ownerCash = $commonIncome - $spend + $borrowing
        $disc /= 1 + $discount
        $npv += $ownerCash * $disc
        $plant += $capex - $plantDa
        $purchased += [decimal]0.60 * $additional - $purchasedDa
        $goodwill += [decimal]0.40 * $additional
        $financing += $borrowing
        $wcapital = $endWc
        $book += $commonIncome - $ownerCash
        $settlement = [decimal]16.339 * $creditScale
        $totalAssets = $requiredCash + $receivables + $otherWorking + $advances +
            $plant + $purchased + $goodwill + $otherAssets + $settlement
        $totalLiabilities = $otherLiabilities + $payables + $matchedFunding + $settlement + $financing
        $bsResidual = $totalAssets - $totalLiabilities - $book - $minority
        if ([math]::Abs($bsResidual) -gt [decimal]0.000000001) { throw "Balance mismatch: $id $year $bsResidual" }
        $records.Add([pscustomobject]@{ ID = $id; Period = $year; Revenue = $sales; Merchant = $mRev
            Financial = $fRev; Postage = $x.Postage; EBIT = $ebit; DA = $da; Interest = $interest
            Taxes = $tax; NI = $commonIncome; Capex = $capex; WCInvestment = $wcMovement; Other = $additional
            Borrowing = $borrowing; OCF = $ownerCash; PV = $ownerCash * $disc; Debt = $financing
            Assets = $totalAssets; Liabilities = $totalLiabilities; Equity = $book + $minority
            BalanceError = $bsResidual; Affiliate = $affiliate; SBC = $sbc; Rate = $rate })
    }
    $last = $records[9]
    $marginalReturn = $discount
    if ($p.Moat) { $marginalReturn = [decimal]$in.MoatReturn }
    $nextOperating = $last.EBIT * (1 + $g)
    $nextNopat = $nextOperating * (1 - [decimal]$c.BaseTax)
    $nextPretax = $nextOperating - $last.Debt * $last.Rate
    $nextGroupIncome = $nextPretax - [math]::Max([decimal]0, $nextPretax * [decimal]$c.BaseTax) +
        $last.Affiliate * (1 + $g)
    $nextCommon = $nextGroupIncome - [math]::Max([decimal]0, $nextGroupIncome * [decimal]$c.MinorityShare)
    $nextInvestment = $nextNopat * $g / $marginalReturn
    $nextCash = $nextCommon - $nextInvestment + $lenderShare * $nextInvestment
    $terminal = $nextCash / ($discount - $g)
    $raw = ($excess + $npv + $disc * $terminal) / $shares
    [pscustomobject]@{ ID = $id; Fair = [math]::Max([decimal]0, $raw); Raw = $raw
        Probability = [decimal]$p.Probability; Rows = $records.ToArray()
        Terminal = $terminal; NOPAT = $nextNopat; TerminalInvestment = $nextInvestment; R = $marginalReturn
        PVForecast = $npv; PVTerminal = $terminal * $disc }
}

$results = @(foreach ($id in $in.Outcomes.Keys) { Rebuild-Case $id $r })
$annual = @(foreach ($case in $results) { $case.Rows })
$sens = @(foreach ($id in $in.Outcomes.Keys) {
    [pscustomobject]@{ ID = $id
        RateMinus = (Rebuild-Case $id ($r - [decimal]0.01)).Fair
        RatePlus = (Rebuild-Case $id ($r + [decimal]0.01)).Fair
        NoNewBorrowing = (Rebuild-Case $id $r -NoGrowthDebt).Fair
        PreFade = (Rebuild-Case $id $r -HoldRatios).Fair }
})
$sumProbability = [decimal]0
$weighted = [decimal]0
$printedWeighted = [decimal]0
foreach ($case in $results) {
    $sumProbability += $case.Probability
    $weighted += $case.Probability * $case.Fair
    $printedWeighted += $case.Probability * [math]::Round($case.Fair, 2)
}
if ([math]::Abs($sumProbability - 1) -ge [decimal]0.000000001) { throw 'Probability sum differs from one.' }
$prefix = '03-refute-rebuilt'
if ($ContractTerms) { $prefix = '03-refute-corrected' }
$annual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "$prefix-schedules.csv") -NoTypeInformation -Encoding UTF8
$results | Select-Object ID,Fair,Raw,Probability,Terminal,NOPAT,TerminalInvestment,R,PVForecast,PVTerminal |
    Export-Csv -LiteralPath (Join-Path $PSScriptRoot "$prefix-values.csv") -NoTypeInformation -Encoding UTF8
$sens | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "$prefix-sensitivities.csv") -NoTypeInformation -Encoding UTF8
$history.GetEnumerator() | Format-Table -AutoSize | Out-String | Write-Output
'Rate={0}; shares={1}; debt={2}; invested capital={3}; L={4}; excess={5}; probs={6}' -f
    $r,$shares,$debt,$investment,$L,$excess,$sumProbability
'Weighted={0}; using printed outcome values={1}' -f $weighted,$printedWeighted
$q4Sales = [decimal]10.03995 + [decimal]9.3285 + [decimal]1.380 - [decimal]15.515
$q4NormalizedAdjusted = $stubIncome + [decimal]0.936 -
    (-[decimal]5.941 + [decimal]6.402 +
        ([decimal]0.068 - [decimal]0.102 - [decimal]0.029) * (1 - [decimal]0.2375))
'Q4 GAAP revenue stub {0:N4}; before-date owner cash {1:N4}; Q4 normalized NI {2:N4}; illustrative adjusted EPS {3:N4}' -f
    $q4Sales,($excess-[decimal]0.080),$stubIncome,($q4NormalizedAdjusted/$shares)
$results | Select-Object ID,Fair,Raw,NOPAT,TerminalInvestment,PVForecast,PVTerminal | Format-Table -AutoSize | Out-String | Write-Output
foreach ($n in 1,2) {
    $weightedRevenue = [decimal]0
    $weightedNi = [decimal]0
    foreach ($item in $annual.Where({$_.Period -eq $n})) {
        $weight = [decimal]$in.Outcomes[$item.ID].Probability
        $weightedRevenue += $item.Revenue * $weight
        $weightedNi += $item.NI * $weight
    }
    $a = $annual.Where({$_.ID -eq 'A' -and $_.Period -eq $n})[0]
    'P{0}: A revenue {1:N4}; NI {2:N4}; EPS {3:N4}; GC subtotal {4:N4}, {5:N4}; GC conditional {6:N4}, {7:N4}, {8:N4}' -f
        $n,$a.Revenue,$a.NI,($a.NI/$shares),$weightedRevenue,$weightedNi,
        ($weightedRevenue/[decimal]0.97),($weightedNi/[decimal]0.97),($weightedNi/[decimal]0.97/$shares)
}

if (!$SkipComparison -and !$ContractTerms) {
    $original = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $maxError = [decimal]0
    foreach ($row in $annual) {
        $prior = $original.Where({$_.ID -eq $row.ID -and [int]$_.Period -eq $row.Period})[0]
        foreach ($field in @('Revenue','Merchant','Financial','Postage','EBIT','DA','Interest','Taxes','NI',
            'Capex','WCInvestment','Borrowing','OCF','PV','Debt','Assets','Liabilities')) {
            $maxError = [math]::Max($maxError,[math]::Abs([decimal]$prior.$field - [decimal]$row.$field))
        }
    }
    $originalValues = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
    $originalSensitivity = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    $maxValue = [decimal]0
    $maxSensitivity = [decimal]0
    foreach ($row in $results) {
        $prev = $originalValues.Where({$_.ID -eq $row.ID})[0]
        $maxValue = [math]::Max($maxValue,[math]::Abs($row.Fair - [decimal]$prev.Value))
        $maxValue = [math]::Max($maxValue,[math]::Abs($row.Raw - [decimal]$prev.Unfloored))
        if ($row.ID -ne 'F') {
            $maxValue = [math]::Max($maxValue,[math]::Abs($row.TerminalInvestment - [decimal]$prev.TerminalInvestment))
        }
        $ours = $sens.Where({$_.ID -eq $row.ID})[0]
        $prior = $originalSensitivity.Where({$_.ID -eq $row.ID})[0]
        foreach ($pair in @(@('RateMinus','LowRate'),@('RatePlus','HighRate'),
            @('NoNewBorrowing','NoBorrowing'),@('PreFade','Freeze'))) {
            $maxSensitivity = [math]::Max($maxSensitivity,[math]::Abs($ours.($pair[0]) - [decimal]$prior.($pair[1])))
        }
    }
    'Maximum field difference on {0} rows: {1}; maximum value/terminal difference: {2}; sensitivity difference: {3}' -f
        $annual.Count,$maxError,$maxValue,$maxSensitivity
}
