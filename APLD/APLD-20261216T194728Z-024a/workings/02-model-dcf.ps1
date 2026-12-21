param([ValidateSet('Base','Test','All')][string]$Mode = 'All')

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function DecimalPower([decimal]$BaseNumber, [int]$Years) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $Years; $i++) { $factor *= $BaseNumber }
    return $factor
}

function LaterDate([datetime]$First, [datetime]$Second) {
    if ($First -gt $Second) { return $First }
    return $Second
}

function EarlierDate([datetime]$First, [datetime]$Second) {
    if ($First -lt $Second) { return $First }
    return $Second
}

function OverlapDays([datetime]$Start1, [datetime]$End1, [datetime]$Start2, [datetime]$End2) {
    $start = LaterDate $Start1 $Start2
    $end = EarlierDate $End1 $End2
    return [math]::Max(0, ($end - $start).Days)
}

function NewPhase([string]$Zone, [decimal]$MW, [datetime]$Ready, [decimal]$InitialRent,
                  [decimal]$Escalation, [decimal]$ProjectCost, [int]$Term, [datetime]$Stop,
                  [datetime]$BuildStop) {
    [pscustomobject]@{
        Zone=$Zone; MW=$MW; Ready=$Ready; InitialRent=$InitialRent; Escalation=$Escalation
        ProjectCost=$ProjectCost; Term=$Term; Stop=$Stop; BuildStop=$BuildStop
    }
}

function GetPhases([string]$Id, [hashtable]$InputSet) {
    $plan = $Plans[$Id]
    $limit = [datetime]'2099-01-01'
    $signedAmortizers = @{}
    foreach ($term in (15,18)) {
        $a = [decimal]0
        for ($i=0; $i -lt $term; $i++) { $a += DecimalPower (1+$SignedEscalator) $i }
        $signedAmortizers[$term] = $a
    }

    [decimal]$matureCapacity = 0
    foreach ($site in $SignedSites) {
        $ready = [datetime]$site[2]
        if ($ready -gt $VDate) { $ready = $ready.AddMonths([int]$InputSet.DeliveryMonths) }
        $end = $limit
        if ($site[0] -eq 'PF1' -and $Id -eq 'D') { $end = $PF1CreditBreak }
        $buildEnd = $ready
        if ($site[0] -eq 'DF1' -and $Id -eq 'F') {
            $end = EarlierDate $DF1FailDate $ready
            $buildEnd = EarlierDate $DF1FailDate $ready
        } else {
            $matureCapacity += [decimal]$site[1]
        }
        [decimal]$rent = ([decimal]$site[3+1] / [decimal]$site[3] / $signedAmortizers[[int]$site[5]]) * $InputSet.SignedRent
        NewPhase $site[0] $site[1] $ready $rent $SignedEscalator $InputSet.BuildCost $site[5] $end $buildEnd
    }
    if ($Id -eq 'D') {
        $matureCapacity -= 400
        foreach ($relet in $RecoveredPF1) {
            $start = [datetime]$relet[1]
            NewPhase 'Relet' $relet[0] $start ($plan.MarketRent * $InputSet.NewRent) $NewEscalator ($InputSet.BuildCost * .27d) 12 $limit $start
            $matureCapacity += [decimal]$relet[0]
        }
    }
    foreach ($new in $plan.Extra) {
        $start = [datetime]$new[1]
        [decimal]$units = [decimal]$new[0] * $InputSet.ExtraMW
        $escalationBase = DecimalPower 1.02d ($start.Year - 2029)
        NewPhase 'Expansion' $units $start ($plan.MarketRent * $InputSet.NewRent * $escalationBase) $NewEscalator ($InputSet.BuildCost * $escalationBase) 15 $limit $start
        $matureCapacity += $units
    }
    if ($Id -ne 'C') {
        foreach ($year in 2037,2038) {
            $start = [datetime]([string]$year + '-06-01')
            $escalationBase = DecimalPower 1.02d ($year - 2029)
            NewPhase 'Pipeline' ($matureCapacity * .014d) $start ($plan.MarketRent * $InputSet.NewRent * $escalationBase) $NewEscalator ($InputSet.BuildCost * $escalationBase) 15 $limit $start
        }
    }
}

