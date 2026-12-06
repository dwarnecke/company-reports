param([switch]$FullSchedule)
$ErrorActionPreference = 'Stop'

# Aurora valuation date and reference inputs in USD millions, except per share and per mile.
$asOf = [datetime]'2026-12-01'
$treasury = .0506D
$erp = .0462D
$discount = $treasury + $erp
$growth = .03D
$publishedFactoryReturn = .12D
$benchmarkNetOperatingTax = .24D
$legacyCashMinimum = 100D
$shares = (1730329427D + 290118430D) / 1000000D + 109D + 77D
$historicalNolUsable = 2688D * .80D
$historicalCreditsUsable = 248D * .65D
$fadeAnchor = 8

# Aurora FY2025 Form 10-K and September 2026 10-Q, filed rounded USDm.
$history = @(
    @{Line='Revenue'; FY25=3D; Latest=6D; Prior=2D}
    @{Line='Cost of revenue'; FY25=17D; Latest=21D; Prior=11D}
    @{Line='R&D'; FY25=745D; Latest=609D; Prior=551D}
    @{Line='SG&A'; FY25=142D; Latest=143D; Prior=103D}
    @{Line='Operating income'; FY25=-901D; Latest=-767D; Prior=-663D}
    @{Line='Earnout fair-value change'; FY25=29D; Latest=-4D; Prior=12D}
    @{Line='Other income, net'; FY25=56D; Latest=44D; Prior=41D}
    @{Line='Net income'; FY25=-816D; Latest=-727D; Prior=-610D}
    @{Line='D&A'; FY25=30D; Latest=18D; Prior=17D}
    @{Line='SBC'; FY25=188D; Latest=160D; Prior=140D}
    @{Line='Physical capex'; FY25=31D; Latest=92D; Prior=23D}
    @{Line='Other assets cash effect'; FY25=-9D; Latest=-2D; Prior=-6D}
    @{Line='Other liabilities cash effect'; FY25=67D; Latest=2D; Prior=46D}
    @{Line='Operating lease liabilities cash effect'; FY25=-29D; Latest=-19D; Prior=-21D}
    @{Line='Operating cash flow'; FY25=-581D; Latest=-554D; Prior=-435D}
    @{Line='Award withholding cash outflow'; FY25=79D; Latest=67D; Prior=66D}
)
$september = @{
    Cash=141D; Investments=893D; CurrentOther=31D; CurrentRestricted=4D; OperatingCurrentLiability=100D
    Plant=189D; LeaseAsset=81D; Intangible=617D; LongOther=55D; LongRestricted=13D
    LeaseLiability=80D; OtherLiability=8D; FundedDebt=0D
}
$septemberPrior = @{ Assets=2510D; Liquid=1604D; Restricted=15D; Liabilities=219D; Derivative=36D }
# Period ends are December 1 close. Use Sep 30 to Dec 31 for the Q4 flow bridge.
$q4 = @{ Revenue=3D; DirectCost=9D-7D*.60D; Rnd=212D-7D*.40D; Sga=48D;
    TangibleDa=7D; Capex=58D; Sbc=55D; OperatingAndInvestingUse=250D; AwardWithholding=23D; NetAtm=0D }
$distress = @{ Probability=.25D; Years=1; CashUse=785D; Plant=65D; Technology=25D; Collections=12D;
    WorkingClaims=100D; LeaseSettlement=55D; OtherClaims=8D; WindDown=25D }
