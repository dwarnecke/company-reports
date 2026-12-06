$ErrorActionPreference = 'Stop'

# Lithium Argentina AG — model-stage DCF
# Units are US$ millions except tonnes, per-tonne figures, ratios and per-share values.
# All percentages are stored as decimals. All material arithmetic uses [decimal].

$decimalTest = [decimal]1 / [decimal]8
if ($decimalTest -ne [decimal]0.125) { throw 'Decimal arithmetic test failed.' }

# Required common hurdle rate: newest Treasury observation plus newest monthly Damodaran ERP.
$treasury10Y = [decimal]0.0515       # 2026-11-13 Daily Treasury Par Yield Curve, 10-year
$impliedERP = [decimal]0.0441        # 2026-11-01 TTM adjusted-payout implied US ERP
$r = $treasury10Y + $impliedERP
$g = [decimal]0.0200                 # Federal Reserve September 2026 longer-run PCE inflation

$valuationDate = [datetime]'2026-11-14'
$shares = [decimal]173.1
$excessAssets = [decimal]76.681

# Observed financing share L. Parent debt is the September 30 carrying amount; project debt
# is LAR's 44.8% share of Minera Exar third-party debt. Invested capital adds common book
# equity and deducts only the excess assets identified in research.
$latestParentDebt = [decimal]428.309
$latestProjectDebtShare = [decimal]357.570 * [decimal]0.448
$latestCommonEquity = [decimal]805.557
$latestDebt = $latestParentDebt + $latestProjectDebtShare
$openingInvestedCapital = $latestDebt + $latestCommonEquity - $excessAssets
$L = $latestDebt / $openingInvestedCapital

# Known October 2026 note repurchase is reflected before forecast cash flows.
$openingParentDebt = [decimal]238.750
$openingStage1Debt = $latestProjectDebtShare
$openingDebtAtValuation = $openingParentDebt + $openingStage1Debt
$minimumOperatingCash = [decimal]50.000

$cauchariEquityShare = [decimal]0.448
$cauchariFundingShare = [decimal]0.49
$ppgShare = [decimal]0.33

$openingStage1Nwc = ([decimal]398.514 - [decimal]59.505) * $cauchariEquityShare
$historicalExarOperatingCapital = [decimal]1374.536 + [decimal]398.514 - [decimal]59.505
$historicalExarAnnualizedNetIncome = [decimal]113.061 * [decimal]4 / [decimal]3
$historicalReturnOnOperatingCapital = $historicalExarAnnualizedNetIncome / $historicalExarOperatingCapital

$probabilities = [ordered]@{
    O1 = [decimal]0.18
    O2 = [decimal]0.27
    O3 = [decimal]0.14
    O4 = [decimal]0.13
    O5 = [decimal]0.18
    O6 = [decimal]0.08
    O7 = [decimal]0.02
}

$outcomeNames = [ordered]@{
    O1 = 'Steady Harvest'
    O2 = 'Modular Growth'
    O3 = 'Cauchari Buildout'
    O4 = 'PPG First'
    O5 = 'Dual Buildout'
    O6 = 'Operating Impairment'
    O7 = 'Financial Restructuring'
}

# Common representative realized-price path. P1 is below the Q3 realized price because
# management reported that spot prices were falling and sales use an approximately 20-day lag.
$price = New-Object 'decimal[]' 10
$price[0] = [decimal]16800
$price[1] = [decimal]15800
$price[2] = [decimal]15500
for ($i = 3; $i -lt 10; $i++) { $price[$i] = $price[$i - 1] * ([decimal]1 + $g) }

$nwcRatio = @([decimal]0.48, [decimal]0.47, [decimal]0.46, [decimal]0.45, [decimal]0.45,
              [decimal]0.45, [decimal]0.45, [decimal]0.45, [decimal]0.45, [decimal]0.45)
