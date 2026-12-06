$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0

# USD millions. Read only the annual driver literals. The upstream script is never run.
$driverFile = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$rate = [decimal]0.0493 + [decimal]0.0441
$growth = [decimal]0.025
$moatReturn = [decimal]0.13
$weights = [ordered]@{A=[decimal]0.40;B=[decimal]0.15;C=[decimal]0.20;D=[decimal]0.20;E=[decimal]0.05}
$shares = [decimal]930.238919 + [decimal]27.591
$issuerCash = [decimal]910
$reserve = [decimal]450
$warehouseBook = [decimal]2364
$warehouseCap = [decimal]2450
$warehouseFaceUplift = [decimal]3
$companyDebtBook = [decimal]698
$companyDebtFace = [decimal]712
$companyAccrual = [decimal]2
$companyReportedEquity = [decimal]592
$startingHomeInventory = [decimal]2568
$startingRestricted = [decimal]98
$startingOtherWC = [decimal]-31
$startingNetProduct = [decimal]30
$otherFixed = [decimal]8
$investments = [decimal]73
$investmentValueFraction = [decimal]0.60
$federal = [decimal]0.21
$state = [decimal]0.04
$combinedTax = 1-(1-$federal)*(1-$state)
$minimumTax = [decimal]1
$legacyNol = [decimal]150
$legacyYearlyCap = [decimal]35
$annualTaxableIncomeOffset = [decimal]0.80
$usableShareOfNewLosses = [decimal]0.50
$wcReserveRate = [decimal]0.04
$freezeAfter = 6
$q4HomeRevenue = [decimal]1035
$q4FeeRevenue = [decimal]15
$q4HomeMargin = [decimal]0.044
$q4FeeMargin = [decimal]0.52
$q4Sales = [decimal]92
$q4Technology = [decimal]17
$q4Admin = [decimal]22
$q4Sbc = [decimal]90
$q4Da = [decimal]7
$q4Capex = [decimal]4
$q4PropertyRate = [decimal]0.071
$q4DebtRate = [decimal]0.012
$q4InterestIncome = [decimal]6
$q4ClosingInventory = [decimal]2880
$q4ClosingWarehouse = [decimal]2450
$q4ClosingRestricted = [decimal]110
$q4ClosingOtherWC = [decimal]-33
$priorQ4Revenue = [decimal]736
$latestQuarterRevenue = [decimal]1022
$latestQuarterSales = [decimal]2728
$opendoorBenchmarkProfit = [decimal]1609.883 - [decimal]84.158 # NVR consolidated homebuilding
$benchmarkGrossAssets = ([decimal]5856.930 + [decimal]6380.988) / 2
$baselineFields = @('Revenue','GrossProfit','EBIT','NetIncome','DA','Capex','SBC',
    'CapitalizedSBC','InventoryCashFlow','EscrowCF','OtherAssetsCF','PayablesCF','CFO',
    'AcquisitionCash','PrivateInvestments','InventoryMarks','PropertyInterest','HomesSold')
$filingRows = [ordered]@{
    FY2025 = @(4371,350,-287,-1300,44,12,159,4,1172,2,-9,-7,1049,0,6,57,102,11791)
    FY2024 = @(5153,433,-320,-392,48,25,114,15,-449,3,-10,31,-595,0,0,57,116,13593)
    FY2023 = @(6946,487,-386,-275,65,37,126,23,2613,21,-19,-38,2344,0,0,65,174,18708)
    Nine2026 = @(2625,196,-490,-553,24,13,347,6,-1703,-10,38,-26,-1796,10,5,76,77,6988)
    Nine2025 = @(3635,293,-137,-204,33,9,54,3,1054,-3,-15,4,979,0,6,48,81,9813)
}
# Property vehicle book assets and corporate settlement assumptions.
$outsideVieHomes = [decimal]16; $outsideVieRestricted = [decimal]5
$vieOtherAssets = [decimal]21; $vieAccrual = [decimal]48; $parentOtherClaims = [decimal]38
$exitCases = @{
    D = @([decimal]0.84,[decimal]0.50,[decimal]0.25,90,130,10,1)
    E = @([decimal]0.98,[decimal]0.75,[decimal]0.60,67,65,24,2)
}

$known = [decimal]1
foreach ($year in 1..2) { $known *= [decimal]1.10 }
if (([decimal]121 / $known) -ne 100) { throw 'Discount check failed' }

function Smaller([decimal]$a, [decimal]$b) { return [math]::Min($a,$b) }
function Larger([decimal]$a, [decimal]$b) { return [math]::Max($a,$b) }

