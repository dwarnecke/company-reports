param(
    [switch]$Export,
    [switch]$Rank,
    [switch]$Initial,
    [string]$Assumption,
    [decimal]$Value
)
$ErrorActionPreference = 'Stop'

# Rates and opening balances. Money is USD millions, volumes are million metric tonnes.
$rates = @{ Treasury = [decimal]0.0484; ERP = [decimal]0.0462 }
$shares = [decimal]193.902983
$startingSales = [decimal]93468
$opening = @{
    Assets = 49656; Debt = 16746; TiedInventoryDebt = 252; Common = 16296; Minority = 1584
    DividendsPayable = 277; DividendsPaidBeforeDate = [decimal]138.34
    Cash = 524; Receivables = 4137; Inventory = 16624; OtherCurrentAssets = 7171
    TradePayables = 5576; OtherCurrentLiabilities = 5311
    Productive = 12220; OtherOperatingAssets = 8227
    NonCurrentOperatingLiabilities = 3397; CurrentOperatingLease = 480
    DisposalAssets = 753; DisposalLiabilities = 266; ExcessSecurities = 28
}
$opening.OtherOperatingAssets = 1616 + 3366 + 1340 + 825 + 1080 - $opening.ExcessSecurities
$quarter = @{
    Days = 92; Remaining = 16; CalendarDays = 365
    WcRelease = 1350; ReportedTaxBasisDebt = [decimal]16000; Capex = 520; DA = 233; Other = 16
    InterestRate = [decimal]0.05; CashTax = [decimal]0.2425; TaxRelief = 9; MinorityIncome = 27
    AffiliateIncome = 11; Wages = 23; Corporate = 155
    Volume = [decimal[]](11.85,6.40,1.05,0.80,3.80,1.30,0.34,0.27,0.70,24.20,1.00)
    Multipliers = [decimal[]](1.01,1.02,1.00,1.02)
    Crush = [decimal[]](91,141); Mineral = [decimal[]](363,23)
}
$forecast = @{
    # Tonnes ordered as soy crush, soy merchant, incremental refining, purchased oils and other;
    # soft crush, soft merchant, refining, purchased oils and other; tropical; grain merchant, milling.
    BaseVolumes = [decimal[]](47,25,4.40,3.25,14.60,4.70,1.35,1.10,2.62,96,3.80)
    # Meal, oil, raw seed resale, refinery uplift, purchased oils and related products.
    Soy = [decimal[]](385,1450,520,160,910)
    Soft = [decimal[]](330,1550,680,175,825)
    Tropical = [decimal]1950; Grain = [decimal]267; Mill = [decimal]525; Fee = [decimal]3
    Yields = [decimal[]](0.79,0.185,0.55,0.40)
    # US$/t merchant basis before segment logistics, incremental refining, purchased product contribution.
    OtherSoy = [decimal[]](26,84,62)
    OtherSoft = [decimal[]](28,72,66)
    # Fixed industrial, non-SBC SG&A, internal freight and variable processing rates, and D&A weights.
    Fixed = [decimal[]](1045,525,335,640)
    Sga = [decimal[]](525,218,205,465)
    Freight = [decimal[]](380,200,42,325)
    Variable = [decimal[]](11,16,45,1.8)
    DaWeights = [decimal[]](0.385,0.170,0.140,0.255)
    MillSpread = [decimal]83; FeeMargin = [decimal]0.58; CropWcOtherSales = [decimal]0.006
    OperatingCashAndFinanceBuffers = [decimal]890
    Inflation = [decimal]0.023; SBC = [decimal]92
    CyclePrice = [decimal[]](1,0.88,0.762,0.945,1,1,1,1,1,1)
    CycleUnits = [decimal[]](1,0.995,0.97,0.985,1,1,1,1,1,1)
    CycleSpread = [decimal[]](1,0.70,0.66,0.88,1,1,1,1,1,1)
    CycleCarry = [decimal[]](1,1.07,1.13,1.06,1,1,1,1,1,1)
    RetainedSynergyWeights = [decimal[]](0.48,0.17,0.10,0.20)
    SynergyRamp = [decimal[]](0.25,0.58,0.82,1,1,1,1,1,1,1)
    TaxRelief = [decimal[]](36,36,30,22,12,0,0,0,0,0)
    SaleRealizations = [decimal[]](365,215)
    ExitTaxCreditsSales = [decimal[]](0,0,0,0,0,0,140,140,140,140)
    ExitCleanEnergyGrant = [decimal]14
}
$cases = [ordered]@{
    A = @{
        Probability = [decimal]0.55; Name = 'Integrated Network'; Research = 108000,128000; MarketTonnes = 695
        Soy = [decimal[]](47,48,49.1,50,50.8,51.8,52.7,53.5,54.4,55.2)
        Soft = [decimal[]](14.6,14.8,14.4,14.9,15.3,15.6,15.9,16.1,16.3,16.5)
        OtherGrowth = [decimal[]](0.020,0.028,0.016); PriceGrowth = [decimal]0.017
        SoySpread = [decimal[]](84,82,80,82,84,86,85,84,83,82)
        SoftSpread = [decimal[]](129,131,127,132,134,135,133,131,128,126)
        TropSpread = [decimal[]](375,383,378,393,395,399,398,395,394,393)
        GrainSpread = [decimal[]](18,18,19,19,19,20,19.5,19.5,19.5,19.5)
        GrowthCapex = [decimal[]](660,530,400,390,430,450,475,490,500,520)
        Other = [decimal]60; NetSynergyFactor = [decimal]1; CreditExtra = [decimal]0
    }
    B = @{
        Probability = [decimal]0.15; Name = 'Competitive Bypass'; Research = 96000,104000; MarketTonnes = 695
        Soy = [decimal[]](46.8,46.7,46.0,46.4,47.4,47.8,48,48.3,48.6,48.8)
        Soft = [decimal[]](14.5,14,13.1,12.95,12.75,12.80,12.90,13.0,13.1,13.2)
        OtherGrowth = [decimal[]](0.002,0.012,0.001); PriceGrowth = [decimal]0.011
        SoySpread = [decimal[]](83,79,77,77,76,77,77,77,77,77)
        SoftSpread = [decimal[]](128,119,111,106,105,105,106,108,109,109)
        TropSpread = [decimal[]](373,380,378,386,388,389,389,389,389,388)
        GrainSpread = [decimal[]](18,17.5,16.8,17,17,17.5,18,18,18,18)
        GrowthCapex = [decimal[]](635,425,260,205,225,230,240,250,260,280)
        Other = [decimal]66; NetSynergyFactor = [decimal]0.55; CreditExtra = [decimal]0.004
    }
    C = @{
        Probability = [decimal]0.15; Name = 'Fuel Contracting'; Research = 116000,146000; MarketTonnes = 725
        Soy = [decimal[]](47.4,49,50,51.6,52.8,54.5,56,57.7,58.9,59.8)
        Soft = [decimal[]](14.6,15.2,15.1,15.7,16.3,17.6,18.5,19.1,19.6,20)
        OtherGrowth = [decimal[]](0.032,0.039,0.024); PriceGrowth = [decimal]0.020
        SoySpread = [decimal[]](85,86,88,91,95,98,97,95,94,92)
        SoftSpread = [decimal[]](131,138,141,149,154,154,152,150,147,145)
        TropSpread = [decimal[]](380,388,392,401,403,407,405,402,400,400)
        GrainSpread = [decimal[]](18,18,19,19,20,20,20,20,20,20)
        GrowthCapex = [decimal[]](760,775,780,850,865,810,770,750,750,780)
        Other = [decimal]100; NetSynergyFactor = [decimal]1.15; CreditExtra = [decimal]0.001
    }
    D = @{
        Probability = [decimal]0.10; Name = 'Feedstock Substitution'; Research = 100000,114000; MarketTonnes = 665
        Soy = [decimal[]](47,47.5,47.3,48,48.5,48.9,49.3,49.6,49.9,50.1)
        Soft = [decimal[]](14.6,14.4,13.95,14.2,14.5,14.65,14.8,14.95,15.1,15.3)
        OtherGrowth = [decimal[]](0.012,0.019,0.009); PriceGrowth = [decimal]0.014
        SoySpread = [decimal[]](83,77,75,76,77,78,79,79,79,79)
        SoftSpread = [decimal[]](127,123,117,115,116,118,119,120,120,120)
        TropSpread = [decimal[]](366,373,372,378,383,386,389,390,390,390)
        GrainSpread = [decimal[]](18,18,18,18,18,19,19,19,19,19)
        GrowthCapex = [decimal[]](630,465,345,305,305,325,350,370,385,405)
        Other = [decimal]75; NetSynergyFactor = [decimal]0.85; CreditExtra = [decimal]0.002
    }
    E = @{ Probability = [decimal]0.05; Name = 'Funding Failure'; Resolution = 4 }
}
# Value sensitivities use evidence-based endpoint scenarios. The final column updates only tested inputs.
$assumptions = [ordered]@{
    CrushUnit = @{ Start=[decimal]0; Low=[decimal](-13); High=[decimal]10; Final=[decimal](-4) }
    GrainUnit = @{ Start=[decimal]0; Low=[decimal](-4); High=[decimal]3; Final=[decimal](-1) }
    Sustaining = @{ Start=[decimal]0.060; Low=[decimal]0.047; High=[decimal]0.072; Final=[decimal]0.060 }
    BorrowRate = @{ Start=[decimal]0.049; Low=[decimal]0.043; High=[decimal]0.059; Final=[decimal]0.049 }
    TerminalGrowth = @{ Start=[decimal]0.028; Low=[decimal]0.018; High=[decimal]0.036; Final=[decimal]0.028 }
    Synergy = @{ Start=[decimal]165; Low=[decimal]40; High=[decimal]250; Final=[decimal]165 }
    StockRatio = @{ Start=[decimal]0.157; Low=[decimal]0.139; High=[decimal]0.177; Final=[decimal]0.157 }
    TaxRate = @{ Start=[decimal]0.245; Low=[decimal]0.22; High=[decimal]0.28; Final=[decimal]0.245 }
    TropicalUnit = @{ Start=[decimal]0; Low=[decimal](-45); High=[decimal]55; Final=[decimal](-12) }
    CropVolumes = @{ Start=[decimal]1; Low=[decimal]0.92; High=[decimal]1.07; Final=[decimal]0.98 }
    CycleDepth = @{ Start=[decimal]0.762; Low=[decimal]0.71; High=[decimal]0.88; Final=[decimal]0.762 }
    Disposal = @{ Start=[decimal]580; Low=[decimal]380; High=[decimal]622; Final=[decimal]580 }
    Minority = @{ Start=[decimal]86; Low=[decimal]64; High=[decimal]125; Final=[decimal]86 }
    OtherCapital = @{ Start=[decimal]1; Low=[decimal]0.40; High=[decimal]1.55; Final=[decimal]1 }
    DepRate = @{ Start=[decimal]0.078; Low=[decimal]0.071; High=[decimal]0.085; Final=[decimal]0.078 }
    FuelContract = @{ Start=[decimal]1; Low=[decimal]0.70; High=[decimal]1.28; Final=[decimal]0.93 }
    WcRelease = @{ Start=[decimal]1350; Low=[decimal]370; High=[decimal]2400; Final=[decimal]1350 }
    Recovery = @{ Start=[decimal]0.66; Low=[decimal]0.48; High=[decimal]0.83; Final=[decimal]0.66 }
}