$stage1TaxRate = @([decimal]0.40, [decimal]0.375, [decimal]0.35, [decimal]0.35, [decimal]0.35,
                   [decimal]0.35, [decimal]0.35, [decimal]0.35, [decimal]0.35, [decimal]0.35)
$projectDebtRate = @([decimal]0.055, [decimal]0.055, [decimal]0.060, [decimal]0.060, [decimal]0.060,
                     [decimal]0.060, [decimal]0.0715, [decimal]0.0715, [decimal]0.0715, [decimal]0.0715)
$parentDebtRate = @([decimal]0.03447, [decimal]0.040, [decimal]0.040, [decimal]0.040, [decimal]0.040,
                    [decimal]0.040, [decimal]0.0715, [decimal]0.0715, [decimal]0.0715, [decimal]0.0715)
$parentCashOverhead = New-Object 'decimal[]' 10
$sbcExpense = New-Object 'decimal[]' 10
$parentCashOverhead[0] = [decimal]21.0
$sbcExpense[0] = [decimal]17.6
$sbcExpense[1] = [decimal]16.5
$sbcExpense[2] = [decimal]15.5
for ($i = 1; $i -lt 10; $i++) { $parentCashOverhead[$i] = $parentCashOverhead[$i - 1] * ([decimal]1 + $g) }
for ($i = 3; $i -lt 10; $i++) { $sbcExpense[$i] = $sbcExpense[$i - 1] * ([decimal]1 + $g) }

function Get-Volumes([string]$Id) {
    switch ($Id) {
        'O1' { return @{ S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,0,0,0,0,0,0,0,0,0); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$false } }
        'O2' { return @{ S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,2,8,10,10,10,10,10,10,10); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$true } }
        'O3' { return @{ S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,0,0,10,25,40,45,45,45,45); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$false } }
        'O4' { return @{ S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,0,0,0,0,0,0,0,0,0); PPG=@(0,0,0,0,0,10,30,45,50,50); Module=$false } }
        'O5' { return @{ S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,0,0,10,25,40,45,45,45,45); PPG=@(0,0,0,0,0,10,30,45,50,50); Module=$false } }
        'O6' { return @{ S1=@(36,30,25,28,28,28,28,28,28,28); S2=@(0,0,0,0,0,0,0,0,0,0); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$false } }
        'O7' { return @{ S1=@(32,15,0,0,0,0,0,0,0,0); S2=@(0,0,0,0,0,0,0,0,0,0); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$false } }
    }
}

function Get-InitialCapex([string]$Id, [int]$Index) {
    $module = @([decimal]16.556708, [decimal]55.189027, [decimal]38.632318, 0,0,0,0,0,0,0)
    $full = @([decimal]24.835062, [decimal]99.340248, [decimal]173.845434, [decimal]149.010372, [decimal]49.670124, 0,0,0,0,0)
    $ppg = @([decimal]10.89, [decimal]25.41, [decimal]54.45, [decimal]90.75, [decimal]90.75,
             [decimal]54.45, [decimal]36.30, 0,0,0)
    $s2 = [decimal]0
    $pg = [decimal]0
    if ($Id -eq 'O2') { $s2 = $module[$Index] }
    if ($Id -eq 'O3' -or $Id -eq 'O5') { $s2 = $full[$Index] }
    if ($Id -eq 'O4' -or $Id -eq 'O5') { $pg = $ppg[$Index] }
    return @{ S2=$s2; PPG=$pg }
}

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    for ($j = 1; $j -le $Period; $j++) { $factor = $factor * ([decimal]1 + $Rate) }
    return $factor
}

