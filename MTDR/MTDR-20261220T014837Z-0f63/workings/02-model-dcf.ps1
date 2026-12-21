$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-Collar($price, $floor, $cap) {
    [Math]::Max(0, $floor - $price) - [Math]::Max(0, $price - $cap)
}

function Get-HedgeCash($index, $wti2027) {
    $h = $reportedHedges
    $cash = 0.0
    if ($index -eq 0) {
        $cash = ($h.Q4OilVolume * (Get-Collar $q4.Wti $h.Q4OilFloor $h.Q4OilCap) +
            $h.Q4GasVolume * (Get-Collar $q4.Henry $h.Q4GasFloor $h.Q4GasCap) +
            $h.Q4CallVolume * [Math]::Max(0, $q4.Wti - $h.Q4CallStrike) - $h.Q4CallPremiumProxy +
            $h.Q4WahaVolume * ($h.Q4WahaFixed - $q4.Waha)) * 12 / 92
        for ($q = 0; $q -lt 4; $q++) {
            $quarterPrice = $h.WtiQuarters2027[$q] + $wti2027 - $h.WtiReference2027
            $cash += $h.Oil2027Volume * $h.DaysInP1[$q] / 365 *
                (Get-Collar $quarterPrice $h.Oil2027Floor $h.Oil2027Cap)
        }
        $cash += $h.HscDaily * 12 * ($h.HscFixed - $q4.Hsc)
    }
    if ($index -eq 1) {
        $latePrice = $h.WtiQuarters2027[3] + $wti2027 - $h.WtiReference2027
        $cash += $h.Oil2027Volume * 12 / 365 * (Get-Collar $latePrice $h.Oil2027Floor $h.Oil2027Cap)
    }
    $hscDays = @(353, 366, 285)
    if ($index -lt $hscDays.Count) {
        $cash += $h.HscDaily * $hscDays[$index] * ($h.HscFixed - $commonHsc[$index])
    }
    $cash
}

