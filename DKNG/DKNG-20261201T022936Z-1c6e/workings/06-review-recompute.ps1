$ErrorActionPreference = 'Stop'
# Import driver arrays and scenario assumptions, without importing any prior valuation functions or rows.
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

# Sourced inputs to the applied findings. All monetary amounts are USD millions.
$revolverExpiry = [datetime]'2031-08-25'
$reportedSales = [decimal[]](6054.525,4065.332,4418.374)
$reportedCapitalizedSBC = [decimal[]](23.500,17.466,19.173)
$termOriginalPrincipal = [decimal[]](600,700)
$termIssuanceExpenses = [decimal[]](15,13.7)
$termOpen = [decimal[]](591,700)
$termCoupon = [decimal[]](0.0554,0.0567)
$termMaturity = $termB1Maturity,$termB2Maturity
$annualTermFeeTenor = [decimal]7
$q4Advocacy = [decimal]12.825
$q4Timing = $stub.OctoberNovemberShare
$bps = [decimal]10000
$r = $treasury + $erp
$ttmSales = $reportedSales[0] - $reportedSales[1] + $reportedSales[2]
$ttmCapitalizedSBC = $reportedCapitalizedSBC[0] - $reportedCapitalizedSBC[1] + $reportedCapitalizedSBC[2]
$cashSbcRate = $ttmCapitalizedSBC / $ttmSales
$face = $termOpen[0] + $termOpen[1] + $balance.Convert
$leverage = $balance.DebtCarrying / ($balance.DebtCarrying + $balance.BookEquity)
$revolverAvailable = $balance.Revolver - $balance.Letters
$safeRevolver = $balance.Revolver * $balance.SpringingUse - $balance.Letters
$taxRate = $operations.FederalRate + $operations.OtherTaxRate
$q4Sales = $stub.FYRevenue - $interim.Revenue
$q4Profit = $stub.FYAdjustedEBITDA - $interim.AdjustedEBITDA - $stub.DA - $stub.SBC
$productKeys = 'Sports','Casino','Predictions','Other'
$costKeys = 'Marketing','Technology','Overhead','DA','SBC','Capex','Access'
$q4Product = @{ Sports=$stub.SportsHandle*$stub.SportsTake; Casino=$stub.Casino; Predictions=$stub.Predictions }
$q4Product.Other = $q4Sales - $q4Product.Sports - $q4Product.Casino - $q4Product.Predictions
$q4Cost = @{}
foreach ($line in ($costKeys | Where-Object { $_ -ne 'Marketing' })) { $q4Cost[$line] = $stub[$line] }
$q4Margins = @{ Sports=$stub.SportsGross; Casino=$stub.CasinoGross; Predictions=$stub.PredictionsGross; Other=$stub.OtherGross }
$q4Gross = [decimal]0
foreach ($product in $productKeys) { $q4Gross += $q4Product[$product] * $q4Margins[$product] }
$q4Cost.Marketing = $q4Gross - $q4Cost.Technology - $q4Cost.Overhead - $q4Profit
$q4Interest = ($termOpen[0]*$termCoupon[0] + $termOpen[1]*$termCoupon[1] + $revolverAvailable*$operations.RevolverUndrawnFee) / 6
$openingCash0 = $balance.Cash + $q4Timing * ($q4Profit - $stub.CashTax + $stub.DA + $stub.SBC - $stub.Capex - $stub.Access) - $q4Interest + $stub.WCRelease - $stub.Withholding - $stub.Buybacks + $stub.OtherCashMovement
$investmentsFree = $balance.Investments - $balance.UnfundedInvestments
$corporateWc0 = $balance.Receivables + $balance.Prepaid - $balance.Payables - $balance.OtherCurrent - $stub.WCRelease
$noncurrentOperatingAssets = $balance.Goodwill + $balance.Restricted + $balance.LeaseAssets + $balance.Deposits
$noncurrentOperatingLiabs = $balance.LeaseLiability + $balance.LongTax + $balance.OtherLong
$userGap = $balance.UsersLiability - $balance.UsersCash

