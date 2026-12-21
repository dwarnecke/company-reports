[CmdletBinding()]
param([switch]$WriteFiles)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Values are USD millions, million pounds, or thousand tonnes unless stated otherwise.
$Treasury = [decimal]0.0484
$ERP = [decimal]0.0462
$Rate = $Treasury + $ERP
$Inflation = [decimal]0.02
$TerminalGrowth = [decimal]0
$Fx = [decimal]1.5461 / [decimal]1.0704
$Shares = [decimal]734.504012
$ValuationDate = [datetime]'2026-12-16'
$SeptCash = [decimal]821.570 / $Fx
$OpeningMineSpend = [decimal]95
$OpeningExplorationSpend = [decimal]9
$OpeningCash = $SeptCash - $OpeningMineSpend - $OpeningExplorationSpend - 14 - 7.5 + 6.4 + 4
$OperatingCash = [decimal]40
$OpeningDebt = [decimal]250
$OpeningWC = ([decimal]5.926 + 9.856 - 67.308) / $Fx
$SeptFixed = ([decimal]979.026 + 161.796 + 31.041 - 5.250 - 8.469 - 0.684) / $Fx
$LatestIC = $SeptFixed + $OpeningWC + $OperatingCash
$OpeningFixed = $SeptFixed + $OpeningMineSpend + $OpeningExplorationSpend
$DebtShare = [decimal]320 / $LatestIC
$FY24IC = ([decimal]584.889 + 5.354 + 3.072 - 0.091 - 0.926 + 1.727 + 14.358 - 18.683) / $Fx + $OperatingCash
$FY25IC = ([decimal]812.270 + 7.565 + 10.477 - 8.840 - 0.697 + 2.232 + 21.220 - 40.347) / $Fx + $OperatingCash
$FY25ROIC = -[decimal]62.195 / (($FY24IC + $FY25IC)/2)
$InventoryGross = [decimal]2.702411 * [decimal]89.78
$IsoGross = [decimal]229.721 / $Fx
$Surety = [decimal]61.848 / $Fx
$SuretyCashFraction = [decimal]0.25
$TaxRate = [decimal]0.27
$GrossRoyRate = [decimal]0.0725
$RoyaltyThreshold = [decimal]13.44 / $Fx
$Recovery = [decimal]0.975
$PoundsPerKilotonneAtOnePct = [decimal]0.0220462262
$Outcomes = [ordered]@{
    A = @{Name='Greenfield Incentive'; Weight=[decimal]0.30; Last=16; Freeze=9}
    B = @{Name='Abundant Feed'; Weight=[decimal]0.15; Last=16; Freeze=9}
    C = @{Name='Segmented Scarcity'; Weight=[decimal]0.15; Last=16; Freeze=9}
    D = @{Name='Difficult Ground'; Weight=[decimal]0.15; Last=19; Freeze=10}
    E = @{Name='District Feed'; Weight=[decimal]0.10; Last=17; Freeze=9}
    F = @{Name='Creditor Recapitalization'; Weight=[decimal]0.06; Last=3; Freeze=0}
    G = @{Name='Operating Veto'; Weight=[decimal]0.04; Last=6; Freeze=0}
    H = @{Name='Financing Standstill'; Weight=[decimal]0.05; Last=20; Freeze=12}
}
$Base = [ordered]@{
    Incentive=85; Abundant=60; Scarcity=110; BuildCapex=1680; ReserveFactor=1.00; StartDelay=0
    SiteFactor=1.12; TaxLoss=450; Sustaining=525; Closure=55; DebtRate=0.085
    WCRate=0.10; CorpFactor=1.00; AssetRealization=1.00; DistrictPounds=54.5
    DistrictCapex=300; VetoSale=100; DistressedSale=60; CycleTrough=0.55
}
$Ranges = [ordered]@{
    Incentive=@(72,100); Abundant=@(50,72); Scarcity=@(95,130); BuildCapex=@(1360,2150)
    ReserveFactor=@(0.88,1.06); StartDelay=@(0,2); SiteFactor=@(0.90,1.40)
    TaxLoss=@(220,515); Sustaining=@(405,715); Closure=@(38,115); DebtRate=@(0.068,0.12)
    WCRate=@(0.06,0.17); CorpFactor=@(0.80,1.30); AssetRealization=@(0.78,1.10)
    DistrictPounds=@(25,80); DistrictCapex=@(180,550); VetoSale=@(0,250)
    DistressedSale=@(0,180); CycleTrough=@(0.45,0.70)
}
$Arrow = [decimal[]]@(3,22,29,29,29.7,29.6,16.5,16.4,18.1,15.4,15.75,9.147)
$ArrowTonnes = [decimal[]]@(80,345,455,455,455,455,455,455,455,455,417,263)
$Redesign = [decimal[]]@(6,14,18,20,20,20,20,20,19,18,17,16,12)
$RedesignTonnes = [decimal[]]@(130,310,420,455,455,455,455,455,455,455,455,415,300)
$DistrictAdd = [decimal[]]@(8.5,7,6,8,7,8,10)
$Cycle = [decimal[]]@(1,1,1,1.05,1,.82,.55,.65,.80,.90,.95,1,1.03,1.07,1.02,.98,.86,.80,.90,1)
$Build = [decimal[]]@(420,405,390,365,100)
$ExtraBuildD = [decimal[]]@(260,370,465,500,420,285)
$ExtraBuildH = [decimal[]]@(115,22,18,16,20,225,360,465,475,205)
$SustainProfile = [decimal[]]@(7,25,46,49,47,50,49,51,49,49,54,49)
$KnownDiscount = [decimal]1
for ($knownPeriod=1; $knownPeriod -le 2; $knownPeriod++) {
    $KnownDiscount *= ([decimal]1 / [decimal]1.10)
}
if ([math]::Abs(121 * $KnownDiscount - 100) -gt [decimal]0.00000001) { throw 'Discount check failed' }
if (($Outcomes.Values.Weight | Measure-Object -Sum).Sum -ne 1) { throw 'Weights must sum to one' }