function Invoke-OutcomeModel([string]$Id, [bool]$ZeroInvestmentBorrowing = $false) {
    $vol = Get-Volumes $Id
    $fundingShare = if ($ZeroInvestmentBorrowing) { [decimal]0 } else { $L }

    $stage1Debt = $openingStage1Debt
    $stage2Debt = [decimal]0
    $ppgDebt = [decimal]0
    $parentDebt = $openingParentDebt
    $investedCapital = $openingInvestedCapital
    $stage1Nwc = $openingStage1Nwc
    $stage2Nwc = [decimal]0
    $ppgNwc = [decimal]0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $t = $i + 1
        $endDate = $valuationDate.AddYears($t).ToString('yyyy-MM-dd')
        $p = $price[$i]
        if ($Id -eq 'O6') { $p = $p * [decimal]0.90 }
        if ($Id -eq 'O7') { $p = $p * [decimal]0.85 }

        $s1Volume = [decimal]$vol.S1[$i]
        $s2Volume = [decimal]$vol.S2[$i]
        $ppgVolume = [decimal]$vol.PPG[$i]

        $s1Revenue = $s1Volume * [decimal]1000 * $p / [decimal]1000000 * $cauchariEquityShare
        $s2Revenue = $s2Volume * [decimal]1000 * $p / [decimal]1000000 * $cauchariEquityShare
        $ppgRevenue = $ppgVolume * [decimal]1000 * $p / [decimal]1000000 * $ppgShare
        $revenue = $s1Revenue + $s2Revenue + $ppgRevenue

        $costInflator = [decimal]1
        for ($j = 1; $j -le $i; $j++) { $costInflator = $costInflator * ([decimal]1 + $g) }
        $s1CostPerTonne = [decimal]6800 * $costInflator
        if ($Id -eq 'O6') {
            $s1CostPerTonne = @([decimal]7500,[decimal]8500,[decimal]9500,[decimal]9000,[decimal]9180,
                                [decimal]9363.6,[decimal]9550.872,[decimal]9741.88944,[decimal]9936.7272288,[decimal]10135.461773376)[$i]
        }
        if ($Id -eq 'O7') { $s1CostPerTonne = @([decimal]8500,[decimal]11000,0,0,0,0,0,0,0,0)[$i] }
        $s2CostPerTonne = [decimal]5500 * $costInflator
        $ppgCostPerTonne = [decimal]5344 * $costInflator

        $s1OperatingCost = $s1Volume * [decimal]1000 * $s1CostPerTonne / [decimal]1000000 * $cauchariEquityShare
        $s2OperatingCost = $s2Volume * [decimal]1000 * $s2CostPerTonne / [decimal]1000000 * $cauchariEquityShare
        $ppgOperatingCost = $ppgVolume * [decimal]1000 * $ppgCostPerTonne / [decimal]1000000 * $ppgShare

        $s1DA = if ($s1Volume -gt 0) { [decimal]64 * $cauchariEquityShare } else { [decimal]0 }
        if ($Id -eq 'O6' -and $i -ge 2) { $s1DA = [decimal]20 }
        if ($Id -eq 'O7') { $s1DA = if ($i -eq 0) { [decimal]24 } elseif ($i -eq 1) { [decimal]10 } else { [decimal]0 } }
        $s2FullDA = if ($vol.Module) { ([decimal]50 * ([decimal]10/[decimal]45)) * $cauchariEquityShare } else { [decimal]50 * $cauchariEquityShare }
        $s2FullVolume = if ($vol.Module) { [decimal]10 } else { [decimal]45 }
        $s2DA = if ($s2Volume -gt 0) { $s2FullDA * ($s2Volume / $s2FullVolume) } else { [decimal]0 }
        $ppgDA = if ($ppgVolume -gt 0) { [decimal]55 * $ppgShare * ($ppgVolume/[decimal]50) } else { [decimal]0 }
        $parentDA = if ($Id -eq 'O7' -and $i -ge 2) { [decimal]0 } else { [decimal]0.35 }
        $totalDA = $s1DA + $s2DA + $ppgDA + $parentDA

        $s1Interest = $stage1Debt * $projectDebtRate[$i]
        $s2HasProduction = $s2Volume -gt 0
        $ppgHasProduction = $ppgVolume -gt 0
        $s2InterestExpense = if ($s2HasProduction) { $stage2Debt * $projectDebtRate[$i] } else { [decimal]0 }
        $ppgInterestExpense = if ($ppgHasProduction) { $ppgDebt * $projectDebtRate[$i] } else { [decimal]0 }
        $s2CapitalizedInterest = if (-not $s2HasProduction) { $stage2Debt * $projectDebtRate[$i] } else { [decimal]0 }
        $ppgCapitalizedInterest = if (-not $ppgHasProduction) { $ppgDebt * $projectDebtRate[$i] } else { [decimal]0 }
        $parentInterest = $parentDebt * $parentDebtRate[$i]

        $s1Pretax = $s1Revenue - $s1OperatingCost - $s1DA - $s1Interest
        $s2Pretax = $s2Revenue - $s2OperatingCost - $s2DA - $s2InterestExpense
        $ppgPretax = $ppgRevenue - $ppgOperatingCost - $ppgDA - $ppgInterestExpense
        $s1Tax = if ($s1Pretax -gt 0) { $s1Pretax * $stage1TaxRate[$i] } else { [decimal]0 }
        $s2Tax = if ($s2Pretax -gt 0) { $s2Pretax * [decimal]0.25 } else { [decimal]0 }
        $ppgTax = if ($ppgPretax -gt 0) { $ppgPretax * [decimal]0.25 } else { [decimal]0 }
        $tax = $s1Tax + $s2Tax + $ppgTax

        $cashOverhead = if ($Id -eq 'O7' -and $i -ge 2) { [decimal]0 } else { $parentCashOverhead[$i] }
        $sbc = if ($Id -eq 'O7' -and $i -ge 2) { [decimal]0 } else { $sbcExpense[$i] }
        $netIncome = ($s1Pretax-$s1Tax) + ($s2Pretax-$s2Tax) + ($ppgPretax-$ppgTax) - $cashOverhead - $sbc - $parentInterest
        $ebitda = ($s1Revenue-$s1OperatingCost) + ($s2Revenue-$s2OperatingCost) + ($ppgRevenue-$ppgOperatingCost) - $cashOverhead - $sbc

        $s1TargetNwc = $s1Revenue * $nwcRatio[$i]
        $s2TargetNwc = $s2Revenue * $nwcRatio[$i]
        $ppgTargetNwc = $ppgRevenue * $nwcRatio[$i]
        $s1WcInvestment = $s1TargetNwc - $stage1Nwc
        $s2WcInvestment = $s2TargetNwc - $stage2Nwc
        $ppgWcInvestment = $ppgTargetNwc - $ppgNwc
        $wcInvestment = $s1WcInvestment + $s2WcInvestment + $ppgWcInvestment

        $initial = Get-InitialCapex $Id $i
        $s1Sustain = if ($s1Volume -gt 0) { [decimal]23.7 * $cauchariFundingShare } else { [decimal]0 }
        if ($Id -eq 'O6') { $s1Sustain = [decimal]18 * $cauchariFundingShare }
        if ($Id -eq 'O7') { $s1Sustain = if ($i -eq 0) { [decimal]6 } elseif ($i -eq 1) { [decimal]2 } else { [decimal]0 } }
        $s2Sustain = [decimal]0
        if ($s2Volume -gt 0) {
            if ($vol.Module) { $s2Sustain = ([decimal]378/[decimal]40)*([decimal]10/[decimal]45)*$cauchariFundingShare*($s2Volume/[decimal]10) }
            else { $s2Sustain = ([decimal]378/[decimal]40)*$cauchariFundingShare*($s2Volume/[decimal]45) }
        }
        $ppgSustain = if ($ppgVolume -gt 0) { ([decimal]0.350*$ppgShare)*($ppgVolume/[decimal]50) } else { [decimal]0 }
        $parentCapex = if ($Id -eq 'O7' -and $i -ge 2) { [decimal]0 } else { [decimal]0.5 }
        $s1Capex = $s1Sustain
        $s2Capex = [decimal]$initial.S2 + $s2Sustain
        $ppgCapex = [decimal]$initial.PPG + $ppgSustain

        $otherReinvestment = $s2CapitalizedInterest + $ppgCapitalizedInterest
        $baseCapex = $s1Capex + $s2Capex + $ppgCapex + $parentCapex
        $baseNetInvestment = $baseCapex - $totalDA + $wcInvestment + $otherReinvestment

        # Fade capital intensity during years 9-10 so terminal growth earns exactly r.
        # This is applied only to going-concern outcomes with positive common income.
        $capex = $baseCapex
        if ($i -ge 8 -and $Id -ne 'O7' -and $netIncome -gt 0) {
            $requiredNetInvestment = $netIncome * $g / ($r * ([decimal]1-$fundingShare))
            $terminalCapex = $totalDA + $requiredNetInvestment - $wcInvestment - $otherReinvestment
            if ($terminalCapex -lt 0) { $terminalCapex = [decimal]0 }
            $capex = if ($i -eq 8) { ($baseCapex + $terminalCapex)/[decimal]2 } else { $terminalCapex }
            $extraCapex = $capex - $baseCapex
            $activeRevenue = $s1Revenue + $s2Revenue + $ppgRevenue
            if ($activeRevenue -gt 0) {
                $s1Capex += $extraCapex * ($s1Revenue/$activeRevenue)
                $s2Capex += $extraCapex * ($s2Revenue/$activeRevenue)
                $ppgCapex += $extraCapex * ($ppgRevenue/$activeRevenue)
            } else { $parentCapex += $extraCapex }
        }

        $s1NetInvestment = $s1Capex - $s1DA + $s1WcInvestment
        $s2NetInvestment = $s2Capex - $s2DA + $s2WcInvestment + $s2CapitalizedInterest
        $ppgNetInvestment = $ppgCapex - $ppgDA + $ppgWcInvestment + $ppgCapitalizedInterest
        $parentNetInvestment = $parentCapex - $parentDA
        $netInvestment = $s1NetInvestment + $s2NetInvestment + $ppgNetInvestment + $parentNetInvestment

        $s1NetBorrowing = $fundingShare * $s1NetInvestment
        $s2NetBorrowing = $fundingShare * $s2NetInvestment
        $ppgNetBorrowing = $fundingShare * $ppgNetInvestment
        $parentNetBorrowing = $fundingShare * $parentNetInvestment
        if (-not $ZeroInvestmentBorrowing -and $i -eq 0 -and $Id -ne 'O7') { $parentNetBorrowing -= [decimal]58.750 }
        if ($Id -eq 'O7') {
            # Formal restructuring path: no new lender funding. Existing cash is consumed;
            # common recovery is modeled separately at zero.
            $s1NetBorrowing = [decimal]0
            $s2NetBorrowing = [decimal]0
            $ppgNetBorrowing = [decimal]0
            $parentNetBorrowing = if ($i -eq 0) { [decimal]-58.750 } else { [decimal]0 }
        }
        $netBorrowing = $s1NetBorrowing + $s2NetBorrowing + $ppgNetBorrowing + $parentNetBorrowing

        $ownerCash = $netIncome + $totalDA - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        # No pre-event distributions are assumed in the restructuring path; all operating
        # liquidity and working-capital realization remain behind creditor claims.
        if ($Id -eq 'O7') { $ownerCash = [decimal]0 }

        $stage1Debt += $s1NetBorrowing
        $stage2Debt += $s2NetBorrowing
        $ppgDebt += $ppgNetBorrowing
        $parentDebt += $parentNetBorrowing
        if ($stage1Debt -lt 0) { $stage1Debt = [decimal]0 }
        if ($stage2Debt -lt 0) { $stage2Debt = [decimal]0 }
        if ($ppgDebt -lt 0) { $ppgDebt = [decimal]0 }
        if ($parentDebt -lt 0) { $parentDebt = [decimal]0 }
        $endingDebt = $stage1Debt + $stage2Debt + $ppgDebt + $parentDebt

        $investedCapital += $netInvestment
        $endingCommonOperatingEquity = $investedCapital - $endingDebt
        $stage1Nwc = $s1TargetNwc
        $stage2Nwc = $s2TargetNwc
        $ppgNwc = $ppgTargetNwc

        $rows += [pscustomobject]@{
            ID=$Id; Period=$t; EndDate=$endDate; Price=$p; Stage1Kt=$s1Volume; Stage2Kt=$s2Volume; PPGKt=$ppgVolume
            Revenue=$revenue; EBITDA=$ebitda; EBITDAMargin=if($revenue-ne0){$ebitda/$revenue}else{[decimal]0}
            InterestExpense=$s1Interest+$s2InterestExpense+$ppgInterestExpense+$parentInterest
            Tax=$tax; NetIncome=$netIncome; DA=$totalDA; Capex=$capex; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashMargin=if($revenue-ne0){$ownerCash/$revenue}else{[decimal]0}
            EndingDebt=$endingDebt; InvestedCapital=$investedCapital; OperatingCash=$minimumOperatingCash
            OperatingEquity=$endingCommonOperatingEquity; NWC=$stage1Nwc+$stage2Nwc+$ppgNwc
        }
    }

    $pvExplicit = [decimal]0
    foreach ($row in $rows) {
        if ($Id -eq 'O7' -and $row.Period -gt 2) { continue }
        $pvExplicit += $row.OwnerCash / (Get-DiscountFactor $r $row.Period)
    }

    $last = $rows[-1]
    $terminalOwnerCash = [decimal]0
    $terminalValue = [decimal]0
    $terminalRevenue = [decimal]0
    $terminalNI = [decimal]0
    $terminalDA = [decimal]0
    $terminalWCInvestment = [decimal]0
    $terminalNetInvestment = [decimal]0
    $terminalCapex = [decimal]0
    $terminalNetBorrowing = [decimal]0
    $terminalReinvestmentRate = [decimal]0
    $terminalRONIC = [decimal]0
    $balanceSheetRONIC = [decimal]0

    if ($Id -ne 'O7' -and $last.NetIncome -gt 0) {
        $terminalRevenue = $last.Revenue * ([decimal]1+$g)
        $terminalNI = $last.NetIncome * ([decimal]1+$g)
        $terminalDA = $last.DA * ([decimal]1+$g)
        $terminalWCInvestment = $last.NWC * $g
        $terminalNetInvestment = $terminalNI * $g / ($r * ([decimal]1-$fundingShare))
        $terminalCapex = $terminalDA + $terminalNetInvestment - $terminalWCInvestment
        $terminalNetBorrowing = $fundingShare * $terminalNetInvestment
        $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment + $terminalNetBorrowing
        $terminalValue = $terminalOwnerCash / ($r-$g)
        $terminalReinvestmentRate = ([decimal]1-$fundingShare)*$terminalNetInvestment/$terminalNI
        $terminalRONIC = $g/$terminalReinvestmentRate
        $balanceSheetRONIC = ($terminalNI*$g)/(([decimal]1-$fundingShare)*$terminalNetInvestment)
    }

    $pvTerminal = $terminalValue / (Get-DiscountFactor $r 10)
    $assetAddition = if ($Id -eq 'O7') { [decimal]0 } else { $excessAssets }
    $unflooredEquityValue = $pvExplicit + $pvTerminal + $assetAddition
    $equityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { [decimal]0 }
    $perShare = $equityValue/$shares

    # Mechanical comparison requested by policy: hold the modeled income, investment and
    # interest schedules fixed, but set the owner-cash net-borrowing line to zero.
    $pvExplicitNoNetBorrowing = [decimal]0
    foreach ($row in $rows) {
        if ($Id -eq 'O7' -and $row.Period -gt 2) { continue }
        $pvExplicitNoNetBorrowing += ($row.OwnerCash-$row.NetBorrowing)/(Get-DiscountFactor $r $row.Period)
    }
    $terminalOwnerCashNoNetBorrowing = $terminalOwnerCash-$terminalNetBorrowing
    $terminalValueNoNetBorrowing = if ($terminalOwnerCashNoNetBorrowing -gt 0) { $terminalOwnerCashNoNetBorrowing/($r-$g) } else { [decimal]0 }
    $unflooredNoNetBorrowing = $pvExplicitNoNetBorrowing + $terminalValueNoNetBorrowing/(Get-DiscountFactor $r 10) + $assetAddition
    $noNetBorrowingPerShare = if ($unflooredNoNetBorrowing -gt 0) { $unflooredNoNetBorrowing/$shares } else { [decimal]0 }
    if ($Id -eq 'O7') { $unflooredNoNetBorrowing=[decimal]0; $noNetBorrowingPerShare=[decimal]0 }

    # +/-100 bp sensitivities hold the forecast cash flows and terminal owner cash fixed.
    $rateSensitivity = @{}
    foreach ($rate in @(($r-[decimal]0.01),$r,($r+[decimal]0.01))) {
        $pv = [decimal]0
        foreach ($row in $rows) {
            if ($Id -eq 'O7' -and $row.Period -gt 2) { continue }
            $pv += $row.OwnerCash/(Get-DiscountFactor $rate $row.Period)
        }
        $tv = if ($terminalOwnerCash -gt 0 -and $rate -gt $g) { $terminalOwnerCash/($rate-$g)/(Get-DiscountFactor $rate 10) } else { [decimal]0 }
        $v = $pv+$tv+$assetAddition
        if ($v -lt 0) { $v=[decimal]0 }
        $rateSensitivity[[string]$rate] = $v/$shares
    }

    # Pre-fade sensitivity: hold period-8 NI, D&A, capex and NWC ratios in the terminal.
    $preFade = $rows[7]
    $preFadeTerminalOCF = [decimal]0
    $preFadeValuePerShare = $perShare
    if ($Id -ne 'O7' -and $preFade.Revenue -gt 0) {
        $rev11 = $last.Revenue*([decimal]1+$g)
        $ni11 = $rev11*($preFade.NetIncome/$preFade.Revenue)
        $da11 = $rev11*($preFade.DA/$preFade.Revenue)
        $capex11 = $rev11*($preFade.Capex/$preFade.Revenue)
        $wc11 = ($preFade.NWC/$preFade.Revenue)*($last.Revenue*$g)
        $netInv11 = $capex11-$da11+$wc11
        $nb11 = $fundingShare*$netInv11
        $preFadeTerminalOCF = $ni11+$da11-$capex11-$wc11+$nb11
        $preTv = if ($preFadeTerminalOCF -gt 0) { $preFadeTerminalOCF/($r-$g) } else { [decimal]0 }
        $preVal = $pvExplicit + $preTv/(Get-DiscountFactor $r 10) + $assetAddition
        if ($preVal -lt 0) { $preVal=[decimal]0 }
        $preFadeValuePerShare=$preVal/$shares
    }

    return [pscustomobject]@{
        ID=$Id; Name=$outcomeNames[$Id]; Probability=$probabilities[$Id]; Rows=$rows
        PVExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue; TerminalNI=$terminalNI; TerminalDA=$terminalDA
        TerminalCapex=$terminalCapex; TerminalWCInvestment=$terminalWCInvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        TerminalReinvestmentRate=$terminalReinvestmentRate; TerminalRONIC=$terminalRONIC
        BalanceSheetRONIC=$balanceSheetRONIC; PreFadeTerminalOwnerCash=$preFadeTerminalOCF
        PreFadeValuePerShare=$preFadeValuePerShare; UnflooredEquityValue=$unflooredEquityValue
        EquityValue=$equityValue; PerShare=$perShare; NoNetBorrowingPerShare=$noNetBorrowingPerShare
        UnflooredNoNetBorrowing=$unflooredNoNetBorrowing; RateSensitivity=$rateSensitivity
    }
}

