param([string]$ModelDocument = (Join-Path $PSScriptRoot '..\03-model.md'))
$ErrorActionPreference = 'Stop'

# Inputs from the November 18 final prospectus and November 25 closing Form 8-K.
# USD billions, except diluted shares in billions. History order is FY25 / 9M25 / 9M26.
$raw = [ordered]@{
    Revenue = @(4.585,2.545,33.242)
    EBIT = @(-8.060,-5.224,-1.260)
    NetIncome = @(-41.965,-25.107,-104.039)
    DA = @(0.040,0.024,0.250)
    ExpensedSBC = @(1.165,0.591,3.255)
    PpeCash = @(0.131,0.111,0.925)
    CapitalDeposits = @(0.054,0.051,1.955)
    ReceivablesCF = @(-0.834,-0.500,-7.076)
    PrepaidsCF = @(1.771,0.779,1.435)
    PayablesCF = @(2.079,1.867,4.377)
    DeferredCF = @(0.241,0.194,1.702)
    Acquisitions = @(0.171,0,0.589)
    OperatingCF = @(-2.637,-2.024,6.569)
    FinanceLeaseAdditions = @(0,0,1.759)
}
$yield10 = [decimal]0.0493
$premium = [decimal]0.0441
$r = $yield10 + $premium
$shares = ([decimal]7730665959 + [decimal]4818538050 + [decimal]1774342693 + [decimal]1026660010 +
    [decimal]47041287 + [decimal]1590190 + [decimal]1547676309 + [decimal]553441297 - [decimal]62208882) / [decimal]1e9
$probability = [ordered]@{ A = [decimal]0.35; B = [decimal]0.35; C = [decimal]0.15; D = [decimal]0.10; E = [decimal]0.05 }
$steadyGrowth = [decimal[]]@(0.035,0.03,0.025,0.02)
$lenderRate = [decimal[]]@(0.066,0.070,0.075,0.080)
$workflowReturn = [decimal]0.16
$decSales = [decimal]7.3
$decUsage = [decimal]0.79
$months = [decimal[]]@(3,3,3,2)
$valuationYear = 2026
$firstTax = [decimal]0.21
$secondTax = [decimal]0.03
$cashTaxRate = [decimal]0.0015
$taxState = @{ FederalNol = [decimal]8.2; NewNol = [decimal]0; StateNol = [decimal]4.2;
    FedCredit = [decimal]0.656; StateCredit = [decimal]0.343 }
$legacyNolLimit = [decimal]2
$stateNolLimit = [decimal]1
$incomeLimit = [decimal]0.80
$annualFederalCredit = [decimal]0.25
$annualStateCredit = [decimal]0.15
$annualStateExpiry = 2033
$federalCreditThreshold = [decimal]0.000025
$federalRestrictedFraction = [decimal]0.25
$ownAssetLife = 5
$priorAdvanceFraction = [decimal]0.5
$preFade = 5
$recoveryYear = 4
$recoveryProceeds = [decimal[]]@(45,28,7)
$recoveryClaims = [decimal[]]@(15,56,30,5,5.5903)
$sepDebt = [decimal]0.349 + [decimal]1.325
$septPayable = [decimal]9.426 - [decimal]0.349 - [decimal]0.907 - [decimal]1.960 - [decimal]0.450 - [decimal]0.071
$septWc = [decimal]5 + [decimal]7.892 + [decimal]1.283 - [decimal]0.050 + [decimal]0.684 - $septPayable - [decimal]1.971
$equipment = [decimal]3.061 + [decimal]4.265 - [decimal]0.684 - [decimal]0.094 - [decimal]1.128 - [decimal]0.894
$otherAssets = [decimal]0.595 + [decimal]0.094
$leaseOffset = [decimal]2.839 - [decimal]2.810
$sepCapital = $septWc + $equipment + $otherAssets + $leaseOffset
$l = $sepDebt / $sepCapital
$octNovCapex = [decimal]6
$octNovDA = [decimal]0.35
$octNovDeltaWc = [decimal]1.25
$octNovOther = [decimal]0.1
$octNovNewDebt = [decimal]1
$octNovRevenue = [decimal]6.5 + [decimal]7.2
$octNovCash = $octNovRevenue * [decimal]-0.08 + [decimal]0.95 + $octNovDA -
    $sepDebt * [decimal]0.066 * [decimal]2 / [decimal]12 - [decimal]0.05 - $octNovCapex -
    $octNovDeltaWc - $octNovOther + $octNovNewDebt + [decimal]1.10 - [decimal]0.45
