param([switch]$Export, [switch]$Trace)
$ErrorActionPreference = 'Stop'

# Import only the saved driver declarations. This script does not invoke the prior model or use its outputs as inputs.
$tokens = $null
$errors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile((Join-Path $PSScriptRoot '02-model-dcf.ps1'), [ref]$tokens, [ref]$errors)
if ($errors.Count -gt 0) { throw 'The saved driver file did not parse.' }
foreach ($statement in $ast.EndBlock.Statements) {
    if ($statement -is [System.Management.Automation.Language.FunctionDefinitionAst]) { break }
    if ($statement -is [System.Management.Automation.Language.AssignmentStatementAst] -and $statement.Left.Extent.Text -in '$quarter','$forecast','$cases','$assumptions') {
        . ([scriptblock]::Create($statement.Extent.Text))
    }
}

# Reported September 30, 2026 balances and the most recent share count, from Bunge's Form 10-Q.
$filed = @{
    Cash = [decimal]524; Receivables = 4137; Inventory = 16624; OtherCurrentAssets = 7171
    Payables = 5576; OtherCurrentLiabilities = 5311; DeclaredDividends = 277; OperatingLeaseCurrent = 480
    PPE = 11942; Intangibles = 278; Goodwill = 3366; LeaseAsset = 1616; InvestmentInAffiliates = 1340
    DeferredTaxAsset = 825; OtherAssets = 1080; DeferredTaxLiability = 920; OperatingLeaseLong = 1048; OtherLiabilities = 1429
    CurrentDebt = 6471; CurrentPortion = 1331; LongDebt = 8944; InventoryFinancing = 252
    Common = 16296; Minority = 1506; Redeemable = 78; HeldForSaleAssets = 753; HeldForSaleLiabilities = 266
    ExcessSecurities = 28; ShortInvestments = 366; Outstanding = 192143784; IncrementalShares = 1759199
    InterestHedgeAssets = 15; InterestHedgeLiabilities = 457; NoncurrentInterestHedges = 453; ContingentAcquisition = 20
}
$history = @{ Fiscal25Sales=70329; Ytd26Sales=69706; Ytd25Sales=46567; Q3Sales=23804; Q3AdjustedEPS=[decimal]2.56; YtdAdjustedEPS=[decimal]6.38 }
$treasury = [decimal]0.0484
$premium = [decimal]0.0462
$discountRate = $treasury + $premium
$shares = [decimal]($filed.Outstanding + $filed.IncrementalShares)/1000000
$dividendPaid = [decimal]::Round([decimal]0.72*$filed.Outstanding/1000000,2)
$s = @{}
foreach ($setting in $assumptions.Keys) { $s[$setting] = $assumptions[$setting].Final }
$sugarAlreadySold = [decimal]365
$stated = @{ A=[decimal]125.91; B=[decimal]53.22; C=[decimal]185.43; D=[decimal]83.56; E=[decimal]0 }
$changes = [ordered]@{ F1='Classify rate derivatives as financing'; F2='Classify ViOil contingent payment as financing'; F3='Place November sugar mill proceeds at the cutoff'; F4='Prorate subsidy expiration at December 31, 2032' }

function Compound([decimal]$factor, [int]$years) {
    [decimal]$result = 1
    for ($i = 0; $i -lt $years; $i++) { $result *= $factor }
    $result
}

function Assert-Equal([decimal]$Actual, [decimal]$Expected, [string]$Label, [decimal]$Tolerance = [decimal]0.000000001) {
    if ([math]::Abs($Actual-$Expected) -gt $Tolerance) { throw "$Label did not reconcile ($Actual vs $Expected)." }
}

Assert-Equal ([decimal]121/(Compound 1.10 2)) 100 'Known discount check' 0
Assert-Equal $discountRate 0.0946 'Discount rate' 0

