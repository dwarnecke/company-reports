param([ValidateSet('Audit','Tax','Credit','Corrected')][string]$Mode='Corrected')
$ErrorActionPreference='Stop'
# Aurora Forms 10-K and 10-Q as of December 1 2026, USD millions.
# Columns in history are FY25, 9M26, 9M25. Financing claims are separate.
$history=[ordered]@{
 Revenue=@(3,6,2); CostOfRevenue=@(17,21,11); RD=@(745,609,551); SGA=@(142,143,103)
 EBIT=@(-901,-767,-663); NetIncome=@(-816,-727,-610); DA=@(30,18,17); Capex=@(31,92,23)
 SBC=@(188,160,140); OtherAssetCashEffect=@(-9,-2,-6); OtherLiabilityCashEffect=@(67,2,46)
 DerivativeGain=@(29,-4,12); OtherIncome=@(56,44,41); OperatingCash=@(-581,-554,-435)
}
$balance=@{ Cash=141; Investments=893; Restricted=17; PPE=189; Tech=617; Rou=81;
 Lease=80; OtherAssets=86; OtherLiabs=108; Earnout=23; Debt=0 }
$quarterUse=[decimal]250
$pastMonths=[decimal]2
$operatingCash=[decimal]100
$preCapex=[decimal]50
$preDA=[decimal]6
$preWC=[decimal]4
$inheritedShares=[decimal]'2164.6161262307692307692307692'
# 2024 prospectus supplement, S-7 to S-10, and Q3 2026 10-Q, Notes 7 and 10.
$sponsorEarnoutShares=[decimal]5.162315
$shares=$inheritedShares
if ($Mode -eq 'Corrected') { $shares-=$sponsorEarnoutShares }
$treasury=[decimal]0.0493
$erp=[decimal]0.0462
$g=[decimal]0.0325
$state=[decimal]0.04
$federal=[decimal]0.21
$startingNol=[decimal]2688*[decimal]0.75
$lossCarried=[decimal]0.75
$nolLimit=[decimal]0.80
$startingCredit=[decimal]248*[decimal]0.25
$creditLimit=[decimal]0.75
$lastCredit=10
# First reported expiry is in fiscal 2037. Continue the existing haircut and
# tax cap one more period. The remaining credit vintages are unavailable.
$additionalCreditPeriods=0
if ($Mode -in @('Credit','Corrected')) { $additionalCreditPeriods=1 }
$lastAmort=9
$amortFraction=[decimal]0.58
$dec=@{Revenue=[decimal]1.2; Service=4; RD=70; SGA=15; DA=3; Capex=25}
$daasFeeChange=[decimal]-0.05
$distress=@{Probability=[decimal]0.20; P=2; Burn=780; PPE=65; IP=40; Other=15;
 Restricted=17; Claims=140; Exit=100}
# Stated scenario drivers from Model, with the Reinforce fee correction below.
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


if ([decimal]121/([decimal]1.1*[decimal]1.1) -ne 100) { throw 'Discount self-check failed' }
$ttm=[ordered]@{}
foreach ($name in $history.Keys) {
    $n=$history[$name]
    $ttm[$name]=[decimal]$n[0]+[decimal]$n[1]-[decimal]$n[2]
}
$ttm.Gross=$ttm.Revenue-$ttm.CostOfRevenue
$ttm.NwcInvestment=-($ttm.OtherAssetCashEffect+$ttm.OtherLiabilityCashEffect)
$ttm.NormalizedOperatingIncome=$ttm.NetIncome-$ttm.DerivativeGain-$ttm.OtherIncome
$ttm.CashAfterCapex=$ttm.OperatingCash-$ttm.Capex
$ttm.OwnerCashProxy=$ttm.NormalizedOperatingIncome+$ttm.DA-$ttm.Capex-$ttm.NwcInvestment
if ($ttm.Gross-$ttm.RD-$ttm.SGA -ne $ttm.Ebit -or $ttm.NormalizedOperatingIncome -ne $ttm.Ebit) {
    throw 'Trailing operating bridge fails'
}
$wco=[decimal]($balance.OtherAssets-$balance.Restricted-$balance.OtherLiabs)
$septCapital=$operatingCash+$wco+$balance.PPE+$balance.Tech+$balance.Rou-$balance.Lease
$openingPpe=$balance.PPE+$preCapex-$preDA
$openingWc=$wco+$preWC
$cash=$balance.Cash+$balance.Investments-$quarterUse*$pastMonths/3
$excess=$cash-$operatingCash
$L=[decimal]$balance.Debt/$septCapital
$rate=$treasury+$erp