$otherCashReserve = [decimal]0.907 + [decimal]1.974 - [decimal]1.325
$excess = [decimal]232.351 + [decimal]0.147 * [decimal]83 + $octNovCash - [decimal]5 - $otherCashReserve
$forecastOpening = @{
    Wc = $septWc + $octNovDeltaWc
    Equipment = $equipment + $octNovCapex - $octNovDA
    OtherAssets = $otherAssets + $octNovOther
    Debt = $sepDebt + $octNovNewDebt
}

if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne [decimal]100) { throw 'Known PV check failed.' }

# Independently parse the stated assumption tables, never the original executable or output schedules.
$publication = Get-Content -Encoding UTF8 -Raw -LiteralPath $ModelDocument
function Get-AssumptionTable([string]$firstHeader) {
    $regex = '(?m)^\| ID \| ' + [regex]::Escape($firstHeader) + ' \|[^\r\n]*\r?\n[^\r\n]*\r?\n((?:\| [A-D] \|[^\r\n]*\r?\n?){4})'
    $match = [regex]::Match($publication, $regex)
    if (-not $match.Success) { throw "Assumption table missing: $firstHeader." }
    $rows = [ordered]@{}
    foreach ($line in ($match.Groups[1].Value -split '\r?\n')) {
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        $cells = $line.Trim('|') -split '\|'
        $rows[$cells[0].Trim()] = $cells[1..($cells.Length - 1)]
    }
    return $rows
}
function Read-Numbers([string]$cell) {
    foreach ($element in ($cell -split ',')) {
        $clean = $element -replace [char]0x2212,'-' -replace '[*%\s]',''
        [decimal]::Parse($clean,[Globalization.CultureInfo]::InvariantCulture)
    }
}

$monthlyTable = Get-AssumptionTable ('Jan' + [char]0x2013 + 'Mar monthly')
$driverTable = Get-AssumptionTable 'Paid workload volume'
$costTable = Get-AssumptionTable 'Cost of revenue'
$investmentTable = Get-AssumptionTable 'SBC within costs'
$ids = 'A','B','C','D'
$inputs = @{}
for ($i=0; $i -lt 4; $i++) {
    $id = $ids[$i]
    $monthly = [decimal]0
    for ($j=0; $j -lt 4; $j++) { $monthly += (Read-Numbers $monthlyTable[$id][$j]) * $months[$j] }
    if ($monthly -ne (Read-Numbers $monthlyTable[$id][4])) { throw "P1 revenue table mismatch: $id." }
    $inputs[$id] = @{
        JanNov = $monthly; JanNovUsage = (Read-Numbers $monthlyTable[$id][5]) / [decimal]100
        G = $steadyGrowth[$i]; Rate = $lenderRate[$i]
        Volume = @(Read-Numbers $driverTable[$id][0]); Yield = @(Read-Numbers $driverTable[$id][1])
        Accounts = @(Read-Numbers $driverTable[$id][2]); ARPA = @(Read-Numbers $driverTable[$id][3])
        Cost = @(Read-Numbers $costTable[$id][0]); Rd = @(Read-Numbers $costTable[$id][1])
        Sales = @(Read-Numbers $costTable[$id][2]); Ga = @(Read-Numbers $costTable[$id][3])
        Sbc = @(Read-Numbers $investmentTable[$id][0]); DA = @(Read-Numbers $investmentTable[$id][1])
        Capex = @(Read-Numbers $investmentTable[$id][2]); Wc = @(Read-Numbers $investmentTable[$id][3])
        Other = @(Read-Numbers $investmentTable[$id][4])
    }
}

