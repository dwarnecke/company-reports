[CmdletBinding()]
param(
    [ValidateSet('Initial','Final')][string]$Stage = 'Final',
    [switch]$Tests,
    [switch]$Save,
    [hashtable]$Override = @{}
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Amounts are USD millions after applying the single research FX rate to filed EUR figures.
$Fx = [decimal]1.0704
$Treasury = [decimal]0.0484
$Premium = [decimal]0.0462
$BaseRate = $Treasury + $Premium
$Inputs = @{
    Growth = [decimal]0.020; ReturnOnNew = [decimal]0.110
    PriceDelta = [decimal]0; GrossDelta = [decimal]0; PromotionDelta = [decimal]0
    CoreVolume = [decimal]0; BFormatGrowth = [decimal]1; ReboundDelta = [decimal]0
    BrandRecovery = [decimal]0.33
    OverheadSavings = [decimal]0.047; CapexDelta = [decimal]0; AgingDelta = [decimal]0
    InterestDelta = [decimal]0; TaxDelta = [decimal]0; StakeRecovery = [decimal]1
    Scrip = [decimal]0.50; StubCash = [decimal]440
}
# Final evidence adjustments belong here so the initial screen remains reproducible.
if ($Stage -eq 'Final') {
    $Inputs.PriceDelta = -0.0025d
    $Inputs.InterestDelta = 0.0015d
    $Inputs.PromotionDelta = 0.0030d
}
foreach ($key in $Override.Keys) {
    if (!$Inputs.ContainsKey($key)) { throw "Unrecognized input $key" }
    $Inputs[$key] = [decimal]$Override[$key]
}
$Ranges = [ordered]@{
    Growth = @(0.010d,0.030d); ReturnOnNew = @(0.100d,0.135d)
    PriceDelta = @(-0.006d,0.007d); GrossDelta = @(-0.018d,0.015d)
    PromotionDelta = @(-0.010d,0.010d); OverheadSavings = @(0d,0.095d)
    CapexDelta = @(-0.010d,0.019d); AgingDelta = @(-0.010d,0.013d)
    InterestDelta = @(-0.005d,0.010d); TaxDelta = @(-0.020d,0.020d)
    StakeRecovery = @(0.55d,1d); Scrip = @(0d,1d); StubCash = @(225d,550d)
    CoreVolume = @(-0.007d,0.009d); BFormatGrowth = @(0.75d,1.20d)
    ReboundDelta = @(-0.02d,0.02d); BrandRecovery = @(0.24d,0.42d)
}
$Regions = @('Americas','Asia/ROW','Europe')
$FY26 = @(2584d,3920d,2900d)
$H126 = @(1400d,2181d,1672d)
$Q126 = @(641d,991d,752d)
$Q127 = @(573d,976d,685d)
$Gross26 = @(1587d,2172d,1736d)
$Promo26 = @(483d,493d,433d)
$Structure26 = @(445d,605d,613d)
$PoolNames = @('US Bottled','Americas RTD','Other Americas','Americas Travel',
               'India','China','Other Asia/ROW','Asia Travel','Europe Local','Europe Travel')
$PoolRegions = @(0,0,0,0,1,1,1,1,2,2)
$PoolWeights = @(0.59d,0.025d,0.35d,0.035d,0.304d,0.175d,0.461d,0.060d,0.943d,0.057d)
if ($Stage -eq 'Final') {
    $PoolNames += @('Asia RTD','Europe RTD')
    $PoolRegions += @(1,2)
    $PoolWeights[6] -= 0.008d
    $PoolWeights[8] -= 0.008d
    $PoolWeights += @(0.008d,0.008d)
}
$FormatPools = @(1,10,11)

function PercentPath([string]$Values) {
    foreach ($item in $Values.Split(' ')) {
        [decimal]::Parse($item, [Globalization.CultureInfo]::InvariantCulture) / 100d
    }
}

# Q2FY27 and H2FY27 are comparable reported-scope shipment volume and net realization.
# FY28 rates apply separately to FY27 Q1 and Q2 to form the two FY28 pieces of period 1.
# Long paths are periods 2–10 unless a series explicitly starts at period 1.
$Cases = @(
    @{
        Id='A'; Name='Brand Recovery'; Probability=0.55d; HasMoat=$true
        Q2Vol=@(-0.02d,-0.045d,-0.03d); Q2Price=@(-0.01d,0.005d,0d)
        H2Vol=@(0.005d,0.03d,0d); H2Price=@(0.005d,0.007d,0.006d)
        Q128Vol=@(0.01d,0.034d,0.008d); Q228Vol=@(0.012d,0.037d,0.009d)
        H128Price=@(0.012d,0.013d,0.013d)
        Vol=@(
            '0 1 1 1 2 2 0 11 0.8','8 8 7 6 6 5 0 13 2','0 1 1 1 2 2 0 10 0.6',
            '2 3 3 3 3 3 0 13 1.6','5 6 6 6 6 5 0 15 2.0','-7 -1 2 2 4 4 0 13 0.2',
            '2 2 2 2 3 3 0 11 1.0','3 4 4 4 4 4 0 15 1.6','0 0 0.5 0.5 1.5 1.5 0 11 0.6',
            '3 4 4 4 4 4 0 15 1.6')
        Price='1.15 1.40 1.55 1.60 1.75 1.75 0 1.75 1.55'; Trade='0.4 0.2 0 0 0 0 0 0.7 0'
        Gross='0.10 0.55 0.90 1.10 1.25 1.35 1.40 -0.05 1.35 1.35'
        Promo='0.60 0.73 0.73 0.70 0.68 0.68 0.68 0.80 0.70 0.70'
        FixedUplift='0 0 0 0 0 0 0 0.35 0 0'
        Restructure='1.05 0.85 0.70 0.55 0.50 0.50 0.50 0.70 0.50 0.50'
        Capex='5.85 6.20 6.20 6.05 6.00 5.90 5.85 5.10 5.65 5.65'
        Da='4.45 4.50 4.52 4.55 4.58 4.60 4.65 4.90 4.70 4.65'
        Aging='2.25 2.20 2.10 2.00 1.90 1.75 1.60 0.35 1.15 1.40'
        TradeWC='-4.10 -4.05 -4.00 -3.95 -3.90 -3.85 -3.80 -3.00 -3.65 -3.75'
        Other='0.25 0.25 0.25 0.25 0.25 0.25 0.25 0.15 0.25 0.25'
        Interest='3.85 3.93 4.00 4.05 4.10 4.10 4.10 4.30 4.18 4.10'
        Tax='24.70 24.70 24.80 24.90 25.00 25.00 25.00 25.00 25.00 25.00'
        Target5=11400d; Target10=13300d
    }
    @{
        Id='B'; Name='Format Expansion'; Probability=0.15d; HasMoat=$true
        Q2Vol=@(-0.015d,-0.036d,-0.025d); Q2Price=@(-0.008d,0.007d,0.004d)
        H2Vol=@(0.014d,0.037d,0.009d); H2Price=@(0.006d,0.009d,0.009d)
        Q128Vol=@(0.026d,0.049d,0.018d); Q228Vol=@(0.038d,0.055d,0.028d)
        H128Price=@(0.013d,0.014d,0.015d)
        Vol=@(
            '1.5 1.8 2 2.1 2.2 2.3 0 13 1.1','48 43 38 35 30 24 0 29 6.0',
            '2 2.5 2.7 3.0 3.3 3.3 0 14 1.3','3 4 4 4 4.5 4.5 0 16 1.5',
            '7 8 8 8 8 8 0 18 2.3','-5 1 3 4 5 5 0 14 0.7',
            '3 3.5 4.0 4.2 4.5 4.5 0 14 1.5','4 5 5 5.5 5.5 5.5 0 17 2.0',
            '1.5 2 2.3 2.5 3.0 3.0 0 13 1.15','4 5 5 5.5 5.5 5.5 0 17 2.0')
        Price='1.25 1.45 1.55 1.65 1.65 1.65 0 1.70 1.55'; Trade='0.45 0.3 0.2 0.1 0 0 0 0.8 0'
        Gross='0.00 0.35 0.70 0.95 1.15 1.30 1.45 0.00 1.45 1.45'
        Promo='0.70 1.10 1.35 1.45 1.47 1.45 1.42 1.58 1.48 1.47'
        FixedUplift='0.15 0.30 0.40 0.40 0.30 0.22 0.15 0.45 0.05 0.02'
        Restructure='1.00 0.78 0.64 0.55 0.50 0.47 0.46 0.68 0.46 0.46'
        Capex='6.20 7.00 7.20 7.40 7.35 7.20 7.10 6.20 6.50 6.15'
        Da='4.44 4.52 4.64 4.78 4.90 5.00 5.05 5.35 5.15 5.10'
        Aging='2.28 2.35 2.40 2.30 2.20 2.00 1.88 0.60 1.30 1.42'
        TradeWC='-3.95 -3.70 -3.45 -3.20 -3.00 -2.85 -2.70 -2.10 -2.60 -2.60'
        Other='0.42 0.55 0.65 0.67 0.65 0.62 0.58 0.35 0.45 0.42'
        Interest='3.85 3.92 3.98 4.02 4.05 4.08 4.10 4.27 4.15 4.10'
        Tax='24.70 24.70 24.80 24.90 25.00 25.00 25.00 25.00 25.00 25.00'
        Target5=13000d; Target10=17000d
    }
    @{
        Id='C'; Name='Premium Erosion'; Probability=0.25d; HasMoat=$false
        Q2Vol=@(-0.045d,-0.059d,-0.038d); Q2Price=@(-0.014d,-0.007d,-0.008d)
        H2Vol=@(-0.026d,0.001d,-0.024d); H2Price=@(-0.012d,-0.005d,-0.005d)
        Q128Vol=@(-0.033d,-0.016d,-0.024d); Q228Vol=@(-0.035d,-0.022d,-0.025d)
        H128Price=@(-0.009d,-0.003d,-0.005d)
        Vol=@(
            '-4.5 -4.5 -3.8 -3.3 -2.2 -2.0 0 4.8 0.1','4 3 3 2 2 1.5 0 6 0.8',
            '-3.3 -3.5 -3.2 -2.7 -1.7 -1.4 0 4.8 0.2','-1 -1 -1 -1 -0.7 -0.7 0 6 0.3',
            '2 2.2 2.4 2.5 2.6 2.7 0 7 0.8','-12 -9 -6 -5 -4 -3 0 3 -1.1',
            '-1.5 -1.6 -1.5 -1.5 -1.4 -1.2 0 5 0.2','-1 -1 -1 -1 0 0 0 6 0.4',
            '-3.2 -3.3 -3.1 -2.8 -2.0 -1.8 0 4.6 0.1','-1 -1 -1 -1 0 0 0 6 0.4')
        Price='0.10 0.30 0.50 0.65 0.75 0.90 0 1.00 1.35'; Trade='-0.15 -0.15 -0.1 0 0 0 0 0.3 0'
        Gross='-0.75 -1.55 -2.50 -3.10 -3.55 -3.75 -3.95 -5.20 -4.00 -3.80'
        Promo='0.70 0.85 0.92 0.95 0.85 0.75 0.65 0.65 0.65 0.65'
        FixedUplift='0 0 0 0 0 0 0 0.40 0 0'
        Restructure='1.40 1.25 1.10 0.95 0.80 0.65 0.60 0.85 0.65 0.60'
        Capex='5.45 5.12 4.95 4.80 4.72 4.68 4.65 4.15 4.68 4.75'
        Da='4.55 4.65 4.70 4.71 4.70 4.68 4.62 4.85 4.57 4.48'
        Aging='1.28 0.55 -0.20 -0.55 -0.62 -0.55 -0.20 -0.90 -0.30 0.35'
        TradeWC='-3.90 -3.63 -3.40 -3.18 -3.00 -2.90 -2.80 -2.15 -2.55 -2.65'
        Other='0.18 0.17 0.15 0.15 0.14 0.13 0.12 0.09 0.12 0.14'
        Interest='4.05 4.23 4.45 4.60 4.72 4.83 4.95 5.25 5.10 4.95'
        Tax='25.00 25.15 25.30 25.40 25.50 25.50 25.50 25.50 25.50 25.50'
        Target5=8700d; Target10=8200d
    }
)
$TaxReliefEUR = @(34d,30d,26d,22d,18d,14d,10d,7d,4d,0d)
$Distress = [ordered]@{
    Aging=@(7204d,0.65d); OtherInventory=@(1266d,0.58d); Receivables=@(1372d,0.82d)
    OtherCurrentAssets=@(476d,0.40d); PPE=@(4187d,0.50d); BrandGoodwillPool=@(18000d,0.33d)
    TaxAssets=@(1523d,0d); PensionsAsset=@(162d,0d); Deposits=@(242d,0.50d)
    EquitiesAndAssociates=@(757d,0.65d); OtherResidualAssets=@(139d,0.25d)
}
$DistressYear = 5
$MinorityShare = 0.029d
$KnownDiscountFactor = 1d
foreach ($period in 1..2) { $KnownDiscountFactor /= 1.1d }
if ([decimal]::Round(121d*$KnownDiscountFactor,10) -ne 100d -or (0.0946d -ne $BaseRate)) {
    throw 'Decimal control failed.'
}

function Sum-Decimals($Values) {
    $total = 0d
    foreach ($amount in $Values) { $total += [decimal]$amount }
    return $total
}

function Book($Options) {
    $float = 9404d * 0.04d
    $shares = 1262.248795d + 9.730289d * 5d * $Options.Scrip
    $fundingCash = 270d
    $debtRetired = 1219.4d
    $pensionAsset = 162d
    if ($Stage -eq 'Final') {
        # Prospectus net proceeds, tender consideration estimate, and November make-whole estimate.
        $fundingCash = 742.695d+740.9325d-1221d-286d
        $debtRetired += 280.6d
        $pensionAsset = 138d
    }
    $cash = 1993d + $Options.StubCash - 592d - 592d*(1d-$Options.Scrip) + $fundingCash
    $senior = 12217d + 449d - $debtRetired
    $hybrid = 1500d
    $coupon = 750d * (0.05625d + 0.06125d)
    $trade = 1266d+1372d+476d-2578d-(1522d-592d)
    $juneOperatingIC = 12666d+16540d+592d+216d-(1993d-$float)-694d-63d-$pensionAsset
    $aging = 7204d + 100d
    $fixed = 4187d + 50d
    $other = $juneOperatingIC - 7204d - 4187d - $trade
    $excess = $cash - 371d - $float
    $investments = 757d*$Options.StakeRecovery
    return @{
        Shares=$shares; Cash=$cash*$Fx; Float=$float*$Fx; Trapped=371d*$Fx; FundingCash=$fundingCash*$Fx
        Debt=$senior*$Fx; Hybrid=$hybrid*$Fx; Coupon=$coupon*$Fx
        OpeningAging=$aging*$Fx; OpeningTrade=$trade*$Fx; OpeningFixed=$fixed*$Fx
        OpeningOther=$other*$Fx; JuneIC=$juneOperatingIC*$Fx; JuneDebt=12666d*$Fx
        L=12666d/$juneOperatingIC; ExcessCash=$excess*$Fx
        ExcessAssets=($excess+$investments)*$Fx; Pension=216d*$Fx
        NetBridge=($excess+$investments-216d)*$Fx
    }
}

function Build-Case($Spec, $Options, [decimal]$Rate, [string]$Mode) {
    $b = Book $Options
    $pools = [decimal[]]::new($PoolNames.Count)
    $openingTrade = $b.OpeningTrade
    $openingAging = $b.OpeningAging
    $openingFixed = $b.OpeningFixed
    $openingOther = $b.OpeningOther
    $openingDebt = $b.Debt
    $openingIC = $openingTrade+$openingAging+$openingFixed+$openingOther
    $openingEquity = $openingIC-$openingDebt
    $fiscal = for ($i=0; $i -lt 3; $i++) {
        $q2 = ($H126[$i]-$Q126[$i]) * (1d+$Spec.Q2Vol[$i]) * (1d+$Spec.Q2Price[$i])
        $h2 = ($FY26[$i]-$H126[$i]) * (1d+$Spec.H2Vol[$i]) * (1d+$Spec.H2Price[$i])
        $q128 = $Q127[$i] * (1d+$Spec.Q128Vol[$i]) * (1d+$Spec.H128Price[$i])
        $q228 = $q2 * (1d+$Spec.Q228Vol[$i]) * (1d+$Spec.H128Price[$i])
        [pscustomobject]@{
            ID=$Spec.Id; Region=$Regions[$i]; Q1FY27=$Q127[$i]*$Fx; Q2FY27=$q2*$Fx
            H2FY27=$h2*$Fx; FY27=($Q127[$i]+$q2+$h2)*$Fx
            Q1FY28=$q128*$Fx; Q2FY28=$q228*$Fx; P1=(15d/92d*$q2+$h2+$q128+77d/92d*$q228)*$Fx
        }
    }
    $pathNames = @('Price','Trade','Gross','Promo','FixedUplift','Restructure','Capex','Da','Aging','TradeWC','Other','Interest','Tax')
    $paths = @{}
    foreach ($name in $pathNames) { $paths[$name] = @(PercentPath $Spec[$name]) }
    $volumeInput = @($Spec.Vol)
    if ($Stage -eq 'Final') {
        if ($Spec.Id -eq 'B') {
            # Hold the bottled recovery near A. Most of the incremental revenue comes from formats.
            $volumeInput = @(
                '0.5 1.2 1.3 1.4 2 2 0 12 0.9','56 51 45 40 34 27 0 29 6',
                '0.6 1.4 1.6 1.7 2.2 2.2 0 11.5 0.7','2.5 3.5 3.5 3.5 3.5 3.5 0 14 1.6',
                '6.5 7 7 7 7.2 6.8 0 16.5 2.2','-6 -0.5 2 2.5 4 4 0 13.5 0.3',
                '2.2 2.4 2.5 2.6 3.2 3.2 0 12 1.1','3.5 4.5 4.5 4.5 4.5 4.5 0 16 1.8',
                '0.5 0.7 0.9 1.1 1.7 1.8 0 12 0.8','3.5 4.5 4.5 4.5 4.5 4.5 0 16 1.8')
        }
        $volumeInput += switch ($Spec.Id) {
            'A' { '7 7 6 5 5 4 0 12 2'; '6 6 5 5 4 4 0 12 2' }
            'B' { '43 41 38 34 29 23 0 22 5'; '48 44 40 35 29 23 0 25 5' }
            'C' { '3 3 2 2 1.5 1.5 0 5 0.7'; '3 3 2 2 1.5 1.5 0 5 0.7' }
        }
    }
    $volumePaths = foreach ($line in $volumeInput) { ,@(PercentPath $line) }
    $regional = [System.Collections.Generic.List[object]]::new()
    $schedule = [System.Collections.Generic.List[object]]::new()
    $detail = [System.Collections.Generic.List[object]]::new()
    $pv = 0d
    $discount = 1d
    $priorRevenue = 0d
    $costIndex = 1d
    $priceCarry = 1d
    $fixedFloor = if ($Spec.Id -eq 'C') { 0.010d } else { 0d }
    foreach ($year in 1..10) {
        $y = $year-1
        $costIndex *= 1.02d
        $regionRevenue = [decimal[]]::new(3)
        $groupVol = 0d
        $groupPrice = 0d
        for ($j=0; $j -lt $pools.Count; $j++) {
            $region = $PoolRegions[$j]
            if ($year -eq 1) {
                $pools[$j] = $fiscal[$region].P1 * $PoolWeights[$j]
            } else {
                $volume = $volumePaths[$j][$y-1]
                $price = $paths.Price[$y-1]
                $shipment = $paths.Trade[$y-1]
                if ($year -eq 8) {
                    $volume = -0.08d
                } else {
                    if ($year -eq 9) {
                        $volume += $Options.ReboundDelta
                    } elseif ($j -notin $FormatPools) {
                        $volume += $Options.CoreVolume * $(if ($year -eq 10) { 0.60d } else { 1d })
                    }
                    if ($Spec.Id -eq 'B' -and $j -in $FormatPools -and $year -le 7) {
                        $volume *= $Options.BFormatGrowth
                    }
                    $price += $Options.PriceDelta * $(if ($year -eq 10) { 0.60d } else { 1d })
                    if ($j -in $FormatPools) { $price -= 0.0075d }
                    if ($j -in @(4,3,7,9)) { $price += 0.0040d }
                    if ($j -eq 5 -and $Spec.Id -eq 'C') { $price -= 0.010d }
                }
                $groupVol += $pools[$j]*((1d+$volume)*(1d+$shipment)-1d)
                $groupPrice += $pools[$j]*(1d+$volume)*(1d+$shipment)*$price
                $pools[$j] *= (1d+$volume)*(1d+$shipment)*(1d+$price)
            }
            $regionRevenue[$region] += $pools[$j]
            $detail.Add([pscustomobject]@{ ID=$Spec.Id; Period=$year; Pool=$PoolNames[$j]; Revenue=$pools[$j] })
        }
        $revenue = Sum-Decimals $regionRevenue
        if ($year -gt 1 -and $year -ne 8) {
            $priceCarry *= 1d+$Options.PriceDelta * $(if ($year -eq 10) {0.60d} else {1d})
        }
        if ($year -eq 8 -and [Math]::Abs($revenue/$priorRevenue-0.92d) -gt 0.0000000001d) {
            throw 'Cycle severity control failed.'
        }
        $grossTotal = $promoTotal = $structureTotal = $sbcTotal = 0d
        for ($i=0; $i -lt 3; $i++) {
            $sales = $regionRevenue[$i]
            $grossShift = $paths.Gross[$y] + $Options.GrossDelta * $year/10d +
                (1d-1d/$priceCarry)*0.25d
            if ($i -eq 0) {
                $grossShift -= ($pools[1]/$sales-$PoolWeights[1])*0.14d
                if ($year -eq 1) { $grossShift -= 0.0015d }
            }
            if ($Stage -eq 'Final') {
                if ($i -gt 0) { $grossShift -= ($pools[9+$i]/$sales-$PoolWeights[9+$i])*0.14d }
                if ($year -eq 10) {
                    # Normalize a renewed downturn's recurrent absorption and mix cost in the steady year.
                    $grossShift -= switch ($Spec.Id) { 'A' {0.0065d} 'B' {0.0075d} 'C' {0.0025d} }
                }
            }
            $gross = $sales*($Gross26[$i]/$FY26[$i]+$grossShift)
            $promo = $sales*($Promo26[$i]/$FY26[$i]+$paths.Promo[$y]+$Options.PromotionDelta*$year/10d)
            $sbc = $sales*0.0022d
            $structBase = ($Structure26[$i]-13d*$FY26[$i]/9404d)*$Fx
            $effectiveSavings = ($Options.OverheadSavings-$fixedFloor)*[Math]::Min(1d,$year/3d)
            $fixedCost = $structBase*0.55d*$costIndex*(1d-$effectiveSavings)
            $variableCost = $structBase*0.45d*$sales/($FY26[$i]*$Fx)*(1d-$effectiveSavings)
            $structure = $fixedCost+$variableCost+$sales*$paths.FixedUplift[$y]
            $grossTotal += $gross
            $promoTotal += $promo
            $structureTotal += $structure
            $sbcTotal += $sbc
            $regional.Add([pscustomobject]@{
                ID=$Spec.Id; Period=$year; Region=$Regions[$i]; Sales=$sales; COGS=$sales-$gross; Gross=$gross
                Promo=$promo; Structure=$structure; SBC=$sbc; RecurringEBIT=$gross-$promo-$structure-$sbc
                EconomicCapex=0d; DA=0d; TradeWCInvestment=0d; AgingInvestment=0d; OtherInvestment=0d
            })
        }
        $restructure = $revenue*$paths.Restructure[$y]
        $ebit = $grossTotal-$promoTotal-$structureTotal-$sbcTotal-$restructure
        $capexRatio = $paths.Capex[$y]+$Options.CapexDelta*$year/10d
        $daRatio = $paths.Da[$y]
        $tradeRatio = $paths.TradeWC[$y]
        $endingAging = $openingAging+$revenue*($paths.Aging[$y]+$Options.AgingDelta*$year/10d)
        $otherInvestment = $revenue*$paths.Other[$y]
        if ($year -ge 6 -and $Mode -eq 'PreFade') {
            $pre = $schedule[4]
            $ebit = $revenue*$pre.Margin
            $capexRatio = $pre.Capex/$pre.Revenue
            $daRatio = $pre.DA/$pre.Revenue
            $tradeRatio = $pre.TradeClosing/$pre.Revenue
            $endingAging = $revenue*$pre.AgingClosing/$pre.Revenue
        }
        $endingTrade = $revenue*$tradeRatio
        $wc = ($endingTrade-$openingTrade)+($endingAging-$openingAging)
        $capex = $revenue*$capexRatio
        $da = $revenue*$daRatio
        $interestRate = $paths.Interest[$y]+$Options.InterestDelta
        $interest = $openingDebt*$interestRate
        $taxRate = $paths.Tax[$y]+$Options.TaxDelta
        $credit = $TaxReliefEUR[$y]*$Fx
        $cashTax = ($ebit-$interest)*$taxRate-$credit
        $consolidatedIncome = $ebit-$interest-$cashTax
        $minority = [Math]::Max(0d,$consolidatedIncome*$MinorityShare)
        $hybridCoupon = $b.Coupon
        if ($Stage -eq 'Final') {
            if ($year -ge 7) { $hybridCoupon += 750d*$Fx*(0.06d-0.05625d) }
            if ($year -ge 9) { $hybridCoupon += 750d*$Fx*(0.06d-0.06125d) }
        }
        $commonNI = $consolidatedIncome-$minority-$hybridCoupon
        $netInvestment = $capex-$da+$wc+$otherInvestment
        $borrow = if ($Mode -eq 'NoBorrow') { 0d } else { $b.L*$netInvestment }
        $endingDebt = $openingDebt+$borrow
        $ownerCF = $commonNI-$netInvestment+$borrow
        $endingFixed = $openingFixed+$capex-$da
        $endingOther = $openingOther+$otherInvestment
        $endingEquity = $openingEquity+$commonNI-$ownerCF
        $endingIC = $endingAging+$endingTrade+$endingFixed+$endingOther
        $tie = $endingIC-$endingEquity-$endingDebt
        if ([Math]::Abs($tie) -gt 0.000001d) { throw "Operating balance sheet does not balance, $($Spec.Id) $year." }
        $capexWeights = switch ($Spec.Id) {
            'A' { 0.19d; 0.25d; 0.56d }
            'B' {
                $ramp = [Math]::Min(1d,($year-1d)/6d)
                0.20d+0.09d*$ramp; 0.25d+0.03d*$ramp; 0.55d-0.12d*$ramp
            }
            'C' { 0.15d; 0.21d; 0.64d }
        }
        $agingWeights = @(0.20d,0.08d,0.72d)
        $daWeights = @(0.20d,0.21d,0.59d)
        $tradeWeightBase = $revenue+0.15d*$regionRevenue[1]
        for ($i=0; $i -lt 3; $i++) {
            $regionRow = $regional[($year-1)*3+$i]
            $receivableFactor = if ($i -eq 1) { 1.15d } else { 1d }
            $tradeWeight = $regionRevenue[$i]*$receivableFactor/$tradeWeightBase
            $regionRow.EconomicCapex = $capex*$capexWeights[$i]
            $regionRow.DA = $da*$daWeights[$i]
            $regionRow.TradeWCInvestment = ($endingTrade-$openingTrade)*$tradeWeight
            $regionRow.AgingInvestment = ($endingAging-$openingAging)*$agingWeights[$i]
            $regionRow.OtherInvestment = $otherInvestment*$regionRevenue[$i]/$revenue
        }
        $discount /= 1d+$Rate
        $pv += $ownerCF*$discount
        $schedule.Add([pscustomobject]@{
            ID=$Spec.Id; Period=$year; Revenue=$revenue
            VolumeGrowth=$(if ($year -eq 1) {0d} else {$groupVol/$priorRevenue})
            PriceGrowth=$(if ($year -eq 1) {0d} else {$groupPrice/($priorRevenue+$groupVol)})
            Growth=$(if ($year -eq 1) {0d} else {$revenue/$priorRevenue-1d})
            Gross=$grossTotal; Promo=$promoTotal; Structure=$structureTotal; SBC=$sbcTotal; Restructure=$restructure
            EBIT=$ebit; Margin=$ebit/$revenue; InterestRate=$interestRate; Interest=$interest
            TaxRate=$taxRate; CashTax=$cashTax; TaxRelief=$credit; Minority=$minority; HybridCoupon=$hybridCoupon
            NI=$commonNI; DA=$da; Capex=$capex; TradeInvestment=$endingTrade-$openingTrade
            AgingInvestment=$endingAging-$openingAging; WC=$wc; OtherReinvestment=$otherInvestment
            NetInvestment=$netInvestment; NewBorrow=$borrow; OwnerCF=$ownerCF; DF=$discount; PV=$ownerCF*$discount
            OpeningDebt=$openingDebt; DebtClosing=$endingDebt
            TradeClosing=$endingTrade; AgingClosing=$endingAging; FixedClosing=$endingFixed; OtherClosing=$endingOther
            InvestedCapital=$endingIC; OperatingEquity=$endingEquity; BalanceCheck=$tie
        })
        $openingAging = $endingAging
        $openingTrade = $endingTrade
        $openingFixed = $endingFixed
        $openingOther = $endingOther
        $openingDebt = $endingDebt
        $openingEquity = $endingEquity
        $priorRevenue = $revenue
    }
    $last = $schedule[9]
    $g = $Options.Growth
    if ($Rate -le $g) { throw 'Discount rate must exceed terminal growth.' }
    $terminalSales = $last.Revenue*(1d+$g)
    $terminalEbit = $terminalSales*$last.Margin
    $terminalNOPAT = $terminalEbit*(1d-$last.TaxRate)
    $terminalInterest = $last.DebtClosing*$last.InterestRate
    $terminalNI = ($terminalEbit-$terminalInterest)*(1d-$last.TaxRate)*(1d-$MinorityShare)-$last.HybridCoupon
    $capitalReturn = if ($Spec.HasMoat) { $Options.ReturnOnNew } else { $Rate }
    $terminalInvestment = $g/$capitalReturn*$terminalNOPAT
    $terminalCapex = $last.Capex*(1d+$g)
    $terminalDA = $last.DA*(1d+$g)
    $terminalWC = ($last.TradeClosing+$last.AgingClosing)*$g
    $terminalOther = $terminalInvestment-($terminalCapex-$terminalDA+$terminalWC)
    $terminalBorrow = if ($Mode -eq 'NoBorrow') { 0d } else { $b.L*$terminalInvestment }
    $terminalCF = $terminalNI-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalCF/($Rate-$g)
    $terminalPV = $terminalValue*$discount
    $unfloored = ($pv+$terminalPV+$b.NetBridge)/$b.Shares
    return [pscustomobject]@{
        ID=$Spec.Id; Name=$Spec.Name; Probability=$Spec.Probability
        Value=[Math]::Max(0d,$unfloored); Unfloored=$unfloored; ExplicitPV=$pv; TerminalPV=$terminalPV
        NetBridge=$b.NetBridge; TerminalValue=$terminalValue; TerminalSales=$terminalSales; TerminalEbit=$terminalEbit
        TerminalNOPAT=$terminalNOPAT; TerminalInterest=$terminalInterest; TerminalNI=$terminalNI
        R=$capitalReturn; ReinvestmentShare=$g/$capitalReturn; TerminalInvestment=$terminalInvestment
        TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF; LastMargin=$last.Margin; LastGrowth=$last.Growth
        Actual5=$schedule[4].Revenue; Target5=$Spec.Target5; Actual10=$last.Revenue; Target10=$Spec.Target10
        Fiscal=$fiscal; Schedule=$schedule; Regional=$regional; Pools=$detail
    }
}

function Build-Distress($Options, [decimal]$Rate) {
    $b = Book $Options
    $assetLines = foreach ($key in $Distress.Keys) {
        $amount = $Distress[$key][0]
        $recovery = if ($key -eq 'BrandGoodwillPool') { $Options.BrandRecovery } else { $Distress[$key][1] }
        if ($Stage -eq 'Final' -and $key -eq 'PensionsAsset') { $amount = 138d }
        if ($Stage -eq 'Final' -and $key -eq 'PPE') { $amount -= 341d }
        if ($Stage -eq 'Initial' -and $key -eq 'OtherResidualAssets') { $amount = 103d }
        [pscustomobject]@{ Item=$key; Base=$amount*$Fx; Recovery=$recovery; RecoveryAmount=$amount*$Fx*$recovery }
    }
    $proceeds = (Sum-Decimals $assetLines.RecoveryAmount) + $b.Cash - $b.Trapped
    $operatingClaims = (2578d + 930d + 194d + 125d + 216d + 330d)*$Fx
    $estateCost = $proceeds*0.055d
    $shortfall = $proceeds-$operatingClaims-$estateCost-$b.Debt-$b.Hybrid
    $discount = 1d
    foreach ($period in 1..$DistressYear) { $discount /= 1d+$Rate }
    $unfloored = $shortfall*$discount/$b.Shares
    $breakEvenBrandRecovery = $Options.BrandRecovery-$shortfall/(18000d*$Fx*(1d-0.055d))
    return [pscustomobject]@{
        ID='D'; Name='Creditor Restructuring'; Probability=0.05d; Value=[Math]::Max(0d,$unfloored)
        Unfloored=$unfloored; AssetLines=$assetLines; Proceeds=$proceeds; EstateCost=$estateCost
        OperatingClaims=$operatingClaims; SeniorAndLeases=$b.Debt; HybridPrincipal=$b.Hybrid; Shortfall=$shortfall
        AvailableCash=$b.Cash-$b.Trapped; Discount=$discount
        BreakEvenBrandRecovery=$breakEvenBrandRecovery
    }
}

function Run-Portfolio($Options, [decimal]$Rate, [string]$Mode) {
    $values = @(foreach ($spec in $Cases) { Build-Case $spec $Options $Rate $Mode })
    $values += Build-Distress $Options $Rate
    $probability = Sum-Decimals $values.Probability
    if ($probability -ne 1d) { throw 'Probabilities sum incorrectly.' }
    $weighted = Sum-Decimals $(foreach ($result in $values) { $result.Probability*$result.Value })
    return [pscustomobject]@{ Cases=$values; Weighted=$weighted }
}

$central = Run-Portfolio $Inputs $BaseRate 'Base'
$book = Book $Inputs
'Decimal check: 121 discounted twice at 10% = 100'
[pscustomobject]@{ Rate=$BaseRate; Treasury=$Treasury; EquityPremium=$Premium; TerminalGrowth=$Inputs.Growth
    Shares=$book.Shares; Cash=$book.Cash; OperatingCash=$book.Float; Trapped=$book.Trapped; ExcessCash=$book.ExcessCash
    ExcessAssets=$book.ExcessAssets; PensionClaim=$book.Pension; NetBridge=$book.NetBridge
    L=$book.L; JuneDebt=$book.JuneDebt; JuneIC=$book.JuneIC; ValuationDebt=$book.Debt; FundingCash=$book.FundingCash
    OpeningAging=$book.OpeningAging; OpeningTrade=$book.OpeningTrade; OpeningFixed=$book.OpeningFixed; OpeningOther=$book.OpeningOther
} | Format-List | Out-String -Width 220
$baseSummary = @(
    foreach ($result in $central.Cases) {
        [pscustomobject]@{ ID=$result.ID; Probability=$result.Probability
            Value=[decimal]::Round($result.Value,4); Unfloored=[decimal]::Round($result.Unfloored,4) }
    }
)
$baseSummary | Format-Table -AutoSize | Out-String -Width 180
"Probability-weighted value: $([decimal]::Round($central.Weighted,6))"
$allMain = @($central.Cases | Where-Object ID -ne 'D')
$distressResult = $central.Cases[3]
$allMain | Select-Object ID,Actual5,Target5,Actual10,Target10,LastGrowth,LastMargin,R,ReinvestmentShare,
    TerminalSales,TerminalEbit,TerminalNOPAT,TerminalInterest,TerminalNI,TerminalInvestment,TerminalCapex,
    TerminalDA,TerminalWC,TerminalOther,TerminalBorrow,
    TerminalCF,TerminalValue,ExplicitPV,TerminalPV,NetBridge | Format-List | Out-String -Width 200
$distressResult | Select-Object Proceeds,AvailableCash,EstateCost,OperatingClaims,SeniorAndLeases,HybridPrincipal,Shortfall,Discount,BreakEvenBrandRecovery |
    Format-List | Out-String -Width 160
$scenarioRows = foreach ($result in $allMain) { $result.Schedule }
$scenarioRows | Select-Object ID,Period,@{n='Revenue';e={[decimal]::Round($_.Revenue,1)}},
    @{n='Margin';e={[decimal]::Round($_.Margin*100d,2)}},@{n='NI';e={[decimal]::Round($_.NI,1)}},
    @{n='NetInvestment';e={[decimal]::Round($_.NetInvestment,1)}},@{n='OwnerCF';e={[decimal]::Round($_.OwnerCF,1)}},
    @{n='IC';e={[decimal]::Round($_.InvestedCapital,1)}} | Format-Table -AutoSize | Out-String -Width 200

if ($Tests) {
    $minus = Run-Portfolio $Inputs ($BaseRate-0.01d) 'Base'
    $plus = Run-Portfolio $Inputs ($BaseRate+0.01d) 'Base'
    $without = Run-Portfolio $Inputs $BaseRate 'NoBorrow'
    $preFade = Run-Portfolio $Inputs $BaseRate 'PreFade'
    $sensitivity = for ($i=0;$i -lt 4;$i++) {
        [pscustomobject]@{ ID=$central.Cases[$i].ID; Minus=$minus.Cases[$i].Value; Plus=$plus.Cases[$i].Value
            NoBorrow=$without.Cases[$i].Value; PreFade=$preFade.Cases[$i].Value }
    }
    $sensitivity | Format-Table -AutoSize | Out-String -Width 160
    $rangesOutput = foreach ($key in $Ranges.Keys) {
        $low = $Inputs.Clone()
        $high = $Inputs.Clone()
        $low[$key] = $Ranges[$key][0]
        $high[$key] = $Ranges[$key][1]
        $lowVal = (Run-Portfolio $low $BaseRate 'Base').Weighted
        $highVal = (Run-Portfolio $high $BaseRate 'Base').Weighted
        [pscustomobject]@{ Input=$key; Low=$low[$key]; High=$high[$key]; WeightedLow=$lowVal
            WeightedHigh=$highVal; Spread=[Math]::Abs($highVal-$lowVal) }
    }
    $rangesOutput = @($rangesOutput | Sort-Object Spread -Descending)
    $rangesOutput | Format-Table -AutoSize | Out-String -Width 180
}

if ($Save) {
    $folder = $PSScriptRoot
    $prefix = if ($Stage -eq 'Initial') { '02-model-initial' } else { '02-model' }
    $scenarioRows | Export-Csv -LiteralPath (Join-Path $folder "$prefix-forecast.csv") -NoTypeInformation
    $(foreach ($result in $allMain) { $result.Regional }) |
        Export-Csv -LiteralPath (Join-Path $folder "$prefix-segments.csv") -NoTypeInformation
    $(foreach ($result in $allMain) { $result.Pools }) |
        Export-Csv -LiteralPath (Join-Path $folder "$prefix-pools.csv") -NoTypeInformation
    $(foreach ($result in $allMain) { $result.Fiscal }) |
        Export-Csv -LiteralPath (Join-Path $folder "$prefix-stub.csv") -NoTypeInformation
    $allMain | Select-Object * -ExcludeProperty Fiscal,Schedule,Regional,Pools |
        Export-Csv -LiteralPath (Join-Path $folder "$prefix-terminal.csv") -NoTypeInformation
    $distressResult.AssetLines | Export-Csv -LiteralPath (Join-Path $folder "$prefix-recovery.csv") -NoTypeInformation
    $baseSummary | Export-Csv -LiteralPath (Join-Path $folder "$prefix-values.csv") -NoTypeInformation
    if ($Tests) {
        $sensitivity | Export-Csv -LiteralPath (Join-Path $folder "$prefix-sensitivities.csv") -NoTypeInformation
        $rangesOutput | Export-Csv -LiteralPath (Join-Path $folder "$prefix-evidence-screen.csv") -NoTypeInformation
    }
}
