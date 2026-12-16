param([switch]$Export)
$ErrorActionPreference='Stop'
# Re-entered filed history, scenario inputs and policy. All currency and shares are in billions.
$valuation = [datetime]'2026-12-15'
$treasuryYield=.0484d
$impliedPremium=.0462d
$discountRate=$treasuryYield+$impliedPremium
$perpetuityGrowth=.035d
$shareDenominator=(670891697d-80963642d+4090420d+347684d+579052d)/1000000000d
$fyRevenue=[decimal[]]@(36.546614,26.958994,10.677837)
$fyPayroll=[decimal[]]@(23.034530,18.174946,6.635594)
$fyNonLabor=[decimal[]]@(6.451512,4.576032,2.035520)
$geoManagedMix=[decimal[]]@(.513,.485,0)
$allFYManaged=37.300129d
$groupFY=74.183445d
$groupFYPayroll=47.845070d
$groupFYNonLabor=13.063064d
$locationGrowth=[decimal[]]@(-.002,.002,.002)
$regionalTrust=[decimal[]]@(-.035,.018,.025)
$renewalRamp=[decimal[]]@(0,.4,.5,.9,1,1,.85,.7,.5,.3)
$regionalTrustRamp=[decimal[]]@(0,1,.7,.35,0,0,0,0,0,0)
$taxRelief=[decimal[]]@(.05,.035,.025,.015,.01,0,0,0,0,0)
$guidanceQ1Mid=(18.95d+19.60d)/2d
$companyFY26Q2=18.044066d
$annualWorkGrowth=[decimal[]]@(.035,.055)
$earlyWorkGrowth=[decimal[]]@(.044,.057)
$grossQ2Estimate=$companyFY26Q2*1.035d
$annualEstimatedWithoutTilts=36.883316d*1.035d+37.300129d*1.055d
$augDebt=.113069d+9.998689d
$augEquity=32.724354d
$augMinority=1.157098d+.532762d
$augCash=12.831471d
$investmentShort=.006298d
$investmentLong=.940493d
$operatingCashMinimum=.05d
$netFinancingCapital=$augDebt+$augEquity+.532762d-$augCash-$investmentShort-$investmentLong+$operatingCashMinimum*$groupFY
$fundingShare=$augDebt/$netFinancingCapital
$treasuryGrowth=(80963642d-72927807d)/1000000000d
$historicalPaid=184.32d
$actualClosedDeals=3d
$estimatedClosedOther=.20d
$estimatedTrailingFlow=2.20d-.25d-1.01d-$treasuryGrowth*$historicalPaid+.15d
$startingCash=$augCash+$estimatedTrailingFlow-$actualClosedDeals-$estimatedClosedOther
$netAssetAddition=$startingCash-.45d+$investmentShort+.50d*$investmentLong
$receivableFull=16.328015d+.327240d
$otherCurrent=2.665356d
$operatingLeaseAsset=3.005710d
$deferredTaxAndLongAssets=3.407747d+1.473826d
$payables=3.003413d
$advances=6.276844d+.985416d
$accruedPayroll=9.227598d
$operatingLeaseDebt=.768373d+2.516859d
$otherAccrual=2.288540d
$taxPensionOther=.626537d+1.558775d+.450247d+1.313463d+1.212853d
$defaultCash=[decimal[]]@(3.5,8.7,3.5,.4)
$defaultClaims=[decimal[]]@(10.111758,3,5,2.3,1,1.8,.9)
$defaultWeight=.01d
$valuationPeriodOfFailure=3
# Scenario inputs from the Model phase, independently used below.
$cases = [ordered]@{
    A = @{
        Name='Selective Integration'; Weight=.55d; Moat=$true
        Projects=[decimal[]]@(.046,.010,.080,.056,.051,.050,.047,.042,.036)
        ProjectFee=[decimal[]]@(.007,.002,.006,.006,.005,.004,.003,.003,.003)
        Hours=[decimal[]]@(.035,-.011,.074,.044,.035,.034,.032,.028,.025)
        HourFee=[decimal[]]@(.008,.004,.008,.007,.006,.006,.006,.006,.005)
        Use=[decimal[]]@(.933,.905,.921,.934,.935,.936,.937,.937,.936,.935)
        Retain=[decimal[]]@(.957,.942,.951,.956,.956,.957,.956,.956,.956)
        Reprice=[decimal[]]@(.004,.001,.003,.004,.004,.004,.003,.003,.003)
        Scope=[decimal[]]@(.016,.005,.021,.020,.020,.019,.018,.018,.017)
        Launch=[decimal[]]@(.077,.057,.095,.081,.075,.074,.073,.071,.069)
        Pay=[decimal[]]@(.640,.637,.654,.646,.629,.624,.622,.626,.630,.631)
        Other=[decimal[]]@(.175,.176,.177,.176,.181,.183,.184,.184,.183,.183)
        Reset=[decimal[]]@(.003,.004,.007,.004,.003,.003,.003,.003,.003,.003)
        Cap=[decimal[]]@(.01155,.012,.012,.012,.0125,.0127,.0128,.0125,.012,.0118)
        Acq=[decimal[]]@(0,.025,.020,.025,.026,.025,.024,.023,.022,.022)
        Days=[decimal[]]@(83,84,88,85,83,83,83,83,83,83)
        Contract=[decimal[]]@(.0126,.013,.012,.013,.013,.013,.013,.0128,.0125,.0125)
        Legal=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Rate=[decimal[]]@(.047,.049,.052,.051,.051,.051,.051,.051,.051,.051)
     }
    B = @{
        Name='Managed AI Expansion'; Weight=.20d; Moat=$true
        Projects=[decimal[]]@(.076,.036,.119,.131,.108,.091,.080,.057,.034)
        ProjectFee=[decimal[]]@(.010,.007,.013,.010,.009,.008,.007,.006,.005)
        Hours=[decimal[]]@(.051,.010,.113,.111,.093,.072,.059,.043,.031)
        HourFee=[decimal[]]@(.009,.006,.010,.009,.007,.007,.006,.006,.005)
        Use=[decimal[]]@(.933,.935,.920,.932,.943,.947,.947,.946,.944,.942)
        Retain=[decimal[]]@(.960,.951,.959,.964,.966,.967,.965,.962,.960)
        Reprice=[decimal[]]@(.005,.004,.007,.007,.007,.006,.005,.005,.005)
        Scope=[decimal[]]@(.024,.017,.035,.040,.034,.032,.028,.023,.020)
        Launch=[decimal[]]@(.102,.088,.127,.130,.100,.092,.086,.078,.063)
        Pay=[decimal[]]@(.640,.638,.650,.625,.607,.601,.597,.601,.605,.607)
        Other=[decimal[]]@(.175,.183,.185,.193,.199,.200,.200,.200,.201,.202)
        Reset=[decimal[]]@(.003,.004,.007,.004,.003,.003,.003,.003,.003,.003)
        Cap=[decimal[]]@(.01155,.014,.015,.016,.016,.0155,.0152,.0145,.014,.0138)
        Acq=[decimal[]]@(0,.034,.028,.037,.036,.035,.033,.031,.029,.027)
        Days=[decimal[]]@(83,85,90,87,85,85,85,84,84,84)
        Contract=[decimal[]]@(.0126,.015,.016,.017,.017,.0165,.016,.0155,.015,.015)
        Legal=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Rate=[decimal[]]@(.047,.049,.052,.051,.051,.051,.051,.051,.051,.051)
    }
    C = @{
        Name='Platform Bypass'; Weight=.20d; Moat=$false
        Projects=[decimal[]]@(-.020,-.018,-.025,-.011,.011,.019,.026,.031,.030)
        ProjectFee=[decimal[]]@(-.021,-.018,-.018,-.016,-.011,-.005,-.004,-.003,-.002)
        Hours=[decimal[]]@(-.029,-.026,-.029,-.013,.013,.024,.025,.026,.026)
        HourFee=[decimal[]]@(-.008,-.008,-.011,-.009,-.003,.001,.002,.002,.002)
        Use=[decimal[]]@(.933,.910,.885,.895,.910,.920,.926,.928,.928,.928)
        Retain=[decimal[]]@(.925,.911,.923,.930,.932,.934,.937,.938,.939)
        Reprice=[decimal[]]@(-.020,-.023,-.021,-.017,-.015,-.014,-.012,-.011,-.010)
        Scope=[decimal[]]@(.009,.001,.010,.014,.018,.018,.021,.022,.021)
        Launch=[decimal[]]@(.075,.071,.071,.078,.080,.082,.081,.080,.079)
        Pay=[decimal[]]@(.640,.663,.684,.677,.671,.668,.663,.662,.659,.657)
        Other=[decimal[]]@(.175,.178,.183,.184,.185,.185,.185,.185,.185,.185)
        Reset=[decimal[]]@(.003,.006,.010,.007,.005,.004,.004,.004,.004,.004)
        Cap=[decimal[]]@(.01155,.0105,.0095,.0095,.010,.010,.010,.0098,.0095,.0095)
        Acq=[decimal[]]@(0,.015,.010,.010,.012,.013,.014,.014,.014,.014)
        Days=[decimal[]]@(83,85,90,88,87,87,86,86,86,86)
        Contract=[decimal[]]@(.0126,.0114,.0105,.0105,.011,.011,.011,.0105,.0105,.0105)
        Legal=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Rate=[decimal[]]@(.047,.052,.059,.058,.055,.055,.055,.055,.055,.055)
    }
    E = @{
        Name='Security Trust Break'; Weight=.04d; Moat=$false
        Projects=[decimal[]]@(-.033,-.018,.063,.052,.046,.043,.040,.035,.033)
        ProjectFee=[decimal[]]@(-.010,-.010,-.001,.001,.002,.003,.003,.004,.004)
        Hours=[decimal[]]@(-.043,-.023,.049,.046,.041,.036,.033,.030,.029)
        HourFee=[decimal[]]@(-.006,-.005,.001,.003,.004,.005,.005,.005,.005)
        Use=[decimal[]]@(.933,.905,.889,.906,.921,.927,.929,.931,.931,.931)
        Retain=[decimal[]]@(.920,.918,.935,.945,.949,.949,.949,.950,.950)
        Reprice=[decimal[]]@(-.016,-.016,-.006,-.002,0,.001,.001,.002,.002)
        Scope=[decimal[]]@(.010,.004,.016,.018,.018,.018,.017,.017,.016)
        Launch=[decimal[]]@(.066,.067,.084,.077,.078,.078,.077,.076,.074)
        Pay=[decimal[]]@(.640,.668,.681,.674,.658,.650,.648,.647,.647,.646)
        Other=[decimal[]]@(.175,.175,.176,.181,.183,.184,.185,.186,.186,.186)
        Reset=[decimal[]]@(.003,.006,.009,.007,.005,.004,.004,.004,.004,.004)
        Cap=[decimal[]]@(.01155,.012,.011,.011,.0115,.0115,.0115,.011,.011,.011)
        Acq=[decimal[]]@(0,.013,.010,.013,.018,.019,.020,.020,.020,.020)
        Days=[decimal[]]@(83,89,94,90,87,86,86,86,86,86)
        Contract=[decimal[]]@(.0126,.013,.012,.012,.012,.012,.012,.012,.012,.012)
        Legal=[decimal[]]@(0,.35,.85,.30,.10,0,0,0,0,0)
        Rate=[decimal[]]@(.047,.055,.064,.063,.060,.058,.058,.058,.058,.058)
    }
}