function GetHpcPeriod($Phases, [datetime]$Begin, [datetime]$End, [datetime]$FullStart, [hashtable]$InputSet) {
    [decimal]$capacity = 0
    [decimal]$rent = 0
    [decimal]$fitout = 0
    [decimal]$devCapex = 0
    [decimal]$stranded = 0
    [decimal]$topRent = 0
    [decimal]$daysFull = ($FullStart.AddYears(1) - $FullStart).Days
    foreach ($phase in $Phases) {
        $opEnd = EarlierDate ($phase.Ready.AddYears($phase.Term)) $phase.Stop
        $occupied = OverlapDays $Begin $End $phase.Ready $opEnd
        $capacity += $phase.MW * $occupied / $daysFull
        if ($occupied -gt 0) {
            $start = LaterDate $Begin $phase.Ready
            $last = EarlierDate $End $opEnd
            $age = $start.Year - $phase.Ready.Year
            if ($phase.Ready.AddYears($age) -gt $start) { $age-- }
            [decimal]$phaseRevenue = 0
            while ($start -lt $last) {
                $segmentEnd = EarlierDate $last ($phase.Ready.AddYears($age+1))
                $phaseRevenue += $phase.MW * $phase.InitialRent * (DecimalPower (1+$phase.Escalation) $age) * [decimal]($segmentEnd - $start).Days / $daysFull
                $start = $segmentEnd
                $age++
            }
            $rent += $phaseRevenue
            if ($phase.Zone -like 'PF*' -or $phase.Zone -eq 'Relet') { $topRent += $phaseRevenue }
        }

        $constructionStart = $phase.Ready.AddMonths(-22)
        $constructionMid = $phase.Ready.AddMonths(-10)
        if ($phase.Zone -eq 'Relet') { $constructionStart = $phase.Ready.AddMonths(-10); $constructionMid = $phase.Ready.AddMonths(-4) }
        $expenseEnd = EarlierDate $End $phase.BuildStop
        $earlyShare = [decimal](OverlapDays $Begin $expenseEnd $constructionStart $constructionMid) / [decimal]($constructionMid - $constructionStart).Days
        $lateShare = [decimal](OverlapDays $Begin $expenseEnd $constructionMid $phase.Ready) / [decimal]($phase.Ready - $constructionMid).Days
        $cashCapex = $phase.MW * $phase.ProjectCost * (.33d*$earlyShare + .67d*$lateShare)
        if ($phase.BuildStop -lt $phase.Ready) {
            $cashCapex *= $InputSet.DF1Stranded
            $stranded += $cashCapex
        }
        $devCapex += $cashCapex
        $fitStart = $phase.Ready.AddMonths(-6)
        $fitDays = OverlapDays $Begin $expenseEnd $fitStart $phase.Ready
        $fitout += $phase.MW * $InputSet.FitOut * [decimal]$fitDays / [decimal]($phase.Ready-$fitStart).Days
    }
    [pscustomobject]@{ MW=$capacity; Rent=$rent; Fitout=$fitout; Dev=$devCapex; Stranded=$stranded; TopRent=$topRent }
}

function MeasureRecovery([decimal]$Rate) {
    # Period 3 stressed reorganization. Values are gross realizable proceeds before claims.
    $liveNOI = .73d
    $saleMultiple = 8.4d
    $liveSiteProceeds = $liveNOI * $saleMultiple
    $incomplete = 1.95d
    $legacyAndCloud = .34d
    $availableCash = .60d
    $costs = .53d
    $senior = 8.65d
    # Illustrative liquidation preference, before asset-specific limits on recovery.
    $projectPreferenceAndParentPreferred = $MacPaidIn*$MacFloor + $OpenE1 + $NovemberSeriesGUnits/1000000d
    $gross = $liveSiteProceeds + $incomplete + $legacyAndCloud + $availableCash + $Excess
    $residual = $gross - $costs - $senior - $projectPreferenceAndParentPreferred
    $present = $residual / (DecimalPower (1+$Rate) 3)
    [pscustomobject]@{
        Id='E'; Raw=$present/$Shares; Value=[math]::Max(0d,$present/$Shares); PvAnnual=$present
        PvTerminal=0d; TerminalOCF=0d; TerminalPV=0d; TerminalNOPAT=0d; TerminalInvestment=0d
        UnflooredEquity=$present; Phase1=$null; Phase2=$null; Schedule=@(); GrossRecovery=$gross; NominalResidual=$residual
    }
}

