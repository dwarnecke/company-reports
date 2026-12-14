param(
    [string]$Assumption,
    [decimal]$Figure,
    [switch]$Screen,
    [switch]$WriteSchedules
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Fair value uses post-refinancing face debt. Book leverage uses the latest audited balance sheet.
$historicalDebt = 878.884d
$historicalEquity = 50.504d
$historicalCapital25 = 758.299d
$historicalCapital24 = 584.246d
$L = $historicalDebt / ($historicalDebt + $historicalEquity)
$minCash = 125d
$parentSepCash = 1155.326d
$refinanceCashCost = 12.4d
$optionProceeds = 25.6235121d
$openingDebt = 1100d
$existingTerm = 400d
$noteDebt = 700d
$nearTermCoupon = 0.097d
$openingFederalModernNol = 614.8d
$openingFederalCredits = 110.2d
$federalRate = 0.21d
$federalNolLimit = 0.80d
$creditCap = 0.75d
$openingAr = 9.933d
$openingInventory = 9.075d
$openingPrepayAndContractAssets = 77.227d
$openingAp = 30.149d
$openingAccruals = 137.037d
$openingDeferred = 92.985d
$openingOtherOpLiability = 7.007d
$openingPlant = 371.311d - 6d
$openingOtherOpAssets = 5.161d + 10.345d + 4.2d
$fixedROU = 58.341d
$fixedLease = 121.313d
$fixedMinority = 0.191d
$chinaMinority = 0.4362d
$fixedAssetSaleRecovery = 125d
$distressCash = 75d
$distressRights = 300d
$distressOther = 30d
$distressTradeClaims = 90d
$distressCosts = 45d
$q3NineMonthRevenue = 413.023d
$q3NineMonthResearch = 548.679d
$q3NineMonthSGA = 134.888d
$q3NineMonthEBIT = -270.544d
$yearRevenue = 450.817d
$yearEBIT = -707.171d
$paidVoucherFY26 = 215d

if ($Assumption) {
    if (-not $parameters.Contains($Assumption)) { throw "Unknown assumption $Assumption" }
    $parameters[$Assumption] = $Figure
}

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    $factor = 1d
    foreach ($period in 1..$Periods) { $factor *= 1d + $Rate }
    return 1d / $factor
}

if (100d * (Get-DiscountFactor 0.25d 2) -ne 64d) { throw 'Decimal discount check failed.' }

function Read-Path([string]$Data) {
    $columns = @('USu','USp','FCSu','FCSp','Internationalu','Internationalp','Rareu','Rarep','Dimeru','Dimerp',
        'Sarepta','Novartis','Takeda','China','OtherPartner','Supplements','RD','SGA','Capex','DA','Deferred','Legal')
    foreach ($line in ($Data.Trim() -split '\r?\n')) {
        $values = $line.Trim() -split '\s+'
        if ($values.Count -ne $columns.Count) { throw "Wrong number of inputs: $line" }
        $row = @{}
        for ($column = 0; $column -lt $columns.Count; $column++) {
            $row[$columns[$column]] = [decimal]::Parse($values[$column], [Globalization.CultureInfo]::InvariantCulture)
        }
        $row
    }
}

function Get-AnnualTax([decimal]$Pretax, [decimal]$TaxRate, [decimal]$Nol, [decimal]$Credit) {
    if ($Pretax -le 0d) {
        return @{ Tax = 0d; Nol = $Nol - $Pretax; Credits = $Credit }
    }
    $usedNol = [Math]::Min($Nol, $Pretax * $federalNolLimit)
    $federalTax = ($Pretax - $usedNol) * $federalRate
    $usedCredit = [Math]::Min($Credit, $federalTax * $creditCap)
    $totalTax = $federalTax - $usedCredit + $Pretax * ($TaxRate - $federalRate)
    return @{ Tax = $totalTax; Nol = $Nol - $usedNol; Credits = $Credit - $usedCredit }
}

