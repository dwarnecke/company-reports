# Units are USD billions and billions of post-split shares. All ratios are decimals.
param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
$rate = [decimal]'.0484' + [decimal]'.0462'
$shares = [decimal]'1.183914920'
$valuationDate = [datetime]'2026-12-16'
$g = [decimal]'.035'
$fundedDebt = [decimal]0
$filing = @{
    Cash=5.136; Deposit=.070; Nanya=2.289; NanyaBasis=.970; NanyaTax=.21
    NanyaYears=3; ShanghaiReceivable=.103; ShanghaiInterest=.168
    Receivables=6.585; Inventory=3.016; OtherTrade=.290
    Payables=1.285; Accruals=.753; Contract=1.529; Refund=1.597
    TaxPayable=1.947; TaxReceivable=.227; OwnedPlant=.705
    LeaseNet=-.009; VentureAssets=.827; VentureBuildingPrepaid=.835
    Goodwill=4.995; NormalCash=3.000; CashOperatingRatio=.06; TrappedCash=0
}
$bridge = @{
    PastDays=75; RemainDays=16; Period1LastQuarterDays=76; QuarterDays=91
    Revenue=12.4; GrossMargin=.849; Opex=.711; CashTax=.143
    Dep=.350; Capex=.800; Other=.240; WC=.900; TaxPayableRelease=.400
    ExpensedSbcCashAdd=.135; SbcTaxWithheld=.180; Buybacks=4.000
}
$past = @{
    July25Equity=9.216; July25Debt=1.829; July25Cash=1.481
    July26Equity=15.736; July26Debt=0; July26Cash=4.762; July26Nanya=1.777
    July24Assets=12.279; July24Cash=1.450
    FY25OperatingClean=.507; FY26OperatingClean=12.468; ComparableTax=.21
}
$probabilities = [ordered]@{A=.50; B=.20; C=.15; D=.10; E=.04; F=.01}
$names = @{A='Capacity Catches Up'; B='Scarce Qualified Capacity'; C='Low Cost Supply'; D='Inference Flash Adoption'; E='Wafer Access Erodes'; F='Creditor Restructuring'}
$marketSizes = @{A=37,56; B=63,99; C=24,31; D=45,77; E=37,27}
$recovery = @{ Cash=.40; ReceivableFactor=.62; InventoryFactor=.37; VentureFactor=.40; DevicesAndIP=1.10; Nanya=.50
    DrawnCredit=1.50; Trade=1.95; CustomerClaims=2.10; TaxAndPayroll=1.65; GuaranteesAndLeases=1.30; Cost=.75; Year=3 }
