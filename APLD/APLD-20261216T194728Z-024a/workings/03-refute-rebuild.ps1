param([ValidateSet('All','Audit','Final')][string]$Mode='All')
$ErrorActionPreference = 'Stop'
# Reuse the written cash and operating assumptions only. This script executes no model routines.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$FiledSeriesG = 14750
$E1Stated = .061248d
$Restructuring = @{ LiveNOI=.73d; NOIx=8.4d; Unfinished=1.95d; LegacyCloud=.34d; Cash=.60d; Costs=.53d; Senior=8.65d; Year=3 }
$Corrections = [ordered]@{ F1='PreferredCount'; F2='PreferredCash'; F3='MacRateDates'; F4='ReserveInterest'; F5='DebtCouponReset'; F11='RecurringRefresh' }
$EarlyReserveYield=.04d
$MatureReserveYield=.035d
$NewPlantRecurringRefresh=.006d

function Product([decimal]$Multiplier,[int]$Times) {
    [decimal]$result=1
    foreach ($unused in [System.Linq.Enumerable]::Range(0,$Times)) { $result *= $Multiplier }
    $result
}

function DaysIn([datetime]$From,[datetime]$To,[datetime]$WindowStart,[datetime]$WindowEnd) {
    if ($From -lt $WindowStart) { $From=$WindowStart }
    if ($To -gt $WindowEnd) { $To=$WindowEnd }
    [math]::Max(0,($To-$From).Days)
}

function Stage([string]$Group,[decimal]$Capacity,[datetime]$Date,[decimal]$Rent,[decimal]$Step,[decimal]$Cost,[int]$Years,[datetime]$Failure) {
    $start=$Date.AddMonths(-22); $mid=$Date.AddMonths(-10)
    if ($Group -eq 'Relet') { $start=$Date.AddMonths(-10); $mid=$Date.AddMonths(-4) }
    [pscustomobject]@{ Group=$Group; Capacity=$Capacity; Date=$Date; Rent=$Rent; Step=$Step; Cost=$Cost; Years=$Years; Failure=$Failure; Start=$start; Mid=$mid }
}

function CapacityPlan([string]$Id) {
    $noFailure=[datetime]'2099-01-01'
    $plan=$Plans[$Id]
    $annuity=@{}
    foreach ($length in 15,18) {
        [decimal]$sum=0
        [decimal]$installment=1
        for($n=0;$n -lt $length;$n++){ $sum+=$installment; $installment*=1+$SignedEscalator }
        $annuity[$length]=$sum
    }
    [decimal]$endMW=0
    foreach ($site in $SignedSites) {
        $group=$site[0]; $date=[datetime]$site[2]; $length=[int]$site[5]
        $failure=$noFailure
        if ($Id -eq 'D' -and $group -eq 'PF1') { $failure=$PF1CreditBreak }
        if ($Id -eq 'F' -and $group -eq 'DF1') { $failure=$DF1FailDate }
        if ($failure -eq $noFailure) { $endMW += $site[1] }
        [decimal]$rent=[decimal]$site[4]/[decimal]$site[3]/$annuity[$length]
        Stage $group $site[1] $date $rent $SignedEscalator $Base.BuildCost $length $failure
    }
    if ($Id -eq 'D') {
        foreach ($site in $RecoveredPF1) {
            $endMW+=$site[0]
            Stage 'Relet' $site[0] ([datetime]$site[1]) $plan.MarketRent $NewEscalator ($Base.BuildCost*.27d) 12 $noFailure
        }
    }
    foreach ($site in $plan.Extra) {
        $date=[datetime]$site[1]
        $inflate=Product 1.02d ($date.Year-2029)
        $endMW+=$site[0]
        Stage 'Expansion' $site[0] $date ($plan.MarketRent*$inflate) $NewEscalator ($Base.BuildCost*$inflate) 15 $noFailure
    }
    if ($Id -ne 'C') {
        foreach ($year in 2037,2038) {
            $inflate=Product 1.02d ($year-2029)
            Stage 'Pipeline' ($endMW*.014d) ([datetime]"$year-06-01") ($plan.MarketRent*$inflate) $NewEscalator ($Base.BuildCost*$inflate) 15 $noFailure
        }
    }
}