function Build-OperatingInputs($case) {
    $running=@()
    $ownsCustomerTrucks=$case.Id -in @('A','B')
    for ($p=1; $p -le $case.Years; $p++) {
        $k=$p-1
        if ($p -le 10) {
            $tMiles=$case.TM[$k]; $dMiles=$case.DM[$k]
            $tFee=$case.TP[$k]; $dFee=$case.DP[$k]
            if ($ownsCustomerTrucks) { $dFee+=$daasFeeChange*$k/9 }
            $tCost=$case.TC[$k]; $dCost=$case.DC[$k]
            $fixed=$case.Service[$k]; $research=$case.RD[$k]; $overhead=$case.SGA[$k]
            $physicalDA=$case.DA[$k]; $rawCapex=$case.Capex[$k]
            if ($p -eq 1) {
                $tMiles=$dec.Revenue/$tFee+[decimal]($case.P1TTrucks*$case.P1TMiles)*11/12000000
                $dMiles=[decimal]($case.P1DTrucks*$case.P1DMiles)*11/12000000
                $fixed=$dec.Service+$case.P1JanNov[0]
                $research=$dec.RD+$case.P1JanNov[1]
                $overhead=$dec.SGA+$case.P1JanNov[2]
                $physicalDA=$dec.DA+$case.P1JanNov[3]
                $rawCapex=$dec.Capex+$case.P1JanNov[4]
            }
            $rev=$tMiles*$tFee+$dMiles*$dFee
        } else {
            $j=$p-11
            $tMiles*=[decimal]0.97
            $dMiles*=([decimal]1+$case.LongMilesGrowth[$j])
            $escalator=[decimal]1+$case.LongPriceGrowth
            $tFee*=$escalator; $dFee*=$escalator; $tCost*=$escalator
            $dCost=$dFee*$case.DP[9]/($case.DP[9]+$daasFeeChange)*$case.LongDirectRatio[$j]
            $rev=$tMiles*$tFee+$dMiles*$dFee
            $fixed=$rev*$case.LongServiceRatio
            $research=$rev*$case.LongDRatio[$j]
            $overhead=$rev*$case.LongSgaRatio[$j]
            $physicalDA=$rev*$case.LongDARatio
            $rawCapex=$rev*$case.LongCapexRatio
        }
        $running += [pscustomobject]@{P=$p; Rev=$rev; Tm=$tMiles; Dm=$dMiles; Tp=$tFee; Dp=$dFee;
            Direct=$tMiles*$tCost+$dMiles*$dCost; Fixed=$fixed; RD=$research; SGA=$overhead;
            PhysicalDA=$physicalDA; RawCapex=$rawCapex}
    }
    $running
}

