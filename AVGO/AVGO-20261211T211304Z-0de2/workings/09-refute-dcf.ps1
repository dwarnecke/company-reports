param(
    [switch]$Export,
    [hashtable]$Overrides = @{}
)
$ErrorActionPreference='Stop'

# Decimal USD billions, except ratios and dates. Source notes are in 05-model-method.md.
$assumptions=@{
    Treasury=[decimal]0.0493
    Premium=[decimal]0.0462
    Growth=[decimal]0.0375
    MoatReturn=[decimal]0.14
    ShareCount=[decimal]4.882
    Cash=[decimal]28.624
    MinimumCash=[decimal]6
    TrappedCash=[decimal]1.606
    CashRunRateQ4=[decimal]13.344
    SBCQ4=[decimal]2.041
    IPOInvestment=[decimal]1
    Date=[datetime]'2026-12-11'
    FiscalStart=[datetime]'2026-11-01'
    NextFiscalStart=[datetime]'2027-10-31'
    QuarterDays=[decimal]91
    BookDebt=[decimal]57.223
    BookEquity=[decimal]112.488
    Receivables=[decimal]19.910
    Inventory=[decimal]5.733
    OCA=[decimal]12.781
    Payables=[decimal]6.243
    Employee=[decimal]1.850
    OCL=[decimal]14.739
    AccruedTax=[decimal]2.186
    PPE=[decimal]3.908
    Goodwill=[decimal]97.995
    Intangibles=[decimal]24.532
    OLTA=[decimal]9.720
    OLTL=[decimal]10.660
    CapexStub=[decimal]0.42
    DepStub=[decimal]0.09
    WCStub=[decimal]1.50
    VendorStub=[decimal]0.40
    AIBasis=[decimal]58
    XPUFraction=[decimal]0.75
    LegacyChip=[decimal]16.897
    Software=[decimal]31.634
    VMWFraction=[decimal]0.65
    LegacySWGrowth=[decimal]0.026
    ExistingFQ1=[decimal[]]@(26,4.1,8.6)
    CashTaxStart=[decimal]0.155
    CashTaxEnd=[decimal]0.19
    AIVolumeFactor=[decimal]1
    AIPriceFactor=[decimal]1
    AICostIncrement=[decimal]0.01
    VMWVolumeFactor=[decimal]1
    EngineeringFactor=[decimal]1
    WCIncrement=[decimal]0
    CapexIncrement=[decimal]0
    SBCIncrement=[decimal]0
    FinanceLossFactor=[decimal]1
    FiledDep2026=[decimal]0.669
    FiledRevenue2026=[decimal]106.531
    Income2026=[decimal]54.742
    Income2025=[decimal]25.484
    Income2024=[decimal]13.463
    PeerEBIT=[decimal]6.023
    PeerPretax=[decimal]5.710
    PeerTax=[decimal]0.709
    PeerDebt=[decimal[]]@(14.048,13.596)
    PeerEquity=[decimal[]]@(16.273,16.903)
    PeerCash=[decimal[]]@(4.881,7.580)
    EquityEarlier=[decimal[]]@(23.988,67.678,81.292)
    DebtEarlier=[decimal[]]@(39.229,67.566,65.136)
    CashEarlier=[decimal[]]@(14.189,9.348,16.178)
    Amortization=[decimal[]]@(6.68,5.53,4.40,3.40,2.35,1.35,0.47,0.20,0.06,0.00)
    Interest=[decimal[]]@(0.0425,0.044,0.047,0.049,0.051,0.052,0.053,0.053,0.053,0.053)
    ASP=[decimal[]]@(1.13,1.18,1.13,1.18,1.16,1.14,1.12,1.10,1.08)
    Attach=[decimal[]]@(0.37,0.38,0.34,0.40,0.41,0.42,0.43,0.44,0.45)
    LegacyVolume=[decimal[]]@(1.05,1.09,1.00,1.12,1.17,1.22,1.27,1.32,1.37)
    LegacyContent=[decimal[]]@(1.01,1.03,1.01,1.055,1.065,1.075,1.08,1.08,1.08)
    VMwareVolume=[decimal[]]@(1.12,1.16,1.18,1.21,1.23,1.25,1.27,1.284,1.30)
    VMwarePrice=[decimal[]]@(1.22,1.23,1.23,1.24,1.25,1.27,1.29,1.31,1.34)
    CycleCost=[decimal[]]@(0,0,0,0.032,0.010,0,0,0,0,0)
    YieldCost=[decimal[]]@(0.172,0.177,0.180,0.184,0.183,0.185,0.187,0.189,0.191,0.193)
    SystemCost=[decimal[]]@(0.151,0.161,0.168,0.175,0.174,0.180,0.186,0.191,0.196,0.201)
    SupportCost=[decimal]0.026
    LegacyCost=[decimal]0.305
    VMWCost=[decimal]0.072
    OtherSWCost=[decimal]0.11
    CapitalRatio=[decimal[]]@(0.023,0.027,0.026,0.022,0.022,0.022,0.0215,0.021,0.0205,0.020)
    AIDays=[decimal[]]@(68,74,73,78,67,65,63,61,60,60)
    StockDays=[decimal[]]@(61,64,65,75,65,63,62,61,60,60)
    PayableDays=[decimal[]]@(61,63,64,64,64,65,65,65,65,65)
    CashTaxPaymentP1=[decimal]2.186
    DefaultRecoveryAssets=[decimal[]]@(14,21,4,24,21,5)
    DefaultOtherSenior=[decimal[]]@(25,16,20)
    DefaultTime=4
}
foreach ($key in $Overrides.Keys) {
    if (!$assumptions.ContainsKey($key)) { throw "Unknown assumption $key" }
    $assumptions[$key]=$Overrides[$key]
}
$inputData=@{
    A=@{ Name='Recurring Custom Designs'; Probability=0.35; Years=10; Guide=@(125,17.2,36.5); NextQ1=@(42,4.2,9.8); V=@(2.57,2.75,2.55,2.72,2.89,3.07,3.27,3.48,3.68); Prepay=@(12,17,15,12,10,9,8,8,8,8); Deposit=@(9,13,11,8,7,6,5,5,5,5); Freeze=2; R=1 }
    B=@{ Name='Merchant ASIC Expansion'; Probability=0.20; Years=20; Guide=@(128,17.3,36.5); NextQ1=@(49,4.3,9.8); V=@(3.34,3.95,3.68,4.012,4.45,4.90,5.28,5.65,6.00); ASP=@(1.15,1.19,1.14,1.20,1.18,1.17,1.15,1.14,1.13); Attach=@(0.40,0.43,0.40,0.49,0.51,0.53,0.55,0.56,0.57); LegacyScale=1.05; Prepay=@(13,20,22,18,16,15,14,14,14,14); Deposit=@(10,15,16,13,11,10,10,10,10,10); Freeze=3; R=1 }
    C=@{ Name='Design Substitution'; Probability=0.15; Years=10; Guide=@(125,17.2,36.5); NextQ1=@(40,4.2,9.8); V=@(2.46,2.53,2.31,1.84,1.95,2.04,2.13,2.23,2.36); ASP=@(1.12,1.15,1.09,1.00,0.99,0.98,0.97,0.96,0.95); Attach=@(0.36,0.36,0.33,0.34,0.32,0.31,0.30,0.29,0.27); Prepay=@(12,16,13,8,5,4,4,4,4,4); Deposit=@(9,11,9,4,2,1.5,1.5,1.5,1.5,1.5); Freeze=2; R=1 }
    D=@{ Name='VMware Workload Exit'; Probability=0.10; Years=10; Guide=@(125,17.2,35.5); NextQ1=@(42,4.2,8.9); V=@(2.57,2.75,2.55,2.72,2.89,3.07,3.27,3.48,3.68); SWV=@(1.03,0.93,0.83,0.76,0.68,0.63,0.59,0.55,0.55); SWP=@(1.18,1.15,1.08,1.00,0.99,0.99,0.98,0.98,0.95); Prepay=@(12,17,15,12,10,9,8,8,8,8); Deposit=@(9,13,11,8,7,6,5,5,5,5); Freeze=2; R=1 }
    E=@{ Name='Compute Spending Reset'; Probability=0.10; Years=10; Guide=@(114,16.8,34.5); NextQ1=@(31,3.95,8.8); V=@(2.02,1.78,1.65,0.99,1.05,1.12,1.18,1.22,1.28); ASP=@(1.12,1.11,1.05,1.00,0.98,0.96,0.94,0.93,0.92); Attach=@(0.36,0.36,0.32,0.35,0.33,0.31,0.30,0.29,0.27); SWV=@(1.03,1.00,0.91,0.90,0.93,0.95,0.98,1.01,1.03); SWP=@(1.08,1.02,0.98,0.94,0.98,1.01,1.04,1.07,1.10); LegacyScale=0.86; Prepay=@(10,13,10,6,4,3,3,3,3,3); Deposit=@(8,9,6,3,2,1,1,1,1,1); Freeze=2; R=1 }
    F=@{ Name='Backstop Loss Survival'; Probability=0.08; Years=10; Guide=@(121,17,35.5); NextQ1=@(36,4.05,9.1); V=@(2.38,1.86,1.68,1.43,1.48,1.52,1.61,1.67,1.76); ASP=@(1.12,1.11,1.07,1.02,1.02,1.03,1.03,1.04,1.05); Attach=@(0.36,0.37,0.36,0.33,0.33,0.33,0.33,0.33,0.33); SWV=@(1.07,1.04,1.00,1.04,1.03,1.02,1.01,1.00,1.01); SWP=@(1.14,1.14,1.16,1.19,1.17,1.16,1.15,1.14,1.15); LegacyScale=0.90; Prepay=@(12,17,13,8,6,5,4,4,4,4); Deposit=@(9,11,7,4,3,2,2,2,2,2); Freeze=2; R=1 }
    G=@{ Name='Corporate Debt Restructuring'; Probability=0.02 }
}
$FDraw=[decimal[]]@(0,6,5,0,0,0,0,0,0,0)
$FRepay=[decimal[]]@(0,0,0,0,0,4,0,0,0,0)
$FImpair=[decimal[]]@(0,0,5,2,0,0,0,0,0,0)
$FCall=[decimal[]]@(0,0,13,6,0,0,0,0,0,0)
$FLossOnSupply=[decimal[]]@(0,0,3,1,0,0,0,0,0,0)
$Scans=@(
    @{Key='AIVolumeFactor'; Low=0.81; High=1.18}
    @{Key='AICostIncrement'; Low=-0.043; High=0.067}
    @{Key='AIPriceFactor'; Low=0.84; High=1.13}
    @{Key='Growth'; Low=0.025; High=0.042}
    @{Key='CashTaxEnd'; Low=0.15; High=0.23}
    @{Key='MoatReturn'; Low=0.11; High=0.20}
    @{Key='VMWVolumeFactor'; Low=0.78; High=1.19}
    @{Key='EngineeringFactor'; Low=0.85; High=1.28}
    @{Key='WCIncrement'; Low=-0.038; High=0.068}
    @{Key='CapexIncrement'; Low=-0.008; High=0.012}
    @{Key='SBCIncrement'; Low=-0.012; High=0.022}
    @{Key='FinanceLossFactor'; Low=0.35; High=1.85}
    @{Key='MinimumCash'; Low=4; High=10}
)

