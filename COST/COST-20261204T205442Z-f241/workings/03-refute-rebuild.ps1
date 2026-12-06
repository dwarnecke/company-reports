param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# Read the prior model's input declarations only. The replay does not load its
# forecast functions or read any prior outputs before computing the valuations.
$priorText = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$start = $priorText.IndexOf('$valuationDate =')
$end = $priorText.IndexOf('if ((0.1d + 0.2d)')
if ($start -lt 0 -or $end -le $start) { throw 'Model input declarations are missing' }
. ([scriptblock]::Create($priorText.Substring($start,$end-$start)))

# Independently transcribed from Costco FY26 Form 10-K Note 11, pp. 63-65.
$filedSegments = @{
    US = @{ Revenue=219.823d; Cost=191.440d; SGA=20.736d; DA=2.082d; Capex=5.122d; PPE=25.714d }
    Canada = @{ Revenue=40.561d; Cost=35.287d; SGA=3.167d; DA=0.219d; Capex=0.673d; PPE=3.395d }
    Intl = @{ Revenue=42.770d; Cost=37.552d; SGA=3.287d; DA=0.373d; Capex=0.640d; PPE=6.524d }
}
$reportedCredit = 0.0891741d
$treasuryCheck = 0.0508d
$erpCheck = 0.0462d
$originalBenchmark = 0.123d
$caseOrder = @('A','B','C','D')
$sizeCheck = @{ A=@(435d,586d); B=@(458d,674d); C=@(347d,389d) }

if ((0.1d+0.2d) -ne 0.3d -or (1.05d*1.05d) -ne 1.1025d) { throw 'Decimal smoke check failed' }
if ($treasuryCheck+$erpCheck -ne $discountRate) { throw 'Published rate does not reconcile' }
if ([math]::Abs($probability.A+$probability.B+$probability.C+$probability.D-1d) -gt 0.000000001d) {
    throw 'Probabilities do not sum to one'
}
if ($filedSegments.US.DA+$filedSegments.Canada.DA+$filedSegments.Intl.DA -ne $annual.DA -or
    $filedSegments.US.Capex+$filedSegments.Canada.Capex+$filedSegments.Intl.Capex -ne $annual.Capex -or
    $filedSegments.US.PPE+$filedSegments.Canada.PPE+$filedSegments.Intl.PPE -ne $annual.PPE) {
    throw 'Filed segment figures do not sum to consolidated figures'
}
foreach ($key in $afterEvidence.Keys) { $assumptions[$key] = $afterEvidence[$key] }

function Get-OperatingNet($b) {
    return ($b.CA-$b.CL+$b.PPE+$b.LongOperating)
}

function Initialize-Portfolio {
    $sell = $stub.New13Weeks+$stub.ExtraDays*$stub.NewWeekly/7d
    $sellPrior = $stub.Old13Weeks+$stub.ExtraDays*$stub.OldWeekly/7d
    $bridgeLiquid = $annual.Liquid+$stub.CurrentYearCFO-$stub.CashCapex-$stub.SpecialDistribution-
        $stub.RegularDPS*$stub.BasicShares-$stub.StockCash-$stub.Withholdings-$stub.LeasePrincipal+$stub.OtherNetCash
    $workingCash = $assumptions.OperatingCash*($annual.Sales+$stub.New12Weeks-$stub.Old12Weeks)
    $card = $annual.Card+$stub.CardSeasonal
    $longLeaseDebt = $annual.CurrentLease+$annual.LongOpLease
    $opAssets = $workingCash+$card+$annual.Receivables+$annual.Inventory+$stub.InventorySeasonal+$annual.OtherCA
    $payables = $annual.AP+$stub.APSeasonal+$annual.Payroll+$annual.Rewards+$annual.Deferred+
        $annual.OtherCL-$annual.CurrentLease-$annual.CurrentFinanceLease+$stub.OtherOperatingSeasonal
    $ppe = $annual.PPE+$annual.FinanceROU+$stub.CashCapex+$stub.FinanceCapex-$stub.StubDA
    $longNet = ($annual.OpROU-$longLeaseDebt)+($annual.OtherLTA-$annual.FinanceROU+$assumptions.TrappedCash)-
        ($annual.OtherLTL-$annual.LongFinanceLease)
    $filedDebt = $annual.Debt+$annual.CurrentFinanceLease+$annual.LongFinanceLease
    $filedCapital = $annual.Equity+$filedDebt-$annual.Liquid+$annual.Card+
        $annual.Sales*$assumptions.OperatingCash+$assumptions.TrappedCash
    return @{
        FY27Stub=$sell; FY26Stub=$sellPrior; Liquid=$bridgeLiquid
        Excess=$bridgeLiquid-$workingCash-$card-$assumptions.TrappedCash; L=$filedDebt/$filedCapital
        CA=$opAssets; CL=$payables; PPE=$ppe; LongOperating=$longNet
        Debt=$filedDebt+$stub.FinanceCapex-$stub.LeasePrincipal
    }
}