$reinforcedFleetA = [decimal[]]@(225,2100,6100,14000,(24000D-8000D/6D),(39000D-16000D/6D),51000,(64000D-32000D/6D),(69000D-40000D/6D),64000)
# Published Stage 03 raw drivers only. No forecast schedules, functions or results are imported.
$scenarios = @(
    @{
        Id = 'A'; Name = 'Factory Standard'; Probability = .20D; Durable = $true; Impairment = 0D; PlantImpairment = 0D
        TTrucks = [decimal[]]@(375,500,500,500,500,450,400,350,300,300)
        TMiles = [decimal[]]@(177,190,200,210,215,218,220,220,220,220)
        TFee = [decimal[]]@(2D,2.02D,2.06D,2.10D,2.13D,2.16D,2.19D,2.22D,2.25D,2.28D)
        TCost = [decimal[]]@(2.55D,1.96D,1.77D,1.67D,1.66D,1.68D,1.71D,1.74D,1.76D,1.79D)
        DTrucks = $reinforcedFleetA
        DMiles = [decimal[]]@(175,190,205,215,220,225,230,233,234,235)
        DFee = [decimal[]]@(.85D,.85D,.85D,.85D,.85D,.85D,.85D,.85D,.85D,.85D)
        DCost = [decimal[]]@(.70D,.54D,.44D,.38D,.35D,.34D,.337D,.337D,.353D,.36D)
        RandD = [decimal[]]@(850,880,935,980,1060,1420,1800,2060,2340,2600)
        Sga = [decimal[]]@(195,215,250,300,360,550,760,930,1130,1350)
        Sbc = [decimal[]]@(220,230,255,280,330,420,520,620,700,775)
        TangibleDa = [decimal[]]@(25,47,75,95,115,135,150,165,175,185)
        IntangibleDa = [decimal[]]@(2,8,22,48,85,105,116,116,115,0)
        Capex = [decimal[]]@(210,224,255,260,240,235,238,240,240,240)
        NwcRatio = [decimal[]]@(.10D,.08D,.07D,.06D,.055D,.05D,.05D,.05D,.05D,.05D)
        AccrualOffset = [decimal[]]@(80,65,50,40,25,12,0,0,0,0)
    }
    @{
        Id = 'B'; Name = 'Competitive Licensing'; Probability = .35D; Durable = $false; Impairment = 0D; PlantImpairment = 0D
        TTrucks = [decimal[]]@(270,375,440,460,450,400,350,350,300,300)
        TMiles = [decimal[]]@(161,170,180,190,195,195,200,200,200,200)
        TFee = [decimal[]]@(2D,2.02D,2.06D,2.10D,2.13D,2.16D,2.19D,2.22D,2.25D,2.28D)
        TCost = [decimal[]]@(2.65D,2.15D,1.95D,1.87D,1.84D,1.87D,1.92D,1.96D,2D,2.04D)
        DTrucks = [decimal[]]@(110,400,1800,4100,8000,12800,19100,25100,28700,30000)
        DMiles = [decimal[]]@(155,164,174,180,185,190,195,200,204,205)
        DFee = [decimal[]]@(.75D,.74D,.73D,.715D,.70D,.69D,.675D,.66D,.65D,.65D)
        DCost = [decimal[]]@(.73D,.61D,.52D,.46D,.41D,.39D,.36D,.34D,.355D,.37D)
        RandD = [decimal[]]@(835,820,790,700,575,635,735,760,820,850)
        Sga = [decimal[]]@(185,178,165,155,150,200,300,300,440,470)
        Sbc = [decimal[]]@(210,205,195,165,145,165,185,210,225,240)
        TangibleDa = [decimal[]]@(22,36,49,60,68,73,78,83,87,90)
        IntangibleDa = [decimal[]]@(2,8,22,55,85,100,115,115,115,0)
        Capex = [decimal[]]@(155,143,130,125,122,119,118,111,110,110)
        NwcRatio = [decimal[]]@(.11D,.09D,.08D,.07D,.065D,.060D,.055D,.055D,.055D,.055D)
        AccrualOffset = [decimal[]]@(85,70,50,34,20,8,0,0,0,0)
    }
    @{
        Id = 'C'; Name = 'Regional Carrier'; Probability = .20D; Durable = $false; Impairment = 500D; PlantImpairment = 70D
        TTrucks = [decimal[]]@(130,225,300,365,400,430,455,475,495,500)
        TMiles = [decimal[]]@(150,158,165,171,175,176,179,181,184,185)
        TFee = [decimal[]]@(2.10D,2.13D,2.17D,2.21D,2.25D,2.30D,2.35D,2.40D,2.45D,2.50D)
        TCost = [decimal[]]@(2.80D,2.10D,1.73D,1.55D,1.53D,1.54D,1.56D,1.51D,1.62D,1.72D)
        DTrucks = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        DMiles = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        DFee = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        DCost = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        RandD = [decimal[]]@(625,240,54,21,16,14,12,12,12,12)
        Sga = [decimal[]]@(160,70,32,21,17,15,14,14,14,14)
        Sbc = [decimal[]]@(155,75,22,8,5,4,4,4,4,4)
        TangibleDa = [decimal[]]@(17,23,26,27,28,29,30,31,32,33)
        IntangibleDa = [decimal[]]@(5,8,11,13,15,16,17,17,15,0)
        Capex = [decimal[]]@(60,44,45,42,40,38,37,36,35,35)
        NwcRatio = [decimal[]]@(.12D,.11D,.10D,.09D,.08D,.08D,.075D,.075D,.075D,.075D)
        AccrualOffset = [decimal[]]@(68,42,22,10,3,0,0,0,0,0)
    }
)