$published=[ordered]@{A=240.98d;B=322.51d;C=130.34d;E=158.74d;D=0d}
$geographies=@('Americas','EMEA','APAC')
$researchRevenue=@{A=@(91d,118d);B=@(110d,163d);C=@(68d,78d);E=@(77d,97d)}

function Sum-Decimal($values) {
    [decimal]$sum=0
    foreach ($value in $values) { $sum += [decimal]$value }
    $sum
}
function Check-Close([decimal]$a,[decimal]$b,[string]$reason) {
    if ([math]::Abs($a-$b) -gt .000000001d) { throw "$reason : $a differs from $b" }
}
function Round-Cent([decimal]$amount) { [math]::Round($amount,2,[MidpointRounding]::AwayFromZero) }
function Discount-Multiple([decimal]$rate,[int]$years) {
    [decimal]$multiple=1
    for ($step=0;$step -lt $years;$step++) { $multiple *= (1d+$rate) }
    $multiple
}

function Get-YearOne([bool]$dateFix) {
    $initial=[decimal[]]@(($fyRevenue[0]*$geoManagedMix[0]),($fyRevenue[1]*$geoManagedMix[1]),0d)
    $initial[2]=$allFYManaged-$initial[0]-$initial[1]
    $fiscal=$(
        for ($geo=0;$geo -lt 3;$geo++) {
            $consultFY=($fyRevenue[$geo]-$initial[$geo])*(1d+$annualWorkGrowth[0]+$locationGrowth[$geo])
            $manageFY=$initial[$geo]*(1d+$annualWorkGrowth[1]+$locationGrowth[$geo])
            [pscustomobject]@{Consult=$consultFY;Manage=$manageFY}
        }
    )
    $trueFY=Sum-Decimal ($fiscal | ForEach-Object {$_.Consult+$_.Manage})
    $estimatedOpeningScale=$annualEstimatedWithoutTilts
    $p27=15d/92d
    $p28=15d/92d
    if ($dateFix) {
        $valuationNext=$valuation.AddYears(1)
        $start27=[datetime]'2026-12-01'
        $end27=[datetime]'2027-03-01'
        $start28=[datetime]'2027-12-01'
        $end28=[datetime]'2028-03-01'
        $p27=([decimal](($valuation.AddDays(1)-$start27).Days))/([decimal](($end27-$start27).Days))
        $p28=([decimal](($valuationNext.AddDays(1)-$start28).Days))/([decimal](($end28-$start28).Days))
        $estimatedOpeningScale=$trueFY
    }
    $past=$guidanceQ1Mid+$grossQ2Estimate*$p27
    $sameSeasonBeforeGrowth=$guidanceQ1Mid+$grossQ2Estimate*$p28
    $period=$(
        for ($geo=0;$geo -lt 3;$geo++) {
            $shareConsult=$fiscal[$geo].Consult/$estimatedOpeningScale
            $shareManage=$fiscal[$geo].Manage/$estimatedOpeningScale
            [pscustomobject]@{
                Consult=$fiscal[$geo].Consult-$past*$shareConsult+$sameSeasonBeforeGrowth*$shareConsult*(1d+$earlyWorkGrowth[0]+$locationGrowth[$geo])
                Manage=$fiscal[$geo].Manage-$past*$shareManage+$sameSeasonBeforeGrowth*$shareManage*(1d+$earlyWorkGrowth[1]+$locationGrowth[$geo])
            }
        }
    )
    [pscustomobject]@{Period=$period; Fiscal=$trueFY; Scale=$estimatedOpeningScale; Passed=$past; FutureStubSource=$sameSeasonBeforeGrowth; Fraction27=$p27; Fraction28=$p28}
}