function BuiltThrough($Phase,[datetime]$Date) {
    if ($Date -le $Phase.Start) { return 0d }
    if ($Date -ge $Phase.Date) { return 1d }
    if ($Date -le $Phase.Mid) { return .33d*($Date-$Phase.Start).Days/($Phase.Mid-$Phase.Start).Days }
    .33d+.67d*($Date-$Phase.Mid).Days/($Phase.Date-$Phase.Mid).Days
}

function Delivery($Phases,[datetime]$From,[datetime]$To,[int]$PeriodDays) {
    $total=@{ MW=0d; Rent=0d; TopRent=0d; Fit=0d; Build=0d; Stranded=0d }
    foreach ($phase in $Phases) {
        $eligibleEnd=$To
        if ($phase.Failure -lt $eligibleEnd) { $eligibleEnd=$phase.Failure }
        $operatingEnd=$phase.Date.AddYears($phase.Years)
        if ($operatingEnd -gt $eligibleEnd) { $operatingEnd=$eligibleEnd }
        $total.MW += $phase.Capacity*(DaysIn $From $To $phase.Date $operatingEnd)/$PeriodDays
        [decimal]$received=0
        [decimal]$unitRent=$phase.Rent
        for($age=0;$age -lt $phase.Years;$age++) {
            $yearOpen=$phase.Date.AddYears($age)
            if ($yearOpen -ge $operatingEnd) { break }
            $days=DaysIn $From $operatingEnd $yearOpen ($phase.Date.AddYears($age+1))
            $received += $phase.Capacity*$unitRent*$days/$PeriodDays
            $unitRent*=1+$phase.Step
        }
        $total.Rent += $received
        if ($phase.Group -like 'PF*' -or $phase.Group -eq 'Relet') { $total.TopRent += $received }
        $fromBuild=$From
        if ($fromBuild -gt $eligibleEnd) { $fromBuild=$eligibleEnd }
        $construction=$phase.Capacity*$phase.Cost*((BuiltThrough $phase $eligibleEnd)-(BuiltThrough $phase $fromBuild))
        $total.Build += $construction
        if ($phase.Failure -lt $phase.Date) { $total.Stranded += $construction }
        $fitStart=$phase.Date.AddMonths(-6)
        $total.Fit += $phase.Capacity*$FitOutPerMW*(DaysIn $From $eligibleEnd $fitStart $phase.Date)/($phase.Date-$fitStart).Days
    }
    $total
}

function MacAccrualFactor([datetime]$From,[datetime]$To) {
    # A day-weighted rate within each half-year preserves the existing semiannual convention.
    [decimal]$factor=1
    $cursor=$From
    for ($half=1;$half -le 2;$half++) {
        $stop=$From.AddMonths($half*6)
        if ($stop -gt $To) { $stop=$To }
        $zero=[datetime]'2025-10-07'; $first=[datetime]'2030-10-07'; $second=[datetime]'2031-10-07'
        $baseDays=DaysIn $cursor $stop $zero $first
        $stepDays=DaysIn $cursor $stop $first $second
        $highDays=DaysIn $cursor $stop $second ([datetime]'2035-10-07')
        $factor *= 1+(.1275d*$baseDays+.13625d*$stepDays+.145d*$highDays)/(2*($stop-$cursor).Days)
        $cursor=$stop
    }
    $factor-1
}

function NoteRolls([decimal]$Face,[decimal]$Coupon,[datetime]$First,[datetime]$Due,[datetime]$Starts,[decimal]$Amort,[decimal]$Step,[datetime]$Issued) {
    [decimal]$remaining=$Face
    $accrueFrom=$Starts
    for ($pay=$First; $pay -lt $Due; $pay=$pay.AddMonths(6)) {
        $numberOfSteps=0
        for ($anniversary=$Issued.AddYears(1); $anniversary -le $pay; $anniversary=$anniversary.AddYears(1)) {
            if ($anniversary -gt $First) { $numberOfSteps++ }
        }
        $fraction=[decimal]((($pay.Year-$accrueFrom.Year)*360 + ($pay.Month-$accrueFrom.Month)*30 + $pay.Day-$accrueFrom.Day))/360
        $portion=[math]::Min($remaining,$Face*($Amort+$Step*$numberOfSteps)*$fraction)
        $remaining-=$portion
        $accrueFrom=$pay
        [pscustomobject]@{ Date=$pay; Principal=$portion; Coupon=$Coupon }
    }
    [pscustomobject]@{ Date=$Due; Principal=$remaining; Coupon=$Coupon }
}

