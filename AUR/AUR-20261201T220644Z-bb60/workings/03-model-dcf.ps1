$ErrorActionPreference = 'Stop'

# USD millions, millions of paid miles, and USD per paid mile/share.
$treasury = [decimal]0.0493
$equityPremium = [decimal]0.0462
$growth = [decimal]0.0325
$shares = [decimal]'2164.6161262307692307692307692'
$baseRevenue = [decimal]9
$minimumCash = [decimal]100
$septemberUnrestricted = [decimal]1034
$septemberRestricted = [decimal]17
$septemberPpe = [decimal]189
$septemberTechnology = [decimal]617
$septemberOperatingLeaseAsset = [decimal]81
$septemberOperatingLeaseLiability = [decimal]80
$septemberOtherAssets = [decimal]86
$septemberOtherLiabilities = [decimal]108
$earnoutClaim = [decimal]23
$openingDebt = [decimal]0
$debtCost = [decimal]0
$q4CashUseGuide = [decimal]250
$preDateQuarterShare = [decimal]2 / [decimal]3
$preDateCapex = [decimal]50
$preDateDA = [decimal]6
$preDateWorkingCapital = [decimal]4
$confirmedPostSeptemberNetIssuance = [decimal]0
$federalRate = [decimal]0.21
$stateRate = [decimal]0.04
$filedFederalNol = [decimal]2688
$usableFederalNolShare = [decimal]0.75
$futureTaxLossShare = [decimal]0.75
$maxFederalNolOffset = [decimal]0.80
$filedFederalCredit = [decimal]248
$usableFederalCreditShare = [decimal]0.25
$creditMaxTaxShare = [decimal]0.75
$federalCreditLastPeriod = 10
$technologyEndPeriod = 9
$technologyFinalPeriodWeight = [decimal]0.58
$recoveryPeriod = 2
$distressBurnAfterValuation = [decimal]780
$distressRestrictedRecovery = [decimal]17
$distressPpeRecovery = [decimal]65
$distressIpRecovery = [decimal]40
$distressOtherRecovery = [decimal]15
$distressLeaseAndSupplierClaims = [decimal]140
$distressExitCosts = [decimal]100
$distressProbability = [decimal]0.20
# FY 2024 / FY 2025 ROIC inputs, same reclassification as September.
$historicalEquity = [decimal[]]@(1875,2140)
$historicalCashAndSecurities = [decimal[]]@(1223,1459)
$historicalRestricted = [decimal[]]@(16,14)
$historicalDerivatives = [decimal[]]@(48,19)
$historicalEbit = [decimal]-901

