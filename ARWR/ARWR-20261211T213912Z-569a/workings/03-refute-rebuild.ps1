# Independent reconstruction. All currency values are USD millions, shares in millions.
param([switch]$Write)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1') # Dated operating drivers only.

$ids = @('A','B','C','R','L','D')
$names = @{ A='Competitive Access'; B='Persistent Step Therapy'; C='Cardiovascular Expansion'; R='Label Setback'; L='Patent Impairment'; D='Financial Restructuring' }
$valuationDay = [datetime]'2026-12-11'
$termMaturity = [datetime]'2031-11-02'
$noteMaturity = [datetime]'2032-01-15'
$treasury = 0.0493d
$erp = 0.0462d
$g = 0.03d
$shares = (141368004d + 917441d + 1550387d + 5756615d + 196885d + 754965d) / 1000000d
$settledUnits = 625000d
$taxSharesWithheld = 337188d
$reportedWithholdingValue = 47.70d
$currentShares = (141368004d + $settledUnits - $taxSharesWithheld + 917441d + 1550387d + 5756615d - $settledUnits + 196885d + 754965d) / 1000000d
$withholdingCash = $taxSharesWithheld * $reportedWithholdingValue / 1000000d
$exercise = 754965d * 33.94d / 1000000d
$septParent = 29.278d + 1130.248d - 4.2d
$refiUse = 404.4d + 8d - 400d
$minCash = 125d
$excess = $septParent - $refiUse - 165d - $minCash + 200d + $exercise
$currentExcess = $excess - $withholdingCash
$termFace = 400d
$noteFace = 700d
$loanCoupon = 0.097d
$local = 0.4d + 6.4d
$localInterest = 0.4d * 0.035d + 6.4d * 0.025d
$bookDebt = 40d + 155.4d + 683.484d
$bookEquity = 50.313d + 0.191d
$deferral = 91.648d + 21.337d - 20d
$plant = 371.311d - 6d
$otherAssets = 5.161d + 10.345d + 4.2d + 58.341d
$bisirnaCarryingValue = 7.5d
$leases = 5.499d + 115.814d
$minority = 0.191d
$stateTax = 0.03d
$federalTax = 0.21d
$taxRate = $stateTax + $federalTax
$openingNOL = (635.4d - 20.6d) * 0.75d
$openingCredits = 110.2d * 0.5d
$forecastSizes = @{A=@(1020d,1650d); B=@(500d,650d); C=@(1050d,3600d); R=@(245d,355d); L=@(330d,640d)}
$raw = @{}
foreach ($id in $ids[0..4]) {
    $raw[$id] = @($paths[$id].Trim() -split '\r?\n' | ForEach-Object {
        ,@($_.Trim() -split '\s+' | ForEach-Object { [decimal]::Parse($_, [Globalization.CultureInfo]::InvariantCulture) })
    })
}

function PVFactor([decimal]$rate, [int]$years) {
    $factor = 1d
    for ($i = 0; $i -lt $years; $i++) { $factor *= 1d + $rate }
    1d / $factor
}

if (100d * (PVFactor 0.25d 2) -ne 64d -or (400d * .097d) -ne 38.8d -or $shares -ne 150.544297d) {
    throw 'Known arithmetic check failed.'
}

function CashTax([decimal]$income, [decimal]$nol, [decimal]$credit) {
    if ($income -le 0d) { return 0d, ($nol - $income), $credit }
    $offset = [Math]::Min($nol, 0.8d * $income)
    $federal = $federalTax * ($income - $offset)
    $creditUsed = [Math]::Min($credit, $federal * 0.75d)
    ($stateTax * $income + $federal - $creditUsed), ($nol - $offset), ($credit - $creditUsed)
}