function OriginalRollPlan([string]$Id) {
    NoteRolls 2.350d .0925d ([datetime]'2027-12-15') ([datetime]'2030-12-15') ([datetime]'2027-06-15') .0775d 0d ([datetime]'2025-11-20')
    NoteRolls 2.150d .0675d ([datetime]'2027-09-15') ([datetime]'2031-03-15') ([datetime]'2027-05-01') .0425d .00375d ([datetime]'2026-03-10')
    NoteRolls 1.590d .0700d ([datetime]'2027-12-15') ([datetime]'2031-06-15') ([datetime]'2027-06-01') .0270d .005d ([datetime]'2026-06-16')
    if ($Id -ne 'F') { NoteRolls 1.489d .085d ([datetime]'2027-12-15') ([datetime]'2031-12-15') ([datetime]'2027-08-15') .0225d .005d ([datetime]'2026-12-11') }
    [pscustomobject]@{ Date=[datetime]'2030-06-01'; Principal=.450d; Coupon=.0275d }
    # Sub-scale bank and finance leases use approximate runoff within the near-term maturity window.
    [pscustomobject]@{ Date=[datetime]'2027-12-15'; Principal=.035d; Coupon=.073d }
    [pscustomobject]@{ Date=[datetime]'2028-12-15'; Principal=.065d; Coupon=.073d }
    [pscustomobject]@{ Date=[datetime]'2029-12-15'; Principal=.114552d; Coupon=.073d }
}