function Get-OperatingAccounts([decimal]$sales,[decimal]$managed,[decimal]$payFactor,[decimal]$grossDays ) {
    $factor=$sales/$groupFY

    [ordered]@{
        Cash=$operatingCashMinimum*$sales
        Client=$grossDays/365d*$sales
        Other=$otherCurrent*$factor
        Lease=$operatingLeaseAsset*$factor
        Long=$deferredTaxAndLongAssets*$factor
        Trade=$payables*$factor
        Advances=$advances*($factor+$managed/$allFYManaged)/2d
        Staff=$accruedPayroll*$payFactor
        OtherAccrued=$otherAccrual*$factor
        LongLease=$operatingLeaseDebt*$factor
        LongLiab=$taxPensionOther*$factor
    }
}

function Get-Case([string]$id,[decimal]$d,[string[]]$fixes,[switch]$NoBorrow,[switch]$Freeze) {
    $outcome=$cases[$id]
    $periodOne=Get-YearOne ('F1' -in $fixes)
    $scaleOpening=$periodOne.Scale/$groupFY
    $retainedCash=$periodOne.Scale*$operatingCashMinimum
    $ownerAssets=$netAssetAddition-$retainedCash
    $loan=$augDebt
    $share=$fundingShare
    if ($NoBorrow) { $share=0d }
    $openingAssets=($receivableFull+$otherCurrent+$operatingLeaseAsset+$deferredTaxAndLongAssets)*$scaleOpening+$retainedCash
    $openingOperatingLiab=($payables+$advances+$accruedPayroll+$operatingLeaseDebt+$otherAccrual+$taxPensionOther)*$scaleOpening
    $openingNetWorking=$openingAssets-$openingOperatingLiab
    $ppe=1.721652d+.25d-.17d
    $intangible=2.906682d+.22d*($actualClosedDeals+$estimatedClosedOther)-.20d
    $goodwill=26.819458d+.78d*($actualClosedDeals+$estimatedClosedOther)
    $transition=1.163844d+.29d-.10d
    $common=$openingNetWorking+$ppe+$intangible+$goodwill+$transition-$loan-$augMinority
    $priorNetWorking=$openingNetWorking
    $previousCapital=$openingNetWorking+$ppe+$intangible+$goodwill+$transition
    $cashPresent=0d
    $discountFactor=1d
    $priorRevenue=$groupFY
    $previousUtilization=$outcome.Use[0]
    $p7=$null
    $rows=New-Object 'System.Collections.Generic.List[object]'
    $segmentRows=New-Object 'System.Collections.Generic.List[object]'
    for($t=0;$t -lt 10;$t++) {
        $current=$t+1
        $acquisitions=5d-$estimatedClosedOther+.45d
        $newDealSales=.0225d*$groupFY
        if ($t -gt 0) {
            $acquisitions=$priorRevenue*$outcome.Acq[$t]
            $newDealSales=$acquisitions/2.5d
            if ($t -eq 1) { $newDealSales += .60d }
        }
        $adjustment=-.002d*$renewalRamp[$t]
        $marketMultiplier=1d
        if ($t -eq 2) { $marketMultiplier=.947d }
        $combined=$(
            for ($ix=0;$ix -lt 3;$ix++) {
                if ($t -eq 0) { $periodOne.Period[$ix]; continue }
                $rowPrev=$currentMix[$ix]
                $geoAdjust=$locationGrowth[$ix]
                $ownLoss=0d
                if ($id -eq 'E') { $ownLoss=$regionalTrust[$ix]*$regionalTrustRamp[$t] }
                $volume=1d+$outcome.Projects[$t-1]+$geoAdjust+$ownLoss
                $projectPrice=1d+$outcome.ProjectFee[$t-1]+$adjustment/2d
                $hours=1d+$outcome.Hours[$t-1]+$geoAdjust+$ownLoss
                $billRate=1d+$outcome.HourFee[$t-1]+$adjustment/4d
                $priceTimesUnits=.60d*$volume*$projectPrice+.40d*$hours*$billRate*$outcome.Use[$t]/$previousUtilization
                $localDealSales=$newDealSales*$fyRevenue[$ix]/$groupFY
                $repricing=1d+$outcome.Reprice[$t-1]+$adjustment
                $scope=1d+$outcome.Scope[$t-1]+$geoAdjust
                $survive=$outcome.Retain[$t-1]+$ownLoss
                [pscustomobject]@{
                    Consult=$marketMultiplier*($rowPrev.Consult*$priceTimesUnits+.40d*$localDealSales)
                    Manage=$marketMultiplier*($rowPrev.Manage*($survive*$repricing*$scope+$outcome.Launch[$t-1])+.60d*$localDealSales)
                }
            }
        )
        $currentMix=$combined
        $previousUtilization=$outcome.Use[$t]
        $consult=Sum-Decimal ($combined | ForEach-Object Consult)
        $managed=Sum-Decimal ($combined | ForEach-Object Manage)
        $revenue=$consult+$managed
        $depreciation=.008d*$revenue
        $contractAmort=.0086d*$managed
        $dealAmort=.195d*$intangible
        $capex=$outcome.Cap[$t]*$revenue
        if ($t -eq 0) { $capex=.90d-.25d+.275d }
        if ($Freeze -and $current -gt 7) {
            $depreciation=$p7.FixedD*$revenue/$p7.Sales
            $contractAmort=$p7.ContractD*$revenue/$p7.Sales
            $dealAmort=$p7.DealD*$revenue/$p7.Sales
            $capex=$p7.Capex*$revenue/$p7.Sales
        }
        $totalDA=$depreciation+$contractAmort+$dealAmort
        $regions=$(
            for ($ix=0;$ix -lt 3;$ix++) {
                $salesLocal=$combined[$ix].Consult+$combined[$ix].Manage
                $payLocal=$salesLocal*($outcome.Pay[$t]+$fyPayroll[$ix]/$fyRevenue[$ix]-$groupFYPayroll/$groupFY)
                $costLocal=$salesLocal*($outcome.Other[$t]+$fyNonLabor[$ix]/$fyRevenue[$ix]-$groupFYNonLabor/$groupFY)
                if ($id -eq 'E' -and $ix -eq 0) { $costLocal += $outcome.Legal[$t] }
                $resetLocal=$salesLocal*$outcome.Reset[$t]
                $daLocal=$totalDA*$salesLocal/$revenue
                [pscustomobject]@{
                    ID=$id;Period=$current;Region=$geographies[$ix];Consult=$combined[$ix].Consult;Manage=$combined[$ix].Manage;
                    Sales=$salesLocal;Pay=$payLocal;Cost=$costLocal;DA=$daLocal;Reset=$resetLocal;
                    EBIT=$salesLocal-$payLocal-$costLocal-$daLocal-$resetLocal
                }
            }
        )
        $ebit=Sum-Decimal ($regions | ForEach-Object EBIT)
        $pay=Sum-Decimal ($regions | ForEach-Object Pay)
        $nonPay=Sum-Decimal ($regions | ForEach-Object Cost)
        $reset=Sum-Decimal ($regions | ForEach-Object Reset)
        if ($Freeze -and $current -gt 7) {
            $desired=$p7.EBIT*$revenue/$p7.Sales
            $nonPay += $ebit-$desired
            $ebit=$desired
        }
        Check-Close ($revenue-$pay-$nonPay-$reset-$totalDA) $ebit "Income sum $id $current"
        $payFactor=$revenue*$outcome.Pay[$t]/$groupFYPayroll
        if ('F2' -in $fixes) { $payFactor=$pay/$groupFYPayroll }
        $operating=Get-OperatingAccounts $revenue $managed $payFactor $outcome.Days[$t]
        if ($Freeze -and $current -gt 7) {
            foreach($field in @($operating.Keys)) { $operating[$field]=$p7.Operating[$field]*$revenue/$p7.Sales }
        }
        $workingAssets=$operating.Cash+$operating.Client+$operating.Other+$operating.Lease+$operating.Long
        $workingLiabilities=$operating.Trade+$operating.Advances+$operating.Staff+$operating.OtherAccrued+$operating.LongLease+$operating.LongLiab
        $working=$workingAssets-$workingLiabilities
        $wcUse=$working-$priorNetWorking
        $newTransition=$outcome.Contract[$t]*$managed
        $netInvestment=$capex+$wcUse+$acquisitions+$newTransition-$totalDA
        $incrementalDebt=$share*$netInvestment
        $interest=$loan*$outcome.Rate[$t]
        $loan += $incrementalDebt
        $taxRate=.25d
        if ($t -eq 0) { $taxRate=.255d }
        $charge=$taxRate*($ebit-$interest+.50d*$outcome.Legal[$t])-$taxRelief[$t]
        $minorityEarnings=.002d*$revenue
        $income=$ebit-$interest-$charge-$minorityEarnings
        $owner=$income+$totalDA-$capex-$wcUse-$acquisitions-$newTransition+$incrementalDebt
        $discountFactor *= 1d+$d
        $valueNow=$owner/$discountFactor
        $cashPresent += $valueNow
        $priorNetWorking=$working
        $priorRevenue=$revenue
        $ppe += ($capex-$depreciation)
        $intangible += (.22d*$acquisitions-$dealAmort)
        $goodwill += .78d*$acquisitions
        $transition += ($newTransition-$contractAmort)
        $grossAssets=$workingAssets+$ppe+$intangible+$goodwill+$transition
        $capital=$grossAssets-$workingLiabilities
        $common += ($income-$owner)
        Check-Close ($capital-$previousCapital) $netInvestment "Operating balances $id $current"
        Check-Close $grossAssets ($workingLiabilities+$loan+$augMinority+$common) "Balances $id $current"
        $previousCapital=$capital
        $result=[pscustomobject]@{
            ID=$id;P=$current;Sales=$revenue;Consult=$consult;Managed=$managed;Pay=$pay;SBC=.028d*$revenue;Other=$nonPay;
            Reset=$reset;DA=$totalDA;FixedD=$depreciation;ContractD=$contractAmort;DealD=$dealAmort;EBIT=$ebit;Margin=$ebit/$revenue;
            Interest=$interest;Tax=$charge;NCI=$minorityEarnings;Income=$income;Capex=$capex;WC=$wcUse;Transition=$newTransition;
            Acq=$acquisitions;NetInvestment=$netInvestment;Borrow=$incrementalDebt;Owner=$owner;PV=$valueNow;Debt=$loan;
            Assets=$grossAssets;Liab=$workingLiabilities;MinorityCapital=$augMinority;Common=$common;Operating=$operating;CashWC=$working
        }
        $rows.Add($result)
        foreach ($region in $regions) { $segmentRows.Add($region) }
        if ($current -eq 7) { $p7=$result }
    }
    $stableGrowth=$perpetuityGrowth
    $terminalReturn=$d
    if ($outcome.Moat) { $terminalReturn=.14d }
    $revenueT=$revenue*(1d+$stableGrowth)
    $ebitT=$ebit*(1d+$stableGrowth)
    $nopatT=$ebitT*.75d
    $terminalInvestment=$stableGrowth/$terminalReturn*$nopatT
    $terminalInterest=$loan*$outcome.Rate[9]
    $taxT=.25d*($ebitT-$terminalInterest)
    $incomeT=$ebitT-$terminalInterest-$taxT-.002d*$revenueT
    $borrowT=$share*$terminalInvestment
    $ownerT=$incomeT-$terminalInvestment+$borrowT
    $terminalValue=$ownerT/($d-$stableGrowth)
    $pvOfTerminal=$terminalValue/(Discount-Multiple $d 10)
    Check-Close (Discount-Multiple $d 10) $discountFactor 'Discount factor'
    $raw=($cashPresent+$pvOfTerminal+$ownerAssets)/$shareDenominator
    [pscustomobject]@{
        ID=$id;Name=$outcome.Name;Weight=$outcome.Weight;Raw=$raw;Value=[math]::Max(0d,$raw);
        Rows=$rows;Regions=$segmentRows;P1=$rows[0].Sales;P5=$rows[4].Sales;P10=$rows[9].Sales;
        PVAnnual=$cashPresent;PVTerminal=$pvOfTerminal;Excess=$ownerAssets;P11NOPAT=$nopatT;
        P11NetInvestment=$terminalInvestment;P11Borrow=$borrowT;P11Owner=$ownerT;P11TV=$terminalValue;
        P11Interest=$terminalInterest;SustainableDebtGrowth=$loan*$stableGrowth;P11Net=$incomeT;TerminalR=$terminalReturn
    }
}

