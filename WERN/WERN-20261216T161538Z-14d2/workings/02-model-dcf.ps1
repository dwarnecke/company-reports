param(
    [string]$Assumption,
    [decimal]$Figure,
    [ValidateSet('Base','LowRate','HighRate','NoBorrow','HoldRatios')][string]$Mode = 'Base',
    [string]$InputFile = "$PSScriptRoot/02-model-inputs.ps1",
    [switch]$Schedules,
    [switch]$Screen,
    [switch]$Export
)
$ErrorActionPreference = 'Stop'
. $InputFile

if (([decimal]100 / ([decimal]1.1 * [decimal]1.1)) -ne ([decimal]100 / [decimal]1.21)) {
    throw 'Decimal discount check failed.'
}

function Read-Setting([hashtable]$settings, [string]$key) {
    if ($settings.ContainsKey($key)) { return [decimal]$settings[$key] }
    return [decimal]($bounds | Where-Object { $_.Key -eq $key }).Base
}

function Get-DiscountFactor([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($year = 1; $year -le $years; $year++) { $factor *= 1 + $rate }
    return $factor
}

function Get-SegmentRevenue($d, $dp, $w, $wm, $wp, $loads, $yield, $other, $surcharge, [decimal]$periodWeeks) {
    $ded = [decimal]$d * [decimal]$dp * $periodWeeks / 1000000
    $one = [decimal]$w * [decimal]$wm * [decimal]$wp * $periodWeeks / 1000000
    $fuel = ($ded + $one) * [decimal]$surcharge
    $log = [decimal]$loads * [decimal]$yield
    [pscustomobject]@{Dedicated=$ded; OneWay=$one; Fuel=$fuel; Logistics=$log; Other=[decimal]$other; Revenue=$ded+$one+$fuel+$log+[decimal]$other}
}

# Starting capital uses filed September values. The asset and liability split reconciles to GAAP.
$grossNwc = $priorReceivable + $priorOtherCurrentAssets - ($priorOtherCurrentLiabilities - $priorECM - $priorEarnout - $hedgeLiability)
$staticOperatingNet = $priorAssets - ($priorCash + $priorReceivable + $priorOtherCurrentAssets + $priorFleet + $priorLeaseAsset + $mlsiBook + $otherNonOperatingBook + $hedgeAsset) - $priorLongOperating - $priorLongTax
$recordedOperatingNwc = $minCash + $grossNwc - $priorOperatingFunding
$recordedOperatingCapital = $priorFleet + $recordedOperatingNwc + $staticOperatingNet + $priorLeaseAsset - $priorLeaseLiability
$financeClaims = $priorECM + $priorEarnout
$netHedgeBook = $hedgeAsset - $hedgeLiability
if ([math]::Abs($recordedOperatingCapital - ($priorEquity+$priorFinanceDebt+$financeClaims-$mlsiBook-$otherNonOperatingBook-$netHedgeBook)) -gt [decimal]0.01) {
    throw 'Filed balance sheet did not reconcile.'
}
$debtShare = $priorFinanceDebt / $recordedOperatingCapital

# Q4 forecast is an explicit stub. Allocate 77/92 operating days to the pre-valuation bridge.
$precedingDays = [decimal]($valueDate - ([datetime]'2026-09-30')).Days
$periodOneStub = ([decimal]92-$precedingDays) / 92
$beforeValuation = 1 - $periodOneStub
$periodOneFrom2027 = 1 - ([decimal]15 / 365)
$q4Revenue = Get-SegmentRevenue $q4.D $q4.DP $q4.W $q4.WM $q4.WP $q4.Loads $q4.Yield $q4.Other $q4.Surcharge 13
$preCapex = $remainingCashCapex2026 * $elapsedQ4CapexFraction
$preNwc = [decimal]$q4.WC * $beforeValuation
$preDA = [decimal]$q4.DA * $beforeValuation
$preOpCreditCost = $priorOperatingFunding * $fundingRate * $precedingDays / 365
$preInterest = ($newRevolver+$priorFinanceDebt-428) * $nominalInterestRate1 * $precedingDays / 365
$preEarnings = [decimal]$q4.EBIT * $beforeValuation - $preInterest - $preOpCreditCost
$preTax = [math]::Max([decimal]0,$preEarnings * $taxRate)
$preNetIncome = $preEarnings - $preTax
$paidDividend = $octDividend * [decimal]59.977156
$stubCashBeforeDraw = $priorCash + ($newRevolver-$revolverPayoff) + $preNetIncome + $preDA - $preCapex - $preNwc - $stubFinanceLeasePay - $paidDividend
$stubDraw = [math]::Max([decimal]0,$minCash-$stubCashBeforeDraw)
$cashOpening = $stubCashBeforeDraw + $stubDraw
$financialDebtOpening = $priorFinanceDebt + ($newRevolver-428) - $stubFinanceLeasePay + $stubDraw
$fleetOpening = $priorFleet+$preCapex-$preDA
$workingOpening = $grossNwc + $preNwc - $priorOperatingFunding + $minCash
$equityOpening = $priorEquity+$preNetIncome-$paidDividend-($revolverPayoff-428)
$operatingLeaseNet = $priorLeaseAsset-$priorLeaseLiability
$openingCheck = $fleetOpening + $workingOpening + $staticOperatingNet + $operatingLeaseNet + $mlsiBook + $otherNonOperatingBook + $netHedgeBook + ($cashOpening-$minCash) - $financialDebtOpening - $financeClaims - $equityOpening
if ([math]::Abs($openingCheck) -gt [decimal]0.01) { throw "Opening bridge imbalance $openingCheck" }

function Invoke-Path([string]$id, [hashtable]$settings, [string]$variant) {
    $path = $paths[$id]
    $discount = $treasury+$equityPremium
    if ($variant -eq 'LowRate') { $discount -= [decimal]0.01 }
    if ($variant -eq 'HighRate') { $discount += [decimal]0.01 }
    $g = Read-Setting $settings 'Growth'
    $tax = Read-Setting $settings 'Tax'
    $excess = $mlsiEquityValue + $otherNonOperatingValue - $investmentTax + ($cashOpening-$minCash) + (Read-Setting $settings 'Excess')
    if ($discount -le $g) { throw 'Terminal discount spread is zero or negative.' }

    if ($id -eq 'E') {
        $receipts = $priorFleet * (Read-Setting $settings 'DistressEquipment') + $priorReceivable*$recoveryReceivables + $minCash + ($mlsiBook+$otherNonOperatingBook)*$recoveryInvestments + [decimal]20
        $obligations = $debtAtFailure+$priorOperatingFunding+$claimsAtFailure+$leaseAndEmployees+$tradeAndOtherPriority+$windDown+$priorEarnout+$priorECM
        $net = $receipts-$obligations
        $pv = $net/(Get-DiscountFactor $discount $closureYear)
        return [pscustomobject]@{ID=$id; Name=$path.Name; Prob=[decimal]$path.Prob; PVPeriods=0; PVTerminal=0; Excess=0; Raw=$pv/$shares; Value=[math]::Max([decimal]0,$pv/$shares); Schedule=@(); Receipts=$receipts; Obligations=$obligations; Recovery=$net; R=$null; Terminal=$null }
    }

    $loan = $financialDebtOpening
    $opCredit = $firstQuarterBorrowingBase
    $fleet = $fleetOpening
    $nwc = $workingOpening
    $otherOperating = $staticOperatingNet
    $equity = $equityOpening
    $claims = $financeClaims
    $creditStock = $openingCredits
    $lossStock = [decimal]0
    $pvPeriods = [decimal]0
    $df = [decimal]1
    $rows = New-Object System.Collections.Generic.List[object]
    $dedWageFactor = [decimal]1
    $otherCostFactor = [decimal]1
    $initialReportedSales = [decimal]3632.354
    $lastRevenue = $initialReportedSales

    for ($p = 1; $p -le $forecastYears; $p++) {
        $i = $p-1
        $phase = [math]::Min([decimal]1,[decimal]$i/6)
        $wageGrowth = (Read-Setting $settings 'Wage')+[decimal]$nearTermWagePremium[$i]
        $unitDedicated = [decimal]$path.DP[$i]*(1+$phase*(Read-Setting $settings 'DedYield'))
        $unitOneWay = [decimal]$path.WP[$i]*(1+$phase*(Read-Setting $settings 'OneYield'))
        $segments = Get-SegmentRevenue $path.D[$i] $unitDedicated $path.W[$i] $path.WM[$i] $unitOneWay $path.Loads[$i] $path.Yield[$i] $path.Other[$i] $surchargeRates[$i] $weeks
        $linehaul = $segments.Dedicated+$segments.OneWay
        $dedWeeks = [decimal]$path.D[$i]*$weeks/1000000
        $oneWeeks = [decimal]$path.W[$i]*$weeks/1000000
        $driver = ($dedDriver*$dedWeeks+$oneDriver*$oneWeeks)*$dedWageFactor
        $maintenance = ($dedMaintenance*$dedWeeks+$oneMaintenance*$oneWeeks)*$otherCostFactor
        $insurance = ($dedClaims*$dedWeeks+$oneClaims*$oneWeeks)*$otherCostFactor*(1+$phase*(Read-Setting $settings 'Claims'))
        $rent = ($dedRent*$dedWeeks+$oneRent*$oneWeeks)*$otherCostFactor
        $otherFleetCost = ($dedTaxOverhead*$dedWeeks+$oneTaxOverhead*$oneWeeks)*$otherCostFactor
        $fleetEfficiency = ([decimal]$path.DProductivity[$i]+$phase*(Read-Setting $settings 'DedEconomics'))*$dedWeeks + [decimal]$path.WProductivity[$i]*$oneWeeks
        $netFuel = [decimal]$unrecoveredFuelRate[$i]*$linehaul
        $bought = $segments.Logistics*([decimal]$path.Bought[$i]-$phase*(Read-Setting $settings 'LogSpread'))
        $logOtherCost = $segments.Logistics*($logLabor+$logOther+[decimal]0.001*$phase)
        $overhead = $corporateLossRate*$segments.Revenue
        $sbc = $sbcRate*$segments.Revenue
        $stubCosts = [decimal]0
        $growthAssets = [decimal]$path.GrowthEquip[$i]*$growthUnitCapex
        $replacementMix = 1+$phase*([decimal]$replacementFactors[$id]-1)
        $replacement = ([decimal]$path.D[$i]+[decimal]$path.W[$i])*[decimal]$replacementPerTractor[$i]*$replacementMix
        $replacement += $segments.Revenue*$phase*(Read-Setting $settings 'Capex')
        $baseCapex = $replacement+$growthAssets
        $leaseInvestment = $financeLeaseNewShare*$baseCapex
        $cashCapex = $baseCapex-$leaseInvestment
        $acq = [decimal]$path.Acquired[$i]*(Read-Setting $settings 'AcqCost')
        $acqFixed = $acq*$acquisitionFixedShare
        $acqOther = $acq*(1-$acquisitionNwcShare)-$acqFixed
        $dayRatio = [decimal]0.135 + ([decimal]0.007*(1-$phase))
        $nwcRatio = (Read-Setting $settings 'WorkingCapital') + ([decimal]0.026*(1-$phase))
        $receivable = $segments.Revenue*$dayRatio
        $opCreditsEnd = [math]::Min($operatingFundingLimit,$receivable*$operatingFundingArFraction)
        if ($variant -eq 'NoBorrow') { $opCreditsEnd = [math]::Min($opCredit,$opCreditsEnd) }
        $nwcEnd = $minCash+$nwcRatio*$segments.Revenue-$opCreditsEnd
        $daRatio = [decimal]$path.DATarget+([decimal]0.004*(1-$phase))+$phase*(Read-Setting $settings 'DandA')
        if ($p -eq 1) { $da = $startingDA } else { $da = $segments.Revenue*$daRatio }
        $carrierCostExDA = $driver+$maintenance+$insurance+$rent+$otherFleetCost+$netFuel-$fleetEfficiency
        $ebit = $linehaul+$segments.Logistics-$carrierCostExDA-$bought-$logOtherCost-$overhead-$sbc-$da-($acq*$acqIntegrationShare)
        if ($p -eq 1) {
            $fullYearScale = $periodOneFrom2027
            $segments.Dedicated = $segments.Dedicated*$fullYearScale+$q4Revenue.Dedicated*$periodOneStub
            $segments.OneWay = $segments.OneWay*$fullYearScale+$q4Revenue.OneWay*$periodOneStub
            $segments.Fuel = $segments.Fuel*$fullYearScale+$q4Revenue.Fuel*$periodOneStub
            $segments.Logistics = $segments.Logistics*$fullYearScale+$q4Revenue.Logistics*$periodOneStub
            $segments.Other = $segments.Other*$fullYearScale+$q4Revenue.Other*$periodOneStub
            $segments.Revenue = $segments.Dedicated+$segments.OneWay+$segments.Fuel+$segments.Logistics+$segments.Other
            $da = $da*$fullYearScale+[decimal]$q4.DA*$periodOneStub
            $ebit = $ebit*$fullYearScale+[decimal]$q4.EBIT*$periodOneStub
            $leaseInvestment *= $fullYearScale
            $cashCapex = $cashCapex*$fullYearScale+$remainingCashCapex2026-$preCapex
            $driver=[decimal]$driver*$fullYearScale
            $maintenance=[decimal]$maintenance*$fullYearScale
            $insurance=[decimal]$insurance*$fullYearScale
            $rent=[decimal]$rent*$fullYearScale
            $otherFleetCost=[decimal]$otherFleetCost*$fullYearScale
            $netFuel=[decimal]$netFuel*$fullYearScale
            $fleetEfficiency=[decimal]$fleetEfficiency*$fullYearScale
            $bought=[decimal]$bought*$fullYearScale
            $logOtherCost=[decimal]$logOtherCost*$fullYearScale
            $overhead=[decimal]$overhead*$fullYearScale
            $stubSbc = $sbcRate*$q4Revenue.Revenue*$periodOneStub
            $sbc=[decimal]$sbc*$fullYearScale+$stubSbc
            $stubCosts = ($q4Revenue.Dedicated+$q4Revenue.OneWay+$q4Revenue.Logistics-[decimal]$q4.EBIT-[decimal]$q4.DA)*$periodOneStub-$stubSbc
        }
        $opFundCost = $opCredit*$fundingRate
        $allCapex = $cashCapex+$leaseInvestment
        if ($variant -eq 'HoldRatios' -and $p -gt $preFadeYear) {
            $anchor = $rows[$preFadeYear-1]
            $ebit = $segments.Revenue*$anchor.Margin
            $allCapex = $segments.Revenue*$anchor.Capex/$anchor.Revenue
            $da = $segments.Revenue*$anchor.DA/$anchor.Revenue
            $leaseInvestment = $allCapex*$financeLeaseNewShare
            $cashCapex = $allCapex-$leaseInvestment
            $nwcEnd = $segments.Revenue*$anchor.NWC/$anchor.Revenue
        }
        if ($variant -ne 'HoldRatios' -or $p -le $preFadeYear) {
            $costCheck = $segments.Dedicated+$segments.OneWay+$segments.Logistics-$driver-$maintenance-$insurance-$rent-$otherFleetCost+$fleetEfficiency-$netFuel-$bought-$logOtherCost-$overhead-$sbc-$da-$stubCosts-$acq*$acqIntegrationShare
            if ([math]::Abs($ebit-$costCheck) -gt [decimal]0.001) { throw "$id period $p income statement did not reconcile" }
        }
        if ($variant -eq 'NoBorrow') {
            # Buy the planned leased replacement assets for cash instead of originating finance leases.
            $cashCapex = $allCapex
            $leaseInvestment = [decimal]0
        }
        $changeNwc = $nwcEnd-$nwc
        $otherReinvestment = $acqFixed+$acqOther
        $investment = $allCapex-$da+$changeNwc+$otherReinvestment
        $borrow = $debtShare*$investment
        if ($variant -eq 'NoBorrow') { $borrow = [decimal]0 }
        if ($p -eq 1) { $rate = $nominalInterestRate1 } else { $rate = [decimal]$path.CreditSpread }
        $financialInterest = $loan*($rate+(Read-Setting $settings 'BorrowRate'))
        $ebitAfterOperatingFunding = $ebit-$opFundCost
        $pretax = $ebitAfterOperatingFunding-$financialInterest
        if ($pretax -le 0) { $lossStock -= $pretax; $taxes=[decimal]0; $creditUsed=[decimal]0 }
        else {
            $lossUsed = [math]::Min($lossStock,$pretax*[decimal]0.8)
            $lossStock -= $lossUsed
            $beforeCredits = ($pretax-$lossUsed)*$tax
            $creditUsed = [math]::Min($beforeCredits,[math]::Min($creditStock,$creditUse))
            $creditStock -= $creditUsed
            $taxes = $beforeCredits-$creditUsed
        }
        $ni = $pretax-$taxes
        $special = [decimal]0
        if ($p -eq 1) { $special += $priorEarnout }
        if ($p -eq 2) { $special += $priorECM }
        $ownerBeforeSpecial = $ni-$investment+$borrow
        $owner = $ownerBeforeSpecial-$special
        $df *= 1+$discount
        $pv = $owner/$df
        $pvPeriods += $pv

        # The balance sheet includes a cash sweep. Cash distributions and owner contributions
        # equal the model's owner flow, with SBC expensed and no new common shares outstanding.
        $fleet += $allCapex-$da+$acqFixed
        $otherOperating += $acqOther
        $nwc = $nwcEnd
        $opCredit = $opCreditsEnd
        $loan += $borrow
        $claims -= $special
        $equity += $ni-$owner
        $leaseGross = $priorLeaseAsset*$segments.Revenue/$initialReportedSales
        $leaseLiability = $leaseGross-$operatingLeaseNet
        $assetsNetOperatingLiabilities = $fleet+$nwc+$otherOperating+$leaseGross-$leaseLiability+$mlsiBook+$otherNonOperatingBook+$netHedgeBook+($cashOpening-$minCash)
        $residual = $assetsNetOperatingLiabilities-$loan-$claims-$equity
        if ([math]::Abs($residual) -gt [decimal]0.001) { throw "$id period $p balance sheet difference $residual" }
        $rows.Add([pscustomobject]@{
            ID=$id; P=$p; End=$valueDate.AddYears($p).ToString('yyyy-MM-dd'); DTractors=$path.D[$i]; DYield=$unitDedicated; OWTractors=$path.W[$i]; OWMiles=$path.WM[$i]; OWYield=$unitOneWay; LLoads=$path.Loads[$i]; LYield=$path.Yield[$i];
            Dedicated=$segments.Dedicated; OneWay=$segments.OneWay; Fuel=$segments.Fuel; Logistics=$segments.Logistics; Other=$segments.Other; Revenue=$segments.Revenue; Growth=$segments.Revenue/$lastRevenue-1;
            Driver=$driver; Maintenance=$maintenance; ClaimsCost=$insurance; Rent=$rent; OtherFleetCost=$otherFleetCost; Efficiency=$fleetEfficiency; FuelLeakage=$netFuel; PurchasedTransport=$bought; LogisticsExpense=$logOtherCost; Corporate=$overhead; SBC=$sbc; StubOperatingCosts=$stubCosts; IntegrationExpense=($acq*$acqIntegrationShare);
            EBIT=$ebit; Margin=$ebit/$segments.Revenue; OperatingFundingExpense=$opFundCost; AdjustedEBIT=$ebitAfterOperatingFunding; Interest=$financialInterest; Pretax=$pretax; Taxes=$taxes; CreditsUsed=$creditUsed; TaxLoss=$lossStock; NI=$ni;
            DA=$da; Capex=$allCapex; CashCapex=$cashCapex; LeaseInvestment=$leaseInvestment; NWCInvestment=$changeNwc; AcquisitionInvestment=$otherReinvestment; NetInvestment=$investment; Borrow=$borrow; OtherPayments=$special; OwnerBeforePayments=$ownerBeforeSpecial; Owner=$owner; PV=$pv;
            Cash=$minCash; TradeAR=$receivable; NWC=$nwc; OperatingFunding=$opCredit; Fleet=$fleet; OtherNetOperating=$otherOperating; LeaseROU=$leaseGross; OperatingLeaseLiability=$leaseLiability; FinancingDebt=$loan; FinancingClaims=$claims; Equity=$equity; BalanceError=$residual
        })
        $lastRevenue=$segments.Revenue
        $dedWageFactor *= 1+$wageGrowth
        $otherCostFactor *= 1+$annualOtherCostStep
    }
    $last = $rows[$forecastYears-1]
    if (-not $settings.Count -and $variant -eq 'Base') {
        foreach ($sizePoint in @(5,10)) {
            $knownSize = [decimal]$path["Size$sizePoint"]
            $forecastSize = $rows[$sizePoint-1].Revenue
            if ([math]::Abs($forecastSize/$knownSize-1) -gt [decimal]0.25) { throw "$id exceeds the research size threshold in period $sizePoint" }
        }
        if ([math]::Abs($last.Growth-$g) -gt [decimal]0.022) { throw "$id growth still exceeds the terminal convergence band" }
    }
    # No qualifying beyond-period-10 Werner moat in any path. R follows r in rate stresses.
    $return = $discount
    $termEBITReported = $last.EBIT*(1+$g)
    $termFunding = $opCredit*$fundingRate*(1+$g)
    $termEBIT = $termEBITReported-$termFunding
    $termNOPAT = $termEBIT*(1-$tax)
    $termInterest = $loan*([decimal]$path.CreditSpread+(Read-Setting $settings 'BorrowRate'))
    $termNI = ($termEBIT-$termInterest)*(1-$tax)
    $termInvest = $g/$return*$termNOPAT
    $termLoan = $debtShare*$termInvest
    if ($variant -eq 'NoBorrow') { $termLoan = [decimal]0 }
    $termOwner = $termNI-$termInvest+$termLoan
    $terminal = $termOwner/($discount-$g)
    $pvTerminal = $terminal/$df
    $raw = ($pvPeriods+$pvTerminal+$excess)/$shares
    [pscustomobject]@{ID=$id; Name=$path.Name; Prob=[decimal]$path.Prob; PVPeriods=$pvPeriods; PVTerminal=$pvTerminal; Excess=$excess; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Schedule=$rows; R=$return; Terminal=[pscustomobject]@{Revenue=$last.Revenue*(1+$g); EBIT=$termEBITReported; Funding=$termFunding; NOPAT=$termNOPAT; Interest=$termInterest; NetIncome=$termNI; NetInvestment=$termInvest; Borrow=$termLoan; Owner=$termOwner; TerminalValue=$terminal; PV=$pvTerminal; ReinvestRate=$g/$return}}
}

function Invoke-Portfolio([hashtable]$settings, [string]$variant) {
    foreach ($id in $paths.Keys) { Invoke-Path $id $settings $variant }
}

function Get-Weighted($portfolio) {
    $weighted = [decimal]0
    $probability = [decimal]0
    foreach ($item in $portfolio) { $weighted += $item.Prob*$item.Value; $probability += $item.Prob }
    if ($probability -ne [decimal]1) { throw 'Probability check failed.' }
    return $weighted
}

$settings = @{}
if ($Assumption) { $settings[$Assumption] = $Figure }
$portfolio = @(Invoke-Portfolio $settings $Mode)
$weighted = Get-Weighted $portfolio
'r={0:P4} L={1:P6} latest capital={2:N3} opening debt={3:N3} opening cash={4:N3} estimated revolver supplement={5:N3} opening net working assets={6:N3} opening net fleet={7:N3}' -f ($treasury+$equityPremium),$debtShare,$recordedOperatingCapital,$financialDebtOpening,$cashOpening,$stubDraw,$workingOpening,$fleetOpening
'Q4 bridge revenue {0:N3}, capex remaining at valuation {1:N3}, pre-valuation earnings after tax {2:N3}' -f $q4Revenue.Revenue,($remainingCashCapex2026-$preCapex),$preNetIncome
foreach ($item in $portfolio) {
    '{0} raw {1:N4} floor {2:N4} PV periods {3:N3} PV term {4:N3} excess {5:N3}' -f $item.ID,$item.Raw,$item.Value,$item.PVPeriods,$item.PVTerminal,$item.Excess
}
'Weighted {0:N5}' -f $weighted
if ($Schedules -or $Export) {
    $forecasts = foreach ($item in $portfolio) { $item.Schedule }
    $terminals = foreach ($item in $portfolio) {
        if ($item.Terminal) { $item.Terminal | Select-Object @{Name='ID';Expression={$item.ID}},* }
    }
    if ($Schedules) {
        $forecasts | Select-Object ID,P,Revenue,EBIT,NI,DA,Capex,NWCInvestment,AcquisitionInvestment,Borrow,OtherPayments,Owner,PV,FinancingDebt,Equity | Format-Table -AutoSize
        $terminals | Format-Table -AutoSize
        $portfolio | Where-Object ID -eq E | Select-Object Receipts,Obligations,Recovery | Format-Table -AutoSize
    }
    if ($Export) {
        $forecasts | Export-Csv -NoTypeInformation -Path "$PSScriptRoot/02-model-schedules.csv"
        $terminals | Export-Csv -NoTypeInformation -Path "$PSScriptRoot/02-model-terminal.csv"
        $portfolio | Select-Object ID,Name,Prob,PVPeriods,PVTerminal,Excess,Raw,Value,Receipts,Obligations,Recovery | Export-Csv -NoTypeInformation -Path "$PSScriptRoot/02-model-values.csv"
    }
}
if ($Screen) {
    $screens = foreach ($bound in $bounds) {
        $lowSettings = @{}; $lowSettings[$bound.Key] = [decimal]$bound.Low
        $highSettings = @{}; $highSettings[$bound.Key] = [decimal]$bound.High
        $atLow = Get-Weighted @(Invoke-Portfolio $lowSettings Base)
        $atHigh = Get-Weighted @(Invoke-Portfolio $highSettings Base)
        [pscustomobject]@{Key=$bound.Key; InputLow=$bound.Low; InputHigh=$bound.High; ValueLow=$atLow; ValueHigh=$atHigh; Swing=[math]::Abs($atHigh-$atLow); Up=$bound.Up; Down=$bound.Down}
    }
    $sensitivity = foreach ($variant in @('LowRate','HighRate','NoBorrow','HoldRatios')) {
        foreach ($entry in @(Invoke-Portfolio @{} $variant)) {
            [pscustomobject]@{ID=$entry.ID; Mode=$variant; Raw=$entry.Raw; Value=$entry.Value}
        }
    }
    $screens | Sort-Object Swing -Descending | Select-Object Key,InputLow,InputHigh,ValueLow,ValueHigh,Swing | Format-Table -AutoSize
    $sensitivity | Format-Table -AutoSize
    if ($Export) {
        $screens | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -Path "$PSScriptRoot/02-model-assumption-screen.csv"
        $sensitivity | Export-Csv -NoTypeInformation -Path "$PSScriptRoot/02-model-sensitivities.csv"
    }
}