$quarterGuided = 5.55,6.40,.45
$quarters = @{
    A=@(@(5.5,5.5,.45),@(5.3,4.7,.45),@(5.1,4.0,.43),@(4.7,3.55,.44))
    B=@(@(5.9,6.0,.45),@(6.2,5.65,.46),@(6.65,5.5,.46),@(6.85,5.3,.47))
    C=@(@(5.1,4.55,.39),@(4.4,3.45,.34),@(3.65,2.65,.32),@(3.1,2.25,.30))
}
# Good-bit shipment multipliers are base capacity/demand indices times the density ramp.
# ASP series are relative to the P1 mix and use the same density conversion.
$densityDC = 1,1.12,1.32,1.54,1.70,1.90,2.13,2.38,2.61,2.88
$densityEdge = 1,1.08,1.16,1.22,1.30,1.42,1.56,1.69,1.82,1.94
$common = @{
    ConsumerBits=1,1.07,1.14,1.23,1.32,1.40,1.47,1.53,1.59,1.64
    ConsumerPrice=1,.74,.66,.63,.61,.60,.59,.58,.57,.57
    CashTax=.15,.17,.18,.19,.20,.20,.20,.20,.20,.20
    TaxCreditUse=0,0,0,0,0,0,0,0,0,0
}
$plans = @{
    A=@{
        DCBits=1,1.16,1.38,1.62,1.89,2.16,2.44,2.71,2.97,3.24
        DCPrice=1,.66,.62,.67,.69,.67,.66,.64,.62,.60
        EdgeBits=1,1.02,1.12,1.25,1.39,1.53,1.70,1.87,2.04,2.19
        EdgePrice=1,.58,.48,.48,.45,.43,.40,.377,.357,.344
        CostDC=1,.98,.93,.88,.83,.79,.75,.72,.70,.685
        CostEdge=1,.96,.90,.86,.81,.77,.74,.71,.69,.67
        Fixed=.90,1.08,1.30,1.60,1.86,2.10,2.33,2.52,2.72,2.90
        Idle=.18,.85,.55,.20,.08,0,.05,.1,.1,.1
        RD=1.62,1.65,1.72,1.85,2.03,2.20,2.35,2.52,2.68,2.84
        SG= .88,.87,.89,.95,1.01,1.10,1.18,1.26,1.34,1.42
        Sbc=.56,.55,.56,.59,.62,.66,.70,.74,.78,.82
        Dep=.016,.025,.034,.040,.044,.046,.047,.048,.048,.048
        Cap=.061,.081,.108,.119,.123,.119,.113,.106,.103,.106
        Other=.019,.021,.025,.030,.034,.029,.026,.025,.025,.025
        ArDays=51,56,54,52,51,50,50,50,50,50
        InvDays=116,137,117,102,98,94,93,92,92,92
        PayDays=64,66,67,67,68,68,69,69,69,69
        Advance=.082,.071,.064,.056,.052,.049,.048,.047,.046,.045
        FadeStart=5
    }
    B=@{
        DCBits=1,1.25,1.53,1.83,2.13,2.44,2.76,3.08,3.38,3.67
        DCPrice=1,.74,.78,.81,.83,.82,.81,.80,.802,.77
        EdgeBits=1,1.07,1.18,1.31,1.46,1.62,1.79,1.99,2.17,2.35
        EdgePrice=1,.61,.56,.52,.50,.49,.477,.46,.46,.44
        CostDC=1,.99,.96,.92,.89,.86,.84,.82,.80,.78
        CostEdge=1,.98,.92,.88,.83,.79,.76,.74,.71,.69
        Fixed=1.00,1.25,1.58,1.93,2.32,2.74,3.15,3.57,3.99,4.40
        Idle=.10,.71,.18,.07,0,.05,.09,.11,.13,.14
        RD=1.70,1.80,1.98,2.23,2.52,2.80,3.10,3.45,3.77,4.05
        SG=.93,.96,1.06,1.18,1.32,1.48,1.62,1.78,1.93,2.07
        Sbc=.62,.65,.71,.78,.87,.96,1.04,1.12,1.20,1.29
        Dep=.016,.025,.038,.048,.055,.059,.061,.062,.063,.063
        Cap=.073,.102,.131,.158,.166,.166,.164,.158,.155,.155
        Other=.024,.027,.035,.043,.048,.048,.046,.045,.045,.045
        ArDays=50,55,52,51,50,50,50,50,50,50
        InvDays=108,126,104,98,94,93,92,92,92,92
        PayDays=65,66,68,68,69,69,69,69,69,69
        Advance=.089,.083,.076,.070,.066,.063,.061,.059,.057,.055
        FadeStart=5
    }
    C=@{
        DCBits=1,1.08,1.24,1.42,1.59,1.78,1.98,2.20,2.42,2.63
        DCPrice=1,.47,.48,.51,.55,.54,.53,.525,.515,.492
        EdgeBits=1,.99,1.07,1.18,1.29,1.42,1.55,1.69,1.84,1.98
        EdgePrice=1,.48,.45,.45,.47,.45,.43,.397,.365,.337
        CostDC=1,.97,.91,.85,.80,.76,.72,.68,.64,.61
        CostEdge=1,.95,.88,.82,.77,.72,.68,.65,.62,.59
        Fixed=.95,1.28,1.36,1.47,1.58,1.70,1.85,2.00,2.16,2.32
        Idle=.35,1.75,1.02,.45,.22,.13,.15,.16,.17,.18
        RD=1.59,1.47,1.50,1.57,1.66,1.74,1.85,1.96,2.09,2.20
        SG=.83,.76,.77,.80,.84,.88,.91,.96,1.00,1.04
        Sbc=.50,.43,.43,.45,.48,.51,.54,.57,.60,.63
        Dep=.020,.042,.048,.050,.051,.052,.052,.052,.052,.052
        Cap=.071,.076,.080,.084,.085,.084,.081,.079,.079,.079
        Other=.020,.025,.022,.021,.021,.020,.020,.020,.020,.020
        ArDays=53,65,60,55,53,53,53,53,53,53
        InvDays=129,162,132,112,107,103,100,98,98,98
        PayDays=61,58,61,63,64,65,65,65,65,65
        Advance=.071,.039,.038,.039,.040,.041,.042,.042,.042,.042
        FadeStart=5
    }
}
$hbfBits = 0,0,2,5,10,15,20,25,30,34
$hbfPrice = 0,0,.75,.80,.80,.80,.76,.72,.66,.62
$hbfCost = 0,0,.71,.62,.55,.49,.46,.44,.42,.405
$hbfRD = 0,.09,.20,.36,.53,.64,.75,.85,.94,1.02
$hbfCap=.105
$hbfDep=.040
$hbfOther=.026
$merchantDC = .46,.46
$merchantEdge = .53,.53
$merchantRetail = .82,.82
$merchantGrossCashCost = .65,.648
$merchantFixed = .70,.66
$merchantOpex = 2.69,2.65
$merchantSbc = .55,.56
$merchantTransition = 1.05,.10
$merchantCap = .074,.064
$merchantDep = .058,.041
$merchantOther = .030,.016
$merchantArDays=57,55
$merchantInvDays=101,94
$merchantPayDays=66,67
$merchantAdvance=.027,.029
$merchantStrandedPlant=[decimal]'.45'
$merchantStrandedPrepayments=[decimal]'.30'
$terminalCycle = @{ Ordinary=@(.73,.95,1.08,1.24); LowCost=@(.53,.94,1.13,1.40); Idle=@(2,1.5,.5,0) }