function Get-Power([decimal]$Factor,[int]$Years) {
    $answer=[decimal]1
    for($n=0;$n -lt $Years;$n++){ $answer *= $Factor }
    return $answer
}
if (([decimal]100 * (Get-Power ([decimal]1.10) 2)) -ne [decimal]121) {throw 'Power check failed.'}
if (([decimal]121 / (Get-Power ([decimal]1.10) 2)) -ne [decimal]100) {throw 'PV check failed.'}

function Get-Opening($a) {
    $elapsed=[decimal]($a.Date-$a.FiscalStart).Days
    $next=[decimal]($a.Date.AddYears(1)-$a.NextFiscalStart).Days
    $atFYE=$a.Cash-$a.MinimumCash-$a.TrappedCash
    $surplusStub=($a.CashRunRateQ4-$a.SBCQ4)*$elapsed/$a.QuarterDays-$a.IPOInvestment
    $ic=$a.BookDebt+$a.BookEquity-$atFYE
    $wc=$a.Receivables+$a.Inventory+$a.OCA-$a.Payables-$a.Employee-$a.OCL+$a.WCStub
    $fixed=$a.PPE+$a.CapexStub-$a.DepStub
    $amortBalance=$a.Intangibles-[decimal]0.87*($elapsed/[decimal]40)
    $baseCost=$a.Goodwill+$a.OLTA-$a.OLTL+$a.TrappedCash+$a.IPOInvestment+$a.AccruedTax
    $opIC=$a.MinimumCash+$wc+$fixed+$amortBalance+$baseCost+$a.VendorStub-$a.AccruedTax
    return @{ Elapsed=$elapsed; Next=$next; Extra=$atFYE+$surplusStub; ExtraFYE=$atFYE; Roll=$surplusStub; L=$a.BookDebt/$ic; OpeningIC=$opIC; FYEIC=$ic; WC=$wc; PPE=$fixed; Intang=$amortBalance; FixedOther=$baseCost; Borrow=$a.BookDebt; BaseTax=$a.AccruedTax }
}