$models = [ordered]@{}
$zeroBorrowModels = [ordered]@{}
foreach ($id in $probabilities.Keys) {
    $models[$id] = Invoke-OutcomeModel $id $false
    $zeroBorrowModels[$id] = Invoke-OutcomeModel $id $true
}

$weightedValue = [decimal]0
foreach ($id in $probabilities.Keys) { $weightedValue += $models[$id].PerShare*$probabilities[$id] }

if ([math]::Abs([double](($probabilities.Values | Measure-Object -Sum).Sum-[decimal]1)) -gt 1e-9) { throw 'Probabilities do not sum to one.' }

'CONSTANTS'
[pscustomobject]@{
    Treasury10Y=$treasury10Y; ImpliedERP=$impliedERP; R=$r; G=$g; Shares=$shares; ExcessAssets=$excessAssets
    LatestDebt=$latestDebt; OpeningInvestedCapital=$openingInvestedCapital; L=$L; OpeningDebtAtValuation=$openingDebtAtValuation
    HistoricalExarOperatingCapital=$historicalExarOperatingCapital; HistoricalReturnOnOperatingCapital=$historicalReturnOnOperatingCapital
} | Format-List

'VALUATION SUMMARY'
@(foreach ($id in $probabilities.Keys) {
    $m=$models[$id]; $z=$zeroBorrowModels[$id]
    [pscustomobject]@{
        ID=$id; Name=$m.Name; Probability=$m.Probability; PVExplicit=$m.PVExplicit; PVTerminal=$m.PVTerminal
        UnflooredEquity=$m.UnflooredEquityValue; PerShare=$m.PerShare; ZeroBorrowPerShare=$m.NoNetBorrowingPerShare
        Minus100bp=$m.RateSensitivity[[string]($r-[decimal]0.01)]
        Plus100bp=$m.RateSensitivity[[string]($r+[decimal]0.01)]
        PreFadePerShare=$m.PreFadeValuePerShare
    }
}) | Format-Table -AutoSize
"Weighted value per share: $weightedValue"