function Get-Operations($id) {
    $case = $cases[$id]
    $oil = $q4.Oil
    $gas = $q4.Gas
    $midAdded = 0.0
    for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $yearDays = ($valuationDate.AddYears($p) - $valuationDate.AddYears($i)).Days
        $cpi = [Math]::Pow(1 + $inflation, $p)
        $wellOil = $case.OilWell
        $wellGas = $case.GasWell
        $wellCost = $units.WellDce * $case.WellCost
        if ($id -eq 'U') {
            $woodfordShare = @(0,.04,.11,.18,.25,.29,.32,.34,.35,.35)[$i]
            $wellOil += .05 * $woodfordShare
            $wellGas += 1.55 * $woodfordShare
            $wellCost += $case.WoodfordExtraDce * $woodfordShare
        }
        if ($id -eq 'I') {
            $inventoryQuality = @(1,1,.97,.92,.87,.83,.81,.80,.80,.80)[$i]
            $wellOil *= $inventoryQuality
            $wellGas *= .70 + .30 * $inventoryQuality
        }
        if ($id -eq 'M') {
            $access = @(1,.99,.92,.90,.89,.90,.91,.92,.93,.93)[$i]
            $wellOil *= $access
            $wellGas *= $access
        }
        $oldOil = $oil * (1 - $units.OilDecline)
        $oldGas = $gas * (1 - $units.GasDecline)
        $addedOil = $case.Wells[$i] * $wellOil
        $addedGas = $case.Wells[$i] * $wellGas
        $oil = $oldOil + $addedOil
        $gas = $oldGas + $addedGas
        $wti = $case.Wti[$i] * $cpi
        $henry = ($commonHenry[$i] + $case.AdjGas) * $cpi
        $basis = $commonBasis[$i] * $cpi
        $oilSales = $oil * ($wti + $units.OilBasis * $cpi) * $yearDays / 1000
        $gasSales = $gas * $units.ResidueShare * ($henry + $basis) * $yearDays / 1000
        $nglSales = $gas * $units.NglYield * $units.NglWtiFraction * $wti * $yearDays / 1000
        $producedBoe = ($oil + $gas / 6) * $yearDays / 1000
        $midGas = $case.MidGas[$i]
        $accessWater = 1.0
        if ($id -eq 'M') {
            $accessWater = @(1,.95,.75,.71,.71,.73,.75,.77,.78,.78)[$i]
        }
        $midWater = ($q4.WaterThrough * (.28 + .72 * $oil / $q4.Oil)) * $accessWater
        $midOil = $q4.OilThrough * (.2 + .8 * $oil / $q4.Oil)
        $upCap = $case.Wells[$i] * $wellCost * $cpi
        $midCap = $case.MidCap[$i] * $cpi
        if ($i -eq 0) {
            $stub = 12 / 365
            $q4Dce = $q4.Dc * 12 / 92
            $q4MidCap = $q4.MidNet * 12 / 92 / (1 - $outsideShare * $midFinancingShare)
            $oilSales = $oilSales * (1 - $stub) + $q4.Oil * ($q4.Wti + $units.OilBasis) * .012
            $gasSales = $gasSales * (1 - $stub) + $q4.Gas * $units.ResidueShare * ($q4.Henry + $q4.GasBasis) * .012
            $nglSales = $nglSales * (1 - $stub) + $q4.Gas * $units.NglYield * $units.NglWtiFraction * $q4.Wti * .012
            $producedBoe = $producedBoe * (1 - $stub) + ($q4.Oil + $q4.Gas / 6) * .012
            $midGas = $midGas * (1 - $stub) + $q4.GasThrough * $stub
            $midWater = $midWater * (1 - $stub) + $q4.WaterThrough * $stub
            $midOil = $midOil * (1 - $stub) + $q4.OilThrough * $stub
            $upCap = $upCap * (1 - $stub) + $q4Dce
            $midCap = $midCap * (1 - $stub) + $q4MidCap
        }
        $salesUp = $oilSales + $gasSales + $nglSales
        $volumeIndex = .58 * $midGas / 715 + .37 * $midWater / 420 + .05 * $midOil / 39
        $feeResidual = $units.MidFeeResidualOpen +
            ($units.MidFeeResidualEnd - $units.MidFeeResidualOpen) * $i / 9
        $midServices = ($midGas * $units.MidGasFee + $midWater * $units.MidWaterFee +
            $midOil * $units.MidOilFee) * $yearDays * $cpi / 1000 + $feeResidual * $cpi
        $thirdPartyFraction = $case.MidExternal + (.04 * (1 - [Math]::Exp(-$i / 3)))
        $external = $midServices * $thirdPartyFraction
        $internal = $midServices - $external
        $marketGas = $units.MarketingGasThrough * (.65 + .35 * $gas / $q4.Gas)
        $marketingSales = $marketGas * $units.MarketingGrossHenryFraction * $henry * $yearDays / 1000
        $marketingMargin = $marketGas * $units.MarketingSpread * $cpi * $yearDays / 1000
        $leaseAdj = $case.LeaseAdj * [Math]::Min(1, $i / 3)
        $leaseCost = ($units.LeaseFixed + ($units.LeaseVariable + $leaseAdj) * $producedBoe) * $cpi
        $transport = $producedBoe * $units.Transport * $cpi
        $productionTax = $salesUp * $units.ProductionTax
        $plugging = $producedBoe * $units.Plugging * $cpi
        $upDa = ($units.UpstreamDaPerBoe + $case.DaAdj * [Math]::Min(1, $i / 4)) * $producedBoe * $cpi
        $midCashCost = ($units.MidFixed + $units.MidVariable * $volumeIndex +
            $units.MidGAndA * [Math]::Sqrt($volumeIndex)) * $cpi
        $midDa = $units.MidDepBase * $cpi + ($midAdded + .5 * $midCap) * $units.MidDepCapitalPct
        $midAdded += $midCap - 65 * $cpi
        $corporate = ($units.CorporateCashSga + $units.Sbc + $units.CorpDa) * $cpi
        $upEbit = $salesUp + .3 * $marketingMargin - $internal - $leaseCost - $transport -
            $productionTax - $plugging - $units.UpstreamSga * $cpi - $upDa
        $midEbit = $midServices + .7 * $marketingMargin - $midCashCost - $midDa
        $revenue = $salesUp + $external + $marketingSales
        $hedge = Get-HedgeCash $i ($case.Wti[0] * (1 + $inflation))
        [pscustomobject][ordered]@{
            ID=$id; P=$p; Date=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); CPI=$cpi
            Days=$yearDays; WTI=$wti; Henry=$henry; Basis=$basis; Wells=$case.Wells[$i]
            Oil=$oil; Gas=$gas; OldOil=$oldOil; NewOil=$addedOil; OldGas=$oldGas; NewGas=$addedGas
            BOE=$producedBoe; OilSales=$oilSales; ResidueSales=$gasSales; NGLSales=$nglSales; UpSales=$salesUp
            MidGas=$midGas; MidOil=$midOil; MidWater=$midWater; Internal=$internal
            MidExternal=$external; MidGross=$midServices; MarketingSales=$marketingSales
            MarketingCost=$marketingSales-$marketingMargin
            Revenue=$revenue; LeaseCost=$leaseCost; Transport=$transport; ProductionTax=$productionTax
            Plugging=$plugging; UpSga=$units.UpstreamSga*$cpi; MidCashCost=$midCashCost
            SBC=$units.Sbc*$cpi; UpEBIT=$upEbit; MidEBIT=$midEbit; Corp=$corporate
            EBIT=$upEbit+$midEbit-$corporate; Hedge=$hedge
            UpDA=$upDa; MidDA=$midDa; DA=$upDa+$midDa+$units.CorpDa*$cpi
            UpCap=$upCap; MidCap=$midCap; Capex=$upCap+$midCap+$units.CorpCapex*$cpi
            Other=$case.Acre[$i]*$cpi
        }
    }
}