# P1: December 2026 stub plus January-November 2027. DaaS/TaaS counts are
# revenue-active average trucks in the 2027 portion, miles are annualized.
$decemberTaasRevenue = [decimal]1.2
$decemberFixedService = [decimal]4
$decemberRD = [decimal]70
$decemberSGA = [decimal]15
$decemberPhysicalDA = [decimal]3
$decemberCapex = [decimal]25
$p1YearFraction = [decimal]11 / [decimal]12
$cases = @(
    @{
        Id='A'; Probability=[decimal]0.25; Years=20; PreFade=16; FadeStart=17
        ProtectedReturn=[decimal]0; Impairment=[decimal]0
        P1TTrucks=260; P1TMiles=160000; P1DTrucks=260; P1DMiles=185000
        P1JanNov=[decimal[]]@(33,760,155,34,115)
        TM=[decimal[]]@(0,68,65,55,42,35,32,30,28,26)
        DM=[decimal[]]@(0,220,655,1450,2650,4300,6000,7850,9700,11300)
        TP=[decimal[]]@(2,2.03,2.06,2.09,2.12,2.15,2.18,2.21,2.24,2.27)
        DP=[decimal[]]@(.85,.86,.87,.88,.90,.91,.92,.93,.94,.95)
        TC=[decimal[]]@(1.93,1.76,1.63,1.58,1.57,1.59,1.61,1.63,1.65,1.67)
        DC=[decimal[]]@(.65,.56,.49,.45,.43,.42,.42,.425,.435,.445)
        Service=[decimal[]]@(37,44,52,61,70,82,94,108,123,140)
        RD=[decimal[]]@(830,900,950,985,1050,1130,1240,1350,1480,1600)
        SGA=[decimal[]]@(170,180,205,250,320,410,510,630,750,850)
        DA=[decimal[]]@(37,48,62,78,95,118,140,162,184,205)
        Capex=[decimal[]]@(140,150,165,185,210,270,340,440,500,570)
        WcFront=[decimal[]]@(-20,20)
        WcRatio=[decimal]0.08
        LongMilesGrowth=[decimal[]]@(.14,.12,.10,.085,.07,.06,.05,.046,.04,.036)
        LongDRatio=[decimal[]]@(.148,.142,.136,.131,.128,.126,.126,.126,.126,.126)
        LongSgaRatio=[decimal[]]@(.080,.081,.082,.083,.084,.085,.086,.087,.088,.089)
        LongDirectRatio=[decimal[]]@(.470,.468,.467,.466,.465,.465,.470,.475,.480,.485)
        LongPriceGrowth=[decimal]0.01
        LongServiceRatio=[decimal]0.013; LongDARatio=[decimal]0.018
        LongCapexRatio=[decimal]0.053; StablePhysicalCapexRatio=[decimal]0.02
        Weigh5=[decimal]3645; Weigh10=[decimal]11137.5
    },
    @{
        Id='B'; Probability=[decimal]0.35; Years=10; PreFade=8; FadeStart=9
        ProtectedReturn=[decimal]0; Impairment=[decimal]0
        P1TTrucks=230; P1TMiles=150000; P1DTrucks=140; P1DMiles=165000
        P1JanNov=[decimal[]]@(32,730,150,32,100)
        TM=[decimal[]]@(0,65,62,54,46,40,34,30,26,24)
        DM=[decimal[]]@(0,135,370,715,1150,1690,2190,2690,3080,3200)
        TP=[decimal[]]@(2,2.03,2.06,2.09,2.12,2.15,2.18,2.21,2.24,2.27)
        DP=[decimal[]]@(.78,.78,.76,.74,.72,.71,.705,.70,.695,.695)
        TC=[decimal[]]@(1.96,1.81,1.72,1.66,1.65,1.66,1.67,1.68,1.69,1.70)
        DC=[decimal[]]@(.68,.60,.54,.49,.46,.425,.387,.383,.397,.407)
        Service=[decimal[]]@(36,44,48,50,49,48,46,45,46,47)
        RD=[decimal[]]@(800,805,760,655,545,455,357,356,407,460)
        SGA=[decimal[]]@(165,170,172,175,177,180,185,188,195,199)
        DA=[decimal[]]@(35,47,56,62,64,61,57,54,52,51)
        Capex=[decimal[]]@(125,130,130,115,100,93,90,95,98,100)
        WcFront=[decimal[]]@(-20,10)
        WcRatio=[decimal]0.065
        Weigh5=[decimal]1260; Weigh10=[decimal]3150
    },
    @{
        Id='C'; Probability=[decimal]0.20; Years=10; PreFade=8; FadeStart=9
        ProtectedReturn=[decimal]0; Impairment=[decimal]500
        P1TTrucks=200; P1TMiles=135000; P1DTrucks=0; P1DMiles=0
        P1JanNov=[decimal[]]@(22,220,60,29,60)
        TM=[decimal[]]@(0,46,74,110,147,183,216,242,258,269)
        DM=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        TP=[decimal[]]@(2.05,2.08,2.10,2.13,2.16,2.19,2.22,2.25,2.27,2.29)
        DP=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        TC=[decimal[]]@(1.98,1.91,1.85,1.78,1.73,1.69,1.66,1.64,1.69,1.72)
        DC=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Service=[decimal[]]@(26,23,21,20,18,17,16,16,17,17)
        RD=[decimal[]]@(290,105,63,40,36,34,33,32,33,34)
        SGA=[decimal[]]@(75,45,38,31,29,30,31,32,34,35)
        DA=[decimal[]]@(32,35,36,36,37,38,39,40,41,42)
        Capex=[decimal[]]@(85,60,50,55,60,65,68,70,72,70)
        WcFront=[decimal[]]@(-5,5)
        WcRatio=[decimal]0.09
        Weigh5=[decimal]350; Weigh10=[decimal]700
    }
)

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100) {
    throw 'Known two-period discount check failed.'
}
$rate = $treasury + $equityPremium
$statRate = $federalRate + $stateRate
$sepWc = $septemberOtherAssets - $septemberRestricted - $septemberOtherLiabilities
$sepIC = $minimumCash + $septemberPpe + $septemberTechnology + $sepWc +
    $septemberOperatingLeaseAsset - $septemberOperatingLeaseLiability
