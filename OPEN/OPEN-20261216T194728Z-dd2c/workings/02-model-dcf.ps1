param(
    [ValidateSet('Base','All','Screen','Forecast','Schedules')][string]$Mode = 'All',
    [string]$Assumption = '',
    [decimal]$Value = 0d
)
$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-16'
$treasury = 0.0484d
$erp = 0.0462d
$baseRate = $treasury + $erp
$shares = 1067.314882d
$openingBalance = @{
    Cash=910d; Reserve=500d; Inventory=2568d; Warehouse=2367d; Restricted=98d
    Escrow=14d; Current=30d; Payables=71d; WarehouseAccrual=4d
    Ppe=25d; Intangible=5d; Goodwill=7d; RightOfUse=9d; Lease=8d
    OtherOpAssets=1d; OtherOpLiab=1d; ParentDebt=712d; ParentAccrual=2d
    PrivateBook=73d; ReportedEquity=592d; DebtIssueCosts=17d
}
$q4 = @{
    Units=2850d; Price=367000d; FeeSides=650d; Agency=6d; Title=2d; Mortgage=1d; Buy=990d
    Rehab=19d; Marks=25d; Sell=29d; Hold=16d; Variable=36d; FeeCost=6d; Fixed=38d
    Sbc=90d; MarketSbc=77d; Da=9d; Capex=5d; Other=0d; Tax=1d; InterestIncome=7d
    EndInventory=3135d; EndWarehouse=2758.8d; EndRestricted=125.4d
    EndEscrow=18d; EndCurrent=32d; EndPayables=76d
}
$tax = @{
    Fed=0.21d; State=0.04d; AnnualMinimum=1d; FederalFloor=0.20d
    StateCap=0.60d; StateNol=803d; FedNol=2900d; FedCredit=45d; StateCredit=15.5d
    CreditUse=0.50d; FedCreditExpiryYear=2035
}
# Assumptions that can be changed from the command line, with supportable screening bounds.
$inputs = [ordered]@{
    Growth            = @{Mid=0.025d; Lo=0.020d; Hi=0.035d}
    BuySpread         = @{Mid=0.003d; Lo=-0.012d; Hi=0.009d}
    WarehouseRate     = @{Mid=0.074d; Lo=0.062d; Hi=0.092d}
    Advance           = @{Mid=0.83d; Lo=0.75d; Hi=0.90d}
    Sell              = @{Mid=0.0275d; Lo=0.022d; Hi=0.034d}
    InventoryDays     = @{Mid=95d; Lo=75d; Hi=125d}
    Volume            = @{Mid=1d; Lo=0.78d; Hi=1.18d}
    AgencyTake        = @{Mid=0.0210d; Lo=0.016d; Hi=0.024d}
    AgencyRetention   = @{Mid=0.26d; Lo=0.17d; Hi=0.37d}
    Overhead          = @{Mid=1d; Lo=0.85d; Hi=1.25d}
    RefiRate          = @{Mid=0.085d; Lo=0.0675d; Hi=0.105d}
    Reserve           = @{Mid=500d; Lo=425d; Hi=625d}
    Private           = @{Mid=50d; Lo=25d; Hi=73d}
    FedUse            = @{Mid=160d; Lo=35d; Hi=300d}
    Attach            = @{Mid=1d; Lo=0.65d; Hi=1.30d}
    CapitalizedSpend  = @{Mid=1d; Lo=0.75d; Hi=1.40d}
    DistressHaircut   = @{Mid=0.20d; Lo=0.14d; Hi=0.26d}
}
# Profiles use periods 1 through 10. P1 activity is the FY27 rate, then blended with the December FY26 stub.
# Buy is the fraction of resale proceeds paid for homes after seller fees and residuals, before rehab and marks.
$profiles = [ordered]@{
    A = @{
        Name='Disciplined Cash Buying'; Weight=0.40d
        Units=@(11600,12200,13400,14400,15500,17000,12400,15500,19550,20000)
        Sides=@(5000,7500,10500,13300,15000,15100,11000,13700,15150,15500)
        Buy=@(.913,.903,.900,.895,.893,.892,.908,.894,.891,.894)
        Rehab=@(.019,.018,.018,.017,.017,.016,.018,.017,.016,.017)
        Marks=@(.012,.006,.004,.003,.003,.003,.011,.005,.003,.004)
        Days=@(128,112,104,99,95,92,124,102,89,95)
        Hold=@(43,44,44,45,46,46,47,48,49,50)
        Variable=@(3900,3710,3550,3400,3280,3230,3450,3300,3250,3350)
        Fixed=@(149,151,153,155,158,161,158,162,165,170)
        Sbc=@(242,189,96,52,42,43,43,44,45,47)
        MarketSbc=@(190,145,50,8,0,0,0,0,0,0)
        Capex=@(21,22,25,27,30,32,30,32,35,38)
        Da=@(18,19,21,22,24,26,27,28,30,33)
        Other=@(2,2,3,2,2,2,1,2,2,2)
        Reserve=@(500,500,500,500,500,500,500,500,500,500)
        DebtCap=@(712,745,770,390,395,410,410,410,425,440)
    }
    B = @{
        Name='Embedded Agent Distribution'; Weight=0.15d
        Units=@(12500,15500,19000,22800,27000,32100,23400,30400,40000,41000)
        Sides=@(6500,10700,17000,22500,30000,39500,28700,36000,44900,46000)
        Buy=@(.910,.900,.892,.887,.883,.882,.901,.885,.881,.885)
        Rehab=@(.019,.018,.017,.017,.016,.016,.018,.017,.016,.016)
        Marks=@(.011,.006,.004,.003,.003,.003,.011,.005,.003,.004)
        Days=@(124,107,97,91,89,87,120,96,86,92)
        Hold=@(43,44,44,45,46,46,47,48,49,50)
        Variable=@(4150,4000,3790,3650,3510,3460,3670,3500,3440,3550)
        Fixed=@(154,162,171,184,196,211,214,223,236,245)
        Sbc=@(247,194,104,61,56,61,61,63,66,69)
        MarketSbc=@(190,145,50,8,0,0,0,0,0,0)
        Capex=@(28,33,40,46,52,60,54,61,67,72)
        Da=@(20,22,26,31,36,41,46,49,55,60)
        Other=@(5,7,8,8,7,7,3,5,5,5)
        Reserve=@(500,500,500,500,500,525,525,525,550,565)
        DebtCap=@(712,825,925,1000,1100,1150,1150,1150,1150,1150)
    }
    C = @{
        Name='Partner Origination Retreat'; Weight=0.15d
        Units=@(8100,4850,4400,4450,4500,4650,3400,4110,4875,5000)
        Sides=@(4000,7000,10000,13000,17400,19950,14400,18300,22100,22500)
        Buy=@(.922,.904,.884,.880,.879,.878,.892,.881,.877,.881)
        Rehab=@(.018,.017,.016,.016,.016,.015,.017,.016,.015,.016)
        Marks=@(.019,.008,.004,.003,.003,.003,.011,.005,.003,.004)
        Days=@(114,104,96,94,92,90,117,98,90,94)
        Hold=@(43,44,44,45,46,46,47,48,49,50)
        Variable=@(4320,3990,3780,3750,3750,3750,3890,3830,3770,3870)
        Fixed=@(134,105,79,69,64,64,63,66,68,70)
        Sbc=@(216,151,70,30,23,22,22,23,24,25)
        MarketSbc=@(170,110,40,5,0,0,0,0,0,0)
        Capex=@(15,12,11,11,12,12,10,12,13,14)
        Da=@(17,15,13,12,11,10,10,10,11,11)
        Other=@(2,2,1,1,1,1,1,1,1,1)
        Reserve=@(450,350,275,240,225,225,225,230,235,240)
        DebtCap=@(712,712,712,385,385,385,385,385,385,385)
    }
    D = @{
        Name='Statutory Fee Pivot'; Weight=0.20d
        Units=@(8100,350,0,0,0,0,0,0,0,0)
        Sides=@(3200,6700,12100,17900,25000,29500,22400,31200,43900,45000)
        Buy=@(.938,.947,.900,.900,.900,.900,.900,.900,.900,.900)
        Rehab=@(.017,.015,.016,.016,.016,.016,.016,.016,.016,.016)
        Marks=@(.021,.010,.004,.004,.004,.004,.004,.004,.004,.004)
        Days=@(17,0,0,0,0,0,0,0,0,0)
        Hold=@(45,46,46,46,46,47,48,48,49,50)
        Variable=@(3650,3050,3000,3000,3000,3000,3000,3000,3000,3000)
        Fixed=@(108,77,58,48,47,49,47,49,51,53)
        Sbc=@(174,100,47,23,16,16,16,17,18,19)
        MarketSbc=@(135,68,22,4,0,0,0,0,0,0)
        Capex=@(15,13,11,10,11,11,10,11,12,13)
        Da=@(17,15,12,10,9,9,9,9,10,10)
        Other=@(4,3,2,1,1,1,1,1,1,1)
        Reserve=@(350,225,150,105,90,90,90,90,93,96)
        DebtCap=@(712,712,712,170,170,170,170,170,170,170)
    }
}
$housePrice = @(369000,377000,384000,392000,400000,410000,389000,419000,442000,450000)
$warehouseCashRateStart = 0.069d
$normalCashPledge = 0.040d
$stressCashPledge = 0.065d
$distress = @{
    Weight=.10d; Period=2; VIEshare=.994d; InventSaleCost=.045d
    VIEother=21d; VIEotherRecovery=.75d; VIEotherClaims=48d
    OtherRecovery=18d; PrivateRecovery=35d; ParentClaims=38d
    TransitionBurn=190d; DistressCost=70d; AccruedNote=9d
}
$history = @{
    FY24Equity=713d; FY24ParentDebt=378d; FY24Cash=671d; FY24Investments=67d
    FY25Equity=1005d; FY25ParentDebt=193d; FY25Cash=962d; FY25Investments=68d
    FY25Ebit=-287d; FY25WarehouseExpense=102d
}
$roughSize = @{A=@(6400d,9200d); B=@(11200d,19000d); C=@(2000d,2500d); D=@(250d,450d)}