function Get-DiscountFactor([decimal]$Rate, [int]$Years) {
    $result = 1D
    for ($year = 0; $year -lt $Years; $year++) { $result *= 1D + $Rate }
    return $result
}

if (121D / (Get-DiscountFactor .10D 2) -ne 100D) { throw 'Decimal calculation check failed.' }

$endOfFiscalYear = [datetime]'2026-12-31'
$lastBalanceDate = [datetime]'2026-09-30'
$bridgeDays = [decimal]($asOf - $lastBalanceDate).Days
$quarterDays = [decimal]($endOfFiscalYear - $lastBalanceDate).Days
$spentFraction = $bridgeDays / $quarterDays
$q4Remain = ($quarterDays - $bridgeDays) / $quarterDays
$calendar2027 = ($asOf.AddYears(1) - $endOfFiscalYear).Days / 365D
$startingCash = $september.Cash + $september.Investments - $spentFraction * (
    $q4.OperatingAndInvestingUse + $q4.AwardWithholding - $q4.NetAtm)
$surplusAssets = $startingCash - $legacyCashMinimum
$initialWorkingCapital = $september.CurrentOther - $september.CurrentRestricted - $september.OperatingCurrentLiability
$fixedLiabilities = $september.LeaseLiability + $september.OtherLiability
$initialPlant = $september.Plant + $spentFraction * ($q4.Capex - $q4.TangibleDa)
$initialOther = $september.LongOther - $september.LongRestricted
$septemberNetAssets = $legacyCashMinimum + $september.LeaseAsset + $september.Plant + $september.Intangible + $initialWorkingCapital + $initialOther - $fixedLiabilities
$priorNetAssets = $septemberPrior.Assets - $septemberPrior.Liquid - $septemberPrior.Restricted - $septemberPrior.Liabilities + $septemberPrior.Derivative + $legacyCashMinimum
$financingFraction = $september.FundedDebt / $septemberNetAssets
$initialEquity = $septemberNetAssets + $initialPlant - $september.Plant - $september.FundedDebt

function Measure-Tax([decimal]$Income, [hashtable]$Carry, [bool]$UseExactCredit) {
    if ($Income -le 0D) {
        $Carry.New -= $Income
        return 0D
    }
    $deductible = .80D * $Income
    $fromFiled = [math]::Min($Carry.Filed, $deductible)
    $fromNew = [math]::Min($Carry.New, $deductible - $fromFiled)
    $Carry.Filed -= $fromFiled
    $Carry.New -= $fromNew
    $federal = .21D * ($Income - $fromFiled - $fromNew)
    $creditCeiling = .75D * $federal
    if ($UseExactCredit) { $creditCeiling = $federal - .25D * [math]::Max(0D, $federal - .025D) }
    $credit = [math]::Min($Carry.Credit, $creditCeiling)
    $Carry.Credit -= $credit
    return $federal + .03D * $Income - $credit
}