function MeasureOutcome([string]$Id, [hashtable]$InputSet, [decimal]$Rate,
                        [bool]$NoNewDebt=$false, [bool]$FreezeFade=$false) {
    if ($Id -eq 'E') { return MeasureRecovery $Rate }
    $plan = $Plans[$Id]
    $phases = @(GetPhases $Id $InputSet)
    $growth = $InputSet.TerminalGrowth
    $taxRate = $InputSet.TaxRate
    $newCoupon = $plan.Coupon + $InputSet.RefiSpread
    $openingGrowthReserve = $OpenProjectCash + $StubConstruction - $InputSet.Runway - $KeepOperatingCash
    [decimal]$cash = $KeepOperatingCash + $openingGrowthReserve
    [decimal]$property = $OpenPP - $StubConstruction + $InputSet.Runway
    [decimal]$nwc = $OpenNWC
    [decimal]$other = $OpenOther
    [decimal]$debt = $OpenSenior
    [decimal]$interestBurden = $OpenInterest
    [decimal]$mac = $OpenMac
    [decimal]$e1 = $OpenE1
    [decimal]$nci = $OpenNCI
    [decimal]$common = $cash + $property + $nwc + $other - $debt - $mac - $e1 - $nci
    [decimal]$nol = $InputSet.NOL
    [decimal]$disallowedInterest = $OpenDisallowedInterest
    [decimal]$priorGpu = 7800
    [decimal]$discount = 1
    [decimal]$pv = 0
    [decimal]$priorNormalized = 0
    [decimal]$refinanceableOriginal = $OpenSenior
    $schedule = [System.Collections.Generic.List[object]]::new()
    $anchor = $null
    $fyBoundary = [datetime]'2027-06-01'
    $fyStub1 = GetHpcPeriod $phases $VDate $fyBoundary $VDate $InputSet
    $fyStub2 = GetHpcPeriod $phases $fyBoundary ($VDate.AddYears(1)) $VDate $InputSet

    for ($year=1; $year -le 10; $year++) {
        $i = $year-1
        $begin = $VDate.AddYears($i)
        $end = $VDate.AddYears($year)
        $hpc = GetHpcPeriod $phases $begin $end $begin $InputSet
        $rent = $hpc.Rent
        $fitout = $hpc.Fitout
        $powerRecovery = .18d*$rent
        $cloud = $CloudGPUCount[$i] * $CloudHourlyRate[$i] * 8760 * $CloudUtilization[$i] / 1000000000 * $InputSet.CloudRate
        $legacy = $LegacyMW[$i] * .00053d * (DecimalPower 1.015d $i)
        $normalized = $rent + $legacy + $cloud
        $sales = $normalized + $fitout + $powerRecovery

        $fade = [math]::Max(0d,([decimal]$year-7)/3)
        $siteRatio = $InputSet.SiteCost + $plan.OpexAdd + $plan.LateOpex*$fade
        $laborAndRepairs = $rent*$siteRatio*.64d
        $taxInsuranceAndUnrecoveredPower = $rent*$siteRatio*.36d
        $hpcIdle = 0d
        if ($Id -eq 'D' -and $year -in 3,4,5) { $hpcIdle = @(0.08d,0.105d,0.055d)[$year-3] }
        if ($Id -eq 'F' -and $year -in 1,2,3) { $hpcIdle = @(0.060d,0.065d,0.030d)[$i] }
        $hpcEbitda = $rent - $laborAndRepairs - $taxInsuranceAndUnrecoveredPower - $hpcIdle + $fitout*$FitMargin

        $legacyPower = $legacy * (0.63d + .025d*$fade)
        $legacyOverhead = .014d + .055d*$legacy
        $legacyEbitda = $legacy - $legacyPower - $legacyOverhead
        $gpuCashCosts = $cloud * (.37d + .035d*$fade)
        $cloudStaff = .064d + .13d*$cloud
        $cloudEbitda = $cloud - $gpuCashCosts - $cloudStaff
        $corporateCash = .085d + .032d*$rent + .01d*$cloud
        $sbc = $CorporateSBC[$i] + .012d*$normalized
        $facilityCostBasis = $hpc.MW * $InputSet.BuildCost
        $hpcDa = $facilityCostBasis / $InputSet.UsefulLife
        $legacyDa = .022d * $LegacyMW[$i] / 286
        $gpuDa = ($CloudGPUCount[$i] + $priorGpu)/2 * $InputSet.CloudCost / $CloudLife
        $da = $hpcDa + $legacyDa + $gpuDa
        $ebit = $hpcEbitda + $legacyEbitda + $cloudEbitda - $corporateCash - $sbc - $da
        $refreshRate = $InputSet.Refresh + $InputSet.LateRefresh*[math]::Max(0,$year-7)
        $hpcRefresh = $refreshRate * $facilityCostBasis
        $legacyRefresh = .020d * $LegacyMW[$i] / 286
        $cloudCapex = $gpuDa + ($CloudGPUCount[$i] - $priorGpu)*$InputSet.CloudCost + .015d*$cloud
        $capex = $hpc.Dev + $hpcRefresh + $legacyRefresh + $cloudCapex
        $closingNwc = $rent*$InputSet.Working + $fitout*$FitWorkingFactor + $cloud*$CloudWorkingFactor + $legacy*.04d - $ConstructionPayableFactor*$hpc.Dev
        $openingReserve = $cash
        $locked = 0d
        if ($Id -eq 'F') { $locked = $NewNoteEscrow }
        $cash -= ($openingGrowthReserve - $locked)*$FutureCashUse[$i]
        if ($Id -eq 'F' -and $year -eq 1) { $cash -= $NewNoteEscrow }
        $nextOther = $other + .004d*$rent
        $propertyWriteOff = 0d
        if ($Id -eq 'F' -and $year -eq 1) { $propertyWriteOff = 1.35d * $InputSet.DF1Stranded }
        if ($Id -eq 'D' -and $year -eq 3) { $propertyWriteOff = .55d }

        if ($year -eq 7) { $anchor = @{ Margin=$ebit/$sales; DA=$da/$sales; Capex=$capex/$sales; NWC=$closingNwc/$sales } }
        if ($FreezeFade -and $year -gt 7) {
            $ebit = $sales*$anchor.Margin
            $da = $sales*$anchor.DA
            $capex = $sales*$anchor.Capex
            $closingNwc = $sales*$anchor.NWC
        }
        $wcChange = $closingNwc - $nwc
        $otherChange = $nextOther - $other + $cash - $openingReserve
        $netInvest = $capex - $da + $wcChange + $otherChange
        $principalDue = 0d
        $redemptionDiscount = 0d
        $specialCouponReduction = 0d
        if ($Id -eq 'F' -and $year -eq 1) {
            $principalDue = $NewNote
            $redemptionDiscount = $NewNote-$NewNoteFailurePrincipalCash
            $specialCouponReduction = $NewNote*$NewNoteCoupon
        }
        $discretionary = $InputSet.Financing * ($netInvest + $locked * [int]($year -eq 1) - $hpc.Stranded)
        if ($NoNewDebt) { $discretionary = 0d }
        $seniorFlow = $discretionary - $principalDue
        $interest = $interestBurden
        if ($Id -eq 'F' -and $year -eq 1) { $interest -= $specialCouponReduction*.38d }
        $jv = $CloudRecovery[$i]
        $pretax = $ebit - $interest
        $deductibleInterest = if ($InputSet.InterestTaxLimit -eq 1d) { $interest } else {
            [math]::Min($interest + $disallowedInterest, [math]::Max(0d, ($ebit+$da)*$InputSet.InterestTaxLimit))
        }
        $disallowedInterest += $interest - $deductibleInterest
        $taxable = $ebit - $deductibleInterest
        if ($taxable -gt 0d) {
            $usable = [math]::Min($nol, .80d*$taxable)
            $nol -= $usable
            $cashTax = [math]::Max($CashTaxFloor, ($taxable-$usable)*$taxRate)
        } else {
            # Future modeled losses are only partly usable across separately owned structures.
            $nol += -.40d*$taxable
            $cashTax = $CashTaxFloor
        }
        $netIncome = $pretax - $cashTax + $jv
        $macPIK = $mac * ((1 + $MacRate[$i]/2)*(1 + $MacRate[$i]/2) - 1)
        $macDue = 0d
        $macCommonBuyout = 0d
        if ($year -eq $MacExitYear) {
            $macDue = [math]::Max($MacPaidIn*$MacFloor, $mac+$macPIK)
            $macCommonBuyout = $plan.MacCommon*$InputSet.MacExit
        }
        $eDiv = .10d*$e1
        $eRedemption = 0d
        if ($year -eq 6) { $eRedemption = $e1 }
        $cNI = ($cloudEbitda - $gpuDa) * (1-$taxRate) + $jv
        $cloudNCI = .144d*$cNI
        $projectNI = ($hpcEbitda - $hpcDa)*$hpc.TopRent/[math]::Max(.01d,$rent) - .55d*$interest - $macPIK
        $topNCI = 0d
        if ($year -le $MacExitYear) { $topNCI = $TopCoInvestorPct * [math]::Max(0d,$projectNI) * (1-$taxRate) }
        $ordinaryMinority = $cloudNCI + $topNCI
        $ordinaryPaid = [math]::Max(0d,$ordinaryMinority)
        $niCommon = $netIncome - $macPIK - $eDiv - $ordinaryMinority
        $prefFlow = $macPIK - $macDue - $eRedemption
        $minorityFlow = $ordinaryMinority - $ordinaryPaid
        $classifiedOtherInvestment = $otherChange - $minorityFlow + $macCommonBuyout
        $netBorrow = $seniorFlow + $prefFlow + $redemptionDiscount
        $cashFlow = $niCommon + $da - $capex - $wcChange - $classifiedOtherInvestment + $netBorrow

        $maturing = [math]::Min($refinanceableOriginal, $ExistingRefinanced[$i])
        $refinanceableOriginal -= $maturing + $principalDue
        $interestBurden += $maturing * ($newCoupon - $OpenInterest/$OpenSenior) + $discretionary*$newCoupon - $specialCouponReduction
        $debt += $seniorFlow
        $mac += $macPIK - $macDue
        $e1 -= $eRedemption
        $nci += $minorityFlow
        $property += $capex - $da - $propertyWriteOff
        $common += $niCommon - $cashFlow - $propertyWriteOff - $macCommonBuyout + $redemptionDiscount
        $nwc = $closingNwc
        $other = $nextOther
        $assets = $cash + $property + $nwc + $other
        $financing = $debt + $mac + $e1 + $nci + $common
        $balanceCheck = $assets - $financing
        if ([math]::Abs($balanceCheck) -gt .000000001d) { throw "Balance failure in $Id year $year, error $balanceCheck" }
        if ($debt -lt 0d -or $cash -lt .10d) { throw "Unexpected financing or cash balance in $Id year $year" }

        $salesGrowth = $null
        if ($year -gt 1) { $salesGrowth = $normalized/$priorNormalized-1 }
        $discount *= 1+$Rate
        $pv += $cashFlow/$discount
        $schedule.Add([pscustomobject][ordered]@{
            Id=$Id; P=$year; End=$end.ToString('yyyy-MM-dd'); MW=$hpc.MW; HpcRent=$rent; Fitout=$fitout; Recovery=$powerRecovery
            Legacy=$legacy; Cloud=$cloud; Sales=$sales; NormRevenue=$normalized; NormGrowth=$salesGrowth
            SiteLaborRepair=$laborAndRepairs; SiteOtherCosts=$taxInsuranceAndUnrecoveredPower; Idle=$hpcIdle; HpcEBITDA=$hpcEbitda
            LegacyPower=$legacyPower; LegacyOtherCosts=$legacyOverhead; LegacyEBITDA=$legacyEbitda
            CloudEquipmentService=$gpuCashCosts; CloudStaff=$cloudStaff; CloudEBITDA=$cloudEbitda
            CorpCash=$corporateCash; SBC=$sbc; HPCDA=$hpcDa; LegacyDA=$legacyDa; CloudDA=$gpuDa; DA=$da
            EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Pretax=$pretax; CashTax=$cashTax; JVDistributions=$jv
            NetIncome=$netIncome; AccruedMac=$macPIK; E1Dividend=$eDiv; MinorityEarnings=$ordinaryMinority; NICommon=$niCommon
            Construction=$hpc.Dev; HPCRefresh=$hpcRefresh; LegacyRefresh=$legacyRefresh; CloudCapex=$cloudCapex; Capex=$capex
            WCI=$wcChange; ReserveRelease=$openingReserve-$cash; OtherInvestment=$classifiedOtherInvestment; NetInvest=$netInvest
            NetSenior=$seniorFlow; NetPreferred=$prefFlow; RedemptionDiscount=$redemptionDiscount; NetBorrow=$netBorrow; MacCommonBuyout=$macCommonBuyout
            OCF=$cashFlow; PV=$cashFlow/$discount; ClosingCash=$cash; ClosingWC=$nwc; ClosePP=$property; CloseOther=$other
            Assets=$assets; Debt=$debt; Mac=$mac; OtherPref=$e1; NCI=$nci; Equity=$common; Sources=$financing
            BSCheck=$balanceCheck; NOL=$nol; ForegoneInterestTaxDeduction=$disallowedInterest; InterestCoverage=$ebit/[math]::Max(.01d,$interest)
        })
        $priorGpu = $CloudGPUCount[$i]
        $priorNormalized = $normalized
    }

    # Use the period-10 operating ratios. No enduring research moat satisfies the terminal standard.
    $lastYear = $schedule[-1]
    $terminalSales = $lastYear.Sales * (1+$growth)
    $terminalEbit = $lastYear.Margin*$terminalSales
    $terminalNopat = $terminalEbit*(1-$taxRate)
    $terminalR = $Rate
    $terminalInvestment = $terminalNopat*$growth/$terminalR
    $terminalTaxInterest = if ($InputSet.InterestTaxLimit -eq 1d) { $interestBurden } else {
        [math]::Min($interestBurden, ($terminalEbit+$lastYear.DA*(1+$growth))*$InputSet.InterestTaxLimit)
    }
    $terminalTax = [math]::Max($CashTaxFloor, ($terminalEbit-$terminalTaxInterest)*$taxRate)
    $terminalMinority = .144d*(($lastYear.CloudEBITDA-$lastYear.CloudDA)*(1-$taxRate)+$lastYear.JVDistributions)*(1+$growth)
    $terminalNetCommon = $terminalEbit - $interestBurden - $terminalTax + $lastYear.JVDistributions*(1+$growth) - $terminalMinority
    $terminalBorrowing = $InputSet.Financing*$terminalInvestment
    if ($NoNewDebt) { $terminalBorrowing = 0d }
    $terminalOCF = $terminalNetCommon - $terminalInvestment + $terminalBorrowing
    $terminalPV = $terminalOCF/($Rate-$growth)/$discount
    $unfloored = $pv + $terminalPV + $Excess
    [pscustomobject]@{
        Id=$Id; Raw=$unfloored/$Shares; Value=[math]::Max(0d,$unfloored/$Shares); PvAnnual=$pv; PvTerminal=$terminalPV
        TerminalSales=$terminalSales; TerminalEBIT=$terminalEbit; TerminalInterest=$interestBurden; TerminalTax=$terminalTax; TerminalNI=$terminalNetCommon
        TerminalOCF=$terminalOCF; TerminalNOPAT=$terminalNopat; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrowing
        TerminalR=$terminalR; UnflooredEquity=$unfloored; Phase1=$fyStub1; Phase2=$fyStub2; Schedule=$schedule.ToArray()
    }
}