function Get-Min([decimal]$First, [decimal]$Second) {
    return [Math]::Min($First,$Second)
}
function Get-Max([decimal]$First, [decimal]$Second) {
    return [Math]::Max($First,$Second)
}
function Get-Blend([decimal]$Start, [decimal]$Finish, [decimal]$Fraction) {
    return $Start + ($Finish - $Start) * $Fraction
}
function Get-Discount([decimal]$Rate, [int]$Periods) {
    $factor = 1d
    foreach ($year in 1..$Periods) { $factor /= (1d + $Rate) }
    return $factor
}

# Known calculation first. 121 due in two years at 10% is worth 100.
if ([decimal]::Round((121d * (Get-Discount 0.10d 2)),10) -ne 100d) { throw 'Known PV did not equal 100.' }

function Get-Assumptions([string]$OverrideKey = '', [decimal]$OverrideValue = 0d) {
    $chosen = @{}
    foreach ($key in $inputs.Keys) { $chosen[$key] = [decimal]$inputs[$key].Mid }
    if ($OverrideKey) {
        if (-not $chosen.ContainsKey($OverrideKey)) { throw "Unknown assumption $OverrideKey" }
        $chosen[$OverrideKey] = $OverrideValue
    }
    return $chosen
}

function Get-Opening([hashtable]$Inputs) {
    $filed = $openingBalance
    $w0 = $filed.Inventory + $filed.Restricted + $filed.Escrow + $filed.Current - $filed.Payables - $filed.Warehouse - $filed.WarehouseAccrual
    $leaseNet = $filed.RightOfUse - $filed.Lease
    $fixed = $filed.Ppe + $filed.Intangible + $filed.Goodwill + $leaseNet + $filed.OtherOpAssets - $filed.OtherOpLiab
    $capital = $Inputs.Reserve + $w0 + $fixed
    $debtShare = $filed.ParentDebt / $capital
    $fraction = [decimal](($valuationDate - [datetime]'2026-09-30').Days) / 92d
    $post = 1d - $fraction
    $q4Gross = $q4.Units * $q4.Price / 1000000d + $q4.Agency + $q4.Title + $q4.Mortgage
    $q4EbitdaAdj = $q4Gross - $q4.Buy - $q4.Rehab - $q4.Sell - $q4.Hold - $q4.Variable - $q4.FeeCost - $q4.Fixed
    $q4Corporate = 62d * .07d / 4d
    $q4Property = $filed.Warehouse * $warehouseCashRateStart / 4d
    $q4Pretax = $q4EbitdaAdj - $q4.Marks - $q4.Da - $q4.Sbc - $q4Property - $q4Corporate
    $wQ4 = $q4.EndInventory + $q4.EndRestricted + $q4.EndEscrow + $q4.EndCurrent - $q4.EndPayables - $q4.EndWarehouse - $filed.WarehouseAccrual
    $q4ActualCash = $q4Pretax + $q4.InterestIncome - $q4.Tax + $q4.Da + $q4.Sbc - $q4.Capex - ($wQ4 - $w0)
    $cash = $filed.Cash + $q4ActualCash * $fraction - $filed.ParentAccrual
    $start = @{
        Inv=Get-Blend $filed.Inventory $q4.EndInventory $fraction
        Wh=Get-Blend $filed.Warehouse $q4.EndWarehouse $fraction
        Restricted=Get-Blend $filed.Restricted $q4.EndRestricted $fraction
        OtherWorking=Get-Blend ($filed.Escrow+$filed.Current-$filed.Payables-$filed.WarehouseAccrual) ($q4.EndEscrow+$q4.EndCurrent-$q4.EndPayables-$filed.WarehouseAccrual) $fraction
        Fixed=$fixed + ($q4.Capex - $q4.Da) * $fraction
        Reserve=[decimal]$Inputs.Reserve; Parent=$filed.ParentDebt; Cash=$cash
        DebtShare=$debtShare; SeptemberCapital=$capital; SeptemberNwc=$w0; PreFraction=$fraction
        PostFraction=$post; FY27Fraction=[decimal](($valuationDate.AddYears(1) - [datetime]'2026-12-31').Days) / 365d
        Excess=$cash - $Inputs.Reserve + $Inputs.Private
        Q4Pretax=$q4Pretax; Q4Property=$q4Property; Q4Corporate=$q4Corporate
        Q4AdjEbitda=$q4EbitdaAdj; Q4Revenue=$q4Gross; Q4Cash=$q4ActualCash
    }
    $start.Nwc = $start.Inv + $start.Restricted + $start.OtherWorking - $start.Wh + $start.Reserve
    $start.Equity = $start.Nwc + $start.Fixed - $start.Parent
    return $start
}