function Get-All([decimal]$rate,[string[]]$fixes,[switch]$NoBorrow,[switch]$Freeze) {
    $all=[ordered]@{}
    foreach($id in @('A','B','C','E')) { $all[$id]=Get-Case $id $rate $fixes -NoBorrow:$NoBorrow -Freeze:$Freeze }
    $waterfall=(Sum-Decimal $defaultCash)-(Sum-Decimal $defaultClaims)
    $raw=$waterfall/(Discount-Multiple $rate $valuationPeriodOfFailure)/$shareDenominator
    $all.D=[pscustomobject]@{ID='D';Name='Liquidity Failure';Weight=$defaultWeight;Raw=$raw;Value=[math]::Max(0d,$raw)}
    $all
}
function Weighted($all,[switch]$AsPrinted) {
    [decimal]$total=0
    foreach($item in $all.Values) {
        $number=$item.Value
        if ($AsPrinted) { $number=Round-Cent $number }
        $total += $item.Weight*$number
    }
    $total
}

Check-Close (121d/(Discount-Multiple .10d 2)) 100d 'Known PV'
Check-Close $discountRate .0946d 'Discount inputs'
Check-Close $shareDenominator .594945211d 'Share inputs'
$old=Get-All $discountRate @()
$referenceRows=Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$referenceRegionRows=Import-Csv (Join-Path $PSScriptRoot '02-model-segments.csv')
$referenceTerminal=Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$comparison=[ordered]@{
    Sales='Revenue'; Consult='Consulting'; Managed='Managed'; Margin='Margin'; Pay='Payroll'; Other='OtherCosts'; Reset='Rebalance'
    DA='DA'; EBIT='EBIT'; Interest='Interest'; Tax='Tax'; NCI='NCI'; Income='NetCommon'; Capex='Capex'; WC='WCInvestment'
    Transition='TransitionInvestment'; Acq='Acquisitions'; NetInvestment='NetInvestment'; Borrow='NetBorrowing'; Owner='OwnerCash'
    PV='PV'; Assets='GrossAssets'; Liab='OperatingLiab'; Debt='Debt'; Common='CommonCapital'
}
foreach($prior in $referenceRows) {
    $row=$old[$prior.ID].Rows[[int]$prior.Period-1]
    foreach($field in $comparison.Keys) {
        Check-Close ([decimal]$prior.($comparison[$field])) $row.$field "Legacy check $($prior.ID) P$($prior.Period) $field"
    }
}
foreach($prior in $referenceRegionRows) {
    $row=$old[$prior.ID].Regions | Where-Object {$_.Period -eq $prior.Period -and $_.Region -eq $prior.Segment}
    Check-Close ([decimal]$prior.Revenue) $row.Sales 'Regional revenue'
    Check-Close ([decimal]$prior.EBIT) $row.EBIT 'Regional EBIT'
}
foreach($prior in $referenceTerminal) {
    $row=$old[$prior.ID]
    Check-Close ([decimal]$prior.TerminalValue) $row.P11TV 'Legacy terminal value'
    Check-Close ([decimal]$prior.TerminalInvestment) $row.P11NetInvestment 'Legacy terminal investment'
}
"Independently reconstructed and matched $($referenceRows.Count) original annual rows, $($referenceRegionRows.Count) regional rows and $($referenceTerminal.Count) terminal rows."
$calendar=Get-All $discountRate @('F1')
$corrections=@('F1','F2')
$corrected=Get-All $discountRate $corrections
$rateLow=Get-All ($discountRate-.01d) $corrections
$rateHigh=Get-All ($discountRate+.01d) $corrections
$zeroBorrow=Get-All $discountRate $corrections -NoBorrow
$fixedRatios=Get-All $discountRate $corrections -Freeze
Check-Close (Sum-Decimal ($corrected.Values | ForEach-Object Weight)) 1d 'Probabilities'
foreach($case in $corrected.Values) {
    if (($case.Weight -lt .10d -and ($case.Weight %.01d) -ne 0d) -or ($case.Weight -ge .10d -and ($case.Weight %.05d) -ne 0d)) {
        throw "Invalid step for $($case.ID)"
    }
}
$results=foreach($id in $corrected.Keys) {
    Check-Close (Round-Cent $old[$id].Value) $published[$id] "Prior published value $id"
    [pscustomobject]@{
        ID=$id; Name=$corrected[$id].Name; Probability=$corrected[$id].Weight; Published=$published[$id];
        Recomputed=$old[$id].Value; Calendar=$calendar[$id].Value; Corrected=$corrected[$id].Value; Raw=$corrected[$id].Raw;
        Minus100=$rateLow[$id].Value; Plus100=$rateHigh[$id].Value; NoBorrow=$zeroBorrow[$id].Value; Freeze=$fixedRatios[$id].Value;
        P5=$corrected[$id].P5; P10=$corrected[$id].P10
    }
}
$results | ForEach-Object {
    '{0} W {1:F2} prior {2:F2} reproduced {3:F9} F1 {4:F9} final {5:F9} raw {6:F9} -bp {7:F2} +bp {8:F2} noDebt {9:F2} P7 {10:F2} P5 {11:F3} P10 {12:F3}' -f $_.ID,$_.Probability,$_.Published,$_.Recomputed,$_.Calendar,$_.Corrected,$_.Raw,$_.Minus100,$_.Plus100,$_.NoBorrow,$_.Freeze,$_.P5,$_.P10
}
'Initial capital {0:F9}, L {1:F12}, shares {2:F9}, cash at valuation {3:F9}' -f $netFinancingCapital,$fundingShare,$shareDenominator,$startingCash
$start27=Get-YearOne $false
$startAdjusted=Get-YearOne $true
'Calendar prior FY27 P1 stub {0:F9} versus {1:F9}; early FY28 pre-growth base {2:F9}; FY27 sum {3:F9}' -f $start27.Passed,$startAdjusted.Passed,$startAdjusted.FutureStubSource,$startAdjusted.Fiscal
'Weighted full precision {0:F9} => {1:F9} => {2:F9}; using displayed {3:F6} => {4:F6} => {5:F6}' -f (Weighted $old),(Weighted $calendar),(Weighted $corrected),(Weighted $old -AsPrinted),(Weighted $calendar -AsPrinted),(Weighted $corrected -AsPrinted)
foreach ($case in ($corrected.Values | Where-Object Rows)) {
    '{0} P1 {1:F6}/{2:F6}, P2 {3:F6}/{4:F6}, capPV {5:F6}/{6:F6}/{7:F6}, NOPAT {8:F6} invest {9:F6} borrow {10:F6} owner {11:F6} TV {12:F6}; proportional debt growth {13:F6}; P11 NI {14:F6}' -f $case.ID,$case.P1,$case.Rows[0].Income,$case.Rows[1].Sales,$case.Rows[1].Income,$case.PVAnnual,$case.PVTerminal,$case.Excess,$case.P11NOPAT,$case.P11NetInvestment,$case.P11Borrow,$case.P11Owner,$case.P11TV,$case.SustainableDebtGrowth,$case.P11Net
}
if ($Export) {
    $results | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-recheck.csv')
    $corrected.Values | Where-Object Rows | ForEach-Object {$_.Rows} | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
    $corrected.Values | Where-Object Regions | ForEach-Object {$_.Regions} | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-geographies.csv')
}