$probabilitySum = [decimal]0
foreach ($p in $weights.Values) { $probabilitySum += $p }
if ($probabilitySum -ne 1) { throw 'Probability sum failed' }

$drivers = @{}
foreach ($match in [regex]::Matches((Get-Content -LiteralPath $driverFile -Raw),
        '(?ms)^    ([ABC]) = @\(\s*\n(.*?)^    \)')) {
    $rows = [System.Collections.Generic.List[object]]::new()
    foreach ($line in [regex]::Matches($match.Groups[2].Value, '@\(([^()]*)\)')) {
        $row = @($line.Groups[1].Value.Split(',') | ForEach-Object {
            [decimal]::Parse($_, [System.Globalization.CultureInfo]::InvariantCulture)
        })
        if ($row.Length -ne 21) { throw 'Incomplete input row' }
        $rows.Add($row)
    }
    if ($rows.Count -ne 10) { throw 'Expected ten periods' }
    $drivers[$match.Groups[1].Value] = $rows
}
if ($drivers.Count -ne 3) { throw 'Missing outcome drivers' }

$ttm = [ordered]@{}
for ($i=0; $i -lt $baselineFields.Count; $i++) {
    $ttm[$baselineFields[$i]] = [decimal]$filingRows.FY2025[$i] + $filingRows.Nine2026[$i] - $filingRows.Nine2025[$i]
}
$capitalizedCapexFraction = $ttm.CapitalizedSBC / $ttm.Capex
$ttm['WorkingCapitalInvestment'] = -($ttm.InventoryCashFlow+$ttm.EscrowCF+$ttm.OtherAssetsCF+$ttm.PayablesCF)
$ttm['CFOExInventory'] = $ttm.CFO - $ttm.InventoryCashFlow
$ttm | Out-String

$capital = $reserve + $startingHomeInventory - $warehouseBook + $startingRestricted +
    $startingOtherWC + $startingNetProduct + $otherFixed
if ($capital -ne ($companyDebtBook+$companyAccrual+$companyReportedEquity-($issuerCash-$reserve)-$investments)) {
    throw 'Historical balance failed'
}
$debtShare = $companyDebtBook / $capital
$q4Topline = $q4HomeRevenue + $q4FeeRevenue
$q4Ebitda = $q4HomeRevenue*$q4HomeMargin + $q4FeeRevenue*$q4FeeMargin - $q4Sales - $q4Technology - $q4Admin
$q4Ebit = $q4Ebitda - $q4Sbc - $q4Da
$q4PostInterestCash = $q4Ebitda - $q4Da - ($warehouseBook*$q4PropertyRate + $companyDebtFace*$q4DebtRate)/4 +
    $q4InterestIncome - $minimumTax/4
$q4Investment = $q4ClosingInventory-$startingHomeInventory-($q4ClosingWarehouse-$warehouseBook) +
    $q4ClosingRestricted-$startingRestricted + $q4ClosingOtherWC-$startingOtherWC + $q4Capex-$q4Da
$openingFraction = [decimal]2/3
$estimatedCash = $issuerCash + $openingFraction*($q4PostInterestCash-$q4Investment)
$estimatedHomes = ($startingHomeInventory + 2*$q4ClosingInventory)/3
$estimatedWarehouse = ($warehouseBook + 2*$q4ClosingWarehouse)/3
$estimatedRestricted = ($startingRestricted + 2*$q4ClosingRestricted)/3
$estimatedOtherWC = ($startingOtherWC + 2*$q4ClosingOtherWC)/3
$estimatedProduct = $startingNetProduct + $openingFraction*($q4Capex-$q4Da)
$openingWorking = $estimatedHomes-$estimatedWarehouse+$estimatedRestricted+$estimatedOtherWC+$reserve
$openingEquity = $openingWorking + $estimatedProduct + $otherFixed - $companyDebtFace - $companyAccrual
$excess = $estimatedCash-$reserve+$investments*$investmentValueFraction

'NVR benchmark {0:0.00%}; rates {1:0.00%}; L {2:0.000000%}' -f
    ($opendoorBenchmarkProfit*(1-$combinedTax)/$benchmarkGrossAssets),$rate,$debtShare
'Opening cash {0:0.000}; excess {1:0.000}; Q4 growth {2:0.00%}; Q4 cash EBITDA {3:0.00}' -f
    $estimatedCash,$excess,($q4Topline/$priorQ4Revenue-1),$q4Ebitda