function Bound([decimal]$Value, [decimal]$Minimum, [decimal]$Maximum) {
    [math]::Max($Minimum, [math]::Min($Maximum, $Value))
}
function Profile($Values, [int]$Index) {
    if ($Index -ge 0 -and $Index -lt $Values.Count) { return [decimal]$Values[$Index] }
    [decimal]0
}
function Calculate([string]$Id, $Inputs, [decimal]$DiscountRate, [string]$Mode = 'Base') {
    $scenario = $Outcomes[$Id]
    $factor = [decimal]$Inputs.AssetRealization
    $excess = $OpeningCash - $OperatingCash + $factor * ($InventoryGross * [decimal]0.92 + $IsoGross * [decimal]0.80)
    $discount = [decimal]1
    if ($Id -eq 'F') {
        $cash = $OpeningCash - 365
        $grossDistress = $cash + $InventoryGross * [decimal]0.65 * $factor + $IsoGross * [decimal]0.45 * $factor + $Inputs.DistressedSale
        $priority = $OpeningDebt + 42 + 45 + 53
        for ($p=1; $p -le 3; $p++) { $discount /= 1 + $DiscountRate }
        $raw = ($grossDistress - $priority) * $discount / $Shares
        return [pscustomobject]@{Id=$Id; Rows=@(); Excess=0; PV=$raw*$Shares; Terminal=0; Raw=$raw
            Value=[math]::Max([decimal]0,$raw); Weight=$scenario.Weight; Gross=$grossDistress; Priority=$priority}
    }

    $price = [decimal]$Inputs.Incentive
    $first = 4 + [int]$Inputs.StartDelay
    $closure = 16 + [int]$Inputs.StartDelay
    $buildPlan = $Build
    $plannedBuild = [decimal]$Inputs.BuildCapex
    $costFactor = [decimal]$Inputs.SiteFactor
    $volume = $Arrow
    $tonnes = $ArrowTonnes
    $regimeFinancing = [decimal]0
    $openingLossAdjustment = [decimal]1
    $sustainTotal = [decimal]$Inputs.Sustaining
    switch ($Id) {
        'B' { $price = [decimal]$Inputs.Abundant; $regimeFinancing = [decimal]0.0075 }
        'C' { $price = [decimal]$Inputs.Scarcity; $costFactor *= [decimal]1.05 }
        'D' {
            $first += 2; $closure += 3; $volume = $Redesign; $tonnes = $RedesignTonnes
            $plannedBuild *= [decimal]1.46; $buildPlan = $ExtraBuildD; $costFactor *= [decimal]1.65
            $openingLossAdjustment = [decimal]0.82; $sustainTotal *= [decimal]1.26; $regimeFinancing = [decimal]0.02
        }
        'E' { $closure += 1 }
        'G' { $first=99; $closure=6; $plannedBuild=0; $regimeFinancing = [decimal]0.025 }
        'H' {
            $first += 6; $closure += 4; $buildPlan = $ExtraBuildH; $plannedBuild *= [decimal]1.20
            $openingLossAdjustment = [decimal]0.62; $regimeFinancing = [decimal]0.03
        }
    }
    $buildTotal = [decimal]0
    foreach ($amount in $buildPlan) { $buildTotal += $amount }
    $oreTotal = [decimal]0
    foreach ($amount in $volume) { $oreTotal += $amount }
    $recoverable = $oreTotal * $Inputs.ReserveFactor
    if ($Id -eq 'E') { $recoverable += $Inputs.DistrictPounds }
    $last = [math]::Max(20, $closure)
    if ($Id -eq 'G') { $last=10; $recoverable=0 }
    $fixed = $OpeningFixed
    $opCash = $OperatingCash
    $wc = $OpeningWC
    $debt = $OpeningDebt
    $equity = $fixed + $opCash + $wc - $debt
    $historicLoss = $Inputs.TaxLoss * $openingLossAdjustment
    $loss = $historicLoss
    $availableTaxCredit = [decimal]0.296
    $cca = [decimal]525
    $royPool = [decimal]600
    $realizedInventory = [decimal]0
    $nominal = [decimal]1
    $previousRevenue = [decimal]0
    $pv = [decimal]0
    $freeze = $null
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($period=1; $period -le $last; $period++) {
        $nominal *= 1 + $Inflation
        $discount /= 1 + $DiscountRate
        $index = $period - $first
        $active = $period -le $closure
        $output = (Profile $volume $index) * $Inputs.ReserveFactor
        $milled = Profile $tonnes $index
        if ($Id -eq 'H' -and $index -ge 0 -and $period -lt $closure) {
            # Delayed construction uses a faster staged ramp and combines residual stopes before final closure.
            $volH = [decimal[]]@(12,24,29,29.7,29.6,23,22,21,19,16.297)
            $tonH = [decimal[]]@(190,355,455,455,455,455,455,455,455,418)
            $output = (Profile $volH $index) * $Inputs.ReserveFactor
            $milled = Profile $tonH $index
        }
        if ($Id -eq 'E') {
            $district = (Profile $DistrictAdd ($index-6)) * $Inputs.DistrictPounds / [decimal]54.5
            $headroom = [math]::Max([decimal]0, 30 - $output)
            $districtMilled = [math]::Min($district,$headroom)
            if ($period -eq ($closure-1)) {
                $districtMilled = [math]::Min($headroom, [math]::Max([decimal]0,$recoverable-$output))
            }
            $output += $districtMilled
            $milled += $districtMilled * 8
        }
        if ($Id -eq 'G' -or $period -ge $closure) { $output=0; $milled=0 }
        $grade = [decimal]0
        if ($milled -gt 0) {
            $grade = $output / ($milled * $Recovery * $PoundsPerKilotonneAtOnePct)
            $output = $milled * $grade * $Recovery * $PoundsPerKilotonneAtOnePct
        }
        $startInventory = $realizedInventory
        $sales = $output
        $cycleIndex = ($period - 1) % $Cycle.Count
        $priceFactor = [decimal]$Cycle[$cycleIndex]
        if ($period -eq 7) {
            $priceFactor = [decimal]$Inputs.CycleTrough
            $sales *= [decimal]0.90
        } elseif ($period -eq 8) {
            $sales += $startInventory / 2
        } elseif ($period -eq 9 -or $period -eq ($closure-1)) {
            $sales += $startInventory
        } elseif ($period -eq 17 -and $output -gt 0) {
            $sales *= [decimal]0.95
        } elseif ($period -eq 18) {
            $sales += $startInventory
        }
        $realizedInventory += $output - $sales
        $nominalPrice = $price * $priceFactor * $nominal
        $contractLb = [math]::Min($sales, (Profile ([decimal[]]@(2.34,2.34,2.34,2.34,2.34)) ($index-1)))
        $openLb = $sales - $contractLb
        # Signed awards are market-related. Floors, caps, dates and basis are confidential.
        $contractPrice = $nominalPrice
        $revenue = $contractLb * $contractPrice + $openLb * $nominalPrice
        $newBuild = [decimal]0
        if ($Id -ne 'G') {
            $buildIndex = $period - 1
            if ($Inputs.StartDelay -eq -1 -and $period -eq 1) {
                $buildIndex=1
                $newBuild = $buildPlan[0] * $plannedBuild / $buildTotal
            } else {
                $buildIndex -= [int]$Inputs.StartDelay
            }
            $newBuild += (Profile $buildPlan $buildIndex) * $plannedBuild / $buildTotal
            if ($period -gt $closure) { $newBuild=0 }
        }
        $sustain = [decimal]0
        if ($output -gt 0) {
            $sustain = (Profile $SustainProfile ([math]::Min(11,$index))) * $sustainTotal / 525
        }
        $districtCap = [decimal]0
        if ($Id -eq 'E' -and $period -ge (7+$Inputs.StartDelay) -and $period -le (11+$Inputs.StartDelay)) {
            $districtCap = $Inputs.DistrictCapex * (Profile ([decimal[]]@(.15,.25,.30,.20,.10)) ($period-7-$Inputs.StartDelay))
        }
        $capex = ($newBuild + $sustain + $districtCap) * $nominal
        $site = [decimal]0
        if ($output -gt 0) {
            $fixedSite = [decimal]64 * (Bound ($milled/300) 0.45 1)
            $startup = [math]::Max([decimal]0, 32 - 15*$index)
            $site = ($fixedSite + [decimal]0.155*$milled + [decimal]4.35*$output + $startup) * $nominal * $costFactor
        }
        $logistics = [decimal]1.30 * $sales * $nominal
        $corp = [decimal]0
        $sbc = [decimal]0
        $other = [decimal]0
        $saleProceeds = [decimal]0
        if ($active) {
            if ($Id -eq 'G') {
                $corp=8; $sbc=3; $other=2
                if ($period -le 2) { $corp=18; $sbc=7; $other=3 }
                if ($period -eq $closure) { $saleProceeds = $Inputs.VetoSale * $nominal }
            } elseif ($Id -eq 'H' -and $period -ge 2 -and $period -le 5-$Inputs.StartDelay) {
                $corp=20; $sbc=12; $other=8
            } elseif ($period -lt $first) {
                $corp=44; $sbc=31; $other=33
            } else {
                $corp=29; $sbc=19; $other=12
                if ($Id -eq 'E') { $other=19 }
            }
        }
        if ($period -eq $closure) {
            $corp=12; $sbc=3
            $other = $Inputs.Closure
            if ($Id -eq 'D') { $other *= [decimal]1.38 }
            if ($Id -eq 'G') { $other *= [decimal]0.60 }
        }
        $corp *= $nominal * $Inputs.CorpFactor
        $sbc *= $nominal * $Inputs.CorpFactor
        $other *= $nominal
        $royGross = [math]::Max([decimal]0, ($revenue - [decimal]0.8 * $sales * $nominal)) * $GrossRoyRate
        $royBeforePool = $revenue - $site - $logistics
        $royProfit = [decimal]0
        if ($Id -ne 'G' -and $active) {
            $royPool = [math]::Max([decimal]0, $royPool + $capex*[decimal]0.90)
            $royUsed = [math]::Min($royPool,[math]::Max([decimal]0,$royBeforePool))
            $royPool -= $royUsed
            $royBase = [math]::Max([decimal]0,$royBeforePool-$royUsed)
            $upperBand = [math]::Max([decimal]0,$royBase - $RoyaltyThreshold * $sales * $nominal)
            $royProfit = [decimal]0.10 * $royBase + [decimal]0.05 * $upperBand
        }
        $da = [decimal]0
        if ($output -gt 0 -and $recoverable -gt 0) {
            $da = [math]::Min($fixed + $capex + $other, ($fixed + $capex) * $output / $recoverable)
        }
        if ($period -eq $closure) { $da = $fixed + $capex + $other }
        $ebit = $revenue - $site - $logistics - $corp - $sbc - $royGross - $royProfit - $da
        $targetWC = $wc
        if ($active -and $period -lt $closure) {
            if ($Id -eq 'G') { $targetWC = -3 * $nominal }
            elseif ($output -eq 0) { $targetWC = -[math]::Min([decimal]45, $capex * [decimal]0.11) }
            else { $targetWC = $revenue * $Inputs.WCRate + $realizedInventory * [decimal]10 * $nominal }
        }
        if ($active -and $period -lt $closure -and $Id -ne 'G') {
            $guaranteeStep = Bound (($period-[int]$Inputs.StartDelay)/[decimal]4) 0 1
            # Model the restricted cash portion as operating capital.
            $targetWC += $Surety * $SuretyCashFraction * $guaranteeStep
        }
        if ($period -eq $closure) { $targetWC=0 }
        if ($revenue -gt 0 -and $period -eq ($scenario.Freeze + $Inputs.StartDelay)) {
            $freeze = @{Margin=$ebit/$revenue; Capex=$capex/$revenue; DA=$da/$revenue; WC=$targetWC/$revenue}
        }
        if ($Mode -eq 'Held' -and $null -ne $freeze -and $period -gt ($scenario.Freeze+$Inputs.StartDelay) -and $revenue -gt 0) {
            $capex = $freeze.Capex * $revenue
            $da = [math]::Min($fixed + $capex + $other,$freeze.DA * $revenue)
            $targetWC = $freeze.WC * $revenue
            $targetEBIT = $freeze.Margin * $revenue
            # Implied nonroyalty site costs reconcile the reported frozen EBIT margin.
            $site = $revenue - $logistics - $corp - $sbc - $royGross - $royProfit - $da - $targetEBIT
            $ebit = $targetEBIT
        }
        $targetOpCash = $opCash
        if ($period -eq $closure) { $targetOpCash=0 }
        $wcInvestment = ($targetWC - $wc) + ($targetOpCash - $opCash)
        $interest = [decimal]0
        $contractInterest = [math]::Min($debt,$OpeningDebt)
        if ($period -le 2) {
            $interest += [decimal]0.09 * $contractInterest
        } elseif ($period -eq 3) {
            $interest += ([decimal]0.09 * [decimal]0.45 + ($Inputs.DebtRate + $regimeFinancing) * [decimal]0.55) * $contractInterest
        } else {
            $interest += ($Inputs.DebtRate + $regimeFinancing) * $contractInterest
        }
        $interest += ($Inputs.DebtRate + $regimeFinancing) * ($debt - $contractInterest)
        $pretax = $ebit + $saleProceeds - $interest
        $tax = [decimal]0
        if ($active) {
            $ccaCreated = $capex*[decimal]0.85
            $ccaAllowance = ($cca + $ccaCreated*[decimal]0.50)*[decimal]0.25
            $taxBase = $pretax + $da + $sbc - $other
            $ccaClaim = [decimal]0
            if ($output -gt 0 -or $saleProceeds -gt 0) {
                $ccaClaim = [math]::Min($ccaAllowance,[math]::Max([decimal]0,$taxBase))
            }
            $cca += $ccaCreated-$ccaClaim
            $taxBase -= $ccaClaim
            if ($period -ge 5 -and $period -le 11) {
                $historicExpire = [decimal]15
                if ($Id -eq 'D' -or $Id -eq 'H') { $historicExpire=25 }
                $expiration = [math]::Min($historicLoss,$historicExpire)
                $historicLoss -= $expiration
                $loss -= $expiration
            }
            if ($taxBase -lt 0) { $loss -= $taxBase }
            else {
                $used = [math]::Min($loss,$taxBase)
                $loss -= $used
                $historicLoss = [math]::Max([decimal]0, $historicLoss-$used)
                $tax = ($taxBase-$used)*$TaxRate
                if ($period -le 6 -and $tax -gt 0) {
                    $creditUsed = [math]::Min($tax,$availableTaxCredit)
                    $tax -= $creditUsed
                    $availableTaxCredit -= $creditUsed
                }
            }
        }
        $ni = $pretax - $tax
        $netInv = $capex - $da + $wcInvestment + $other
        $borrowing = [decimal]0
        if ($period -eq $closure) { $borrowing=-$debt }
        elseif ($active -and $Mode -ne 'NoBorrow') {
            $periodL = $DebtShare
            if ($Id -eq 'B') { $periodL*= [decimal]0.85 }
            if ($Id -eq 'D' -and $period -le 4) { $periodL*= [decimal]0.65 }
            if ($Id -eq 'G' -or ($Id -eq 'H' -and $period -le 5)) { $periodL=0 }
            $borrowing = [math]::Max(-$debt,$periodL*$netInv)
        }
        $owner = $ni - $netInv + $borrowing
        $fixed += $capex + $other - $da
        $wc=$targetWC; $opCash=$targetOpCash; $debt += $borrowing
        $equity += $ni - $owner
        $opAssets = $fixed+$opCash+$wc
        if ([math]::Abs($opAssets-$debt-$equity) -gt [decimal]0.00000001) { throw "Balance sheet failed for $Id P$period" }
        $recoverable = [math]::Max([decimal]0,$recoverable-$output)
        $present = $owner*$discount
        $pv += $present
        $margin = if ($revenue -gt 0) { $ebit/$revenue } else { $null }
        $growth = if ($previousRevenue -gt 0) { $revenue/$previousRevenue-1 } else { $null }
        $previousRevenue = $revenue
        $rows.Add([pscustomobject]@{
            ID=$Id; Period=$period; Date=$ValuationDate.AddYears($period).ToString('yyyy-MM-dd')
            NominalFactor=$nominal; Tonnes=$milled; Grade=$grade; Prod=$output; Sales=$sales; ContractLb=$contractLb; OpenLb=$openLb; InventoryLb=$realizedInventory
            Price=$nominalPrice; Revenue=$revenue; RealRevenue=$revenue/$nominal; SalesGrowth=$growth
            Site=$site; Logistics=$logistics; Corporate=$corp; SBC=$sbc; GrossRoyalty=$royGross; ProfitRoyalty=$royProfit
            DA=$da; EBIT=$ebit; Margin=$margin; Interest=$interest; NonUraniumGain=$saleProceeds; Tax=$tax
            NI=$ni; Build=$newBuild*$nominal; DistrictCapex=$districtCap*$nominal; Sustain=$sustain*$nominal; Capex=$capex
            WCInvestment=$wcInvestment; Other=$other; NetInvestment=$netInv; Borrow=$borrowing; Owner=$owner; Discount=$discount; PV=$present
            Fixed=$fixed; WC=$wc; OpCash=$opCash; OpAssets=$opAssets; Debt=$debt; Common=$equity; Loss=$loss; CCA=$cca; RoyaltyPool=$royPool; RemainingLb=$recoverable
        })
    }
    $terminalNopat = [decimal]0
    $terminalNetIncome = [decimal]0
    $terminalReinvestment = ($TerminalGrowth / $DiscountRate) * $terminalNopat
    $terminalCF = $terminalNetIncome - $terminalReinvestment + $DebtShare*$terminalReinvestment
    $terminal = $terminalCF / ($DiscountRate - $TerminalGrowth)
    $raw = ($pv + $terminal * $discount + $excess) / $Shares
    [pscustomobject]@{Id=$Id; Rows=$rows; Excess=$excess; PV=$pv; Terminal=$terminal*$discount; Raw=$raw
        Value=[math]::Max([decimal]0,$raw); Weight=$scenario.Weight; Gross=0; Priority=0}
}
function Weighted($Inputs, [decimal]$DiscountRate) {
    $result = [decimal]0
    foreach ($id in $Outcomes.Keys) {
        $result += (Calculate $id $Inputs $DiscountRate).Value * $Outcomes[$id].Weight
    }
    $result
}