function Get-IndexedValue($case,$a,[int]$y) {
    $x=$y-2
    $scale=([decimal]($y-1))/9
    $volume=[decimal]$case.V[$x]*(1+($a.AIVolumeFactor-1)*$scale)
    $aspTable=$a.ASP
    if($case.ContainsKey('ASP')){$aspTable=$case.ASP}
    $attachTable=$a.Attach
    if($case.ContainsKey('Attach')){$attachTable=$case.Attach}
    $asp=[decimal]$aspTable[$x]*(1+($a.AIPriceFactor-1)*$scale)
    $xpu=$a.AIBasis*$a.XPUFraction*$volume*$asp
    $network=$a.AIBasis*$a.XPUFraction*$volume*[decimal]$attachTable[$x]
    $legacy=$a.LegacyChip*[decimal]$a.LegacyVolume[$x]*[decimal]$a.LegacyContent[$x]
    if($case.ContainsKey('LegacyScale')){$legacy *= [decimal]$case.LegacyScale}
    $swv=$a.VMwareVolume
    $swp=$a.VMwarePrice
    if($case.ContainsKey('SWV')){$swv=$case.SWV}
    if($case.ContainsKey('SWP')){$swp=$case.SWP}
    $vmw=$a.Software*$a.VMWFraction*[decimal]$swv[$x]*[decimal]$swp[$x]*(1+($a.VMWVolumeFactor-1)*$scale)
    $otherSW=$a.Software*(1-$a.VMWFraction)*(Get-Power (1+$a.LegacySWGrowth) $y)
    return @{ XPU=$xpu; Network=$network; CostXPU=$a.AIBasis*$a.XPUFraction*$volume*[decimal]$aspTable[$x]; Legacy=$legacy; VMware=$vmw; OtherSW=$otherSW; Units=$volume; ASP=$asp; Attach=[decimal]$attachTable[$x] }
}