function Get-AuditCase([string]$id,[decimal]$discount,[int]$fix,[bool]$noNew,[bool]$frozen) {
    $previousWC = $openingWorking
    $product = $estimatedProduct
    $debt = $companyDebtFace
    $warehouse = $estimatedWarehouse
    $equity = $openingEquity
    $historicLoss = $legacyNol
    $futureLoss = [decimal]0
    $discountDivisor = [decimal]1
    $forecastPV = [decimal]0
    $periodValues = [System.Collections.Generic.List[object]]::new()

    for ($i=0; $i -lt 10; $i++) {
        $inputRow = $drivers[$id][$i]
        $homeRevenue = $inputRow[0]*$inputRow[1]
        $feeRevenue = $inputRow[2]*$inputRow[3]
        $revenue = $homeRevenue+$feeRevenue
        $operating = $homeRevenue*($inputRow[4]-$inputRow[6])+$feeRevenue*($inputRow[5]-$inputRow[7]) -
            ($inputRow[8]+$inputRow[9]+$inputRow[10]+$inputRow[11])
        $depreciation = $inputRow[11]
        $capitalSpending = $inputRow[12]
        $inventory = $homeRevenue*(1-$inputRow[4])*$inputRow[14]/365
        $newWarehouse = Smaller $warehouseCap ($inventory*$inputRow[15])
        $working = $inventory - $newWarehouse*(1-$wcReserveRate) + $homeRevenue*$inputRow[16] +
            $feeRevenue*$inputRow[17] + $inputRow[18]
        if ($i -eq 0) {
            $revenue = (4*$q4Topline + 11*$revenue)/12
            $operating = (4*$q4Ebit + 11*$operating)/12
            $depreciation = (4*$q4Da + 11*$depreciation)/12
            $capitalSpending = (4*$q4Capex + 11*$capitalSpending)/12
        }
        if ($fix -ge 2) { $capitalSpending += $capitalSpending*$capitalizedCapexFraction }
        if ($i -eq ($freezeAfter-1)) {
            $reference = @{ Revenue=$revenue; Ebit=$operating; DA=$depreciation; Capex=$capitalSpending
                WorkingExCash=($working-$inputRow[18]); Warehouse=$newWarehouse }
        }
        if ($frozen -and $i -ge $freezeAfter) {
            $scale = $revenue/$reference.Revenue
            $operating = $reference.Ebit*$scale
            $depreciation = $reference.DA*$scale
            $capitalSpending = $reference.Capex*$scale
            $working = $reference.WorkingExCash*$scale+$inputRow[18]
            $newWarehouse = Smaller $warehouseCap ($reference.Warehouse*$scale)
        }
        $fixedChange = $capitalSpending-$depreciation+$inputRow[13]
        $netInvestment = $fixedChange+$working-$previousWC
        $borrowing = Larger (-$debt) (Smaller ($companyDebtFace-$debt) ($debtShare*$netInvestment))
        if ($noNew) { $borrowing = Smaller $borrowing 0 }
        $netFinance = $borrowing
        if ($i -eq 0) { $netFinance -= $companyAccrual }
        $taxable = $operating-$warehouse*$inputRow[19]-$debt*$inputRow[20]
        $tax = $minimumTax
        if ($taxable -le 0) {
            $futureLoss -= $taxable*$usableShareOfNewLosses
        } else {
            $federalBase = $taxable*(1-$state)
            $oldUse = Smaller (Smaller $historicLoss $legacyYearlyCap) ($federalBase*$annualTaxableIncomeOffset)
            $newUse = Smaller $futureLoss ($federalBase*$annualTaxableIncomeOffset-$oldUse)
            $historicLoss -= $oldUse
            $futureLoss -= $newUse
            $tax = Larger ($taxable*$state+($federalBase-$oldUse-$newUse)*$federal) $minimumTax
        }
        $netIncome = $taxable-$tax
        $cashToOwner = $netIncome-$netInvestment+$netFinance
        $discountDivisor *= 1+$discount
        $pv = $cashToOwner/$discountDivisor
        $forecastPV += $pv
        $product += $fixedChange
        $equity += ($netIncome-$cashToOwner)
        $debt += $borrowing
        $warehouse = $newWarehouse
        $previousWC = $working
        $operatingAssets = $working+$product+$otherFixed
        $balanceDifference = $operatingAssets-$debt-$equity
        if ([math]::Abs([decimal]$balanceDifference) -gt [decimal]0.0000000001) { throw "Balance difference: $id/$i" }
        $periodValues.Add([pscustomobject]@{
            Revenue=$revenue; Ebit=$operating; NI=$netIncome; Investment=$netInvestment; Borrow=$netFinance
            Cash=$cashToOwner; PV=$pv; Assets=$operatingAssets; Debt=$debt; Equity=$equity; Wc=$working
        })
    }

    $propertyRate = $inputRow[19]
    $corpRate = $inputRow[20]
    $termEbit = $operating*(1+$growth)
    $termPropertyCost = $warehouse*$propertyRate
    $termBeforeCorpTaxable = $termEbit-$termPropertyCost
    $termNopat = $termBeforeCorpTaxable*(1-$combinedTax)
    $termBeforeTax = $termBeforeCorpTaxable-$debt*$corpRate
    $termNet = $termBeforeTax*(1-$combinedTax)
    $return = $discount
    if ($id -eq 'B') { $return = $moatReturn }
    $termInvestment = $termNopat*$growth/$return
    $termDraw = $termInvestment*$debtShare
    if ($noNew) { $termDraw = Smaller $termDraw 0 }
    $termFlow = $termNet-$termInvestment+$termDraw
    $termAmount = $termFlow/($discount-$growth)
    # Reconcile growing terminal draws with actual interest on the carried debt.
    # The original Gordon result is exact only when opening debt equals draw / g.
    $fundingAdjustment = [decimal]0
    if ($fix -ge 1) {
        $steadyDebt = $termDraw/$growth
        $fundingAdjustment = ($debt-$steadyDebt)*$corpRate*(1-$combinedTax) *
            (1/($discount-$growth)-1/$discount)
        $checkDivisor = [decimal]1
        $checkValue = [decimal]0
        $scaled = [decimal]1
        $carriedDebt = $debt
        for ($j=1; $j -le 650; $j++) {
            $checkDivisor *= 1+$discount
            $checkValue += (($termBeforeCorpTaxable*$scaled-$corpRate*$carriedDebt)*(1-$combinedTax) -
                ($termInvestment-$termDraw)*$scaled)/$checkDivisor
            $carriedDebt += $termDraw*$scaled
            $scaled *= 1+$growth
        }
        if ([math]::Abs([decimal]($termAmount+$fundingAdjustment-$checkValue)) -gt [decimal]0.000001) {
            throw "Perpetuity check failed for $id"
        }
    }

    $taxAdjustmentPV = [decimal]0
    if ($fix -ge 3) {
        $y = 0
        $scaled = [decimal]1
        $carriedDebt = $debt
        $taxDivisor = $discountDivisor
        while ($futureLoss -gt 0 -and $y -lt 150) {
            $taxDivisor *= 1+$discount
            $profit = $termBeforeCorpTaxable*$scaled-$corpRate*$carriedDebt
            if ($profit -gt 0) {
                $federalBase = $profit*(1-$state)
                $capacity = $annualTaxableIncomeOffset*$federalBase
                $newUse = Smaller $futureLoss $capacity

                $futureLoss -= $newUse
                $taxWithNol = Larger ($profit*$combinedTax-$newUse*$federal) $minimumTax
                $taxAdjustmentPV += (($profit*$combinedTax)-$taxWithNol)/$taxDivisor
            }
            $carriedDebt += $termDraw*$scaled
            $scaled *= 1+$growth
            $y++
        }
        if ($futureLoss -gt 0) { throw 'NOL exhaustion check failed.' }
    }
    $raw = ($excess+$forecastPV+($termAmount+$fundingAdjustment)/$discountDivisor+$taxAdjustmentPV)/$shares
    return [pscustomobject]@{
        Raw=$raw; Floor=(Larger $raw 0); ForecastPV=$forecastPV; OriginalTerminal=$termAmount
        FundingAdjustment=$fundingAdjustment; TaxAdjustment=$taxAdjustmentPV; TermFlow=$termFlow
        Investment11=$termInvestment; Nopat11=$termNopat; Draw11=$termDraw; Debt10=$debt
        RequiredDebt11=($termDraw/$growth); Series=$periodValues
    }
}