function Get-DemandRecords($opening, [bool]$filed) {
    [decimal]$duesWeight = 0d
    foreach ($s in $segments) { $duesWeight += $s.Members*$s.Fee }
    [decimal]$gasWeight = 0d
    [decimal]$stubWeight = 0d
    [decimal]$priorWeight = 0d
    $inputRows = foreach ($s in $segments) {
        $f = $filedSegments[$s.Name]
        if ($s.Revenue -ne $f.Revenue -or $s.COGS -ne $f.Cost -or $s.SGA -ne $f.SGA) {
            throw "Disagreement in reported income statement for $($s.Name)"
        }
        $dues = $annual.Fees*$s.Members*$s.Fee/$duesWeight
        $sales = $f.Revenue-$dues
        $q1Sales = $s.FY26Q1Revenue-$stub.PriorQ1Fees*$dues/$annual.Fees
        $gasWeight += $sales*$s.FuelWeight
        $stubWeight += $q1Sales*$s.Q1Weight
        $priorWeight += $q1Sales
        @{
            Input=$s; File=$f; AnnualFees=$dues; AnnualSales=$sales; Q1Sales=$q1Sales
            HistoricalDA=$(if ($filed) { $f.DA } else { $s.DA })
            HistoricalCapex=$(if ($filed) { $f.Capex } else { $s.Capex })
        }
    }
    foreach ($x in $inputRows) {
        $s = $x.Input
        $f = $x.File
        $gas = $annual.Sales*$annual.FuelShare*$x.AnnualSales*$s.FuelWeight/$gasWeight
        $nonGas = $x.AnnualSales-$gas
        $credit = 0d
        if ($s.Name -eq 'US') { $credit = $reportedCredit }
        $sbc = $annual.SBC*$f.Revenue/$annual.Revenue
        $cashAdmin = $f.SGA-$x.HistoricalDA-$sbc
        $openingPPE = $opening.PPE*$x.HistoricalDA/$annual.DA
        if ($filed) {
            $openingPPE = $f.PPE+($opening.PPE-$annual.PPE)*$x.HistoricalCapex/$annual.Capex
        }
        $normalizedFuelProfit = $gas*$s.FuelSpread/$s.FuelPrice
        @{
            Input=$s; OldSales=$nonGas; OldGas=$gas; Stores=$s.EndNov; LargestPPE=$openingPPE
            Units=($s.End25+$s.End26)/2d-0.10d*($s.End26-$s.End25); Adds=$s.EndNov-$s.End26
            Paid=$s.Members*1.013d
            Rate=1000d*$x.AnnualFees/($s.Members*($annual.StockCount+$annual.PriorStockCount)/(2d*$annual.StockCount))
            Receipt=$s.Basket; Pump=$s.FuelPrice
            Margin=($x.AnnualSales-$f.Cost-$credit-$normalizedFuelProfit)/$nonGas
            Wage=$cashAdmin*$s.Labor/$x.AnnualSales; Variable=$cashAdmin*$s.Variable/$x.AnnualSales
            Fixed=$cashAdmin*(1d-$s.Labor-$s.Variable)/$x.AnnualSales; SBC=$sbc/$x.AnnualSales
            Elapsed=$opening.FY27Stub*$x.Q1Sales*$s.Q1Weight/$stubWeight
            PriorElapsed=$opening.FY26Stub*$x.Q1Sales/$priorWeight; CapexWeight=$x.HistoricalCapex/$annual.Capex
        }
    }
}