function Invoke-Outcome([string]$ID, $P, [decimal]$Shift = 0d, [string]$Case = 'Base') {
    $rate = $P.Treasury + $P.ERP + $Shift
    $g = $P.Growth
    if ($rate -le $g) { throw 'Discount rate must exceed terminal growth.' }
    $excess = $parentSepCash - $refinanceCashCost - $P.OpeningBurn - $minCash + $P.VoucherValue + $optionProceeds

    if ($ID -eq 'D') {
        $distressVoucher = 0.85d * $P.VoucherValue
        $grossRecovery = $distressCash + $distressVoucher + $fixedAssetSaleRecovery + $distressRights + $distressOther
        $residual = $grossRecovery - $openingDebt - $distressTradeClaims - $distressCosts
        $discounted = $residual * (Get-DiscountFactor $rate 3)
        return [pscustomobject]@{ ID = $ID; Probability = $terms[$ID].Probability; Value = [Math]::Max(0d, $discounted / $P.Shares); Unfloored = $discounted / $P.Shares; Equity = $discounted; RecoveryAssets = $grossRecovery; RecoveryResidual = $residual }
    }

    $term = $terms[$ID]
    $inputYears = @(Read-Path $paths[$ID])
    $debt = $openingDebt
    $plant = $openingPlant
    $openingOpLiabilities = $openingAp + $openingAccruals + $openingDeferred + $openingOtherOpLiability
    $nwc = $openingAr + $openingInventory + $openingPrepayAndContractAssets - $openingOpLiabilities
    $previousEquity = $minCash + $nwc + $plant + $openingOtherOpAssets + $fixedROU - $fixedLease - $debt - $fixedMinority
    $nol = $openingFederalModernNol * $P.FederalNOLUse
    $credits = $openingFederalCredits * $P.FederalCreditUse
    $discountFactor = 1d
    $pv = 0d
    $priorRevenue = 0d
    $outputYears = [Collections.Generic.List[object]]::new()
    $preFadeRatios = @{}

    for ($index = 0; $index -lt $inputYears.Count; $index++) {
        $year = $index + 1
        $yearInput = $inputYears[$index]
        $launchFactor = if ($year -le $launchFactors.Count) { $launchFactors[$index] } else { 1d }
        $usUnits = $yearInput.USu * $P.USUnits * $launchFactor
        $intlUnits = $yearInput.Internationalu * $P.Intl
        $dimerUnits = $yearInput.Dimeru * $P.Dimer
        $us = $usUnits * $yearInput.USp * $P.USNet
        $fcs = $yearInput.FCSu * $yearInput.FCSp
        $intl = $intlUnits * $yearInput.Internationalp
        $rare = $yearInput.Rareu * $yearInput.Rarep
        $dimer = $dimerUnits * $yearInput.Dimerp
        $product = $us + $fcs + $intl + $rare + $dimer
        $scheduledSarepta = if ($year -le 4) { [Math]::Min($yearInput.Sarepta, 50d) } else { 0d }
        $scheduledNovartis = if ($year -eq 1) { 70d } elseif ($year -eq 2) { 22d } else { 0d }
        $sarepta = $scheduledSarepta + ($yearInput.Sarepta - $scheduledSarepta) * $P.OtherDeal
        $novartis = $scheduledNovartis + ($yearInput.Novartis - $scheduledNovartis) * $P.OtherDeal
        $takeda = $yearInput.Takeda * $P.OtherDeal
        $china = $yearInput.China * $P.OtherDeal
        $otherPartners = ($yearInput.OtherPartner + $yearInput.Supplements) * $P.OtherDeal
        $collab = $sarepta + $novartis + $takeda + $china + $otherPartners
        $revenue = $product + $collab

        # Unit costs fade as validation, internal production and throughput improve.
        $costPerPloz = [Math]::Max(3.05d, 5.8d - 0.45d * ($year - 1))
        if ($ID -in @('B','R','L')) { $costPerPloz += 0.65d }
        $productCost = ($costPerPloz * ($usUnits + $yearInput.FCSu + $intlUnits) + 18d * $yearInput.Rareu + 0.90d * $dimerUnits) * $P.Mfg
        $partnerCost = 0.12d * $sarepta + 0.08d * $novartis
        $rdFactor = if ($year -le 4) { $P.EarlyRD } else { $P.MatureRD }
        $rd = $yearInput.RD * $rdFactor
        $sga = $yearInput.SGA * $P.FieldSGA
        $legal = $yearInput.Legal * ($P.Litigation / 150d)
        $ebit = $revenue - $productCost - $partnerCost - $rd - $sga - $legal
        $da = $yearInput.DA
        $capex = $yearInput.Capex * $P.Plant
        $sbc = 0.07d * ($rd + $sga)

        # The working capital drivers are recorded gross for the operating balance sheet.
        $ar = (0.10d * $product + 0.13d * $collab) * $P.WC
        $inv = (4d + 0.26d * $productCost) * $P.WC
        $prepay = (0.052d * ($rd + $sga) + 0.08d * $collab) * $P.WC
        $ap = 0.12d * $productCost + 0.025d * ($rd + $sga)
        $accrual = 0.105d * ($rd + $sga) + 0.055d * $product
        $deferred = $yearInput.Deferred
        $otherLiability = $openingOtherOpLiability

        if ($year -eq $term.Prefade) {
            $preFadeRatios = @{
                Margin = $ebit / $revenue; Capex = $capex / $revenue; DA = $da / $revenue
                AR = $ar / $revenue; Inventory = $inv / $revenue; Prepay = $prepay / $revenue
                AP = $ap / $revenue; Accrual = $accrual / $revenue; OtherLiability = $otherLiability / $revenue
            }
        }
        if ($Case -eq 'PreFade' -and $year -gt $term.Prefade) {
            $ebit = $preFadeRatios.Margin * $revenue
            $sga = $revenue - $productCost - $partnerCost - $rd - $legal - $ebit
            $capex = $preFadeRatios.Capex * $revenue
            $da = $preFadeRatios.DA * $revenue
            $ar = $preFadeRatios.AR * $revenue
            $inv = $preFadeRatios.Inventory * $revenue
            $prepay = $preFadeRatios.Prepay * $revenue
            $ap = $preFadeRatios.AP * $revenue
            $accrual = $preFadeRatios.Accrual * $revenue
            $otherLiability = $preFadeRatios.OtherLiability * $revenue
        }
        $newNwc = $ar + $inv + $prepay - $ap - $accrual - $deferred - $otherLiability
        $deltaNwc = $newNwc - $nwc
        $nwc = $newNwc
        $otherReinvestment = 0d
        $netInvestment = $capex - $da + $deltaNwc + $otherReinvestment
        $plant += $capex - $da
        $refiRate = $term.Refi + $P.RefiShift
        $interest = if ($year -le 5) { $existingTerm * $nearTermCoupon } elseif ($year -eq 6) {
            ($debt - $noteDebt + (1d - 35d / 365d) * ($noteDebt - $term.Paydown6)) * $refiRate
        } else { $debt * $refiRate }
        $repayment = if ($year -eq 5) { $term.Paydown5 } elseif ($year -eq 6) { $term.Paydown6 } else { 0d }
        $draw = 0d
        if ($term.Borrow -and $year -ge 7 -and $Case -ne 'NoBorrow') {
            $capacity = [Math]::Max(0d, [Math]::Min(2d * ($ebit + $da), 1500d) - $debt)
            $draw = [Math]::Min($capacity, [Math]::Max(0d, $L * $netInvestment))
        }
        $netBorrow = $draw - $repayment
        $debt += $netBorrow

        $pretax = $ebit - $interest
        $tax = Get-AnnualTax $pretax $P.Tax $nol $credits
        $nol = $tax.Nol
        $credits = $tax.Credits
        $minority = $china * 0.65d * (1d - $P.Tax) * $chinaMinority
        $ni = $pretax - $tax.Tax - $minority
        $owner = $ni - $netInvestment + $netBorrow
        $discountFactor /= 1d + $rate
        $present = $owner * $discountFactor
        $pv += $present

        $asset = $minCash + $ar + $inv + $prepay + $plant + $openingOtherOpAssets + $fixedROU
        $opLiab = $ap + $accrual + $deferred + $otherLiability + $fixedLease
        $equity = $previousEquity + $ni - $owner
        $balanceCheck = $asset - $opLiab - $debt - $fixedMinority - $equity
        if ([Math]::Abs($balanceCheck) -gt 0.00001d) { throw "Balance failure $ID year $year : $balanceCheck" }
        $previousEquity = $equity

        $growth = if ($priorRevenue -eq 0d) { 0d } else { $revenue / $priorRevenue - 1d }
        $priorRevenue = $revenue
        $outputYears.Add([pscustomobject]@{
            Period = $year; US = $us; FCS = $fcs; Intl = $intl; Rare = $rare; Dimer = $dimer; Collab = $collab
            USUnits = $usUnits; IntlUnits = $intlUnits; DimerUnits = $dimerUnits; Revenue = $revenue; Growth = $growth
            Sarepta = $sarepta; Novartis = $novartis; Takeda = $takeda; China = $china; OtherPartners = $otherPartners
            COGS = $productCost + $partnerCost; RD = $rd; SGA = $sga; Legal = $legal; IncludedSBC = $sbc; EBIT = $ebit
            Margin = $ebit / $revenue; Interest = $interest; CashTax = $tax.Tax; Noncontrolling = $minority; NetIncome = $ni
            DA = $da; Capex = $capex; WCInvestment = $deltaNwc; OtherInvestment = $otherReinvestment; Borrow = $netBorrow
            OwnerCF = $owner; PV = $present; Cash = $minCash; AR = $ar; Inv = $inv; Prepay = $prepay; NetPPandE = $plant
            OtherOpAssets = $openingOtherOpAssets; ROU = $fixedROU; Assets = $asset; AP = $ap; Accrued = $accrual; Deferred = $deferred
            OtherOpLiab = $otherLiability; Lease = $fixedLease; OpLiab = $opLiab; NWC = $nwc; Debt = $debt
            NCI = $fixedMinority; Equity = $equity; Balance = $balanceCheck; NOL = $nol; Credits = $credits
        })
    }

    $last = $outputYears[$outputYears.Count - 1]
    $terminalRevenue = $last.Revenue * (1d + $g)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $nopat = $terminalEBIT * (1d - $P.Tax)
    $terminalInterest = $debt * ($term.Refi + $P.RefiShift)
    $terminalTaxable = $terminalEBIT - $terminalInterest
    $terminalTax = [Math]::Max(0d, $terminalTaxable * $P.Tax)
    $terminalNI = $terminalTaxable - $terminalTax - $last.Noncontrolling * (1d + $g)
    # No case qualifies for an excess-return perpetuity after the explicit period.
    $R = $rate
    $terminalInvestment = ($g / $R) * $nopat
    $terminalBorrow = 0d
    if ($term.Borrow -and $Case -ne 'NoBorrow') {
        # Borrow no faster than nominal debt can grow at constant leverage or the scenario's underwriting limit.
        $terminalCapacity = [Math]::Max(0d, 2d * ($terminalEBIT + $last.DA * (1d + $g)) - $debt)
        $terminalBorrow = [Math]::Min($terminalCapacity, [Math]::Max(0d, [Math]::Min($debt * $g, $L * $terminalInvestment)))
    }
    $terminalOwner = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($rate - $g)
    $pvTerminal = $terminalValue * $discountFactor
    $equityValue = $pv + $pvTerminal + $excess
    [pscustomobject]@{
        ID = $ID; Probability = $term.Probability; Value = [Math]::Max(0d, $equityValue / $P.Shares); Unfloored = $equityValue / $P.Shares
        Equity = $equityValue; Years = $outputYears; ExplicitPV = $pv; TerminalPV = $pvTerminal; Excess = $excess; Rate = $rate; R = $R
        ReinvestRate = $g / $R; TerminalRevenue = $terminalRevenue; TerminalEBIT = $terminalEBIT; TerminalNOPAT = $nopat
        TerminalNI = $terminalNI; TerminalInvest = $terminalInvestment; TerminalBorrow = $terminalBorrow; TerminalCF = $terminalOwner
        TerminalValue = $terminalValue; LastGrowth = $last.Growth; LastMargin = $last.Margin; Prefade = $term.Prefade
    }
}