function Measure-Concern {
    param([hashtable]$Plan, [decimal]$Rate, [bool]$Premium, [bool]$UseExactCredit, [bool]$Freeze, [bool]$ExactFreeze, [switch]$NoBorrowing)
    $returnExplicit = $discount
    $returnTerminal = $Rate
    if ($Plan.Id -eq 'A' -and $Premium) {
        $returnExplicit = $publishedFactoryReturn
        $returnTerminal = $publishedFactoryReturn
    }
    $debtShare = $financingFraction
    if ($NoBorrowing) { $debtShare = 0D }
    $taxCarry = @{ Filed=$historicalNolUsable; New=0D; Credit=$historicalCreditsUsable }
    $equity = $initialEquity
    $plant = $initialPlant
    $ip = $september.Intangible
    $opOther = $initialOther
    $debt = $september.FundedDebt
    $working = $initialWorkingCapital
    $cashFlows = [System.Collections.Generic.List[object]]::new()
    $explicitValue = 0D
    $cumulativeCash = 0D
    $trough = 0D
    $scaleStart = 0D

    foreach ($year in 1..10) {
        $i = $year-1
        $mileT = $Plan.TTrucks[$i] * $Plan.TMiles[$i] / 1000D
        $mileD = $Plan.DTrucks[$i] * $Plan.DMiles[$i] / 1000D
        $revT = $mileT * $Plan.TFee[$i]
        $revD = $mileD * $Plan.DFee[$i]
        $direct = $mileT * $Plan.TCost[$i] + $mileD * $Plan.DCost[$i]
        $rnd = $Plan.RandD[$i]
        $overhead = $Plan.Sga[$i]
        $sbc = $Plan.Sbc[$i]
        $tangibleDa = $Plan.TangibleDa[$i]
        $legacyDa = $Plan.IntangibleDa[$i]
        $capex = $Plan.Capex[$i]
        $assetWriteOff = 0D
        if ($year -eq 1) {
            $scaleStart = $revT + $revD
            $revT = $revT * $calendar2027 + $q4.Revenue * $q4Remain
            $revD *= $calendar2027
            $direct = $direct * $calendar2027 + $q4.DirectCost * $q4Remain
            $rnd = $rnd * $calendar2027 + $q4.Rnd * $q4Remain
            $overhead = $overhead * $calendar2027 + $q4.Sga * $q4Remain
            $sbc = $sbc * $calendar2027 + $q4.Sbc * $q4Remain
            $tangibleDa = $tangibleDa * $calendar2027 + $q4.TangibleDa * $q4Remain
            $capex = $capex * $calendar2027 + $q4.Capex * $q4Remain
            $plant -= $Plan.PlantImpairment
            $ip -= $Plan.Impairment
            $assetWriteOff = $Plan.PlantImpairment + $Plan.Impairment
        }
        $sales = $revT + $revD
        $targetWorking = $sales * $Plan.NwcRatio[$i] - $Plan.AccrualOffset[$i]
        if ($Freeze -and $year -gt $fadeAnchor) {
            $anchor = $cashFlows[$fadeAnchor-1]
            $scale = $sales / $anchor.Sales
            $direct = $anchor.Direct * $scale
            $rnd = $anchor.RndBeforeDa * $scale
            $overhead = $anchor.Overhead * $scale
            $tangibleDa = $anchor.TangibleDa * $scale
            $capex = $anchor.Capex * $scale
            $targetWorking = $anchor.Working * $scale
            # Use equivalent recurring D&A once existing legacy amortization runs out.
            if ($ExactFreeze) { $tangibleDa = $anchor.TotalDa * $scale - $legacyDa }
        }
        $gross = $sales - $direct - .60D * $tangibleDa - $legacyDa
        # SBC is a memorandum figure already in operating expenses. It is not a cash-flow addback.
        $ebit = $gross - ($rnd + .40D * $tangibleDa) - $overhead
        if ($Freeze -and $ExactFreeze -and $year -gt $fadeAnchor) {
            $largestRatioDifference = @(
                [math]::Abs([decimal]($ebit/$sales - $anchor.Margin))
                [math]::Abs([decimal](($tangibleDa+$legacyDa)/$sales - $anchor.TotalDa/$anchor.Sales))
                [math]::Abs([decimal]($capex/$sales - $anchor.Capex/$anchor.Sales))
                [math]::Abs([decimal]($targetWorking/$sales - $anchor.Working/$anchor.Sales))
            ) | Measure-Object -Maximum
            if ($largestRatioDifference.Maximum -gt .00000001D) { throw "Frozen ratios drifted in $($Plan.Id) P$year." }
        }
        $interest = $debt * $treasury
        $tax = Measure-Tax ($ebit - $interest + $legacyDa) $taxCarry $UseExactCredit
        $netIncome = $ebit - $interest - $tax
        $workingSpend = $targetWorking - $working
        $maintenanceAndCapacity = $capex - $tangibleDa
        $otherSpend = 0D
        if ($year -gt $fadeAnchor) {
            $normalizedAfterTax = ($ebit + $legacyDa) * (1D - $benchmarkNetOperatingTax)
            $normalizedWorkingSpend = $targetWorking * $growth / (1D + $growth)
            $maturityInvestment = $normalizedAfterTax * ($growth / $returnExplicit)
            $otherSpend = ($maturityInvestment - $maintenanceAndCapacity - $normalizedWorkingSpend) *
                ($year - $fadeAnchor) / (10D - $fadeAnchor)
        }
        $netInvestment = $maintenanceAndCapacity - $legacyDa + $workingSpend + $otherSpend
        $newDebt = $netInvestment * $debtShare
        $ownerCf = $netIncome - $netInvestment + $newDebt
        $pv = $ownerCf / (Get-DiscountFactor $Rate $year)
        $explicitValue += $pv
        $cumulativeCash += $ownerCf
        $trough = [math]::Min($trough,$cumulativeCash)

        $plant += $maintenanceAndCapacity
        $ip -= $legacyDa
        $opOther += $otherSpend
        $debt += $newDebt
        $equity += $netIncome - $ownerCf - $assetWriteOff
        $currentAsset = 15D + .12D * $sales
        $currentLiability = $currentAsset - $targetWorking
        $assets = $legacyCashMinimum + $september.LeaseAsset + $plant + $ip + $opOther + $currentAsset
        $liabilities = $fixedLiabilities + $currentLiability + $debt
        $residual = $assets - $liabilities - $equity
        if ([math]::Abs([decimal]$residual) -gt .00000001D) { throw "Balance sheet failure in $($Plan.Id) P$year." }

        $cashFlows.Add([pscustomobject]@{ Period=$year; End=$asOf.AddYears($year); Sales=$sales; TaaS=$revT; DaaS=$revD; EBIT=$ebit;
            Direct=$direct; Gross=$gross; RndBeforeDa=$rnd; Overhead=$overhead; SbcMemo=$sbc; Margin=$ebit/$sales; Tax=$tax; NI=$netIncome;
            TangibleDa=$tangibleDa; LegacyDa=$legacyDa; TotalDa=$tangibleDa+$legacyDa; Capex=$capex; Working=$targetWorking; WorkingSpend=$workingSpend;
            OtherInvestment=$otherSpend; NetInvestment=$netInvestment; OwnerCf=$ownerCf; PV=$pv; Plant=$plant; IP=$ip; OtherAssets=$opOther;
            CurrentAssets=$currentAsset; CurrentLiabilities=$currentLiability; Assets=$assets; Liabilities=$liabilities; Equity=$equity; Check=$residual })
        $working = $targetWorking
    }

    $last = $cashFlows[9]
    $terminalSales = $last.Sales * (1D + $growth)
    $terminalEbit = $last.EBIT * (1D + $growth)
    $terminalNopat = $terminalEbit * (1D - $benchmarkNetOperatingTax)
    $terminalNetInvestment = $terminalNopat * ($growth / $returnTerminal)
    $terminalCapex = $last.Capex * (1D + $growth)
    $terminalDa = $last.TangibleDa * (1D + $growth)
    $terminalWorking = $last.Working * $growth
    $terminalOther = $terminalNetInvestment - $terminalCapex + $terminalDa - $terminalWorking
    if ($Rate -eq $discount -and [math]::Abs([decimal]($terminalOther-$last.OtherInvestment*(1D+$growth))) -gt .00000001D) {
        throw "Terminal reinvestment components failure in $($Plan.Id)."
    }
    $terminalInterest = $debt * $treasury
    $terminalIncome = $terminalNopat - $terminalInterest * (1D - $benchmarkNetOperatingTax)
    $terminalOwnerCf = $terminalIncome - (1D - $debtShare) * $terminalNetInvestment
    $terminalValue = $terminalOwnerCf / ($Rate - $growth)
    $terminalValuePv = $terminalValue / (Get-DiscountFactor $Rate 10)

    $finiteTax = 0D
    $finiteCarry = @{ Filed=0D; New=$taxCarry.New; Credit=0D }
    $futureEbit = $terminalEbit
    for ($year = 11; $year -le 210 -and $finiteCarry.New -gt 0D; $year++) {
        $futureTaxable = $futureEbit - $terminalInterest
        $finiteTax += ($futureTaxable*$benchmarkNetOperatingTax - (Measure-Tax $futureTaxable $finiteCarry $UseExactCredit)) /
            (Get-DiscountFactor $Rate $year)
        $futureEbit *= 1D + $growth
    }
    if ($finiteCarry.New -gt 0D) { throw "Finite tax runoff failure in $($Plan.Id)." }

    $equityValue = $explicitValue + $terminalValuePv + $finiteTax + $surplusAssets
    return [pscustomobject]@{ Id=$Plan.Id; Name=$Plan.Name; Probability=$Plan.Probability; Rows=$cashFlows; Cal27Sales=$scaleStart;
        PeakTotalFunding=-$trough; FundingAboveSurplus=[math]::Max(0D, -$trough-$surplusAssets);
        R=$returnTerminal; TSales=$terminalSales; TEbit=$terminalEbit; NOPAT=$terminalNopat; TNetInv=$terminalNetInvestment;
        TCapex=$terminalCapex; TDA=$terminalDa; TWc=$terminalWorking; TOther=$terminalOther; TOwnerCf=$terminalOwnerCf; TV=$terminalValue;
        PTV=$terminalValuePv; ExplicitPV=$explicitValue; FiniteTaxPV=$finiteTax; Equity=$equityValue;
        Unfloored=$equityValue/$shares; Floored=[math]::Max(0D,$equityValue)/$shares }
}