'PERIOD 1 BRIDGES'
@(foreach ($id in $probabilities.Keys) {
    $x=$models[$id].Rows[0]
    [pscustomobject]@{ID=$id;Revenue=$x.Revenue;EBITDAMargin=$x.EBITDAMargin;Tax=$x.Tax;NetIncome=$x.NetIncome;DA=$x.DA;Capex=$x.Capex;WC=$x.WCInvestment;Other=$x.OtherReinvestment;NetBorrowing=$x.NetBorrowing;OwnerCash=$x.OwnerCash}
}) | Format-Table -AutoSize

'TERMINAL SUMMARY'
@(foreach ($id in $probabilities.Keys) {
    $m=$models[$id]; $x=$m.Rows[-1]
    [pscustomobject]@{ID=$id;Revenue10=$x.Revenue;Margin10=$x.OwnerCashMargin;DA10=$x.DA;Capex10=$x.Capex;WC10=$x.WCInvestment;NetInvestment10=$x.NetInvestment;TerminalOwnerCash=$m.TerminalOwnerCash;ReinvestmentRate=$m.TerminalReinvestmentRate;RONIC=$m.TerminalRONIC;BalanceSheetRONIC=$m.BalanceSheetRONIC}
}) | Format-Table -AutoSize

'FULL SCHEDULES CSV'
foreach ($id in $probabilities.Keys) {
    "SCHEDULE $id"
    $models[$id].Rows | Select-Object ID,Period,EndDate,Price,Stage1Kt,Stage2Kt,PPGKt,Revenue,EBITDAMargin,InterestExpense,Tax,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,OwnerCashMargin,EndingDebt,InvestedCapital,OperatingEquity,NWC | ConvertTo-Csv -NoTypeInformation
}