# Each endpoint changes one driver for the listed paths. Early-price endpoints
# change P2-P4 only and do not change P5/P10 normalized market share.
$material = [ordered]@{
    UnitCost=@{Base=.97; Low=.86; High=1.17; Ids='ABCDE'}
    MatureASP=@{Base=1; Low=.84; High=1.20; Ids='ABCD'}
    ContractTrough=@{Base=1; Low=.76; High=1.25; Ids='ABCDE'}
    CapacitySpend=@{Base=1; Low=.72; High=1.28; Ids='ABCDE'}
    TerminalGrowth=@{Base=.035; Low=.025; High=.044; Ids='ABCDE'}
    ShipmentScale=@{Base=1; Low=.82; High=1.22; Ids='ABCDE'}
    TaxRate=@{Base=0; Low=-.015; High=.045; Ids='ABCDE'}
    WorkingDays=@{Base=0; Low=-9; High=15; Ids='ABCDE'}
    HbfScale=@{Base=1; Low=.55; High=1.45; Ids='D'}
    CashRetained=@{Base=4; Low=2.5; High=6.5; Ids='ABCDE'}
    MerchantAccess=@{Base=1; Low=.75; High=1.23; Ids='E'}
    CustomerAdvances=@{Base=1; Low=.68; High=1.27; Ids='ABCDE'}
    SbcScale=@{Base=1; Low=.75; High=1.45; Ids='ABCDE'}
    Overhead=@{Base=1; Low=.82; High=1.20; Ids='ABCDE'}
}

