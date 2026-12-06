param([switch]$TerminalCycle,[switch]$DeclaredDividend,[switch]$Export,[decimal]$MoatReturn=0.16d)
$ErrorActionPreference='Stop'

# Public starting inputs restated independently from Q3 Form 8-K, August 10-Q and rate sources.
[decimal]$riskFree=0.0508d
[decimal]$premium=0.0462d
[decimal]$requiredReturn=$riskFree+$premium
[decimal]$quotedCash=9.695d
[decimal]$newRepurchases=2.900d
[decimal]$openingCash=$quotedCash-$newRepurchases
[decimal]$totalAssets=333.616d
[decimal]$totalLiabs=78.827d+101.220d+1.058d
[decimal]$startingEquity=$totalAssets-$newRepurchases-$totalLiabs
[decimal]$fundedDebt=0d
[decimal]$L=$fundedDebt/($totalAssets-$totalLiabs+$fundedDebt)
[decimal]$shares=([decimal]12467170-215391-102430+(12433237-12416490))/1000000d
[decimal]$openingWC=80.254d+14.712d+12.693d-16.001d-16.433d-13.822d-4.360d
[decimal]$openingPPE=80.427d
[decimal]$startingROU=123.877d
[decimal]$leaseOpening=28.211d+101.220d
[decimal]$operatingCash=8.40d
[decimal]$fee=40d*0.002d
[decimal]$excess=[math]::Max(0d,$openingCash-$operatingCash)
# Declared November 11, record November 25, payable January 7. Treat the payment
# as a first-period use of cash attributable to holders before the valuation.
[decimal]$assignedDividend=0d
if ($DeclaredDividend) { $assignedDividend=0.23d*12.20d }
[decimal]$cycleFrequency=0.10d
[decimal]$permGrowth=0.025d