function Test-Scenario($case,[decimal]$discountRate,[decimal]$debtShare,[bool]$frozen,[bool]$stateDeductible) {
    $lines=@(Build-OperatingInputs $case)
    $normalTax=$state+$federal
    if ($stateDeductible) { $normalTax-=$state*$federal }
    $weights=[decimal]0
    for ($j=0;$j -lt $lastAmort;$j++) {
        $fraction=[decimal]1
        if ($j+1 -eq $lastAmort) { $fraction=$amortFraction }
        $weights+=$lines[$j].Rev*$fraction
    }
    $taxLosses=$startingNol; $taxCredits=$startingCredit
    $issuedCashFlow=[decimal]0; $peak=[decimal]0; $pv=[decimal]0; $factor=[decimal]1
    $ppe=$openingPpe; $nwc=$openingWc; $tech=[decimal]$balance.Tech; $build=[decimal]0; $debt=[decimal]$balance.Debt
    $capital=$operatingCash+$ppe+$nwc+$tech+$balance.Rou-$balance.Lease-$debt
    $rows=@()
    foreach ($inputLine in $lines) {
        $p=$inputLine.P; $rev=$inputLine.Rev
        $impairment=[decimal]0; $resize=[decimal]0
        if ($p -eq 1) {
            $impairment=$case.Impairment
            if ($case.Id -eq 'C') { $resize=85 }
        }
        $amort=[decimal]0
        if ($p -lt $lastAmort) { $amort=($balance.Tech-$case.Impairment)*$rev/$weights }
        if ($p -eq $lastAmort) { $amort=$tech }
        $physicalDA=$inputLine.PhysicalDA
        $da=$physicalDA+$amort
        $ebit=$rev-$inputLine.Direct-$inputLine.Fixed-$inputLine.RD-$inputLine.SGA-$da
        $targetNwc=$rev*$case.WcRatio
        if ($p -le $case.WcFront.Count) { $targetNwc=$case.WcFront[$p-1] }
        $capex=$inputLine.RawCapex; $other=[decimal]0
        if ($frozen -and $p -gt $case.PreFade) {
            $anchor=$rows[$case.PreFade-1]
            $ebit=$rev*$anchor.Ebit/$anchor.Rev
            $da=$rev*$anchor.DA/$anchor.Rev
            $physicalDA=$da-$amort
            $targetNwc=$rev*$anchor.EndNwc/$anchor.Rev
            $capex=$rev*$anchor.Capex/$anchor.Rev
        } elseif ($p -ge $case.FadeStart) {
            $alpha=[decimal]($p-$case.FadeStart+1)/[decimal]($case.Years-$case.FadeStart+1)
            $sustainableTotal=$da+$g/$discountRate*$ebit*(1-$normalTax)-$targetNwc*$g/(1+$g)
            $sustainablePhysical=$sustainableTotal
            if ($null -ne $case.StablePhysicalCapexRatio) { $sustainablePhysical=$rev*$case.StablePhysicalCapexRatio }
            $capex=(1-$alpha)*$capex+$alpha*$sustainablePhysical
            $other=$alpha*($sustainableTotal-$sustainablePhysical)
        }
        $changeNwc=$targetNwc-$nwc
        $invest=$capex+$other+$changeNwc-$da
        $borrowing=$debtShare*$invest
        $pretax=$ebit-$resize
        $stateTax=$state*[Math]::Max([decimal]0,$pretax)
        $federalIncome=$pretax
        if ($stateDeductible) { $federalIncome-=$stateTax }
        $federalBase=[Math]::Max([decimal]0,$federalIncome)
        $offset=[Math]::Min($taxLosses,$nolLimit*$federalBase)
        $taxLosses=$taxLosses-$offset+$lossCarried*[Math]::Max([decimal]0,-$federalIncome)
        $fedTax=$federal*($federalBase-$offset)
        $creditUsed=[decimal]0
        if ($p -le $lastCredit) { $creditUsed=[Math]::Min($taxCredits,$creditLimit*$fedTax) }
        $taxCredits-=$creditUsed
        $tax=$stateTax+$fedTax-$creditUsed
        $ni=$pretax-$tax-$impairment
        $owner=$ni+$impairment-$invest+$borrowing
        $factor*=1+$discountRate
        $pv+=$owner/$factor
        $issuedCashFlow+=$owner
        $peak=[Math]::Max($peak,-$issuedCashFlow-$excess)
        $capital+=$ni-$owner
        $ppe+=$capex-$physicalDA
        $nwc=$targetNwc
        $tech-=$impairment+$amort
        $build+=$other; $debt+=$borrowing
        $assets=$operatingCash+$ppe+$tech+$build+$balance.Rou+[Math]::Max([decimal]0,$nwc)
        $liab=$balance.Lease-$([Math]::Min([decimal]0,$nwc))+$debt
        if ([Math]::Abs($assets-$liab-$capital) -gt [decimal]0.00000001) {
            throw "Balance error for $($case.Id), P$p"
        }
        $rows += [pscustomobject]@{
            P=$p; Rev=$rev; Miles=$inputLine.Dm; Fee=$inputLine.Dp; Ebit=$ebit; DA=$da; Capex=$capex;
            NwcInvest=$changeNwc; EndNwc=$nwc; Other=$other; Tax=$tax; NI=$ni; Owner=$owner;
            PV=$owner/$factor; PPE=$ppe; Tech=$tech; OtherCapital=$build; Assets=$assets; Liabilities=$liab; Capital=$capital
        }
    }
    $end=$rows[-1]
    $terminalRevenue=$end.Rev*(1+$g)
    $terminalEbit=$end.Ebit*(1+$g)
    $nopat=$terminalEbit*(1-$normalTax)
    $investment=$nopat*$g/$discountRate
    $endDa=$end.DA*(1+$g)
    $endCapex=$end.Capex*(1+$g)
    $endWc=$end.EndNwc*$g
    $endOther=$investment-$endCapex+$endDa-$endWc
    if (!$frozen -and [Math]::Abs($endOther-$end.Other*(1+$g)) -gt [decimal]0.00000001) {
        throw "Terminal reconciling item error for $($case.Id)"
    }
    $terminalOwner=$nopat-$investment*(1-$debtShare)
    $terminal=$terminalOwner/($discountRate-$g)
    $tail=[decimal]0
    $tailFactor=$factor
    $tailBase=$end.Ebit
    if ($stateDeductible) { $tailBase*=1-$state }
    $tailPeriod=0
    while ($tailBase -gt 0 -and ($taxLosses -gt 0 -or
        ($case.Years -eq $lastCredit -and $tailPeriod -lt $additionalCreditPeriods -and $taxCredits -gt 0))) {
        $tailPeriod++
        $tailBase*=1+$g
        $tailFactor*=1+$discountRate
        $lossUsed=[Math]::Min($taxLosses,$tailBase*$nolLimit)
        $taxLosses-=$lossUsed
        $tail+=$lossUsed*$federal/$tailFactor
        if ($case.Years -eq $lastCredit -and $tailPeriod -le $additionalCreditPeriods) {
            $creditUsed=[Math]::Min($taxCredits,$creditLimit*$federal*($tailBase-$lossUsed))
            $taxCredits-=$creditUsed
            $tail+=$creditUsed/$tailFactor
        }
    }
    $equity=$pv+$terminal/$factor+$tail+$excess-$balance.Earnout
    [pscustomobject]@{
        Id=$case.Id; Probability=$case.Probability; P1=$rows[0].Rev; P5=$rows[4].Rev; P10=$rows[9].Rev
        EndMargin=$end.Ebit/$end.Rev; ExplicitPV=$pv; TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit
        NOPAT=$nopat; TerminalDA=$endDA; TerminalCapex=$endCapex; TerminalNWC=$endWc; TerminalOther=$endOther
        TerminalInvest=$investment; TerminalOwner=$terminalOwner; TerminalValue=$terminal
        TerminalPV=$terminal/$factor; TaxTailPV=$tail; PeakFunding=$peak; Equity=$equity
        Raw=$equity/$shares; Value=[Math]::Max([decimal]0,$equity/$shares); Rows=$rows
    }
}