function Get-OperatingRows($volumes, $priceFactors, $unitContribution, [decimal]$costIndex, [decimal]$span, [decimal]$depreciation, [decimal]$sbcExpense, [decimal]$savings, [decimal]$centerExpense) {
    # Contribution per product builds the income statement independently of the prior engine.
    [decimal]$soyOutput = $forecast.Yields[0]*$forecast.Soy[0] + $forecast.Yields[1]*$forecast.Soy[1]
    [decimal]$softOutput = $forecast.Yields[2]*$forecast.Soft[0] + $forecast.Yields[3]*$forecast.Soft[1]
    [decimal[]]$sales = @(
        ($priceFactors[0]*($soyOutput*$volumes[0]+$forecast.Soy[2]*$volumes[1]+$forecast.Soy[3]*$volumes[2]+$forecast.Soy[4]*$volumes[3]))
        ($priceFactors[1]*($softOutput*$volumes[4]+$forecast.Soft[2]*$volumes[5]+$forecast.Soft[3]*$volumes[6]+$forecast.Soft[4]*$volumes[7]))
        ($priceFactors[2]*$forecast.Tropical*$volumes[8])
        ($priceFactors[3]*($forecast.Grain*$volumes[9]+$forecast.Mill*$volumes[10])+$forecast.Fee*$volumes[9]*$costIndex)
    )
    [decimal[]]$contribution = @(
        ($unitContribution[0]*$volumes[0]+$costIndex*($forecast.OtherSoy[0]*$volumes[1]+$forecast.OtherSoy[1]*$volumes[2]+$forecast.OtherSoy[2]*$volumes[3]))
        ($unitContribution[1]*$volumes[4]+$costIndex*($forecast.OtherSoft[0]*$volumes[5]+$forecast.OtherSoft[1]*$volumes[6]+$forecast.OtherSoft[2]*$volumes[7]))
        ($unitContribution[2]*$volumes[8])
        ($unitContribution[3]*$volumes[9]+$costIndex*($forecast.MillSpread*$volumes[10]+$forecast.Fee*$forecast.FeeMargin*$volumes[9]))
    )
    [decimal[]]$plantUnits = @($volumes[0],$volumes[4],$volumes[8],($volumes[9]+$volumes[10]))
    [decimal[]]$activity = @(($volumes[0]+$volumes[1]),($volumes[4]+$volumes[5]),$volumes[8],$plantUnits[3])
    [decimal[]]$baseActivity = @(72,19.3,2.62,99.8)
    for ($i = 0; $i -lt 4; $i++) {
        $unitsVsBase = $activity[$i]/$baseActivity[$i]
        $savingsShare = $savings*$forecast.RetainedSynergyWeights[$i]
        $plant = $costIndex*$forecast.Fixed[$i]*([decimal]0.80*$span+[decimal]0.20*$unitsVsBase)-[decimal]0.55*$savingsShare
        $freight = $costIndex*$forecast.Freight[$i]*([decimal]0.20*$span+[decimal]0.80*$unitsVsBase)
        $overhead = $costIndex*$forecast.Sga[$i]*([decimal]0.85*$span+[decimal]0.15*$unitsVsBase)+[decimal]0.12*$sbcExpense-[decimal]0.45*$savingsShare
        $conversion = $costIndex*$forecast.Variable[$i]*$plantUnits[$i]
        $da = $depreciation*$forecast.DaWeights[$i]
        [pscustomobject]@{ Segment=@('Soy','Soft','Tropical','Grain')[$i]; Sales=$sales[$i]; Inputs=$sales[$i]-$contribution[$i]; Plant=$plant; Freight=$freight; SGandA=$overhead; Conversion=$conversion; DA=$da; EBIT=$contribution[$i]-$plant-$freight-$overhead-$conversion-$da }
    }
    $centerDa = [decimal]0.05*$depreciation
    $centerCost = $centerExpense+[decimal]0.52*$sbcExpense-[decimal]0.05*$savings
    [pscustomobject]@{ Segment='Corporate'; Sales=[decimal]0; Inputs=[decimal]0; Plant=[decimal]0; Freight=[decimal]0; SGandA=$centerCost; Conversion=[decimal]0; DA=$centerDa; EBIT=-$centerCost-$centerDa }
}

function Add-Decimal($items, [string]$field) {
    [decimal]$sum = 0
    foreach ($item in $items) { $sum += [decimal]$item.$field }
    $sum
}