function Get-Factor([decimal]$Multiplier, [int]$Power) {
    [decimal]$factor = 1
    for ($step = 0; $step -lt $Power; $step++) { $factor *= $Multiplier }
    return $factor
}

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    [decimal]$low = 0
    [decimal]$high = 2
    $growthFactor = $End/$Start
    for ($step = 0; $step -lt 44; $step++) {
        $mid = ($low+$high)/2
        if ((Get-Factor $mid $Years) -lt $growthFactor) { $low = $mid }
        else { $high = $mid }
    }
    return ($low+$high)/2-1
}
if ((Get-Factor 1.1 2) -ne [decimal]1.21 -or [decimal]::Round(([decimal]121/(Get-Factor 1.1 2)), 8) -ne 100) {
    throw 'Discount check failed.'
}

function Get-SegmentFigures($vol, $prices, $spreads, [decimal]$inflation, [decimal]$da, [decimal]$sbc, [decimal]$synergy, [decimal]$time) {
    [decimal[]]$revenue = @(0,0,0,0)
    [decimal[]]$raw = @(0,0,0,0)
    [decimal[]]$fixed = @(0,0,0,0)
    [decimal[]]$conversion = @(0,0,0,0)
    [decimal[]]$freight = @(0,0,0,0)
    [decimal[]]$sga = @(0,0,0,0)
    $soyOutput = ($forecast.Yields[0]*$forecast.Soy[0]+$forecast.Yields[1]*$forecast.Soy[1])*$prices[0]
    $softOutput = ($forecast.Yields[2]*$forecast.Soft[0]+$forecast.Yields[3]*$forecast.Soft[1])*$prices[1]
    $revenue[0] = $vol[0]*$soyOutput + ($vol[1]*$forecast.Soy[2]+$vol[2]*$forecast.Soy[3]+$vol[3]*$forecast.Soy[4])*$prices[0]
    $revenue[1] = $vol[4]*$softOutput + ($vol[5]*$forecast.Soft[2]+$vol[6]*$forecast.Soft[3]+$vol[7]*$forecast.Soft[4])*$prices[1]
    $revenue[2] = $vol[8]*$forecast.Tropical*$prices[2]
    $revenue[3] = ($vol[9]*$forecast.Grain+$vol[10]*$forecast.Mill)*$prices[3]+$vol[9]*$forecast.Fee*$inflation
    $raw[0] = $revenue[0] - $vol[0]*$spreads[0] - ($vol[1]*$forecast.OtherSoy[0]+$vol[2]*$forecast.OtherSoy[1]+$vol[3]*$forecast.OtherSoy[2])*$inflation
    $raw[1] = $revenue[1] - $vol[4]*$spreads[1] - ($vol[5]*$forecast.OtherSoft[0]+$vol[6]*$forecast.OtherSoft[1]+$vol[7]*$forecast.OtherSoft[2])*$inflation
    $raw[2] = $revenue[2] - $vol[8]*$spreads[2]
    $raw[3] = $revenue[3] - $vol[9]*$spreads[3] - ($vol[10]*$forecast.MillSpread+$vol[9]*$forecast.Fee*$forecast.FeeMargin)*$inflation
    [decimal[]]$activity = @($vol[0],$vol[4],$vol[8],($vol[9]+$vol[10]))
    [decimal[]]$combined = @(($vol[0]+$vol[1]),($vol[4]+$vol[5]),$vol[8],($vol[9]+$vol[10]))
    [decimal[]]$reference = @(72,19.3,2.62,99.8)
    [decimal]$totalRevenue = 0
    [decimal]$totalRaw = 0
    $rows = for ($i=0; $i -lt 4; $i++) {
        $scale = $combined[$i]/($reference[$i]*$time)
        $fixed[$i] = $forecast.Fixed[$i]*$inflation*$time*([decimal]0.80+[decimal]0.20*$scale) - $synergy*$forecast.RetainedSynergyWeights[$i]*[decimal]0.55
        $sga[$i] = $forecast.Sga[$i]*$inflation*$time*([decimal]0.85+[decimal]0.15*$scale) + $sbc*[decimal]0.12 - $synergy*$forecast.RetainedSynergyWeights[$i]*[decimal]0.45
        $conversion[$i] = $forecast.Variable[$i]*$activity[$i]*$inflation
        $freight[$i] = $forecast.Freight[$i]*$inflation*$time*([decimal]0.20+[decimal]0.80*$scale)
        $partDa = $da*$forecast.DaWeights[$i]
        $totalRevenue += $revenue[$i]
        $totalRaw += $raw[$i]
        [pscustomobject]@{
            Sales=$revenue[$i]; Raw=$raw[$i]; Plant=$fixed[$i]; Variable=$conversion[$i]; Freight=$freight[$i]
            SGA=$sga[$i]; DA=$partDa; Ebit=$revenue[$i]-$raw[$i]-$fixed[$i]-$conversion[$i]-$freight[$i]-$sga[$i]-$partDa
        }
    }
    return @{ Rows=$rows; Sales=$totalRevenue; Raw=$totalRaw }
}