function Get-PlanRevenue($case,$a,$opening,[int]$y,$prev) {
    if($y -eq 1){
        $bridgeAi=[decimal]$case.Guide[0]-$a.ExistingFQ1[0]*$opening.Elapsed/$a.QuarterDays+[decimal]$case.NextQ1[0]*$opening.Next/$a.QuarterDays
        $bridgeChip=[decimal]$case.Guide[1]-$a.ExistingFQ1[1]*$opening.Elapsed/$a.QuarterDays+[decimal]$case.NextQ1[1]*$opening.Next/$a.QuarterDays
        $bridgeSoftware=[decimal]$case.Guide[2]-$a.ExistingFQ1[2]*$opening.Elapsed/$a.QuarterDays+[decimal]$case.NextQ1[2]*$opening.Next/$a.QuarterDays
        $swLegacy=$a.Software*(1-$a.VMWFraction)*(1+$a.LegacySWGrowth)
        return @{ XPU=$bridgeAi*$a.XPUFraction; Network=$bridgeAi*(1-$a.XPUFraction); Legacy=$bridgeChip; VMware=$bridgeSoftware-$swLegacy; OtherSW=$swLegacy }
    }
    if($y -le 10){return (Get-IndexedValue $case $a $y)}
    # Periods 11-20 retain the wider channel, then taper unit and content growth.
    $growth=$a.Growth+[decimal]0.023-[decimal]0.0023*($y-11)
    if($y -eq 14){$growth=[decimal]-0.13}
    if($y -eq 15){$growth=[decimal]0.115}
    if($y -eq 16){$growth=[decimal]0.085}
    return @{
        XPU=$prev.XPU*(1+$growth)
        CostXPU=$prev.CostXPU*(1+$growth)
        Network=$prev.Network*(1+$growth+[decimal]0.003)
        Legacy=$prev.Legacy*(1+([decimal]0.030))
        VMware=$prev.VMware*(1+([decimal]0.035))
        OtherSW=$prev.OtherSW*(1+$a.LegacySWGrowth)
    }
}