function Opening-Balance([int]$stage, [decimal]$quarterNI) {
    $rateHedgesLong = [decimal]0
    $rateHedgesCurrent = [decimal]0
    $purchaseLiability = [decimal]0
    if ($stage -ge 1) {
        $rateHedgesLong = $filed.NoncurrentInterestHedges
        $rateHedgesCurrent = $filed.InterestHedgeLiabilities-$rateHedgesLong-$filed.InterestHedgeAssets
    }
    if ($stage -ge 2) { $purchaseLiability = $filed.ContingentAcquisition }
    $adjustment = $rateHedgesLong+$rateHedgesCurrent+$purchaseLiability
    $debt = $filed.CurrentDebt+$filed.CurrentPortion+$filed.LongDebt-$filed.InventoryFinancing+$adjustment
    $wc = $filed.Cash+$filed.Receivables+$filed.Inventory+$filed.OtherCurrentAssets-$filed.Payables-$filed.OtherCurrentLiabilities+$filed.DeclaredDividends-$filed.InventoryFinancing+$rateHedgesCurrent+$purchaseLiability
    $ppe = [decimal]($filed.PPE+$filed.Intangibles)
    $other = [decimal]($filed.Goodwill+$filed.LeaseAsset+$filed.InvestmentInAffiliates+$filed.DeferredTaxAsset+$filed.OtherAssets-$filed.ExcessSecurities-$filed.DeferredTaxLiability-$filed.OperatingLeaseLong-$filed.OperatingLeaseCurrent-$filed.OtherLiabilities)+$rateHedgesLong
    $common = [decimal]($filed.Common+$filed.DeclaredDividends-$filed.ExcessSecurities-$filed.HeldForSaleAssets+$filed.HeldForSaleLiabilities)
    $minority = [decimal]($filed.Minority+$filed.Redeemable)
    $capital = $wc+$ppe+$other
    Assert-Equal $capital ($debt+$common+$minority) 'Reported balance sheet'
    $past = 1-[decimal]$quarter.Remaining/$quarter.Days
    $additionalCommon = $quarterNI*$past-$dividendPaid
    $netInvestment = ($quarter.Capex-$quarter.DA+$quarter.Other-$s.WcRelease)*$past
    [pscustomobject]@{
        WC=$wc-$s.WcRelease*$past; PPE=$ppe+($quarter.Capex-$quarter.DA)*$past; Other=$other+$quarter.Other*$past
        Debt=$debt+$netInvestment-$additionalCommon; Common=$common+$additionalCommon; Minority=$minority
        CapitalReported=$capital; DebtReported=$debt; L=$debt/$capital
        WCReported=$wc; PPEReported=$ppe; OtherReported=$other
    }
}

$quarterOps = @(Get-OperatingRows $quarter.Volume $quarter.Multipliers @($quarter.Crush+$quarter.Mineral) 1 0.25 $quarter.DA $quarter.Wages 0 $quarter.Corporate)
$quarterSales = Add-Decimal $quarterOps 'Sales'
$quarterEBIT = Add-Decimal $quarterOps 'EBIT'
$quarterPretax = $quarterEBIT-$quarter.ReportedTaxBasisDebt*$quarter.InterestRate/4
$quarterNI = $quarterPretax-[math]::Max([decimal]0,$quarterPretax*$quarter.CashTax-$quarter.TaxRelief)+$quarter.AffiliateIncome-$quarter.MinorityIncome