function Get-Flow([hashtable]$Profile,[int]$Index,[hashtable]$Inputs,[decimal]$Fraction) {
    $units = [decimal]$Profile.Units[$Index] * $Fraction
    if ($Index -ge 1 -and $Profile.Name -ne $profiles.D.Name) {
        $units *= (Get-Blend 1d $Inputs.Volume (Get-Min 1d ([decimal]$Index / 4d)))
    }
    $feeScale = Get-Blend 1d ((1d+$Inputs.Volume)/2d) (Get-Min 1d ([decimal]$Index / 4d))
    $sides = [decimal]$Profile.Sides[$Index] * $Fraction * $feeScale
    $price = [decimal]$housePrice[$Index]
    $buyRate = [decimal]$Profile.Buy[$Index] - $Inputs.BuySpread * (Get-Min 1d ([decimal]$Index/4d))
    $rehabRate = [decimal]$Profile.Rehab[$Index]
    $sellRate = $Inputs.Sell
    if ($Index -eq 0) { $sellRate += .004d }
    if ($Index -in @(1,6)) { $sellRate += .002d }
    $annualUnits = $units / $Fraction
    $days = [decimal]$Profile.Days[$Index]
    if ($Profile.Name -ne $profiles.D.Name) { $days *= $Inputs.InventoryDays / 95d }
    $holdingDays = $days
    if ($Profile.Name -eq $profiles.D.Name -and $Index -le 1) {
        $holdingDays = @(105d,30d)[$Index]
    }
    $homeRevenue = $units * $price / 1000000d
    $agency = $sides * $price * $Inputs.AgencyTake / 1000000d
    $eligible = ($units + $sides) * $Inputs.Attach
    $titleUnits = $eligible * .48d
    $mortgageUnits = $eligible * .075d
    $title = $titleUnits * 1600d * ($price / 400000d) / 1000000d
    $mortgage = $mortgageUnits * $price * .78d * .022d / 1000000d
    $capitalScale = $Inputs.CapitalizedSpend
    return @{
        Units=$units; Sides=$sides; TitleUnits=$titleUnits; MortgageUnits=$mortgageUnits; Price=$price
        Home=$homeRevenue; Agency=$agency; Title=$title; Mortgage=$mortgage; Revenue=$homeRevenue+$agency+$title+$mortgage
        Buy=$homeRevenue*$buyRate; Rehab=$homeRevenue*$rehabRate; Marks=$homeRevenue*[decimal]$Profile.Marks[$Index]
        Sell=$homeRevenue*$sellRate; Hold=$units*$holdingDays*[decimal]$Profile.Hold[$Index]/1000000d
        Variable=$units*[decimal]$Profile.Variable[$Index]/1000000d
        FeeCost=$agency*(1d-$Inputs.AgencyRetention)+$title*.60d+$mortgage*.81d
        Fixed=[decimal]$Profile.Fixed[$Index]*$Inputs.Overhead*$Fraction
        Sbc=[decimal]$Profile.Sbc[$Index]*$Fraction; MarketSbc=[decimal]$Profile.MarketSbc[$Index]*$Fraction
        Da=[decimal]$Profile.Da[$Index]*$Fraction*(Get-Blend 1d $capitalScale .70d)
        Capex=[decimal]$Profile.Capex[$Index]*$Fraction*$capitalScale
        Other=[decimal]$Profile.Other[$Index]*$Fraction*$capitalScale
        Inventory=$annualUnits*$days/365d*$price*($buyRate+$rehabRate)/1000000d
    }
}

