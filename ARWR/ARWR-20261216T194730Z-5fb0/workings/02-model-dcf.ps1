param([switch] $Initial, [switch] $Schedules, [switch] $SkipRanges)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Sum-Decimal($Values) {
    [decimal] $total = 0
    foreach ($value in $Values) { $total += [decimal] $value }
    $total
}

function Get-Point($Points, [int] $Period) {
    if ($Points.ContainsKey($Period)) { return [decimal] $Points[$Period] }
    $before = 0
    $after = 100
    foreach ($key in $Points.Keys) {
        if ($key -lt $Period -and $key -gt $before) { $before = $key }
        if ($key -gt $Period -and $key -lt $after) { $after = $key }
    }
    if ($before -eq 0 -or $after -eq 100) { throw "Missing forecast anchor in period $Period." }
    [decimal] $weight = [decimal] ($Period - $before) / ($after - $before)
    [decimal] $Points[$before] + $weight * ([decimal] $Points[$after] - $Points[$before])
}

function Get-NetWorkingCapital($Balance) {
    $Balance.AR + $Balance.Inventory + $Balance.Prepaid + $Balance.Contract + $Balance.Other - $Balance.AP - $Balance.Accrual - $Balance.Payroll - $Balance.OtherLiability - $Balance.Deferred
}

function Get-OperatingAssets($Balance) {
    $minimumCash + $restrictedCash + $Balance.AR + $Balance.Inventory + $Balance.Prepaid + $Balance.Contract + $Balance.Other + $Balance.Equipment + $Balance.IP + $Balance.ROU + $Balance.Voucher
}

function Get-OperatingLiabilities($Balance) {
    $Balance.AP + $Balance.Accrual + $Balance.Payroll + $Balance.OtherLiability + $Balance.Deferred + $Balance.Lease
}

function Get-Discount([decimal] $Rate, [int] $Periods) {
    [decimal] $factor = 1
    for ($period = 1; $period -le $Periods; $period++) { $factor /= 1 + $Rate }
    $factor
}

# Check a known result before calculating model outputs.
[decimal] $check = 121 * (Get-Discount 0.10d 2)
if ([decimal]::Round($check, 12) -ne 100d) { throw 'Discount factor arithmetic failed.' }
$r = $treasury + $erp
$base = @{}
foreach ($key in $ranges.Keys) { $base[$key] = $ranges[$key][0] }
$base.Growth = $g
$base.RefinancingRate = $matureInterest
$base.StubBurn = $unreportedCashUse
$base.VoucherCash = $voucher
if (!$Initial) { foreach ($key in $revisions.Keys) { $base[$key] = $revisions[$key] } }
$historical26 = $openingAssets.Clone()
$historical26.Deferred = $historical26.DeferredSeptember
$historical26.ROU = $oldRou
$historical26.Lease = $oldLease
$historical26.Voucher = 0d
$ic26 = (Get-OperatingAssets $historical26) - (Get-OperatingLiabilities $historical26)
$ic25 = Sum-Decimal $historicalCapital[2025]
$ic24 = Sum-Decimal $historicalCapital[2024]
$L = $oldBookDebt / $ic26
$effectiveL = 0d