function Estimate-Outcome([string]$id, [int]$stage, [decimal]$r, [switch]$NoBorrow, [switch]$Frozen) {
    $case = $cases[$id]
    if ($id -eq 'E') {
        $recovery = [decimal]1280+$filed.Receivables*[decimal]0.82+$filed.Inventory*$s.Recovery+($filed.OtherCurrentAssets-$filed.ShortInvestments)*[decimal]0.36+($filed.PPE+$filed.Intangibles)*[decimal]0.49+$filed.HeldForSaleAssets*[decimal]0.72+$filed.InvestmentInAffiliates*[decimal]0.51
        $claims = [decimal]($filed.CurrentDebt+$filed.CurrentPortion+$filed.LongDebt+$filed.Payables+$filed.OtherCurrentLiabilities-$filed.DeclaredDividends+$filed.HeldForSaleLiabilities+650)+($filed.OperatingLeaseCurrent+$filed.OperatingLeaseLong)*[decimal]0.5+$filed.OtherLiabilities*[decimal]0.78
        $raw = ($recovery-$claims)/((Compound (1+$r) $case.Resolution)*$shares)
        return [pscustomobject]@{ ID=$id; Name=$case.Name; Probability=$case.Probability; Value=[math]::Max([decimal]0,$raw); Unfloored=$raw; Recovery=$recovery; Claims=$claims }
    }
    $opening = Opening-Balance $stage $quarterNI
    [decimal]$wc = $opening.WC
    [decimal]$ppe = $opening.PPE
    [decimal]$otherAssets = $opening.Other
    [decimal]$debt = $opening.Debt
    [decimal]$common = $opening.Common
    [decimal]$L = $opening.L
    if ($NoBorrow) { $L = 0 }
    $annual = [Collections.Generic.List[object]]::new()
    $segments = [Collections.Generic.List[object]]::new()
    $creditRate = $s.BorrowRate+$case.CreditExtra
    $lastSales = $quarterSales*4
    $g = $s.TerminalGrowth
    [decimal]$pv = 0
    for ($year = 1; $year -le 10; $year++) {
        $i = $year-1
        $progress = [decimal]$i/9
        $costIndex = Compound (1+$forecast.Inflation) $i
        $timing = if ($year -eq 1) { 1-[decimal]$quarter.Remaining/$quarter.CalendarDays } else { [decimal]1 }
        $stub = if ($year -eq 1) { [decimal]$quarter.Remaining/$quarter.Days } else { [decimal]0 }
        $cyclePrice = $forecast.CyclePrice[$i]
        if ($year -eq 3) { $cyclePrice = $s.CycleDepth }
        $currentPrice = Compound (1+$case.PriceGrowth) $i
        [decimal[]]$price = @(($currentPrice*$cyclePrice),($currentPrice*$cyclePrice),($currentPrice*([decimal]0.15+[decimal]0.85*$cyclePrice)),($currentPrice*$cyclePrice))
        $cropFactor = 1+($s.CropVolumes-1)*$progress
        $contractFactor = if ($id -eq 'C') { ($s.FuelContract-1)*$progress } else { [decimal]0 }
        $soyTonnes = $case.Soy[$i]+$contractFactor*($case.Soy[$i]-$cases.A.Soy[$i])
        $softTonnes = $case.Soft[$i]+$contractFactor*($case.Soft[$i]-$cases.A.Soft[$i])
        $unitTiming = $forecast.CycleUnits[$i]*$timing
        $volume = [decimal[]]$forecast.BaseVolumes.Clone()
        foreach ($index in 0..3) { $volume[$index] *= $soyTonnes/$forecast.BaseVolumes[0]*$cropFactor*$unitTiming }
        foreach ($index in 4..7) { $volume[$index] *= $softTonnes/$forecast.BaseVolumes[4]*$cropFactor*$unitTiming }
        foreach ($j in 0..2) {
            $index = @(9,8,10)[$j]
            $volume[$index] *= (Compound (1+$case.OtherGrowth[$j]) $i)*$unitTiming
        }
        $compression = $forecast.CycleSpread[$i]
        $unitSpread = @(
            (($case.SoySpread[$i]+$s.CrushUnit+$contractFactor*($case.SoySpread[$i]-$cases.A.SoySpread[$i]))*$costIndex*$compression)
            (($case.SoftSpread[$i]+$s.CrushUnit+$contractFactor*($case.SoftSpread[$i]-$cases.A.SoftSpread[$i]))*$costIndex*$compression)
            (($case.TropSpread[$i]+$s.TropicalUnit)*$costIndex*([decimal]0.63+[decimal]0.37*$compression))
            (($case.GrainSpread[$i]+$s.GrainUnit)*$costIndex*([decimal]0.40+[decimal]0.60*$compression))
        )
        $da = $ppe*$s.DepRate*$timing
        $sbc = $forecast.SBC*$costIndex*$timing
        $savings = $case.NetSynergyFactor*$s.Synergy*$forecast.SynergyRamp[$i]*$timing
        $center = [decimal]520*$costIndex*$timing
        if ($id -eq 'B' -and $year -in 2,3,4) { $center += [decimal]65*$costIndex }
        if ($id -eq 'D' -and $year -in 3,4,5) { $center += [decimal]48*$costIndex }
        $parts = @(Get-OperatingRows $volume $price $unitSpread $costIndex $timing $da $sbc $savings $center)
        $rawRunRate = (Add-Decimal $parts 'Inputs')/$timing
        $capitalSpend = ($ppe*$s.Sustaining+$case.GrowthCapex[$i])*$timing+$quarter.Capex*$stub
        $otherInvestment = $case.Other*$costIndex*$s.OtherCapital*$timing+$quarter.Other*$stub
        $da += $quarter.DA*$stub
        $sbc += $quarter.Wages*$stub
        $incentiveFraction = if ($year -eq 7 -and $stage -ge 4) { 1-[decimal]16/365 } else { [decimal]1 }
        $expiredSales = $forecast.ExitTaxCreditsSales[$i]*$costIndex*$incentiveFraction
        $expiredGrant = if ($year -ge 7) { $forecast.ExitCleanEnergyGrant*$costIndex*$incentiveFraction } else { [decimal]0 }
        [decimal[]]$salesCreditWeights = @(0.72,0.15,0,0.13,0)
        [decimal[]]$grantWeights = @(0.70,0.30,0,0,0)
        for ($j = 0; $j -lt $parts.Count; $j++) {
            $part = $parts[$j]
            foreach ($field in 'Sales','Inputs','Plant','Freight','SGandA','Conversion','DA','EBIT') { $part.$field += $quarterOps[$j].$field*$stub }
            $part.Sales -= $expiredSales*$salesCreditWeights[$j]
            $part.Conversion += $expiredGrant*$grantWeights[$j]
            $part.EBIT = $part.Sales-$part.Inputs-$part.Plant-$part.Freight-$part.SGandA-$part.Conversion-$part.DA
            $part | Add-Member -NotePropertyMembers @{ ID=$id; Year=$year }
        }
        $sales = Add-Decimal $parts 'Sales'
        $opIncome = Add-Decimal $parts 'EBIT'
        Assert-Equal (Add-Decimal $parts 'DA') $da "$id P$year segment D&A"
        $stock = $rawRunRate*$s.StockRatio*$forecast.CycleCarry[$i]
        $newWC = $stock+$forecast.OperatingCashAndFinanceBuffers+$forecast.CropWcOtherSales*$sales
        if ($Frozen -and $year -gt 6) {
            $base = $annual[5]
            $opIncome = $base.EBIT*$sales/$base.Revenue
            $da = $base.Depreciation*$sales/$base.Revenue
            $capitalSpend = $base.Capex*$sales/$base.Revenue
            $newWC = $base.WC*$sales/$base.Revenue
        } elseif ($year -ge 9) {
            $steadyInvestment = $g/$discountRate*$opIncome*(1-$s.TaxRate)
            $steadyCapex = $steadyInvestment+$da-$newWC*$g/(1+$g)-$otherInvestment
            $capitalSpend += ($steadyCapex-$capitalSpend)*([decimal]($year-8)/2)
        }
        $wcSpend = $newWC-$wc
        $interest = $debt*$creditRate
        $pretax = $opIncome-$interest
        $cashTax = [math]::Max([decimal]0,$pretax*$s.TaxRate-$forecast.TaxRelief[$i]*$timing-$quarter.TaxRelief*$stub)
        $distributions = [decimal]45*$costIndex*$timing+$quarter.AffiliateIncome*$stub
        $minorityNI = $s.Minority*$costIndex*$timing*([decimal]0.72+[decimal]0.28*$compression)*(1+[decimal]0.20*$contractFactor)+$quarter.MinorityIncome*$stub
        $netIncome = $pretax-$cashTax+$distributions-$minorityNI
        $netInvest = $capitalSpend+$wcSpend+$otherInvestment-$da
        $borrow = $netInvest*$L
        $fcfe = $netIncome+$da-$capitalSpend-$wcSpend-$otherInvestment+$borrow
        $debt += $borrow
        $common += $netIncome-$fcfe
        $ppe += $capitalSpend-$da
        $otherAssets += $otherInvestment
        $wc = $newWC
        $capital = $ppe+$otherAssets+$wc
        $pvCash = $fcfe/(Compound (1+$r) $year)
        Assert-Equal $capital ($common+$debt+$opening.Minority) "$id P$year balance"
        $pv += $pvCash
        $annual.Add([pscustomobject]@{
            ID=$id; Year=$year; Revenue=$sales; RevenueGrowth=$sales/$lastSales-1; EBIT=$opIncome; Margin=$opIncome/$sales
            Interest=$interest; Tax=$cashTax; NetIncome=$netIncome; Affiliate=$distributions; MinorityIncome=$minorityNI; SBC=$sbc
            Depreciation=$da; Capex=$capitalSpend; WCChange=$wcSpend; OtherInvestment=$otherInvestment
            NetInvestment=$netInvest; Borrowing=$borrow; FCFE=$fcfe; PV=$pvCash; WC=$wc; Productive=$ppe
            OtherAssets=$otherAssets; Capital=$capital; Debt=$debt; Common=$common; Minority=$opening.Minority
        })
        if (!$Frozen) { foreach ($part in $parts) { $segments.Add($part) } }
        $lastSales = $sales
    }
    $last = $annual[9]
    $endEBIT = $last.EBIT*(1+$g)
    $endNopat = $endEBIT*(1-$s.TaxRate)
    $endInterest = $debt*$creditRate
    $endPretax = $endEBIT-$endInterest
    $endNI = $endPretax-[math]::Max([decimal]0,$endPretax*$s.TaxRate)+($last.Affiliate-$last.MinorityIncome)*(1+$g)
    $endInvestment = $endNopat*$g/$r
    $endBorrow = $endInvestment*$L
    $endFCFE = $endNI-$endInvestment+$endBorrow
    $endCapex = $endInvestment+$last.Depreciation*(1+$g)-$last.WC*$g-$last.OtherInvestment*(1+$g)
    Assert-Equal ($last.Capital+$endInvestment) ($debt+$endBorrow+$common+$endNI-$endFCFE+$opening.Minority) "$id terminal balance"
    if ($r -eq $discountRate -and !$Frozen) { Assert-Equal $endCapex ($last.Capex*(1+$g)) "$id terminal capex ratio" }
    $terminal = $endFCFE/($r-$g)
    $presentTerminal = $terminal/(Compound (1+$r) 10)
    $cashAtCutoff = if ($stage -ge 3) { $sugarAlreadySold } else { [decimal]0 }
    $excess = $filed.ExcessSecurities+$cashAtCutoff+($s.Disposal-$cashAtCutoff)/(1+$r)
    $raw = ($pv+$presentTerminal+$excess)/$shares
    [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Value=[math]::Max([decimal]0,$raw); Unfloored=$raw
        PVExplicit=$pv; PVTerminal=$presentTerminal; Excess=$excess; TerminalValue=$terminal; TerminalEBIT=$endEBIT
        TerminalNI=$endNI; TerminalNOPAT=$endNopat; TerminalInvestment=$endInvestment; TerminalBorrow=$endBorrow
        TerminalCapex=$endCapex; TerminalFCFE=$endFCFE; TerminalInterest=$endInterest
        Rows=$annual; Segments=$segments; Opening=$opening
    }
}