function Measure-Tax([decimal]$pretax, [decimal]$revenue, [int]$period, [hashtable]$pool, [bool]$protectCredits, [bool]$statutoryCredit) {
    $floor = $cashTaxRate * $revenue
    $pool.CreditUsed = [decimal]0
    if ($pretax -le 0) { $pool.NewNol -= $pretax; return $floor }
    $legacy = [math]::Min($pool.FederalNol,[math]::Min($legacyNolLimit,$pretax*$incomeLimit))
    $new = [math]::Min($pool.NewNol,$pretax*$incomeLimit-$legacy)
    $pool.FederalNol -= $legacy
    $pool.NewNol -= $new
    if ($valuationYear + $period -gt $annualStateExpiry) { $pool.StateNol = [decimal]0 }
    $stateNol = [math]::Min($pool.StateNol,[math]::Min($pretax,$stateNolLimit))
    $pool.StateNol -= $stateNol
    $federal = ($pretax-$legacy-$new)*$firstTax
    $state = ($pretax-$stateNol)*$secondTax
    $fedLimit = $federal
    if ($statutoryCredit) {
        $fedLimit -= [math]::Max([decimal]0,$federal-$federalCreditThreshold) * $federalRestrictedFraction
    }
    $fedUse = [math]::Min($pool.FedCredit,[math]::Min($annualFederalCredit,$fedLimit))
    $stateUse = [math]::Min($pool.StateCredit,[math]::Min($annualStateCredit,$state))
    if ($protectCredits) {
        # Charge only credits that can reduce a tax bill under the stated combined cash floor.
        $room = [math]::Max([decimal]0, $federal+$state-$floor)
        $fedUse = [math]::Min($fedUse,$room)
        $stateUse = [math]::Min($stateUse,$room-$fedUse)
    }
    $pool.FedCredit -= $fedUse
    $pool.StateCredit -= $stateUse
    $pool.CreditUsed = $fedUse + $stateUse
    return [math]::Max($floor,$federal+$state-$fedUse-$stateUse)
}

function Get-OriginatedDepreciation([int]$period, [hashtable]$paidCapex) {
    [decimal]$depreciation = 0
    $openCost = $forecastOpening.Equipment
    for ($delay=0; $delay -le 1; $delay++) {
        $fraction = [decimal]1-$priorAdvanceFraction
        if ($delay -eq 1) { $fraction = $priorAdvanceFraction }
        if ($period -gt $delay -and $period -le ($ownAssetLife + $delay)) {
            $depreciation += $openCost*$fraction/[decimal]$ownAssetLife
        }
        for ($age=1; $age -le $ownAssetLife; $age++) {
            $vintage = $period - $age - $delay
            if ($vintage -gt 0) { $depreciation += $paidCapex[$vintage]*$fraction/[decimal]$ownAssetLife }
        }
    }
    return $depreciation
}