function Expand-Segment($previous, $path, [string]$id, [int]$p) {
    $i = $p-1
    $s = $previous.Input
    $a = $assumptions
    $adds = [decimal]$path[$s.Name][$i]
    $newSites = $previous.Stores+$adds
    $storeYears = $previous.Stores+$adds*0.35d-$previous.Adds*0.12d
    $oldStoreYears = $previous.Units
    if ($p -eq 1) { $oldStoreYears += $previous.Adds*0.35d }
    $stage = [math]::Min(1d,[decimal]$i/3d)
    $lateStage = 1d-0.55d*[math]::Max(0d,[decimal]($p-7)/($path.Count-6))
    $trip = $path.Trips[$i]*$s.MatureTrip+$a.TripDelta*$stage*$lateStage
    $basket = $path.Basket[$i]*$s.BasketMix+$a.BasketDelta*$stage*$lateStage
    $openingCosts = 0d
    $matureSaving = 0d
    if ($id -eq 'B' -and $s.Name -eq 'Intl' -and $p -gt 1) {
        $openingCosts = [math]::Min(1d,[decimal]$i/4d)*[math]::Min(1d,[decimal](21-$p)/9d)
        $matureSaving = [math]::Min(1d,[math]::Max(0d,($p-4d)/9d))
        $trip += $a.IntlBTrip*$openingCosts
        $basket += 0.008d*$openingCosts
    }
    $scale = $storeYears/$oldStoreYears
    $basketDollar = $previous.Receipt*(1d+$basket)
    $pumpDollar = $previous.Pump*(1d+$path.Fuel[$i])
    # Start with prior unit volumes, scale for effective warehouse years and
    # volume trends, then multiply by the new basket and fuel price.
    $core = ($previous.OldSales/$previous.Receipt)*$scale*(1d+$trip)*$basketDollar
    $fuel = ($previous.OldGas/$previous.Pump)*$scale*(1d+$a.FuelPerSite+$trip/4d)*$pumpDollar
    $FY27 = 0d
    $FY28 = 0d
    if ($p -eq 1) {
        $oldSales = $previous.OldSales+$previous.OldGas
        $share = $previous.OldGas/$oldSales
        $currentCore = $previous.Elapsed*(1d-$share)
        $currentGas = $previous.Elapsed*$share
        $otherWeeksCore = $core*(1d-$previous.PriorElapsed/$oldSales)
        $otherWeeksFuel = $fuel*(1d-$previous.PriorElapsed/$oldSales)
        $FY27 = $previous.Elapsed+$otherWeeksCore+$otherWeeksFuel
        $nextCore = $currentCore*1.032d*1.038d
        $nextFuel = $currentGas*1.032d*1.026d
        $FY28 = $nextCore+$nextFuel
        $core = $otherWeeksCore+$nextCore
        $fuel = $otherWeeksFuel+$nextFuel
    }
    $erosion = 0d
    if ($id -eq 'C') { $erosion = [math]::Min(1d,[decimal]$i/5d) }
    $retained = $previous.Paid*($s.Renewal-0.045d*$erosion)
    $signups = $previous.Paid*(1d-$s.Renewal+$path.Member[$i]+($s.MatureTrip-1d)*0.021d+
        0.095d*$openingCosts+0.045d*0.68d*$erosion)
    $members = $retained+$signups
    $duesPerMember = $previous.Rate*(1d+$path.Fee[$i]+$a.FeeDelta*$stage)
    $fees = $duesPerMember*($previous.Paid+$members)/2000d

    $phase = [math]::Min(1d,[decimal]$p/6d)
    $grossMargin = $previous.Margin+$a.CoreGrossShift*$phase-0.73d*$a.CErosion*$erosion+
        $a.IntlBGross*$matureSaving
    $fuelProfit = ($fuel/$pumpDollar)*($s.FuelSpread*$pumpDollar/$s.FuelPrice)*
        (1d+0.015d*[math]::Min(10d,[decimal]$p))
    $merchCost = $core*(1d-$grossMargin)+$fuel-$fuelProfit
    $marketSales = $core+$fuel
    $wageRatio = $previous.Wage+$a.LaborShift*$phase+0.17d*$a.CErosion*$erosion+0.40d*$a.IntlBOpeningCost*$openingCosts
    $varRatio = $previous.Variable+0.0004d*$phase+0.08d*$a.CErosion*$erosion+0.30d*$a.IntlBOpeningCost*$openingCosts
    $fixedRatio = $previous.Fixed-0.00065d*$phase+0.09d*$a.CErosion*$erosion+
        0.30d*$a.IntlBOpeningCost*$openingCosts-0.0010d*$matureSaving
    $labor = $marketSales*$wageRatio
    $variableCosts = $marketSales*$varRatio
    $fixedCosts = $marketSales*$fixedRatio
    $sbc = $marketSales*$previous.SBC
    $da = $previous.LargestPPE*$a.DAPPE
    $capex = $marketSales*($a.MaintainRatio+0.0006d*$openingCosts)+$adds*$a.ClubCapex*(1d+0.023d*$i)
    if ($p -eq 1) {
        $capex = ($stub.FY27CashCapex+$stub.FY27LeaseCapex-$stub.CashCapex-$stub.FinanceCapex+
            $stub.FY28StubCashCapex+$stub.FY28StubLeaseCapex)*$previous.CapexWeight
    }
    $revenue = $marketSales+$fees
    $ebit = $revenue-$merchCost-$labor-$variableCosts-$fixedCosts-$sbc-$da
    $previous.OldSales = $core
    $previous.OldGas = $fuel
    $previous.Stores = $newSites
    $previous.Units = $storeYears
    $previous.Adds = $adds
    $previous.Paid = $members
    $previous.Rate = $duesPerMember
    $previous.Receipt = $basketDollar
    $previous.Pump = $pumpDollar
    return [pscustomobject]@{
        ID=$id; Period=$p; Name=$s.Name; SiteCount=$newSites; CoreSales=$core; FuelSales=$fuel
        TripsMillions=1000d*$core/$basketDollar; GallonsMillions=1000d*$fuel/$pumpDollar
        Basket=$basketDollar; PumpPrice=$pumpDollar; EndingAccounts=$members; Fees=$fees; Revenue=$revenue
        Cost=$merchCost; Labor=$labor; Variable=$variableCosts; Fixed=$fixedCosts; SBC=$sbc
        DA=$da; Capex=$capex; EBIT=$ebit; FY27=$FY27; FY28Stub=$FY28; State=$previous
    }
}