function Get-ReportedOpening($settings) {
    $debt = [decimal]$opening.Debt - $opening.TiedInventoryDebt
    $wc = [decimal]$opening.Cash + $opening.Receivables + $opening.Inventory + $opening.OtherCurrentAssets - $opening.TradePayables - ($opening.OtherCurrentLiabilities-$opening.DividendsPayable) - $opening.TiedInventoryDebt
    $other = [decimal]$opening.OtherOperatingAssets - $opening.NonCurrentOperatingLiabilities - $opening.CurrentOperatingLease
    $common = [decimal]$opening.Common+$opening.DividendsPayable-$opening.ExcessSecurities-($opening.DisposalAssets-$opening.DisposalLiabilities)
    $capital = $wc + $opening.Productive + $other
    if ($capital -ne ($debt+$common+$opening.Minority)) { throw "Opening capital does not balance: $capital" }

    $q = Get-SegmentFigures $quarter.Volume $quarter.Multipliers ($quarter.Crush+$quarter.Mineral) 1 $quarter.DA $quarter.Wages 0 ([decimal]0.25)
    [decimal]$quarterEbit = -$quarter.Corporate-$quarter.DA*[decimal]0.05-$quarter.Wages*[decimal]0.52
    foreach ($segment in $q.Rows) { $quarterEbit += $segment.Ebit }
    $pre = ([decimal]$quarter.Days-$quarter.Remaining)/$quarter.Days
    $quarterInterest = $quarter.ReportedTaxBasisDebt*$quarter.InterestRate/4
    $quarterPretax = $quarterEbit-$quarterInterest
    $quarterTax = [math]::Max([decimal]0,$quarterPretax*$quarter.CashTax-$quarter.TaxRelief)
    $quarterNet = $quarterPretax-$quarterTax+$quarter.AffiliateIncome-$quarter.MinorityIncome
    $wcMove = -$settings.WcRelease*$pre
    $productiveMove = ($quarter.Capex-$quarter.DA)*$pre
    $otherMove = $quarter.Other*$pre
    $commonMove = $quarterNet*$pre-$opening.DividendsPaidBeforeDate
    $debtMove = $productiveMove+$wcMove+$otherMove-$commonMove
    return @{
        ReportedCapital=$capital; ReportedDebt=$debt; ReportedWC=$wc; Leverage=$debt/$capital
        WC=$wc+$wcMove; Productive=$opening.Productive+$productiveMove; Other=$other+$otherMove
        Debt=$debt+$debtMove; Common=$common+$commonMove; Minority=$opening.Minority
        Quarter=$q; QuarterEbit=$quarterEbit; QuarterPretax=$quarterPretax; QuarterTax=$quarterTax; QuarterNet=$quarterNet
    }
}