function Build-Case([string]$id, [decimal]$discount, [bool]$borrow, [bool]$freeze, [bool]$protectCredits, [bool]$statutoryCredit, [bool]$assetCorrection) {
    $arg = $inputs[$id]
    $g = $arg.G
    $return = $discount
    $baseReturn = $r
    if ($id -eq 'A') { $return = $workflowReturn; $baseReturn = $workflowReturn }
    $terminalTax = $firstTax + $secondTax
    $u = $decSales*$decUsage + $arg.JanNov*$arg.JanNovUsage
    $s = $decSales + $arg.JanNov - $u
    $taxPool = $taxState.Clone()
    $oldWc = $forecastOpening.Wc
    $assetBasis = $forecastOpening.Equipment
    $otherBasis = $forecastOpening.OtherAssets
    $debt = $forecastOpening.Debt
    $capital = $oldWc+$assetBasis+$otherBasis+$leaseOffset
    $common = $capital-$debt
    $paidCapex = @{}
    [decimal]$forecastPv=0
    [decimal]$df=1
    [decimal]$running=0
    [decimal]$funding=0
    $rows = for ($p=1; $p -le 10; $p++) {
        $idx = $p-1
        $ref = $idx
        if ($freeze -and $p -gt $preFade) { $ref = $preFade-1 }
        $prev = $u+$s
        if ($p -gt 1) {
            $u=$u*([decimal]1+$arg.Volume[$idx-1]/[decimal]100)*([decimal]1+$arg.Yield[$idx-1]/[decimal]100)
            $s=$s*([decimal]1+$arg.Accounts[$idx-1]/[decimal]100)*([decimal]1+$arg.ARPA[$idx-1]/[decimal]100)
        }
        $sales = $u+$s
        $statedMargin = [decimal]1-($arg.Cost[$ref]+$arg.Rd[$ref]+$arg.Sales[$ref]+$arg.Ga[$ref])/[decimal]100
        $statedDA = $arg.DA[$ref]*$sales/[decimal]100
        $da = $statedDA
        if ($assetCorrection) {
            $da = Get-OriginatedDepreciation $p $paidCapex
            if ($freeze -and $p -gt $preFade) { $da = $frozenDaRatio*$sales }
        }
        if ($p -eq $preFade) { $frozenDaRatio=$da/$sales }
        $ebit = $statedMargin*$sales+$statedDA-$da
        $newWc = $arg.Wc[$ref]*$sales/[decimal]100
        $otherSpent = $arg.Other[$idx]*$sales/[decimal]100
        $grossCapex = $arg.Capex[$ref]*$sales/[decimal]100
        if ($p -eq 10 -and -not $freeze) {
            # Match required P11 reinvestment at P10 ratios and the base-case return.
            $continuingWc = ($newWc*$g)/([decimal]1+$g)
            $grossCapex = $da + ($g/$baseReturn)*$ebit*([decimal]1-$terminalTax) - $continuingWc - $otherSpent
        }
        $paidCapex[$p] = $grossCapex
        $netInvestment = $grossCapex + ($newWc-$oldWc) + $otherSpent - $da
        $preTax = $ebit-$debt*$arg.Rate
        $taxBill = Measure-Tax $preTax $sales $p $taxPool $protectCredits $statutoryCredit
        $netIncome = $preTax-$taxBill
        $newDebt = [decimal]0
        if ($borrow) { $newDebt = [math]::Max(-$debt,$netInvestment*$l) }
        $ownerCf = $netIncome+$da-$grossCapex-($newWc-$oldWc)-$otherSpent+$newDebt
        $df *= [decimal]1+$discount
        $forecastPv += $ownerCf/$df
        $running += $ownerCf
        $funding = [math]::Max($funding,-$running)
        $assetBasis += $grossCapex-$da
        $otherBasis += $otherSpent
        $debt += $newDebt
        $common += $netIncome-$ownerCf
        $bsAssets = $newWc+$assetBasis+$otherBasis+$leaseOffset
        $closingError = $bsAssets-$debt-$common
        if ([math]::Abs($closingError) -gt [decimal]0.00000000001) { throw "Balance error in $id at $p." }
        $oldWc=$newWc
        [pscustomobject]@{
            Year=$p; Sales=$sales; Growth=$sales/$prev-[decimal]1; EBIT=$ebit; DA=$da; Margin=$ebit/$sales
            Tax=$taxBill; CreditUsed=$taxPool.CreditUsed; NetIncome=$netIncome; OwnerCF=$ownerCf; Capex=$grossCapex; Borrowing=$newDebt;
            Wc=$newWc; Equipment=$assetBasis; Capital=$bsAssets; Debt=$debt; Common=$common
        }
    }
    $last=$rows[-1]
    if ([math]::Abs($last.Growth-$g) -gt [decimal]0.02) { throw "Terminal growth check failed for $id." }
    $nextSales=$last.Sales*([decimal]1+$g)
    $physicalNextDa = Get-OriginatedDepreciation 11 $paidCapex
    [decimal]$steadyDaRatio = 0
    [decimal]$growthFactor = 1
    for ($age=1; $age -le ($ownAssetLife+1); $age++) {
        $growthFactor *= [decimal]1+$g
        $weight = [decimal]1
        if ($age -eq 1) { $weight = [decimal]1-$priorAdvanceFraction }
        if ($age -eq ($ownAssetLife+1)) { $weight = $priorAdvanceFraction }
        $steadyDaRatio += ($last.Capex/$last.Sales)*$weight/($growthFactor*[decimal]$ownAssetLife)
    }
    $nextEbit=$last.EBIT*([decimal]1+$g)
    $nextPretax=$nextEbit-$debt*$arg.Rate
    $normalizedTax=[math]::Max($nextSales*$cashTaxRate,$nextPretax*$terminalTax)
    $nopat=$nextEbit*([decimal]1-$terminalTax)
    $required=$g/$return*$nopat
    $termDebt=[decimal]0
    if ($borrow) { $termDebt=$l*$required }
    $nextCash=$nextPretax-$normalizedTax-$required+$termDebt
    $terminalPv=$nextCash/($discount-$g)/$df
    $taxPv=[decimal]0
    $taxDF=$df
    $taxable=$nextPretax
    $salesTerm=$nextSales
    for ($p=11; $p -le 110 -and $taxable -gt 0; $p++) {
        if ($taxPool.FederalNol+$taxPool.NewNol+$taxPool.StateNol+$taxPool.FedCredit+$taxPool.StateCredit -le [decimal]0.00000001) { break }
        $taxDF*=[decimal]1+$discount
        $baselineTax=[math]::Max($salesTerm*$cashTaxRate,$taxable*$terminalTax)
        $afterCredits=Measure-Tax $taxable $salesTerm $p $taxPool $protectCredits $statutoryCredit
        $taxPv+=($baselineTax-$afterCredits)/$taxDF
        $taxable*=[decimal]1+$g
        $salesTerm*=[decimal]1+$g
    }
    $rawEquity=$forecastPv+$terminalPv+$taxPv+$excess

    # Upper bound diagnostic on legacy asset carrying amounts: all forecast capex has two
    # full years of commissioning and a five-year depreciation life thereafter.
    $generousBookCap=[decimal]0
    for ($p=4; $p -le 10; $p++) {
        $weight=[math]::Min([decimal]1,([decimal]$p-[decimal]3)/[decimal]5)
        $generousBookCap+=$rows[$p-1].Capex*$weight
    }
    return [pscustomobject][ordered]@{
        Id=$id; PerShare=[math]::Max([decimal]0,$rawEquity)/$shares; Raw=$rawEquity/$shares
        P1=$rows[0].Sales; P1CF=$rows[0].OwnerCF; P10Rev=$last.Sales; P10Growth=$last.Growth
        P10Margin=$last.Margin; P10DA=$last.DA; P10Capex=$last.Capex; P10Equipment=$last.Equipment
        P10Debt=$last.Debt; P10ROIC=$last.EBIT*([decimal]1-$terminalTax)/$last.Capital
        P11DAConfirmation=$physicalNextDa/$nextSales; SteadyDAConfirmation=$steadyDaRatio
        P5toP10IncrementalMargin=($last.EBIT-$rows[4].EBIT)/($last.Sales-$rows[4].Sales)
        P11NOPAT=$nopat; P11Investment=$required; P11Borrowing=$termDebt; P11OwnerCF=$nextCash
        ForecastPV=$forecastPv; TerminalPV=$terminalPv; FiniteTaxPV=$taxPv; Funding=$funding
        GenerousBookCap=$generousBookCap; Rows=$rows
    }
}