function Get-Weighted($P, [decimal]$Shift = 0d, [string]$Case = 'Base') {
    $weighted = 0d
    $probability = 0d
    foreach ($id in @('A','B','C','R','L','D')) {
        $result = Invoke-Outcome $id $P $Shift $Case
        $weighted += $result.Value * $result.Probability
        $probability += $result.Probability
    }
    if ($probability -ne 1d) { throw 'Probability sum must be one.' }
    return $weighted
}

$base = foreach ($id in @('A','B','C','R','L','D')) { Invoke-Outcome $id $parameters }
$base | Select-Object ID, Probability,Value,Unfloored,Equity,ExplicitPV,TerminalPV,Excess,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalNI,TerminalInvest,TerminalBorrow,TerminalCF,TerminalValue,LastGrowth,LastMargin,ReinvestRate,RecoveryAssets,RecoveryResidual | Format-List
'Weighted value = {0:N4}; L = {1:P4}; FY26 reported ROIC = {2:P2}; FY26 ex-voucher ROIC = {3:P2}; FY25 reported ROIC = {4:P2}' -f (Get-Weighted $parameters), $L, (-707.171d / (($historicalCapital25 + $historicalDebt + $historicalEquity) / 2d)), (-492.171d / (($historicalCapital25 + $historicalDebt + $historicalEquity) / 2d)), (98.346d * (1d - $parameters.Tax) / (($historicalCapital24 + $historicalCapital25) / 2d))