function Lower([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Higher([decimal]$a,[decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Assert-Near([decimal]$left,[decimal]$right,[string]$label,[decimal]$tolerance = [decimal]0.000000001) {
    if ([math]::Abs($left - $right) -gt $tolerance) { throw "$label does not reconcile ($left vs $right)" }
}
function Days-After([datetime]$from,[datetime]$to,[datetime]$maturity) {
    if ($from -ge $maturity) { return [decimal]1 }
    if ($to -le $maturity) { return [decimal]0 }
    [decimal]($to - $maturity).Days / [decimal]($to - $from).Days
}
Assert-Near ([decimal]105 / [decimal]1.05) 100 'Known PV' 0
Assert-Near $ttmSales $operations.BaseTtmRevenue 'TTM sales' 0

function Build-Calendar($case,[decimal]$advocacy) {
    # FY2026 sports include a volume carve-out for Predictions, followed by fiscal-year drivers.
    $sportHandle = $interim.SportsVolume + $stub.SportsHandle
    foreach ($volume in $predictionVolumeBars) { $sportHandle -= $volume / 12 }
    $casino = $interim.Casino + $q4Product.Casino
    $other = $interim.Other + $q4Product.Other
    $predictionVolume = [decimal]$case.PredictionInitial
    $priorProduct = $q4Product; $priorCost = $q4Cost.Clone(); $priorMargin = $q4Margins
    $priorCost.Overhead += $advocacy
    for ($i = 0; $i -lt 10; $i++) {
        $sportHandle *= 1 + [decimal]$case.SportsGrowth[$i]/$bps
        $casino *= (1+[decimal]$case.CasinoGrowth[$i]/$bps)*(1+[decimal]$case.CasinoYield[$i]/$bps)
        $other *= 1 + [decimal]$case.OtherGrowth[$i]/$bps
        $predictionVolume *= 1 + [decimal]$case.PredictionGrowth[$i]/$bps
        $product = @{ Sports=$sportHandle*[decimal]$case.SportsTake[$i]/$bps; Casino=$casino; Predictions=$predictionVolume*[decimal]$case.PredictionTake[$i]/$bps; Other=$other }
        $coreSales = $product.Sports + $casino + $other
        $fiscalSales = $coreSales + $product.Predictions
        $margin = @{ Sports=[decimal]$case.SportsGross[$i]/$bps; Casino=[decimal]$case.CasinoGross[$i]/$bps; Predictions=[decimal]$case.PredictionGross[$i]/$bps; Other=[decimal]0.50 }
        $cost = @{
            Technology=$coreSales*[decimal]$case.CoreTech[$i]/$bps + [decimal]0.70*$case.PredictionSupport[$i]
            Overhead=$coreSales*[decimal]$case.CoreOverhead[$i]/$bps + [decimal]0.30*$case.PredictionSupport[$i]
            Marketing=$coreSales*[decimal]$case.CoreMarketing[$i]/$bps + $case.PredictionMarketing[$i]
        }
        foreach ($line in 'DA','SBC','Capex','Access') { $cost[$line] = $fiscalSales*[decimal]$case[$line][$i]/$bps }
        $sales = [decimal]0; $gross = [decimal]0; $eventSales = [decimal]0
        foreach ($line in $productKeys) {
            $left = $december[$line]
            if ($i -eq 0) { $left = 1 - $q4Timing }
            $decPrior = $left*$priorProduct[$line]
            $janNov = (1-$december[$line])*$product[$line]
            $sales += $decPrior + $janNov
            $gross += $decPrior*$priorMargin[$line] + $janNov*$margin[$line]
            if ($line -eq 'Predictions') { $eventSales = $decPrior + $janNov }
        }
        $costInPeriod = @{}
        foreach ($line in $costKeys) {
            $left = $december[$line]
            if ($i -eq 0) { $left = 1-$q4Timing }
            $costInPeriod[$line] = $left*$priorCost[$line] + (1-$december[$line])*$cost[$line]
        }
        [pscustomobject]@{ Sales=$sales; EventSales=$eventSales; EBIT=$gross-$costInPeriod.Marketing-$costInPeriod.Technology-$costInPeriod.Overhead; DA=$costInPeriod.DA; Capex=$costInPeriod.Capex; Access=$costInPeriod.Access }
        $priorProduct = $product; $priorCost = $cost; $priorMargin = $margin
    }
}

function Evaluate([string]$id,[int]$stage,[decimal]$rate,[bool]$noNew = $false,[bool]$freeze = $false) {
    $case = $scenarios[$id]; $advocacy = [decimal]0
    if ($stage -ge 8) { $advocacy = $q4Advocacy }
    $calendar = @(Build-Calendar $case $advocacy)
    $cashExcess = $openingCash0 - $q4Timing*$advocacy - $operations.MinimumCash + $investmentsFree
    $heldAssets = $balance.Property + $balance.Intangibles + $q4Timing*($stub.Capex+$stub.Access-$stub.DA)
    if ($stage -ge 2) { $heldAssets += $q4Timing*$q4Sales*$cashSbcRate }
    $priorWorkingFunds = $corporateWc0 + $operations.MinimumCash
    $capitalDebt = $face; $growthDebt = [decimal]0; $term = $termOpen.Clone()
    $longOpLiabilities = $noncurrentOperatingLiabs
    $openingOperatingEquity = $heldAssets + $priorWorkingFunds + $noncurrentOperatingAssets - $longOpLiabilities - $userGap - $capitalDebt
    $equity = $openingOperatingEquity
    $legacyLoss = $operations.FederalPre2018Nol; $federalNol = $operations.FederalNol; $stateNol = $operations.StateNol
    $federalCredits = $operations.FederalCredits; $stateCredits = $operations.StateCredits
    $discount = [decimal]1/(1+$rate); $factor = [decimal]1; $explicit = [decimal]0
    $maxBalanceError = [decimal]0; $maxOwnerError = [decimal]0
    $annual = for ($i = 0; $i -lt 10; $i++) {
        $start = $valuationDate.AddYears($i); $end = $start.AddYears(1); $year = $calendar[$i]
        $sales = $year.Sales; $ebit = $year.EBIT; $da = $year.DA; $capex = $year.Capex
        $operatingCash = $operations.MinimumCash + (Higher 0 ($sales-$ttmSales))*$operations.IncrementalCashRatio
        $eventWorkingFunds = [decimal]0.125*$year.EventSales
        $workingFunds = $operatingCash + $eventWorkingFunds + [decimal]$case.WorkingCapital[$i]*$sales/$bps
        if ($i -eq ($operations.PreFadeYear-1)) { $ratios = @{ EBIT=$ebit/$sales; DA=$da/$sales; Capex=$capex/$sales; WC=$workingFunds/$sales } }
        if ($freeze -and $i -ge $operations.PreFadeYear) {
            $ebit = $sales*$ratios.EBIT; $da = $sales*$ratios.DA; $capex = $sales*$ratios.Capex; $workingFunds = $sales*$ratios.WC
        }
        $awards = [decimal]0
        if ($stage -ge 2) { $awards = $cashSbcRate*$sales }
        $settlement = $operations.ContingentSettlement[$i]
        $otherInvestment = $year.Access + $settlement
        $netInvestment = $capex + ($workingFunds-$priorWorkingFunds) + $awards + $otherInvestment - $da
        $feeFraction = [decimal]1
        if ($stage -ge 3) { $feeFraction -= Days-After $start $end $revolverExpiry }
        $interest = ($revolverAvailable-$growthDebt)*$operations.RevolverUndrawnFee*$feeFraction + $growthDebt*$case.IncrementalRate
        $interest += [decimal]$case.RefinanceConvert*$case.ConvertRate*(Days-After $start $end $convertMaturity)
        $oldDebtDelta = [decimal]0; $fees = [decimal]0
        for ($j = 0; $j -lt 2; $j++) {
            $installments = [decimal]0
            if ($stage -ge 6) {
                foreach ($date in @([datetime]::new($start.Year,12,31),[datetime]::new($end.Year,3,31),[datetime]::new($end.Year,6,30),[datetime]::new($end.Year,9,30))) {
                    if ($date -lt $termMaturity[$j]) { $installments += $termOriginalPrincipal[$j]/400 }
                }
            }
            $refinancedDays = Days-After $start $end $termMaturity[$j]
            $interest += $term[$j]*$termCoupon[$j]*(1-$refinancedDays) + ($term[$j]-$installments)*$case.TermRefiRate*$refinancedDays
            $term[$j] -= $installments; $oldDebtDelta -= $installments
            if ($stage -ge 7 -and $start -lt $termMaturity[$j] -and $end -ge $termMaturity[$j]) {
                $fees += $term[$j]*$termIssuanceExpenses[$j]/$termOriginalPrincipal[$j]
            }
        }
        if ($start -lt $convertMaturity -and $end -ge $convertMaturity) {
            $interest += [decimal]$case.RefinanceConvert*[decimal]$case.RefinanceFee/100
            $oldDebtDelta += [decimal]$case.RefinanceConvert-$balance.Convert
        }
        $newDraw = [decimal]0
        if (-not $noNew) {
            $ceiling = (Lower $safeRevolver ([decimal]$case.IncrementalDebtCap)) - $growthDebt
            if ($stage -ge 3 -and $end -ge $revolverExpiry) { $ceiling = 0 }
            $newDraw = Higher (-$growthDebt) (Lower $ceiling ($leverage*$netInvestment))
        }
        $growthDebt += $newDraw
        $netBorrowing = $oldDebtDelta + $newDraw
        $capitalDebt += $netBorrowing

        $base = Higher 0 ($ebit-$interest)
        $pre2018 = Lower $base $legacyLoss; $legacyLoss -= $pre2018
        $limitedDeduction = Lower $federalNol (($base-$pre2018)*$operations.FederalNolLimit); $federalNol -= $limitedDeduction
        $stateNol = Higher 0 ($stateNol-$operations.StateNolAnnualExpiry)
        $stateDeduction = Lower $stateNol ($base*$operations.StateNolLimit); $stateNol -= $stateDeduction
        $fedGross = ($base-$pre2018-$limitedDeduction)*$operations.FederalRate
        $stateGross = ($base-$stateDeduction)*$operations.OtherTaxRate
        $credit1 = Lower $fedGross (Lower $federalCredits $operations.FederalAnnualCredit)
        $credit2 = Lower $stateGross (Lower $stateCredits $operations.StateAnnualCredit)
        if ($stage -ge 1) {
            $afterFloor = Higher 0 ($fedGross+$stateGross-$operations.TaxFloor)
            $credit1 = Lower $credit1 $afterFloor
            $credit2 = Lower $credit2 ($afterFloor-$credit1)
        }
        $federalCredits -= $credit1; $stateCredits -= $credit2
        $cashTax = Higher $operations.TaxFloor ($fedGross+$stateGross-$credit1-$credit2)
        $netIncome = $ebit-$interest-$fees-$cashTax
        $owner = $netIncome-$netInvestment+$netBorrowing
        $componentOwner = $netIncome + $da - $capex - $awards - ($workingFunds-$priorWorkingFunds) - $otherInvestment + $netBorrowing
        $maxOwnerError = Higher $maxOwnerError ([math]::Abs($componentOwner-$owner))
        $factor *= $discount; $explicit += $factor*$owner

        $heldAssets += $capex+$awards+$year.Access-$da
        $longOpLiabilities -= $settlement
        $shortAssets = $sales*$operations.NoncashCurrentAssetRatio + $eventWorkingFunds
        $shortLiabilities = $shortAssets + $operatingCash - $workingFunds
        $clientCash = $balance.UsersCash*$sales/$ttmSales
        $assets = $heldAssets + $operatingCash + $shortAssets + $clientCash + $noncurrentOperatingAssets
        $opLiabilities = $longOpLiabilities + $shortLiabilities + $clientCash + $userGap
        $equity += $netIncome-$owner
        $maxBalanceError = Higher $maxBalanceError ([math]::Abs($assets-$opLiabilities-$capitalDebt-$equity))
        $priorWorkingFunds = $workingFunds
        [pscustomobject]@{ P=$i+1; End=$end; Sales=$sales; EBIT=$ebit; NI=$netIncome; Owner=$owner; Discount=$factor; PV=$factor*$owner }
    }
    Assert-Near $maxBalanceError 0 "$id balance sheets"
    Assert-Near $maxOwnerError 0 "$id operating and FCFE totals"
    Assert-Near $capitalDebt ($term[0]+$term[1]+[decimal]$case.RefinanceConvert+$growthDebt) "$id closing debt"
    $p10 = $annual[-1]; $g = $case.G; $return = $rate
    if ($null -ne $case.R -and ($stage -lt 4 -or $id -ne 'A')) { $return = $case.R }
    $p11EBIT = $p10.EBIT*(1+$g)
    $p11NOPAT = $p11EBIT*(1-$taxRate)
    $newInvestment = $p11NOPAT*($g/$return)
    $steadyInterest = ($term[0]+$term[1])*$case.TermRefiRate + [decimal]$case.RefinanceConvert*$case.ConvertRate + $growthDebt*$case.IncrementalRate
    if ($stage -lt 3) { $steadyInterest += ($revolverAvailable-$growthDebt)*$operations.RevolverUndrawnFee }
    $normalizedFees = [decimal]0
    if ($stage -ge 7) { $normalizedFees = ($term[0]*$termIssuanceExpenses[0]/$termOriginalPrincipal[0]+$term[1]*$termIssuanceExpenses[1]/$termOriginalPrincipal[1])/$annualTermFeeTenor }
    $steadyTaxBase = Higher 0 ($p11EBIT-$steadyInterest)
    $steadyNetIncome = $p11EBIT-$steadyInterest-$taxRate*$steadyTaxBase-$normalizedFees
    $steadyBorrow = [decimal]0
    if (-not $noNew -and $case.IncrementalDebtCap -gt 0) { $steadyBorrow = Lower ($leverage*$newInvestment) ($capitalDebt*$g) }
    $p11Owner = $steadyNetIncome - $newInvestment + $steadyBorrow
    $perpetuityPV = $factor * $p11Owner / ($rate-$g)
    $finitePV = [decimal]0
    if ($stage -ge 5 -and $id -eq 'D') {
        $availableNol = $federalNol; $nolfactor = $factor; $taxable = $steadyTaxBase
        while ($availableNol -gt 0 -and $taxable -gt 0) {
            $nolfactor *= $discount
            $offset = Lower $availableNol ($taxable*$operations.FederalNolLimit)
            $finitePV += $nolfactor*$offset*$operations.FederalRate
            $availableNol -= $offset
            $taxable *= 1+$g
        }
    }
    $raw = ($explicit+$perpetuityPV+$finitePV+$cashExcess)/$shares
    [pscustomobject]@{ ID=$id; Price=Higher 0 $raw; Raw=$raw; Excess=$cashExcess; Explicit=$explicit; Terminal=$perpetuityPV; Finite=$finitePV; NOL=$federalNol; P11NOPAT=$p11NOPAT; P11Investment=$newInvestment; P11Borrowing=$steadyBorrow; P11Owner=$p11Owner; Factor=$factor; MaxBalanceError=$maxBalanceError; Annual=$annual }
}

$values = @{}; $weighted = [decimal[]]::new(9)
foreach ($id in 'A','B','C','D') {
    for ($stage = 0; $stage -le 8; $stage++) {
        $value = Evaluate $id $stage $r
        $values["$id$stage"] = $value
        $weighted[$stage] += $scenarios[$id].Probability*$value.Price
    }
}

$e = $scenarios.E
$estate = [decimal]$e.CashAtDistress + $balance.Receivables*$e.ReceivablesRecovery + $balance.Prepaid*$e.PrepaidsRecovery + $balance.Property*$e.PPERecovery + $balance.Intangibles*$e.IntangiblesRecovery + $balance.Deposits*$e.DepositsRecovery + $balance.Investments*$e.EquityInvestmentRecovery
$residual = $estate-$face-[decimal]$e.ClaimsAndCostsBeyondDebt
$recoveryDF = [decimal]1; $oneYear = [decimal]1/(1+$r)
for ($i = 0; $i -lt $e.RecoveryPeriod; $i++) { $recoveryDF *= $oneYear }
$recoveryRaw = $residual*$recoveryDF/$shares
$recoveryValue = Higher 0 $recoveryRaw
for ($stage = 0; $stage -le 8; $stage++) { $weighted[$stage] += $e.Probability*$recoveryValue }

$previous = [decimal]0
for ($stage = 0; $stage -le 8; $stage++) {
    'Step {0} weighted {1:F8}, effect {2:+0.00000000;-0.00000000;0.00000000}' -f $stage,$weighted[$stage],($weighted[$stage]-$previous)
    $previous = $weighted[$stage]
}
'Trailing sales {0:F3}; capitalized SBC {1:F3}; rate {2:F9}; Q4 EBIT before/after advocacy {3:F3}/{4:F3}; original and corrected excess {5:F6}/{6:F6}' -f $ttmSales,$ttmCapitalizedSBC,$cashSbcRate,$q4Profit,($q4Profit-$q4Advocacy),$values.A7.Excess,$values.A8.Excess
'E assets {0:F6}; residual {1:F6}; raw per share {2:F8}; floored {3:F2}' -f $estate,$residual,$recoveryRaw,$recoveryValue

foreach ($id in 'A','B','C','D') {
    $v = $values["${id}8"]
    $v | Select-Object ID,Price,Explicit,Terminal,Finite,P11NOPAT,P11Investment,P11Borrowing,P11Owner,Factor,MaxBalanceError | Format-List
    $v.Annual | Format-Table -Property P,End,Sales,EBIT,NI,Owner,Discount,PV -AutoSize | Out-String -Width 180
    'Sensitivity {0} {1:F4}/{2:F4}/{3:F4}/{4:F4}' -f $id,(Evaluate $id 8 ($r-[decimal]0.01)).Price,(Evaluate $id 8 ($r+[decimal]0.01)).Price,(Evaluate $id 8 $r $true).Price,(Evaluate $id 8 $r $false $true).Price
}