function Get-PeriodCapital($t, [decimal]$sales, [decimal]$fees, [decimal]$ppe, [decimal]$storeCount, [int]$p, [string]$id) {
    $weighted = $sales/$annual.Sales
    $c = $t.Cost / ($annual.Sales-32.879d)
    $lessTerms = 0d
    if ($id -eq 'C') { $lessTerms = $assumptions.CFloatLoss*[math]::Min(1d,[decimal]($p-1)/5d) }
    $days = $assumptions.FloatDays*[math]::Min(1d,[decimal]$p/5d)-$lessTerms
    $cashAndReceivables = $sales*$assumptions.OperatingCash+
        ($annual.Card+$stub.CardSeasonal+$annual.Receivables+$annual.OtherCA)*$weighted
    $stock = ($annual.Inventory+$stub.InventorySeasonal)*$c
    $vendors = ($annual.AP+$stub.APSeasonal)*$c+$t.Cost*$days/365d
    $otherCurrent = ($annual.Payroll+$annual.Rewards+$annual.OtherCL-$annual.CurrentLease-
        $annual.CurrentFinanceLease+$stub.OtherOperatingSeasonal-0.15d)*$weighted+
        ($annual.Deferred+0.15d)*$fees/$annual.Fees
    $longCapital = ($annual.OpROU-$annual.CurrentLease-$annual.LongOpLease)*$storeCount/939d+
        ($annual.OtherLTA-$annual.FinanceROU-$annual.OtherLTL+$annual.LongFinanceLease)*
        ($sales+$fees)/$annual.Revenue+$assumptions.TrappedCash
    return @{ CA=$cashAndReceivables+$stock; CL=$vendors+$otherCurrent; LongOperating=$longCapital; PPE=$ppe }
}