function Rebuild([string]$id, [int]$revision = 8, [decimal]$rate = ($treasury + $erp), [string]$case = 'Base') {
    $p = $terms[$id]
    $denominator = if ($revision -ge 6) { $currentShares } else { $shares }
    $excessAssets = if ($revision -ge 6) { $currentExcess } else { $excess }
    if ($id -eq 'D') {
        $residual = (75d + 170d + 125d + 300d + 30d) - (400d + 700d + 90d + 45d)
        return [pscustomobject]@{ID=$id; Probability=$p.Probability; Equity=$residual * (PVFactor $rate 3); Value=0d; Raw=$residual * (PVFactor $rate 3) / $denominator}
    }
    $localOpening = if ($revision -ge 5) { $local } else { 0d }
    $operatingOtherAssets = if ($revision -ge 7) { $otherAssets - $bisirnaCarryingValue } else { $otherAssets }
    $otherLiab = 7.007d - $localOpening
    $actualBookDebt = $bookDebt + $localOpening
    $leverage = $actualBookDebt / ($actualBookDebt + $bookEquity)
    $debt = $termFace + $noteFace + $localOpening
    $netPlant = $plant
    $nwc = 9.933d + 9.075d + 31.576d + 45.651d - 30.149d - 104.021d - 33.016d - $deferral - $otherLiab
    $book = $minCash + $localOpening + $netPlant + $operatingOtherAssets + $nwc - $leases - $debt - $minority
    $nol = $openingNOL
    $credits = $openingCredits
    $discount = 1d
    $pv = 0d
    $previousSales = 0d
    $rows = @()
    $limit = $raw[$id].Count
    for ($year = 1; $year -le $limit; $year++) {
        $v = $raw[$id][$year - 1]
        if ($v.Count -ne 22) { throw "Invalid driver count in $id/$year" }
        $timeFactor = if ($year -le 3) { $launchFactors[$year - 1] } else { 1d }
        $usPaid = $v[0] * $timeFactor
        $plozPaid = $usPaid + $v[2] + $v[4]
        $us = $usPaid * $v[1]
        $fcs = $v[2] * $v[3]
        $intl = $v[4] * $v[5]
        $rare = $v[6] * $v[7]
        $dimer = $v[8] * $v[9]
        $products = $us + $fcs + $intl + $rare + $dimer
        $sareptaFee = if ($year -le 4) { [Math]::Min($v[10], 50d) } else { 0d }
        $prepaidNovartis = if ($year -eq 1) { 70d } elseif ($year -eq 2) { 22d } else { 0d }
        $sarepta = $sareptaFee + 0.94d * ($v[10] - $sareptaFee)
        $novartis = $prepaidNovartis + 0.94d * ($v[11] - $prepaidNovartis)
        $foreignPartner = 0.94d * $v[13]
        $partners = $sarepta + $novartis + $foreignPartner + 0.94d * ($v[12] + $v[14] + $v[15])
        $sales = $products + $partners
        $costPerPatient = [Math]::Max(3.05d, 5.8d - 0.45d * ($year - 1))
        if ($id -in @('B','R','L')) { $costPerPatient += 0.65d }
        $unitCosts = $costPerPatient * $plozPaid + 18d * $v[6] + 0.9d * $v[8]
        $dealCosts = 0.12d * $sarepta + 0.08d * $novartis
        $research = $v[16]
        if ($year -ge 5) { $research *= 1.08d }
        $admin = $v[17]
        $expense = $research + $admin
        $ebit = $sales - $unitCosts - $dealCosts - $expense - $v[21]
        $spend = $v[18]
        $da = $v[19]
        $closingDeferred = $v[20]
        $closingOther = $otherLiab
        $partnerReceivableBase = if ($revision -ge 8) { $partners - $prepaidNovartis } else { $partners }
        $receivables = 0.1d * $products + 0.13d * $partnerReceivableBase
        $inventory = 4d + 0.26d * $unitCosts
        $prepaids = 0.052d * $expense + 0.08d * $partnerReceivableBase
        $payables = 0.12d * $unitCosts + 0.025d * $expense
        $accrued = 0.105d * $expense + 0.055d * $products
        if ($year -eq $p.Prefade) {
            $freeze = @($ebit, $spend, $da, $receivables, $inventory, $prepaids, $payables, $accrued, $closingOther, $closingDeferred)
            $freezeSales = $sales
        }
        if ($case -eq 'PreFade' -and $year -gt $p.Prefade) {
            $scale = $sales / $freezeSales
            $ebit,$spend,$da,$receivables,$inventory,$prepaids,$payables,$accrued,$closingOther = @($freeze[0..8] | ForEach-Object { $_ * $scale })
            $admin = $sales - $ebit - $research - $unitCosts - $dealCosts - $v[21]
            if ($revision -ge 4) { $closingDeferred = $freeze[9] * $scale }
        }
        $opLiab = $payables + $accrued + $closingOther + $closingDeferred + $leases
        $nextNWC = $receivables + $inventory + $prepaids - ($opLiab - $leases)
        $reserveRelease = if ($year -eq 1) { $localOpening } else { 0d }
        $wcChange = $nextNWC - $nwc - $reserveRelease
        $investment = $spend - $da + $wcChange
        $nwc = $nextNWC
        $netPlant += $spend - $da

        $repay = 0d
        $interest = $termFace * $loanCoupon
        if ($year -eq 5) {
            $repay = $p.Paydown5
            if ($revision -ge 1) {
                $yearStart = $valuationDay.AddYears(4)
                $yearEnd = $valuationDay.AddYears(5)
                $fraction = [decimal]($termMaturity - $yearStart).Days / [decimal]($yearEnd - $yearStart).Days
                $interest = $termFace * $loanCoupon * $fraction + ($termFace - $repay) * $p.Refi * (1d - $fraction)
            }
        } elseif ($year -eq 6) {
            $repay = $p.Paydown6
            $days = if ($revision -ge 1) { [decimal]($valuationDay.AddYears(6) - $valuationDay.AddYears(5)).Days } else { 365d }
            $notRefinanced = [decimal]($noteMaturity - $valuationDay.AddYears(5)).Days / $days
            $interest = ($debt - $noteFace + (1d - $notRefinanced) * ($noteFace - $repay)) * $p.Refi
        } elseif ($year -gt 6) {
            $interest = $debt * $p.Refi
        }
        if ($year -eq 1 -and $localOpening -gt 0d) {
            $repay += $localOpening
            $interest += $localInterest
        }
        $draw = 0d
        if ($year -ge 7 -and $p.Borrow -and $case -ne 'NoBorrow') {
            $ceiling = [Math]::Min(1500d, 2d * ($ebit + $da)) - $debt
            $draw = [Math]::Max(0d, [Math]::Min($ceiling, $investment * $leverage))
        }
        $deltaDebt = $draw - $repay
        $debt += $deltaDebt
        $tax,$nol,$credits = CashTax ($ebit - $interest) $nol $credits
        $minorityLocalInterest = if ($year -eq 1 -and $localOpening -gt 0d) { $localInterest } else { 0d }
        $incomeMinority = ($foreignPartner * 0.65d - $minorityLocalInterest) * (1d - $taxRate) * 0.4362d
        $income = $ebit - $interest - $tax - $incomeMinority
        $owner = $income - $investment + $deltaDebt
        $discount /= 1d + $rate
        $pv += $owner * $discount
        $book += $income - $owner
        $assets = $netPlant + $minCash + $operatingOtherAssets + $receivables + $inventory + $prepaids
        $balance = $assets - $opLiab - $debt - $minority - $book
        if ([Math]::Abs($balance) -gt 0.000000001d) { throw "$id/$year didn't balance" }
        $growth = if ($year -gt 1) { $sales / $previousSales - 1d } else { 0d }
        $previousSales = $sales
        $rows += [pscustomobject]@{ ID=$id; Period=$year; US=$us; FCS=$fcs; Intl=$intl; Rare=$rare; Dimer=$dimer; Partner=$partners
            Revenue=$sales; COGS=$unitCosts+$dealCosts; RD=$research; SGA=$admin; Legal=$v[21]; SBC=0.07d*($research+$admin)
            EBIT=$ebit; Margin=$ebit/$sales; Growth=$growth; Interest=$interest; Tax=$tax; Minority=$incomeMinority; NI=$income
            DA=$da; Capex=$spend; DeltaWC=$wcChange; CashReserveRelease=$reserveRelease; Investment=$investment; NetBorrow=$deltaDebt; Debt=$debt
            OwnerCF=$owner; PV=$owner*$discount; NWC=$nwc; Receivables=$receivables; Inventory=$inventory; Prepaids=$prepaids
            Payables=$payables; Accrued=$accrued; Deferred=$closingDeferred; OtherLiability=$closingOther; Assets=$assets; OpLiab=$opLiab
            NetPlant=$netPlant; OperatingCash=$minCash; OtherAssets=$operatingOtherAssets; Leases=$leases; Book=$book; NCI=$minority; Balance=$balance
            NOL=$nol; Credits=$credits }
    }

    $terminalEbit = $ebit * (1d + $g)
    $terminalNopat = $terminalEbit * (1d - $taxRate)
    $terminalInvest = $g / $rate * $terminalNopat
    $terminalBorrow = 0d
    if ($p.Borrow -and $case -ne 'NoBorrow') {
        $terminalCapacity = 2d * ($terminalEbit + (1d + $g) * $da) - $debt
        $terminalBorrow = [Math]::Max(0d, [Math]::Min($terminalCapacity, [Math]::Min($debt * $g, $leverage * $terminalInvest)))
    }
    $futureNI = ($terminalEbit - $debt * $p.Refi) * (1d - $taxRate) - $incomeMinority * (1d + $g)
    $ownerTerminal = $futureNI - $terminalInvest + $terminalBorrow
    $terminal = $ownerTerminal / ($rate - $g)
    $flatDebtAdjustment = 0d
    if ($revision -ge 2) {
        $flatInterest = ($debt - $terminalBorrow / $g) * $p.Refi * (1d - $taxRate)
        $flatDebtAdjustment = $flatInterest * (1d / ($rate - $g) - 1d / $rate)
    }

    $shield = 0d
    $shieldRows = @()
    if ($revision -ge 3) {
        $i = 0
        $carryDebt = $debt
        $carryEbit = $terminalEbit
        $carryDraw = $terminalBorrow
        $carryDiscount = 1d
        while ($nol -gt 0.000001d -or $credits -gt 0.000001d) {
            $i++
            if ($i -gt 100) { throw "${id}: tax shield schedule did not terminate." }
            $calendarYear = $valuationDay.Year + $limit + $i
            if ($calendarYear -ge 2042) { $credits = 0d }
            $taxable = $carryEbit - $carryDebt * $p.Refi
            $tax,$nol,$credits = CashTax $taxable $nol $credits
            $saving = [Math]::Max(0d, $taxable * $taxRate) - $tax
            $carryDiscount /= 1d + $rate
            $shield += $saving * $carryDiscount
            $shieldRows += [pscustomobject]@{ID=$id; Year=$calendarYear; Taxable=$taxable; Saving=$saving; RemainingNOL=$nol; RemainingCredits=$credits}
            $carryEbit *= 1d + $g
            $carryDebt += $carryDraw
            $carryDraw *= 1d + $g
        }
    }
    $pvTerminal = ($terminal + $flatDebtAdjustment + $shield) * $discount
    $equity = $pv + $pvTerminal + $excessAssets
    [pscustomobject]@{ID=$id; Probability=$p.Probability; Equity=$equity; Value=[Math]::Max(0d,$equity/$denominator); Raw=$equity/$denominator
        ExplicitPV=$pv; TerminalPV=$pvTerminal; Excess=$excessAssets; LastDebt=$debt; TerminalEBIT=$terminalEbit; NOPAT=$terminalNopat
        TerminalNI=$futureNI; TerminalInvest=$terminalInvest; TerminalBorrow=$terminalBorrow; TerminalOwner=$ownerTerminal
        Gordon=$terminal; DebtCorrection=$flatDebtAdjustment; Shield=$shield; Terminal=$terminal+$flatDebtAdjustment+$shield
        LastNOL=$rows[-1].NOL; LastCredits=$rows[-1].Credits; ShieldYears=$shieldRows.Count; ShieldRows=$shieldRows; Rows=$rows}
}