$leverage = $openingDebt / $sepIC
$unrestricted = $septemberUnrestricted - $q4CashUseGuide * $preDateQuarterShare + $confirmedPostSeptemberNetIssuance
$excess = $unrestricted - $minimumCash
$openingPpe = $septemberPpe + $preDateCapex - $preDateDA
$openingWc = $sepWc + $preDateWorkingCapital
$openingIC = $sepIC + $preDateCapex - $preDateDA + $preDateWorkingCapital
$pastIC = [decimal[]]@(for ($j=0; $j -lt 2; $j++) {
    $historicalEquity[$j] - ($historicalCashAndSecurities[$j] - $minimumCash) -
        $historicalRestricted[$j] + $historicalDerivatives[$j]
})
$pastRoic = $historicalEbit / (($pastIC[0] + $pastIC[1]) / [decimal]2)

function Get-Drivers($case) {
    $previous = $null
    for ($i=0; $i -lt $case.Years; $i++) {
        if ($i -lt 10) {
            $tm = $case.TM[$i]
            $dm = $case.DM[$i]
            if ($i -eq 0) {
                $tm = $decemberTaasRevenue / $case.TP[$i] +
                    [decimal]$case.P1TTrucks * [decimal]$case.P1TMiles * $p1YearFraction / [decimal]1000000
                $dm = [decimal]$case.P1DTrucks * [decimal]$case.P1DMiles * $p1YearFraction / [decimal]1000000
            }
            $tp=$case.TP[$i]; $dp=$case.DP[$i]; $tc=$case.TC[$i]; $dc=$case.DC[$i]
            $service=$case.Service[$i]; $rd=$case.RD[$i]; $sga=$case.SGA[$i]
            $da=$case.DA[$i]; $capex=$case.Capex[$i]
            if ($i -eq 0) {
                $service=$decemberFixedService+$case.P1JanNov[0]
                $rd=$decemberRD+$case.P1JanNov[1]
                $sga=$decemberSGA+$case.P1JanNov[2]
                $da=$decemberPhysicalDA+$case.P1JanNov[3]
                $capex=$decemberCapex+$case.P1JanNov[4]
            }
        } else {
            $j = $i - 10
            $tm = $previous.TaasMiles * [decimal]0.97
            $dm = $previous.DaasMiles * ([decimal]1 + $case.LongMilesGrowth[$j])
            $tp = $previous.TaasFee * ([decimal]1 + $case.LongPriceGrowth)
            $dp = $previous.DaasFee * ([decimal]1 + $case.LongPriceGrowth)
            $tc = $previous.TaasCost * ([decimal]1 + $case.LongPriceGrowth)
            $dc = $dp * $case.LongDirectRatio[$j]
            $revenue = $tm*$tp + $dm*$dp
            $service=$revenue*$case.LongServiceRatio
            $rd=$revenue*$case.LongDRatio[$j]
            $sga=$revenue*$case.LongSgaRatio[$j]
            $da=$revenue*$case.LongDARatio
            $capex=$revenue*$case.LongCapexRatio
        }
        $revenue = $tm*$tp + $dm*$dp
        $previous = [pscustomobject]@{
            TaasMiles=$tm; DaasMiles=$dm; TaasFee=$tp; DaasFee=$dp
            TaasCost=$tc; DaasCost=$dc; Revenue=$revenue
            Service=$service; RD=$rd; SGA=$sga; PhysicalDA=$da; RawCapex=$capex
        }
        $previous
    }
}