$ttm=[ordered]@{}
foreach ($name in $raw.Keys) { $ttm[$name]=[decimal]$raw[$name][0]-[decimal]$raw[$name][1]+[decimal]$raw[$name][2] }
$ttm['CashCapex']=$ttm.PpeCash+$ttm.CapitalDeposits
$ttm['WcInvestment']=-($ttm.ReceivablesCF+$ttm.PrepaidsCF+$ttm.PayablesCF+$ttm.DeferredCF)
$ttm['CashAfterCashCapex']=$ttm.OperatingCF-$ttm.CashCapex
[pscustomobject]$ttm | ConvertTo-Csv -NoTypeInformation

$netRecovery=[decimal]0
foreach ($v in $recoveryProceeds) { $netRecovery+=$v }
foreach ($v in $recoveryClaims) { $netRecovery-=$v }
$distressDf=[decimal]1
for ($p=1;$p -le $recoveryYear;$p++) { $distressDf *= [decimal]1+$r }
[pscustomobject]@{ Rate=$r; Shares=$shares; L=$l; SepCapital=$sepCapital; ExcessCash=$excess; EBeforeFloor=$netRecovery/$distressDf/$shares;
    EValue=[math]::Max([decimal]0,$netRecovery/$distressDf)/$shares } | ConvertTo-Csv -NoTypeInformation