function Get-Case($id, $settings, [decimal]$r, [bool]$noBorrow=$false, [bool]$freeze=$false) {
    $c = $cases[$id]
    $open = Get-ReportedOpening $settings
    if ($id -eq 'E') {
        # Asset proceeds and admissible claims carried to resolution, before ordinary shareholder floor.
        $assetRecovery = [decimal]950 + $opening.Receivables*[decimal]0.82 + $opening.Inventory*$settings.Recovery +
            ($opening.OtherCurrentAssets-366)*[decimal]0.36 + $opening.Productive*[decimal]0.49 +
            $opening.DisposalAssets*[decimal]0.72 + [decimal]1340*[decimal]0.51 + [decimal]330
        $claims = [decimal]$opening.Debt + $opening.TradePayables + ($opening.OtherCurrentLiabilities-$opening.DividendsPayable) +
            [decimal]1528*[decimal]0.5 + [decimal]1429*[decimal]0.78 + $opening.DisposalLiabilities + [decimal]650
        $unfloored = ($assetRecovery-$claims)/(Get-Factor (1+$r) $c.Resolution)/$shares
        return @{ Id=$id; Value=[math]::Max([decimal]0,$unfloored); RawValue=$unfloored; Recovery=$assetRecovery; Claims=$claims; Open=$open }
    }
    [decimal]$debt = $open.Debt
    [decimal]$common = $open.Common
    [decimal]$wc = $open.WC
    [decimal]$productive = $open.Productive
    [decimal]$otherAssets = $open.Other
    [decimal]$leverage = $open.Leverage
    if ($noBorrow) { $leverage = 0 }
    [decimal]$discount = 1
    [decimal]$pv = 0
    [decimal]$g = $settings.TerminalGrowth
    [decimal]$R = $r
    [decimal]$lastSales = $open.Quarter.Sales*4
    $rows = [Collections.Generic.List[object]]::new()
    $segmentRows = [Collections.Generic.List[object]]::new()
    for ($y=0; $y -lt 10; $y++) {
        $inflation = Get-Factor (1+$forecast.Inflation) $y
        $structuralPrice = Get-Factor (1+$c.PriceGrowth) $y
        $cropRecovery = [decimal]1+($settings.CropVolumes-1)*([decimal]$y/9)
        $fuelAdjustment = [decimal]0
        if ($id -eq 'C') { $fuelAdjustment = ($settings.FuelContract-1)*([decimal]$y/9) }
        $cycPrice = $forecast.CyclePrice[$y]
        if ($y -eq 2) { $cycPrice = $settings.CycleDepth }
        $cycle = $forecast.CycleUnits[$y]
        $vol = [decimal[]]$forecast.BaseVolumes.Clone()
        $soyBase = $c.Soy[$y]+$fuelAdjustment*($c.Soy[$y]-$cases.A.Soy[$y])
        $softBase = $c.Soft[$y]+$fuelAdjustment*($c.Soft[$y]-$cases.A.Soft[$y])
        $vol[0] = $soyBase*$cycle*$cropRecovery
        $vol[4] = $softBase*$cycle*$cropRecovery
        foreach ($i in @(1,2,3)) { $vol[$i] *= $vol[0]/$forecast.BaseVolumes[0] }
        foreach ($i in @(5,6,7)) { $vol[$i] *= $vol[4]/$forecast.BaseVolumes[4] }
        $vol[8] *= (Get-Factor (1+$c.OtherGrowth[1]) $y)*$cycle
        $vol[9] *= (Get-Factor (1+$c.OtherGrowth[0]) $y)*$cycle
        $vol[10] *= (Get-Factor (1+$c.OtherGrowth[2]) $y)*$cycle
        $prices = [decimal[]]@(
            ($structuralPrice*$cycPrice)
            ($structuralPrice*$cycPrice)
            ($structuralPrice*([decimal]0.15+[decimal]0.85*$cycPrice))
            ($structuralPrice*$cycPrice)
        )
        $spreadCycle = $forecast.CycleSpread[$y]
        if ($y -eq 2) { $spreadCycle += ($settings.CycleDepth-[decimal]0.762)*[decimal]0.60 }
        [decimal[]]$spreads = @(
            ($c.SoySpread[$y]+$settings.CrushUnit+$fuelAdjustment*($c.SoySpread[$y]-$cases.A.SoySpread[$y]))*$inflation*$spreadCycle
            ($c.SoftSpread[$y]+$settings.CrushUnit+$fuelAdjustment*($c.SoftSpread[$y]-$cases.A.SoftSpread[$y]))*$inflation*$spreadCycle
            ($c.TropSpread[$y]+$settings.TropicalUnit)*$inflation*([decimal]0.63+[decimal]0.37*$spreadCycle)
            ($c.GrainSpread[$y]+$settings.GrainUnit)*$inflation*([decimal]0.40+[decimal]0.60*$spreadCycle)
        )
        $weight = [decimal]1
        $stub = [decimal]0
        if ($y -eq 0) {
            $weight -= [decimal]$quarter.Remaining/$quarter.CalendarDays
            $stub = [decimal]$quarter.Remaining/$quarter.Days
            for ($i=0; $i -lt $vol.Length; $i++) { $vol[$i] *= $weight }
        }
        $sbc = $forecast.SBC*$inflation*$weight
        $yearDA = $productive*$settings.DepRate*$weight
        $yearCapex = ($productive*$settings.Sustaining+$c.GrowthCapex[$y])*$weight
        $yearOther = $c.Other*$inflation*$settings.OtherCapital*$weight
        $synergy = $settings.Synergy*$c.NetSynergyFactor*$forecast.SynergyRamp[$y]*$weight
        $seg = Get-SegmentFigures $vol $prices $spreads $inflation $yearDA $sbc $synergy $weight
        $corporate = [decimal]520*$inflation*$weight - $synergy*[decimal]0.05 + $sbc*[decimal]0.52 + $yearDA*[decimal]0.05
        if ($id -eq 'B' -and $y -ge 1 -and $y -le 3) { $corporate += [decimal]65*$inflation }
        if ($id -eq 'D' -and $y -ge 2 -and $y -le 4) { $corporate += [decimal]48*$inflation }
        if ($y -eq 0) {
            $yearDA += $quarter.DA*$stub
            $yearCapex += $quarter.Capex*$stub
            $yearOther += $quarter.Other*$stub
            $corporate += ($quarter.Corporate+$quarter.Wages*[decimal]0.52+$quarter.DA*[decimal]0.05)*$stub
            $sbc += $quarter.Wages*$stub
            $seg.Sales += $open.Quarter.Sales*$stub
            $seg.Raw += $open.Quarter.Raw*$stub
            for ($i=0; $i -lt 4; $i++) {
                $row = $seg.Rows[$i]
                $qRow = $open.Quarter.Rows[$i]
                foreach ($property in $row.PSObject.Properties.Name) { $row.$property += $qRow.$property*$stub }
            }
        }
        # Phase out the state incentive. The base basket is calibrated to reported revenue.
        $lostIncentive = $forecast.ExitTaxCreditsSales[$y]*$inflation
        $seg.Sales -= $lostIncentive
        $seg.Rows[0].Sales -= $lostIncentive*[decimal]0.72
        $seg.Rows[0].Ebit -= $lostIncentive*[decimal]0.72
        $seg.Rows[1].Sales -= $lostIncentive*[decimal]0.15
        $seg.Rows[1].Ebit -= $lostIncentive*[decimal]0.15
        $seg.Rows[3].Sales -= $lostIncentive*[decimal]0.13
        $seg.Rows[3].Ebit -= $lostIncentive*[decimal]0.13
        if ($y -ge 6) {
            $lostGrant = $forecast.ExitCleanEnergyGrant*$inflation
            $seg.Rows[0].Variable += $lostGrant*[decimal]0.70
            $seg.Rows[0].Ebit -= $lostGrant*[decimal]0.70
            $seg.Rows[1].Variable += $lostGrant*[decimal]0.30
            $seg.Rows[1].Ebit -= $lostGrant*[decimal]0.30
        }
        [decimal]$ebit = -$corporate
        foreach ($segment in $seg.Rows) { $ebit += $segment.Ebit }
        # For Period 1, remove the prior-year stub from the run rate used to set year-end stock.
        $stockRaw = ($seg.Raw - $open.Quarter.Raw*$stub)/$weight
        $stock = $stockRaw*$settings.StockRatio*$forecast.CycleCarry[$y]
        $yearWC = $stock + $forecast.OperatingCashAndFinanceBuffers + $forecast.CropWcOtherSales*$seg.Sales
        if ($freeze -and $y -ge 6) {
            $base = $rows[5]
            $ebit = $seg.Sales*$base.Ebit/$base.Sales
            $yearDA = $seg.Sales*$base.DA/$base.Sales
            $yearCapex = $seg.Sales*$base.Capex/$base.Sales
            $yearWC = $seg.Sales*$base.EndWC/$base.Sales
        }
        elseif ($y -ge 8) {
            # Fade planned investment to the required steady-state reinvestment intensity.
            $steadyReturn = $rates.Treasury+$rates.ERP
            $steadyCapexRatio = $g/$steadyReturn*($ebit*(1-$settings.TaxRate)/$seg.Sales) +
                ($yearDA-$yearWC*$g/(1+$g)-$yearOther)/$seg.Sales
            $steadyCapex = $steadyCapexRatio*$seg.Sales
            $convergence = [decimal]($y-7)/2
            $yearCapex += ($steadyCapex-$yearCapex)*$convergence
        }
        $wcInvestment = $yearWC-$wc
        $investment = $yearCapex-$yearDA+$wcInvestment+$yearOther
        $borrow = $investment*$leverage
        $interest = $debt*($settings.BorrowRate+$c.CreditExtra)
        $affiliate = [decimal]45*$inflation*$weight+$quarter.AffiliateIncome*$stub
        $minority = $settings.Minority*$inflation*$weight*([decimal]0.72+[decimal]0.28*$spreadCycle)*(1+$fuelAdjustment*[decimal]0.20)+$quarter.MinorityIncome*$stub
        $pretax = $ebit-$interest
        $tax = [math]::Max([decimal]0,$pretax*$settings.TaxRate-$forecast.TaxRelief[$y]*$weight-$quarter.TaxRelief*$stub)
        $ni = $pretax-$tax+$affiliate-$minority
        $owner = $ni-$investment+$borrow
        $debt += $borrow
        $common += $ni-$owner
        $productive += $yearCapex-$yearDA
        $otherAssets += $yearOther
        $wc = $yearWC
        $capital = $productive+$otherAssets+$wc
        $capitalResidual = $capital-$debt-$common-$open.Minority
        if ([math]::Abs($capitalResidual) -gt [decimal]0.000000001) { throw "Operating balance sheet failed for $id in $y." }
        $discount *= 1+$r
        $pv += $owner/$discount
        [void]$rows.Add([pscustomobject]@{
            ID=$id; Year=$y+1; Sales=$seg.Sales; Growth=$seg.Sales/$lastSales-1; Ebit=$ebit; Margin=$ebit/$seg.Sales
            Interest=$interest; Tax=$tax; Affiliate=$affiliate; Minority=$minority; NetIncome=$ni; SBC=$sbc
            DA=$yearDA; Capex=$yearCapex; WCInvestment=$wcInvestment; Other=$yearOther; Borrow=$borrow; FCFE=$owner
            EndWC=$wc; Stock=$stock; EndPPE=$productive; OtherAssets=$otherAssets; Capital=$capital
            EndDebt=$debt; Common=$common; MinorityBook=$open.Minority; BalanceCheck=$capitalResidual; PVCF=$owner/$discount
            SoyCrush=$vol[0]+$quarter.Volume[0]*$stub; SoftCrush=$vol[4]+$quarter.Volume[4]*$stub
            SoyMerchant=$vol[1]+$quarter.Volume[1]*$stub; SoftMerchant=$vol[5]+$quarter.Volume[5]*$stub
            TropicalTonnes=$vol[8]+$quarter.Volume[8]*$stub; GrainMerchant=$vol[9]+$quarter.Volume[9]*$stub
        })
        foreach ($i in 0..3) {
            $segment = $seg.Rows[$i]
            [void]$segmentRows.Add([pscustomobject]@{
                ID=$id; Year=$y+1; Segment=@('Soy','Soft','Tropical','Grain')[$i]
            Sales=$segment.Sales; Raw=$segment.Raw; Plant=$segment.Plant; Variable=$segment.Variable
                Freight=$segment.Freight; SGA=$segment.SGA; DA=$segment.DA; EBIT=$segment.Ebit
            })
        }
        $corporateDA = $yearDA*[decimal]0.05
        [void]$segmentRows.Add([pscustomobject]@{ID=$id; Year=$y+1; Segment='Corporate'; Sales=0; Raw=0; Plant=0; Variable=0; Freight=0; SGA=$corporate-$corporateDA; DA=$corporateDA; EBIT=-$corporate})
        $lastSales = $seg.Sales
    }
    $last = $rows[9]
    $terminalEbit = $last.Ebit*(1+$g)
    $terminalInterest = $debt*($settings.BorrowRate+$c.CreditExtra)
    $terminalTax = [math]::Max([decimal]0,($terminalEbit-$terminalInterest)*$settings.TaxRate)
    $terminalNI = $terminalEbit-$terminalInterest-$terminalTax+($last.Affiliate-$last.Minority)*(1+$g)
    $terminalNOPAT = $terminalEbit*(1-$settings.TaxRate)
    $terminalInvestment = $g/$R*$terminalNOPAT
    $terminalOwner = $terminalNI-$terminalInvestment+$terminalInvestment*$leverage
    $terminal = $terminalOwner/($r-$g)
    $excess = $opening.ExcessSecurities+$settings.Disposal/(1+$r)
    $unfloored = ($pv+$terminal/$discount+$excess)/$shares
    $retainedCapitalRatio = $last.EndWC/$last.Sales
    $terminalOperatingAssets = $last.Capital+$terminalInvestment
    $terminalDebt = $debt+$leverage*$terminalInvestment
    $terminalCommon = $common+($terminalNI-$terminalOwner)
    if ([math]::Abs($terminalOperatingAssets-$terminalDebt-$terminalCommon-$open.Minority) -gt [decimal]0.000000001) { throw 'Terminal balance failed.' }
    return @{
        Id=$id; Value=[math]::Max([decimal]0,$unfloored); RawValue=$unfloored; PVPeriod=$pv; PVTerminal=$terminal/$discount
        Excess=$excess; Rows=$rows; Segments=$segmentRows; TerminalOwner=$terminalOwner; TerminalValue=$terminal
        TerminalNOPAT=$terminalNOPAT; TerminalInvestment=$terminalInvestment; TerminalNI=$terminalNI; TerminalTax=$terminalTax
        TerminalInterest=$terminalInterest; TerminalMargin=$last.Margin; TerminalR=$R; TerminalG=$g
        TerminalBorrow=$leverage*$terminalInvestment; TerminalEbit=$terminalEbit; TerminalCapital=$terminalOperatingAssets
        TerminalImpliedCapex=$terminalInvestment+$last.DA*(1+$g)-$last.EndWC*$g-$last.Other*(1+$g)
        TerminalSales=$last.Sales*(1+$g); TerminalWCRatio=$retainedCapitalRatio; Open=$open
    }
}