function Get-Case([string]$Id,[hashtable]$Inputs,[decimal]$Rate,[bool]$NoNew = $false,[bool]$Freeze = $false) {
    $start = Get-Opening $Inputs
    if ($Rate -le $Inputs.Growth) { throw 'Discount rate must exceed growth.' }
    if ($Id -eq 'E') {
        $d = $distress
        $grossRecovery = $start.Inv * $d.VIEshare * (1d - $Inputs.DistressHaircut - $d.InventSaleCost)
        $vieNet = $grossRecovery + $start.Restricted * 93d/98d + $d.VIEother * $d.VIEotherRecovery - $start.Wh - $d.VIEotherClaims
        $parentAssets = $start.Cash + $d.OtherRecovery + $d.PrivateRecovery + (Get-Max 0d $vieNet)
        $parentClaims = $start.Parent + $d.ParentClaims + $d.TransitionBurn + $d.DistressCost + $d.AccruedNote
        $raw = ($parentAssets - $parentClaims) * (Get-Discount $Rate $d.Period)
        return [pscustomobject]@{
            Id='E'; Name='Creditor Led Workout'; Weight=$d.Weight; Raw=$raw; Equity=Get-Max 0d $raw
            PerShare=(Get-Max 0d $raw)/$shares; RecoveryAssets=$parentAssets; RecoveryClaims=$parentClaims
            VIEGross=$grossRecovery; VIEResidual=$vieNet; Rows=@(); Open=$start
        }
    }
    $profile = $profiles[$Id]
    $previous = $start
    $rows = @()
    $present = 0d
    $factor = 1d
    $fedNol = $tax.FedNol
    $stateNol = $tax.StateNol
    $fedCredit = $tax.FedCredit
    $stateCredit = $tax.StateCredit
    $legacy = 712d
    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $fyFraction = 1d
        if ($i -eq 0) { $fyFraction = $start.FY27Fraction }
        $flow = Get-Flow $profile $i $Inputs $fyFraction
        if ($i -eq 0) {
            $q = $start.PostFraction
            foreach ($field in @('Units','FeeSides','Agency','Title','Mortgage','Buy','Rehab','Marks','Sell','Hold','Variable','FeeCost','Fixed','Sbc','MarketSbc','Da','Capex','Other')) {
                $target = $field
                if ($field -eq 'FeeSides') { $target = 'Sides' }
                $flow[$target] += $q4[$field] * $q
            }
            $flow.Home += $q4.Units*$q4.Price/1000000d*$q
            $flow.Revenue = $flow.Home + $flow.Agency + $flow.Title + $flow.Mortgage
        }
        $inv = $flow.Inventory
        $pledge = $normalCashPledge
        $advance = $Inputs.Advance
        if ($period -eq 7) { $advance -= .08d; $pledge = $stressCashPledge }
        if ($period -eq 1 -and ($Id -eq 'A' -or $Id -eq 'B')) { $advance += .025d }
        if ($Id -eq 'D' -and $period -eq 1) { $advance -= .12d }
        $wh = $inv * $advance
        $restricted = $inv * $pledge
        $escrow = $flow.Home * .0035d
        $otherCurrent = $flow.Home*.004d + $flow.Agency*.035d + $flow.Title*.025d + $flow.Mortgage*1.5d
        $trade = $flow.Home*.011d + ($flow.Agency+$flow.Title+$flow.Mortgage)*.033d
        $operatingAccrual = $wh * .0017d
        $opWorking = $escrow + $otherCurrent - $trade - $operatingAccrual
        $reserve = [decimal]$profile.Reserve[$i] * $Inputs.Reserve / 500d
        $nwc = $reserve + $inv + $restricted + $opWorking - $wh
        # ABL interest follows opening-quarter balances. Linearly interpolate the three inside openings.
        $warehouseInterestBasis = (5d*$previous.Wh+3d*$wh)/8d
        $whInterest = $warehouseInterestBasis * $Inputs.WarehouseRate
        if ($period -eq 1) {
            # Warehouse balance after the Q4 stub, and run-off of inherited debt for D during FY27.
            $effectiveBalance = (5d*$q4.EndWarehouse+3d*$wh)/8d
            $whInterest = $start.Wh * $Inputs.WarehouseRate * $start.PostFraction/4d + $effectiveBalance * $Inputs.WarehouseRate * $fyFraction
        }
        $preCompEbit = $flow.Revenue - $flow.Buy - $flow.Rehab - $flow.Marks - $flow.Sell - $flow.Hold - $flow.Variable - $flow.FeeCost - $flow.Fixed - $flow.Da
        $gaapEbit = $preCompEbit - $flow.Sbc
        $ebit = $gaapEbit - $whInterest
        if ($Freeze -and $period -gt 6) {
            # Period 6 precedes the downturn and terminal fade. Keep the price/volume stress.
            $priorRatios = $rows[5]
            $ebit = $flow.Revenue * $priorRatios.Margin
            if ($period -eq 7) { $ebit -= $flow.Home*.012d }
            $flow.Capex = $flow.Revenue * $priorRatios.Capex / $priorRatios.Revenue
            $flow.Da = $flow.Revenue * $priorRatios.Da / $priorRatios.Revenue
            $nwc = $reserve + $flow.Revenue * ($priorRatios.Nwc-$priorRatios.Reserve)/$priorRatios.Revenue
            $opWorking = $nwc - $reserve - $inv - $restricted + $wh
        }
        $wcChange = $nwc - $previous.Nwc
        $investment = $flow.Capex - $flow.Da + $wcChange + $flow.Other
        $newFixed = $previous.Fixed + $flow.Capex - $flow.Da + $flow.Other
        if ($newFixed -lt 0d) { throw "$Id period $period fixed capital is negative." }
        $borrowingShare = Get-Min 1d $start.DebtShare
        if ($NoNew) { $borrowingShare = 0d }
        $parent = $previous.Parent + $borrowingShare * $investment
        $cap = [decimal]$profile.DebtCap[$i]
        if ($NoNew) { $cap = Get-Min $cap $previous.Parent }
        if ($period -lt 4) {
            # Outstanding 0% principal stays until maturity. The A note's 2028 put refinances at par where available.
            $parent = Get-Max $legacy $parent
        }
        $parent = Get-Max 0d (Get-Min $cap $parent)
        $netBorrow = $parent - $previous.Parent
        $externalParent = Get-Max 0d ($previous.Parent-$legacy)
        if ($period -le 2) { $parentInterest = 62d * .07d + $externalParent*$Inputs.RefiRate }
        elseif ($period -eq 3) { $parentInterest = (62d+$externalParent)*$Inputs.RefiRate }
        elseif ($period -eq 4) {
            $parentInterest = ((62d+$externalParent)*2d/3d+$parent/3d)*$Inputs.RefiRate
            $legacy = 0d
        }
        else { $parentInterest = $previous.Parent*$Inputs.RefiRate }
        if ($period -eq 1) { $parentInterest *= ($fyFraction+$start.PostFraction/4d) }
        $refiFees = 0d
        if ($period -eq 4) { $refiFees = $parent*.018d }
        $pretax = $ebit - $parentInterest - $refiFees
        $taxable = $pretax + $flow.MarketSbc
        $fedUsed = 0d
        $creditUsed = 0d
        if ($taxable -gt 0d) {
            $fedUsed = Get-Min $fedNol (Get-Min $Inputs.FedUse ($taxable*(1d-$tax.FederalFloor)))
            $stateUsed = Get-Min $stateNol ($taxable*$tax.StateCap)
            $fedTax = ($taxable-$fedUsed)*$tax.Fed
            $stateTax = ($taxable-$stateUsed)*$tax.State
            if ($valuationDate.Year+$period -lt $tax.FedCreditExpiryYear) {
                $creditUsed = Get-Min $fedCredit ($fedTax*$tax.CreditUse)
                $fedCredit -= $creditUsed
            }
            $stateCreditUsed = Get-Min $stateCredit ($stateTax*$tax.CreditUse)
            $stateCredit -= $stateCreditUsed
            $taxPaid = Get-Max $tax.AnnualMinimum ($fedTax+$stateTax-$creditUsed-$stateCreditUsed)
            $fedNol -= $fedUsed
            $stateNol -= $stateUsed
        } else {
            $fedNol -= $taxable
            $stateNol -= $taxable
            $taxPaid = $tax.AnnualMinimum
        }
        $ni = $pretax - $taxPaid
        $fcfe = $ni - $investment + $netBorrow
        $bookEquity = $previous.Equity + $ni - $fcfe
        $capital = $nwc + $newFixed
        $assets = $reserve + $inv + $restricted + $opWorking + $newFixed
        $claims = $wh + $parent + $bookEquity
        if ([Math]::Abs([decimal]($assets - $claims)) -gt .00000001d) { throw "$Id period $period does not balance." }
        $factor /= (1d+$Rate)
        $pv = $fcfe*$factor
        $present += $pv
        $entry = [pscustomobject]@{
            Id=$Id; Period=$period; Year=$valuationDate.Year+$period; Units=$flow.Units; Sides=$flow.Sides
            Price=$flow.Home*1000000d/(Get-Max 1d $flow.Units); Home=$flow.Home; Agency=$flow.Agency
            Title=$flow.Title; Mortgage=$flow.Mortgage; Revenue=$flow.Revenue; Buy=$flow.Buy
            Rehab=$flow.Rehab; Marks=$flow.Marks; Sell=$flow.Sell; Hold=$flow.Hold; Variable=$flow.Variable
            FeeCost=$flow.FeeCost; FixedCost=$flow.Fixed; Sbc=$flow.Sbc; MarketSbc=$flow.MarketSbc
            GaapEbit=$gaapEbit; WhInterest=$whInterest; EBIT=$ebit; Margin=$ebit/$flow.Revenue; ParentInterest=$parentInterest
            RefiFee=$refiFees; Pretax=$pretax; Tax=$taxPaid; FedUsed=$fedUsed; CreditUsed=$creditUsed; NI=$ni
            Da=$flow.Da; Capex=$flow.Capex; Other=$flow.Other; WCChange=$wcChange; Invest=$investment
            NetBorrow=$netBorrow; FCFE=$fcfe; PV=$pv; Discount=$factor; Inv=$inv; Restricted=$restricted
            Reserve=$reserve; OtherWorking=$opWorking; Fixed=$newFixed; Wh=$wh; Parent=$parent
            Equity=$bookEquity; Nwc=$nwc; Capital=$capital; Assets=$assets; Claims=$claims
        }
        $rows += $entry
        $previous = $entry
    }
    $g = $Inputs.Growth
    $newCapitalReturn = $Rate
    $end = $rows[-1]
    $terminalEbit = $end.EBIT*(1d+$g)
    $terminalParentInterest = $end.Parent * $Inputs.RefiRate
    $terminalTax = ($tax.Fed+$tax.State)*(Get-Max 0d ($terminalEbit-$terminalParentInterest))
    $nopat = $terminalEbit*(1d-$tax.Fed-$tax.State)
    $terminalNI = $terminalEbit-$terminalParentInterest-$terminalTax
    $terminalInvestment = $g/$newCapitalReturn*$nopat
    $terminalL = $start.DebtShare
    if ($NoNew) { $terminalL = 0d }
    $terminalBorrow = $terminalL*$terminalInvestment
    $terminalOwner = $terminalNI-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalOwner/($Rate-$g)
    $terminalPv = $terminalValue*$factor
    $raw = $start.Excess+$present+$terminalPv
    $equity = Get-Max 0d $raw
    return [pscustomobject]@{
        Id=$Id; Name=$profile.Name; Weight=$profile.Weight; Raw=$raw; Equity=$equity; PerShare=$equity/$shares
        Open=$start; Rows=$rows; ExplicitPV=$present; TerminalPV=$terminalPv
        TerminalValue=$terminalValue; TerminalRevenue=$end.Revenue*(1d+$g); TerminalEbit=$terminalEbit
        TerminalTax=$terminalTax; TerminalNI=$terminalNI; TerminalInvest=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; Nopat=$nopat
        R=$newCapitalReturn; Reinvestment=$g/$newCapitalReturn; FedNolRemaining=$fedNol; StateNolRemaining=$stateNol
        ForgoneCreditFederal=$fedCredit; ForgoneCreditState=$stateCredit
    }
}