function Invoke-Valuation($operation, $g, $rate, [bool]$noBorrow, [bool]$holdPeak) {
    $rNew = $rate
    $parentDebt = $parentDebtOpen
    $midDebt = $midDebtOpen
    $previousWC = $openingReceivablesInventoryPrepaids - $openingTradeOperatingLiabilities
    $previousMidWC = 690.0 * $units.MidNwc
    $fixed = $openingFixed
    $deferred = $openingDeferredTax
    $nciEquity = $openingNciEquity
    $otherNet = $openingOtherOperatingNet
    $cashOperating = $minimumCash + $restricted
    $openingCapital = $fixed + $cashOperating + $previousWC + $otherNet - $deferred
    $parentEquity = $openingCapital - $parentDebt - $midDebt - $nciEquity
    $federalNol = $openingFederalNol
    $federalCredit = $openingFederalCredit
    $stateCredit = $openingStateCredit
    $stateNol = $openingStateNol
    $peak = $operation | Sort-Object -Property @{Expression={ $_.EBIT / $_.Revenue };Descending=$true}, P |
        Select-Object -First 1
    $rows = foreach ($original in $operation) {
        $o = $original.PSObject.Copy()
        if ($holdPeak -and $o.P -ge $peak.P) {
            $scale = $o.Revenue / $peak.Revenue
            foreach ($n in @('EBIT','UpEBIT','MidEBIT','Corp','DA','UpDA','MidDA','Capex','UpCap','MidCap')) {
                $o.$n = $peak.$n * $scale
            }
        }
        $parentInt = $parentDebt * $parentRate
        $midInt = $midDebt * $midRate
        $nciNI = $outsideShare * ($midFinancingShare * $o.MidEBIT - $midInt)
        $pretaxAll = $o.EBIT + $o.Hedge - $parentInt - $midInt
        $pretaxCommon = $pretaxAll - $nciNI
        $timing = .80 * ($o.UpCap + $o.Other - $o.UpDA) +
            .40 * $midFinancingShare * (1 - $outsideShare) * ($o.MidCap - $o.MidDA)
        $taxable = $pretaxCommon - $timing
        $nolUse = [Math]::Min($federalNol, [Math]::Max(0, .80 * $taxable))
        $federalNol += [Math]::Max(0, -$taxable) - $nolUse
        $taxAfterNol = [Math]::Max(0, ($taxable - $nolUse) * $nationalTax)
        $usedFederalCredit = [Math]::Min($federalCredit, .50 * $taxAfterNol)
        $federalCredit -= $usedFederalCredit
        $usedStateNol = [Math]::Min($stateNol, [Math]::Max(0, .25 * $taxable))
        $stateNol -= $usedStateNol
        $stateTax = [Math]::Max(0, ($bookTax - $nationalTax) * ($taxable - $usedStateNol))
        $usedStateCredit = [Math]::Min($stateCredit, .50 * $stateTax)
        $stateCredit -= $usedStateCredit
        $cashTax = $taxAfterNol - $usedFederalCredit + $stateTax - $usedStateCredit
        $bookProvision = $bookTax * $pretaxCommon
        $bookCommon = $pretaxCommon - $bookProvision
        $commonNI = $pretaxCommon - $cashTax
        $deferredChange = $bookProvision - $cashTax
        $tradeAssets = $units.NwcAssets * $o.Revenue
        $tradeLiability = $units.NwcLiab * $o.Revenue
        $wc = $tradeAssets - $tradeLiability
        $midWC = $o.MidGross * $units.MidNwc
        if ($holdPeak -and $o.P -gt $peak.P) {
            $midWC = $peak.MidGross * $units.MidNwc * $o.Revenue / $peak.Revenue
        }
        $deltaWC = $wc - $previousWC
        $midNet = $o.MidCap - $o.MidDA + $midWC - $previousMidWC
        $net = $o.Capex - $o.DA + $deltaWC + $o.Other
        $nciNet = $outsideShare * $midFinancingShare * $midNet
        $commonNet = $net - $nciNet
        $deltaParent = $leverage * ($net - $midFinancingShare * $midNet)
        $deltaMid = $leverage * $midFinancingShare * $midNet
        if ($noBorrow) {
            $deltaParent = 0
            $deltaMid = 0
        }
        # In L the modeled borrowing-base and leverage pressure require use of P1 cash before the trough.
        if ($o.P -eq 1) {
            $deltaParent -= [double]$cases[$o.ID].FirstYearParentPaydown
        }
        $commonBorrow = $deltaParent + (1 - $outsideShare) * $deltaMid
        $nciBorrow = $outsideShare * $deltaMid
        $owner = $commonNI - $commonNet + $commonBorrow
        $nciCF = $nciNI - $nciNet + $nciBorrow
        $fixed += $o.Capex - $o.DA + $o.Other
        $deferred += $deferredChange
        $parentEquity += $bookCommon - $owner
        $nciEquity += $nciNI - $nciCF
        $parentDebt += $deltaParent
        $midDebt += $deltaMid
        $assetTotal = $fixed + $cashOperating + $tradeAssets
        $claimTotal = $tradeLiability - $otherNet + $deferred + $parentDebt + $midDebt + $parentEquity + $nciEquity
        $check = $assetTotal - $claimTotal
        if ([Math]::Abs($check) -gt .00001) { throw "Balance sheet does not balance for $($o.ID) P$($o.P): $check" }
        $previousWC = $wc
        $previousMidWC = $midWC
        $commonEbit = $o.EBIT - $outsideShare * $midFinancingShare * $o.MidEBIT
        $o | Add-Member -NotePropertyMembers @{
            Margin=$o.EBIT/$o.Revenue; SegmentAttribution=$commonEbit; OpeningInterest=$parentInt+$midInt
            ParentInterest=$parentInt; SanMateoInterest=$midInt; MinorityIncome=$nciNI
            BookTax=$bookProvision; CashTax=$cashTax; BookCommonNI=$bookCommon; NormalizedCommonNI=$commonNI
            WC=$wc; DeltaWC=$deltaWC; TotalNetInv=$net; AttributedNetInv=$commonNet
            NciNetInv=$nciNet; CommonBorrow=$commonBorrow; NciBorrow=$nciBorrow
            OwnerCF=$owner; NciCF=$nciCF; PresentValue=$owner/[Math]::Pow(1+$rate,$o.P)
            Fixed=$fixed; OperatingCash=$cashOperating; TradeAssets=$tradeAssets; TradePayables=$tradeLiability
            OtherNet=$otherNet; TaxLiab=$deferred; ParentDebt=$parentDebt; MidDebt=$midDebt
            ParentEquity=$parentEquity; NciEquity=$nciEquity; Assets=$assetTotal; Claims=$claimTotal
            Check=$check; RemainingNol=$federalNol; RemainingFederalCredits=$federalCredit
            ParentLeverageProxy=($parentDebt - $financeLease - $saleLeaseback - $minimumCash) /
                ($o.EBIT + $o.Hedge + $o.DA - $midFinancingShare * ($o.MidEBIT + $o.MidDA))
        }
        $o
    }
    $last = $rows[-1]
    $lastGrowth = $last.Revenue / $rows[-2].Revenue - 1
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalCommonEbit = $last.SegmentAttribution * (1 + $g)
    $terminalNopat = $terminalCommonEbit * (1 - $bookTax)
    $terminalInterest = $last.ParentDebt * $parentRate + (1 - $outsideShare) * $last.MidDebt * $midRate
    $terminalNI = ($terminalCommonEbit - $terminalInterest) * (1 - $bookTax)
    $terminalNet = $g / $rNew * $terminalNopat
    $terminalDebt = $terminalNet * $leverage
    if ($noBorrow) { $terminalDebt = 0 }
    $terminalCF = $terminalNI - $terminalNet + $terminalDebt
    $terminalValue = $terminalCF / ($rate - $g)
    $terminalPV = $terminalValue / [Math]::Pow(1 + $rate, $rows.Count)
    $periodPV = ($rows | Measure-Object -Sum PresentValue).Sum
    [pscustomobject]@{
        Rows=$rows; Peak=$peak.P; LastGrowth=$lastGrowth; TerminalRevenue=$terminalRevenue
        TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalNI=$terminalNI
        TerminalNet=$terminalNet; TerminalDebt=$terminalDebt; TerminalCF=$terminalCF
        TerminalValue=$terminalValue; TerminalPV=$terminalPV; ExplicitPV=$periodPV
        FairValue=($periodPV+$terminalPV+$excess)/$shares; R=$rNew; Reinvest=$g/$rNew
        InitialCapital=$openingCapital; InitialParentEquity=$openingCapital-$parentDebtOpen-$midDebtOpen-$openingNciEquity
    }
}