function Get-DCF($case, [decimal]$discountRate, [decimal]$borrowingShare, [bool]$freezeRatios) {
    $drivers = @(Get-Drivers $case)
    $rows = @()
    $ppe=$openingPpe; $technology=$septemberTechnology; $wc=$openingWc
    $otherCapital=[decimal]0
    $leaseAsset=$septemberOperatingLeaseAsset; $leaseLiab=$septemberOperatingLeaseLiability
    $debt=$openingDebt; $bookEquity=$openingIC-$openingDebt
    $nol=$filedFederalNol*$usableFederalNolShare
    $credit=$filedFederalCredit*$usableFederalCreditShare
    $discount=[decimal]1; $ownerPv=[decimal]0; $cumOwner=[decimal]0
    $peakFunding=[decimal]0; $priorRevenue=$baseRevenue
    $returnOnCapital = $discountRate
    if ($case.ProtectedReturn -gt 0) { $returnOnCapital = $case.ProtectedReturn }

    $amortWeight = [decimal]0
    for ($i=0; $i -lt $technologyEndPeriod; $i++) {
        $weight=$drivers[$i].Revenue
        if ($i -eq $technologyEndPeriod-1) { $weight *= $technologyFinalPeriodWeight }
        $amortWeight += $weight
    }
    $openingAmortizable = $technology-$case.Impairment
    for ($i=0; $i -lt $case.Years; $i++) {
        $p=$i+1; $d=$drivers[$i]; $rev=$d.Revenue
        $impairment=[decimal]0
        if ($p -eq 1) { $impairment=$case.Impairment }
        $amort=[decimal]0
        if ($p -lt $technologyEndPeriod) {
            $amort=$openingAmortizable*$rev/$amortWeight
        } elseif ($p -eq $technologyEndPeriod) {
            $amort=$technology
        }
        $cashService=$d.TaasMiles*$d.TaasCost+$d.DaasMiles*$d.DaasCost+$d.Service
        $physicalDa=$d.PhysicalDA
        $normRD=$d.RD; $sga=$d.SGA
        # A special cash cost to resize C, included in owner cash and taxes.
        $exitCost=[decimal]0
        if ($case.Id -eq 'C' -and $p -eq 1) { $exitCost=[decimal]85 }
        $targetWc=$case.WcRatio*$rev
        if ($p -le $case.WcFront.Count) { $targetWc=$case.WcFront[$i] }

        if ($freezeRatios -and $p -gt $case.PreFade) {
            $anchor=$rows[$case.PreFade-1]
            # Preserve total D&A and operating profit ratios while any legacy
            # amortization still runs off on its own schedule.
            $physicalDa=$anchor.DA/$anchor.Revenue*$rev-$amort
            $normRD=$anchor.RD/$anchor.Revenue*$rev
            $sga=$anchor.SGA/$anchor.Revenue*$rev
            $cashService=$rev-($anchor.Ebit/$anchor.Revenue*$rev)-$normRD-$sga-$physicalDa-$amort
            $targetWc=$anchor.WorkingCapital/$anchor.Revenue*$rev
        }
        $da=$physicalDa+$amort
        $gross=$rev-$cashService-$da
        $ebit=$gross-$normRD-$sga
        $wcInvestment=$targetWc-$wc
        $capex=$d.RawCapex
        $otherInvestment=[decimal]0
        if ($freezeRatios -and $p -gt $case.PreFade) {
            $capex=$anchor.Capex/$anchor.Revenue*$rev
        } elseif ($p -ge $case.FadeStart) {
            $fade=[decimal]($p-$case.FadeStart+1)/[decimal]($case.Years-$case.FadeStart+1)
            # Gross capex consistent with the assumed marginal return as
            # stable growth takes over, with D&A and NWC ratios preserved.
            $stableCapex=$da+$growth/$returnOnCapital*$ebit*([decimal]1-$statRate)-
                $targetWc*$growth/([decimal]1+$growth)
            $stablePhysicalCapex=$stableCapex
            if ($null -ne $case.StablePhysicalCapexRatio) {
                $stablePhysicalCapex=$rev*$case.StablePhysicalCapexRatio
            }
            $capex=$capex*([decimal]1-$fade)+$stablePhysicalCapex*$fade
            $otherInvestment=($stableCapex-$stablePhysicalCapex)*$fade
        }
        $netInvestment=$capex-$da+$wcInvestment+$otherInvestment
        $borrowing=$borrowingShare*$netInvestment
        $interest=$debt*$debtCost
        $taxIncome=$ebit-$interest-$exitCost
        $taxable=[Math]::Max([decimal]0,$taxIncome)
        $nolUsed=[Math]::Min($nol,$maxFederalNolOffset*$taxable)
        $nol=$nol-$nolUsed+[Math]::Max([decimal]0,-$taxIncome)*$futureTaxLossShare
        $federalTax=($taxable-$nolUsed)*$federalRate
        $creditUsed=[decimal]0
        if ($p -le $federalCreditLastPeriod) {
            $creditUsed=[Math]::Min($credit,$federalTax*$creditMaxTaxShare)
            $credit-=$creditUsed
        } else { $credit=[decimal]0 }
        $tax=$federalTax-$creditUsed+$stateRate*$taxable
        $netIncome=$taxIncome-$tax-$impairment
        $normalizedNi=$taxIncome-$tax
        $owner=$normalizedNi-$netInvestment+$borrowing
        $discount*=[decimal]1+$discountRate
        $pv=$owner/$discount
        $ownerPv+=$pv; $cumOwner+=$owner
        $peakFunding=[Math]::Max($peakFunding,-$cumOwner-$excess)

        $ppe+=$capex-$physicalDa; $technology-=$amort+$impairment
        $otherCapital+=$otherInvestment
        $wc=$targetWc; $debt+=$borrowing
        # Positive owner cash is distributable, negative cash requires an
        # owner contribution with the share count held constant.
        $bookEquity+=$netIncome-$owner
        $assets=$minimumCash+$ppe+$technology+$otherCapital+$leaseAsset+[Math]::Max([decimal]0,$wc)
        $operatingLiabs=$leaseLiab+[Math]::Max([decimal]0,-$wc)
        $gap=$assets-$operatingLiabs-$debt-$bookEquity
        if ([Math]::Abs($gap) -gt [decimal]0.00000001 -or $ppe -lt 0 -or
            $technology -lt [decimal]-0.00000001 -or $physicalDa -lt 0) {
            throw "Invalid balance for $($case.Id), period $p, gap $gap."
        }
        $rows += [pscustomobject]@{
            P=$p; TaasMiles=$d.TaasMiles; DaasMiles=$d.DaasMiles
            TaasFee=$d.TaasFee; DaasFee=$d.DaasFee
            TaasRevenue=$d.TaasMiles*$d.TaasFee; DaasRevenue=$d.DaasMiles*$d.DaasFee
            Revenue=$rev; Growth=$rev/$priorRevenue-1
            CashService=$cashService; Gross=$gross; RD=$normRD; SGA=$sga
            Ebit=$ebit; Margin=$ebit/$rev; Impairment=$impairment; ExitCost=$exitCost
            Interest=$interest; Tax=$tax; NolUsed=$nolUsed; CreditUsed=$creditUsed; Nol=$nol
            NetIncome=$netIncome; NormalizedNi=$normalizedNi; DA=$da
            Capex=$capex; WcInvestment=$wcInvestment; OtherInvestment=$otherInvestment
            NetBorrowing=$borrowing; OwnerCF=$owner; PV=$pv; Discount=1/$discount
            PPE=$ppe; Technology=$technology; OtherCapital=$otherCapital; WorkingCapital=$wc; Assets=$assets
            OperatingLiabs=$operatingLiabs; Debt=$debt; BookEquity=$bookEquity; Gap=$gap
        }
        $priorRevenue=$rev
    }
    $last=$rows[-1]
    $terminalRevenue=$last.Revenue*([decimal]1+$growth)
    $terminalEbit=$terminalRevenue*$last.Margin
    $terminalNopat=$terminalEbit*([decimal]1-$statRate)
    $terminalInterest=$last.Debt*$debtCost
    $terminalNi=($terminalEbit-$terminalInterest)*([decimal]1-$statRate)
    $terminalDA=$last.DA/$last.Revenue*$terminalRevenue
    $terminalCapex=$last.Capex/$last.Revenue*$terminalRevenue
    $terminalWc=$last.WorkingCapital*$growth
    $terminalInvestment=$growth/$returnOnCapital*$terminalNopat
    $terminalOther=$terminalInvestment-($terminalCapex-$terminalDA+$terminalWc)
    if (-not $freezeRatios -and
        [Math]::Abs($terminalOther-$last.OtherInvestment*([decimal]1+$growth)) -gt [decimal]0.00000001) {
        throw "Terminal ratios do not reconcile for $($case.Id)."
    }
    $terminalOwner=$terminalNi-$terminalInvestment+$borrowingShare*$terminalInvestment
    $terminalValue=$terminalOwner/($discountRate-$growth)
    $terminalPv=$terminalValue/$discount
    # Existing NOLs generate a finite cash benefit after the forecast.
    # The perpetuity itself remains at the fully taxed, sustainable rate.
    $taxShieldPv=[decimal]0; $tailNol=$nol; $tailP=$case.Years
    $tailEbit=$last.Ebit; $tailDiscount=$discount
    while ($tailNol -gt 0 -and $tailEbit -gt 0) {
        $tailP++
        $tailEbit *= [decimal]1+$growth
        $tailDiscount *= [decimal]1+$discountRate
        $tailUsed=[Math]::Min($tailNol,$maxFederalNolOffset*$tailEbit)
        $tailNol-=$tailUsed
        $taxShieldPv+=$tailUsed*$federalRate/$tailDiscount
    }
    $equity=$ownerPv+$terminalPv+$taxShieldPv+$excess-$earnoutClaim
    [pscustomobject]@{
        ID=$case.Id; Rows=$rows; Rate=$discountRate; R=$returnOnCapital
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat
        TerminalNI=$terminalNi; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex
        TerminalWc=$terminalWc; TerminalOther=$terminalOther; TerminalInvestment=$terminalInvestment
        ReinvestmentShare=$terminalInvestment/$terminalNopat
        TerminalOwner=$terminalOwner; TerminalValue=$terminalValue; TerminalPV=$terminalPv
        OwnerPV=$ownerPv; TaxShieldPV=$taxShieldPv; NolTailLastPeriod=$tailP; PeakFunding=$peakFunding; Equity=$equity
        Unfloored=$equity/$shares; Value=[Math]::Max([decimal]0,$equity/$shares)
        WeighDiff5=$rows[4].Revenue/$case.Weigh5-1; WeighDiff10=$rows[9].Revenue/$case.Weigh10-1
    }
}