$original = @(foreach ($id in $ids) { Rebuild $id 0 })
$final = @(foreach ($id in $ids) { Rebuild $id })
$stages = @(for ($revision = 0; $revision -le 8; $revision++) {
    foreach ($id in $ids) {
        $o = Rebuild $id $revision
        [pscustomobject]@{Finding=$revision; ID=$id; Probability=$o.Probability; Value=$o.Value; Raw=$o.Raw}
    }
})
$senses = @(foreach ($id in $ids) {
    [pscustomobject]@{ ID=$id; Minus100=(Rebuild $id 8 ($treasury+$erp-0.01d)).Value; Plus100=(Rebuild $id 8 ($treasury+$erp+0.01d)).Value
        NoBorrow=(Rebuild $id 8 ($treasury+$erp) 'NoBorrow').Value; PreFade=(Rebuild $id 8 ($treasury+$erp) 'PreFade').Value
        PriorPreFade=(Rebuild $id 0 ($treasury+$erp) 'PreFade').Value }
})
$original | Select-Object ID,Value,Raw,ExplicitPV,TerminalPV | Format-Table -AutoSize
$final | Select-Object ID,Value,Raw,ExplicitPV,TerminalPV,DebtCorrection,Shield,ShieldYears | Format-Table -AutoSize
$senses | Format-Table -AutoSize