function Rebuild([string]$Id,[decimal]$Discount,[string[]]$Apply,[switch]$Freeze,[switch]$NoNewDebt) {
    $plan=$Plans[$Id]
    $pG=$NovemberTotalPreferredShares-$AugustE1Shares
    if ('PreferredCount' -in $Apply) { $pG=$FiledSeriesG }
    $capitalShares=$NovemberBasic+$AugustUnvestedRSU+$AugustUnvestedPSU+$AugustGrossWarrants+([decimal]$pG/34000000)
    $balanceE1=$AugustE1
    if ('PreferredCash' -in $Apply) { $balanceE1=$E1Stated }
    [decimal]$discountFactor=1
    if ($Id -eq 'E') {
        $gross=$Restructuring.LiveNOI*$Restructuring.NOIx+$Restructuring.Unfinished+$Restructuring.LegacyCloud+$Restructuring.Cash+$Excess
        $net=$gross-$Restructuring.Costs-$Restructuring.Senior-$MacPaidIn*$MacFloor-$balanceE1-[decimal]$pG/1000000
        $value=$net/(Product (1+$Discount) $Restructuring.Year)/$capitalShares
        return [pscustomobject]@{Id=$Id; Shares=$capitalShares; Raw=$value; Value=[math]::Max(0d,$value); Rows=@(); RecoveryNet=$net}
    }
    $phases=@(CapacityPlan $Id)
    $cash=$AugustCash+$NewNote*$NewNoteIssue+$ExternalCloudEquity+$CloudPreferred+$PostQuarterSeriesGGross-$PostQuarterSeriesGFees-$StubConstruction-$StubCloudCapex-$StubOperatingCashUse-$StubFeesAndLeases-$JVInitialLoan
    $property=$AugustPP+$AugustFinROU+$StubConstruction+$StubCloudCapex-$StubDepreciation
    $other=$JVInitialLoan+.20d; $wc=$OpenNWC
    $debt=$AugustFaceDebt+$AugustFinanceLeases-.013d+$NewNote
    $initialCouponAmount=2.35d*.0925d+2.15d*.0675d+1.59d*.07d+.45d*.0275d+(.181605d+.032947d)*.073d+$NewNote*.085d
    $interestBill=$initialCouponAmount
    $preferred=$AugustMac*(1+.1275d*107/365)
    $ordinary=$AugustOrdinaryNCI+$ExternalCloudEquity+$CloudPreferred
    $bookCommon=$cash+$property+$wc+$other-$debt-$preferred-$balanceE1-$ordinary
    $openAssets=$cash+$property+$wc+$other; $openCash=$cash; $openDebt=$debt
    $loss=$OpenNOL; $disallowed=$OpenDisallowedInterest
    $liquidReserve=$cash-$KeepOperatingCash
    $originalBalance=$debt; $priorGpu=7800d
    $refiCoupon=$initialCouponAmount/$debt
    $rollPlan=@()
    if ('DebtCouponReset' -in $Apply) { $rollPlan=@(OriginalRollPlan $Id) }
    [decimal]$pv=0
    $rows=[System.Collections.Generic.List[object]]::new()
    $stub1=Delivery $phases $VDate ([datetime]'2027-06-01') 365
    $stub2=Delivery $phases ([datetime]'2027-06-01') $VDate.AddYears(1) 365

    for($i=0;$i -lt 10;$i++) {
        $period=$i+1; $start=$VDate.AddYears($i); $end=$VDate.AddYears($period)
        $delivered=Delivery $phases $start $end ($end-$start).Days
        $rent=$delivered.Rent; $fit=$delivered.Fit; $build=$delivered.Build; $recovery=.18d*$rent
        $cloud=$CloudGPUCount[$i]*$CloudUtilization[$i]*8760*$CloudHourlyRate[$i]/1000000000
        $legacy=.00053d*$LegacyMW[$i]*(Product 1.015d $i)
        $revenue=$rent+$fit+$recovery+$cloud+$legacy
        $normalized=$revenue-$fit-$recovery
        $aging=[math]::Max(0d,([decimal]$period-7)/3)
        $idle=0d
        if ($Id -eq 'D' -and $i -in 2,3,4) { $idle=@(.08d,.105d,.055d)[$i-2] }
        if ($Id -eq 'F' -and $i -lt 3) { $idle=@(.06d,.065d,.03d)[$i] }
        $site=$rent*($Base.SiteCost+$plan.OpexAdd+$plan.LateOpex*$aging)
        $hpcCash=$rent-$site-$idle+$fit*$FitMargin
        $legacyCash=$legacy*(1-.63d-.055d-.025d*$aging)-.014d
        $cloudCash=$cloud*(.50d-.035d*$aging)-.064d
        $overhead=.085d+.032d*$rent+.01d*$cloud
        $sbc=$CorporateSBC[$i]+.012d*$normalized
        $grossPlant=$delivered.MW*$Base.BuildCost
        $dHpc=$grossPlant/$HpcLife; $dGpu=($CloudGPUCount[$i]+$priorGpu)*$CloudGPUCost/(2*$CloudLife)
        $dLegacy=.022d*$LegacyMW[$i]/286
        $da=$dHpc+$dGpu+$dLegacy
        $ebit=$hpcCash+$legacyCash+$cloudCash-$overhead-$sbc-$da
        $refresh=$FinalRefresh
        if ('RecurringRefresh' -in $Apply) { $refresh=$NewPlantRecurringRefresh }
        $hpcRecurringCapex=$grossPlant*($refresh+$LateRefreshStep*[math]::Max(0,$period-7))
        $capex=$build+$hpcRecurringCapex+.020d*$LegacyMW[$i]/286+$dGpu+($CloudGPUCount[$i]-$priorGpu)*$CloudGPUCost+.015d*$cloud
        $endWC=$RentWorkingFactor*$rent+$FitWorkingFactor*$fit+$CloudWorkingFactor*$cloud+.04d*$legacy-$ConstructionPayableFactor*$build
        if ($period -eq 7) { $preFade=@{ EBIT=$ebit/$revenue; DA=$da/$revenue; Capex=$capex/$revenue; WC=$endWC/$revenue} }
        if ($Freeze -and $period -gt 7) {
            $ebit=$revenue*$preFade.EBIT; $da=$revenue*$preFade.DA; $capex=$revenue*$preFade.Capex; $endWC=$revenue*$preFade.WC
        }
        $wcUse=$endWC-$wc
        $cashRelease=$liquidReserve*$FutureCashUse[$i]
        $principal=0d; $redemptionCash=0d; $retiredCoupon=0d
        $couponCash=$interestBill
        if ($Id -eq 'F') {
            $cashRelease=($liquidReserve-$NewNoteEscrow)*$FutureCashUse[$i]
            if ($i -eq 0) {
                $cashRelease+=$NewNoteEscrow
                $principal=$NewNote
                $redemptionCash=.989d*.95607d+.5d*.96607d
                $retiredCoupon=$NewNote*$NewNoteCoupon
                if ('DebtCouponReset' -in $Apply) {
                    $couponCash-=$retiredCoupon*($end-$DF1FailDate.AddDays(30)).Days/($end-$start).Days
                } else { $couponCash-=$retiredCoupon*.38d }
            }
        }
        $otherAssetUse=.004d*$rent
        $newSenior=$L*($capex-$da+$wcUse+$otherAssetUse-$cashRelease+$NewNoteEscrow*[int]($principal -gt 0)-$delivered.Stranded)
        if ($NoNewDebt) { $newSenior=0d }
        $reserveIncome=0d
        if ('ReserveInterest' -in $Apply) {
            $reserveYield=$MatureReserveYield
            if ($period -le 3) { $reserveYield=$EarlyReserveYield }
            $reserveIncome=($cash-$cashRelease/2)*$reserveYield
        }
        $allowed=[math]::Min($couponCash+$disallowed,[math]::Max(0d,.30d*($ebit+$da))+$reserveIncome)
        $disallowed+=$couponCash-$allowed
        $taxable=$ebit+$reserveIncome-$allowed
        $cashTaxPaid=$CashTaxFloor
        if ($taxable -gt 0d) { $used=[math]::Min($loss,.80d*$taxable); $loss-=$used; $cashTaxPaid=[math]::Max($cashTaxPaid,($taxable-$used)*$Tax) }
        else { $loss-=.40d*$taxable }
        $jv=$CloudRecovery[$i]
        $pik=$preferred*((1+$MacRate[$i]/2)*(1+$MacRate[$i]/2)-1)
        if ('MacRateDates' -in $Apply -and $period -le $MacExitYear) { $pik=$preferred*(MacAccrualFactor $start $end) }
        $takeout=0d; $buyout=0d; $e1Cash=0d
        if ($period -eq $MacExitYear) {
            $takeout=[math]::Max($MacPaidIn*$MacFloor,$preferred+$pik)
            $buyout=$plan.MacCommon
            $e1Cash=$balanceE1
        }
        $e1Dividend=.10d*$balanceE1
        if ('PreferredCash' -in $Apply) { $e1Dividend=.09d*$balanceE1 }
        $minority=.144d*(($cloudCash-$dGpu)*(1-$Tax)+$jv)
        if ($period -le $MacExitYear) {
            $topProj=($hpcCash-$dHpc)*$delivered.TopRent/[math]::Max(.01d,$rent)-.55d*$couponCash-$pik
            $minority+=$TopCoInvestorPct*[math]::Max(0d,$topProj)*(1-$Tax)
        }
        $minorityRetained=[math]::Min(0d,$minority)
        $income=$ebit-$couponCash+$reserveIncome+$jv-$cashTaxPaid-$pik-$e1Dividend-$minority
        $financing=$newSenior-$redemptionCash+$pik-$takeout-$e1Cash
        $otherUse=$otherAssetUse-$cashRelease-$minorityRetained+$buyout
        $owner=$income+$da-$capex-$wcUse-$otherUse+$financing
        $lossOfProperty=0d
        if ($Id -eq 'F' -and $period -eq 1) { $lossOfProperty=1.35d }
        if ($Id -eq 'D' -and $period -eq 3) { $lossOfProperty=.55d }
        $principalRolled=0d; $couponReset=0d
        if ('DebtCouponReset' -in $Apply) {
            foreach($event in $rollPlan) {
                if ($event.Date -ge $start -and $event.Date -lt $end) {
                    $principalRolled+=$event.Principal
                    $couponReset+=$event.Principal*($plan.Coupon-$event.Coupon)
                }
            }
        } else {
            $principalRolled=[math]::Min($originalBalance,$ExistingRefinanced[$i])
            $couponReset=$principalRolled*($plan.Coupon-$refiCoupon)
        }
        $originalBalance-=$principalRolled+$principal
        $interestBill+=$couponReset+$newSenior*$plan.Coupon-$retiredCoupon
        $debt+=$newSenior-$principal
        $cash-=$cashRelease; $property+=$capex-$da-$lossOfProperty
        $other+=$otherAssetUse
        $preferred+=$pik-$takeout; $balanceE1-=$e1Cash; $ordinary+=$minorityRetained
        $bookCommon+=$income-$owner-$lossOfProperty-$buyout+$principal-$redemptionCash
        $wc=$endWC
        $assets=$property+$cash+$wc+$other
        $sources=$debt+$preferred+$balanceE1+$ordinary+$bookCommon
        $error=$assets-$sources
        if ([math]::Abs($error) -gt .000000001d) { throw "Balance $Id P$period differs by $error" }
        $discountFactor*=1+$Discount
        $pv+=$owner/$discountFactor
        $rows.Add([pscustomobject][ordered]@{Id=$Id; P=$period; End=$end.ToString('yyyy-MM-dd'); MW=$delivered.MW; Rent=$rent; Fit=$fit; Recoveries=$recovery; Legacy=$legacy; Cloud=$cloud; Sales=$revenue; Normalized=$normalized; SBC=$sbc; EBIT=$ebit; SiteCost=$site; DandA=$da; Interest=$couponCash; ReserveIncome=$reserveIncome; CashTax=$cashTaxPaid; NICommon=$income; Capex=$capex; HPCRecurringCapex=$hpcRecurringCapex; WCInvestment=$wcUse; Other=$otherUse; Borrow=$financing; OCF=$owner; Cash=$cash; Property=$property; WorkingCapital=$wc; OtherAssets=$other; Assets=$assets; Debt=$debt; PrefAndNCI=$preferred+$balanceE1+$ordinary; CommonBook=$bookCommon; Sources=$sources; BalanceError=$error; PIK=$pik; PrefExit=$takeout; Refi=$principalRolled; JV=$jv; CloudCash=$cloudCash; CloudDA=$dGpu})
        $priorGpu=$CloudGPUCount[$i]
    }
    if ('DebtCouponReset' -in $Apply -and [math]::Abs($originalBalance) -gt .000000001d) { throw "Original debt left unaccounted for in $Id" }
    $last=$rows[9]; $g=$Base.TerminalGrowth
    $terminalEbit=$last.EBIT*(1+$g)
    $terminalNOPAT=$terminalEbit*(1-$Tax)
    $investment=$g/$Discount*$terminalNOPAT
    $terminalReserve=0d
    if ('ReserveInterest' -in $Apply) { $terminalReserve=$last.ReserveIncome*(1+$g) }
    $taxableTerminal=$terminalEbit+$terminalReserve-[math]::Min($interestBill,.30d*($terminalEbit+$last.DandA*(1+$g))+$terminalReserve)
    $terminalTax=[math]::Max($CashTaxFloor,$taxableTerminal*$Tax)
    $terminalMinority=.144d*(($last.CloudCash-$last.CloudDA)*(1-$Tax)+$last.JV)*(1+$g)
    $terminalCommon=$terminalEbit-$interestBill+$terminalReserve-$terminalTax+$last.JV*(1+$g)-$terminalMinority
    $termDebt=$L*$investment
    if ($NoNewDebt) { $termDebt=0d }
    $terminalOwner=$terminalCommon-$investment+$termDebt
    $termPV=$terminalOwner/($Discount-$g)/$discountFactor
    $raw=($pv+$termPV+$Excess)/$capitalShares
    [pscustomobject]@{Id=$Id; Shares=$capitalShares; Raw=$raw; Value=[math]::Max(0d,$raw); Rows=$rows.ToArray(); CashOpen=$openCash; DebtOpen=$openDebt; OpenAssets=$openAssets; R=$Discount; G=$g; NOPAT=$terminalNOPAT; TerminalInvestment=$investment; TerminalNI=$terminalCommon; TerminalInterest=$interestBill; TerminalOCF=$terminalOwner; PVExplicit=$pv; PVTerminal=$termPV; Stub1Rent=$stub1.Rent; Stub2Rent=$stub2.Rent; Stub1Fit=$stub1.Fit; Stub2Fit=$stub2.Fit}
}