$weighted=[decimal[]]@(0,0,0,0)
$totalProbability=$probability.E
$values = foreach ($id in $ids) {
    $totalProbability+=$probability[$id]
    $legacy = Build-Case $id $r $true $false $false $false $false
    $floor = Build-Case $id $r $true $false $true $false $false
    $credit = Build-Case $id $r $true $false $true $true $false
    $corrected = Build-Case $id $r $true $false $true $true $true
    $baseValues = $legacy,$floor,$credit,$corrected
    for ($i=0;$i -lt $baseValues.Length;$i++) { $weighted[$i]+=$probability[$id]*$baseValues[$i].PerShare }
    $lo = Build-Case $id ($r-[decimal]0.01) $true $false $true $true $true
    $hi = Build-Case $id ($r+[decimal]0.01) $true $false $true $true $true
    $nodebt = Build-Case $id $r $false $false $true $true $true
    $held = Build-Case $id $r $true $true $true $true $true
    $legacyHeld = Build-Case $id $r $true $true $false $false $false
    [pscustomobject][ordered]@{
        Id=$id; ModelRerun=$legacy.PerShare; AfterFloor=$floor.PerShare; AfterFederalCredit=$credit.PerShare; Corrected=$corrected.PerShare
        CorrectedMinus100=$lo.PerShare; CorrectedPlus100=$hi.PerShare; CorrectedNoBorrowing=$nodebt.PerShare
        CorrectedRatiosHeld=$held.PerShare; OriginalRatiosHeld=$legacyHeld.PerShare; P1=$legacy.P1
        LegacyBook=$legacy.P10Equipment; TwoYearDelayUpperBound=$legacy.GenerousBookCap;
        CorrectedBook=$corrected.P10Equipment; OriginalP10DA=$legacy.P10DA; CorrectedP10DA=$corrected.P10DA;
        CorrectedP10Capex=$corrected.P10Capex; CorrectedP10Margin=$corrected.P10Margin
        CorrectedFunding=$corrected.Funding; P11NOPAT=$corrected.P11NOPAT; P11NetInvestment=$corrected.P11Investment
        CorrectedP11OwnerCF=$corrected.P11OwnerCF; ForecastPV=$corrected.ForecastPV; TerminalPV=$corrected.TerminalPV
        TaxBridgePV=$corrected.FiniteTaxPV; P1TaxLegacy=$legacy.Rows[0].Tax; P2TaxLegacy=$legacy.Rows[1].Tax;
        P2TaxFloorCorrected=$floor.Rows[1].Tax; P3TaxLegacy=$legacy.Rows[2].Tax; P3TaxAfterFloor=$floor.Rows[2].Tax
        LegacyP1OwnerCF=$legacy.P1CF; CorrectedP1OwnerCF=$corrected.P1CF;
        P1Margin=$corrected.Rows[0].Margin; P10Revenue=$corrected.P10Rev; P10Growth=$corrected.P10Growth;
        P5toP10IncrementalMargin=$corrected.P5toP10IncrementalMargin; P11PhysicalDARatio=$corrected.P11DAConfirmation;
        ConstantMixDARatio=$corrected.SteadyDAConfirmation; P10DARatio=$corrected.P10DA/$corrected.P10Rev;
        P10CapexRatio=$corrected.P10Capex/$corrected.P10Rev; P10OwnerCF=$corrected.Rows[-1].OwnerCF;
        P10Debt=$corrected.P10Debt; P10OperatingCapital=$corrected.Rows[-1].Capital;
        FirstLostCredit=($legacy.Rows | Where-Object { $_.CreditUsed -ne $floor.Rows[$_.Year-1].CreditUsed } | Select-Object -First 1 -ExpandProperty Year);
        LegacyCreditUse=($legacy.Rows.CreditUsed -join ' '); CorrectedFloorCreditUse=($floor.Rows.CreditUsed -join ' ')
    }
}
if ($totalProbability -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
$values | ConvertTo-Csv -NoTypeInformation
[pscustomobject]@{
    TotalProbability=$totalProbability; ModelRerun=$weighted[0]; CreditFloorEffect=$weighted[1]-$weighted[0];
    FederalCreditEffect=$weighted[2]-$weighted[1]; AssetCorrectionEffect=$weighted[3]-$weighted[2]; Corrected=$weighted[3]
} | ConvertTo-Csv -NoTypeInformation