$values = foreach ($id in $Outcomes.Keys) {
    $item = Calculate $id $Base $Rate
    $lo = Calculate $id $Base ($Rate-[decimal]0.01)
    $hi = Calculate $id $Base ($Rate+[decimal]0.01)
    $no = Calculate $id $Base $Rate NoBorrow
    $held = Calculate $id $Base $Rate Held
    $p5 = $item.Rows | Where-Object Period -eq 5
    $p10 = $item.Rows | Where-Object Period -eq 10
    [pscustomobject]@{Id=$id; Name=$Outcomes[$id].Name; Weight=$item.Weight; PV=$item.PV; Excess=$item.Excess
        TV=$item.Terminal; Raw=$item.Raw; Value=$item.Value; Minus=$lo.Value; Plus=$hi.Value; NoBorrow=$no.Value; Held=$held.Value
        P5=($p5 | ForEach-Object RealRevenue); P10=($p10 | ForEach-Object RealRevenue); Gross=$item.Gross; Priority=$item.Priority}
}
$ranking = foreach ($assumption in $Ranges.Keys) {
    $test = [ordered]@{}
    foreach ($key in $Base.Keys) { $test[$key] = $Base[$key] }
    $test[$assumption] = $Ranges[$assumption][0]
    $lo = Weighted $test $Rate
    $test[$assumption] = $Ranges[$assumption][1]
    $hi = Weighted $test $Rate
    [pscustomobject]@{Assumption=$assumption; InputLow=$Ranges[$assumption][0]; InputHigh=$Ranges[$assumption][1]
        Low=$lo; High=$hi; Spread=[math]::Abs($hi-$lo)}
}
$ranking = $ranking | Sort-Object -Property Spread -Descending
$weightedValue = [decimal]0
foreach ($item in $values) { $weightedValue += $item.Weight*$item.Value }
$constants = [pscustomobject]@{AsOf=$ValuationDate.ToString('yyyy-MM-dd'); Rate=$Rate; Treasury=$Treasury; ERP=$ERP; Shares=$Shares; FX=$Fx
    SeptCash=$SeptCash; OpeningCash=$OpeningCash; OpeningWC=$OpeningWC; SeptFixed=$SeptFixed; OpeningFixed=$OpeningFixed
    IC=$LatestIC; DebtShare=$DebtShare; Physical=$InventoryGross; Iso=$IsoGross; FY24IC=$FY24IC; FY25IC=$FY25IC
    FY25ROIC=$FY25ROIC; Weighted=$weightedValue}
$constants | Format-List
$values | Format-Table Id,Weight,PV,Excess,Raw,Value,Minus,Plus,NoBorrow,Held,P5,P10 -AutoSize
$ranking | Format-Table -AutoSize
if ($WriteFiles) {
    $kind = 'final'
    $values | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-$kind-values.csv")
    $ranking | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-$kind-ranges.csv")
    $constants | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-$kind-constants.csv")
    $allRows = foreach ($id in $Outcomes.Keys) { (Calculate $id $Base $Rate).Rows }
    $allRows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-$kind-schedules.csv")
}