function Get-Drivers([string] $ID, [int] $Period, $Inputs) {
    $case = $profiles[$ID]
    $lipid = $case
    if ($ID -in @('C','H') -or ($ID -in @('E','G') -and $Period -le 5)) { $lipid = $profiles.A }
    $p = [Math]::Min($Period, 19)
    $growth = 1d
    if ($Period -eq 20) { $growth = 1d + $Inputs.Growth }
    $us = (Get-Point $lipid.US $p) * $growth
    $usPrice = Get-Point $lipid.Price $p
    $foreign = (Get-Point $lipid.Foreign $p) * $Inputs.ExUSScale * $growth
    $foreignPrice = Get-Point $lipid.ForeignPrice $p
    $fcs = (Get-Point $lipid.Fcs $p) * $Inputs.FcsScale * $growth
    $program = Get-Point $lipid.Program $p
    $cashCollab = (Get-Point $lipid.Contract $p) * $Inputs.PartnerPayments * $growth
    $researchAnchors = $lipid.Research
    if ($Inputs.TransferSpend) {
        $transferCase = $ID
        if ($ID -in @('C','H') -or ($ID -in @('E','G') -and $Period -le 5)) { $transferCase = 'A' }
        if ($transferResearch.ContainsKey($transferCase)) { $researchAnchors = $transferResearch[$transferCase] }
    }
    $research = (Get-Point $researchAnchors $p) * $Inputs.CashResearch * $growth
    $field = (Get-Point $lipid.Field $p) * $Inputs.FieldCost * $growth
    $capex = (Get-Point $lipid.Capex $p) * $Inputs.CapitalSpend * $growth
    $novartis = 0d
    switch ($p) { 1 {$novartis=70d} 2 {$novartis=25d} 3 {$novartis=3d} }
    if ($p -eq 1) {
        $fiscalGroup = 'A'
        if ($ID -in @('B','D')) { $fiscalGroup = $ID }
        $remainingFiscal = $periodOne2027[$fiscalGroup]
        $us = $periodOneStub.US + $remainingFiscal.US
        $foreign = ($periodOneStub.Foreign + $remainingFiscal.Foreign) * $Inputs.ExUSScale
        $fcs = ($periodOneStub.Fcs + $remainingFiscal.Fcs) * $Inputs.FcsScale
        $cashCollab = ($periodOneStub.Contract + $remainingFiscal.Contract) * $Inputs.PartnerPayments
        $novartis = $periodOneStub.Novartis + $remainingFiscal.Novartis
        $research = ($periodOneStub.Research + $remainingFiscal.Research) * $Inputs.CashResearch
        $field = ($periodOneStub.Field + $remainingFiscal.Field) * $Inputs.FieldCost
        $capex = ($periodOneStub.Capex + $remainingFiscal.Capex) * $Inputs.CapitalSpend
    }

    if ($ID -eq 'B') {
        $us *= $Inputs.RestrictedPaid
        $usPrice *= $Inputs.RestrictedPrice
    } else {
        if ($p -le 11 -and ($ID -notin @('E','G') -or $p -le 6)) {
            $us *= $Inputs.BroadPaid
            $usPrice *= $Inputs.BroadPrice
        } else {
            $us *= $Inputs.PostCliffSales
        }
    }
    if ($p -le 4) {
        $rampWeight = (5d - [decimal] $p) / 4d
        $us *= 1d + ($Inputs.LaunchPaid - 1d) * $rampWeight
        $foreign *= 1d + ($Inputs.LaunchPaid - 1d) * $rampWeight
    }
    if ($p -ge 13) { $foreign *= $Inputs.PostCliffSales }

    # Net product volumes by indication and channel, then named partner economics.
    $usRevenue = $us * $usPrice
    $foreignRevenue = $foreign * $foreignPrice
    $DM1 = (Get-Point $programs.DM1 $p) * $program * 0.12d * $growth * $Inputs.PartnerRoyalty
    $takedaUS = (Get-Point $programs.TakedaUS $p) * $program * 0.52d * 0.50d * $growth * $Inputs.PartnerRoyalty
    $takedaForeign = (Get-Point $programs.TakedaForeign $p) * $program * 0.225d * $growth * $Inputs.PartnerRoyalty
    $china = (Get-Point $programs.China $p) * $program * 0.12d * $growth * $Inputs.PartnerRoyalty
    $zodasiran = (Get-Point $programs.Zodasiran $p) * $program * $growth
    $replacement = (Get-Point $programs.Replacement $p) * $program * $growth * $Inputs.PartnerRoyalty
    if ($ID -eq 'D') { $cashCollab += (Get-Point $case.Rescue $p) * $Inputs.RescueLicenses }
    if ($p -le 4) {
        $sareptaFee = 60d - 10d * $p
        if ($Inputs.ContractFees) { $sareptaFee = 50d }
        $cashCollab += $sareptaFee
    }
    $obesityPatients = 0d
    $obesityNetPrice = 0d
    $obesityUS = 0d
    $obesityPartner = 0d
    $obesityLicense = 0d
    if ($ID -eq 'C') {
        $obesityPatients = (Get-Point $obesity.US $p) * $Inputs.ObesityPaid * $growth
        $obesityNetPrice = $Inputs.ObesityNet * (Get-Point $obesity.PriceFactor $p)
        $obesityUS = $obesityPatients * $obesityNetPrice
        $obesityPartner = (Get-Point $obesity.ExUS $p) * $Inputs.ObesityPaid * $growth
        $obesityLicense = (Get-Point $obesity.License $p) * $Inputs.PartnerPayments
        $research += (Get-Point $obesity.Research $p) * $Inputs.CashResearch * $growth
        $field += (Get-Point $obesity.Field $p) * $Inputs.FieldCost * $growth
        $capex += (Get-Point $obesity.Capex $p) * $Inputs.CapitalSpend * $growth
    }
    $product = $usRevenue + $foreignRevenue + $fcs + $zodasiran + $obesityUS
    $licensed = $DM1 + $takedaUS + $takedaForeign + $china + $replacement + $cashCollab + $novartis + $obesityPartner + $obesityLicense
    $revenue = $product + $licensed

    # Cash manufacturing cost per equivalent, plus idle capacity and partner delivery costs.
    $usUnitCost = Get-Point @{1=8.5d;3=7.6d;5=6.9d;10=6.3d;19=6.5d} $p
    $internationalUnitCost = Get-Point @{1=6d;5=4.8d;10=4.5d;19=4.5d} $p
    $obesityUnitCost = Get-Point @{1=2.5d;7=2.5d;10=2.05d;19=2.15d} $p
    $factory = 8d + [Math]::Min(16d, 0.012d * $product)
    if ($ID -eq 'D') { $factory = 3d }
    $productCost = ($us * $usUnitCost + $foreign * $internationalUnitCost + $fcs / 28d * 6.5d + $zodasiran * 0.24d + $obesityPatients * $obesityUnitCost + $factory) * $Inputs.UnitCost
    $partnerCost = $Inputs.UnitCost * (0.06d * ($licensed - $cashCollab - $novartis - $obesityLicense) + 0.10d * ($cashCollab + $novartis) + 0.04d * $obesityLicense)
    if ($ID -eq 'D') { $partnerCost -= 0.08d * $Inputs.UnitCost * (Get-Point $case.Rescue $p) * $Inputs.RescueLicenses }
    $field += $Inputs.FieldCost * (0.075d * $product + 0.025d * $licensed)
    $sbc = [Math]::Max(8d, 0.046d * $revenue + 0.085d * $research) * $Inputs.EquityComp
    if ($p -eq 1) { $sbc = 73d * $Inputs.EquityComp }
    $royaltyLegal = 0d
    if ($ID -eq 'H' -and $p -ge 3 -and $p -le 8) {
        $covered = 0.58d * $fcs + 0.015d * $usRevenue
        $royaltyLegal = $sellerRoyaltyCost * $covered
        if ($p -eq 8) { $royaltyLegal *= $liabilityRoyaltyTermFeb2034 }
    }
    $oneOff = 0d
    if ($ID -eq 'H' -and $p -eq 2) { $oneOff = $Inputs.LegalPayment }
    if ($ID -eq 'D' -and $p -eq 1) { $oneOff = 40d }

    [pscustomobject]@{
        USPatients=$us; USPrice=$usPrice; USRevenue=$usRevenue; ForeignPatients=$foreign; ForeignPrice=$foreignPrice; ForeignRevenue=$foreignRevenue;
        FCS=$fcs; Zodasiran=$zodasiran; ObesityPatients=$obesityPatients; ObesityPrice=$obesityNetPrice; ObesityUS=$obesityUS;
        ObesityPartner=$obesityPartner; ObesityLicense=$obesityLicense; Product=$product; DM1=$DM1; TakedaUS=$takedaUS; TakedaForeign=$takedaForeign;
        China=$china; NewPortfolio=$replacement; PartnerFees=$cashCollab; NovartisRelease=$novartis; Licensed=$licensed; Revenue=$revenue;
        DrugCost=$productCost; PartnerCost=$partnerCost; CashRD=$research; CashSGA=$field; SBC=$sbc; LegalRoyalty=$royaltyLegal; OneOff=$oneOff; Capex=$capex;
        TargetDebt=(Get-Point $lipid.Debt $p)
    }
}