function Get-Projection([string]$id,$a,$opening,[decimal]$r,[switch]$NoNew,[switch]$Freeze) {
    $case=$inputData[$id]
    $shareL=$opening.L
    if($NoNew){$shareL=[decimal]0}
    $discount=[decimal]1
    if($id -eq 'G'){
        $recovery=[decimal]0
        foreach($asset in $a.DefaultRecoveryAssets){$recovery += $asset}
        foreach($claim in $a.DefaultOtherSenior){$recovery -= $claim}
        $recovery -= $a.BookDebt
        $unfloored=$recovery/(Get-Power (1+$r) $a.DefaultTime)/$a.ShareCount
        return [pscustomobject]@{ID=$id;Name=$case.Name;P=[decimal]$case.Probability;Value=[decimal]0;Unfloored=$unfloored;DefaultResidual=$recovery;Rows=@();PV=[decimal]0}
    }

    $debt=$opening.Borrow
    $initial=$opening.OpeningIC
    $equity=$initial-$debt
    $ppe=$opening.PPE
    $intang=$opening.Intang
    $reserve=$a.MinimumCash
    $wc=$opening.WC
    $vendor=$a.VendorStub
    $taxPayable=$opening.BaseTax
    $notes=[decimal]0
    $pv=[decimal]0
    $priorRevenue=[decimal]106.531
    $last=@{}
    $freezeRow=$null
    $rows=@(for($y=1;$y -le $case.Years;$y++){
        $i=[int][math]::Min($y-1,9)
        $rev=Get-PlanRevenue $case $a $opening $y $last
        $ai=$rev.XPU+$rev.Network
        $aiCostBasis=$ai
        if($rev.ContainsKey('CostXPU')){$aiCostBasis=$rev.CostXPU+$rev.Network}
        $chips=$ai+$rev.Legacy
        $software=$rev.VMware+$rev.OtherSW
        $revenue=$chips+$software
        $cycle=$a.CycleCost[$i]
        if($y -eq 14){$cycle=[decimal]0.032}
        if($y -eq 15){$cycle=[decimal]0.011}
        $disturbance=[decimal]0
        if($id -eq 'C' -and $y -ge 3){$disturbance=[decimal]0.042}
        if($id -eq 'E' -and $y -ge 3){$disturbance=[decimal]0.067}
        if($id -eq 'F' -and $y -ge 3){$disturbance=[decimal]0.045}
        if($id -eq 'B' -and $y -ge 6){$disturbance=[decimal]-0.015}
        $wafer=$aiCostBasis*($a.YieldCost[$i]+$cycle/2)
        $system=$aiCostBasis*($a.SystemCost[$i]+$cycle/2+$disturbance+$a.AICostIncrement*([decimal]$i/9))
        $aiSupport=$aiCostBasis*$a.SupportCost
        $legacyCost=$rev.Legacy*($a.LegacyCost+$cycle)
        $swCost=$rev.VMware*$a.VMWCost+$rev.OtherSW*$a.OtherSWCost
        if($id -eq 'D' -and $y -ge 3){$swCost += $rev.VMware*[decimal]0.04}
        $cogs=$wafer+$system+$aiSupport+$legacyCost+$swCost
        $research=([decimal]6.4*(Get-Power ([decimal]1.045) $y)+[decimal]0.021*$chips+[decimal]0.014*$software)*$a.EngineeringFactor
        $sales=[decimal]2.20*(Get-Power ([decimal]1.04) $y)+[decimal]0.003*$chips+[decimal]0.028*$software
        if($id -eq 'D' -and $y -ge 3 -and $y -le 7){$sales += [decimal]0.85}
        $sbc=[decimal]5.55*(Get-Power ([decimal]1.033) $y)+([decimal]0.022+$a.SBCIncrement)*$revenue
        $amort=[decimal]0
        if($y -le 10){$amort=$a.Amortization[$i]}
        if($amort -gt $intang){$amort=$intang}
        $capex=$revenue*($a.CapitalRatio[$i]+$a.CapexIncrement)
        if($id -eq 'B'){$capex += [decimal]0.0025*$revenue}
        $dep=$ppe*[decimal]0.175+$capex*[decimal]0.0825
        $opex=$research+$sales+$sbc+$amort
        # Replace historical depreciation embedded in segment cost ratios with modeled depreciation.
        $embeddedDepreciation=$revenue*$a.FiledDep2026/$a.FiledRevenue2026
        $ebit=$revenue-$cogs-$opex+$embeddedDepreciation-$dep
        $days=$a.AIDays[$i]
        $invDays=$a.StockDays[$i]
        if($y -eq 14){$days += 10; $invDays += 15}
        $ar=($ai*$days+$rev.Legacy*[decimal]52+$software*[decimal]36)/365
        $hardwareCost=$cogs-$swCost
        $inv=$hardwareCost*$invDays/365
        $ap=$hardwareCost*$a.PayableDays[$i]/365
        $otherWC=$software*[decimal]0.18+$chips*[decimal]0.009
        $contractNet=$software*[decimal]0.245
        if($id -eq 'D' -and $y -ge 3){$contractNet=$software*[decimal]0.188}
        $accrual=$revenue*[decimal]0.019
        $closingWC=$ar+$inv-$ap+$otherWC-$contractNet-$accrual+$revenue*$a.WCIncrement
        if($Freeze -and $y -gt $case.Freeze){
            $ebit=$revenue*$freezeRow.Margin
            $capex=$revenue*$freezeRow.CapexRatio
            $deprTotal=$revenue*$freezeRow.DARatio
            $dep=$deprTotal-$amort
            $closingWC=$revenue*$freezeRow.WCRatio
        }
        $wcInv=$closingWC-$wc
        $minReserve=$revenue*[decimal]0.022
        if($minReserve -lt $a.MinimumCash){$minReserve=$a.MinimumCash}
        $closingVendor=[decimal]$case.Prepay[$i]-[decimal]$case.Deposit[$i]
        if($y -gt 10){$closingVendor *= $revenue/$rowsP10Revenue}
        $paidAccrued=[decimal]0
        if($y -eq 1){$paidAccrued=$a.CashTaxPaymentP1}
        $taxPayable-=$paidAccrued
        $draw=[decimal]0; $repay=[decimal]0; $impair=[decimal]0; $claim=[decimal]0; $supplyLoss=[decimal]0
        if($id -eq 'F'){
            $draw=$FDraw[$i]; $repay=$FRepay[$i]; $impair=$FImpair[$i]
            $claim=$FCall[$i]*$a.FinanceLossFactor
            $supplyLoss=$FLossOnSupply[$i]*$a.FinanceLossFactor
        }
        $other=$closingVendor-$vendor+$draw-$repay+$minReserve-$reserve+$paidAccrued
        $dAndA=$dep+$amort
        $investment=$capex-$dAndA+$wcInv+$other
        $interestRate=$a.Interest[$i]
        $borrowL=$shareL
        if($id -eq 'F' -and $y -ge 2 -and $y -le 5){$borrowL=[decimal]0; $interestRate += [decimal]0.0125}
        $borrow=$borrowL*$investment
        if(!$NoNew -and $id -eq 'F' -and $y -eq 3){$borrow=[decimal]3}
        $interest=$debt*$interestRate
        if($y -eq 1){$cashTaxRate=$a.CashTaxStart}
        else{$cashTaxRate=$a.CashTaxStart+($a.CashTaxEnd-$a.CashTaxStart)*([decimal][math]::Min($y-1,5)/5)}
        $tax=($ebit-$interest)*$cashTaxRate
        # No tax credit for guarantee settlements, supply loss or note write-downs.
        $common=$ebit-$interest-$tax-$claim-$supplyLoss-$impair
        $ownerIncome=$common+$impair
        $fcfe=$ownerIncome-$investment+$borrow
        $discount*=1+$r
        $discounted=$fcfe/$discount
        $pv+=$discounted
        $debt+=$borrow
        $equity+=$common-$fcfe
        $ppe+=$capex-$dep
        $intang-=$amort
        $notes+=$draw-$repay-$impair
        $wc=$closingWC
        $vendor=$closingVendor
        $reserve=$minReserve
        $ic=$opening.FixedOther+$ppe+$intang+$wc+$notes+$vendor+$reserve-$taxPayable
        $balanceGap=$ic-$debt-$equity
        if([math]::Abs($balanceGap) -gt [decimal]0.00000001){throw "$id period $y balance error $balanceGap"}
        if($ppe -lt 0 -or $notes -lt 0 -or $debt -lt 0){throw "$id period $y failed asset or debt test"}
        $margin=$ebit/$revenue
        if($y -eq $case.Freeze){$freezeRow=@{Margin=$margin;CapexRatio=$capex/$revenue;DARatio=$dAndA/$revenue;WCRatio=$wc/$revenue}}
        if($y -eq 10){$rowsP10Revenue=$revenue}
        $out=[pscustomobject]@{
            ID=$id; Period=$y; End=$a.Date.AddYears($y).ToString('yyyy-MM-dd'); XPU=$rev.XPU; Network=$rev.Network; LegacyChip=$rev.Legacy; VMware=$rev.VMware; LegacySW=$rev.OtherSW
            Revenue=$revenue; Growth=$revenue/$priorRevenue-1; AI=$ai; Chips=$chips; Software=$software; COGS=$cogs; AIWafer=$wafer; AISystem=$system; AISupport=$aiSupport; LegacyCOGS=$legacyCost; SoftwareCOGS=$swCost
            RD=$research; SGA=$sales; SBC=$sbc; Amort=$amort; Dep=$dep; DAndA=$dAndA; EBIT=$ebit; Margin=$margin; Interest=$interest; TaxRate=$cashTaxRate; Tax=$tax
            NetIncome=$common; OwnerIncome=$ownerIncome; Capex=$capex; WCInvestment=$wcInv; OtherInvestment=$other; NetInvestment=$investment; Guarantee=$claim; SupplyLoss=$supplyLoss; NoteImpair=$impair; Borrow=$borrow; OwnerCF=$fcfe; PV=$discounted
            AR=$ar; Inventory=$inv; AP=$ap; WorkingCapital=$wc; PPE=$ppe; Intangibles=$intang; FixedOther=$opening.FixedOther; NetPrepay=$vendor; VendorNotes=$notes; CashReserve=$reserve; PriorTaxPayable=$taxPayable; InvestedCapital=$ic; Debt=$debt; Equity=$equity; BalanceGap=$balanceGap
        }
        $priorRevenue=$revenue
        $last=$rev
        $out
    })
    $lastRow=$rows[-1]
    $g=$a.Growth
    $return=$r
    if($case.R -eq 1){$return=$a.MoatReturn}
    if($r -le $g -or $return -lt $g){throw 'Terminal growth must be below discount and incremental return.'}
    $terminalRevenue=$lastRow.Revenue*(1+$g)
    $terminalEbit=$terminalRevenue*$lastRow.Margin
    $terminalInterest=$lastRow.Debt*$a.Interest[-1]
    $terminalNI=($terminalEbit-$terminalInterest)*(1-$a.CashTaxEnd)
    $nopat=$terminalEbit*(1-$a.CashTaxEnd)
    $reinvest=$g/$return
    $terminalNetInv=$reinvest*$nopat
    $terminalBorrow=$shareL*$terminalNetInv
    $terminalCF=$terminalNI-$terminalNetInv+$terminalBorrow
    $tv=$terminalCF/($r-$g)
    $pvtv=$tv/$discount
    $eqValue=($pv+$pvtv+$opening.Extra)/$a.ShareCount
    $floor=$eqValue
    if($floor -lt 0){$floor=[decimal]0}
    return [pscustomobject]@{
        ID=$id; Name=$case.Name; P=[decimal]$case.Probability; Value=$floor; Unfloored=$eqValue; PV=$pv; PVTV=$pvtv; TV=$tv; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; NOPAT=$nopat; ReinvestRate=$reinvest; TerminalInvestment=$terminalNetInv; TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF; Return=$return; Last=$lastRow.Period; Margin=$lastRow.Margin; LastGrowth=$lastRow.Growth; R5=$rows[4].Revenue; R10=$rows[9].Revenue; Freeze=$case.Freeze; Rows=$rows
    }
}