function Weighted($portfolio, [switch]$PrintValues) {
    [decimal]$total = 0
    [decimal]$probability = 0
    foreach ($value in $portfolio.Values) {
        $perShare = $value.Value
        if ($PrintValues) { $perShare = [decimal]::Round($perShare,2) }
        $total += $value.Probability*$perShare
        $probability += $value.Probability
    }
    Assert-Equal $probability 1 'Probabilities'
    $total
}

$recomputed = [ordered]@{}
foreach ($id in $cases.Keys) {
    $recomputed[$id] = Estimate-Outcome $id 0 $discountRate
    if (!$Trace) { Assert-Equal ([decimal]::Round($recomputed[$id].Value,2)) $stated[$id] "$id published value" 0 }
}
if ($Trace) {
    $operating = @($recomputed.Values | Where-Object ID -ne 'E')
    $operating.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-rebuilt-annual.csv')
    $operating.Segments | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-rebuilt-segments.csv')
}
$previous = $recomputed
$auditLog = [Collections.Generic.List[object]]::new()
$stage = 0
foreach ($finding in $changes.Keys) {
    $stage++
    $current = [ordered]@{}
    foreach ($id in $cases.Keys) { $current[$id] = Estimate-Outcome $id $stage $discountRate }
    $effect = (Weighted $current)-(Weighted $previous)
    '{0}: {1} | exact weighted effect {2:N7} | weighted value {3:N7}' -f $finding,$changes[$finding],$effect,(Weighted $current) | Write-Host
    foreach ($id in $cases.Keys) {
        if ($current[$id].Value -ne $previous[$id].Value) {
            $auditLog.Add([pscustomobject]@{ Finding=$finding; ID=$id; Before=$previous[$id].Value; After=$current[$id].Value; Probability=$current[$id].Probability; FindingEffect=$effect })
        }
    }
    $previous = $current
}
$final = $previous
$sensitivity = foreach ($id in $cases.Keys) {
    $base = $final[$id]
    if ($id -ne 'E') {
        $again = Estimate-Outcome $id $stage $discountRate
        Assert-Equal $again.Value $base.Value "$id final replay" 0
        foreach ($year in 5,10) {
            $gap = $base.Rows[$year-1].Revenue/$cases[$id].Research[[int]($year/5)-1]-1
            if ([math]::Abs($gap) -gt [decimal]0.25) { throw "$id P$year exceeds research size tolerance." }
        }
        if ([math]::Abs($base.Rows[9].RevenueGrowth-$s.TerminalGrowth) -gt [decimal]0.02) { throw "$id growth did not converge." }
    }
    if (($base.Probability -ge [decimal]0.10 -and $base.Probability % [decimal]0.05 -ne 0) -or $base.Probability % [decimal]0.01 -ne 0) { throw "$id invalid probability step." }
    [pscustomobject]@{
        ID=$id; Name=$base.Name; Probability=$base.Probability; Published=$stated[$id]; Rebuilt=$recomputed[$id].Value; Corrected=$base.Value
        Unfloored=$base.Unfloored; PVExplicit=$base.PVExplicit; PVTerminal=$base.PVTerminal; Excess=$base.Excess
        TerminalEBIT=$base.TerminalEBIT; TerminalNI=$base.TerminalNI; TerminalNOPAT=$base.TerminalNOPAT
        TerminalInvestment=$base.TerminalInvestment; TerminalBorrow=$base.TerminalBorrow; TerminalOwner=$base.TerminalFCFE; TerminalValue=$base.TerminalValue
        Minus=(Estimate-Outcome $id $stage ($discountRate-[decimal]0.01)).Value
        Plus=(Estimate-Outcome $id $stage ($discountRate+[decimal]0.01)).Value
        NoBorrow=(Estimate-Outcome $id $stage $discountRate -NoBorrow).Value
        Frozen=(Estimate-Outcome $id $stage $discountRate -Frozen).Value
    }
}
$ttmSales = $history.Fiscal25Sales+$history.Ytd26Sales-$history.Ytd25Sales
'r {0}; shares {1}; report debt {2}; report invested capital {3}; L {4}' -f $discountRate,$shares,$final.A.Opening.DebtReported,$final.A.Opening.CapitalReported,$final.A.Opening.L
'TTM sales {0}; Q4 sales {1:N2}; Q4 EBIT {2:N2}; Q4 NI {3:N2}; implied FY26 adj. EPS {4:N2}' -f $ttmSales,$quarterSales,$quarterEBIT,$quarterNI,($history.YtdAdjustedEPS+$quarterNI/$shares)
'E gross proceeds {0:N2}; claims {1:N2}; unfloored {2:N4}' -f $final.E.Recovery,$final.E.Claims,$final.E.Unfloored
'Original exact weighted {0:N8}; corrected exact weighted {1:N8}; corrected from printed cents {2:N8}' -f (Weighted $recomputed),(Weighted $final),(Weighted $final -PrintValues)
$sensitivity | Format-Table ID,Probability,Published,Rebuilt,Corrected,Minus,Plus,NoBorrow,Frozen -AutoSize
if ($Export) {
    $operating = @($final.Values | Where-Object ID -ne 'E')
    $sensitivity | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
    $operating.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-annual.csv')
    $operating.Segments | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-segments.csv')
    $auditLog | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-changes.csv')
}