function D([object]$value) { [decimal]$value }
function Sum-Decimal($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += (D $value) }
    $total
}
function Discount-Denominator([decimal]$discountRate, [int]$years) {
    $factor = [decimal]1
    for ($i=0; $i -lt $years; $i++) { $factor *= 1 + $discountRate }
    $factor
}
function Setting([string]$key, [string]$id, [hashtable]$overrides) {
    if ($overrides.ContainsKey($key) -and $material[$key].Ids.Contains($id)) { return (D $overrides[$key]) }
    D $material[$key].Base
}
function Get-Opening([decimal]$discountRate, [decimal]$pastBuybacks) {
    $shareOfQuarter = (D $bridge.PastDays)/(D $bridge.QuarterDays)
    $stubNet = ((D $bridge.Revenue)*(D $bridge.GrossMargin)-(D $bridge.Opex))*(1-(D $bridge.CashTax))*$shareOfQuarter
    $stubOwner = $stubNet + (D $bridge.Dep) - (D $bridge.Capex) - (D $bridge.WC) - (D $bridge.TaxPayableRelease) - (D $bridge.Other)
    $cash = (D $filing.Cash) + $stubOwner + (D $bridge.ExpensedSbcCashAdd) - (D $bridge.SbcTaxWithheld) - $pastBuybacks
    $trade = (Sum-Decimal @($filing.Receivables,$filing.Inventory,$filing.OtherTrade)) - (Sum-Decimal @($filing.Payables,$filing.Accruals,$filing.Contract,$filing.Refund))
    $filedTaxLiability = (D $filing.TaxPayable)-(D $filing.TaxReceivable)
    $filedPlant = Sum-Decimal @($filing.OwnedPlant,$filing.LeaseNet,$filing.VentureAssets)
    $latestCapital = $trade - $filedTaxLiability + $filedPlant + (D $filing.VentureBuildingPrepaid) + (D $filing.ShanghaiInterest) + (D $filing.Goodwill) + (D $filing.NormalCash)
    $locked = ((D $filing.Nanya)-((D $filing.Nanya)-(D $filing.NanyaBasis))*(D $filing.NanyaTax))/(Discount-Denominator $discountRate $filing.NanyaYears)
    $assets = $cash+(D $filing.Deposit)-(D $filing.NormalCash)-(D $filing.TrappedCash)+$locked+(D $filing.ShanghaiReceivable)
    [pscustomobject]@{Cash=$cash; StubIncome=$stubNet; StubOwner=$stubOwner; Trade=$trade+(D $bridge.WC); TaxLiability=$filedTaxLiability-(D $bridge.TaxPayableRelease)
        Plant=$filedPlant+(D $bridge.Capex)-(D $bridge.Dep); Other=(D $filing.VentureBuildingPrepaid)+(D $filing.ShanghaiInterest)+(D $bridge.Other); Assets=$assets; Locked=$locked
        LatestCapital=$latestCapital; DebtShare=$fundedDebt/$latestCapital}
}
function Get-FirstYearRevenue($branch) {
    $fractions = @(((D $bridge.RemainDays)/(D $bridge.QuarterDays)),[decimal]1,[decimal]1,[decimal]1,((D $bridge.Period1LastQuarterDays)/(D $bridge.QuarterDays)))
    $quarterList = (,$quarterGuided) + $quarters[$branch]
    $segmentRevenue = [decimal[]]@(0,0,0)
    for ($quarter=0; $quarter -lt 5; $quarter++) {
        for ($segment=0; $segment -lt 3; $segment++) {
            $segmentRevenue[$segment] += (D $quarterList[$quarter][$segment])*$fractions[$quarter]
        }
    }
    ,$segmentRevenue
}
function Get-Outcome([string]$id, [decimal]$discountRate, [hashtable]$overrides=@{}, [switch]$NoBorrowing, [switch]$HoldRatios) {
    if ($id -eq 'F') {
        $grossRecovery = (Sum-Decimal @($recovery.Cash,$recovery.DevicesAndIP,$recovery.Nanya)) + (D $filing.Receivables)*(D $recovery.ReceivableFactor) + (D $filing.Inventory)*(D $recovery.InventoryFactor) + (D $filing.VentureAssets)*(D $recovery.VentureFactor)
        $claims = Sum-Decimal @($recovery.DrawnCredit,$recovery.Trade,$recovery.CustomerClaims,$recovery.TaxAndPayroll,$recovery.GuaranteesAndLeases)
        $shortfall = $grossRecovery-$claims-(D $recovery.Cost)
        $raw = $shortfall/(Discount-Denominator $discountRate $recovery.Year)/$shares
        return [pscustomobject]@{Id=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Schedule=@(); GrossRecovery=$grossRecovery; RecoveryClaims=$claims; RecoveryCost=(D $recovery.Cost)}
    }
    $branch = $id
    if ($id -in @('D','E')) { $branch='A' }
    $inputs = $plans[$branch]
    $opening = Get-Opening $discountRate (Setting CashRetained $id $overrides)
    $L = $opening.DebtShare
    if ($NoBorrowing) { $L = [decimal]0 }
    $periodOne = Get-FirstYearRevenue $branch
    $schedule = [System.Collections.Generic.List[object]]::new()
    $plant = $opening.Plant
    $otherAssets = $opening.Other
    $wc = $opening.Trade
    $taxLiability = $opening.TaxLiability
    $debt = $fundedDebt
    $openingEquity = $plant+$otherAssets+$wc-$taxLiability+(D $filing.Goodwill)+(D $filing.NormalCash)-$debt
    $equity = $openingEquity
    $operatingCash = D $filing.NormalCash
    $holdYear = $inputs.FadeStart
    if ($id -eq 'E') { $holdYear = 9 }
    $previousRevenue = [decimal]0
    $presentValue = [decimal]0
    $df = [decimal]1
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $scale = [decimal]1
        $terminalPrice = [decimal]1
        $troughPrice = [decimal]1
        if ($year -ge 5) {
            $scale = 1 + ((Setting ShipmentScale $id $overrides)-1)*(D ($year-4))/6
            $terminalPrice = 1 + ((Setting MatureASP $id $overrides)-1)*(D ($year-4))/6
        }
        if ($year -in @(2,3,4)) { $troughPrice = Setting ContractTrough $id $overrides }
        $dcBits = (D $inputs.DCBits[$i])*(D $densityDC[$i])*$scale
        $edgeBits = (D $inputs.EdgeBits[$i])*(D $densityEdge[$i])*$scale
        $conBits = (D $common.ConsumerBits[$i])*$scale
        $dcPrice = (D $inputs.DCPrice[$i])/(D $densityDC[$i]) * $terminalPrice * $troughPrice
        $edgePrice = (D $inputs.EdgePrice[$i])/(D $densityEdge[$i]) * $terminalPrice * $troughPrice
        $conPrice = (D $common.ConsumerPrice[$i])*$terminalPrice
        $dc = $periodOne[0]*$dcBits*$dcPrice
        $edge = $periodOne[1]*$edgeBits*$edgePrice
        $consumer = $periodOne[2]*$conBits*$conPrice
        $hbf = [decimal]0
        $hbfVariable = [decimal]0
        $hbfResearch = [decimal]0
        if ($id -eq 'D') {
            $hbf = (D $hbfBits[$i])*(D $hbfPrice[$i])*(Setting HbfScale $id $overrides)
            $hbfVariable = $hbf*(D $hbfCost[$i])
            $hbfResearch = (D $hbfRD[$i])*(Setting HbfScale $id $overrides)
        }
        $ars = (D $inputs.ArDays[$i]) + (Setting WorkingDays $id $overrides)
        $ids = D $inputs.InvDays[$i]
        $pds = D $inputs.PayDays[$i]
        $advanceRate = (D $inputs.Advance[$i])*(Setting CustomerAdvances $id $overrides)
        $fixed = D $inputs.Fixed[$i]
        $idle = D $inputs.Idle[$i]
        $sb = (D $inputs.Sbc[$i])*(Setting SbcScale $id $overrides)
        $rd = (D $inputs.RD[$i])+$hbfResearch
        $sg = D $inputs.SG[$i]
        $transition = [decimal]0
        $capRatio = D $inputs.Cap[$i]
        $depRatio = D $inputs.Dep[$i]
        $otherRatio = D $inputs.Other[$i]
        $isMerchant = $id -eq 'E' -and $year -gt 8
        if ($isMerchant) {
            $m = $year-9
            $dcBits *= (D $merchantDC[$m])*(Setting MerchantAccess $id $overrides)
            $edgeBits *= (D $merchantEdge[$m])*(Setting MerchantAccess $id $overrides)
            $conBits *= (D $merchantRetail[$m])*(Setting MerchantAccess $id $overrides)
            $dc = $periodOne[0]*$dcBits*$dcPrice
            $edge = $periodOne[1]*$edgeBits*$edgePrice
            $consumer = $periodOne[2]*$conBits*$conPrice
            $fixed = D $merchantFixed[$m]
            $idle = [decimal]0
            $rd = (D $merchantOpex[$m]) * [decimal]'.66'
            $sg = (D $merchantOpex[$m]) - $rd
            $sb = (D $merchantSbc[$m])*(Setting SbcScale $id $overrides)
            $transition = D $merchantTransition[$m]
            $capRatio = D $merchantCap[$m]
            $depRatio = D $merchantDep[$m]
            $otherRatio = D $merchantOther[$m]
            $ars = (D $merchantArDays[$m])+(Setting WorkingDays $id $overrides)
            $ids = D $merchantInvDays[$m]
            $pds = D $merchantPayDays[$m]
            $advanceRate = (D $merchantAdvance[$m])*(Setting CustomerAdvances $id $overrides)
        }
        $ordinaryRevenue = $dc+$edge+$consumer
        $revenue = $ordinaryRevenue+$hbf
        $costFactor = 1 + ((Setting UnitCost $id $overrides)-1)*(D $i)/9
        $dcCost = $periodOne[0]*$dcBits*[decimal]'.135'*(D $inputs.CostDC[$i])*$costFactor
        $edgeCost = $periodOne[1]*$edgeBits*[decimal]'.160'*(D $inputs.CostEdge[$i])*$costFactor
        $consumerCost = $periodOne[2]*$conBits*[decimal]'.500'*(1-[decimal]'.041'*(D $i))*$costFactor
        if ($isMerchant) {
            $dcCost = $dc*(D $merchantGrossCashCost[$m])*$costFactor
            $edgeCost = $edge*(D $merchantGrossCashCost[$m])*$costFactor
            $consumerCost = $consumer*(D $merchantGrossCashCost[$m])*$costFactor
        }
        $variable = $dcCost+$edgeCost+$consumerCost+$hbfVariable
        $capitalActivity = ($dc+$edge)/($terminalPrice*$troughPrice) + $consumer/$terminalPrice
        $dep = $capitalActivity*$depRatio+$hbf*(D $hbfDep)
        $capSensitivity = 1 + ((Setting CapacitySpend $id $overrides)-1)*(D $i)/9
        $capex = ($capitalActivity*$capRatio+$hbf*(D $hbfCap))*$capSensitivity
        $otherSpend = ($capitalActivity*$otherRatio+$hbf*(D $hbfOther))*$capSensitivity
        $costOfSales = $variable+$fixed+$idle+$dep+$sb*[decimal]'.08'
        $ebit = $revenue-$costOfSales-($rd+$sg)*(Setting Overhead $id $overrides)-$sb*[decimal]'.92'-$transition
        $ar = $revenue*$ars/365
        $inventory = ($variable+$fixed)*$ids/365
        $payables = ($variable+$fixed)*$pds/365
        $advances = $revenue*$advanceRate
        $otherTrade = $revenue*[decimal]'-.018'
        $tradeClosing = $ar+$inventory-$payables-$advances+$otherTrade
        if ($HoldRatios -and $year -gt $holdYear) {
            $anchor = $schedule[$holdYear-1]
            $ebit=$revenue*$anchor.Margin
            $capex=$revenue*$anchor.Capex/$anchor.Revenue
            $dep=$revenue*$anchor.Dep/$anchor.Revenue
            $tradeClosing=$revenue*$anchor.Trade/$anchor.Revenue
        }
        $interest = $debt*[decimal]'.0615'
        $rateTax = (D $common.CashTax[$i])+(Setting TaxRate $id $overrides)
        $credit = D $common.TaxCreditUse[$i]
        $taxable = [math]::Max([decimal]0,$ebit-$interest)
        $tax = [math]::Max([decimal]0,$taxable*$rateTax-$credit)
        $netIncome=$ebit-$interest-$tax
        $nopat=$ebit-[math]::Max([decimal]0,[math]::Max([decimal]0,$ebit)*$rateTax-$credit)
        $taxClosing=[math]::Max([decimal]0,$tax*[decimal]'.12')
        $cashClosing=[math]::Max((D $filing.NormalCash),$revenue*(D $filing.CashOperatingRatio))
        $wcSpend=$tradeClosing-$wc+$taxLiability-$taxClosing+$cashClosing-$operatingCash
        $netInvestment=$capex-$dep+$wcSpend+$otherSpend
        $borrowing=$L*$netInvestment
        $owner=$netIncome-$netInvestment+$borrowing
        $df *= 1+$discountRate
        $pv=$owner/$df
        $presentValue += $pv
        $writeDown = [decimal]0
        if ($id -eq 'E' -and $year -eq 9) {
            $plantLoss = $plant*$merchantStrandedPlant
            $prepayLoss = $otherAssets*$merchantStrandedPrepayments
            $writeDown = $plantLoss+$prepayLoss
            $plant -= $plantLoss
            $otherAssets -= $prepayLoss
        }
        $plant += $capex-$dep
        $otherAssets += $otherSpend
        $equity += $netIncome-$owner-$writeDown
        $operatingCash=$cashClosing
        $debt += $borrowing
        $wc=$tradeClosing
        $taxLiability=$taxClosing
        $capital=$plant+$otherAssets+$wc-$taxLiability+(D $filing.Goodwill)+$operatingCash
        if ([math]::Abs($capital-$debt-$equity) -gt [decimal]'.000000001') { throw "Balance difference in $id period $year" }
        $growth = $null
        if ($previousRevenue -gt 0) { $growth=$revenue/$previousRevenue-1 }
        $previousRevenue=$revenue
        $schedule.Add([pscustomobject]@{ID=$id; Year=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); DCBits=$dcBits; DCPrice=$dcPrice; EdgeBits=$edgeBits; EdgePrice=$edgePrice; ConsumerBits=$conBits; ConsumerPrice=$conPrice
            DC=$dc; Edge=$edge; Consumer=$consumer; HBF=$hbf; Revenue=$revenue; Growth=$growth; DCCost=$dcCost; EdgeCost=$edgeCost; ConsumerCost=$consumerCost; HbfCost=$hbfVariable; CostOfSales=$costOfSales;
            Variable=$variable; Fixed=$fixed; Idle=$idle; RD=$rd; SG=$sg; SBC=$sb; Transition=$transition; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; TaxRate=$rateTax; Credit=$credit; NOPAT=$nopat
            NetIncome=$netIncome; Impairment=$writeDown; IncomeAfterImpairment=$netIncome-$writeDown; Dep=$dep; Capex=$capex; WCInvestment=$wcSpend; OtherInvestment=$otherSpend; NetInvestment=$netInvestment; NetBorrowing=$borrowing; OwnerCash=$owner; DiscountDenominator=$df; PV=$pv
            AR=$ar; Inventory=$inventory; Payables=$payables; Advances=$advances; OtherTrade=$otherTrade; Trade=$wc; TaxPayable=$taxLiability; NetPlant=$plant; OtherOperatingAssets=$otherAssets;
            Goodwill=(D $filing.Goodwill); OperatingCash=$operatingCash; Capital=$capital; Debt=$debt; Equity=$equity; BalanceCheck=$capital-$debt-$equity })
    }
    $end = $schedule[9]
    $growth = Setting TerminalGrowth $id $overrides
    $R = $discountRate # Only evidenced moat expires in 2034, before P10.
    $terminalSales=$end.Revenue*(1+$growth)
    $cyclePrices = $terminalCycle.Ordinary
    if ($id -eq 'C') { $cyclePrices = $terminalCycle.LowCost }
    $termSalesByPhase = [decimal]0
    $termEBITByPhase = [decimal]0
    for ($phase=0; $phase -lt $cyclePrices.Count; $phase++) {
        $phaseSales = $terminalSales * (D $cyclePrices[$phase])
        $phaseIdle = $end.Idle*(1+$growth)*((D $terminalCycle.Idle[$phase])-1)
        $termSalesByPhase += $phaseSales
        $termEBITByPhase += $phaseSales-$terminalSales*(1-$end.Margin)-$phaseIdle
    }
    if ([math]::Abs($termSalesByPhase/$cyclePrices.Count-$terminalSales) -gt [decimal]'.000000001') { throw 'Cycle does not reconcile to average sales' }
    $terminalEBIT=$termEBITByPhase/$cyclePrices.Count
    $terminalTaxRate=$end.TaxRate
    $terminalNOPAT=$terminalEBIT*(1-$terminalTaxRate)
    $terminalInterest=$end.Debt*[decimal]'.0615'
    $terminalIncome=($terminalEBIT-$terminalInterest)*(1-$terminalTaxRate)
    $terminalNet=($growth/$R)*$terminalNOPAT
    $terminalBorrowing=$L*$terminalNet
    $terminalOwner=$terminalIncome-$terminalNet+$terminalBorrowing
    $terminalValue=$terminalOwner/($discountRate-$growth)
    $terminalPV=$terminalValue/$df
    $raw=($presentValue+$terminalPV+$opening.Assets)/$shares
    [pscustomobject]@{Id=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Schedule=$schedule
        Explicit=$presentValue; TerminalPV=$terminalPV; Assets=$opening.Assets; R=$R; Reinvest=$growth/$R
        TermSales=$terminalSales; TermEBIT=$terminalEBIT; TermNOPAT=$terminalNOPAT; TermNI=$terminalIncome; TermReinvest=$terminalNet; TermOwner=$terminalOwner; TermValue=$terminalValue }
}
function Get-Portfolio([decimal]$discountRate, [hashtable]$overrides=@{}, [switch]$NoBorrowing, [switch]$HoldRatios) {
    $weighted=[decimal]0
    $results=[ordered]@{}
    foreach ($id in $probabilities.Keys) {
        $outcome=Get-Outcome $id $discountRate $overrides -NoBorrowing:$NoBorrowing -HoldRatios:$HoldRatios
        $weighted+=$outcome.Value*(D $probabilities[$id])
        $results[$id]=$outcome
    }
    [pscustomobject]@{Weighted=$weighted; Results=$results}
}