function Write-Rows($rows, $fields, [int]$digits=1) {
    ('| ' + ($fields -join ' | ') + ' |')
    ('|' + (':---:|' * $fields.Count))
    foreach ($row in $rows) {
        $values = foreach ($field in $fields) {
            $value=$row.$field
            if ($value -is [decimal]) { $value.ToString("F$digits",[cultureinfo]::InvariantCulture) }
            else { $value }
        }
        ('| ' + ($values -join ' | ') + ' |')
    }
}

$distressCash=$unrestricted-$distressBurnAfterValuation
$distressNet=$distressCash+$distressRestrictedRecovery+$distressPpeRecovery+
    $distressIpRecovery+$distressOtherRecovery-$distressLeaseAndSupplierClaims-$distressExitCosts
$distressDiscount=[decimal]1
for ($p=1; $p -le $recoveryPeriod; $p++) { $distressDiscount*=[decimal]1+$rate }
$distressUnfloored=$distressNet/$distressDiscount/$shares
$distressValue=[Math]::Max([decimal]0,$distressUnfloored)
$probability=$distressProbability
$weighted=$distressProbability*$distressValue
[pscustomobject]@{
    R=$rate; G=$growth; Shares=$shares; Unrestricted=$unrestricted; Excess=$excess
    OpeningPPE=$openingPpe; OpeningWorkingCapital=$openingWc; SepIC=$sepIC
    OpeningIC=$openingIC; L=$leverage; FY24IC=$pastIC[0]; FY25IC=$pastIC[1]
    FY25ROIC=$pastRoic; DistressCash=$distressCash; DistressResidual=$distressNet
    DistressUnfloored=$distressUnfloored; DistressValue=$distressValue
} | Format-List
foreach ($case in $cases) {
    $result=Get-DCF $case $rate $leverage $false
    $low=Get-DCF $case ($rate-[decimal]0.01) $leverage $false
    $high=Get-DCF $case ($rate+[decimal]0.01) $leverage $false
    $noDebt=Get-DCF $case $rate ([decimal]0) $false
    $frozen=Get-DCF $case $rate $leverage $true
    $probability+=$case.Probability
    $weighted+=$case.Probability*$result.Value
    $result | Select-Object * -ExcludeProperty Rows | Format-List
    [pscustomobject]@{
        Low=$low.Value; High=$high.Value; NoDebt=$noDebt.Value; Frozen=$frozen.Value
        LowRaw=$low.Unfloored; HighRaw=$high.Unfloored; FrozenRaw=$frozen.Unfloored
        PreFade=$case.PreFade; FrozenInvestment=$frozen.TerminalInvestment
        FrozenNopat=$frozen.TerminalNopat; FrozenTerminalOther=$frozen.TerminalOther
    } | Format-List
    $reportRows=foreach ($row in $result.Rows) {
        $row | Add-Member -NotePropertyName MarginPct -NotePropertyValue ($row.Margin*100)
        $row | Add-Member -NotePropertyName GrowthPct -NotePropertyValue ($row.Growth*100)
        $row
    }
    Write-Rows $reportRows @('P','TaasMiles','DaasMiles','TaasFee','DaasFee','TaasRevenue','DaasRevenue','Revenue','GrowthPct') 2
    Write-Rows $reportRows @('P','CashService','Gross','RD','SGA','Ebit','MarginPct','Tax','NetIncome','NormalizedNi')
    Write-Rows $reportRows @('P','DA','Capex','WcInvestment','OtherInvestment','OwnerCF','PV','PPE','Technology','OtherCapital','WorkingCapital','Assets','OperatingLiabs','BookEquity')
    Write-Rows $reportRows @('P','NolUsed','CreditUsed','Nol','Impairment','ExitCost','NetBorrowing','Gap')
}
if ($probability -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
"Probability-weighted value per share: $weighted"