$summary = [System.Collections.Generic.List[object]]::new()
$markdown = [System.Collections.Generic.List[string]]::new()
$ledger = [System.Collections.Generic.List[string]]::new()
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $op = @(Get-Operations $id)
    $v = Invoke-Valuation $op $case.G $discount $false $false
    $low = Invoke-Valuation $op $case.G ($discount - .01) $false $false
    $high = Invoke-Valuation $op $case.G ($discount + .01) $false $false
    $flat = Invoke-Valuation $op $case.G $discount $true $false
    $peakV = Invoke-Valuation $op $case.G $discount $false $true
    $v.Rows | Export-Csv (Join-Path $PSScriptRoot "02-model-$id-schedule.csv") -NoTypeInformation
    $markdown.Add("### $id - $($case.Name)")
    $markdown.Add('')
    $markdown.Add('| P | Oil / gas rate | Upstream sales | External midstream / marketing | EBIT / margin | Interest / minority income | Cash tax / common NI | D&A / capex / other | Change in WC | Common net investment / borrowing | Owner CF / PV |')
    $markdown.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    $ledger.Add("### $id - simplified consolidated balance sheet")
    $ledger.Add('')
    $ledger.Add('| P | Operating assets including cash | Trade and other operating liabilities | Deferred taxes | Parent debt | Midstream debt | Common equity | NCI equity | Total claims |')
    $ledger.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $v.Rows) {
        $markdown.Add(('| {0} | {1:N0}/{2:N0} | {3:N0} | {4:N0}/{5:N0} | {6:N0}/{7:P1} | {8:N0}/{9:N0} | {10:N0}/{11:N0} | {12:N0}/{13:N0}/{14:N0} | {15:N0} | {16:N0}/{17:N0} | {18:N0}/{19:N0} |' -f
            $row.P,$row.Oil,$row.Gas,$row.UpSales,$row.MidExternal,$row.MarketingSales,$row.EBIT,$row.Margin,
            $row.OpeningInterest,$row.MinorityIncome,$row.CashTax,$row.NormalizedCommonNI,$row.DA,$row.Capex,$row.Other,
            $row.DeltaWC,$row.AttributedNetInv,$row.CommonBorrow,$row.OwnerCF,$row.PresentValue))
        $ledger.Add(('| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} |' -f
            $row.P,$row.Assets,($row.TradePayables-$row.OtherNet),$row.TaxLiab,
            $row.ParentDebt,$row.MidDebt,$row.ParentEquity,$row.NciEquity,$row.Claims))
    }
    $ledger.Add('')
    $real5 = $v.Rows[4].Revenue / $v.Rows[4].CPI
    $real10 = $v.Rows[9].Revenue / $v.Rows[9].CPI
    $summary.Add([pscustomobject][ordered]@{
        ID=$id; Name=$case.Name; P=$case.Probability; Fair=$v.FairValue; Minus=$low.FairValue; Plus=$high.FairValue
        NoBorrow=$flat.FairValue; Peak=$peakV.FairValue; PeakYear=$v.Peak; G=$case.G; R=$v.R; Reinvest=$v.Reinvest
        Research5=$case.Size5; Model5=$real5; Gap5=$real5/$case.Size5-1
        Research10=$case.Size10; Model10=$real10; Gap10=$real10/$case.Size10-1
        LastGrowth=$v.LastGrowth; Margin10=$v.Rows[-1].Margin; Rev10=$v.Rows[-1].Revenue; LastCap=$v.Rows[-1].Capex
        Nopat11=$v.TerminalNopat; NI11=$v.TerminalNI; Net11=$v.TerminalNet; Borrow11=$v.TerminalDebt
        CF11=$v.TerminalCF; Terminal=$v.TerminalValue; PvTV=$v.TerminalPV; PvExplicit=$v.ExplicitPV
        OpeningCapital=$v.InitialCapital; OpeningParentEquity=$v.InitialParentEquity
    })
    $markdown.Add('')
    $markdown.Add(('P11 revenue {0:N0}, NOPAT {1:N0}, common NI {2:N0}, net investment {3:N0}, borrowing {4:N0}, owner CF {5:N0}. Terminal value {6:N0}. PV explicit {7:N0} and PV terminal {8:N0}. **${9:N2}/share.**' -f
        $v.TerminalRevenue,$v.TerminalNopat,$v.TerminalNI,$v.TerminalNet,$v.TerminalDebt,$v.TerminalCF,
        $v.TerminalValue,$v.ExplicitPV,$v.TerminalPV,$v.FairValue))
    $markdown.Add('')
}