function Measure-Path([string]$id, [bool]$filed, [decimal]$r, [bool]$unleverNew, [bool]$holdRatios) {
    $a = $assumptions
    $path = $paths[$id]
    $opening = Initialize-Portfolio
    $running = @(Get-DemandRecords $opening $filed)
    $out = [Collections.Generic.List[object]]::new()
    $details = [Collections.Generic.List[object]]::new()
    $last = $opening
    $equity = (Get-OperatingNet $last)-$last.Debt
    $l = $opening.L
    if ($unleverNew) { $l = 0d }
    $pv = 0d
    $discount = 1d
    $preFade = $null
    for ($p=1; $p -le $path.Count; $p++) {
        $tot = @{ Revenue=0d; Fees=0d; Capex=0d; DA=0d; EBIT=0d; Cost=0d; SiteCount=0d; FY27=0d; FY28Stub=0d }
        $breakdown = foreach ($s in $running) {
            $line = Expand-Segment $s $path $id $p
            foreach ($key in @($tot.Keys)) { $tot[$key] += $line.$key }
            $line
        }
        if ($holdRatios -and $p -gt $path.Freeze) {
            $scale = $tot.Revenue/$preFade.Revenue
            foreach ($key in @('Capex','DA','EBIT')) { $tot[$key] = $preFade.$key*$scale }
            foreach ($line in $breakdown) {
                $share = $line.Revenue/$tot.Revenue
                $line.Capex = $tot.Capex*$share
                $line.DA = $tot.DA*$share
                $line.EBIT = $tot.EBIT*$share
                $line.Fixed = $line.Revenue-$line.Cost-$line.Labor-$line.Variable-$line.SBC-$line.DA-$line.EBIT
            }
        }
        foreach ($part in $breakdown) {
            $part.State.LargestPPE += $part.Capex-$part.DA
            $details.Add($part)
        }
        $impliedSales = $tot.Revenue-$tot.Fees
        $curr = Get-PeriodCapital $tot $impliedSales $tot.Fees ($last.PPE+$tot.Capex-$tot.DA) $tot.SiteCount $p $id
        if ($holdRatios -and $p -gt $path.Freeze) {
            $curr.CA = $preFade.CA*$tot.Revenue/$preFade.Revenue
            $curr.CL = $preFade.CL*$tot.Revenue/$preFade.Revenue
        }
        $invested = Get-OperatingNet $curr
        $nwc = $curr.CA-$curr.CL
        $workingFlow = $nwc-($last.CA-$last.CL)
        $otherFlow = $curr.LongOperating-$last.LongOperating
        $investment = $invested-(Get-OperatingNet $last)
        $netDebt = $l*$investment
        $curr.Debt = $last.Debt+$netDebt
        $coupon = $a.Refi
        if ($p -le $legacyInterest.Count) {
            $coupon = $legacyInterest[$p-1]+($a.Refi-0.048d)*[math]::Min(1d,[decimal]($p-1)/5d)
        }
        $interest = $last.Debt*$coupon
        $pretax = $tot.EBIT-$interest
        $tax = $pretax*$a.Tax
        $net = $pretax-$tax
        $owner = $net-$investment+$netDebt
        $cashFormula = $net+$tot.DA-$tot.Capex-$workingFlow-$otherFlow+$netDebt
        if ([math]::Abs($owner-$cashFormula) -gt 0.00000001d) { throw "Flow mismatch for $id $p" }
        $equity += $net-$owner
        if ([math]::Abs($invested-$curr.Debt-$equity) -gt 0.00000001d) { throw "Balance mismatch for $id $p" }
        $discount *= 1d+$r
        $present = $owner/$discount
        $pv += $present
        $row = [pscustomobject]@{
            ID=$id; Period=$p; Revenue=$tot.Revenue; Fees=$tot.Fees; EBIT=$tot.EBIT; Margin=$tot.EBIT/$tot.Revenue
            Interest=$interest; Tax=$tax; NI=$net; DA=$tot.DA; Capex=$tot.Capex
            WorkInv=$workingFlow; OtherInv=$otherFlow; Investment=$investment; Borrow=$netDebt; Owner=$owner; PV=$present
            CA=$curr.CA; CL=$curr.CL; PPE=$curr.PPE; OtherCapital=$curr.LongOperating; Debt=$curr.Debt; Equity=$equity
            FY27Sales=$tot.FY27; FY28Stub=$tot.FY28Stub; Sites=$tot.SiteCount
        }
        if ($p -eq $path.Freeze) { $preFade = $row }
        $out.Add($row)
        $last = $curr
    }
    $finalRow = $out[$out.Count-1]
    $roic = $originalBenchmark
    if ($id -eq 'C') { $roic = $r }
    $terminalEBIT = $finalRow.EBIT*(1d+$a.Growth)
    $terminalInterest = $finalRow.Debt*$a.Refi
    $nopat = $terminalEBIT*(1d-$a.Tax)
    $terminalNI = $nopat-$terminalInterest*(1d-$a.Tax)
    $terminalInvestment = $nopat*($a.Growth/$roic)
    $terminalBorrow = $terminalInvestment*$l
    $terminalCF = $terminalNI-$terminalInvestment+$terminalBorrow
    $pvTerminal = $terminalCF/(($r-$a.Growth)*$discount)
    $beforeFloor = ($pv+$pvTerminal+$opening.Excess)/$shares
    $growthLast = $finalRow.Revenue/$out[$out.Count-2].Revenue-1d
    return [pscustomobject]@{
        ID=$id; RawValue=$beforeFloor; Value=[math]::Max(0d,$beforeFloor)
        PVYears=$pv; PVTerminal=$pvTerminal; R=$roic; TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest
        NOPAT=$nopat; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalCash=$terminalCF; L=$l; Excess=$opening.Excess
        Revenue5=$out[4].Revenue; Revenue10=$out[9].Revenue; LastGrowth=$growthLast; Rows=$out; Segments=$details
    }
}