$weights = @(for ($revision = 0; $revision -le 8; $revision++) {
    $total = 0d
    $prob = 0d
    foreach ($row in ($stages | Where-Object Finding -eq $revision)) {
        $total += $row.Probability * $row.Value
        $prob += $row.Probability
    }
    if ([Math]::Abs($prob - 1d) -gt 0.000000001d) { throw 'Probability total failed.' }
    [pscustomobject]@{Finding=$revision; W=$total; P=$prob}
})
$weights | Format-Table -AutoSize

foreach ($o in $final[0..4]) {
    $size = $forecastSizes[$o.ID]
    '{0} P5 {1:N3} ({2:P2}), P10 {3:N3} ({4:P2})' -f $o.ID, $o.Rows[4].Revenue, ($o.Rows[4].Revenue/$size[0]-1d), $o.Rows[9].Revenue, ($o.Rows[9].Revenue/$size[1]-1d)
}
'L base = {0:P6}; L corrected = {1:P6}; excess = {2:N8}; shares = {3:N6}; withholding = {4:N8}' -f ($bookDebt/($bookDebt+$bookEquity)), (($bookDebt+$local)/($bookDebt+$local+$bookEquity)), $currentExcess, $currentShares, $withholdingCash

# Compare only after the driver-based runs have finished.
$baseline = @(Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv'))
$fields = [ordered]@{Revenue='Revenue'; EBIT='EBIT'; Interest='Interest'; NI='NetIncome'; DA='DA'; Capex='Capex'; DeltaWC='WCInvestment'; NetBorrow='Borrow'; OwnerCF='OwnerCF'; PV='PV'; Assets='Assets'; Debt='Debt'; Book='Equity'}
$checked = 0
for ($i = 0; $i -lt $ids.Count; $i++) {
    $o = $original[$i]
    if ($o.ID -ne $baseline[$i].ID -or [Math]::Abs($o.Raw - [decimal]$baseline[$i].Unfloored) -gt 0.000000001d) {
        throw 'Published unfloored value failed reproduction.'
    }
    if ($o.ID -eq 'D') { continue }
    $oldRows = @(Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$($o.ID).csv"))
    if ($oldRows.Count -ne $o.Rows.Count) { throw 'Published period count disagrees.' }
    for ($j = 0; $j -lt $o.Rows.Count; $j++) {
        foreach ($field in $fields.Keys) {
            $fieldInModel = $fields[$field]
            if ([Math]::Abs([decimal]$o.Rows[$j].$field - [decimal]$oldRows[$j].$fieldInModel) -gt 0.000000001d) {
                throw "Published $field did not reproduce for $($o.ID) period $($j + 1)."
            }
        }
        $checked++
    }
}
"Reproduced $checked published forecast periods across $($fields.Count) fields and all six original unfloored values."

if ($Write) {
    $final | Select-Object -Property * -ExcludeProperty Rows,ShieldRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $stages | Export-Csv (Join-Path $PSScriptRoot '03-refute-change-stages.csv') -NoTypeInformation
    $senses | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $weights | Export-Csv (Join-Path $PSScriptRoot '03-refute-weights.csv') -NoTypeInformation
    foreach ($o in $final[0..4]) {
        $o.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$($o.ID).csv") -NoTypeInformation
    }
    $final[0..4] | ForEach-Object { $_.ShieldRows } | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal-tax.csv') -NoTypeInformation
}