$d = $defaultInputs
$pdp = $d.PdpBoe * $d.PdpUnit
$midValue = $d.MidEbitda * $d.MidSaleMultiple
$midResidual = $midValue - $midDebtOpen - $d.MidFees
$parentMidSlice = (1 - $outsideShare) * [Math]::Max(0, $midResidual)
$parentAssets = $pdp + $d.NonProducingSale + $parentMidSlice + $d.WorkingRecovery
$parentClaims = $parentDebtOpen + $d.Retirement + $d.ContractClaims + $d.FeesTaxes + $d.CollarsAndOtherFinancingClaims
$unfloored = $parentAssets - $parentClaims
$dValue = [Math]::Max(0, $unfloored) / [Math]::Pow(1+$discount,$d.Period) / $shares
$summary.Add([pscustomobject][ordered]@{
    ID='D';Name='Borrowing Base Failure';P=$d.Probability;Fair=$dValue;Minus=$dValue;Plus=$dValue;NoBorrow=$dValue;Peak=$dValue
})
$markdown.Add('### D - Borrowing Base Failure')
$markdown.Add('')
$markdown.Add(('P{0} PDP proceeds {1:N0}, acreage {2:N0}, other recovery {3:N0}, San Mateo asset value {4:N0} less debt and exit costs leaves {5:N0} for parent. Parent assets {6:N0} less claims {7:N0} gives unfloored equity {8:N0}, discounted {9:N2}/share. Common floor **${10:N2}/share**.' -f
    $d.Period,$pdp,$d.NonProducingSale,$d.WorkingRecovery,$midValue,$parentMidSlice,$parentAssets,$parentClaims,$unfloored,
    ($unfloored/[Math]::Pow(1+$discount,$d.Period)/$shares),$dValue))

$summary | Export-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
$markdown | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$ledger | Set-Content (Join-Path $PSScriptRoot '02-model-balance-sheets.md') -Encoding UTF8
$priorCap = 0
foreach ($h in $historicalReturns) {
    $capital = $h.Debt + $h.Equity
    if ($priorCap -gt 0) {
        'Historical ROIC, {0}: {1:P1}' -f $h.Year, ($h.Ebit*(1-$bookTax)/(($capital+$priorCap)/2))
    }
    $priorCap = $capital
}
'Discount={0:P2}; financing share={1:P4}; opening debt={2:N3} and {3:N3}; shares={4:N6}' -f
    $discount,$leverage,$parentDebtOpen,$midDebtOpen,$shares
$summary | Format-List | Out-Host
'Unfloored D: {0:N2}m, assets {1:N2}m, claims {2:N2}m' -f $unfloored,$parentAssets,$parentClaims
$probability = ($summary | Measure-Object -Sum P).Sum
if ([Math]::Abs($probability - 1) -gt .0000001) { throw 'Probability weights must sum to one.' }
$weighted = ($summary | ForEach-Object { $_.Fair * $_.P } | Measure-Object -Sum).Sum
'Probability weighted (unrounded inputs): ${0:N2}' -f $weighted