# Run old and corrected premises independently, then compare to prior files.
$original = @{}
$corrected = @{}
$variations = @{}
$changes = @{}
foreach ($id in @('A','B','C')) {
    $original[$id] = Measure-Path $id $false $discountRate $false $false
    $corrected[$id] = Measure-Path $id $true $discountRate $false $false
    $variations[$id] = @{
        Low=(Measure-Path $id $true ($discountRate-0.01d) $false $false).Value
        High=(Measure-Path $id $true ($discountRate+0.01d) $false $false).Value
        NoDebt=(Measure-Path $id $true $discountRate $true $false).Value
        Freeze=(Measure-Path $id $true $discountRate $false $true).Value
    }
    $changes[$id] = $corrected[$id].Value-$original[$id].Value
    if ([math]::Abs($corrected[$id].Revenue5/$sizeCheck[$id][0]-1d) -gt 0.25d -or
        [math]::Abs($corrected[$id].Revenue10/$sizeCheck[$id][1]-1d) -gt 0.25d -or
        [math]::Abs($corrected[$id].LastGrowth-$assumptions.Growth) -gt 0.02d) { throw "Size or fade finding in $id" }
}
$recoveries = 0.75d+3.60d+$annual.Inventory*0.55d+$annual.PPE*0.50d+0.75d
$claims = 20d+4.50d+2.25d+$annual.Debt+$annual.CurrentFinanceLease+$annual.LongFinanceLease+2.85d+2.20d
$loss = ($recoveries-$claims)/$shares
$original.D = [pscustomobject]@{ ID='D'; RawValue=$loss; Value=[math]::Max(0d,$loss) }
$corrected.D = $original.D