function MeasureWeighted([hashtable]$InputSet,[decimal]$Rate) {
    [decimal]$weighted = 0
    [decimal]$raw = 0
    foreach ($id in $Plans.Keys) {
        $result = MeasureOutcome $id $InputSet $Rate
        $weighted += $Plans[$id].Probability * $result.Value
        $raw += $Plans[$id].Probability * $result.Raw
    }
    return [pscustomobject]@{ Floored=$weighted; Raw=$raw }
}

if ((DecimalPower 1.10d 2) -ne 1.21d -or (121d/(DecimalPower 1.10d 2)) -ne 100d) {
    throw 'Known calculation did not produce 100 PV for 121 due in two years at 10%.'
}
$r = $Treasury + $ERP
if ($r -le $Ranges.TerminalGrowth[1]) { throw 'The discount rate must exceed every tested terminal growth rate.' }
[decimal]$probability = 0
foreach ($plan in $Plans.Values) { $probability += $plan.Probability }
if ($probability -ne 1d) { throw 'Probabilities must sum to one.' }
Write-Output "Known calculation passed. Date=$($VDate.ToString('yyyy-MM-dd')) R=$r g=$($Base.TerminalGrowth) L=$L Shares=$Shares Excess=$Excess OpenDebt=$OpenSenior OpenCash=$OpenProjectCash"
Write-Output "FY26 ROIC=$($FY26OperatingLoss/(($FY25GrossCapital+$FY26GrossCapital)/2)); P11 reinvestment ratio=$($Base.TerminalGrowth/$r); PP=$OpenPP; OpenNWC=$OpenNWC; OpenOther=$OpenOther"