function Get-Exit([string]$id,[decimal]$discount) {
    $term = $exitCases[$id]
    $vie = ($estimatedHomes-$outsideVieHomes)*$term[0]+($estimatedRestricted-$outsideVieRestricted)+
        $vieOtherAssets*$term[1]-($estimatedWarehouse+$warehouseFaceUplift+$vieAccrual+$term[3])
    $parent = $estimatedCash+(Larger $vie 0)+$outsideVieHomes*$term[0]+$outsideVieRestricted+
        $investments*$term[2]+$term[5]-($companyDebtFace+$parentOtherClaims+$term[4])
    $factor = [decimal]1
    for ($i=0; $i -lt $term[6]; $i++) { $factor *= 1+$discount }
    $raw = $parent/$factor/$shares
    return [pscustomobject]@{Raw=$raw;Floor=(Larger $raw 0);Nominal=$parent;Vehicle=$vie}
}

for ($fix=0; $fix -le 3; $fix++) {
    $weighted = [decimal]0
    foreach ($id in $weights.Keys) {
        $result = if ($id -in 'A','B','C') {
            Get-AuditCase $id $rate $fix $false $false
        } else {
            Get-Exit $id $rate
        }
        'Step {0} {1}: raw {2:0.00000000}, floor {3:0.00000000}' -f $fix,$id,$result.Raw,$result.Floor
        if ($id -in 'A','B','C') {
            '  PV flows {0:0.00000}; Gordon {1:0.00000}; interest adjustment at P10 {2:0.00000}; tax PV {3:0.00000}; P11 OFCF {4:0.00000}; invest {5:0.00000}; NOPAT {6:0.00000}; draw {7:0.00000}; debt {8:0.00000}; steady debt {9:0.00000}' -f
                $result.ForecastPV,$result.OriginalTerminal,$result.FundingAdjustment,$result.TaxAdjustment,
                $result.TermFlow,$result.Investment11,$result.Nopat11,$result.Draw11,$result.Debt10,$result.RequiredDebt11
            if ($fix -eq 0 -or $fix -eq 3) {
                $p1 = $result.Series[0]; $p10 = $result.Series[9]
                '  P1/P10 revenue {0:0.000}/{1:0.000}; P1/P10 net income {2:0.000}/{3:0.000}; P1/P10 OFCF {4:0.000}/{5:0.000}; P10 net operating assets/debt/equity {6:0.000}/{7:0.000}/{8:0.000}' -f
                    $p1.Revenue,$p10.Revenue,$p1.NI,$p10.NI,$p1.Cash,$p10.Cash,$p10.Assets,$p10.Debt,$p10.Equity
            }
        } else {
            '  Nominal common before floor {0:0.00000}; VIE before floor {1:0.00000}' -f $result.Nominal,$result.Vehicle
        }
        $weighted += $weights[$id]*$result.Floor
    }
    'Weighted Step {0} {1:0.00000000}' -f $fix,$weighted
}
foreach ($fix in 0,3) {
    foreach ($id in 'A','B','C') {
        $cases = @(
            (Get-AuditCase $id ($rate-[decimal]0.01) $fix $false $false),
            (Get-AuditCase $id ($rate+[decimal]0.01) $fix $false $false),
            (Get-AuditCase $id $rate $fix $true $false),
            (Get-AuditCase $id $rate $fix $false $true)
        )
        'Sensitivity step {0} {1}: {2}' -f $fix,$id, (($cases | ForEach-Object {
            '{0:0.00000000} ({1:0.00000000})' -f $_.Floor,$_.Raw
        }) -join ' | ')
    }
}