if ((Product 1.10d 2) -ne 1.21d -or 121d/(Product 1.10d 2) -ne 100d) { throw 'Decimal discount check failed' }
$rate=$Treasury+$ERP
$pSum=0d
foreach($id in $Plans.Keys) { $pSum+=$Plans[$id].Probability }
if ($pSum -ne 1d) { throw 'Probability check failed' }
$finalFlags=@($Corrections.Values)
if ($Mode -ne 'Final') {
    $before=foreach($id in $Plans.Keys) { Rebuild $id $rate @() }
    foreach ($result in $before) {
        if ($result.Id -eq 'E') { continue }
        $old=Import-Csv -LiteralPath (Join-Path $PSScriptRoot ('02-model-schedule-'+$result.Id+'.csv'))
        foreach($row in $result.Rows) {
            $n=$row.P-1
            $map=@{ Rent='HpcRent'; MW='MW'; Sales='Sales'; NICommon='NICommon'; Interest='Interest'; OCF='OCF'; Assets='Assets'; Debt='Debt'; CommonBook='Equity' }
            foreach($key in $map.Keys) { if ([math]::Abs($row.$key-[decimal]$old[$n].($map[$key])) -gt .000000001d) { throw "Independent baseline discrepancy $($result.Id) P$($row.P) $key $($row.$key) $($old[$n].($map[$key]))" } }
        }
    }
    $before | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-baseline.csv')
    'Independent baseline matched all compared schedule fields.'
}
if ($Mode -ne 'Audit') {
    $final=foreach($id in $Plans.Keys) { Rebuild $id $rate $finalFlags }
    $final | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-final.csv')
    $stress=foreach ($result in $final) {
        $id=$result.Id
        if ($id -ne 'E') { $result.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot ('03-refute-schedule-'+$id+'.csv')) }
        $low=Rebuild $id ($rate-.01d) $finalFlags
        $high=Rebuild $id ($rate+.01d) $finalFlags
        $noBorrow=Rebuild $id $rate $finalFlags -NoNewDebt
        $fixed=Rebuild $id $rate $finalFlags -Freeze
        [pscustomobject]@{Id=$id; Minus100=$low.Value; Plus100=$high.Value; NoBorrow=$noBorrow.Value; Freeze=$fixed.Value; RawMinus100=$low.Raw; RawPlus100=$high.Raw; RawNoBorrow=$noBorrow.Raw; RawFreeze=$fixed.Raw}
    }
    $stress | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    $changeFlags=@()
    $changes=foreach($finding in $Corrections.Keys) {
        foreach($id in $Plans.Keys) {
            $prior=Rebuild $id $rate $changeFlags
            $next=Rebuild $id $rate ($changeFlags+@($Corrections[$finding]))
            [pscustomobject]@{Finding=$finding; Id=$id; Before=$prior.Value; After=$next.Value; RawBefore=$prior.Raw; RawAfter=$next.Raw; WeightedChange=($next.Value-$prior.Value)*$Plans[$id].Probability}
        }
        $changeFlags+=@($Corrections[$finding])
    }
    $changes | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-effects.csv')
    $final | Select-Object Id,Shares,Raw,Value | Format-Table -AutoSize
    $stress | Format-Table -AutoSize
}