if ($Mode -ne 'Test') {
    $results = foreach ($id in $Plans.Keys) { MeasureOutcome $id $Base $r }
    $weight = 0d
    foreach ($result in $results) { $weight += $Plans[$result.Id].Probability*$result.Value }
    Write-Output "Weighted value $weight"
    foreach ($result in $results) {
        $result | Select-Object -Property * -ExcludeProperty Schedule,Phase1,Phase2 | Format-List
        if ($result.Id -ne 'E') {
            $result.Phase1 | Format-List
            $result.Phase2 | Format-List
            $result.Schedule | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot ("02-model-schedule-" + $result.Id + ".csv"))
        }
    }
    $stressRows = foreach ($id in $Plans.Keys) {
        $minus = MeasureOutcome $id $Base ($r-.01d)
        $plus = MeasureOutcome $id $Base ($r+.01d)
        $noDebt = MeasureOutcome $id $Base $r $true
        $noFade = MeasureOutcome $id $Base $r $false $true
        [pscustomobject]@{
            Id=$id; Minus100=$minus.Value; Plus100=$plus.Value
            WithoutNewDebt=$noDebt.Value; RatiosFixed=$noFade.Value
            RawMinus100=$minus.Raw; RawPlus100=$plus.Raw; RawWithoutNewDebt=$noDebt.Raw; RawRatiosFixed=$noFade.Raw
        }
    }
    $stressRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    $stressRows | Format-Table -AutoSize
}

if ($Mode -ne 'Base') {
    $sweeps = foreach ($key in $Ranges.Keys) {
        $low = $Base.Clone()
        $high = $Base.Clone()
        $low[$key], $high[$key] = $Ranges[$key]
        $lowValue = MeasureWeighted $low $r
        $highValue = MeasureWeighted $high $r
        [pscustomobject]@{
            Assumption=$key; Low=$low[$key]; High=$high[$key]
            ValueAtLow=$lowValue.Floored; ValueAtHigh=$highValue.Floored
            Swing=[math]::Abs($highValue.Floored-$lowValue.Floored)
            RawAtLow=$lowValue.Raw; RawAtHigh=$highValue.Raw; RawSwing=[math]::Abs($highValue.Raw-$lowValue.Raw)
        }
    }
    $sorted = $sweeps | Sort-Object -Property @{Expression='Swing';Descending=$true},@{Expression='RawSwing';Descending=$true}
    $sorted | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-input-sweeps.csv')
    $sorted | Format-Table -AutoSize
}