$published = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$reportedYears = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$oldScore = 0d
$newScore = 0d
$displayScore = 0d
$orderCheck = foreach ($id in $caseOrder) {
    $publishedRow = $published.Where({ $_.ID -eq $id })[0]
    if ([math]::Abs([decimal]$publishedRow.Base-$original[$id].Value) -gt 0.00000001d -or
        [math]::Abs([decimal]$publishedRow.Unfloored-$original[$id].RawValue) -gt 0.00000001d) {
        throw "Published model value differs from independent replay for $id"
    }
    foreach ($period in $original[$id].Rows) {
        $prior = $reportedYears.Where({ $_.ID -eq $id -and $_.Period -eq $period.Period })[0]
        foreach ($k in @('Revenue','EBIT','NI','DA','Capex','Debt','Equity','Owner','PV')) {
            if ([math]::Abs([decimal]$prior.$k-$period.$k) -gt 0.00000001d) { throw "Replay mismatch in $id $($period.Period) $k" }
        }
    }
    $oldScore += $probability[$id]*$original[$id].Value
    $newScore += $probability[$id]*$corrected[$id].Value
    $displayScore += $probability[$id]*[decimal]::Round($corrected[$id].Value,2)
    [pscustomobject]@{ ID=$id; Probability=$probability[$id]; Modeled=[decimal]$publishedRow.Base
        Replay=$original[$id].Value; Corrected=$corrected[$id].Value; Unfloored=$corrected[$id].RawValue }
}

$sensitivities = foreach ($id in @('A','B','C')) {
    $v=$variations[$id]
    [pscustomobject]@{ ID=$id; RateLow=$v.Low; RateHigh=$v.High; NoNewBorrow=$v.NoDebt; Freeze=$v.Freeze }
}
[pscustomobject]@{
    PriorWeighted=$oldScore; CorrectedWeighted=$newScore; WeightedFromPrintedCases=[decimal]::Round($displayScore,2)
    DisplayedMovement=[decimal]::Round($displayScore,2)-[decimal]::Round($oldScore,2)
    UnroundedMovement=$newScore-$oldScore; Opening=(Initialize-Portfolio); DRecoveries=$recoveries; DClaims=$claims
} | Format-List
$orderCheck | Format-Table
$sensitivities | Format-Table
$terminal = foreach ($id in @('A','B','C')) { $corrected[$id] | Select-Object * -ExcludeProperty Rows,Segments }
$terminal | Format-List
if ($WriteSchedules) {
    $years = foreach ($id in @('A','B','C')) { $corrected[$id].Rows }
    $lineItems = foreach ($id in @('A','B','C')) { $corrected[$id].Segments }
    $years | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv')
    $lineItems | Select-Object * -ExcludeProperty State | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-segments.csv')
    $terminal | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
    $orderCheck | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
    $sensitivities | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
}