function Get-Tax([decimal] $Income, [decimal] $Sbc, [decimal] $ForeignRevenue, [pscustomobject] $Pool, $Inputs, [int] $Year) {
    $taxable = $Income + 0.15d * $Sbc
    $foreignOrState = [Math]::Max(0.01d * $ForeignRevenue, $taxStateForeign * [Math]::Max(0d, $taxable))
    if ($Year -ge 2031) { $Pool.Early = 0d }
    if ($Year -ge 2042) { $Pool.Credit *= 0.75d }
    if ($taxable -le 0d) {
        $Pool.Late -= $Inputs.TaxAssetUsage * $taxable
        return $foreignOrState
    }
    $earlyUsed = [Math]::Min($Pool.Early, $taxable)
    $Pool.Early -= $earlyUsed
    $afterEarly = $taxable - $earlyUsed
    $lateUsed = [Math]::Min($Pool.Late, 0.8d * $afterEarly)
    $Pool.Late -= $lateUsed
    $federal = $taxFederal * ($afterEarly - $lateUsed)
    $creditUsed = [Math]::Min($Pool.Credit, 0.50d * $federal)
    $Pool.Credit -= $creditUsed
    $foreignOrState + $federal - $creditUsed
}

function Get-Outcome([string] $ID, [decimal] $Rate, $Inputs, [switch] $Freeze, [switch] $NoNewDebt) {
    $case = $profiles[$ID]
    $fundableDebtShare = $effectiveL
    if ($NoNewDebt) { $fundableDebtShare = 0d }
    $excess = $reportedParentLiquidity + $refinanceCash - $Inputs.StubBurn - $minimumCash - $restrictedCash
    if ($ID -eq 'F') {
        # Distress in P4 after burn. Gross stressed assets: cash 80, plant 150, IP 190, other 20.
        # 38 administration, 49 leases and 45 trade/other wind-down claims before the debt waterfall.
        $residual = 80d + 150d + 190d + 20d - 38d - 49d - 45d - $initialDebt
        $unfloored = $residual * (Get-Discount $Rate 4)
        return [pscustomobject]@{ ID=$ID; Name=$case.Name; Probability=$case.Probability; Value=0d; Unfloored=$unfloored/$shares; Explicit=$unfloored; TerminalPV=0d; Excess=0d; Years=@(); Terminal=$null }
    }
    $balance = $openingAssets.Clone()
    $balance.Deferred = $balance.DeferredDecember
    $balance.ROU = $oldRou
    $balance.Lease = $oldLease
    $balance.Debt = $initialDebt
    $balance.Voucher = $Inputs.VoucherCash
    $balance.Equity = (Get-OperatingAssets $balance) - (Get-OperatingLiabilities $balance) - $balance.Debt
    $taxPool = [pscustomobject]@{ Early=$pre2018NOL*$Inputs.TaxAssetUsage; Late=($post2017NOL+125d)*$Inputs.TaxAssetUsage; Credit=$credits*$Inputs.TaxAssetUsage }
    $series = [System.Collections.Generic.List[object]]::new()
    [decimal] $pv = 0
    [decimal] $operationsPV = 0
    [decimal] $previousRevenue = 0
    for ($period = 1; $period -le $case.Horizon; $period++) {
        $date = $valuationDate.AddYears($period)
        $d = Get-Drivers $ID $period $Inputs
        $next = $balance.Clone()
        $expenseBase = $d.CashRD + $d.CashSGA + $d.DrugCost + $d.PartnerCost
        $amort = [Math]::Min($balance.IP, 1.7d)
        # Book D&A approximates historical $26.6m, then depends on the opening depreciable base.
        $da = 0.065d * $balance.Equipment + $amort
        $capex = $d.Capex
        $margin = ($d.Revenue - $expenseBase - $d.SBC - $d.LegalRoyalty - $da) / $d.Revenue
        $next.AR = $d.Product * $Inputs.ReceivableDays / 365d + 0.045d * ($d.Licensed - $d.NovartisRelease)
        $next.Inventory = $d.DrugCost * $Inputs.InventoryMonths / 12d
        $next.Prepaid = 0.041d * ($d.CashRD + $d.CashSGA)
        $next.Contract = 0.13d * ($d.PartnerFees + $d.NovartisRelease)
        $next.Other = 0.021d * $expenseBase
        $next.AP = 0.035d * $expenseBase
        $next.Accrual = 0.11d * $d.CashRD + 0.02d * $d.Product
        $next.Payroll = 0.028d * ($d.CashRD + $d.CashSGA)
        $next.OtherLiability = 0.207d
        $next.Deferred = $balance.Deferred - $d.NovartisRelease
        $deferredAssetSale = 0d
        $bookSold = 0d
        if ($ID -eq 'D') {
            if ($period -eq 2) { $bookSold = 150d; $deferredAssetSale = 110d }
            if ($period -eq 3) { $bookSold = 80d; $deferredAssetSale = 60d }
        }
        if ($Freeze -and $period -gt $case.Fade) {
            $held = $series[$case.Fade - 1]
            $ratio = $d.Revenue / $held.Revenue
            foreach ($key in @('AR','Inventory','Prepaid','Contract','Other','AP','Accrual','Payroll','OtherLiability','Deferred')) {
                $next[$key] = $held.Balance[$key] * $ratio
            }
            $margin = $held.Margin
            $da = $held.DA * $ratio
            $capex = $held.Capex * $ratio
            $amort = [Math]::Min($balance.IP, $da)
        }
        $next.Equipment = $balance.Equipment + $capex - ($da - $amort) - $bookSold
        $next.IP = $balance.IP - $amort
        if ($next.Equipment -lt 0d) { throw "Negative net equipment in $ID period $period." }
        # Lease payments remain in operations. Slow runoff of the opening straight-line rent difference.
        $next.ROU = 30d + ($oldRou - 30d) * [Math]::Max(0d, (12d - $period) / 12d)
        $next.Lease = $next.ROU + ($oldLease - $oldRou) * [Math]::Max(0d, (12d - $period) / 12d)
        $leaseInvestment = ($next.ROU - $next.Lease) - ($balance.ROU - $balance.Lease)
        $next.Voucher = 0d
        $operatingIncome = $d.Revenue * $margin
        $cashRate = $Inputs.RefinancingRate
        if ($period -le 5) { $cashRate = $sofrProxy + $spread }
        $interestBearing = $balance.Debt
        if ($period -le 6) { $interestBearing -= 700d }
        # P6 starts while the zero-coupon notes are outstanding. The refinanced coupon applies for 335 of 365 days in P6.
        if ($period -eq 6) { $interestBearing += 700d * 335d / 365d }
        $interest = $cashRate * $interestBearing
        $incomeBeforeTax = $operatingIncome - $interest
        $tax = Get-Tax ($incomeBeforeTax - $d.OneOff) $d.SBC ($d.ForeignRevenue + $d.China + $d.TakedaForeign) $taxPool $Inputs $date.Year
        $minorityIncome = $minority * 0.75d * $d.China
        $netIncome = $incomeBeforeTax - $tax - $minorityIncome
        $deltaWC = (Get-NetWorkingCapital $next) - (Get-NetWorkingCapital $balance)
        # Mature growth requires incremental paid-in rights and plant beyond expensed discovery.
        $fadeWeight = [Math]::Max(0d, [decimal]($period - $case.Fade) / ($case.Horizon - $case.Fade))
        $netCapex = $capex - $da
        $normalNopat = $operatingIncome * (1d - $taxFederal - $taxStateForeign)
        $newRights = $fadeWeight * [Math]::Max(0d, $Inputs.Growth / $Rate * $normalNopat - $netCapex - $deltaWC - $leaseInvestment)
        $next.IP += $newRights
        $otherInvestment = $leaseInvestment + $newRights - $balance.Voucher - $deferredAssetSale + $d.OneOff
        $netInvestment = $netCapex + $deltaWC + $otherInvestment
        $fundedGrowth = $fundableDebtShare * $netInvestment
        $next.Debt = $d.TargetDebt + $fundedGrowth
        $fee = 0d
        if ($period -eq 5) { $fee = $refiFees * [Math]::Max(0d, $next.Debt - 700d) }
        if ($period -eq 6) { $fee = $refiFees * [Math]::Min(700d, $next.Debt) }
        $netBorrowing = $next.Debt - $balance.Debt - $fee
        $ownerCash = $netIncome + $da - $capex - $deltaWC - $otherInvestment + $netBorrowing
        $accountingToNormal = -$d.OneOff - $fee + $deferredAssetSale - $bookSold
        $next.Equity = $balance.Equity + $netIncome + $accountingToNormal - $ownerCash
        $assetTotal = Get-OperatingAssets $next
        $liabilityTotal = Get-OperatingLiabilities $next
        $balanceCheck = $assetTotal - $liabilityTotal - $next.Debt - $next.Equity
        if ([Math]::Abs($balanceCheck) -gt 0.000001d) { throw "Unbalanced in $ID period $period ($balanceCheck)." }
        $discount = Get-Discount $Rate $period
        $pv += $ownerCash * $discount
        $operatingCash = $netIncome + $interest - $netInvestment - $balance.Voucher
        $operationsPV += $operatingCash * $discount
        $growth = 0d
        if ($previousRevenue -gt 0d) { $growth = $d.Revenue / $previousRevenue - 1d }
        $row = [ordered]@{ ID=$ID; Period=$period; End=$date.ToString('yyyy-MM-dd'); Growth=$growth }
        foreach ($property in $d.PSObject.Properties) { $row[$property.Name] = $property.Value }
        $row.Capex = $capex
        $row += [ordered]@{ DA=$da; EBIT=$operatingIncome; Margin=$margin; OpeningDebt=$balance.Debt; Interest=$interest; Pretax=$incomeBeforeTax; CashTax=$tax; Minority=$minorityIncome; NI=$netIncome; WC=(Get-NetWorkingCapital $next); DeltaWC=$deltaWC; Rights=$newRights; Sale=$deferredAssetSale; VoucherCash=$balance.Voucher; LeaseInvestment=$leaseInvestment; OtherInvest=$otherInvestment; Invest=$netInvestment; RefinanceFees=$fee; Borrowing=$netBorrowing; FCFE=$ownerCash; OperatingCash=$operatingCash; Factor=$discount; PV=$ownerCash*$discount; OpAssets=$assetTotal; OpLiabilities=$liabilityTotal; Debt=$next.Debt; Equity=$next.Equity; BalanceError=$balanceCheck; NOL=$taxPool.Early+$taxPool.Late; TaxCredit=$taxPool.Credit; Balance=$next }
        $series.Add([pscustomobject] $row)
        $previousRevenue = $d.Revenue
        $balance = $next
    }
    $last = $series[$series.Count - 1]
    $terminalRevenue = $last.Revenue * (1d + $Inputs.Growth)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEBIT * (1d - $taxFederal - $taxStateForeign)
    $terminalInterest = $balance.Debt * $Inputs.RefinancingRate
    $terminalTax = [Math]::Max(0d, ($terminalEBIT - $terminalInterest) * ($taxFederal + $taxStateForeign))
    $terminalMinority = $last.Minority * (1d+$Inputs.Growth)
    $terminalNI = $terminalEBIT - $terminalInterest - $terminalTax - $terminalMinority
    $return = $Rate
    $terminalInvestment = $Inputs.Growth / $return * $terminalNopat
    $terminalBorrow = $fundableDebtShare * $terminalInvestment
    $terminalCash = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCash / ($Rate - $Inputs.Growth)
    $terminalPV = $terminalValue * $last.Factor
    $operationsPV += ($terminalNopat - $terminalMinority - $terminalInvestment) / ($Rate - $Inputs.Growth) * $last.Factor
    $rawValue = ($pv + $terminalPV + $excess) / $shares
    $terminal = [pscustomobject]@{ Revenue=$terminalRevenue; EBIT=$terminalEBIT; NOPAT=$terminalNopat; NI=$terminalNI; Interest=$terminalInterest; Tax=$terminalTax; Investment=$terminalInvestment; Borrowing=$terminalBorrow; FCFE=$terminalCash; Value=$terminalValue; PV=$terminalPV; R=$return; Reinvest=$Inputs.Growth/$return; ExcessDebtShare=$fundableDebtShare }
    [pscustomobject]@{ ID=$ID; Name=$case.Name; Probability=$case.Probability; Value=[Math]::Max(0d,$rawValue); Unfloored=$rawValue; Explicit=$pv; TerminalPV=$terminalPV; Excess=$excess; OperationsPV=$operationsPV; Years=$series; Terminal=$terminal }
}