if ((Discount-Denominator ([decimal]'.10') 2) -ne [decimal]'1.21') { throw 'Discount multiplication test failed' }
$knownPV=[decimal]121/(Discount-Denominator ([decimal]'.10') 2)
$knownTerminal=([decimal]10-([decimal]'.025'/[decimal]'.10')*10)/([decimal]'.10'-[decimal]'.025')
if ($knownPV -ne 100 -or $knownTerminal -ne 100) { throw 'Known calculation failed' }
if ((Sum-Decimal $probabilities.Values) -ne 1) { throw 'Probabilities must sum to one' }

$base=Get-Portfolio $rate
$minus=Get-Portfolio ($rate-[decimal]'.01')
$plus=Get-Portfolio ($rate+[decimal]'.01')
$noDebt=Get-Portfolio $rate -NoBorrowing
$fixed=Get-Portfolio $rate -HoldRatios
$open=Get-Opening $rate (D $bridge.Buybacks)
$fy25Capital=(D $past.July25Equity)+(D $past.July25Debt)-(D $past.July25Cash)
$fy26Capital=(D $past.July26Equity)+(D $past.July26Debt)-(D $past.July26Cash)-(D $past.July26Nanya)
$fy25Roic=(D $past.FY25OperatingClean)*(1-(D $past.ComparableTax))/$fy25Capital
$fy26Roic=(D $past.FY26OperatingClean)*(1-(D $past.ComparableTax))/(($fy25Capital+$fy26Capital)/2)
Write-Output ('Constants r={0:P4} shares={1} excess={2:N4} debtShare={3:P2} g={4:P2}' -f $rate,$shares,$open.Assets,$open.DebtShare,$g)
Write-Output ('Bridge cash={0:N4} stub NI={1:N4} stub owner={2:N4} trade={3:N4} taxLiab={4:N4} productive={5:N4} other={6:N4} NanyaPV={7:N4} latest capital={8:N4}' -f $open.Cash,$open.StubIncome,$open.StubOwner,$open.Trade,$open.TaxLiability,$open.Plant,$open.Other,$open.Locked,$open.LatestCapital)
Write-Output ('Past net cash ROIC proxies FY25 {0:P2}; FY26 {1:P2}; denominator {2:N3} / {3:N3}' -f $fy25Roic,$fy26Roic,$fy25Capital,$fy26Capital)
foreach ($id in $base.Results.Keys) {
    $value=$base.Results[$id]
    Write-Output ("{0} {1} p={2:P0} Value={3:N2} Raw={4:N2} explicitPV={5:N3} terminalPV={6:N3} r-={7:N2} r+={8:N2} noBorrow={9:N2} fixed={10:N2}" -f $id,$names[$id],(D $probabilities[$id]),$value.Value,$value.Raw,$value.Explicit,$value.TerminalPV,$minus.Results[$id].Value,$plus.Results[$id].Value,$noDebt.Results[$id].Value,$fixed.Results[$id].Value)
    if ($value.Schedule.Count -eq 0) {
        Write-Output ('  Distress proceeds={0:N3}; creditor claims={1:N3}; costs={2:N3}' -f $value.GrossRecovery,$value.RecoveryClaims,$value.RecoveryCost)
        continue
    }
    $p5=$value.Schedule[4]
    $p10=$value.Schedule[9]
    Write-Output ('  P5={0:N2} gap={1:P1}; P10={2:N2} gap={3:P1} growth={4:P2}; margin={5:P2}; term sales/EBIT/NOPAT/net investment/ocf/TV={6:N3}/{7:N3}/{8:N3}/{9:N3}/{10:N3}/{11:N3}' -f $p5.Revenue,($p5.Revenue/(D $marketSizes[$id][0])-1),$p10.Revenue,($p10.Revenue/(D $marketSizes[$id][1])-1),$p10.Growth,$p10.Margin,$value.TermSales,$value.TermEBIT,$value.TermNOPAT,$value.TermReinvest,$value.TermOwner,$value.TermValue)
}
Write-Output ('Weighted base={0:N4}; minus={1:N4}; plus={2:N4}; no debt={3:N4}; held={4:N4}' -f $base.Weighted,$minus.Weighted,$plus.Weighted,$noDebt.Weighted,$fixed.Weighted)
$rangeResults=foreach ($key in $material.Keys) {
    $item=$material[$key]
    $lo=Get-Portfolio $rate @{$key=$item.Low}
    $hi=Get-Portfolio $rate @{$key=$item.High}
    [pscustomobject]@{Key=$key; Low=$item.Low; High=$item.High; LowValue=$lo.Weighted; HighValue=$hi.Weighted; Change=[math]::Abs($hi.Weighted-$lo.Weighted)}
}
$rangeResults | Sort-Object Change -Descending | Format-Table Key,Low,High,@{Name='LowValue';Expression={'{0:N2}' -f $_.LowValue}},@{Name='HighValue';Expression={'{0:N2}' -f $_.HighValue}},@{Name='Swing';Expression={'{0:N2}' -f $_.Change}}
if ($WriteSchedules) {
    $allRows = foreach ($id in $base.Results.Keys) { $base.Results[$id].Schedule }
    $allRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation -Encoding UTF8
    foreach ($id in $base.Results.Keys) {
        if ($id -eq 'F') { continue }
        $value=$base.Results[$id]
        $lines=@("| P | Datacenter | Edge | Consumer | HBF | Sales | EBIT % | Tax | NI common | D&A | Capex | Delta WC | Other inv. | Borrow | Owner CF | PV | Closing capital |","|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|")
        foreach ($row in $value.Schedule) {
            $lines+=('| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:P1} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2} | {15:N2} | {16:N2} |' -f $row.Year,$row.DC,$row.Edge,$row.Consumer,$row.HBF,$row.Revenue,$row.Margin,$row.Tax,$row.NetIncome,$row.Dep,$row.Capex,$row.WCInvestment,$row.OtherInvestment,$row.NetBorrowing,$row.OwnerCash,$row.PV,$row.Capital)
        }
        $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot "02-model-outcome-$id.md") -Encoding UTF8
    }
    $rangeResults | Sort-Object Change -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv') -NoTypeInformation -Encoding UTF8
}