'Economic cross-checks'
'  Annualized Q3 revenue and home sales: {0}/{1}' -f (4*$latestQuarterRevenue),(4*$latestQuarterSales)
foreach ($id in 'A','B','C') {
    $run = Get-AuditCase $id $rate 3 $false $false
    $one = $run.Series[0]; $six = $run.Series[5]; $nine = $run.Series[8]; $ten = $run.Series[9]
    $incrementalMargin = ($ten.Ebit-$six.Ebit)/($ten.Revenue-$six.Revenue)
    $yearTenCost = $ten.Investment/($ten.Revenue-$nine.Revenue)
    $yearElevenCost = $run.Investment11/($ten.Revenue*$growth)
    '  {0}: P1 revenue vs Q3 annualized {1:0.00%}; P6-P10 incremental EBIT rate {2:0.00%}; P10/P11 net investment per added revenue {3:0.00%}/{4:0.00%}' -f
        $id,($one.Revenue/(4*$latestQuarterRevenue)-1),$incrementalMargin,$yearTenCost,$yearElevenCost
}
$eAtBase = Get-Exit 'E' $rate
'  E zero-recovery gross home-sale fraction: {0:0.00%}' -f ($exitCases.E[0] - $eAtBase.Nominal/$estimatedHomes)
$originalMoatReturn = $moatReturn
$moatReturn = $rate
$noMoat = Get-AuditCase 'B' $rate 3 $false $false
$moatReturn = $originalMoatReturn
'  B with R=r and the same operating forecast: {0:0.00000000}' -f $noMoat.Floor