function Get-Set($a,[decimal]$rateChange=0,[switch]$NoNew,[switch]$Freeze) {
    $opening=Get-Opening $a
    $r=$a.Treasury+$a.Premium+$rateChange
    $results=@(foreach($id in 'A','B','C','D','E','F','G'){
        Get-Projection $id $a $opening $r -NoNew:$NoNew -Freeze:$Freeze
    })
    $weighted=[decimal]0; $probability=[decimal]0
    foreach($item in $results){$weighted += $item.P*$item.Value; $probability += $item.P}
    if($probability -ne 1){throw 'Probabilities must total one.'}
    return @{ Results=$results; Weighted=$weighted; Opening=$opening; Rate=$r }
}

$base=Get-Set $assumptions
$minus=Get-Set $assumptions ([decimal]-0.01)
$plus=Get-Set $assumptions ([decimal]0.01)
$noDebt=Get-Set $assumptions -NoNew
$held=Get-Set $assumptions -Freeze
$sensitivity=@(for($j=0;$j -lt 7;$j++){
    $item=$base.Results[$j]
    [pscustomobject]@{ID=$item.ID; Base=$item.Value; Minus100bp=$minus.Results[$j].Value; Plus100bp=$plus.Results[$j].Value; NoNewDebt=$noDebt.Results[$j].Value; Held=$held.Results[$j].Value}
})
$screen=@(foreach($test in $Scans){
    $low=$assumptions.Clone();$high=$assumptions.Clone()
    $low[$test.Key]=[decimal]$test.Low
    $high[$test.Key]=[decimal]$test.High
    $lowVal=(Get-Set $low).Weighted; $highVal=(Get-Set $high).Weighted
    [pscustomobject]@{Assumption=$test.Key;Base=$assumptions[$test.Key];Low=$test.Low;High=$test.High;LowValue=$lowVal;HighValue=$highVal;Span=[math]::Abs($highVal-$lowVal)}
}) | Sort-Object Span -Descending
$historicalCapital=@(for($i=0;$i -lt 3;$i++){
    $assumptions.EquityEarlier[$i]+$assumptions.DebtEarlier[$i]-$assumptions.CashEarlier[$i]+$assumptions.MinimumCash+$assumptions.TrappedCash
})
$normalizedRate=[decimal]0.16
$roic24=$assumptions.Income2024*(1-$normalizedRate)/(($historicalCapital[0]+$historicalCapital[1])/2)
$roic25=$assumptions.Income2025*(1-$normalizedRate)/(($historicalCapital[1]+$historicalCapital[2])/2)
$roic26=$assumptions.Income2026*(1-$normalizedRate)/(($historicalCapital[2]+$base.Opening.FYEIC)/2)
$peerIC=($assumptions.PeerDebt[0]+$assumptions.PeerDebt[1]+$assumptions.PeerEquity[0]+$assumptions.PeerEquity[1]-$assumptions.PeerCash[0]-$assumptions.PeerCash[1])/2
$peerROIC=$assumptions.PeerEBIT*(1-$assumptions.PeerTax/$assumptions.PeerPretax)/$peerIC
'Arithmetic checks: 100 compounded twice at 10% is 121, and PV is 100.'
'Rate={0:P3} L={1:P6} Extra={2:F6} OpeningIC={3:F6} FYEIC={4:F3} ROIC24={5:P2} ROIC25={6:P2} ROIC26={7:P2}' -f $base.Rate,$base.Opening.L,$base.Opening.Extra,$base.Opening.OpeningIC,$base.Opening.FYEIC,$roic24,$roic25,$roic26
'Texas Instruments FY25 ROIC proxy {0:P2}' -f $peerROIC
$base.Results | Format-Table ID,P,Value,Unfloored,R5,R10,Last,LastGrowth,Margin,PV,PVTV
$sensitivity | Format-Table
$screen | Format-Table
'Weighted value {0:F4} | minus {1:F4} | plus {2:F4} | no borrowing {3:F4} | hold {4:F4}' -f $base.Weighted,$minus.Weighted,$plus.Weighted,$noDebt.Weighted,$held.Weighted
if($Export){
    $base.Results | Select-Object ID,Name,P,Value,Unfloored,PV,PVTV,TV,TerminalRevenue,TerminalEBIT,TerminalInterest,TerminalNI,NOPAT,ReinvestRate,TerminalInvestment,TerminalBorrow,TerminalCF,Return,Last,Margin,LastGrowth,R5,R10,Freeze,DefaultResidual | Export-Csv (Join-Path $PSScriptRoot '09-refute-dcf-valuations.csv') -NoTypeInformation
    $base.Results | ForEach-Object {$_.Rows} | Export-Csv (Join-Path $PSScriptRoot '09-refute-dcf-schedules.csv') -NoTypeInformation
    $sensitivity | Export-Csv (Join-Path $PSScriptRoot '09-refute-dcf-sensitivities.csv') -NoTypeInformation
    $screen | Export-Csv (Join-Path $PSScriptRoot '09-refute-dcf-evidence.csv') -NoTypeInformation
}