$stubRevenue = $stub.FCS + $stub.Sarepta + $stub.Novartis + $stub.OtherPartner
$bridge = foreach ($result in $base) {
    if ($result.ID -eq 'D') { continue }
    $first = $result.Years[0]
    [pscustomobject]@{
        ID = $result.ID; StubRevenue = $stubRevenue; Revenue2027Fraction = $first.Revenue - $stubRevenue
        StubRD = $stub.RD; RD2027Fraction = $first.RD - $stub.RD
        StubSGA = $stub.SGA; SGA2027Fraction = $first.SGA - $stub.SGA
    }
}
$bridge | Format-Table -AutoSize
'FY26 Q4 derived: revenue {0:N3}, R&D {1:N3}, SG&A {2:N3}, EBIT excluding voucher {3:N3}.' -f ($yearRevenue - $q3NineMonthRevenue), ($parameters.CoreFY26Research - $q3NineMonthResearch), ($parameters.CoreFY26SGA - $q3NineMonthSGA), ($yearEBIT - $q3NineMonthEBIT + $paidVoucherFY26)

if ($Screen) {
    $screenResults = foreach ($key in $ranges.Keys) {
        $original = $parameters[$key]
        $endpoints = $ranges[$key]
        $parameters[$key] = $endpoints[0]
        $low = Get-Weighted $parameters
        $parameters[$key] = $endpoints[1]
        $high = Get-Weighted $parameters
        $parameters[$key] = $original
        [pscustomobject]@{ Input = $key; Base = $original; Low = $endpoints[0]; High = $endpoints[1]; ValueAtLow = $low; ValueAtHigh = $high; Spread = [Math]::Abs($high - $low) }
    }
    $screenResults | Sort-Object Spread -Descending | Format-Table -AutoSize
    if ($WriteSchedules) { $screenResults | Sort-Object Spread -Descending | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-evidence-screen.csv') }
}

$sensitivity = foreach ($id in @('A','B','C','R','L','D')) {
    [pscustomobject]@{ ID = $id; Minus100bp = (Invoke-Outcome $id $parameters (-0.01d)).Value; Plus100bp = (Invoke-Outcome $id $parameters 0.01d).Value
        NoNewBorrowing = (Invoke-Outcome $id $parameters 0d 'NoBorrow').Value; PreFade = (Invoke-Outcome $id $parameters 0d 'PreFade').Value }
}
$sensitivity | Format-Table -AutoSize

if ($WriteSchedules) {
    foreach ($result in $base) {
        if ($result.ID -eq 'D') { continue }
        $result.Years | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-schedule-$($result.ID).csv")
    }
    $base | Select-Object -Property * -ExcludeProperty Years | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-values.csv')
    $sensitivity | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
}