$ids = @('A','B','C','D','E','F','G','H')
$probability = Sum-Decimal ($ids | ForEach-Object { $profiles[$_].Probability })
if ($probability -ne 1d) { throw 'Probabilities do not sum to one.' }
function Get-Weighted([decimal] $Rate, $Inputs) {
    [decimal] $total = 0
    foreach ($id in $ids) {
        $value = Get-Outcome $id $Rate $Inputs
        $total += $value.Value * $value.Probability
    }
    $total
}

'Arithmetic check passed. USD millions except price and shares. r={0:P2}; g={1:P2}; raw L={2:P4}; operating invested capital={3:F3}; funded marginal share={4:P0}' -f $r,$base.Growth,$L,$ic26,$effectiveL
'FY24 ending operating ROIC {0:P1}; FY25 average-capital ROIC {1:P1}; FY26 voucher-adjusted average-capital ROIC {2:P1}' -f (-601.080d/$ic24), (98.346d*(1d-0.245d)/(($ic24+$ic25)/2d)), (-492.171d/(($ic25+$ic26)/2d))
$results = foreach ($id in $ids) { Get-Outcome $id $r $base }
'Weighted value {0:F4}' -f (Sum-Decimal ($results | ForEach-Object { $_.Probability * $_.Value }))
$results | Select-Object ID,Probability,Value,Unfloored,Explicit,TerminalPV,Excess,OperationsPV | Format-Table -AutoSize
$caseChecks = foreach ($result in $results) {
    if ($result.Years.Count -eq 0) { continue }
    $reportedSizes = $sizeBenchmark[$result.ID]
    [pscustomobject]@{ID=$result.ID; P5=$result.Years[4].Revenue; Gap5=$result.Years[4].Revenue/$reportedSizes[0]-1d; P10=$result.Years[9].Revenue; Gap10=$result.Years[9].Revenue/$reportedSizes[1]-1d; Last=$result.Years[-1].Period; LastGrowth=$result.Years[-1].Growth; Margin=$result.Years[-1].Margin; LastInvestment=$result.Years[-1].Invest; TerminalInvestment=$result.Terminal.Investment; TerminalFCFE=$result.Terminal.FCFE; TerminalNI=$result.Terminal.NI}
}
$caseChecks | Format-Table -AutoSize