function Get-Portfolio($settings, [decimal]$r, [bool]$noBorrow=$false, [bool]$freeze=$false) {
    [decimal]$weighted = 0
    $results = [ordered]@{}
    foreach ($id in $cases.Keys) {
        $result = Get-Case $id $settings $r $noBorrow $freeze
        $results[$id] = $result
        $weighted += $result.Value*$cases[$id].Probability
    }
    return @{ Cases=$results; Weighted=$weighted }
}

$r = $rates.Treasury+$rates.ERP
$settings = @{}
[decimal]$totalProbability = 0
foreach ($id in $cases.Keys) { $totalProbability += $cases[$id].Probability }
if ($totalProbability -ne 1) { throw 'Probabilities do not total 1.' }
foreach ($key in $assumptions.Keys) {
    $field = 'Final'
    if ($Initial -or $Rank) { $field = 'Start' }
    $settings[$key] = $assumptions[$key][$field]
}
if ($Assumption) {
    if (-not $settings.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption." }
    $settings[$Assumption] = $Value
}
$portfolio = Get-Portfolio $settings $r
if ($Rank) {
    $ranked = foreach ($name in $assumptions.Keys) {
        $saved = $settings[$name]
        $pair = $assumptions[$name]
        $settings[$name] = $pair.Low
        $low = (Get-Portfolio $settings $r).Weighted
        $settings[$name] = $pair.High
        $high = (Get-Portfolio $settings $r).Weighted
        $settings[$name] = $saved
        [pscustomobject]@{ Name=$name; Low=$pair.Low; Base=$saved; High=$pair.High; ValueLow=$low; ValueHigh=$high; Swing=[math]::Abs($high-$low) }
    }
    if ($Export) { $ranked | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-ranked-assumptions.csv') }
    'Initial weighted = {0:N4}' -f $portfolio.Weighted
    $ranked | Sort-Object Swing -Descending | Format-Table -AutoSize
    return
}
"Rate = $r; open capital = $($portfolio.Cases.A.Open.ReportedCapital); debt share L = $($portfolio.Cases.A.Open.Leverage)"
$open = $portfolio.Cases.A.Open
'At cutoff WC {0:N1}; debt {1:N1}; productive assets {2:N1}; other assets {3:N1}; common equity {4:N1}; Q4 sales {5:N1}; EBIT {6:N1}; NI {7:N1}' -f $open.WC,$open.Debt,$open.Productive,$open.Other,$open.Common,$open.Quarter.Sales,$open.QuarterEbit,$open.QuarterNet
'Weighted = {0:N4}' -f $portfolio.Weighted
if ($Assumption) { return }
$minus = Get-Portfolio $settings ($r-[decimal]0.01)
$plus = Get-Portfolio $settings ($r+[decimal]0.01)
$noBorrow = Get-Portfolio $settings $r $true
$freeze = Get-Portfolio $settings $r $false $true
$summaries = foreach ($id in $cases.Keys) {
    $item = $portfolio.Cases[$id]
    $rows = $item.Rows
    if ($id -ne 'E') {
        foreach ($endpoint in 5,10) {
            $projected = ($rows | Where-Object Year -eq $endpoint).Sales
            $reference = $cases[$id].Research[[int]($endpoint / 5) - 1]
            if ([math]::Abs($projected/$reference-1) -gt [decimal]0.25) {
                throw "Period $endpoint revenue is outside the research range for $id."
            }
        }
        $p5Sales = $rows[4].Sales
        $p10Sales = $rows[9].Sales
        $crushedTonnes = $rows[9].SoyCrush+$rows[9].SoftCrush
        '{0} research check | P5 gap {1:P2} and CAGR {2:P2} | P10 gap {3:P2} and CAGR {4:P2} | P10 crush {5:N2} Mt and share {6:P2}' -f $id,($p5Sales/$cases[$id].Research[0]-1),(Get-AnnualGrowth $startingSales $p5Sales 5),($p10Sales/$cases[$id].Research[1]-1),(Get-AnnualGrowth $startingSales $p10Sales 10),$crushedTonnes,($crushedTonnes/$cases[$id].MarketTonnes) | Write-Host
    }
    if ($id -eq 'E') {
        'E recovery proceeds {0:N1}; claims {1:N1}' -f $item.Recovery,$item.Claims | Write-Host
    }
    [pscustomobject]@{
        ID=$id; Probability=$cases[$id].Probability; Value=$item.Value; RawValue=$item.RawValue; PVPeriod=$item.PVPeriod
        PVTerminal=$item.PVTerminal; Excess=$item.Excess; P1Sales=$rows | Select-Object -First 1 -ExpandProperty Sales
        P5Sales=$rows | Where-Object Year -eq 5 | Select-Object -ExpandProperty Sales
        P10Sales=$item.TerminalSales/(1+$settings.TerminalGrowth); Margin=$item.TerminalMargin
        TerminalSales=$item.TerminalSales; TerminalEbit=$item.TerminalEbit; TerminalInterest=$item.TerminalInterest
        TerminalTax=$item.TerminalTax; TerminalNI=$item.TerminalNI; TerminalNOPAT=$item.TerminalNOPAT
        TerminalInvestment=$item.TerminalInvestment; TerminalCapex=$item.TerminalImpliedCapex; TerminalBorrow=$item.TerminalBorrow
        TerminalOwner=$item.TerminalOwner; TerminalValue=$item.TerminalValue
        Minus100=$minus.Cases[$id].Value; Plus100=$plus.Cases[$id].Value; NoBorrow=$noBorrow.Cases[$id].Value; Freeze=$freeze.Cases[$id].Value
    }
}
$summaries | Format-Table ID,Value,RawValue,P1Sales,P5Sales,P10Sales,Margin,Minus100,Plus100,NoBorrow,Freeze -AutoSize
'Weighted sensitivities = {0:N4}/{1:N4}/{2:N4}/{3:N4}' -f $minus.Weighted,$plus.Weighted,$noBorrow.Weighted,$freeze.Weighted
if ($Export) {
    $suffix = ''
    if ($Initial) { $suffix = '-initial' }
    $summaries | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-summary$suffix.csv")
    $portfolio.Cases.Values.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-schedules$suffix.csv")
    $portfolio.Cases.Values.Segments | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-segments$suffix.csv")
}