function Measure-Distress([decimal]$Rate) {
    $liquid = [math]::Max(0D,$startingCash-$distress.CashUse)
    $assets = $liquid + $distress.Plant + $distress.Technology + $distress.Collections
    $claims = $distress.WorkingClaims + $distress.LeaseSettlement + $distress.OtherClaims + $distress.WindDown
    $discounted = ($assets-$claims) / (Get-DiscountFactor $Rate $distress.Years)
    return [pscustomobject]@{ Cash=$liquid; Assets=$assets; Claims=$claims; PV=$discounted;
        Unfloored=$discounted/$shares; Floored=[math]::Max(0D,$discounted)/$shares }
}

function Write-Rows($Rows, [string[]]$Fields) {
    $Fields -join ' | '
    foreach ($row in $Rows) {
        ($Fields | ForEach-Object {
            if ($row.$_ -is [decimal]) { '{0:F6}' -f $row.$_ } else { [string]$row.$_ }
        }) -join ' | '
    }
}

$ltm = @{}
foreach ($line in $history) { $ltm[$line.Line] = $line.FY25 + $line.Latest - $line.Prior; '{0}: {1}' -f $line.Line,$ltm[$line.Line] }
$ltmWorking = -($ltm['Other assets cash effect'] + $ltm['Other liabilities cash effect'])
$ltmOwnerCashProxy = $ltm['Operating income'] + $ltm['D&A'] - $ltm['Physical capex'] - $ltmWorking
'LTM WC proxy {0:F2}; normalized owner cash proxy {1:F2}; operating cash flow after capex {2:F2}' -f $ltmWorking,$ltmOwnerCashProxy,($ltm['Operating cash flow']-$ltm['Physical capex'])
'r {0:P4}; g {1:P2}; shares {2:F6}; unrestricted liquidity {3:F6}; excess assets {4:F6}; L {5:P2}; P10 factor {6:F9}; past ROIC {7:P2}' -f $discount,$growth,$shares,$startingCash,$surplusAssets,$financingFraction,(Get-DiscountFactor $discount 10),($ltm['Operating income']/(($septemberNetAssets+$priorNetAssets)/2D))
'Q4 consumed {0}/{1}, remainder {2}/{1}; 2027 inside period 1 {3}/365' -f $bridgeDays,$quarterDays,($quarterDays-$bridgeDays),($asOf.AddYears(1)-$endOfFiscalYear).Days
$probabilityTotal = $distress.Probability
$beforeTotal = 0D
$afterMoatTotal = 0D
$correctedTotal = 0D
foreach ($plan in $scenarios) {
    $probabilityTotal += $plan.Probability
    $previous = Measure-Concern $plan $discount $true $false $false $false
    $moat = Measure-Concern $plan $discount $false $false $false $false
    $corrected = Measure-Concern $plan $discount $false $true $false $false
    $minus = Measure-Concern $plan ($discount-.01D) $false $true $false $false
    $plus = Measure-Concern $plan ($discount+.01D) $false $true $false $false
    $noDebt = Measure-Concern $plan $discount $false $true $false $false -NoBorrowing
    $oldFreeze = Measure-Concern $plan $discount $true $false $true $false
    $beforeFreezeFix = Measure-Concern $plan $discount $false $true $true $false
    $freeze = Measure-Concern $plan $discount $false $true $true $true
    $beforeTotal += $plan.Probability * $previous.Floored
    $afterMoatTotal += $plan.Probability * $moat.Floored
    $correctedTotal += $plan.Probability * $corrected.Floored
    "OUTCOME $($plan.Id) $($plan.Name)"
    'Original {0:F9} (unfloored {1:F9}); after moat {2:F9}; revised {3:F9} (unfloored {4:F9}); old freeze {5:F9}, before freeze fix {6:F9}, revised freeze {7:F9} unfloored' -f $previous.Floored,$previous.Unfloored,$moat.Floored,$corrected.Floored,$corrected.Unfloored,$oldFreeze.Unfloored,$beforeFreezeFix.Unfloored,$freeze.Unfloored
    'Sensitivities: minus {0:F9}; plus {1:F9}; no debt {2:F9}; exact freeze {3:F9}' -f $minus.Floored,$plus.Floored,$noDebt.Floored,$freeze.Floored
    'Calendar 2027 revenue {0:F4}; P5 {1:F4}; P10 {2:F4}; cumulative funding {3:F4}; beyond opening excess {4:F4}; P8 margin {5:P4}; P10 margin {6:P4}; delta EBIT/sales P4-5 {7:P2}' -f $corrected.Cal27Sales,$corrected.Rows[4].Sales,$corrected.Rows[9].Sales,$corrected.PeakTotalFunding,$corrected.FundingAboveSurplus,$corrected.Rows[7].Margin,$corrected.Rows[9].Margin,(($corrected.Rows[4].EBIT-$corrected.Rows[3].EBIT)/($corrected.Rows[4].Sales-$corrected.Rows[3].Sales))
    Write-Rows @($previous,$corrected) @('R','TSales','TEbit','NOPAT','TNetInv','TCapex','TDA','TWc','TOther','TOwnerCf','TV','PTV','ExplicitPV','FiniteTaxPV','Equity')
    if ($FullSchedule) { Write-Rows $corrected.Rows @('Period','TaaS','DaaS','Sales','EBIT','SbcMemo','Tax','NI','TotalDa','Capex','Working','WorkingSpend','OtherInvestment','NetInvestment','OwnerCf','PV','Plant','IP','OtherAssets','CurrentAssets','CurrentLiabilities','Assets','Liabilities','Equity','Check') }
}
$d = Measure-Distress $discount
$beforeTotal += $distress.Probability * $d.Floored
$afterMoatTotal += $distress.Probability * $d.Floored
$correctedTotal += $distress.Probability * $d.Floored
Write-Rows @($d) @('Cash','Assets','Claims','PV','Unfloored','Floored')
if ($probabilityTotal -ne 1D) { throw 'Outcome weights do not sum to one.' }
'Weighted {0:F10}; after moat {1:F10}; corrected {2:F10}; moat effect {3:F10}; tax effect {4:F10}; probability {5:P2}' -f $beforeTotal,$afterMoatTotal,$correctedTotal,($afterMoatTotal-$beforeTotal),($correctedTotal-$afterMoatTotal),$probabilityTotal