$sensitivity = foreach ($id in $ids) {
    [pscustomobject]@{
        ID=$id
        Minus100=(Get-Outcome $id ($r-0.0100d) $base).Value
        Plus100=(Get-Outcome $id ($r+0.0100d) $base).Value
        WithoutNewDebt=(Get-Outcome $id $r $base -NoNewDebt).Value
        PreFade=(Get-Outcome $id $r $base -Freeze).Value
    }
}
$sensitivity | Format-Table -AutoSize

$tested = foreach ($key in $ranges.Keys) {
    if ($SkipRanges) { break }
    $testedLow = $base.Clone()
    $testedHigh = $base.Clone()
    $testedLow[$key] = $ranges[$key][1]
    $testedHigh[$key] = $ranges[$key][2]
    $low = Get-Weighted $r $testedLow
    $high = Get-Weighted $r $testedHigh
    [pscustomobject]@{ Assumption=$key; Base=$base[$key]; Low=$testedLow[$key]; High=$testedHigh[$key]; ValueLow=$low; ValueHigh=$high; Spread=[Math]::Abs($high-$low) }
}
$tested | Sort-Object Spread -Descending | Format-Table -AutoSize

if ($Schedules) {
    $suffix = if ($Initial) { 'initial' } else { 'final' }
    if (!$SkipRanges) { $tested | Sort-Object Spread -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-ranges-$suffix.csv") }
    $sensitivity | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-sensitivities-$suffix.csv")
    $results | Select-Object ID,Name,Probability,Value,Unfloored,Explicit,TerminalPV,Excess,OperationsPV | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-values-$suffix.csv")
    $results | Where-Object { $_.Terminal } | ForEach-Object {
        $entry = $_.Terminal
        $entry | Add-Member -NotePropertyName ID -NotePropertyValue $_.ID -PassThru
    } | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-terminal-$suffix.csv")
    $cashRows = foreach ($result in $results) {
        foreach ($row in $result.Years) {
            $entry = [ordered]@{}
            foreach ($property in $row.PSObject.Properties) {
                if ($property.Name -ne 'Balance') { $entry[$property.Name] = $property.Value }
            }
            foreach ($component in ($row.Balance.Keys | Sort-Object)) { $entry["BS_$component"] = $row.Balance[$component] }
            $entry.BS_MinimumCash = $minimumCash
            $entry.BS_RestrictedCash = $restrictedCash
            [pscustomobject] $entry
        }
    }
    $cashRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-annual-$suffix.csv")
}