$stateDeductible=$Mode -ne 'Audit'
$ttm | Format-List
"r=$rate, L=$L, shares=$shares, valuation-date unrestricted cash=$cash, net excess=$($excess-$balance.Earnout)"
$weighted=[decimal]0; $probabilities=$distress.Probability
foreach ($case in $cases) {
    $base=Test-Scenario $case $rate $L $false $stateDeductible
    $lower=Test-Scenario $case ($rate-[decimal]0.01) $L $false $stateDeductible
    $higher=Test-Scenario $case ($rate+[decimal]0.01) $L $false $stateDeductible
    $noDebt=Test-Scenario $case $rate 0 $false $stateDeductible
    $frozen=Test-Scenario $case $rate $L $true $stateDeductible
    $base | Select-Object * -ExcludeProperty Rows | Format-List
    [pscustomobject]@{
        Minus=$lower.Raw; Plus=$higher.Raw; NoDebt=$noDebt.Raw; Freeze=$frozen.Raw
        PreFade=$case.PreFade; FrozenMargin=$frozen.EndMargin; FrozenInvestment=$frozen.TerminalInvest
    } | Format-List
    $fields=@('P','Rev','Ebit','Tax','DA','Capex','NwcInvest','Other','Owner','PV','Assets','Liabilities','Capital')
    foreach ($line in $base.Rows) {
        $display=[ordered]@{}
        foreach ($column in $fields) { $display[$column]=[Math]::Round([decimal]$line.$column,2) }
        [pscustomobject]$display
    }
    $weighted+=$base.Value*$case.Probability
    $probabilities+=$case.Probability
}
$distressResidual=$cash-$distress.Burn+$distress.PPE+$distress.IP+$distress.Other+$distress.Restricted-$distress.Claims-$distress.Exit
function Discount-Recovery([decimal]$recoveryRate) {
    $divisor=[decimal]1
    for ($p=1;$p -le $distress.P;$p++) { $divisor*=1+$recoveryRate }
    $distressResidual/$divisor/$shares
}
$distressRaw=Discount-Recovery $rate
$dMinus=Discount-Recovery ($rate-[decimal]0.01)
$dPlus=Discount-Recovery ($rate+[decimal]0.01)
$weighted+=$distress.Probability*[Math]::Max([decimal]0,$distressRaw)
if ($probabilities -ne [decimal]1) { throw 'Probabilities do not total one' }
if ($Mode -eq 'Audit' -and [Math]::Abs($weighted-[decimal]'1.4094071486952581524380285254') -gt [decimal]0.00000001) {
    throw 'Independent model failed to match Reinforce'
}
"D sensitivity raw minus=$dMinus, plus=$dPlus, no borrowing=$distressRaw"
"D residual=$distressResidual, D raw=$distressRaw, weighted=$weighted"