# Read only literal forecast-driver assignments from the prior script. The engine below does
# not call any prior forecast function or import the prior schedules/valuations.
$parseTokens=$null
$parseErrors=$null
$driverFile=Join-Path $PSScriptRoot '02-model-dcf.ps1'
$ast=[System.Management.Automation.Language.Parser]::ParseFile($driverFile,[ref]$parseTokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Driver file did not parse' }
$config=@{}
foreach ($name in @('base','q4','scenarios','distress')) {
    $node=$ast.EndBlock.Statements | Where-Object {
        $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $_.Left.Extent.Text -eq ('$'+$name)
    } | Select-Object -First 1
    if ($null -eq $node) { throw "Missing forecast input $name" }
    $config[$name]=& ([scriptblock]::Create($node.Right.Extent.Text))
}
$p=$config.base
$p.LaborInflation=0.028d
$q=$config.q4
$q.Retail=120.950d
$q.Commercial=7.400d
$q.Franchise=(475d+490d)/2d-353.104d-$q.Retail-$q.Commercial
$q.EBIT=(38d+46d)/2d-(40.074d-7d)-0.050d
$q.DA=17d-12.025d
$q.Capex=25d-20.821d
$distressInventoryRecovery=0.55d
$bad=$config.distress
$sDefs=$config.scenarios

function Sum-Number($collection) {
    [decimal]$total=0d
    foreach ($item in $collection) { $total += [decimal]$item }
    return $total
}
function Forecast-Case($s,[decimal]$rate,[bool]$steadyCycle=$false,[bool]$holdRatios=$false,[bool]$zeroNewDebt=$false) {
    $ledger=[System.Collections.Generic.List[object]]::new()
    $basket=[decimal]$s.Ticket
    $wholesale=13d
    $siteRent=0.125d
    $sitePay=0.237d
    $prior=$null
    $nols=0d
    $yearZeroCash=$openingCash-$excess-$assignedDividend
    $workingDebt=$fundedDebt
    $maxCheck=0d
    $discount=1d
    $visiblePV=0d
    for ($index=0; $index -lt 10; $index++) {
        $yr=$index+1
        $pace=[decimal]$index/9d
        $shops=[decimal]$s.Shops[$index]
        $partners=[decimal]$s.Partners[$index]
        $franchisees=[decimal]$s.Fran[$index]
        $previousSites=@(380d,180d,123d)
        if ($prior) { $previousSites=@($prior.Shops,$prior.Partners,$prior.Franchisees) }
        $newSites=@(
            [math]::Max(0d,$shops-$previousSites[0]),
            [math]::Max(0d,$partners-$previousSites[1]),
            [math]::Max(0d,$franchisees-$previousSites[2])
        )
        $dtc=$shops*$s.VisitsK[$index]*$s.Conversion[$index]*$basket/1000d+$s.Web[$index]
        $commercial=$partners*$s.ReorderUnits[$index]*$wholesale/1000000d+0.035d*$newSites[1]+$s.WholesaleOther[$index]
        $franchise=$franchisees*(0.05d*$s.FranSales[$index]+0.016d)+0.02d*$newSites[2]
        $landedRate=$s.LandedFrom+$pace*($s.LandedTo-$s.LandedFrom)
        if ($yr -eq 4) {
            $dtc*=1d-$p.Trough
            $commercial*=1d-$p.Trough
            $franchise*=1d-$p.Trough
            $landedRate+=0.01d
        }
        $sales=$dtc+$commercial+$franchise
        $directRate=$s.DirectFrom+$pace*($s.DirectTo-$s.DirectFrom)
        $commercialRate=$s.CommercialFrom+$pace*($s.CommercialTo-$s.CommercialFrom)
        $franchiseRate=$s.FranFrom+$pace*($s.FranTo-$s.FranFrom)
        $fixedRent=$shops*$siteRent
        $wages=$shops*$sitePay*(1d+$pace*($s.LaborScale-1d))
        $variableRate=$landedRate+0.03d+0.018d+$directRate
        $overhead=[decimal]$s.HQ[$index]
        $landed=$landedRate*$dtc
        $commercialCosts=$commercialRate*$commercial
        $franchiseCosts=$franchiseRate*$franchise
        $ebit=$dtc*(1d-$variableRate)+$commercial-$commercialCosts+$franchise-$franchiseCosts-$fixedRent-$wages-$overhead
        $capex=$dtc*$p.Maintenance+0.015d*$sales+0.46d*$newSites[0]
        if ($yr -eq 4) { $capex*=0.88d }
        $da=$p.DAratio*$sales
        $film=0.28d+0.003d*$commercial

        if ($yr -eq 1) {
            $oldTail=$q.Fraction
            $newTailRevenue=0.28d*$dtc+0.26d*$commercial+0.28d*$franchise
            $newTailEbit=0.28d*$dtc*(1d-$variableRate)+0.26d*($commercial-$commercialCosts)+
                0.28d*($franchise-$franchiseCosts)-$fixedRent/4d-0.27d*$wages-$overhead/4d
            $landed+=$oldTail*($q.Retail*$q.LandedRate-0.28d*$landed)
            $commercialCosts+=$oldTail*($q.Commercial*$q.CommercialCost-0.26d*$commercialCosts)
            $franchiseCosts+=$oldTail*($q.Franchise*$q.FranchiseCost-0.28d*$franchiseCosts)
            $dtc+=$oldTail*($q.Retail-0.28d*$dtc)
            $commercial+=$oldTail*($q.Commercial-0.26d*$commercial)
            $franchise+=$oldTail*($q.Franchise-0.28d*$franchise)
            $sales+=$oldTail*($q.Retail+$q.Commercial+$q.Franchise-$newTailRevenue)
            $ebit+=$oldTail*($q.EBIT-$newTailEbit)
            $da+=$oldTail*($q.DA-$da/4d)
            $capex+=$oldTail*($q.Capex-$capex/4d)
        }

        $inventoryCost=$landed+0.81d*$commercialCosts+0.93d*$franchiseCosts
        $weeksProxy=$p.InventoryOpening+$pace*($s.InventoryTo-$p.InventoryOpening)
        $inventory=$inventoryCost*$weeksProxy
        if ($yr -eq 4) { $inventory+=5d }
        $ar=$dtc*0.012d+$commercial*0.26d+$franchise*0.22d
        $otherCurrent=0.025d*$sales
        $ap=0.105d*$inventoryCost
        $accrual=0.038d*$sales
        $storedValue=0.029d*$dtc+0.008d*$commercial+0.0092d*$sales
        $wc=$inventory+$ar+$otherCurrent-$ap-$accrual-$storedValue
        $normalEbit=$ebit
        $normalCapex=$capex
        $normalWC=$wc

        # Adjust the P8–P10 margin/capital fade to the expected intensity of a mature cycle.
        # Retain the original annual revenue path and use matched revenue-weighted ratios.
        if ($steadyCycle -and $yr -ge 8) {
            $stressSales=(1d-$p.Trough)*$sales
            $stressMarkup=(1d-$p.Trough)*$dtc*0.01d
            $fixed=$fixedRent+$wages+$overhead
            $stressEbit=(1d-$p.Trough)*($ebit+$fixed)-$fixed-$stressMarkup
            $addedStoreBuild=0.46d*$newSites[0]
            $stressCapex=0.88d*((1d-$p.Trough)*($capex-$addedStoreBuild)+$addedStoreBuild)
            $stressWC=(1d-$p.Trough)*$wc+5d+$stressMarkup*($weeksProxy-0.105d)
            $cycleSales=(1d-$cycleFrequency)*$sales+$cycleFrequency*$stressSales
            $toCycle=[decimal]($yr-7)/3d
            $ebit=(1d-$toCycle)*$ebit+$toCycle*$sales*((1d-$cycleFrequency)*$ebit+$cycleFrequency*$stressEbit)/$cycleSales
            $capex=(1d-$toCycle)*$capex+$toCycle*$sales*((1d-$cycleFrequency)*$capex+$cycleFrequency*$stressCapex)/$cycleSales
            $wc=(1d-$toCycle)*$wc+$toCycle*$sales*((1d-$cycleFrequency)*$wc+$cycleFrequency*$stressWC)/$cycleSales
        }
        if ($holdRatios -and $yr -gt 7) {
            $fixedRatios=$ledger[6]
            $ebit=$fixedRatios.EBIT/$fixedRatios.Revenue*$sales
            $capex=$fixedRatios.Capex/$fixedRatios.Revenue*$sales
            $da=$fixedRatios.DA/$fixedRatios.Revenue*$sales
            $wc=$fixedRatios.NWC/$fixedRatios.Revenue*$sales
        }
        $inventory+=$wc-($inventory+$ar+$otherCurrent-$ap-$accrual-$storedValue)
        $deltaWC=$wc-$openingWC+$operatingCash-$yearZeroCash
        $oldPPE=$openingPPE
        $oldFilm=4d
        $oldEquity=$startingEquity-$assignedDividend
        if ($prior) {
            $deltaWC=$wc-$prior.NWC
            $oldPPE=$prior.PPE
            $oldFilm=$prior.FilmAssets
            $oldEquity=$prior.Equity
        }
        $pretax=$ebit-$fee-$workingDebt*0.07d
        $positiveTaxable=[math]::Max(0d,$pretax)
        $usedLoss=[math]::Min($nols,0.80d*$positiveTaxable)
        $tax=($positiveTaxable-$usedLoss)*$p.TaxRate
        $nols+=[math]::Max(0d,-$pretax)-$usedLoss
        $ni=$pretax-$tax
        $need=$capex-$da+$deltaWC+$film
        $netDraw=$need*$L
        if ($zeroNewDebt) { $netDraw=0d }
        $cashToOwners=$ni+$da-$capex-$deltaWC-$film+$netDraw
        $workingDebt+=$netDraw
        $ppe=$oldPPE+$capex-$da
        $filmAssets=$oldFilm+$film
        $lease=$leaseOpening*($shops/380d)*($siteRent/0.125d)
        $rou=$lease+$startingROU-$leaseOpening
        $assets=$operatingCash+$inventory+$ar+$otherCurrent+$ppe+$filmAssets+7.153d+0.805d+$rou
        $liabilities=$ap+$accrual+$storedValue+$lease+1.058d+$workingDebt
        $equity=$oldEquity+$ni-$cashToOwners
        $residual=$assets-$liabilities-$equity
        $maxCheck=[math]::Max($maxCheck,[math]::Abs($residual))
        if ([math]::Abs($residual) -gt 0.000000001d) { throw "Balance failure in P$yr" }
        if ([math]::Abs($sales-$dtc-$commercial-$franchise) -gt 0.000000001d) { throw "Revenue failure in P$yr" }
        $discount*=1d+$rate
        $present=$cashToOwners/$discount
        $visiblePV+=$present
        $prior=[pscustomobject]@{
            P=$yr; Shops=$shops; Partners=$partners; Franchisees=$franchisees
            Retail=$dtc; Commercial=$commercial; Franchise=$franchise; Revenue=$sales; EBIT=$ebit
            Pretax=$pretax; Tax=$tax; NetIncome=$ni; DA=$da; Capex=$capex; DeltaWC=$deltaWC; Film=$film
            Borrow=$netDraw; Owner=$cashToOwners; PV=$present; Cash=$operatingCash; Inventory=$inventory
            Receivables=$ar; OtherCurrent=$otherCurrent; AP=$ap; Accrual=$accrual; StoredValue=$storedValue
            NWC=$wc; PPE=$ppe; Lease=$lease; ROU=$rou; FilmAssets=$filmAssets
            Assets=$assets; Liabilities=$liabilities; Equity=$equity; Check=$residual
            UnfadedEBIT=$normalEbit; UnfadedCapex=$normalCapex; UnfadedNWC=$normalWC
        }
        $ledger.Add($prior)
        $siteRent*=1d+$p.RentInflation
        $sitePay*=1d+$p.LaborInflation
        $basket*=1d+$p.BasketGrowth
        $wholesale*=1.018d
    }
    $toNext=1d+$permGrowth
    $R=$rate
    if ($s.Moat) { $R=$MoatReturn }
    $terminalRevenue=$prior.Revenue*$toNext
    $terminalEbit=$prior.EBIT*$toNext
    $afterTaxFactor=1d-$p.TaxRate
    $nopat=$terminalEbit*$afterTaxFactor
    $terminalNI=($terminalEbit-$fee*$toNext-$workingDebt*0.07d)*$afterTaxFactor
    $reinvestment=$permGrowth*$nopat/$R
    $terminalDebt=$L*$reinvestment
    if ($zeroNewDebt) { $terminalDebt=0d }
    $terminalOwner=$terminalNI-$reinvestment+$terminalDebt
    $terminalValue=$terminalOwner/($rate-$permGrowth)
    $terminalPV=$terminalValue/$discount
    $unfloored=($visiblePV+$terminalPV+$excess)/$shares
    return [pscustomobject]@{
        Rows=$ledger; Unfloored=$unfloored; Value=[math]::Max(0d,$unfloored); ExplicitPV=$visiblePV; TerminalPV=$terminalPV
        R=$R; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; NOPAT=$nopat; TerminalNI=$terminalNI
        Investment=$reinvestment; TerminalOwner=$terminalOwner; Terminal=$terminalValue; MaxCheck=$maxCheck
    }
}
function Rebuild-Distress([decimal]$rate,[bool]$zeroNewDebt=$false) {
    $recoveries=$bad.Cash+$bad.Inventory*$distressInventoryRecovery+$bad.AR*$bad.ARRecovery+
        $bad.OtherCurrent*$bad.OtherCurrentRecovery+$bad.PPE*$bad.PPERecovery+$p.DistressBrand
    $claims=$bad.SeniorDraw+$bad.TradeEtc+$bad.Leases+$bad.WindDown
    if ($zeroNewDebt) { $recoveries-=$bad.SeniorDraw; $claims-=$bad.SeniorDraw }
    $factor=1d
    for ($m=0; $m -lt $bad.Period; $m++) { $factor*=1d+$rate }
    return [pscustomobject]@{
        Recoveries=$recoveries; Claims=$claims; Unfloored=($recoveries-$claims)/$factor/$shares
        Value=[math]::Max(0d,($recoveries-$claims)/$factor/$shares)
    }
}

if (121d/(1.10d*1.10d) -ne 100d) { throw 'Known-decimal check failed' }
$sumProbability=0d
$mode='baseline'
if ($DeclaredDividend) { $mode='dividend' }
if ($TerminalCycle) { $mode='revised' }
$ce=$TerminalCycle.IsPresent
$result=@(
    foreach ($key in $sDefs.Keys) {
        $s=$sDefs[$key]
        $x=Forecast-Case $s $requiredReturn $ce
        if ($Export) { $x.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-$mode-$key.csv") }
        $y=$x.Rows[9]
        [pscustomobject]@{
            ID=$key; Name=$s.Name; Probability=$s.Probability; Value=$x.Value; Unfloored=$x.Unfloored
            P1=$x.Rows[0].Revenue; P5=$x.Rows[4].Revenue; P10=$y.Revenue; EBIT10=$y.EBIT
            Margin10=$y.EBIT/$y.Revenue; Capex10=$y.Capex; NWC10=$y.NWC; R=$x.R; NOPAT=$x.NOPAT
            TerminalRevenue=$x.TerminalRevenue; TerminalNI=$x.TerminalNI; TerminalInvestment=$x.Investment
            TerminalOwner=$x.TerminalOwner; Terminal=$x.Terminal; ExplicitPV=$x.ExplicitPV; TerminalPV=$x.TerminalPV; BalanceCheck=$x.MaxCheck
            Down100=(Forecast-Case $s ($requiredReturn-0.01d) $ce).Value
            Up100=(Forecast-Case $s ($requiredReturn+0.01d) $ce).Value
            NoNewDebt=(Forecast-Case $s $requiredReturn $ce $false $true).Value
            PreFade=(Forecast-Case $s $requiredReturn $ce $true).Value
        }
    }
    $d=Rebuild-Distress $requiredReturn
    [pscustomobject]@{
        ID='D'; Name='Financial Restructuring'; Probability=$bad.Probability
        Value=$d.Value; Unfloored=$d.Unfloored; Down100=(Rebuild-Distress ($requiredReturn-0.01d)).Value
        Up100=(Rebuild-Distress ($requiredReturn+0.01d)).Value; NoNewDebt=(Rebuild-Distress $requiredReturn $true).Value; PreFade=$d.Value
    }
)
$weighted=0d
$weightedRounded=0d
foreach ($row in $result) {
    $sumProbability+=$row.Probability
    $weighted+=$row.Value*$row.Probability
    $weightedRounded+=[decimal]::Round($row.Value,2)*$row.Probability
}
if ([math]::Abs($sumProbability-1d) -gt 0.000000001d) { throw 'Probability total' }
if ($Export) { $result | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-$mode-values.csv") }
"Mode=$mode r=$requiredReturn shares=$shares openingEquity=$startingEquity NWC=$openingWC cash=$openingCash assignedDividend=$assignedDividend excess=$excess L=$L"
"Distress recoveries=$($d.Recoveries) claims=$($d.Claims) unfloored=$($d.Unfloored)"
$result | Format-List
"Probability sum=$sumProbability. Weighted from raw=$weighted. Weighted from printed=$weightedRounded."