function Get-Portfolio([hashtable]$Inputs,[decimal]$Rate,[bool]$NoNew = $false,[bool]$Freeze = $false) {
    $results = @()
    $total = 0d
    $probability = 0d
    foreach ($id in @('A','B','C','D','E')) {
        $result = Get-Case $id $Inputs $Rate $NoNew $Freeze
        $results += $result
        $total += $result.PerShare*$result.Weight
        $probability += $result.Weight
    }
    if ($probability -ne 1d) { throw "Probabilities sum to $probability." }
    return [pscustomobject]@{ Cases=$results; Weighted=$total }
}

function Format-ScheduleLine([object[]]$Items) {
    $formatted = @($Items | ForEach-Object {
        if ($_ -is [string]) { $_ } else { '{0:0.#;-0.#;0}' -f [decimal]$_ }
    })
    return '| ' + ($formatted -join ' | ') + ' |'
}

$selected = Get-Assumptions $Assumption $Value
$base = Get-Portfolio $selected $baseRate
"Rates: Treasury $treasury; ERP $erp; r $baseRate; g $($selected.Growth)."
'Known PV check passed. USD millions and million shares except where noted.'
$base.Cases[0].Open.GetEnumerator() | Sort-Object Name | ForEach-Object { 'Opening {0}: {1:N6}' -f $_.Key,$_.Value }
'ID | Weight | Explicit PV | Terminal PV | Excess | Unfloored equity | Equity | Per share | P5 revenue | P10 revenue | P10 margin'
foreach ($c in $base.Cases) {
    if ($c.Id -eq 'E') {
        'E | {0:N2} | n/a | n/a | n/a | {1:N3} | {2:N3} | {3:N4} | n/a | n/a | n/a' -f $c.Weight,$c.Raw,$c.Equity,$c.PerShare
        'E collateral recovery {0:N3}; pre-floor VIE net {1:N3}; parent assets {2:N3}; parent claims {3:N3}' -f $c.VIEGross,$c.VIEResidual,$c.RecoveryAssets,$c.RecoveryClaims
        continue
    }
    '{0} | {1:N2} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N4} | {8:N1} | {9:N1} | {10:P2}' -f $c.Id,$c.Weight,$c.ExplicitPV,$c.TerminalPV,$c.Open.Excess,$c.Raw,$c.Equity,$c.PerShare,$c.Rows[4].Revenue,$c.Rows[-1].Revenue,$c.Rows[-1].Margin
}
'Weighted value: {0:N6}' -f $base.Weighted
if ($Mode -eq 'Schedules') {
    $capital24 = $history.FY24Equity+$history.FY24ParentDebt-($history.FY24Cash-$selected.Reserve)-$history.FY24Investments
    $capital25 = $history.FY25Equity+$history.FY25ParentDebt-($history.FY25Cash-$selected.Reserve)-$history.FY25Investments
    'Historical FY25 proxy after property finance: {0:P3} on mean capital {1:N1} (FY24 {2:N1}, FY25 {3:N1})' -f (($history.FY25Ebit-$history.FY25WarehouseExpense)/(($capital24+$capital25)/2d)),(($capital24+$capital25)/2d),$capital24,$capital25
    foreach ($case in $base.Cases) {
        if ($case.Id -eq 'E') { continue }
        ''
        '### {0} - {1}' -f $case.Id,$case.Name
        ''
        '| P | Houses | Fee sides | Home / Agency / Title / Mortgage | Revenue | Home cost | Sell / Hold / Variable | Fee cost | Fixed / SBC / D&A | EBIT before property interest | Property / Parent incl. fees | Tax | Net income |'
        '|---:|---:|---:|---|---:|---:|---|---:|---|---:|---|---:|---:|'
        foreach ($line in $case.Rows) {
            $serviceMix = '{0:0.#} / {1:0.#} / {2:0.#} / {3:0.#}' -f $line.Home,$line.Agency,$line.Title,$line.Mortgage
            $directCosts = '{0:0.#} / {1:0.#} / {2:0.#}' -f $line.Sell,$line.Hold,$line.Variable
            $otherCosts = '{0:0.#} / {1:0.#} / {2:0.#}' -f $line.FixedCost,$line.Sbc,$line.Da
            $financing = '{0:0.#} / {1:0.#}' -f $line.WhInterest,($line.ParentInterest+$line.RefiFee)
            Format-ScheduleLine @($line.Period,[decimal]::Round($line.Units,0),[decimal]::Round($line.Sides,0),$serviceMix,$line.Revenue,($line.Buy+$line.Rehab+$line.Marks),$directCosts,$line.FeeCost,$otherCosts,$line.GaapEbit,$financing,$line.Tax,$line.NI)
        }
        ''
        '| P | EBIT margin after property finance | D&A | Capex | Change in operating WC | Other reinvestment | Net parent borrowing | Owner CF | PV |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($line in $case.Rows) {
            Format-ScheduleLine @($line.Period,('{0:P2}' -f $line.Margin),$line.Da,$line.Capex,$line.WCChange,$line.Other,$line.NetBorrow,$line.FCFE,$line.PV)
        }
        ''
        '| P | Inventory | Restricted / operating cash | Other operating WC net | Fixed operating assets net | Net assets before property debt | Property debt | Parent debt | Equity |'
        '|---:|---:|---|---:|---:|---:|---:|---:|---:|'
        foreach ($line in $case.Rows) {
            $cashMix = '{0:0.#} / {1:0.#}' -f $line.Restricted,$line.Reserve
            Format-ScheduleLine @($line.Period,$line.Inv,$cashMix,$line.OtherWorking,$line.Fixed,$line.Assets,$line.Wh,$line.Parent,$line.Equity)
        }
        $last = $case.Rows[-1]
        'P5/P10 variance vs research {0:P2}/{1:P2}; P10 growth {2:P2}; P10 parent interest {3:N2}' -f ($case.Rows[4].Revenue/$roughSize[$case.Id][0]-1d),($last.Revenue/$roughSize[$case.Id][1]-1d),($last.Revenue/$case.Rows[8].Revenue-1d),$last.ParentInterest
        'P11 revenue {0:N2}; EBIT {1:N2}; NOPAT {2:N2}; NI {3:N2}; reinvestment {4:N2}; new borrowing {5:N2}; owner CF {6:N2}; terminal value {7:N2}; remaining Fed NOL {8:N2}' -f $case.TerminalRevenue,$case.TerminalEbit,$case.Nopat,$case.TerminalNI,$case.TerminalInvest,$case.TerminalBorrow,$case.TerminalOwner,$case.TerminalValue,$case.FedNolRemaining
    }
}
if ($Mode -in @('All','Forecast')) {
    foreach ($c in $base.Cases) {
        if ($c.Id -eq 'E') { continue }
        foreach ($row in $c.Rows) { $row | ConvertTo-Json -Compress }
        '{0} terminal: revenue {1:N3}, EBIT {2:N3}, NOPAT {3:N3}, NI {4:N3}, investment {5:N3}, new borrowing {6:N3}, FCFE {7:N3}, TV {8:N3}, federal NOL remaining {9:N3}' -f $c.Id,$c.TerminalRevenue,$c.TerminalEbit,$c.Nopat,$c.TerminalNI,$c.TerminalInvest,$c.TerminalBorrow,$c.TerminalOwner,$c.TerminalValue,$c.FedNolRemaining
    }
}
if ($Mode -eq 'All') {
    $down = Get-Portfolio $selected ($baseRate-.01d)
    $up = Get-Portfolio $selected ($baseRate+.01d)
    $noDebt = Get-Portfolio $selected $baseRate $true
    $hold = Get-Portfolio $selected $baseRate $false $true
    'ID | r minus 100bp | r plus 100bp | no incremental financing debt | P6 ratios'
    for ($i=0;$i -lt $base.Cases.Count;$i++) {
        '{0} | {1:N4} | {2:N4} | {3:N4} | {4:N4}' -f $base.Cases[$i].Id,$down.Cases[$i].PerShare,$up.Cases[$i].PerShare,$noDebt.Cases[$i].PerShare,$hold.Cases[$i].PerShare
    }
    'Weighted | {0:N4} | {1:N4} | {2:N4} | {3:N4}' -f $down.Weighted,$up.Weighted,$noDebt.Weighted,$hold.Weighted
}
if ($Mode -in @('All','Screen')) {
    $screen = @()
    foreach ($key in $inputs.Keys) {
        $low = $selected.Clone()
        $low[$key] = $inputs[$key].Lo
        $lower = Get-Portfolio $low $baseRate
        $high = $selected.Clone()
        $high[$key] = $inputs[$key].Hi
        $higher = Get-Portfolio $high $baseRate
        $screen += [pscustomobject]@{ Assumption=$key; Low=$low[$key]; High=$high[$key]; ValueLow=$lower.Weighted; ValueHigh=$higher.Weighted; Span=[Math]::Abs([decimal]($higher.Weighted-$lower.Weighted)) }
    }
    'Key assumption ranking by weighted per-share endpoint span:'
    $screen | Sort-Object Span -Descending | ForEach-Object {
        '{0} | {1} | {2} | {3:N5} | {4:N5} | {5:N5}' -f $_.Assumption,$_.Low,$_.High,$_.ValueLow,$_.ValueHigh,$_.Span
    }
}
